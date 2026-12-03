#!/usr/bin/env bash
set -Eeuo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
SOURCE_PROFILE="$ROOT_DIR/archiso"
WORK_DIR="$ROOT_DIR/build/work"
OUT_DIR="$ROOT_DIR/build/out"
PROFILE_DIR="$WORK_DIR/profile"
TARGET_ROOT="$WORK_DIR/target-root"
LOCAL_REPO_DIR="$ROOT_DIR/build/localrepo"

die() { printf 'Kasete build: %s\n' "$*" >&2; exit 1; }

[[ -f /etc/arch-release ]] || die "execute este script em um host Arch Linux."
[[ "$(uname -m)" == "x86_64" ]] || die "esta primeira ISO suporta apenas x86_64."
[[ "$EUID" -eq 0 ]] || die "execute com sudo/root."
[[ -d "$LOCAL_REPO_DIR" ]] || die "repositório local não encontrado em $LOCAL_REPO_DIR. Construa o pacote AUR Calamares antes."

shopt -s nullglob
CALAMARES_PACKAGES=("$LOCAL_REPO_DIR"/calamares-*.pkg.tar.zst)
(( ${#CALAMARES_PACKAGES[@]} > 0 )) || die "pacote Calamares compilado não encontrado em $LOCAL_REPO_DIR."
[[ -f "$LOCAL_REPO_DIR/kasete-local.db" || -f "$LOCAL_REPO_DIR/kasete-local.db.tar.gz" || -f "$LOCAL_REPO_DIR/kasete-local.db.tar.zst" ]] || die "banco do repositório local kasete-local não encontrado."

for tool in mkarchiso pacstrap mksquashfs rsync systemctl stat; do
  command -v "$tool" >/dev/null 2>&1 || die "ferramenta ausente: $tool"
done

RELENG_PROFILE="/usr/share/archiso/configs/releng"
[[ -d "$RELENG_PROFILE" ]] || die "perfil releng não encontrado. Instale o pacote archiso."

mkdir -p "$WORK_DIR" "$OUT_DIR"
rm -rf "$PROFILE_DIR" "$TARGET_ROOT"
mkdir -p "$PROFILE_DIR" "$TARGET_ROOT"

printf '[1/6] Copiando perfil oficial do Archiso...\n'
cp -a "$RELENG_PROFILE/." "$PROFILE_DIR/"
install -m 0644 "$SOURCE_PROFILE/profiledef.sh" "$PROFILE_DIR/profiledef.sh"
install -m 0644 "$SOURCE_PROFILE/packages.x86_64" "$PROFILE_DIR/packages.x86_64"
rsync -a "$SOURCE_PROFILE/overlay/." "$PROFILE_DIR/airootfs/"

# Calamares is built from AUR in CI and exposed through a temporary local
# Pacman repository. The base install does not include the installer itself.
cat >> "$PROFILE_DIR/pacman.conf" <<PACMAN_REPO

[kasete-local]
SigLevel = Optional TrustAll
Server = file://$LOCAL_REPO_DIR
PACMAN_REPO

# Bring up networking so the user can connect before package selection in Calamares.
LIVE_ROOT="$PROFILE_DIR/airootfs"
mkdir -p "$LIVE_ROOT/etc/systemd/system/multi-user.target.wants"
mkdir -p "$LIVE_ROOT/etc/systemd/system/network-online.target.wants"
ln -sfn /usr/lib/systemd/system/sddm.service \
  "$LIVE_ROOT/etc/systemd/system/multi-user.target.wants/sddm.service"
ln -sfn /usr/lib/systemd/system/sddm.service \
  "$LIVE_ROOT/etc/systemd/system/display-manager.service"
ln -sfn /usr/lib/systemd/system/NetworkManager.service \
  "$LIVE_ROOT/etc/systemd/system/multi-user.target.wants/NetworkManager.service"
ln -sfn /usr/lib/systemd/system/NetworkManager-wait-online.service \
  "$LIVE_ROOT/etc/systemd/system/network-online.target.wants/NetworkManager-wait-online.service"
ln -sfn /etc/systemd/system/kasete-live-user.service \
  "$LIVE_ROOT/etc/systemd/system/multi-user.target.wants/kasete-live-user.service"

printf '[2/6] Criando sistema-base instalado com linux-lts e ZRAM...\n'
pacstrap -C /etc/pacman.conf -K "$TARGET_ROOT" \
  base linux-lts linux-firmware networkmanager flatpak sudo sddm \
  zram-generator pciutils usbutils grub efibootmgr \
  dosfstools e2fsprogs btrfs-progs ntfs-3g

printf '[3/6] Aplicando configuração do sistema instalado...\n'
rsync -a "$SOURCE_PROFILE/target-rootfs/." "$TARGET_ROOT/"
if [[ -d "$SOURCE_PROFILE/overlay/usr/share/backgrounds/kasete" ]]; then
  install -d "$TARGET_ROOT/usr/share/backgrounds"
  rsync -a "$SOURCE_PROFILE/overlay/usr/share/backgrounds/" "$TARGET_ROOT/usr/share/backgrounds/"
fi
systemctl --root="$TARGET_ROOT" enable NetworkManager.service NetworkManager-wait-online.service sddm.service kasete-flathub.service

printf '[4/6] Empacotando sistema-base para o Calamares...\n'
install -d "$PROFILE_DIR/airootfs/usr/share/kasete/install"
mksquashfs "$TARGET_ROOT" \
  "$PROFILE_DIR/airootfs/usr/share/kasete/install/base-rootfs.squashfs" \
  -noappend -comp zstd -Xcompression-level 15 -b 1M

printf '[5/6] Construindo a ISO...\n'
mkarchiso -v -w "$WORK_DIR/mkarchiso" -o "$OUT_DIR" "$PROFILE_DIR"

printf '[6/6] ISO(s) gerada(s):\n'
mapfile -d '' ISO_FILES < <(find "$OUT_DIR" -maxdepth 1 -type f -name '*.iso' -print0)
(( ${#ISO_FILES[@]} > 0 )) || die "mkarchiso terminou sem gerar nenhum arquivo .iso."
for iso in "${ISO_FILES[@]}"; do
  size_bytes="$(stat -c '%s' "$iso")"
  size_mib=$(( (size_bytes + 1024 * 1024 - 1) / (1024 * 1024) ))
  printf 'ISO: %s — %s MiB (%s bytes)\n' "$iso" "$size_mib" "$size_bytes"
done
printf 'Build concluído. O tamanho da ISO é informativo; o orçamento de 2 GiB se aplica à RAM essencial, não à imagem.\n'
