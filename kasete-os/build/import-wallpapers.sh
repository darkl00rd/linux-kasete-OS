#!/usr/bin/env bash
set -Eeuo pipefail

if [[ $# -ne 3 ]]; then
  cat >&2 <<'USAGE'
Uso:
  ./build/import-wallpapers.sh LOGO.webp PAO-TEXTURA.jpeg PAO-CESTO.webp

Argumentos são os três arquivos de imagem enviados para o projeto:
  1. Logo Kasete OS com fundo gradiente (papel de parede principal)
  2. Foto de pães (alternativo)
  3. Foto dos pães no cesto (alternativo)
USAGE
  exit 2
fi

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
DEST="$ROOT_DIR/archiso/overlay/usr/share/backgrounds/kasete"
mkdir -p "$DEST"

install -m 0644 "$1" "$DEST/kasete-logo.webp"
install -m 0644 "$2" "$DEST/kasete-paes-textura.jpeg"
install -m 0644 "$3" "$DEST/kasete-paes-cesto.webp"

printf 'Papéis de parede copiados para %s\n' "$DEST"
