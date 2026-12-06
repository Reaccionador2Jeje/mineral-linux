#!/bin/sh
set -eu
ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
cd "$ROOT"

for script in auto/config scripts/build-iso.sh scripts/install-build-deps.sh scripts/validate.sh config/hooks/normal/0100-mineral-locales.hook.chroot; do
  sh -n "$script"
done

python3 - <<'PY'
from pathlib import Path
import ast
from html.parser import HTMLParser
import xml.etree.ElementTree as ET
try:
    import yaml
except ImportError:
    yaml = None
root = Path('.')
for path in (root/'scripts').glob('*.py'):
    ast.parse(path.read_text(encoding='utf-8'), filename=str(path))
for path in root.rglob('*.svg'):
    ET.parse(path)
for path in root.rglob('*.xml'):
    ET.parse(path)
if yaml:
    for path in [root/'config/includes.chroot/etc/calamares/settings.conf', root/'config/includes.chroot/etc/calamares/branding/mineral/branding.desc']:
        data = yaml.safe_load(path.read_text())
        if not isinstance(data, dict):
            raise SystemExit(f'YAML must contain a mapping: {path}')
settings = (root/'config/includes.chroot/etc/calamares/settings.conf').read_text()
branding = (root/'config/includes.chroot/etc/calamares/branding/mineral/branding.desc').read_text()
if 'branding: mineral' not in settings or 'productName: "Mineral Linux"' not in branding:
    raise SystemExit('Calamares brand configuration is incomplete')
for path in [root/'branding/mineral-icon.png', root/'branding/mineral-banner.png', root/'branding/mineral-slide.png', root/'config/bootloaders/grub-pc/splash.png', root/'config/includes.chroot/usr/share/backgrounds/mineral/mineral-nucleo.png', root/'config/includes.chroot/usr/share/pixmaps/mineral-logo.png']:
    if not path.is_file() or path.stat().st_size == 0:
        raise SystemExit(f'Missing/empty artwork: {path}')
package_list = (root/'config/package-lists/mineral.list.chroot').read_text()
if 'calamares-settings-debian' not in package_list:
    raise SystemExit('Debian Calamares settings package is missing')
if 'synaptic' not in package_list or 'lxpolkit' not in package_list:
    raise SystemExit('Graphical package manager or PolicyKit authentication agent is missing')
for reference in [
    root/'config/includes.chroot/etc/lightdm/lightdm-gtk-greeter.conf.d/50-mineral.conf',
    root/'config/includes.chroot/etc/calamares/branding/mineral/branding.desc',
    root/'config/includes.chroot/usr/share/applications/calamares-install-debian.desktop',
    root/'config/includes.chroot/usr/share/applications/mineral-welcome.desktop',
    root/'config/includes.chroot/usr/share/applications/mineral-software.desktop',
    root/'config/includes.chroot/usr/share/mineral/bienvenida.html',
    root/'config/includes.chroot/etc/os-release',
    root/'config/includes.chroot/usr/share/themes/Mineral Graphite/gtk-3.0/gtk.css',
    root/'config/includes.chroot/usr/share/themes/Mineral Graphite/gtk-4.0/gtk.css',
    root/'config/includes.chroot/usr/share/icons/Mineral Graphite/index.theme',
    root/'config/includes.chroot/usr/share/icons/Mineral Graphite/scalable/apps/mineral-welcome.svg',
    root/'config/includes.chroot/usr/share/icons/Mineral Graphite/scalable/apps/mineral-installer.svg',
    root/'config/includes.chroot/usr/share/icons/Mineral Graphite/scalable/apps/mineral-software.svg',
    root/'config/includes.chroot/etc/plymouth/plymouthd.conf',
    root/'config/includes.chroot/usr/share/plymouth/themes/mineral/mineral.plymouth',
    root/'config/includes.chroot/usr/share/plymouth/themes/spinner/watermark.png',
    root/'config/includes.chroot/usr/share/grub/themes/mineral/theme.txt',
    root/'config/includes.chroot/usr/share/grub/themes/mineral/background.png',
    root/'config/includes.chroot/etc/default/grub.d/50-mineral.cfg',
    root/'config/includes.chroot/etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-desktop.xml',
    root/'config/includes.chroot/etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml/xsettings.xml',
    root/'config/includes.chroot/etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml/xfwm4.xml',
    root/'config/hooks/normal/0100-mineral-locales.hook.chroot',
]:
    if not reference.is_file():
        raise SystemExit(f'Missing integration file: {reference}')
theme_css = (root/'config/includes.chroot/usr/share/themes/Mineral Graphite/gtk-3.0/gtk.css').read_text()
plymouth_conf = (root/'config/includes.chroot/etc/plymouth/plymouthd.conf').read_text()
plymouth_theme = (root/'config/includes.chroot/usr/share/plymouth/themes/mineral/mineral.plymouth').read_text()
if 'Theme=mineral' not in plymouth_conf or 'ModuleName=two-step' not in plymouth_theme or 'ImageDir=/usr/share/plymouth/themes/spinner' not in plymouth_theme:
    raise SystemExit('Mineral Plymouth theme is not configured')
if not (root/'config/includes.chroot/usr/share/plymouth/themes/spinner/watermark.png').is_file():
    raise SystemExit('Mineral Plymouth watermark is missing')
class WelcomeLinks(HTMLParser):
    def __init__(self):
        super().__init__()
        self.hrefs = set()

    def handle_starttag(self, tag, attrs):
        if tag == 'a':
            self.hrefs.update(value for name, value in attrs if name == 'href')

