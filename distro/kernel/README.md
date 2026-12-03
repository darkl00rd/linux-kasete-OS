# Kernel Kasete fork-LTS

O fork na raiz atualmente não oferece uma branch/tag LTS identificável; a branch master acompanha uma linha mainline. Portanto, o perfil ISO não declara nem instala falsamente esse código como LTS.

Antes de habilitar o kernel customizado:
1. Escolher uma série LTS suportada e importar/rebasear as alterações do fork nela.
2. Publicar uma ref explícita no Git remoto (por exemplo, kasete-6.12.y).
3. Criar um pacote Arch linux-kasete-lts com pkgbase, módulos, initramfs e headers correspondentes.
4. Substituir o pacote linux do perfil archiso pelo pacote local e testar boot em UEFI/BIOS e hardware representativo.

Não use master como substituto de LTS. O script build-kernel-lts.sh exige KASETE_KERNEL_LTS_REF e valida a ref; ele ainda não empacota nem compila o kernel.
