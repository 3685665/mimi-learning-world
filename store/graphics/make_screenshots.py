"""Export illustrated Play Store screenshots (1920×1080).

Place source art in `promo-art/promo-01-hero.jpg` … `promo-10-trust.jpg`,
then run:

  python store/graphics/make_screenshots.py

Falls back to vector promo slides if art is missing.
"""

from __future__ import annotations

import os
import shutil
import sys
import tempfile
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

sys.path.insert(0, str(Path(__file__).resolve().parent))
from compose_slides import compose_feature_graphic, compose_tablet_variant

root = Path(__file__).resolve().parent
ART = root / "promo-art"
out = root / "screenshots"
out.mkdir(exist_ok=True)

PHONE = (1920, 1080)
TABLET10 = (2560, 1440)
ROOT = root.parents[1]
FONT_SEMI = ROOT / "assets/fonts/Fredoka-SemiBold.ttf"
ICON = root / "icon-512.png"

# Export order = ASO story (see ASO_SCREENSHOT_PLAYBOOK.md). Slugs map to promo-XX files on disk.
_ASO_EXPORT_SLUGS = (
    "hero",  # 1 value
    "play",  # 2 core gameplay (promo-04-play.jpg)
    "five-games",  # 3 variety
    "school",  # 4 learning
    "park",  # 5 skills
    "kitchen",  # 6 interactive (promo-05-kitchen.jpg)
    "home",  # 7 exploration
    "town",  # 8 depth
    "wonder",  # 9 more
    "trust",  # 10 trust
)

_PROMO_STEM_BY_SLUG = {
    "hero": "promo-01-hero",
    "five-games": "promo-02-five-games",
    "park": "promo-03-park",
    "play": "promo-04-play",
    "kitchen": "promo-05-kitchen",
    "town": "promo-06-town",
    "home": "promo-07-home",
    "school": "promo-08-school",
    "wonder": "promo-09-wonder",
    "trust": "promo-10-trust",
}

PROMO_NAMES = tuple(_PROMO_STEM_BY_SLUG[slug] for slug in _ASO_EXPORT_SLUGS)


def _font(size: int) -> ImageFont.FreeTypeFont | ImageFont.ImageFont:
    try:
        return ImageFont.truetype(str(FONT_SEMI), size)
    except OSError:
        return ImageFont.load_default()


def save_png(img: Image.Image, path: Path) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    fd, tmp_name = tempfile.mkstemp(suffix=".png", dir=path.parent)
    try:
        os.close(fd)
        tmp = Path(tmp_name)
        img.save(tmp, "PNG", optimize=True)
        tmp.replace(path)
    except OSError:
        Path(tmp_name).unlink(missing_ok=True)
        raise


def find_art(stem: str) -> Path | None:
    for ext in (".png", ".jpg", ".jpeg", ".webp"):
        p = ART / f"{stem}{ext}"
        if p.is_file():
            return p
    return None


def cover_crop_16_9(src: Image.Image, size: tuple[int, int]) -> Image.Image:
    """Center-cover crop to exact size."""
    tw, th = size
    sw, sh = src.size
    target_ratio = tw / th
    src_ratio = sw / sh
    if src_ratio > target_ratio:
        new_w = int(sh * target_ratio)
        left = (sw - new_w) // 2
        box = (left, 0, left + new_w, sh)
    else:
        new_h = int(sw / target_ratio)
        top = (sh - new_h) // 2
        box = (0, top, sw, top + new_h)
    cropped = src.crop(box)
    return cropped.resize(size, Image.Resampling.LANCZOS)


def subtle_brand_bar(frame: Image.Image) -> Image.Image:
    """Tiny brand only — art stays dominant."""
    img = frame.convert("RGBA")
    w, h = img.size
    bar_h = 72
    overlay = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    draw = ImageDraw.Draw(overlay)
    for y in range(bar_h):
        a = int(90 * (1 - y / bar_h))
        draw.line([(0, y), (w, y)], fill=(20, 16, 30, a))
    img = Image.alpha_composite(img, overlay)
    draw = ImageDraw.Draw(img)
    label = "Mimi Learning World"
    font = _font(28)
    draw.text((24, 18), label, font=font, fill=(255, 255, 255, 240), stroke_width=2, stroke_fill=(40, 32, 50))
    if ICON.is_file():
        icon = Image.open(ICON).convert("RGBA")
        icon = icon.resize((52, 52), Image.Resampling.LANCZOS)
        img.paste(icon, (w - 76, 10), icon)
    return img.convert("RGB")


