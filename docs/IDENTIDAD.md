# Identidad visual

## Dirección
Mineral Linux representa solidez, transformación y belleza natural. La marca une formas cristalinas con una base visual oscura y legible. Evitar el aspecto de un simple tema genérico: el mineral debe reconocerse en el arranque, la sesión, el escritorio y las aplicaciones propias.

## Paleta base — Núcleo

| Uso | Color | Hex |
|---|---|---|
| Fondo profundo | Grafito | `#151A21` |
| Superficie | Carbón | `#252A31` |
| Texto principal | Cuarzo claro | `#F3F1E8` |
| Acento | Oro mineral | `#D9B24D` |
| Acento suave | Arena | `#D8BD78` |

Los colores son una propuesta inicial de marca; probar contraste y accesibilidad en la interfaz antes de cerrar el sistema de diseño.

## Familias previstas

- **Núcleo:** grafito, cuarzo y oro mineral. Es la edición inicial y la referencia visual.
- **Oro:** negro volcánico, ámbar y oro viejo.
- **Cobre:** carbón, cobre rojizo y terracota.
- **Diamante:** azul glaciar, plata y grafito.

Cada familia debería poder cambiarse como un paquete de tema, sin bifurcar toda la configuración del sistema.

## Aplicación de la marca

El tema **Mineral Graphite** aplica la paleta a GTK 2, GTK 3 y GTK 4 y es la selección predeterminada de XFCE y LightDM. La sesión usa el tema de bordes `Default` de Xfwm4, que toma sus colores de GTK. El tema de iconos incluye iconos propios para la bienvenida y el instalador, y hereda Adwaita para el resto. Calamares usa su propia hoja Qt con la paleta Mineral. Las aplicaciones GTK heredan el tema; aplicaciones Qt y otras tecnologías pueden conservar estilos propios.

GRUB, Plymouth, LightDM, Calamares, el escritorio, las aplicaciones Mineral y `os-release` tienen recursos o ajustes de identidad propios. La página de bienvenida y `os-release` identifican la edición como **Núcleo 0.1**, con la advertencia explícita de que es un prototipo y de que Oro, Cobre y Diamante todavía son variantes planificadas. La apariencia real, los contrastes y la cobertura de aplicaciones aún deben probarse en una ISO arrancada.

## Archivos fuente

Los PNG se generan desde geometría original del proyecto con `scripts/generate-artwork.py` (requiere Pillow solo para regenerar). El script sincroniza las copias usadas por Calamares, LightDM, el escritorio y GRUB; las imágenes generadas están ya versionadas, así que Pillow no es requisito para compilar la ISO.


- `branding/mineral-logo.svg`: logo provisional vectorial.
- `scripts/generate-artwork.py`: genera icono, banner y fondos PNG desde formas originales.
- `config/includes.chroot/usr/share/themes/Mineral Graphite/`: tema GTK base de Mineral.
- `config/bootloaders/grub-pc/mineral-grub.svg`: concepto de fondo de GRUB.
- `config/includes.chroot/usr/share/backgrounds/mineral/mineral-nucleo.svg`: fuente vectorial secundaria.
- `config/includes.chroot/usr/share/backgrounds/mineral/mineral-nucleo.png`: fondo instalado en la sesión y greeter.

Antes de publicar, revisar marca registrada, legibilidad a tamaños pequeños, versiones monocromas y licencias de fuentes y recursos.
