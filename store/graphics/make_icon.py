"""Export 512×512 Play icon from branding hero variant."""

from __future__ import annotations

from pathlib import Path

from PIL import Image, ImageDraw, ImageFilter

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
SRC = (
    ROOT
    / "assets/branding/app_icon_variants/mimi_autism/fresh/mimi_icon_fresh_01_hero_cheer.jpg"
)
OUT = HERE / "icon-512.png"
SIZE = 512


def main() -> None:
    if not SRC.is_file():
        raise SystemExit(f"Missing icon source: {SRC}")
    img = Image.open(SRC).convert("RGB")
    w, h = img.size
    side = min(w, h)
    left = (w - side) // 2
    top = (h - side) // 2
    img = img.crop((left, top, left + side, top + side)).resize(
        (SIZE, SIZE), Image.Resampling.LANCZOS
    )
    # Slight round-mask vignette for Play polish (keeps square export).
    mask = Image.new("L", (SIZE, SIZE), 0)
    draw = ImageDraw.Draw(mask)
    draw.rounded_rectangle((0, 0, SIZE, SIZE), radius=int(SIZE * 0.18), fill=255)
    rounded = Image.new("RGBA", (SIZE, SIZE), (255, 255, 255, 0))
    rounded.paste(img, (0, 0))
    rounded.putalpha(mask)
    flat = Image.new("RGB", (SIZE, SIZE), (255, 255, 255))
    flat.paste(rounded, mask=rounded.split()[-1])
    flat = flat.filter(ImageFilter.UnsharpMask(radius=1.0, percent=110, threshold=2))
    flat.save(OUT, "PNG", optimize=True)
    print("wrote", OUT)


if __name__ == "__main__":
    main()