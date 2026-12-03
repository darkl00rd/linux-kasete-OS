# Kasete OS

Camada de distribuição Arch-based sobre este fork do kernel Linux. O código do kernel na raiz permanece intacto.

## Perfil
- Pacman e Archiso; KDE Plasma e GNOME na mesma ISO.
- Calamares como instalador gráfico.
- Flatpak com Flathub configurado sem login obrigatório.
- Seleção opcional de apps por categoria.
- Drivers proprietários sob escolha explícita; drivers livres essenciais permanecem disponíveis.

## Build
Em uma instalação Arch Linux atualizada: `sudo pacman -S --needed archiso git`; depois `sudo ./distro/scripts/build-iso.sh`. A ISO será gravada em `out/`.

## Kernel fork-LTS: bloqueio conhecido
O fork atualmente tem somente a branch `master`, que é linha principal e não LTS. `build-kernel-lts.sh` exige `KASETE_KERNEL_LTS_REF` apontando para uma branch/tag LTS real e falha se ela não existir. Não rotulamos master como LTS. É necessário importar/portar o fork para uma série LTS antes de gerar a imagem final.

Esta é uma estrutura inicial ainda não compilada/testada. Valide a ISO em VM, UEFI/BIOS, Calamares, ambos os desktops e particionamento antes de uso real.
