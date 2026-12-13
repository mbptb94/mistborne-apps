#!/usr/bin/env bash
# Vérifie que chaque ressource locale (href/src) référencée dans le HTML existe.
# Usage : scripts/check-links.sh <dossier_du_site>
set -euo pipefail
root="${1:-site}"
base_path="/mistborne-apps"   # préfixe GitHub Pages utilisé par 404.html
fail=0

while IFS= read -r file; do
  dir=$(dirname "$file")
  while IFS= read -r ref; do
    ref="${ref%%#*}"; ref="${ref%%\?*}"
    [ -z "$ref" ] && continue
    case "$ref" in
      http://*|https://*|mailto:*|tel:*|data:*) continue ;;
      "$base_path"/*) target="$root/${ref#"$base_path"/}" ;;
      "$base_path"|"$base_path/") target="$root/index.html" ;;
      /*) target="$root$ref" ;;
      *) target="$dir/$ref" ;;
    esac
    [ -d "$target" ] && target="$target/index.html"
    if [ ! -e "$target" ]; then
      echo "✗ $file → $ref (introuvable)"
      fail=1
    fi
  done < <(grep -oE '(href|src)="[^"]*"' "$file" | sed -E 's/^(href|src)="//; s/"$//')

  # Les ancres internes (#id) doivent exister dans la page.
  while IFS= read -r anchor; do
    grep -qE "id=\"$anchor\"" "$file" || { echo "✗ $file → #$anchor (ancre absente)"; fail=1; }
  done < <(grep -oE 'href="#[^"]+"' "$file" | sed -E 's/href="#//; s/"$//' | sort -u)
done < <(find "$root" -name '*.html')

[ "$fail" -eq 0 ] && echo "✓ Toutes les ressources et ancres locales existent."
exit "$fail"
