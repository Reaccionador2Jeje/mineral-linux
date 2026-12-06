# Registro de pruebas

## 2026-12-05 — validación estática del prototipo

- `sh -n` sobre scripts y hook de locales: pasó.
- Parsing XML de SVG y configuraciones XFCE: pasó.
- Parsing YAML de Calamares y `branding.desc` con PyYAML: pasó.
- Presencia e integridad de PNG de logo, banner, bienvenida, escritorio y GRUB: comprobadas.
- Verificación de referencias a tema GTK, Calamares, Plymouth, GRUB instalado, página de bienvenida y `os-release`: pasó.
- Configuración de Plymouth preserva el plugin Debian `two-step`, que incluye el diálogo de contraseña; esto solo está revisado estáticamente, no se ha probado con disco cifrado.
- `./scripts/validate.sh`: pasó localmente.
- Compilación live-build: **no ejecutada** en este entorno (no dispone de `live-build` ni es un host Debian 13 amd64 verificado).
- Arranque BIOS/UEFI, Calamares, sesión XFCE y LightDM: **pendientes de probar** en VM.

## Pruebas pendientes del gestor de paquetes

- [ ] Desde el menú de aplicaciones, abrir **Gestor de paquetes de Mineral Linux** y confirmar que aparece la solicitud gráfica de autenticación.
- [ ] En una VM desechable, actualizar la lista de paquetes, revisar la propuesta de cambios e instalar/quitar un paquete pequeño de prueba.
- [ ] Confirmar que no se ejecutan cambios antes de aceptarlos y que las operaciones de una sesión Live desaparecen al reiniciar.

## Resultados de ISO/VM

| Fecha | Artefacto/commit | Entorno | Resultado | Evidencia |
|---|---|---|---|---|
| Pendiente | Pendiente | Pendiente | Pendiente | Pendiente |
