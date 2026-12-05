# Construir una ISO de prueba

## Requisitos

- Debian 13 «Trixie» amd64 en una VM o equipo dedicado.
- Conexión a Internet y alrededor de 20 GB libres para paquetes, caché y artefactos.
- Permisos de administrador para instalar dependencias.

## Preparación

```bash
sudo ./scripts/install-build-deps.sh
```

## Compilación

```bash
./scripts/build-iso.sh
```

El resultado de live-build debe aparecer en el directorio del proyecto con extensión `.iso`. La primera compilación puede tardar bastante y descargar varios GB.

## Pruebas mínimas antes de instalar en hardware

1. Validar el arranque UEFI y BIOS en QEMU/VirtualBox.
2. Confirmar idioma, teclado, red, audio, vídeo, suspensión y usuario live.
3. Probar navegación web, ofimática e instalación/actualización de paquetes.
4. Verificar la integridad de la ISO y probar Calamares en una VM desechable con disco virtual.
5. Registrar modelo de VM, comandos, logs, fecha y resultados en `docs/TESTING.md`.

## Advertencias

Esta configuración inicial aún no incluye un perfil completo de Calamares ni una suite de pruebas. Aunque `calamares` aparece en la selección de paquetes, el instalador no se debe considerar funcional hasta que se añadan sus módulos/configuración y se valide el flujo completo en una VM. La configuración de GRUB también requiere validación en la ISO resultante.
