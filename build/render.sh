#!/bin/bash
# Render the profile hero and the activity strip from HTML so the typography
# stays pixel-crisp. Usage: ./build/render.sh
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
OUT="$ROOT/assets/v2"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

# shot <html-file> <height> <dest> — screenshot at 2x, then downsample to 1920 wide.
shot() {
  local src="$1" h="$2" dest="$3"
  "$CHROME" --headless=new --disable-gpu --hide-scrollbars --no-sandbox \
    --force-device-scale-factor=2 \
    --window-size=1280,"$h" \
    --screenshot="$TMP/raw.png" \
    "file://$src" 2>/dev/null
  if command -v sips >/dev/null; then
    sips -Z 1920 "$TMP/raw.png" --out "$dest" >/dev/null
  elif command -v magick >/dev/null; then
    magick "$TMP/raw.png" -resize 1920x "$dest"
  else
    convert "$TMP/raw.png" -resize 1920x "$dest"   # ImageMagick 6 (ubuntu runners)
  fi
  echo "$dest  $(du -h "$dest" | cut -f1)"
}

height_of() { grep -m1 -oE "height: [0-9]+px;" "$1" | grep -oE "[0-9]+"; }

# ---------- hero ----------
for theme in light dark; do
  sed -e "s|__THEME__|$theme|" \
      -e "s|__ART__|file://$OUT/art-$theme.png|" \
      "$ROOT/build/hero.template.html" > "$TMP/hero-$theme.html"
  shot "$TMP/hero-$theme.html" "$(height_of "$ROOT/build/hero.template.html")" "$OUT/hero-$theme.png"
done

# ---------- activity strip ----------
python3 "$ROOT/build/fetch-stats.py" >/dev/null
STATS="$ROOT/build/stats.json"

read -r CONTRIB PRS REVIEWS REPOS UPDATED <<EOF
$(python3 -c "
import json,sys
s=json.load(open('$STATS'))
print(s['contributions'], s['pull_requests'], s['reviews'], s['repos'], s['updated'])
")
EOF

for theme in light dark; do
  sed -e "s|__THEME__|$theme|" \
      -e "s|__CONTRIBUTIONS__|$CONTRIB|" \
      -e "s|__PULL_REQUESTS__|$PRS|" \
      -e "s|__REVIEWS__|$REVIEWS|" \
      -e "s|__REPOS__|$REPOS|" \
      -e "s|__UPDATED__|$UPDATED|" \
      "$ROOT/build/stats.template.html" > "$TMP/stats-$theme.html"
  shot "$TMP/stats-$theme.html" "$(height_of "$ROOT/build/stats.template.html")" "$OUT/stats-$theme.png"
done

# Keep the README alt text in sync with the numbers it describes.
python3 "$ROOT/build/sync-alt-text.py"
