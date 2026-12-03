#!/usr/bin/env bash
iso_name="KaseteOS"
iso_label="KASETE_$(date +%Y%m)"
iso_publisher="Kasete OS"
iso_application="Kasete OS Live and Installer"
iso_version="0.1.0"
install_dir="kasete"
buildmodes=('iso')
bootmodes=('bios.syslinux' 'uefi.systemd-boot')
arch="x86_64"

# Spend more CPU during image creation to keep the distributed Live image small.
airootfs_image_type="squashfs"
airootfs_image_tool_options=(-comp zstd -Xcompression-level 15 -b 1M)

file_permissions=(
  ["/usr/local/bin/kasete-live-user"]="0:0:755"
  ["/usr/local/bin/kasete-driver-report"]="0:0:755"
  ["/usr/local/bin/kasete-memory-report"]="0:0:755"
  ["/etc/sudoers.d/10-kasete-installer"]="0:0:440"
)
