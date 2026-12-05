# Instalador gráfico

La imagen de prueba usa **Calamares** y los ajustes/módulos empaquetados por Debian en `calamares-settings-debian`. Mineral los personaliza sin reemplazar los módulos de instalación: el archivo principal se copia a `/etc/calamares/settings.conf`, selecciona la marca `mineral` y conserva la secuencia Debian para particionado, sistema de archivos, usuario, locale, servicios, bootloader y finalización.

## Identidad integrada

- Branding de Calamares en `config/includes.chroot/etc/calamares/branding/mineral/`.
- Aplicación del menú con nombre e icono Mineral, manteniendo el lanzador compatible `calamares-install-debian` que trae el paquete de Debian.
- Fondo e icono de inicio de sesión para LightDM GTK Greeter.
- Sesión XFCE nueva con wallpaper Mineral y tema oscuro Adwaita.

## Estado y precauciones

Los archivos de configuración y recursos ya están en el repositorio. **No se ha construido una ISO y no se ha probado el flujo de Calamares.** Hasta completar pruebas en VM, tratar el instalador como prototipo: nunca probarlo en un disco con datos importantes.

## Validación que falta

1. Compilar la ISO y revisar que Calamares inicia con branding Mineral y sin errores de módulos.
2. Probar en una VM UEFI y otra BIOS, usando discos virtuales desechables.
3. Verificar particionado guiado/manual, usuario, locale, GRUB, reinicio y arranque del sistema instalado.
4. Confirmar LightDM, wallpaper, red y actualización de paquetes después de instalar.
5. Registrar logs y resultados en `docs/TESTING.md`; corregir cualquier módulo que no aplique a XFCE o a la imagen Live.

El instalador se lanza con el wrapper `calamares-install-debian` del paquete Debian, que incluye ajustes para Live y escalado de pantalla. No ejecutar directamente Calamares sin verificar que se preservan esos pasos.
