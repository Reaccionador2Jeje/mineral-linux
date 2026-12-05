#!/usr/bin/env python3
"""Generate original Mineral Linux PNG artwork from its source geometry.

Requires Pillow for development only; generated PNGs are committed so a live-build
host does not need Pillow.
"""
from pathlib import Path
from PIL import Image, ImageDraw, ImageFont, ImageFilter

ROOT = Path(__file__).resolve().parents[1]
OUT_BRAND = ROOT / "branding"
OUT_BG = ROOT / "config/includes.chroot/usr/share/backgrounds/mineral"
OUT_GRUB = ROOT / "config/bootloaders/grub-pc"
OUT_CALAMARES = ROOT / "config/includes.chroot/etc/calamares/branding/mineral"
OUT_PIXMAPS = ROOT / "config/includes.chroot/usr/share/pixmaps"
OUT_PLYMOUTH = ROOT / "config/includes.chroot/usr/share/plymouth/themes/mineral"
OUT_PLYMOUTH_SPINNER = ROOT / "config/includes.chroot/usr/share/plymouth/themes/spinner"
OUT_GRUB_INSTALLED = ROOT / "config/includes.chroot/usr/share/grub/themes/mineral"
SCALE = 2


def font(size, bold=False):
    candidates = [
        "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf" if bold else "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf",
        "/usr/share/fonts/truetype/liberation2/LiberationSans-Bold.ttf" if bold else "/usr/share/fonts/truetype/liberation2/LiberationSans-Regular.ttf",
    ]
    for candidate in candidates:
        try:
            return ImageFont.truetype(candidate, size * SCALE)
        except OSError:
            pass
    return ImageFont.load_default()


def gradient(size, top=(17, 24, 33), bottom=(48, 43, 36)):
    w, h = size
    img = Image.new("RGB", (w, h))
    pix = img.load()
    for y in range(h):
        t = y / max(h - 1, 1)
        for x in range(w):
            glow = max(0, 1 - (((x / w) - .72) ** 2 + ((y / h) - .38) ** 2) ** .5 * 1.3) * .09
            pix[x, y] = tuple(int(min(255, top[i] * (1-t) + bottom[i] * t + 255 * glow)) for i in range(3))
    return img


def scale(points):
    return [(int(x * SCALE), int(y * SCALE)) for x, y in points]


def crystal(draw, cx, cy, r, palette):
    pts = [(cx, cy-r), (cx+r*.78, cy-r*.42), (cx+r, cy+r*.30), (cx+r*.64, cy+r*.90), (cx, cy+r*1.22), (cx-r*.64, cy+r*.90), (cx-r, cy+r*.30), (cx-r*.78, cy-r*.42)]
    pts = scale(pts)
    # Faceted gemstone, with a luminous upper facet and darker lower facets.
    colors = palette
    draw.polygon([pts[0], pts[1], pts[7]], fill=colors[0])
    draw.polygon([pts[1], pts[2], pts[3], pts[4]], fill=colors[1])
    draw.polygon([pts[7], pts[0], pts[4], pts[5]], fill=colors[2])
    draw.polygon([pts[0], pts[1], pts[4]], fill=colors[3])
    draw.polygon([pts[0], pts[7], pts[4]], fill=colors[4])
    draw.polygon([pts[7], pts[6], pts[5], pts[4]], fill=colors[5])
    draw.polygon([pts[1], pts[2], pts[3], pts[4]], outline=(255, 242, 205))
    draw.line([pts[0], pts[4], pts[2]], fill=(255, 245, 218), width=3*SCALE)
    draw.line([pts[6], pts[4], pts[3]], fill=(255, 228, 164), width=2*SCALE)
    return pts


def centered_text(draw, xy, text, fnt, fill, anchor="mm", spacing=0):
    draw.text((int(xy[0]*SCALE), int(xy[1]*SCALE)), text, font=fnt, fill=fill, anchor=anchor, spacing=spacing)


def save_icon():
    size = (640, 640)
    img = gradient((size[0]*SCALE, size[1]*SCALE), (19, 25, 34), (33, 31, 28)).convert("RGBA")
    draw = ImageDraw.Draw(img, "RGBA")
    draw.rounded_rectangle((24*SCALE,24*SCALE,616*SCALE,616*SCALE), radius=112*SCALE, outline=(217,178,77,130), width=4*SCALE)
    # Faint structural facets around the central jewel.
    draw.polygon(scale([(320,95),(525,215),(525,430),(320,550),(115,430),(115,215)]), outline=(217,178,77,70), width=2*SCALE)
    crystal(draw, 320, 238, 126, [(255,237,177),(196,137,37),(126,82,22),(237,196,95),(224,174,63),(135,90,30)])
    centered_text(draw, (320, 478), "MINERAL", font(46, True), (245,243,234,255))
    centered_text(draw, (320, 527), "L I N U X", font(19, True), (217,178,77,255))
    img.resize(size, Image.Resampling.LANCZOS).convert("RGB").save(OUT_BRAND / "mineral-icon.png", optimize=True)


