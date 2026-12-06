#!/bin/sh
set -eu

if ! grep -qx 'ID=debian' /etc/os-release || ! grep -qx 'VERSION_CODENAME=trixie' /etc/os-release; then
  echo "La compilación requiere Debian 13 (Trixie); usa una VM o contenedor Debian Trixie." >&2
  exit 1
fi

if [ "$(id -u)" -ne 0 ]; then
  echo "Ejecuta este script con sudo: sudo $0" >&2
  exit 1
fi

apt-get update
DEBIAN_FRONTEND=noninteractive apt-get install -y \
  live-build debootstrap squashfs-tools xorriso \
  grub-pc-bin grub-efi-amd64-bin mtools dosfstools \
  ca-certificates git
