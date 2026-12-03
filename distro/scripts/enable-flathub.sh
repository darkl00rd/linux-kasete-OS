#!/usr/bin/env bash
set -Eeuo pipefail
if [[ $EUID -eq 0 ]]; then
  flatpak remote-add --if-not-exists --system flathub https://flathub.org/repo/flathub.flatpakrepo
else
  flatpak remote-add --if-not-exists --user flathub https://flathub.org/repo/flathub.flatpakrepo
fi
echo "Flathub habilitado. Não é necessário login para instalar aplicativos gratuitos."
