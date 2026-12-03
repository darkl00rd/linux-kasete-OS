# Arquitetura do Kasete OS

## Separação do kernel

O código-fonte Linux na raiz do repositório não é alterado pelo build da distribuição. A implementação da distribuição fica em `kasete-os/`:

- `archiso/`: perfil Live, configurações Calamares e overlays.
- `build/`: build de ISO e inicialização em QEMU.
- `wallpapers/`: importação das imagens de identidade visual.

## Sessão Live e instalação

A sessão Live usa somente um KDE Plasma mínimo. O SDDM inicia a conta temporária `kasete-live` automaticamente e o Calamares é iniciado pela sessão. O ambiente GNOME não é carregado na Live; ele é uma opção do sistema instalado, reduzindo o conjunto de pacotes e o consumo da mídia.

O sistema instalado começa em uma raiz mínima com kernel LTS, firmware, rede, Pacman e Flatpak. O Calamares usa o módulo `netinstall` para instalar os desktops, utilitários e drivers selecionados. O módulo `packages` executa as operações escolhidas depois de `netinstall`.

## KDE e GNOME

O instalador apresenta KDE Plasma (selecionado por padrão) e GNOME como opções independentes. O usuário pode instalar um ambiente ou ambos. Não existe nesta versão uma regra de seleção exclusiva do tipo botão de rádio; caso somente um ambiente seja desejado, deixe o outro desmarcado.

## Orçamento de memória

A meta aprovada é até 1 GiB em repouso, medida no sistema instalado e sem aplicativos abertos. É um objetivo de engenharia a ser testado, não uma garantia para todo hardware. A sessão de referência para otimização é KDE Plasma; GNOME pode ultrapassar a meta dependendo da versão e dos serviços habilitados.

Medidas de redução de carga:
- manter GNOME fora da sessão Live;
- iniciar somente um ambiente gráfico por vez;
- não instalar aplicativos opcionais por padrão;
- manter a indexação de arquivos Baloo desligada no perfil inicial do usuário;
- instalar `zram-generator` com limite configurado, para melhorar a tolerância a pressão de memória;
- evitar serviços em segundo plano que não sejam necessários.

ZRAM usa parte da memória física como swap comprimido. Ela não diminui diretamente o consumo idle medido; serve para reduzir falhas por falta de memória sob carga.

## Limite da imagem

A ISO tem um limite de 2.048 MiB. Os desktops de destino, grupos de aplicativos e drivers opcionais ficam fora da sessão Live e são baixados durante o processo de instalação. O script verifica o tamanho real do artefato e falha se exceder o teto. A compressão não garante por si só que o limite será atingido; a lista de pacotes Live deve continuar enxuta.

## Detecção e escolha de drivers

O app `Kasete — Relatório de hardware` usa `lspci` e `lsusb` para listar dispositivos e identificar fabricantes comuns de GPU (NVIDIA, AMD e Intel). O Calamares apresenta grupos opcionais de driver por fabricante. A detecção é informativa: não instala nem seleciona drivers automaticamente. O usuário confere o relatório e escolhe o grupo manualmente.