def save_banner():
    w,h=1500,300
    img=gradient((w*SCALE,h*SCALE),(17,24,33),(43,39,32)).convert("RGBA")
    draw=ImageDraw.Draw(img,"RGBA")
    # Delicate crystalline lines on right.
    draw.polygon(scale([(980,0),(1280,80),(1490,240),(1330,300),(1030,220)]), outline=(217,178,77,45), width=3*SCALE)
    crystal(draw, 1250, 130, 76, [(255,237,177),(196,137,37),(126,82,22),(237,196,95),(224,174,63),(135,90,30)])
    draw.text((95*SCALE,100*SCALE),"MINERAL LINUX",font=font(51,True),fill=(245,243,234,255),anchor="lm")
    draw.text((101*SCALE,174*SCALE),"NÚCLEO  ·  ATDEV DEV",font=font(19,True),fill=(217,178,77,255),anchor="lm")
    img.resize((w,h),Image.Resampling.LANCZOS).convert("RGB").save(OUT_BRAND/"mineral-banner.png",optimize=True)


def save_wallpaper(path, size=(1920,1080), grub=False):
    w,h=size
    img=gradient((w*SCALE,h*SCALE),(16,23,32),(49,43,34)).convert("RGBA")
    draw=ImageDraw.Draw(img,"RGBA")
    # Layered low-contrast crystal facets on the right side.
    for k in range(4):
        x=1180+k*115
        draw.line(scale([(x,0),(x+410,210),(x+620,600),(x+360,1080)]), fill=(217,178,77,45-k*7), width=2*SCALE)
        draw.line(scale([(x+170,0),(x+410,210),(x+440,650),(x+360,1080)]), fill=(217,178,77,26), width=2*SCALE)
    crystal(draw, 1515, 375, 210, [(255,237,177),(192,133,34),(112,76,27),(233,191,82),(208,155,52),(123,81,25)])
    if not grub:
        draw.text((128*SCALE,790*SCALE),"MINERAL LINUX",font=font(47,True),fill=(244,242,233,220),anchor="lm")
        draw.text((134*SCALE,852*SCALE),"NÚCLEO  ·  ATDEV DEV",font=font(20,True),fill=(217,178,77,230),anchor="lm")
    img.resize((w,h),Image.Resampling.LANCZOS).convert("RGB").save(path,optimize=True)


def save_plymouth_watermark():
    """Create a transparent mineral crystal watermark for the two-step plugin."""
    w, h = 480, 260
    img = Image.new("RGBA", (w*SCALE, h*SCALE), (0,0,0,0))
    draw = ImageDraw.Draw(img, "RGBA")
    crystal(draw, 240, 78, 55, [(255,239,183,255),(205,151,45,255),(117,80,27,255),(241,203,105,255),(220,170,62,255),(129,88,30,255)])
    draw.text((240*SCALE, 210*SCALE), "MINERAL LINUX", font=font(22, True), fill=(241,211,133,245), anchor="mm")
    img.resize((w,h), Image.Resampling.LANCZOS).save(OUT_PLYMOUTH_SPINNER/"watermark.png", optimize=True)


def main():
    for directory in (OUT_BRAND, OUT_BG, OUT_GRUB, OUT_CALAMARES, OUT_PIXMAPS, OUT_PLYMOUTH, OUT_PLYMOUTH_SPINNER, OUT_GRUB_INSTALLED):
        directory.mkdir(parents=True, exist_ok=True)
    save_icon(); save_banner()
    save_wallpaper(OUT_BG/"mineral-nucleo.png",(1920,1080))
    # Calamares artwork and high-contrast boot splash.
    (OUT_BRAND/"mineral-slide.png").write_bytes((OUT_BG/"mineral-nucleo.png").read_bytes())
    save_wallpaper(OUT_GRUB/"splash.png",(800,600),grub=True)
    (OUT_GRUB_INSTALLED/"background.png").write_bytes((OUT_GRUB/"splash.png").read_bytes())
    save_plymouth_watermark()
    for name in ("mineral-icon.png", "mineral-banner.png", "mineral-slide.png"): 
        (OUT_CALAMARES/name).write_bytes((OUT_BRAND/name).read_bytes())
    (OUT_PIXMAPS/"mineral-logo.png").write_bytes((OUT_BRAND/"mineral-icon.png").read_bytes())
    print("Generated and synchronized Mineral artwork into live system, Calamares, GRUB, and Plymouth.")

if __name__ == "__main__":
    main()
