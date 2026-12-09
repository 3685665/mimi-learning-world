"""Play Store feature graphic 1024×500 — illustrated art only (Learning).

Source: promo-art/promo-feature-1024x500.jpg — no Fredoka pill overlay.

  python store/graphics/make_feature_graphic.py
"""
from __future__ import annotations

from pathlib import Path

from PIL import Image, ImageFilter

HERE = Path(__file__).resolve().parent
OUT = HERE / "feature-1024x500.png"
TARGET = (1024, 500)
# Bias crop to keep title (top) and Mimi (left) in frame after 16:9 → 1024×500.
FOCUS_X = 0.5
FOCUS_Y = 0.32

SOURCES = (
    HERE / "promo-art/promo-feature-1024x500.jpg",
    Path(r"C:\Users\Asus\.cursor\projects\c-Users-Asus-OneDrive-Desktop-mimi-learning-world\assets")
    / "learning-feature-1024x500.jpg",
)


def cover_crop(
    src: Image.Image,
    size: tuple[int, int] = TARGET,
    *,
    focus_x: float = FOCUS_X,
    focus_y: float = FOCUS_Y,
) -> Image.Image:
    tw, th = size
    sw, sh = src.size
    target_ratio = tw / th
    src_ratio = sw / sh
    if src_ratio > target_ratio:
        new_w = int(sh * target_ratio)
        left = int((sw - new_w) * focus_x)
        left = max(0, min(left, sw - new_w))
        box = (left, 0, left + new_w, sh)
    else:
        new_h = int(sw / target_ratio)
        top = int((sh - new_h) * focus_y)
        top = max(0, min(top, sh - new_h))
        box = (0, top, sw, top + new_h)
    return src.crop(box).resize(size, Image.Resampling.LANCZOS)


def compose_feature_graphic(size: tuple[int, int] = TARGET) -> Image.Image:
    for path in SOURCES:
        if path.is_file():
            img = cover_crop(Image.open(path).convert("RGB"), size)
            return img.filter(ImageFilter.UnsharpMask(radius=1.2, percent=115, threshold=2))
    raise SystemExit("Missing promo-feature-1024x500.jpg — run install_learning_promo_art.py")


def main() -> None:
    img = compose_feature_graphic()
    img.save(OUT, "PNG", optimize=True)
    print("wrote", OUT)


if __name__ == "__main__":
    main()