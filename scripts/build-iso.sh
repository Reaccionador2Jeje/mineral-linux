#!/bin/sh
set -eu

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
cd "$ROOT"

if ! grep -qx 'ID=debian' /etc/os-release || ! grep -qx 'VERSION_CODENAME=trixie' /etc/os-release; then
  echo "La compilación requiere Debian 13 (Trixie); usa una VM o contenedor Debian Trixie." >&2
  exit 1
fi
if ! command -v lb >/dev/null 2>&1; then
  echo "Falta live-build. Ejecuta: sudo ./scripts/install-build-deps.sh" >&2
  exit 1
fi
if [ "$(dpkg --print-architecture 2>/dev/null || true)" != "amd64" ]; then
  echo "La configuración inicial está dirigida a amd64." >&2
  exit 1
fi

if [ ! -f config/binary ]; then
  ./auto/config
fi

./scripts/validate.sh
run_lb() {
  if [ "$(id -u)" -eq 0 ]; then
    lb "$@"
  else
    sudo lb "$@"
  fi
}
run_lb clean --purge
run_lb build
printf '\nCompilación terminada. Revisa el archivo ISO generado y valida su checksum.\n'
