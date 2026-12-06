# Registro de pruebas

## 2026-12-05 — validación estática del prototipo

- `sh -n` sobre scripts y hook de locales: pasó.
- Parsing XML de SVG y configuraciones XFCE: pasó.
- Parsing YAML de Calamares y `branding.desc` con PyYAML: pasó.
- Presencia e integridad de PNG de logo, banner, bienvenida, escritorio y GRUB: comprobadas.
- Verificación de referencias a tema GTK, Calamares, Plymouth, GRUB instalado, página de bienvenida y `os-release`: pasó.
- Configuración de Plymouth preserva el plugin Debian `two-step`, que incluye el diálogo de contraseña; esto solo está revisado estáticamente, no se ha probado con disco cifrado.
- `./scripts/validate.sh`: pasó localmente.
- En ese momento, la compilación live-build no se había ejecutado en el entorno local; después se generó la ISO con GitHub Actions.

## 2026-12-06 — compilación y arranque de la ISO experimental

- Workflow manual de compilación de ISO #2: terminó correctamente; artefacto publicado en [Mineral Linux Núcleo 0.1 · Experimental 1](https://github.com/Reaccionador2Jeje/mineral-linux/releases/tag/v0.1.0-experimental.1).
- SHA256 del artefacto descargado para diagnóstico: validado contra `mineral-linux.sha256`.
- Prueba BIOS en QEMU con la ISO original: el arranque pasó GRUB, cargó kernel e initrd y llegó al splash animado de Plymouth. Esto comprueba que la imagen puede arrancar en una BIOS virtual genérica; no certifica hardware físico ni Ventoy.
- En una prueba física por Ventoy, el usuario recibió `error: invalid magic number` y `you need to load the kernel first`. La misma imagen arranca en QEMU; el problema queda acotado a la ruta de arranque Ventoy/equipo y no justifica regenerar o volver a descargar la ISO sin una prueba adicional.
- La captura de Calamares en QEMU/KVM mostró un aviso de memoria insuficiente; el instalador indicó un mínimo de 1 GiB de RAM.
- La compilación y el inicio de Calamares no garantizan compatibilidad con todo hardware ni cubren todas las combinaciones de particionado, instalación y discos cifrados.

## Pruebas pendientes del gestor de paquetes

- [ ] Desde el menú de aplicaciones, abrir **Gestor de paquetes de Mineral Linux** y confirmar que aparece la solicitud gráfica de autenticación.
- [ ] En una VM desechable, actualizar la lista de paquetes, revisar la propuesta de cambios e instalar/quitar un paquete pequeño de prueba.
- [ ] Confirmar que no se ejecutan cambios antes de aceptarlos y que las operaciones de una sesión Live desaparecen al reiniciar.

## Resultados de ISO/VM

| Fecha | Artefacto/commit | Entorno | Resultado | Evidencia |
|---|---|---|---|---|
| 2026-12-06 | `v0.1.0-experimental.1` | QEMU BIOS virtual | Pasó GRUB, cargó kernel/initrd y mostró Plymouth | [Diagnóstico de arranque](https://github.com/Reaccionador2Jeje/mineral-linux/actions/runs/47689170104) |
| 2026-12-06 | `v0.1.0-experimental.1` | Equipo físico con Ventoy | GRUB muestra `invalid magic number`; no se pudo continuar | Captura del usuario |
| Pendiente | Pendiente | Instalación en VM/hardware | Pendiente | Pendiente |
