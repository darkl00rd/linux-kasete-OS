# Compilação e testes

## Host Arch Linux

- Arch Linux x86_64.
- Privilégios root para `mkarchiso` e `pacstrap`.
- Acesso aos mirrors oficiais do Arch.
- Espaço livre recomendado: pelo menos 20 GiB para workdir, cache e saída.
- QEMU e OVMF para testes em máquina virtual.

```bash
sudo pacman -S --needed archiso arch-install-scripts squashfs-tools rsync qemu-system-x86 edk2-ovmf
```

## Gerar ISO localmente

```bash
cd kasete-os
sudo ./build/build-iso.sh
```

O script usa o perfil Archiso `releng`, aplica a lista de pacotes Kasete, cria uma raiz mínima de destino com `pacstrap`, empacota essa raiz para o Calamares e chama `mkarchiso`. O resultado e o tamanho real da ISO são exibidos ao final. Não existe teto rígido de 2 GiB para a ISO.

## Gerar pelo GitHub Actions

Um workflow em `.github/workflows/kasete-iso.yml` constrói a ISO em um container Arch Linux quando a branch `kasete-os/bootstrap` recebe um push. O artefato fica disponível na página **Actions**, na execução mais recente, com o nome `kasete-os-iso`.

## QEMU

```bash
sudo ./build/test-iso-qemu.sh build/out/KaseteOS-0.1.0-x86_64.iso
```

A VM usa 2 vCPUs e 4 GiB por padrão. A RAM pode ser substituída com `KASETE_QEMU_RAM`; por exemplo `KASETE_QEMU_RAM=2048`.

## Metas de RAM

O orçamento de até 2 GiB é exclusivo do sistema essencial em uso normal e exclui aplicativos iniciados pelo usuário. A meta em repouso é até 1 GiB, sem aplicativos adicionais abertos.

Execute `kasete-memory-report` depois de reiniciar, entrar no desktop, aguardar cinco minutos sem abrir aplicativos e registrar MemAvailable, swap e os processos mais pesados. Repita no KDE e no GNOME; não misture consumo do Chrome, Discord, jogos ou outros programas do usuário na medição da base do sistema.

## Checklist de validação

- [ ] ISO é gerada sem erros.
- [ ] Inicialização UEFI e BIOS testada.
- [ ] Sessão Live inicia com SDDM e usuário temporário.
- [ ] Calamares abre automaticamente e também pelo menu.
- [ ] Relatório de hardware mostra GPU e dispositivos PCI/USB.
- [ ] KDE instala e inicia.
- [ ] GNOME instala e inicia.
- [ ] É possível instalar ambos quando marcados.
- [ ] Pacman funciona no sistema instalado.
- [ ] Flathub aparece sem login após a rede ficar disponível.
- [ ] Drivers opcionais só são instalados quando o usuário marca um grupo.
- [ ] Nenhum driver proprietário é instalado automaticamente.
- [ ] KDE fica dentro das metas de RAM ou as divergências ficam documentadas.
- [ ] GNOME também é medido separadamente.

Uma compilação sem erro não prova que o instalador ou a instalação final funcionem. Registre os logs e teste em uma VM descartável antes de usar um disco real.
