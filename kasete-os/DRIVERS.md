# Relatório e instalação manual de drivers

## Política

O Kasete OS não deve instalar drivers proprietários nem escolher drivers de GPU automaticamente. O sistema mostra o hardware detectado e o usuário escolhe o grupo adequado no Calamares ou instala depois usando Pacman.

## Relatório

Na sessão Live e no sistema instalado, abra o menu **Kasete — Relatório de hardware** ou execute:

```bash
kasete-driver-report
```

O relatório lista dispositivos PCI/USB, classe de vídeo, identificadores PCI e o módulo do kernel associado quando o `lspci` fornece essa informação.

## Grupos opcionais no instalador

- **NVIDIA Open LTS:** instala o módulo aberto NVIDIA para GPUs suportadas, junto com headers do kernel LTS e utilitários. Não é apropriado a todos os modelos NVIDIA; GPUs antigas podem precisar de outro ramo e devem ser tratadas separadamente.
- **AMD:** componentes Mesa e Vulkan RADV para gráficos AMD.
- **Intel:** componentes Mesa, Vulkan Intel e aceleração de vídeo Intel.

Todos os grupos começam desmarcados. O relatório de hardware não marca opções no Calamares, não executa `pacman` e não muda o driver em uso.

Drivers de rede, áudio, Bluetooth e touchpad geralmente usam módulos do kernel e firmware. O inventário pode ajudar a identificar o dispositivo, mas não deve levar a instalar pacotes sem confirmar o modelo e o suporte.

## Limites conhecidos

A primeira versão detecta nomes/IDs PCI e USB; não é ainda um assistente que verifica automaticamente cada GPU contra a matriz de compatibilidade do fabricante. A escolha permanece deliberadamente manual. Depois da instalação, os drivers podem ser revistos ou removidos com Pacman.
