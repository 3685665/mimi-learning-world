#!/usr/bin/env python3
"""Paint soft empty group-photo backdrops (no characters) per habitat setting.

Do NOT run for production — game plates come from sibling sync / git
(assets/mimi/backgrounds/games/*/group_photo.jpg). Use only if intentionally
replacing those plates.
"""

from __future__ import annotations

import json
import math
import random
from pathlib import Path

from PIL import Image, ImageDraw, ImageFilter

from learning_group_photo_mise_en_scene import SETTINGS

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "assets" / "mimi" / "backgrounds" / "games"
SIZE = (1024, 576)

TINT: dict[str, tuple[int, int, int]] = {
    "animals": (198, 228, 210),
    "food": (255, 236, 210),
    "daily_routines": (210, 238, 232),
    "clothes": (255, 228, 238),
    "colors_shapes": (232, 222, 248),
    "vehicles": (214, 224, 248),
    "emotions": (255, 242, 218),
    "home": (224, 238, 248),
    "social_skills": (255, 230, 238),
    "alphabet": (255, 242, 220),
    "numbers": (210, 238, 228),
    "body": (210, 236, 220),
    "weather": (220, 232, 252),
    "professions": (228, 224, 248),
    "shopping": (255, 238, 218),
}


def _sky_floor(category: str) -> Image.Image:
    w, h = SIZE
    sky_top = TINT.get(category, (255, 248, 242))
    sky_bot = tuple(min(255, c + 18) for c in sky_top)
    floor = tuple(max(0, c - 25) for c in sky_top)
    img = Image.new("RGB", SIZE)
    draw = ImageDraw.Draw(img)
    horizon = int(h * 0.36)
    for y in range(horizon):
        t = y / max(horizon - 1, 1)
        col = tuple(int(sky_top[i] * (1 - t) + sky_bot[i] * t) for i in range(3))
        draw.line([(0, y), (w, y)], fill=col)
    y0 = int(h * 0.34)
    for y in range(y0, h):
        t = (y - y0) / max(h - y0 - 1, 1)
        col = tuple(int(sky_bot[i] * (1 - t) + floor[i] * t) for i in range(3))
        draw.line([(0, y), (w, y)], fill=col)
    return img


def _soft_shapes(category: str, base: Image.Image) -> Image.Image:
    w, h = SIZE
    layer = Image.new("RGBA", SIZE, (0, 0, 0, 0))
    draw = ImageDraw.Draw(layer)
    rng = random.Random(hash(category) & 0xFFFFFFFF)
    tint = TINT.get(category, (200, 220, 210))
    # Upper habitat hints only
    for _ in range(6):
        cx = rng.randint(int(w * 0.08), int(w * 0.92))
        cy = rng.randint(int(h * 0.06), int(h * 0.28))
        rx = rng.randint(40, 120)
        ry = rng.randint(30, 90)
        col = (*tint, rng.randint(18, 42))
        draw.ellipse((cx - rx, cy - ry, cx + rx, cy + ry), fill=col)
    if category in {"animals", "weather", "emotions"}:
        draw.ellipse((w * 0.72, h * 0.04, w * 0.86, h * 0.18), fill=(255, 248, 200, 50))
    if category in {"home", "food", "shopping"}:
        draw.rounded_rectangle(
            (int(w * 0.06), int(h * 0.1), int(w * 0.94), int(h * 0.32)),
            radius=28,
            fill=(*tint, 28),
        )
    blurred = layer.filter(ImageFilter.GaussianBlur(radius=4.5))
    return Image.alpha_composite(base.convert("RGBA"), blurred)


def _floor_wash(base: Image.Image) -> Image.Image:
    w, h = SIZE
    layer = Image.new("RGBA", SIZE, (0, 0, 0, 0))
    draw = ImageDraw.Draw(layer)
    y0 = int(h * 0.38)
    for y in range(y0, h):
        t = (y - y0) / max(h - y0 - 1, 1)
        alpha = int(40 + 110 * t)
        draw.line([(0, y), (w, y)], fill=(255, 252, 248, alpha))
    cx, cy = w // 2, int(h * 0.92)
    rx, ry = int(w * 0.44), int(h * 0.08)
    for i in range(ry, 0, -1):
        t = i / ry
        draw.ellipse(
            (cx - int(rx * t), cy - i, cx + int(rx * t), cy + i),
            fill=(90, 75, 60, int(12 * t)),
        )
    return Image.alpha_composite(base, layer).convert("RGB")


def main() -> int:
    cast = json.loads((ROOT / "tools" / "learning_group_photo_cast.json").read_text())["categories"]
    for category in sorted(cast.keys()):
        base = _sky_floor(category)
        base = _soft_shapes(category, base)
        out = _floor_wash(base)
        dest = OUT / category / "group_photo.jpg"
        dest.parent.mkdir(parents=True, exist_ok=True)
        out.save(dest, "JPEG", quality=92, optimize=True)
        print(f"  {category}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())