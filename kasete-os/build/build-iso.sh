#!/usr/bin/env bash
set -Eeuo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
SOURCE_PROFILE="$ROOT_DIR/archiso"
WORK_DIR="$ROOT_DIR/build/work"
OUT_DIR="$ROOT_DIR/build/out"
PROFILE_DIR="$WORK_DIR/profile"
TARGET_ROOT="$WORK_DIR/target-root"

die() { printf 'Kasete build: %s\n' "$*" >&2; exit 1; }

[[ -f /etc/arch-release ]] || die "execute este script em um host Arch Linux."
[[ "$(uname -m)" == "x86_64" ]] || die "esta primeira ISO suporta apenas x86_64."
[[ "$EUID" -eq 0 ]] || die "execute com sudo/root."

for tool in mkarchiso pacstrap mksquashfs rsync systemctl; do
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

# Archiso copies the overlay as root-owned files; create the systemd enablement
# links explicitly so that the Live user exists before SDDM starts.
LIVE_ROOT="$PROFILE_DIR/airootfs"
mkdir -p "$LIVE_ROOT/etc/systemd/system/multi-user.target.wants"
ln -sfn /usr/lib/systemd/system/sddm.service \
  "$LIVE_ROOT/etc/systemd/system/multi-user.target.wants/sddm.service"
ln -sfn /usr/lib/systemd/system/sddm.service \
  "$LIVE_ROOT/etc/systemd/system/display-manager.service"
ln -sfn /etc/systemd/system/kasete-live-user.service \
  "$LIVE_ROOT/etc/systemd/system/multi-user.target.wants/kasete-live-user.service"

printf '[2/6] Criando sistema-base instalado com linux-lts...\n'
pacstrap -C /etc/pacman.conf -K "$TARGET_ROOT" \
  base linux-lts linux-firmware networkmanager flatpak sudo sddm \
  grub efibootmgr dosfstools e2fsprogs btrfs-progs ntfs-3g

printf '[3/6] Aplicando configuração do sistema instalado...\n'
rsync -a "$SOURCE_PROFILE/target-rootfs/." "$TARGET_ROOT/"
if [[ -d "$SOURCE_PROFILE/overlay/usr/share/backgrounds/kasete" ]]; then
  install -d "$TARGET_ROOT/usr/share/backgrounds"
  rsync -a "$SOURCE_PROFILE/overlay/usr/share/backgrounds/" "$TARGET_ROOT/usr/share/backgrounds/"
fi
systemctl --root="$TARGET_ROOT" enable NetworkManager.service sddm.service kasete-flathub.service

printf '[4/6] Empacotando sistema-base para o Calamares...\n'
install -d "$PROFILE_DIR/airootfs/usr/share/kasete/install"
mksquashfs "$TARGET_ROOT" \
  "$PROFILE_DIR/airootfs/usr/share/kasete/install/base-rootfs.squashfs" \
  -noappend -comp zstd -Xcompression-level 10

printf '[5/6] Construindo a ISO...\n'
mkarchiso -v -w "$WORK_DIR/mkarchiso" -o "$OUT_DIR" "$PROFILE_DIR"

printf '[6/6] Artefatos gerados:\n'
find "$OUT_DIR" -maxdepth 1 -type f -name '*.iso' -printf '%p\n'
