#!/usr/bin/env python3
"""Regenerate the README activity block so its alt text always matches stats.json.

The strip is an image, so the numbers would otherwise be invisible to search and
to screen readers. Rewriting the alt text on every render keeps them as text.
"""
import json
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).parent.parent
RAW = "https://raw.githubusercontent.com/alchemistklk/alchemistklk/main/assets/v2"
START, END = "<!-- stats:start -->", "<!-- stats:end -->"

s = json.loads((ROOT / "build" / "stats.json").read_text())

alt = (
    f"Activity over the last 12 months: {s['contributions']} contributions, "
    f"{s['pull_requests']} pull requests opened, {s['reviews']} reviews given, "
    f"across {s['repos']} active repositories. Updated {s['updated']}."
)

block = f"""{START}
<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="{RAW}/stats-dark.png" />
    <img src="{RAW}/stats-light.png" alt="{alt}" width="100%" />
  </picture>
</p>
{END}"""

readme = ROOT / "README.md"
text = readme.read_text()

if START not in text or END not in text:
    sys.exit(f"markers {START} / {END} not found in README.md")

updated = re.sub(
    re.escape(START) + r".*?" + re.escape(END), lambda _: block, text, flags=re.S
)

if updated != text:
    readme.write_text(updated)
    print("README activity block updated")
else:
    print("README activity block already current")
