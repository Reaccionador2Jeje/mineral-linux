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

## 2026-12-06 — ISO experimental y arranque de Calamares

- Workflow manual de compilación de ISO #2: terminó correctamente; artefacto publicado en [Mineral Linux Núcleo 0.1 · Experimental 1](https://github.com/Reaccionador2Jeje/mineral-linux/releases/tag/v0.1.0-experimental.1).
- Captura del usuario desde QEMU/KVM: la sesión Live de Debian inició y Calamares se abrió con la marca Mineral.
- En esa ejecución, Calamares mostró un aviso de memoria insuficiente e indicó un mínimo de 1 GiB de RAM. Si ocurre, aumentar la memoria asignada a la VM antes de continuar.
- La captura confirma el inicio del instalador, no todos los resultados posibles de particionado, instalación, arranque posterior ni compatibilidad en hardware.

## Pruebas pendientes del gestor de paquetes

- [ ] Desde el menú de aplicaciones, abrir **Gestor de paquetes de Mineral Linux** y confirmar que aparece la solicitud gráfica de autenticación.
- [ ] En una VM desechable, actualizar la lista de paquetes, revisar la propuesta de cambios e instalar/quitar un paquete pequeño de prueba.
- [ ] Confirmar que no se ejecutan cambios antes de aceptarlos y que las operaciones de una sesión Live desaparecen al reiniciar.

## Resultados de ISO/VM

| Fecha | Artefacto/commit | Entorno | Resultado | Evidencia |
|---|---|---|---|---|
| 2026-12-06 | `v0.1.0-experimental.1` | QEMU/KVM | Inició sesión Live y Calamares; aviso de mínimo 1 GiB RAM en la ejecución capturada | Captura del usuario; [release](https://github.com/Reaccionador2Jeje/mineral-linux/releases/tag/v0.1.0-experimental.1) |
| Pendiente | Pendiente | Hardware/VM adicional | Pendiente | Pendiente |
