#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
PROFILE="$ROOT/archiso"
for f in profiledef.sh packages.x86_64 pacman.conf; do
  [[ -s "$PROFILE/$f" ]] || { echo "Arquivo ausente/vazio: $f" >&2; exit 1; }
done
bash -n "$ROOT"/scripts/*.sh
python -m json.tool "$ROOT/config/apps.json" >/dev/null
echo "Checagens estáticas concluídas. Isto não substitui o build da ISO nem testes do Calamares."
