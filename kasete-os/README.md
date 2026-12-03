# Kasete OS

Kasete OS é uma distribuição desktop baseada em Arch Linux. O código do kernel que já existe na raiz deste repositório permanece separado do projeto da distribuição, que fica em `kasete-os/`.

## Especificações aprovadas

| Item | Decisão |
|---|---|
| Arquitetura | x86_64 |
| Base e pacotes | Arch Linux + Pacman |
| Sessão Live | KDE Plasma enxuto |
| Ambientes instaláveis | KDE Plasma e GNOME, escolhidos no Calamares |
| Instalador | Calamares |
| Kernel inicial | pacote oficial `linux-lts` do Arch |
| RAM essencial em repouso | meta de até 1 GiB |
| RAM essencial em uso normal | orçamento máximo de 2 GiB |
| Aplicativos do usuário | consumo adicional de Chrome, Discord, jogos etc. fica fora do orçamento do sistema-base |
| ISO | imagem enxuta, sem teto rígido de 2 GiB |
| Drivers | detectar fabricante e oferecer escolha manual; nunca instalar extras automaticamente |
| Aplicativos | grupos opcionais no instalador, Pacman e Flatpak/Flathub |
| Flathub | remoto de sistema, sem exigir conta |
| Papel de parede | logo Kasete OS como padrão e duas imagens de pães como alternativas |

## Política de memória

O objetivo é manter o sistema essencial em até 1 GiB de RAM em repouso. Em uso normal do desktop, o orçamento máximo para sistema operacional, sessão gráfica e serviços essenciais é 2 GiB. Aplicativos iniciados pelo usuário — como Chrome, Discord, jogos, Blender e semelhantes — acrescentam seu próprio consumo e não fazem parte desse orçamento.

Essas metas precisam ser medidas e validadas; não são garantias para todo hardware ou versão de desktop. KDE é a sessão de referência para otimização. GNOME pode consumir mais. ZRAM melhora a tolerância à pressão de memória, mas não reduz por si só o consumo em repouso.

## Build da ISO

Use um host Arch Linux x86_64 com acesso aos repositórios oficiais:

```bash
sudo pacman -S --needed archiso arch-install-scripts squashfs-tools rsync qemu-system-x86 edk2-ovmf
cd kasete-os
sudo ./build/build-iso.sh
```

O artefato é gravado em `build/out/`. A ISO é mantida enxuta, mas seu tamanho real depende dos pacotes Live e da compressão; não há teto artificial de 2 GiB.

O GitHub Actions também gera a ISO automaticamente em pushes para a branch `kasete-os/bootstrap` e publica o artefato `kasete-os-iso` na execução.

## Teste em QEMU

```bash
sudo ./build/test-iso-qemu.sh build/out/KaseteOS-0.1.0-x86_64.iso
```

A sessão Live pode ser testada com menos memória usando `KASETE_QEMU_RAM=2048`.

## Drivers escolhidos pelo usuário

Abra **Kasete — Relatório de hardware** na sessão Live para identificar os dispositivos PCI/USB e o fabricante da GPU. Na etapa de aplicativos/drivers do Calamares, marque manualmente o grupo de fabricante correspondente. A detecção é apenas informativa: não instala nem seleciona drivers automaticamente.

## Estado do projeto

Este é um bootstrap de desenvolvimento, não uma ISO liberada. O build e a instalação completa ainda precisam ser executados e validados em QEMU e em hardware real.

Consulte [ARCHITECTURE.md](ARCHITECTURE.md), [BUILDING.md](BUILDING.md), [DRIVERS.md](DRIVERS.md) e [KERNEL-LTS.md](KERNEL-LTS.md).
