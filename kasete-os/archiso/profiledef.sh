#!/usr/bin/env bash
# shellcheck disable=SC2034
iso_name="KaseteOS"
iso_label="KASETE_$(date --date="@${SOURCE_DATE_EPOCH:-$(date +%s)}" +%Y%m)"
iso_publisher="Kasete OS"
iso_application="Kasete OS Live/Installer"
iso_version="0.1.0"
install_dir="kasete"
arch="x86_64"
pacman_conf="pacman.conf"
bootmodes=('bios.syslinux' 'uefi.systemd-boot')
airootfs_image_type="squashfs"
airootfs_image_tool_options=('-comp' 'xz' '-b' '1M' '-Xdict-size' '1M')
bootstrap_tarball_compression=('zstd' '-c' '-T0' '--auto-threads=logical' '--long' '-19')

file_permissions=(
  ["/etc/shadow"]="0:0:400"
  ["/root"]="0:0:750"
  ["/usr/local/bin/kasete-live-user"]="0:0:755"
  ["/usr/local/bin/kasete-driver-report"]="0:0:755"
  ["/usr/local/bin/kasete-memory-report"]="0:0:755"
  ["/etc/sudoers.d/10-kasete-installer"]="0:0:440"
)
