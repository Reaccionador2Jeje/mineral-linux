# Construir una ISO de prueba

## Requisitos

- Debian 13 «Trixie» amd64 en una VM o equipo dedicado.
- Conexión a Internet y alrededor de 20 GB libres para paquetes, caché y artefactos.
- Permisos de administrador para instalar dependencias; la compilación puede iniciarse como usuario normal.

## Preparación

```bash
sudo ./scripts/install-build-deps.sh
```

## Compilación

```bash
./scripts/build-iso.sh

# Ejecuta validaciones locales sin compilar la ISO:
./scripts/validate.sh
python3 scripts/validate-packages.py
```

El resultado de live-build debe aparecer en el directorio del proyecto con extensión `.iso`. La primera compilación puede tardar bastante y descargar varios GB. `validate-packages.py` descarga y cachea índices oficiales HTTPS de Debian Trixie amd64 para detectar paquetes mal escritos o ausentes; comprueba nombres, no resuelve dependencias ni sustituye el build real.

También hay un workflow manual **Build Mineral Linux ISO** en GitHub Actions. Compila dentro de un contenedor Debian 13 «Trixie» con permisos para las operaciones de montaje de `live-build`, usando la misma versión que el proyecto requiere. Solo corre al iniciarlo desde la pestaña Actions y confirmar explícitamente que genera una ISO experimental; sube un artefacto temporal con ISO y SHA256. No publica una release ni prueba el arranque automáticamente.

## Pruebas mínimas antes de instalar en hardware

1. Validar el arranque UEFI y BIOS en QEMU/VirtualBox.
2. Confirmar idioma, teclado, red, audio, vídeo, suspensión y usuario live.
3. Probar navegación web, ofimática e instalación/actualización de paquetes.
4. Verificar la integridad de la ISO y probar Calamares en una VM desechable con disco virtual.
5. Registrar modelo de VM, comandos, logs, fecha y resultados en `docs/TESTING.md`.

## Advertencias

El repositorio ya incorpora `calamares-settings-debian`, una secuencia inicial de módulos con branding Mineral, icono de escritorio y plantillas GRUB para BIOS/UEFI. También incluye Plymouth `two-step` con recursos propios y un tema GRUB para el sistema instalado. Eso no equivale a un instalador validado: hay que compilar la ISO y completar el flujo en una VM desechable, incluyendo particionado, arranque, primer inicio y red. No instalar sobre discos con datos.
