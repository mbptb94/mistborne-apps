#!/usr/bin/env bash
# Échoue si une image dépasse le budget de poids (en Kio).
# Usage : scripts/check-assets.sh <dossier_du_site> <budget_kio>
set -euo pipefail
root="${1:-site}"; budget="${2:-400}"; fail=0
while IFS= read -r f; do
  size=$(( $(wc -c < "$f") / 1024 ))
  if [ "$size" -gt "$budget" ]; then echo "✗ $f : ${size} Kio > ${budget} Kio"; fail=1; fi
done < <(find "$root" -type f \( -name '*.png' -o -name '*.jpg' -o -name '*.jpeg' -o -name '*.webp' \))
total=$(du -sk "$root" | cut -f1)
echo "Poids total du site : ${total} Kio"
[ "$fail" -eq 0 ] && echo "✓ Toutes les images respectent le budget de ${budget} Kio."
exit "$fail"
