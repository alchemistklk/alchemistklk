#!/bin/bash
# Render the profile hero from HTML so the typography stays pixel-crisp.
# Usage: ./build/render.sh
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
OUT="$ROOT/assets/v2"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

render() {
  local theme="$1" art="$2" dest="$3"
  local h
  h="$(grep -m1 -oE "height: [0-9]+px;" "$ROOT/build/hero.template.html" | grep -oE "[0-9]+")"
  sed -e "s|__THEME__|$theme|" \
      -e "s|__ART__|file://$OUT/$art|" \
      "$ROOT/build/hero.template.html" > "$TMP/hero-$theme.html"

  "$CHROME" --headless=new --disable-gpu --hide-scrollbars \
    --force-device-scale-factor=2 \
    --window-size=1280,$h \
    --screenshot="$TMP/raw-$theme.png" \
    "file://$TMP/hero-$theme.html" 2>/dev/null

  # Downsample 2x -> 1x-and-a-half for a crisp but small asset.
  sips -Z 1920 "$TMP/raw-$theme.png" --out "$dest" >/dev/null
  echo "$dest  $(du -h "$dest" | cut -f1)"
}

render light art-light.png "$OUT/hero-light.png"
render dark  art-dark.png  "$OUT/hero-dark.png"
