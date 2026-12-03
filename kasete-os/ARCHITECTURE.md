# Arquitetura do Kasete OS

## Separação do kernel

O código-fonte Linux na raiz do repositório não é alterado pelo build da distribuição. A implementação da distribuição fica em `kasete-os/`:

- `archiso/`: perfil Live, configurações Calamares e overlays.
- `build/`: build de ISO e inicialização em QEMU.
- `wallpapers/`: importação das imagens de identidade visual.

## Sessão Live e instalação

A sessão Live usa somente um KDE Plasma mínimo. O SDDM inicia a conta temporária `kasete-live` automaticamente e o Calamares é iniciado pela sessão. O ambiente GNOME não é carregado na Live; ele é uma opção do sistema instalado, reduzindo o conjunto de pacotes Live.

O sistema instalado começa em uma raiz mínima com kernel LTS, firmware, rede, Pacman e Flatpak. O Calamares usa o módulo `netinstall` para instalar os desktops, utilitários e drivers selecionados. O módulo `packages` processa as escolhas depois de `netinstall`.

## Política de RAM

- **Até 1 GiB em repouso:** meta para o sistema essencial, sem aplicativos do usuário abertos.
- **Até 2 GiB em uso normal:** orçamento para kernel, serviços essenciais, display manager e um desktop Kasete.
- **Fora do orçamento:** Chrome, Discord, navegadores adicionais, jogos, Blender e outros aplicativos iniciados pelo usuário.

As medidas devem ser feitas no sistema instalado, após login e cinco minutos de repouso, sem aplicativos adicionais. Registrar MemAvailable e RSS dos processos. Não contar cache recuperável como memória obrigatoriamente ocupada.

ZRAM melhora a tolerância à pressão de memória. Não reduz diretamente o consumo idle medido. A sessão de referência para otimização é KDE Plasma; GNOME será medido separadamente.

## Limite da imagem

A ISO é mantida enxuta, mas não há teto rígido de 2 GiB. O número de 2 GiB se refere exclusivamente ao orçamento de RAM do sistema essencial em uso normal.

## Detecção e escolha de drivers

O app `Kasete — Relatório de hardware` usa `lspci` e `lsusb` para listar dispositivos e identificar fabricantes comuns de GPU (NVIDIA, AMD e Intel). O Calamares apresenta grupos opcionais por fabricante. A detecção é informativa: não instala nem seleciona drivers automaticamente. O usuário consulta o relatório e marca o grupo adequado.
