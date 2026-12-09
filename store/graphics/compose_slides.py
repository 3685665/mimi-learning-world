"""Marketing frames for Play Store phone/tablet screenshots."""
from __future__ import annotations

import math
from dataclasses import dataclass
from pathlib import Path

from PIL import Image, ImageDraw, ImageFilter, ImageFont

ROOT = Path(__file__).resolve().parents[2]
FONT_BOLD = ROOT / "assets/fonts/Fredoka-Bold.ttf"
FONT_SEMI = ROOT / "assets/fonts/Fredoka-SemiBold.ttf"
ICON = Path(__file__).resolve().parent / "icon-512.png"


@dataclass(frozen=True)
class SlideCopy:
    headline: str
    subline: str
    badge: str
    accent: tuple[int, int, int]


SLIDES: dict[str, SlideCopy] = {
    "01-start": SlideCopy(
        headline="Meet Mimi!",
        subline="A magical start for curious little learners",
        badge="Free to try",
        accent=(255, 105, 160),
    ),
    "02-home": SlideCopy(
        headline="5 gentle games",
        subline="Explore · Match · Listen · Color · Puzzle",
        badge="Pick your favorite",
        accent=(120, 200, 255),
    ),
    "03-explore": SlideCopy(
        headline="Explore big worlds",
        subline="Dinosaurs, animals, colors & more",
        badge="Spoken words",
        accent=(90, 190, 255),
    ),
    "04-listen": SlideCopy(
        headline="Listen & learn",
        subline="Tap a picture — hear the word",
        badge="Many languages",
        accent=(255, 170, 120),
    ),
    "05-match": SlideCopy(
        headline="Match the pictures",
        subline="Calm memory fun with Mimi",
        badge="No timer stress",
        accent=(110, 210, 150),
    ),
    "06-color": SlideCopy(
        headline="Color cute scenes",
        subline="Fill friendly art with happy colors",
        badge="Creative play",
        accent=(255, 140, 190),
    ),
    "07-puzzle": SlideCopy(
        headline="Snap sweet puzzles",
        subline="Big pieces made for small hands",
        badge="Build confidence",
        accent=(180, 150, 240),
    ),
}


def _font(path: Path, size: int) -> ImageFont.FreeTypeFont | ImageFont.ImageFont:
    try:
        return ImageFont.truetype(str(path), size)
    except OSError:
        return ImageFont.load_default()


def _rounded_mask(size: tuple[int, int], radius: int) -> Image.Image:
    mask = Image.new("L", size, 0)
    draw = ImageDraw.Draw(mask)
    draw.rounded_rectangle((0, 0, size[0], size[1]), radius=radius, fill=255)
    return mask


def _draw_sparkles(draw: ImageDraw.ImageDraw, box: tuple[int, int, int, int], n: int, seed: int) -> None:
    rng = seed
    x0, y0, x1, y1 = box
    for i in range(n):
        rng = (rng * 1103515245 + 12345) & 0x7FFFFFFF
        x = x0 + (rng % max(1, x1 - x0))
        rng = (rng * 1103515245 + 12345) & 0x7FFFFFFF
        y = y0 + (rng % max(1, y1 - y0))
        r = 4 + (rng % 5)
        draw.ellipse((x - r, y - r, x + r, y + r), fill=(255, 230, 120, 180))


def _stroke_text(
    draw: ImageDraw.ImageDraw,
    xy: tuple[float, float],
    text: str,
    font: ImageFont.ImageFont,
    fill: tuple[int, int, int],
    stroke: int = 4,
    stroke_fill: tuple[int, int, int] = (255, 255, 255),
) -> None:
    draw.text(xy, text, font=font, fill=fill, stroke_width=stroke, stroke_fill=stroke_fill)


def compose_marketing_frame(raw: Image.Image, copy: SlideCopy, size: tuple[int, int]) -> Image.Image:
    """Full-bleed gameplay + bottom-left promo copy (no text boxes)."""
    w, h = size
    base = raw.convert("RGBA").resize(size, Image.Resampling.LANCZOS)

    # Bottom dim so the promo card reads on busy skies.
    overlay = Image.new("RGBA", size, (0, 0, 0, 0))
    od = ImageDraw.Draw(overlay)
    band = int(h * 0.38)
    for i in range(band):
        t = min(1.0, i / band)
        alpha = int(120 * (1.0 - t) ** 1.2)
        y = h - 1 - i
        od.line([(0, y), (w, y)], fill=(28, 24, 36, alpha))

    composed = Image.alpha_composite(base, overlay)
    draw = ImageDraw.Draw(composed)

    title_font = _font(FONT_BOLD, 96)
    sub_font = _font(FONT_SEMI, 44)
    badge_font = _font(FONT_BOLD, 34)
    brand_font = _font(FONT_SEMI, 30)

    ink = (45, 38, 55)
    ink_soft = (78, 68, 88)
    accent = copy.accent
    stroke_light = (255, 255, 255)
    stroke_dark = (45, 38, 55)

    # Bottom-left copy — transparent background, outline for contrast only.
    block_h = int(h * 0.34)
    tx, ty = 48, h - block_h - 32
    _stroke_text(draw, (tx, ty), copy.headline, title_font, ink, stroke=4, stroke_fill=stroke_light)
    draw.text(
        (tx, ty + 108),
        copy.subline,
        font=sub_font,
        fill=ink_soft,
        stroke_width=3,
        stroke_fill=stroke_light,
    )

    badge_text = copy.badge
    draw.text(
        (tx, ty + 168),
        badge_text,
        font=badge_font,
        fill=accent,
        stroke_width=3,
        stroke_fill=stroke_light,
    )

    brand = "Mimi Kids Learning"
    bb = draw.textbbox((0, 0), brand, font=brand_font)
    bw = bb[2] - bb[0]
    px = w - bw - 48
    py = 40
    _stroke_text(draw, (px, py), brand, brand_font, stroke_light, stroke=3, stroke_fill=stroke_dark)

    return composed.convert("RGB")