welcome = WelcomeLinks()
welcome_path = root/'config/includes.chroot/usr/share/mineral/bienvenida.html'
welcome_content = welcome_path.read_text(encoding='utf-8')
welcome.feed(welcome_content)
if 'Gestor de paquetes de Mineral Linux' not in welcome_content or 'se pierden al reiniciar' not in welcome_content:
    raise SystemExit('Welcome page must explain package management and live-session persistence')
for destination in [
    'https://github.com/Reaccionador2Jeje/mineral-linux/blob/main/docs/INSTALLER.md',
    'https://github.com/Reaccionador2Jeje/mineral-linux/blob/main/docs/BUILD.md',
    'https://github.com/Reaccionador2Jeje/mineral-linux/blob/main/docs/TESTING.md',
    'https://github.com/Reaccionador2Jeje/mineral-linux/blob/main/docs/ROADMAP.md',
    'https://github.com/Reaccionador2Jeje/mineral-linux/issues/new?template=bug_report.md',
]:
    if destination not in welcome.hrefs:
        raise SystemExit(f'Missing welcome page destination: {destination}')
if 'plymouth-themes' not in package_list or 'plymouth' not in package_list:
    raise SystemExit('Plymouth packages are missing')
boot_config = (root/'auto/config').read_text()
if 'splash' not in boot_config or '--bootloaders grub-pc,grub-efi' not in boot_config:
    raise SystemExit('Live boot configuration must enable splash and UEFI GRUB')
workflow = (root/'.github/workflows/build-iso.yml').read_text()
if 'image: debian:trixie' not in workflow or 'options: --privileged' not in workflow:
    raise SystemExit('ISO workflow must use privileged Debian Trixie for live-build')
for script in ['scripts/install-build-deps.sh', 'scripts/build-iso.sh']:
    if "VERSION_CODENAME=trixie" not in (root/script).read_text():
        raise SystemExit(f'{script} must reject unsupported build environments')
grub_defaults = (root/'config/includes.chroot/etc/default/grub.d/50-mineral.cfg').read_text()
if 'GRUB_THEME="/usr/share/grub/themes/mineral/theme.txt"' not in grub_defaults or 'quiet splash' not in grub_defaults:
    raise SystemExit('Installed-system GRUB branding is incomplete')
greeter = (root/'config/includes.chroot/etc/lightdm/lightdm-gtk-greeter.conf.d/50-mineral.conf').read_text()
if '@define-color theme_bg_color #151a21;' not in theme_css or 'Mineral Graphite' not in greeter or 'icon-theme-name=Mineral Graphite' not in greeter:
    raise SystemExit('Mineral GTK theme is not wired into the greeter')
icon_theme = (root/'config/includes.chroot/usr/share/icons/Mineral Graphite/index.theme').read_text()
xfce_settings = (root/'config/includes.chroot/etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml/xsettings.xml').read_text()
xfwm_settings = (root/'config/includes.chroot/etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml/xfwm4.xml').read_text()
if 'Inherits=Adwaita' not in icon_theme or 'IconThemeName" type="string" value="Mineral Graphite"' not in xfce_settings:
    raise SystemExit('Mineral icon theme is not wired into XFCE')
if 'PreferDarkTheme" type="bool" value="true"' not in xfce_settings:
    raise SystemExit('Dark application preference is not enabled for XFCE')
if 'value="Default"' not in xfwm_settings:
    raise SystemExit('XFCE window manager theme is not configured')
gtk4_css = (root/'config/includes.chroot/usr/share/themes/Mineral Graphite/gtk-4.0/gtk.css').read_text()
if '@define-color accent_bg_color #d9b24d;' not in gtk4_css or '@define-color window_bg_color #151a21;' not in gtk4_css:
    raise SystemExit('Mineral GTK 4 palette is incomplete')
for desktop in ['mineral-welcome.desktop', 'calamares-install-debian.desktop']:
    content = (root/'config/includes.chroot/usr/share/applications'/desktop).read_text()
    if 'Icon=mineral-' not in content:
        raise SystemExit(f'Mineral icon is not wired into {desktop}')
welcome_desktop = (root/'config/includes.chroot/etc/skel/Desktop/mineral-welcome.desktop').read_text()
if 'Icon=mineral-welcome' not in welcome_desktop:
    raise SystemExit('Mineral welcome desktop shortcut does not use its themed icon')
software_desktop = (root/'config/includes.chroot/usr/share/applications/mineral-software.desktop').read_text()
if 'Exec=synaptic-pkexec' not in software_desktop or 'Icon=mineral-software' not in software_desktop:
    raise SystemExit('Mineral software manager must use the authenticated Synaptic launcher and branded icon')
boot_labels = {
    'grub.cfg': 'Herramientas ...',
    'install_gui.cfg': 'Instalador gráfico de Mineral Linux ...',
    'install_text.cfg': 'Instalador en modo texto ...',
    'install_start_gui.cfg': 'Iniciar instalador gráfico de Mineral Linux',
    'install_start_text.cfg': 'Iniciar instalador de Mineral Linux en modo texto',
}
for filename, label in boot_labels.items():
    if label not in (root/'config/bootloaders/grub-pc'/filename).read_text():
        raise SystemExit(f'Mineral Spanish boot menu label is missing from {filename}')
print('XML, shell syntax, artwork, package manager, welcome links, GTK 4, boot labels, icon theme and desktop configuration checks passed.')
PY
