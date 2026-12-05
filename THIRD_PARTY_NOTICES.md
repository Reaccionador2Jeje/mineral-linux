# Avisos de terceros

## Calamares settings de Debian

`config/includes.chroot/etc/calamares/settings.conf` parte del archivo instalado por el paquete Debian `calamares-settings-debian` 13.0.13-1. Se modificó para seleccionar el branding Mineral y pedir confirmación antes de instalar. Copyright del paquete original: Jonathan Carter, 2016–2024. El material del paquete está bajo licencia ISC; Calamares y sus módulos mantienen sus propias licencias.

Texto de licencia ISC correspondiente a los ajustes originales:

> Copyright (c) 2016-2024, Jonathan Carter <jcc@debian.org>
>
> Permission to use, copy, modify, and/or distribute this software for any purpose with or without fee is hereby granted, provided that the above copyright notice and this permission notice appear in all copies.
>
> THE SOFTWARE IS PROVIDED "AS IS" AND THE AUTHOR DISCLAIMS ALL WARRANTIES WITH REGARD TO THIS SOFTWARE INCLUDING ALL IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS. IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR ANY SPECIAL, DIRECT, INDIRECT, OR CONSEQUENTIAL DAMAGES OR ANY DAMAGES WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS, WHETHER IN AN ACTION OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION, ARISING OUT OF OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.

Debian source package: [calamares-settings-debian en Debian](https://packages.debian.org/trixie/utils/calamares-settings-debian).

## Debian live-build GRUB templates

Las plantillas base de GRUB en `config/bootloaders/grub-pc/` se adaptan desde `live-build` 2025.08.14 y conservan GPL-3.0-or-later; el tema y los recursos de Mineral son modificaciones de AtDev Dev. Consulta `config/bootloaders/grub-pc/COPYING-ORIGIN.md`.

## Tema base de Plymouth

El tema Mineral usa el plugin `two-step` y los recursos Spinner del paquete Debian `plymouth-themes`, sin copiar esos archivos al repositorio. `mineral.plymouth` y `watermark.png` son originales de Mineral Linux; durante el build el watermark se instala junto a los recursos del paquete para que el plugin lo encuentre. Plymouth mantiene sus licencias respectivas (GPL-2-or-later para sus recursos). La distribución requiere `plymouth-themes`.

## Recursos de Mineral Linux

Los textos, el tema GTK y las formas/ilustraciones originales de este repositorio se ofrecen bajo GPL-3.0-or-later, salvo que se indique expresamente otra licencia. Los paquetes Debian incluidos no pasan a tener la licencia de Mineral Linux.
