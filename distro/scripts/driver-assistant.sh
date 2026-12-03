#!/usr/bin/env bash
set -Eeuo pipefail
echo "Kasete OS — diagnóstico de hardware"
command -v lspci >/dev/null && lspci -nnk || true
command -v lsusb >/dev/null && lsusb || true
echo
echo "Drivers proprietários NÃO serão instalados automaticamente."
echo "Analise o hardware e instale somente o pacote apropriado."
echo "AMD/Intel: prefira drivers livres do kernel e Mesa."
echo "NVIDIA: avalie o pacote correspondente à versão do kernel instalada."
echo "Não remova linux-firmware sem verificar dependências de Wi-Fi/GPU."
