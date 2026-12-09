#!/usr/bin/env python3
"""Legacy collage composer (product PNGs on category JPEG).

Prefer unified suluboya paintings from art/learning_group_photo_prompts.jsonl
→ art/staging → tool/sync_learning_group_photo_assets.py.
Backdrops: tool/render_group_photo_backdrops.py.
"""

from __future__ import annotations

import argparse
import json
import math
import random
from pathlib import Path

from PIL import Image, ImageDraw, ImageEnhance, ImageFilter

ROOT = Path(__file__).resolve().parents[1]
VISUALS = ROOT / "assets" / "data" / "mimi_visuals.json"
CAST_JSON = ROOT / "tools" / "learning_group_photo_cast.json"
LAYOUT_JSON = ROOT / "tools" / "group_photo_layout.json"
CAT_BG = ROOT / "assets" / "mimi" / "backgrounds" / "categories"
OUT_PHOTOS = ROOT / "assets" / "mimi" / "group_photos"
OUT_BACKDROPS = ROOT / "assets" / "mimi" / "backgrounds" / "games"
SIZE = (1024, 576)

# Pastel floor washes per habitat (ARGB-ish RGB tuples for floor gradient).
FLOOR_TINT: dict[str, tuple[int, int, int]] = {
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


def _load_layout() -> list[tuple[int, int, int]]:
    data = json.loads(LAYOUT_JSON.read_text(encoding="utf-8"))
    rows: list[tuple[int, int, int]] = []
    for key in ("backRow", "frontRow"):
        for x, y, h in data[key]:
            rows.append((int(x), int(y), int(h)))
    return rows


def _load_product_paths() -> dict[str, dict[str, Path]]:
    vis = json.loads(VISUALS.read_text(encoding="utf-8"))
    out: dict[str, dict[str, Path]] = {}
    for cat, items in vis["categoryProducts"].items():
        out[cat] = {item["id"]: ROOT / item["asset"] for item in items}
    return out


def _category_backdrop(category: str) -> Image.Image:
    path = CAT_BG / f"{category}.jpg"
    if not path.is_file():
        path = CAT_BG / f"{category}.webp"
    if not path.is_file():
        base = Image.new("RGB", SIZE, FLOOR_TINT.get(category, (255, 248, 242)))
        return base
    im = Image.open(path).convert("RGB")
    im = im.resize(SIZE, Image.Resampling.LANCZOS)
    im = ImageEnhance.Brightness(im).enhance(1.05)
    im = im.filter(ImageFilter.GaussianBlur(radius=0.8))
    return im


def _paper_veil(size: tuple[int, int], alpha: int = 28) -> Image.Image:
    rng = random.Random(42)
    layer = Image.new("RGBA", size, (255, 252, 248, alpha))
    draw = ImageDraw.Draw(layer)
    for _ in range(120):
        x, y = rng.randint(0, size[0] - 1), rng.randint(0, size[1] - 1)
        r = rng.randint(1, 3)
        col = (255, 255, 255, rng.randint(8, 22))
        draw.ellipse((x - r, y - r, x + r, y + r), fill=col)
    return layer


def _paint_order(slot_count: int) -> list[int]:
    """Back row from wings toward center; front row likewise so focal figures overlap neighbors."""
    if slot_count <= 5:
        return list(range(slot_count))
    back = [0, 4, 1, 3, 2]
    front = [5, 9, 6, 8, 7]
    order = [i for i in back + front if i < slot_count]
    if len(order) < slot_count:
        order.extend(i for i in range(slot_count) if i not in order)
    return order


def _vignette(size: tuple[int, int], strength: int = 34) -> Image.Image:
    w, h = size
    sw, sh = max(w // 4, 1), max(h // 4, 1)
    small = Image.new("RGBA", (sw, sh), (0, 0, 0, 0))
    cx, cy = sw / 2, sh * 0.46
    rx, ry = sw * 0.58, sh * 0.62
    for y in range(sh):
        for x in range(sw):
            nx = (x - cx) / rx
            ny = (y - cy) / ry
            t = min(1.0, max(0.0, (nx * nx + ny * ny - 0.52) / 0.55))
            if t > 0:
                small.putpixel((x, y), (28, 32, 48, int(strength * t * t)))
    layer = small.resize((w, h), Image.Resampling.BILINEAR)
    return layer.filter(ImageFilter.GaussianBlur(radius=3.5))


def _group_ground_mark(size: tuple[int, int], slots: list[tuple[int, int, int]]) -> Image.Image:
    if not slots:
        return Image.new("RGBA", size, (0, 0, 0, 0))
    xs = [s[0] for s in slots]
    ys = [s[1] for s in slots]
    layer = Image.new("RGBA", size, (0, 0, 0, 0))
    draw = ImageDraw.Draw(layer)
    pad_x = 58
    cx = (min(xs) + max(xs)) // 2
    cy = max(ys) + 6
    rx = (max(xs) - min(xs)) // 2 + pad_x
    ry = 22
    for i in range(ry, 0, -1):
        t = i / ry
        alpha = int(14 * t)
        draw.ellipse(
            (cx - int(rx * t), cy - i, cx + int(rx * t), cy + i),
            fill=(72, 58, 46, alpha),
        )
    return layer


def _stage_floor(category: str, size: tuple[int, int]) -> Image.Image:
    w, h = size
    tint = FLOOR_TINT.get(category, (255, 248, 242))
    layer = Image.new("RGBA", size, (0, 0, 0, 0))
    draw = ImageDraw.Draw(layer)
    y0 = int(h * 0.38)
    for y in range(y0, h):
        t = (y - y0) / max(h - y0 - 1, 1)
        alpha = int(35 + 95 * t)
        draw.line([(0, y), (w, y)], fill=(*tint, alpha))
    cx, cy = w // 2, int(h * 0.88)
    rx, ry = int(w * 0.46), int(h * 0.1)
    for i in range(ry, 0, -1):
        t = i / ry
        alpha = int(18 * t)
        draw.ellipse(
            (cx - int(rx * t), cy - i, cx + int(rx * t), cy + i),
            fill=(90, 70, 55, alpha),
        )
    return layer


def _shadow(size: tuple[int, int], foot_x: int, foot_y: int, width: int) -> Image.Image:
    layer = Image.new("RGBA", size, (0, 0, 0, 0))
    sw = max(int(width * 0.78), 26)
    sh = max(int(width * 0.18), 9)
    oval = Image.new("RGBA", (sw, sh), (0, 0, 0, 0))
    for y in range(sh):
        for x in range(sw):
            nx = (x - sw / 2) / (sw / 2)
            ny = (y - sh / 2) / (sh / 2)
            if nx * nx + ny * ny <= 1.0:
                oval.putpixel((x, y), (45, 35, 28, 68))
    oval = oval.filter(ImageFilter.GaussianBlur(radius=2.8))
    layer.paste(oval, (foot_x - sw // 2, foot_y - sh // 3), oval)
    return layer


def _paste_character(
    canvas: Image.Image,
    product: Path,
    foot_x: int,
    foot_y: int,
    art_h: int,
    *,
    back_row: bool,
) -> None:
    if not product.is_file():
        return
    scale = 0.84 if back_row else 1.0
    art_h = int(art_h * scale)
    box_w = int(art_h * 1.05)
    box_h = int(art_h * 1.08)
    char = Image.open(product).convert("RGBA")
    char.thumbnail((box_w, box_h), Image.Resampling.LANCZOS)
    shadow = _shadow(canvas.size, foot_x, foot_y, char.width)
    canvas.alpha_composite(shadow)
    ox = foot_x - char.width // 2
    oy = foot_y - char.height
    canvas.alpha_composite(char, (ox, oy))


def compose_stage(category: str, cast: list[str], slots: list[tuple[int, int, int]], products: dict[str, Path]) -> Image.Image:
    base = _category_backdrop(category).convert("RGBA")
    base = Image.alpha_composite(base, _stage_floor(category, SIZE))
    active_slots = [slots[i] for i in range(min(len(slots), len(cast)))]
    base = Image.alpha_composite(base, _group_ground_mark(SIZE, active_slots))
    paint = _paint_order(min(len(slots), len(cast)))
    for i in paint:
        if i >= len(cast):
            continue
        foot_x, foot_y, art_h = slots[i]
        prod = products.get(cast[i])
        if prod is None:
            continue
        _paste_character(
            base,
            prod,
            foot_x,
            foot_y,
            art_h,
            back_row=i < 5,
        )
    warm = Image.new("RGBA", SIZE, (255, 245, 235, 24))
    base = Image.alpha_composite(base, warm)
    base = Image.alpha_composite(base, _vignette(SIZE))
    base = Image.alpha_composite(base, _paper_veil(SIZE, 20))
    rgb = base.convert("RGB")
    rgb = ImageEnhance.Color(rgb).enhance(1.06)
    rgb = ImageEnhance.Brightness(rgb).enhance(1.02)
    return rgb


def compose_backdrop(category: str) -> Image.Image:
    w, h = SIZE
    base = _category_backdrop(category).convert("RGBA")
    base = base.filter(ImageFilter.GaussianBlur(radius=2.2))
    darken = Image.new("RGBA", SIZE, (255, 255, 255, 0))
    draw = ImageDraw.Draw(darken)
    for y in range(h):
        t = y / max(h - 1, 1)
        alpha = int(10 + 55 * math.sin(t * math.pi * 0.85))
        draw.line([(0, y), (w, y)], fill=(255, 252, 248, alpha))
    base = Image.alpha_composite(base, darken)
    base = Image.alpha_composite(base, _stage_floor(category, SIZE))
    scrim = Image.new("RGBA", SIZE, (180, 210, 230, 38))
    base = Image.alpha_composite(base, scrim)
    base = Image.alpha_composite(base, _paper_veil(SIZE, 32))
    return base.convert("RGB")


def _write_jpg(im: Image.Image, dest: Path) -> None:
    dest.parent.mkdir(parents=True, exist_ok=True)
    tmp = dest.with_suffix(".tmp.jpg")
    im.save(tmp, "JPEG", quality=92, optimize=True)
    tmp.replace(dest)


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--only", nargs="*", help="category ids to render")
    args = parser.parse_args()

    if not CAST_JSON.is_file():
        print("Missing tools/learning_group_photo_cast.json — run cast generator first.")
        return 1
    if not LAYOUT_JSON.is_file():
        print("Missing tools/group_photo_layout.json")
        return 1

    cast_data = json.loads(CAST_JSON.read_text(encoding="utf-8"))["categories"]
    slots = _load_layout()
    product_index = _load_product_paths()

    targets = sorted(cast_data.keys())
    if args.only:
        targets = [c for c in targets if c in args.only]

    for category in targets:
        cast = cast_data[category]
        products = product_index.get(category, {})
        stage = compose_stage(category, cast, slots, products)
        backdrop = compose_backdrop(category)
        _write_jpg(stage, OUT_PHOTOS / f"{category}.jpg")
        _write_jpg(backdrop, OUT_BACKDROPS / category / "group_photo.jpg")
        print(f"  {category}")

    print(f"Wrote {len(targets)} group photos + backdrops")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())