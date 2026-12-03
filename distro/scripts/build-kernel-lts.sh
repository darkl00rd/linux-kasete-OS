#!/usr/bin/env bash
set -Eeuo pipefail
REPO_URL="${KASETE_KERNEL_REPO:-https://github.com/darkl00rd/linux-kasete-OS.git}"
REF="${KASETE_KERNEL_LTS_REF:-}"
DEST="${KASETE_KERNEL_WORKDIR:-$PWD/.kernel-work}"
if [[ -z "$REF" ]]; then
  echo "Defina KASETE_KERNEL_LTS_REF para uma branch/tag LTS existente no fork." >&2
  echo "O fork atualmente publica somente master; ela não é uma ref LTS." >&2
  exit 2
fi
mkdir -p "$DEST"
if [[ ! -d "$DEST/.git" ]]; then git clone --filter=blob:none "$REPO_URL" "$DEST"; fi
git -C "$DEST" fetch --all --tags --prune
git -C "$DEST" rev-parse --verify "$REF^{commit}" >/dev/null
git -C "$DEST" checkout --detach "$REF"
echo "Fonte selecionada: $(git -C "$DEST" describe --always --dirty)"
echo "Ainda falta integrar config e empacotamento makepkg do kernel LTS."
