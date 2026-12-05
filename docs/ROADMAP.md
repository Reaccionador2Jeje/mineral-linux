# Hoja de ruta

## Fase 0 — Fundamentos (actual)
- [x] Repositorio con documentación, marca SVG y estructura live-build.
- [x] Selección inicial de Debian 13 + XFCE + amd64.
- [x] Paquetes base para una ISO Live.
- [ ] Ejecutar la primera compilación en un entorno Debian limpio.
- [ ] Corregir errores de paquetes, hooks y configuración de GRUB.

## Fase 1 — ISO Live reproducible
- [ ] Construcción automatizada y artefacto de prueba en CI.
- [ ] Arranque comprobado en UEFI y BIOS en VM.
- [ ] Bienvenida y ajustes iniciales de Mineral.
- [ ] Tema XFCE, iconos, cursor, fondo y ajustes de sesión coherentes.
- [ ] Pruebas documentadas y suma SHA256 de cada ISO.

## Fase 2 — Instalación
- [ ] Configuración propia de Calamares y branding.
- [ ] Instalación guiada con opciones comprensibles y particionado seguro.
- [ ] Pruebas de instalación, primer arranque y actualización.
- [ ] Definir política de soporte, actualizaciones y recuperación.

## Fase 3 — Identidad integrada
- [ ] GRUB y Plymouth con variantes de marca y modo accesible.
- [ ] Pantalla LightDM y sesión XFCE personalizadas.
- [ ] Aplicación de bienvenida con documentación y enlaces de soporte.
- [ ] Paquetes de tema Núcleo, Oro, Cobre y Diamante.

## Fase 4 — Lanzamiento
- [ ] Repositorio de paquetes y proceso de publicación firmado.
- [ ] Política de seguridad, avisos, soporte y ciclo de versiones.
- [ ] Pruebas con hardware diverso y lista pública de compatibilidad.
- [ ] Publicar versión, notas, checksums y firma de la ISO.
