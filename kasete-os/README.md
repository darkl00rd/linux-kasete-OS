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
| Meta de RAM em repouso | até 1 GiB, objetivo de otimização a validar |
| Limite de ISO | 2 GiB (2.048 MiB), verificado pelo build |
| Drivers | identificar fabricante e oferecer escolha manual; nunca instalar extras automaticamente |
| Aplicativos | grupos opcionais no instalador, Pacman e Flatpak/Flathub |
| Flathub | remoto de sistema, sem exigir conta |
| Papel de parede | logo Kasete OS como padrão e duas imagens de pães como alternativas |

**Importante sobre desempenho:** 1 GiB em repouso é uma meta, não uma promessa. O resultado depende do hardware, firmware, serviços, sessão gráfica e versão dos pacotes. KDE será a sessão de referência para otimização; GNOME pode consumir mais. ZRAM ajuda durante pressão de memória, mas não reduz por si só o consumo em repouso.

**Importante sobre a ISO:** o limite de 2.048 MiB será aplicado pelo script de build. Os desktops instaláveis, drivers opcionais e grandes aplicativos são baixados durante a instalação pela rede, não incluídos todos na ISO. Se a imagem ultrapassar o limite, o build termina com erro e informa o tamanho.

## Build da ISO

Use um host Arch Linux x86_64 com acesso aos repositórios oficiais:

```bash
sudo pacman -S --needed archiso arch-install-scripts squashfs-tools rsync qemu-system-x86 edk2-ovmf
cd kasete-os
sudo ./build/build-iso.sh
```

O artefato é gravado em `build/out/`. Para alterar temporariamente o teto da ISO:

```bash
sudo KASETE_MAX_ISO_MIB=2048 ./build/build-iso.sh
```

## Teste em QEMU

```bash
sudo ./build/test-iso-qemu.sh build/out/KaseteOS-0.1.0-x86_64.iso
```

O teste de inicialização da Live usa 4 GiB por padrão. Para avaliar a sessão Live em uma VM com menos memória, por exemplo:

```bash
sudo KASETE_QEMU_RAM=2048 ./build/test-iso-qemu.sh build/out/KaseteOS-0.1.0-x86_64.iso
```

A meta de 1 GiB deve ser medida no sistema instalado, depois de iniciar a sessão escolhida, aguardar cinco minutos sem aplicativos abertos e registrar `free -h`, `zramctl` e os maiores processos. Não confunda memória em cache com memória indisponível.

## Drivers escolhidos pelo usuário

Abra **Kasete — Relatório de hardware** na sessão Live para identificar os dispositivos PCI/USB e o fabricante da GPU. Na etapa de aplicativos/drivers do Calamares, marque manualmente o grupo de fabricante correspondente. Nenhum driver adicional é pré-selecionado ou instalado sem escolha. A opção NVIDIA Open LTS aplica-se apenas às GPUs suportadas por essa versão do driver; hardware legado pode exigir uma decisão posterior.

## Estado do projeto

Este é um bootstrap de desenvolvimento, não uma ISO liberada. O build e a instalação completa ainda precisam ser executados em um host Arch e validados em QEMU e em hardware real.

Consulte [ARCHITECTURE.md](ARCHITECTURE.md), [BUILDING.md](BUILDING.md), [KERNEL-LTS.md](KERNEL-LTS.md) e [DRIVERS.md](DRIVERS.md).
