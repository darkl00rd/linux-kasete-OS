#!/usr/bin/env bash
set -Eeuo pipefail

if [[ $# -ne 1 ]]; then
  echo "Uso: $0 /caminho/para/KaseteOS.iso" >&2
  exit 2
fi

ISO="$(realpath "$1")"
[[ -f "$ISO" ]] || { echo "ISO não encontrada: $ISO" >&2; exit 1; }
command -v qemu-system-x86_64 >/dev/null 2>&1 || {
  echo "Instale qemu-system-x86." >&2
  exit 1
}

RAM="${KASETE_QEMU_RAM:-4096}"
CPUS="${KASETE_QEMU_CPUS:-2}"
QEMU=(qemu-system-x86_64 -machine q35 -m "$RAM" -smp "$CPUS" -cdrom "$ISO" -boot order=d -nic user,model=virtio-net-pci -device virtio-vga)

if [[ -e /dev/kvm ]]; then
  QEMU+=(-enable-kvm)
fi

OVMF_CODE=""
OVMF_VARS=""
for base in /usr/share/edk2/x64 /usr/share/edk2-ovmf/x64 /usr/share/OVMF; do
  if [[ -f "$base/OVMF_CODE.4m.fd" ]]; then
    OVMF_CODE="$base/OVMF_CODE.4m.fd"
    OVMF_VARS="$base/OVMF_VARS.4m.fd"
    break
  elif [[ -f "$base/OVMF_CODE.fd" ]]; then
    OVMF_CODE="$base/OVMF_CODE.fd"
    OVMF_VARS="$base/OVMF_VARS.fd"
    break
  fi
done

if [[ -n "$OVMF_CODE" ]]; then
  VARS_COPY="$(mktemp --suffix=.fd)"
  trap 'rm -f "$VARS_COPY"' EXIT
  cp "$OVMF_VARS" "$VARS_COPY"
  QEMU+=(-drive "if=pflash,format=raw,readonly=on,file=$OVMF_CODE" -drive "if=pflash,format=raw,file=$VARS_COPY")
else
  echo "OVMF não encontrado; iniciando teste BIOS." >&2
fi

exec "${QEMU[@]}"
