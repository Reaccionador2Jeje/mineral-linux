# Hoja de ruta

## Fase 0 — Fundamentos (actual)
- [x] Repositorio con documentación, marca SVG y estructura live-build.
- [x] Selección inicial de Debian 13 + XFCE + amd64.
- [x] Paquetes base para una ISO Live.
- [x] Branding inicial de GRUB BIOS/UEFI, LightDM, XFCE y Calamares.
- [x] Validación automática de scripts, XML, arte y configuración en CI.
- [x] Verificación de nombres de paquetes contra índices oficiales Trixie amd64.
- [ ] Ejecutar la primera compilación en un entorno Debian limpio.
- [ ] Corregir errores de paquetes, hooks y configuración de GRUB.

## Fase 1 — ISO Live reproducible
- [ ] Construcción automatizada y artefacto de prueba en CI.
- [ ] Arranque comprobado en UEFI y BIOS en VM.
- [x] Página de bienvenida y ajustes iniciales de Mineral (pendientes de validar dentro de la ISO).
- [x] Tema GTK Mineral Graphite, fondo, bienvenida y ajustes iniciales de sesión XFCE (pendientes de prueba visual).
- [x] Integración base del tema de iconos Mineral, bordes de ventana XFCE y paleta Qt de Calamares (pendiente de prueba visual).
- [x] Paleta GTK 4 y menú de arranque/instalación en español con nombre Mineral (pendiente de validación en ISO).
- [x] Gestor gráfico de paquetes Synaptic integrado con autenticación PolicyKit (pendiente de validación en sesión).
- [x] Identificación del sistema como Mineral Linux Núcleo 0.1 en `/etc/os-release`.
- [ ] Pruebas documentadas y suma SHA256 de cada ISO.

## Fase 2 — Instalación
- [x] Configuración base de Calamares y branding Mineral (pendiente de prueba completa).
- [ ] Instalación guiada con opciones comprensibles y particionado seguro.
- [ ] Pruebas de instalación, primer arranque y actualización.
- [ ] Definir política de soporte, actualizaciones y recuperación.

## Fase 3 — Identidad integrada
- [x] Tema y splash Mineral para GRUB Live e instalación (pendiente validar en arranque).
- [x] Plymouth inicial con tema Mineral y diálogo de contraseña del plugin two-step (pendiente validar en VM).
- [ ] Validar en pantalla real el fallback sin KMS y la solicitud de contraseña en discos cifrados.
- [x] Pantalla LightDM y sesión XFCE personalizadas (pendientes de prueba visual).
- [x] Aplicación de bienvenida con documentación y enlaces de soporte.
- [ ] Paquetes de tema Núcleo, Oro, Cobre y Diamante.

## Fase 4 — Lanzamiento
- [ ] Repositorio de paquetes y proceso de publicación firmado.
- [ ] Política de seguridad, avisos, soporte y ciclo de versiones.
- [ ] Pruebas con hardware diverso y lista pública de compatibilidad.
- [ ] Publicar versión, notas, checksums y firma de la ISO.
