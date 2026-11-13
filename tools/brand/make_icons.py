"""Regenerates every app icon from the two brand sources.

    python tools/brand/make_icons.py            (needs Pillow)

Sources (assets/brand/):
  source_icon.png  the rounded app icon on a transparent or white ground
  source_mark.png  the play-mark alone, transparent

Outputs: in-app mark, web favicon + PWA icons, Android launcher icons,
iOS AppIcon set, and the logo attached to emails (functions/assets).
"""
from pathlib import Path

from PIL import Image

ROOT = Path(__file__).resolve().parents[2]
BRAND = ROOT / "assets" / "brand"


def rounded_icon() -> Image.Image:
    """The icon tile cropped to its edges, corners transparent."""
    im = Image.open(BRAND / "source_icon.png").convert("RGBA")
    px = im.load()
    w, h = im.size
    # A white (or near-white) ground becomes transparent.
    if px[2, 2][3] > 0:
        for y in range(h):
            for x in range(w):
                r, g, b, a = px[x, y]
                if min(r, g, b) > 235:
                    px[x, y] = (r, g, b, 0)
                elif min(r, g, b) > 180:  # anti-aliased rim: fade out
                    px[x, y] = (r, g, b, int(a * (235 - min(r, g, b)) / 55))
    return im.crop(im.getbbox())


def tile_colour(icon: Image.Image) -> tuple:
    w, h = icon.size
    return icon.getpixel((w // 2, h // 10))[:3]


def square_icon(size: int, colour, mark_scale: float) -> Image.Image:
    """Full-bleed square (launchers round it themselves)."""
    mark = Image.open(BRAND / "source_mark.png").convert("RGBA")
    mark = mark.crop(mark.getbbox())
    out = Image.new("RGBA", (size, size), (*colour, 255))
    mh = int(size * mark_scale)
    mw = int(mark.width * mh / mark.height)
    m = mark.resize((mw, mh), Image.LANCZOS)
    out.alpha_composite(m, ((size - mw) // 2, (size - mh) // 2))
    return out


def save(im: Image.Image, path: Path, size: int, alpha: bool = True) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    out = im.resize((size, size), Image.LANCZOS)
    if not alpha:
        out = out.convert("RGB")
    out.save(path, optimize=True)


def main() -> None:
    icon = rounded_icon()
    side = max(icon.size)
    sq = Image.new("RGBA", (side, side), (0, 0, 0, 0))
    sq.alpha_composite(icon, ((side - icon.width) // 2, (side - icon.height) // 2))
    colour = tile_colour(icon)
    full = square_icon(1024, colour, 0.56)
    maskable = square_icon(1024, colour, 0.44)  # inside the 80% safe zone

    mark = Image.open(BRAND / "source_mark.png").convert("RGBA")
    mark = mark.crop(mark.getbbox())
    mark.resize((round(mark.width * 240 / mark.height), 240), Image.LANCZOS).save(
        BRAND / "mark.png", optimize=True)          # wordmark logo
    save(sq, BRAND / "icon.png", 256)                     # in-app mark
    save(sq, ROOT / "functions" / "assets" / "logo.png", 128)  # emails
    save(sq, ROOT / "web" / "favicon.png", 64)
    save(sq, ROOT / "web" / "icons" / "Icon-192.png", 192)
    save(sq, ROOT / "web" / "icons" / "Icon-512.png", 512)
    save(maskable, ROOT / "web" / "icons" / "Icon-maskable-192.png", 192)
    save(maskable, ROOT / "web" / "icons" / "Icon-maskable-512.png", 512)

    res = ROOT / "android" / "app" / "src" / "main" / "res"
    for name, px in (("mdpi", 48), ("hdpi", 72), ("xhdpi", 96), ("xxhdpi", 144), ("xxxhdpi", 192)):
        save(full, res / f"mipmap-{name}" / "ic_launcher.png", px)

    ios = ROOT / "ios" / "Runner" / "Assets.xcassets" / "AppIcon.appiconset"
    for f in ios.glob("Icon-App-*.png"):
        base, scale = f.stem.replace("Icon-App-", "").split("@")
        px = round(float(base.split("x")[0]) * int(scale[0]))
        save(full, f, px, alpha=False)  # iOS rejects icons with alpha
    print("tile colour", colour, "- icons written")


if __name__ == "__main__":
    main()
