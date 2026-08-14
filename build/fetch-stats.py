#!/usr/bin/env python3
"""Pull trailing-12-month activity from the GitHub GraphQL API into build/stats.json.

Runs off `gh` locally and off GITHUB_TOKEN in Actions. Only aggregate counts are
written out — no repository names, so private work stays private.
"""
import json
import os
import pathlib
import subprocess
import sys
import urllib.request
from datetime import datetime, timedelta, timezone

LOGIN = "alchemistklk"

QUERY = """
query($login: String!, $from: DateTime!, $to: DateTime!) {
  user(login: $login) {
    contributionsCollection(from: $from, to: $to) {
      contributionCalendar { totalContributions }
      totalCommitContributions
      totalPullRequestContributions
      totalPullRequestReviewContributions
      totalRepositoriesWithContributedCommits
    }
  }
}
"""


def run_query(variables):
    token = os.environ.get("GITHUB_TOKEN")
    payload = json.dumps({"query": QUERY, "variables": variables}).encode()

    if token:
        req = urllib.request.Request(
            "https://api.github.com/graphql",
            data=payload,
            headers={
                "Authorization": f"bearer {token}",
                "Content-Type": "application/json",
                "User-Agent": LOGIN,
            },
        )
        with urllib.request.urlopen(req) as resp:
            body = json.load(resp)
    else:
        proc = subprocess.run(
            ["gh", "api", "graphql", "--input", "-"],
            input=payload,
            capture_output=True,
        )
        if proc.returncode:
            sys.exit(f"gh api failed: {proc.stderr.decode()[:400]}")
        body = json.loads(proc.stdout)

    if "errors" in body:
        sys.exit(f"GraphQL errors: {body['errors']}")
    return body["data"]["user"]["contributionsCollection"]


def main():
    to = datetime.now(timezone.utc).replace(microsecond=0)
    frm = to - timedelta(days=365)
    c = run_query(
        {
            "login": LOGIN,
            "from": frm.isoformat().replace("+00:00", "Z"),
            "to": to.isoformat().replace("+00:00", "Z"),
        }
    )

    total = c["contributionCalendar"]["totalContributions"]
    if total == 0:
        sys.exit(
            "refusing to write: 0 contributions returned. The token probably "
            "can't see private contributions — use a PAT with read:user."
        )

    stats = {
        "contributions": total,
        "pull_requests": c["totalPullRequestContributions"],
        "reviews": c["totalPullRequestReviewContributions"],
        "repos": c["totalRepositoriesWithContributedCommits"],
        "updated": to.date().isoformat(),
    }

    out = pathlib.Path(__file__).parent / "stats.json"
    out.write_text(json.dumps(stats, indent=2) + "\n")
    print(json.dumps(stats))


if __name__ == "__main__":
    main()
