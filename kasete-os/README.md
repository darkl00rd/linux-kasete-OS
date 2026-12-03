# Kasete OS

Kasete OS is an Arch-based desktop distribution built alongside the Linux kernel source mirror in this repository. Distribution work is isolated under `kasete-os/`; the upstream kernel source at the repository root is not rewritten by the ISO build.

## Initial design

- **Architecture:** x86_64
- **Base:** Arch Linux / Pacman
- **Live desktop:** lightweight KDE Plasma session
- **Install choices:** KDE Plasma or GNOME, with optional software categories
- **Installer:** Calamares
- **Default installed kernel:** Arch `linux-lts` (6.18 LTS line at the initial bootstrap)
- **Application delivery:** Pacman plus Flatpak/Flathub, without an account requirement
- **Driver policy:** no proprietary driver auto-installation; the user chooses additional drivers
- **Branding:** the three user-supplied bread/Kasete images are intended as selectable wallpapers

## Build

The ISO must be built on an Arch Linux x86_64 machine with root privileges. Install the build tools first:

```bash
sudo pacman -S --needed archiso arch-install-scripts squashfs-tools rsync qemu-system-x86 edk2-ovmf
```

Then build:

```bash
cd kasete-os
sudo ./build/build-iso.sh
```

The generated ISO is placed in `build/out/`.

To boot it in QEMU:

```bash
sudo ./build/test-iso-qemu.sh build/out/KaseteOS-0.1.0-x86_64.iso
```

The exact ISO filename is printed by the build script.

## Status

This is the first reproducible project scaffold, not a released or validated distribution. The scripts assemble an Archiso profile, a small LTS installation root, a Calamares Live session, and a QEMU launch command. A successful ISO build and an end-to-end installation test still need to be run on an Arch Linux build host.

See [ARCHITECTURE.md](ARCHITECTURE.md), [KERNEL-LTS.md](KERNEL-LTS.md), and [BUILDING.md](BUILDING.md).
