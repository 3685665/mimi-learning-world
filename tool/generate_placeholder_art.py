#!/usr/bin/env python3
"""Generate pastel placeholder PNGs for categories and games."""

from __future__ import annotations

import json
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parents[1]
CATALOG = ROOT / "assets" / "data" / "game_catalog.json"
CAT_OUT = ROOT / "assets" / "images" / "categories"
GAME_OUT = ROOT / "assets" / "images" / "games"

EMOJI = {
    "animals": "🐻",
    "food": "🍎",
    "daily_routines": "🪥",
    "clothes": "👕",
    "colors_shapes": "🔴",
    "vehicles": "🚌",
    "emotions": "😊",
    "home": "🏠",
    "social_skills": "👋",
    "alphabet": "🔤",
    "numbers": "🔢",
    "body": "🖐️",
    "weather": "☀️",
    "professions": "👩‍⚕️",
    "shopping": "🛒",
}

PALETTE = {
    "animals": "#A6DDB5",
    "food": "#FFD58C",
    "daily_routines": "#83C9BB",
    "clothes": "#F3B8C9",
    "colors_shapes": "#C8B7ED",
    "vehicles": "#A9B8F5",
    "emotions": "#FFE4B5",
    "home": "#B8E0F0",
    "social_skills": "#F3B8C9",
    "alphabet": "#FFD58C",
    "numbers": "#83C9BB",
    "body": "#A6DDB5",
    "weather": "#A9B8F5",
    "professions": "#C8B7ED",
    "shopping": "#FFD58C",
}


def _font(size: int) -> ImageFont.FreeTypeFont | ImageFont.ImageFont:
    for name in ("seguiemj.ttf", "Segoe UI Emoji.ttf", "arial.ttf"):
        try:
            return ImageFont.truetype(name, size)
        except OSError:
            continue
    return ImageFont.load_default()


def _draw_tile(path: Path, bg: str, glyph: str, subtitle: str = "") -> None:
    w, h = 512, 512
    img = Image.new("RGB", (w, h), bg)
    draw = ImageDraw.Draw(img)
    draw.rounded_rectangle((24, 24, w - 24, h - 24), radius=48, outline="#FFFFFF", width=8)
    font = _font(160)
    bbox = draw.textbbox((0, 0), glyph, font=font)
    tw, th = bbox[2] - bbox[0], bbox[3] - bbox[1]
    draw.text(((w - tw) / 2, (h - th) / 2 - 40), glyph, font=font, fill="#38434A", anchor="lt")
    if subtitle:
        sf = _font(36)
        sb = draw.textbbox((0, 0), subtitle, font=sf)
        sw = sb[2] - sb[0]
        draw.text(((w - sw) / 2, h - 120), subtitle, font=sf, fill="#38434A")
    path.parent.mkdir(parents=True, exist_ok=True)
    img.save(path, format="PNG", optimize=True)


def main() -> None:
    data = json.loads(CATALOG.read_text(encoding="utf-8"))
    for cat in data["categories"]:
        cid = cat["id"]
        emoji = EMOJI.get(cid, "⭐")
        color = PALETTE.get(cid, "#83C9BB")
        _draw_tile(CAT_OUT / f"{cid}.png", color, emoji)

    for game in data["games"]:
        cid = game["categoryId"]
        gid = game["id"]
        color = PALETTE.get(cid, "#FFF9F0")
        emoji = EMOJI.get(cid, "🎮")
        short = gid.replace("_", " ")[:18]
        out = GAME_OUT / cid / f"{gid}.png"
        _draw_tile(out, color, emoji, short)

    print(f"Wrote {len(data['categories'])} categories, {len(data['games'])} games")


if __name__ == "__main__":
    main()