#!/bin/bash
# Publica los cambios de la web SICALCON en GitHub Pages.
# Uso: ./publicar.sh "mensaje opcional del commit"
set -e
cd "$(dirname "$0")"

MSG="${1:-Actualiza contenido de la web SICALCON}"

git add -A
if git diff --cached --quiet; then
  echo "No hay cambios para publicar."
  exit 0
fi

git commit -m "$MSG"
git push origin main
echo ""
echo "Listo. Debería verse en unos minutos en:"
echo "  https://isconnei.github.io/Sicalcon/sicalcon-web-v5.html"
