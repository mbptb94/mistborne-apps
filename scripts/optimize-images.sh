#!/usr/bin/env bash
# Prépare une capture ou une icône pour le web avec l'outil macOS « sips ».
# Usage :
#   scripts/optimize-images.sh shot  <source.png> <site/assets/apps/nom.jpg>   # capture, 1100 px, JPEG q78
#   scripts/optimize-images.sh icon  <source.png> <site/assets/apps/nom.png>   # icône, 256 px, PNG
set -euo pipefail
kind="$1"; src="$2"; out="$3"
case "$kind" in
  shot) sips -s format jpeg -s formatOptions 78 -Z 1100 "$src" --out "$out" >/dev/null ;;
  icon) sips -s format png -Z 256 "$src" --out "$out" >/dev/null ;;
  *) echo "Type inconnu : $kind (shot|icon)"; exit 2 ;;
esac
echo "✓ $out ($(( $(wc -c < "$out") / 1024 )) Kio)"
