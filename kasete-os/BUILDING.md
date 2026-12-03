# Compilação e testes

## Host

- Arch Linux x86_64.
- Privilégios root para `mkarchiso` e `pacstrap`.
- Acesso aos mirrors oficiais do Arch.
- Recomenda-se pelo menos 20 GiB livres para workdir, cache e saída.
- QEMU e OVMF para testes em máquina virtual.

```bash
sudo pacman -S --needed archiso arch-install-scripts squashfs-tools rsync qemu-system-x86 edk2-ovmf
```

## Gerar ISO

```bash
cd kasete-os
sudo ./build/build-iso.sh
```

O script usa o perfil Archiso `releng`, substitui a lista de pacotes pelo perfil Kasete, cria uma raiz mínima de destino com `pacstrap`, empacota essa raiz para o Calamares e chama `mkarchiso`.

O limite padrão é `KASETE_MAX_ISO_MIB=2048`. A verificação acontece depois da geração: se o ISO for maior que 2.048 MiB, o script termina com status de erro e reporta o tamanho. Ajustar a variável permite diagnosticar builds maiores, mas não altera a especificação aprovada.

A lista Live foi reduzida para priorizar KDE mínimo, Calamares, inventário básico de hardware e ZRAM. KDE/GNOME adicionais, categorias de apps e drivers são instalados via netinstall e por isso exigem conexão à rede durante a instalação.

## QEMU

```bash
sudo ./build/test-iso-qemu.sh build/out/KaseteOS-0.1.0-x86_64.iso
```

A VM usa 2 vCPUs e 4 GiB por padrão. RAM pode ser substituída com `KASETE_QEMU_RAM`; por exemplo `KASETE_QEMU_RAM=2048`.

## Checklist de validação

- [ ] ISO é gerada e fica abaixo de 2.048 MiB.
- [ ] Inicialização UEFI e BIOS testada.
- [ ] Sessão Live inicia com SDDM e usuário temporário.
- [ ] Calamares abre automaticamente e também pelo menu.
- [ ] Relatório de hardware mostra GPU e drivers PCI/USB.
- [ ] KDE instala e inicia.
- [ ] GNOME instala e inicia.
- [ ] É possível instalar ambos quando marcados.
- [ ] Pacman funciona no sistema instalado.
- [ ] Flathub aparece sem login após a rede ficar disponível.
- [ ] Drivers opcionais só são instalados quando o usuário marca um grupo.
- [ ] Sem drivers proprietários instalados automaticamente.
- [ ] Consumo em repouso é medido no KDE com 1 GiB como meta.
- [ ] O consumo no GNOME também é medido e documentado separadamente.

Uma compilação sem erro não prova que o instalador ou a instalação final funcionem. Registre os logs e teste em uma VM descartável antes de usar um disco real.
