#!/usr/bin/env bash
# Exporte chaque visuel de posts.html en JPEG 1080×1350 avec Chrome sans interface.
# Usage : marketing/instagram/export.sh
set -euo pipefail
cd "$(dirname "$0")"
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
profile=$(mktemp -d)
for p in intro mixtape stride lantern echo vitre; do
  "$CHROME" --headless=new --disable-gpu --hide-scrollbars --user-data-dir="$profile" \
    --allow-file-access-from-files --force-device-scale-factor=1 --window-size=1080,1350 \
    --virtual-time-budget=3000 --screenshot="export/$p.png" "file://$PWD/posts.html?p=$p" >/dev/null 2>&1
  sips -s format jpeg -s formatOptions 92 "export/$p.png" --out "export/$p.jpg" >/dev/null && rm "export/$p.png"
  echo "✓ export/$p.jpg"
done
# Photo de profil : emblème carré 1080 px
sips -s format jpeg -s formatOptions 92 -Z 1080 emblem-source.webp --out export/profil.jpg >/dev/null && echo "✓ export/profil.jpg"
rm -rf "$profile"
