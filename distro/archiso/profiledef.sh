#!/usr/bin/env bash
iso_name="kasete"
iso_label="KASETE_$(date +%Y%m)"
iso_publisher="Kasete OS"
iso_application="Kasete OS Live/Installer"
iso_version="$(date +%Y.%m.%d)"
install_dir="kasete"
buildmodes=("iso")
bootmodes=("uefi-x64.systemd-boot" "bios.syslinux")
arch=("x86_64")
pacman_conf="pacman.conf"
airootfs_image_type="squashfs"
airootfs_image_tool_options=("-comp" "zstd" "-Xcompression-level" "8")
file_permissions=( ["/etc/shadow"]="0:0:400" ["/root"]="0:0:750" )
