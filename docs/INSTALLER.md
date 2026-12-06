# Instalador gráfico

La ISO experimental **Mineral Linux Núcleo 0.1** se compiló y publicó con **Calamares** incluido. La sesión Live permite probar XFCE y abrir el instalador con identidad Mineral.

## Requisito de memoria

Calamares requiere al menos **1 GiB de RAM** para continuar. Si aparece el aviso de memoria insuficiente, aumenta la memoria asignada a la máquina virtual y vuelve a abrir el instalador.

## Identidad integrada

- Branding de Calamares en `config/includes.chroot/etc/calamares/branding/mineral/`.
- Aplicación del menú con nombre e icono Mineral, manteniendo el lanzador compatible `calamares-install-debian` que trae el paquete de Debian.
- Fondo e icono de inicio de sesión para LightDM GTK Greeter.
- Sesión XFCE nueva con wallpaper Mineral y tema oscuro Adwaita.

## Precauciones

Esta es una **versión experimental**, no una versión estable ni destinada a producción. Haz primero la prueba en una máquina virtual o un disco desechable y respalda los datos importantes antes de instalar.

## Pruebas y alcance

La compilación automatizada de la ISO terminó correctamente y la captura de prueba muestra Calamares iniciado. La captura también muestra el aviso de memoria mínima; el umbral indicado por el instalador es 1 GiB. La compilación y el inicio del instalador no garantizan compatibilidad con todo el hardware ni cubren todas las combinaciones de particionado, firmware y discos cifrados.

Para el comportamiento específico de tu equipo, consulta `docs/TESTING.md` y registra allí el resultado de las pruebas.

El instalador se lanza con el wrapper `calamares-install-debian` del paquete Debian, que incluye ajustes para Live y escalado de pantalla. No ejecutar directamente Calamares sin verificar que se preservan esos pasos.
