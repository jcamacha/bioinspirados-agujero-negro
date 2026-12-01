#!/usr/bin/env bash
# Publica la presentación en GitHub Pages.
#
# Uso:  ./publicar.sh "mensaje del commit"
#
# Copia el index.html recién construido, hace commit y empuja. El remoto se
# arma con la entrada de ~/.git-credentials porque el credential helper de
# Windows devuelve el token redactado y git lo rechaza; al terminar se restaura
# el remoto sin credenciales para no dejarlas escritas en .git/config.
set -euo pipefail

cd "$(dirname "$0")"
PROYECTO="$(cd .. && pwd)"
REPO="jcamacha/bioinspirados-agujero-negro"
MSG="${1:-actualizo la presentacion}"

if [ ! -f "$PROYECTO/index.html" ]; then
  echo "no encuentro $PROYECTO/index.html — corre construir_en.py primero" >&2
  exit 1
fi

cp "$PROYECTO/index.html" index.html

BASE=$(head -1 "$HOME/.git-credentials" | tr -d '\r\n' | sed 's/[[:space:]]*$//')
if [ -z "$BASE" ]; then
  echo "no hay credenciales en ~/.git-credentials" >&2
  exit 1
fi

git add -A
if git diff --cached --quiet; then
  echo "nada nuevo que publicar"
else
  git -c user.name="jcamacha" -c user.email="jcamacha@users.noreply.github.com" commit -q -m "$MSG"
fi

git remote set-url origin "${BASE}/${REPO}.git"
GIT_TERMINAL_PROMPT=0 git push origin main
git remote set-url origin "https://github.com/${REPO}.git"

echo "listo: https://jcamacha.github.io/bioinspirados-agujero-negro/"
