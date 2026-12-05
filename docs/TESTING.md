# Registro de pruebas

## 2026-12-05 — validación estática del prototipo

- `sh -n` sobre scripts y hook de locales: pasó.
- Parsing XML de SVG y configuraciones XFCE: pasó.
- Parsing YAML de Calamares y `branding.desc` con PyYAML: pasó.
- Presencia e integridad de PNG de logo, banner, bienvenida, escritorio y GRUB: comprobadas.
- Verificación de referencias a tema GTK, branding, instalador, página de bienvenida y `os-release`: pasó.
- `./scripts/validate.sh`: pasó localmente.
- Compilación live-build: **no ejecutada** en este entorno (no dispone de `live-build` ni es un host Debian 13 amd64 verificado).
- Arranque BIOS/UEFI, Calamares, sesión XFCE y LightDM: **pendientes de probar** en VM.

## Resultados de ISO/VM

| Fecha | Artefacto/commit | Entorno | Resultado | Evidencia |
|---|---|---|---|---|
| Pendiente | Pendiente | Pendiente | Pendiente | Pendiente |