def compose_feature_graphic(size: tuple[int, int] = (1024, 500)) -> Image.Image:
    """1024×500 Play feature graphic — fairy sky + Mimi icon."""
    w, h = size
    img = Image.new("RGB", size)
    draw = ImageDraw.Draw(img)
    for y in range(h):
        t = y / h
        r = int(158 + (255 - 158) * t)
        g = int(216 + (230 - 216) * t)
        b = int(255 + (245 - 255) * t)
        draw.line([(0, y), (w, y)], fill=(r, g, b))

    # Hills
    hill = Image.new("RGBA", size, (0, 0, 0, 0))
    hd = ImageDraw.Draw(hill)
    hd.polygon(
        [(0, h), (0, int(h * 0.62)), (int(w * 0.35), int(h * 0.52)), (int(w * 0.62), int(h * 0.58)), (w, int(h * 0.55)), (w, h)],
        fill=(120, 200, 110, 220),
    )
    hd.polygon(
        [(0, h), (0, int(h * 0.72)), (int(w * 0.5), int(h * 0.64)), (w, int(h * 0.7)), (w, h)],
        fill=(90, 180, 95, 240),
    )
    img = Image.alpha_composite(img.convert("RGBA"), hill).convert("RGB")
    draw = ImageDraw.Draw(img)

    # Rainbow arc
    colors = [(255, 143, 168), (255, 179, 122), (255, 224, 122), (166, 230, 154), (143, 200, 245), (201, 168, 240)]
    cx, cy = int(w * 0.22), int(h * 0.92)
    for i, col in enumerate(colors):
        r = 280 - i * 22
        draw.arc((cx - r, cy - r, cx + r, cy + r), 200, 340, fill=col, width=18)

    # Castle silhouette right
    castle_x = int(w * 0.78)
    base_y = int(h * 0.68)
    draw.rectangle((castle_x - 70, base_y - 90, castle_x + 70, base_y), fill=(230, 160, 190))
    for tx in (castle_x - 90, castle_x, castle_x + 90):
        draw.polygon(
            [(tx - 35, base_y - 90), (tx, base_y - 150), (tx + 35, base_y - 90)],
            fill=(220, 120, 160),
        )

    if ICON.exists():
        icon = Image.open(ICON).convert("RGBA")
        icon = icon.resize((220, 220), Image.Resampling.LANCZOS)
        img.paste(icon, (56, h // 2 - 110), icon)

    title_font = _font(FONT_BOLD, 68)
    sub_font = _font(FONT_SEMI, 32)
    small_font = _font(FONT_SEMI, 26)
    ink = (45, 38, 55)
    ink_soft = (78, 68, 88)
    stroke_light = (255, 255, 255)
    tx = 304
    _stroke_text(draw, (tx, 118), "Mimi Kids Learning", title_font, ink, stroke=3, stroke_fill=stroke_light)
    draw.text(
        (tx, 200),
        "Calm ABC games for little learners",
        font=sub_font,
        fill=ink_soft,
        stroke_width=2,
        stroke_fill=stroke_light,
    )
    draw.text(
        (tx, 252),
        "No ads · Offline · Free to start",
        font=small_font,
        fill=ink_soft,
        stroke_width=2,
        stroke_fill=stroke_light,
    )

    # START pill mock
    pill = (300, 330, 520, 400)
    draw.rounded_rectangle(pill, radius=35, fill=(126, 220, 90), outline=(255, 255, 255), width=4)
    draw.polygon([(340, 365), (340, 395), (372, 380)], fill=(255, 255, 255))
    draw.text((392, 348), "START", font=_font(FONT_BOLD, 40), fill=(255, 255, 255))

    return img


def compose_tablet_variant(phone: Image.Image, size: tuple[int, int]) -> Image.Image:
    """Scale up phone marketing frame; add subtle side glow for 10\" tablets."""
    up = phone.resize(size, Image.Resampling.LANCZOS)
    glow = Image.new("RGBA", size, (0, 0, 0, 0))
    gd = ImageDraw.Draw(glow)
    for i in range(80):
        a = int(30 * (1 - i / 80))
        gd.rectangle((i, 0, size[0] - i, size[1]), outline=(255, 255, 255, a))
    return Image.alpha_composite(up.convert("RGBA"), glow).convert("RGB")