def import_from_cursor_assets() -> int:
    """Copy newly generated art from Cursor assets folder if present."""
    cursor_assets = Path(r"C:\Users\Asus\.cursor\projects\c-Users-Asus-OneDrive-Desktop-mimi-learning-world\assets")
    ART.mkdir(parents=True, exist_ok=True)
    copied = 0
    for stem in PROMO_NAMES:
        dest_has = find_art(stem)
        if dest_has:
            continue
        for ext in (".jpg", ".png", ".jpeg"):
            src = cursor_assets / f"{stem}{ext}"
            if src.is_file():
                shutil.copy2(src, ART / f"{stem}{ext}")
                copied += 1
                break
    return copied


def export_illustrated() -> bool:
    import_from_cursor_assets()
    missing = [s for s in PROMO_NAMES if find_art(s) is None]
    if missing:
        return False

    for i, stem in enumerate(PROMO_NAMES, start=1):
        path = find_art(stem)
        assert path is not None
        raw = Image.open(path).convert("RGB")
        phone = subtle_brand_bar(cover_crop_16_9(raw, PHONE))
        save_png(phone, out / f"phone-{i}.png")
        save_png(phone, out / f"tablet7-{i}.png")
        try:
            tablet = compose_tablet_variant(phone, TABLET10)
            save_png(tablet, out / f"tablet10-{i}.png")
        except OSError as err:
            print("skip tablet10", i, err)
        print("wrote", i, stem)
    return True


def export_vector_fallback() -> None:
    from store_promo_slides import all_promo_slides

    slides = all_promo_slides()
    for i, (slug, frame) in enumerate(slides, start=1):
        if frame.size != PHONE:
            frame = frame.resize(PHONE, Image.Resampling.LANCZOS)
        save_png(frame, out / f"phone-{i}.png")
        save_png(frame, out / f"tablet7-{i}.png")
        try:
            tablet = compose_tablet_variant(frame, TABLET10)
            save_png(tablet, out / f"tablet10-{i}.png")
        except OSError as err:
            print("skip tablet10", i, err)
        print("wrote", i, slug)


def export_feature_from_hero() -> None:
    cursor_assets = Path(r"C:\Users\Asus\.cursor\projects\c-Users-Asus-OneDrive-Desktop-mimi-learning-world\assets")
    for name in ("promo-feature-1024x500", "promo-01-hero"):
        path = ART / f"{name}.jpg"
        if not path.is_file():
            for ext in (".jpg", ".png"):
                c = cursor_assets / f"{name}{ext}"
                if c.is_file():
                    ART.mkdir(parents=True, exist_ok=True)
                    shutil.copy2(c, ART / f"{name}{ext}")
                    path = ART / f"{name}{ext}"
                    break
        if path.is_file():
            img = Image.open(path).convert("RGB")
            feat = cover_crop_16_9(img, (1024, 500))
            save_png(feat, root / "feature-1024x500.png")
            print("wrote feature-1024x500.png (from", name, ")")
            return
    hero = find_art("promo-01-hero")
    if hero:
        img = Image.open(hero).convert("RGB")
        feat = cover_crop_16_9(img, (1024, 500))
        save_png(feat, root / "feature-1024x500.png")
        print("wrote feature-1024x500.png (from hero art)")
        return
    save_png(compose_feature_graphic(), root / "feature-1024x500.png")
    print("wrote feature-1024x500.png (vector fallback)")


def main() -> None:
    if export_illustrated():
        export_feature_from_hero()
        print(
            f"done — illustrated promo-art → screenshots/phone-1..{len(PROMO_NAMES)}.png "
            "(Play phone max 8 — see README.md)"
        )
        return
    print("promo-art incomplete — using vector slides. Add JPG/PNG under store/graphics/promo-art/")
    export_vector_fallback()
    export_feature_from_hero()


if __name__ == "__main__":
    main()
