#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"
PROFILE="$ROOT/distro/archiso"
OUT="$ROOT/out"
WORK="${KASETE_WORK_DIR:-$ROOT/.work}"
if [[ $EUID -ne 0 ]]; then echo "Execute com sudo: sudo $0" >&2; exit 1; fi
for cmd in mkarchiso pacman; do command -v "$cmd" >/dev/null || { echo "Dependência ausente: $cmd (instale archiso)" >&2; exit 1; }; done
[[ -f "$PROFILE/profiledef.sh" && -f "$PROFILE/packages.x86_64" ]] || { echo "Perfil archiso incompleto" >&2; exit 1; }
mkdir -p "$OUT" "$WORK"
mkarchiso -v -w "$WORK" -o "$OUT" "$PROFILE"
echo "Build concluído. Teste a ISO em uma VM antes de instalar em hardware."
