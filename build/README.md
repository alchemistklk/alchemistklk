# Build

The hero and the activity strip are rendered from HTML so the typography stays
pixel-crisp — a diffusion model can't hold type at this density.

```sh
./build/render.sh
```

That one command re-renders everything: hero (light + dark), activity strip
(light + dark), and the README alt text.

## Files

| File | Role |
| :-- | :-- |
| `hero.template.html` | Hero layout. `__THEME__` and `__ART__` are substituted at build time. |
| `stats.template.html` | Activity strip layout. Numbers are substituted from `stats.json`. |
| `source/hero-illustration-{light,dark}.png` | Generated line-art masters (Codex `image_gen`). |
| `../assets/v2/art-{light,dark}.png` | The masters with the background keyed out and trimmed. |
| `fetch-stats.py` | Pulls trailing-12-month counts into `stats.json`. Aggregates only — no repo names. |
| `sync-alt-text.py` | Rewrites the README activity block so its alt text matches `stats.json`. |
| `render.sh` | Runs all of the above. |

## Requirements

Chrome, Python 3, and either `sips` (macOS) or ImageMagick. Background keying of
a regenerated illustration also needs Pillow.

## The stats token

`fetch-stats.py` uses `GITHUB_TOKEN` if set, otherwise `gh`. **The counts include
private contributions, so the token has to be able to see them.** A workflow's
default `GITHUB_TOKEN` cannot — it would silently undercount. The scheduled
workflow therefore requires a `STATS_TOKEN` secret (a PAT with `read:user`) and
fails loudly if it is missing. `fetch-stats.py` also refuses to write a zero.

`.github/workflows/refresh-stats.yml` re-renders weekly and commits only when a
number actually moved.
