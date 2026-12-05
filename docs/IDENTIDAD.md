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

## Archivos fuente

Los PNG se generan desde geometría original del proyecto con `scripts/generate-artwork.py` (requiere Pillow solo para regenerar). El script sincroniza las copias usadas por Calamares, LightDM, el escritorio y GRUB; las imágenes generadas están ya versionadas, así que Pillow no es requisito para compilar la ISO.


- `branding/mineral-logo.svg`: logo provisional vectorial.
- `config/bootloaders/grub-pc/mineral-grub.svg`: concepto de fondo de GRUB.
- `config/includes.chroot/usr/share/backgrounds/mineral/mineral-nucleo.svg`: fondo inicial de escritorio.

Antes de publicar, revisar marca registrada, legibilidad a tamaños pequeños, versiones monocromas y licencias de fuentes y recursos.
