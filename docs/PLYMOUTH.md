# Tema Plymouth Mineral

Mineral Linux incorpora un tema inicial de arranque Plymouth llamado `mineral`, basado en el plugin `two-step` incluido en `plymouth-themes` de Debian. Conserva las pantallas de progreso y diálogo de contraseña que proporciona el plugin; aplica fondo grafito y acento dorado, y añade el watermark Mineral.

## Archivos

- `config/includes.chroot/usr/share/plymouth/themes/mineral/mineral.plymouth`: parámetros del tema, fuente, colores y alineación.
- `config/includes.chroot/usr/share/plymouth/themes/mineral/watermark.png`: marca PNG transparente generada por `scripts/generate-artwork.py`.
- Los PNG de animación, progreso y diálogo se reutilizan directamente desde el tema Spinner que instala el paquete Debian `plymouth-themes`; no se duplican en este repositorio.
- `config/includes.chroot/usr/share/plymouth/themes/spinner/watermark.png`: marca transparente original que se añade al directorio del tema instalado.
- `config/includes.chroot/etc/plymouth/plymouthd.conf`: selecciona `Theme=mineral` para el sistema instalado.
- La línea de arranque Live incluye `splash`; la apariencia real depende del soporte KMS y del hardware gráfico.

## Probar cuando se construya una ISO

1. Arrancar una VM UEFI y otra BIOS, y comprobar el splash al arrancar y apagar.
2. Comprobar el fallback de mensajes con Escape/Home.
3. Probar específicamente un disco cifrado en una VM desechable para confirmar que la solicitud de contraseña aparece correctamente.
4. Confirmar que el instalador deja el tema seleccionado y que el initramfs del sistema instalado lo incluye.

**No probado todavía en ejecución real.** Si Plymouth no está disponible por falta de KMS o una limitación de firmware, el sistema debería continuar con la salida de arranque estándar; confirmar ese comportamiento antes de distribuirlo.
