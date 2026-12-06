# Mineral Linux

**Una distribución Debian de AtDev Dev, inspirada en la belleza y la resistencia de los minerales.**

Mineral Linux busca combinar una base Debian estable, una instalación fácil y una identidad visual propia en todo el sistema: arranque, instalador, escritorio, inicio de sesión y herramientas.

> Estado: **ISO experimental instalable disponible**. Mineral Linux Núcleo 0.1 incluye Debian 13 (Trixie), XFCE y el instalador gráfico Calamares. La ISO se compiló correctamente y está publicada para probar e instalar. Sigue siendo una versión experimental, no recomendada para equipos o datos de producción.

## Descargar e instalar

Descarga la ISO y su checksum desde el [release Mineral Linux Núcleo 0.1 · Experimental 1](https://github.com/Reaccionador2Jeje/mineral-linux/releases/tag/v0.1.0-experimental.1). Inicia el equipo o una máquina virtual desde la ISO; puedes probar el escritorio Live y abrir el instalador gráfico de Mineral Linux desde la sesión.

**Requisito del instalador:** Calamares requiere al menos **1 GiB de memoria RAM**. Si aparece el aviso de memoria insuficiente, aumenta la memoria asignada a la máquina virtual antes de continuar.

Esta versión es experimental: guarda una copia de seguridad y pruébala primero en una máquina virtual o en un disco de prueba. No la instales sobre un disco con datos importantes sin tener un respaldo. Que el instalador esté incluido y la ISO se haya generado correctamente no garantiza compatibilidad con todo el hardware.

## Visión

Una distribución completa y mantenible, no solo un tema. Debe ser sencilla para personas nuevas en Linux, funcionar en equipos variados y ofrecer una experiencia consistente desde que se enciende el equipo.

## Edición inicial

- **Mineral Linux Núcleo**: edición base de AtDev.
- Base: Debian 13 «Trixie».
- Escritorio: XFCE.
- Medio: ISO Live híbrida amd64 para probar e instalar.
- Instalador: Calamares con identidad Mineral.
- Arquitectura: amd64.

Las ediciones Oro, Cobre y Diamante son líneas visuales planificadas; primero se consolidará la edición base.

El entorno incluye Synaptic para instalar, actualizar o quitar paquetes desde el escritorio, con autenticación gráfica mediante PolicyKit.

## Identidad visual

- **Núcleo**: carbón, grafito y cristal; base común de la marca.
- **Oro**: oro viejo y negro volcánico.
- **Cobre**: cobre, terracota y carbón.
- **Diamante**: hielo, azul mineral y grafito.

El logotipo vectorial inicial está en `branding/mineral-logo.svg`. El tema GTK **Mineral Graphite**, los fondos y criterios visuales se documentan en `docs/IDENTIDAD.md`. La sesión incluye bienvenida desde el escritorio; `os-release` identifica el sistema como Mineral Linux Núcleo.

## Construir desde el código fuente

Consulta [`docs/BUILD.md`](docs/BUILD.md) para preparar un entorno Debian limpio y generar una ISO con `live-build`.

```bash
sudo ./scripts/install-build-deps.sh
./scripts/build-iso.sh
```

La compilación debe ejecutarse en una máquina o VM Debian 13 amd64 con acceso a Internet. No ejecutar `live-build` en el equipo principal sin revisar primero el entorno y el espacio disponible.

## Estructura

- `auto/`: configuración reproducible de live-build.
- `config/package-lists/`: selección inicial de paquetes.
- `config/includes.chroot/`: recursos que se copian a la ISO.
- `config/bootloaders/`: plantillas GRUB Live para BIOS/UEFI y splash Mineral; `config/includes.chroot/usr/share/grub/themes/mineral/` define GRUB para el sistema instalado.
- `docs/PLYMOUTH.md`: tema de arranque y plan de prueba.
- `config/includes.chroot/usr/share/plymouth/themes/mineral/`: tema Mineral para Plymouth basado en `two-step`.
- `branding/`: identidad vectorial fuente.
- `docs/`: arquitectura, instalación, construcción, tema Plymouth y hoja de ruta.
- `scripts/`: instalación de dependencias, generación de arte y validación/compilación.
- `THIRD_PARTY_NOTICES.md`: atribuciones y licencias de configuraciones adaptadas.

## Principios del proyecto

1. Debian como base, respetando sus mecanismos de paquetes y actualizaciones.
2. Probar en máquinas virtuales antes de recomendar instalación en hardware real.
3. No anunciar componentes como funcionales hasta compilar y probar la ISO correspondiente.
4. Mantener configuraciones reproducibles y documentar decisiones.
5. Facilitar la instalación: opciones comprensibles y sin exigir rutas de montaje manuales.

## Licencia

El contenido original de este repositorio se ofrece bajo GPL-3.0-or-later. Debian y los programas incluidos mantienen sus respectivas licencias.
