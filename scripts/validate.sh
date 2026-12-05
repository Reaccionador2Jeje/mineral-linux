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
for reference in [
    root/'config/includes.chroot/etc/lightdm/lightdm-gtk-greeter.conf.d/50-mineral.conf',
    root/'config/includes.chroot/etc/calamares/branding/mineral/branding.desc',
    root/'config/includes.chroot/usr/share/applications/calamares-install-debian.desktop',
    root/'config/includes.chroot/usr/share/applications/mineral-welcome.desktop',
    root/'config/includes.chroot/usr/share/mineral/bienvenida.html',
    root/'config/includes.chroot/etc/os-release',
    root/'config/includes.chroot/usr/share/themes/Mineral Graphite/gtk-3.0/gtk.css',
    root/'config/includes.chroot/etc/plymouth/plymouthd.conf',
    root/'config/includes.chroot/usr/share/plymouth/themes/mineral/mineral.plymouth',
    root/'config/includes.chroot/usr/share/plymouth/themes/spinner/watermark.png',
    root/'config/includes.chroot/usr/share/grub/themes/mineral/theme.txt',
    root/'config/includes.chroot/usr/share/grub/themes/mineral/background.png',
    root/'config/includes.chroot/etc/default/grub.d/50-mineral.cfg',
    root/'config/includes.chroot/etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-desktop.xml',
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
if 'plymouth-themes' not in package_list or 'plymouth' not in package_list:
    raise SystemExit('Plymouth packages are missing')
boot_config = (root/'auto/config').read_text()
if 'splash' not in boot_config or 'grub-efi' not in boot_config:
    raise SystemExit('Live boot configuration must enable splash and UEFI GRUB')
grub_defaults = (root/'config/includes.chroot/etc/default/grub.d/50-mineral.cfg').read_text()
if 'GRUB_THEME="/usr/share/grub/themes/mineral/theme.txt"' not in grub_defaults or 'quiet splash' not in grub_defaults:
    raise SystemExit('Installed-system GRUB branding is incomplete')
if '@define-color theme_bg_color #151a21;' not in theme_css or 'Mineral Graphite' not in (root/'config/includes.chroot/etc/lightdm/lightdm-gtk-greeter.conf.d/50-mineral.conf').read_text():
    raise SystemExit('Mineral GTK theme is not wired into the greeter')
print('XML, shell syntax, artwork, theme and installer/desktop configuration checks passed.')
PY
