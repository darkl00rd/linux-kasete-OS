# Kasete OS architecture

## Repository layout

The upstream Linux source remains at the repository root. The distribution implementation lives in this directory:

- `archiso/`: live ISO profile, Calamares configuration, and filesystem overlays
- `build/`: ISO assembly and virtual-machine test scripts
- `wallpapers/`: instructions for importing the supplied artwork

This separation prevents distribution files from being mixed into the kernel's Kbuild tree.

## Live environment

The live image uses a minimal KDE Plasma session to keep the installer environment predictable. SDDM automatically signs in to the temporary `kasete-live` account, and the XDG autostart entry launches Calamares.

The installed operating system is assembled from a separate minimal root filesystem. Calamares unpacks that filesystem to the selected disk, then offers optional package groups. This avoids installing the full Live desktop and installer toolchain into the user's system.

## Desktop choices

The Calamares netinstall catalog offers KDE Plasma and GNOME package groups. KDE is preselected as the initial default; GNOME can be selected instead. The prototype currently allows both groups to be selected together, so exclusive one-desktop selection still needs a dedicated UI/configuration pass.

## Memory and services

The design avoids shipping both desktop environments in the Live session. Only one light KDE session is loaded while installing. Optional applications are not installed unless selected. Background services should be enabled only when needed.

## Hardware and drivers

The image includes the standard LTS kernel and firmware package for basic device compatibility. It does not run a proprietary-driver detection/installation routine. Optional vendor drivers remain a deliberate user action after installation.
