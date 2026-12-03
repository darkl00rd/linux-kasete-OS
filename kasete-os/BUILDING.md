# Building and testing

## Host requirements

- Arch Linux x86_64 host
- Root privileges for `mkarchiso` and `pacstrap`
- Working Arch package mirrors and internet access
- At least 20 GiB free space recommended for work files and ISO output
- QEMU and OVMF for virtual-machine testing

Install tools:

```bash
sudo pacman -S --needed archiso arch-install-scripts squashfs-tools rsync qemu-system-x86 edk2-ovmf
```

## Build an ISO

```bash
cd kasete-os
sudo ./build/build-iso.sh
```

The build script starts from the installed Archiso `releng` profile, overlays Kasete configuration, creates a minimal target root with `pacstrap`, compresses it for Calamares, and calls `mkarchiso`.

Build output is written to `build/out/`. Temporary work files are written to `build/work/`.

## QEMU test

```bash
sudo ./build/test-iso-qemu.sh build/out/KaseteOS-0.1.0-x86_64.iso
```

The QEMU script prefers UEFI/OVMF when firmware files are installed. Otherwise it starts a BIOS-based VM. The default virtual hardware is 2 vCPUs and 4 GiB RAM.

## Acceptance checklist

- [ ] ISO is created with no mkarchiso errors.
- [ ] ISO boots in UEFI mode.
- [ ] ISO boots in BIOS mode (if BIOS boot is retained).
- [ ] SDDM starts the temporary Live account automatically.
- [ ] Calamares opens automatically and can be opened again from the menu.
- [ ] Disk partitioning works in a disposable VM.
- [ ] Base system installs and reboots from the virtual disk.
- [ ] LTS kernel boots after installation.
- [ ] KDE Plasma and GNOME package choices work.
- [ ] Pacman works and Flathub remote is added after first networked boot.
- [ ] Optional app groups install and unselected groups remain absent.
- [ ] No proprietary driver is installed without user selection.

A build command alone is not evidence that these tests passed. Record the QEMU result and logs before declaring an ISO release-ready.
