# Hero build

The profile hero is rendered from HTML so the typography stays pixel-crisp — a
diffusion model can't hold type at this density.

- `hero.template.html` — the layout. `__THEME__` and `__ART__` are substituted at build time.
- `source/hero-illustration-{light,dark}.png` — the generated line-art masters (Codex `image_gen`).
- `../assets/v2/art-{light,dark}.png` — the masters with their background keyed out and trimmed.
- `render.sh` — composites both and writes `../assets/v2/hero-{light,dark}.png`.

```sh
./build/render.sh
```

Requires Chrome, `sips` (macOS) and Python with Pillow for the background keying.
