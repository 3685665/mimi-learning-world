"""Export 512×512 Play icon from branding hero variant."""

from __future__ import annotations

from pathlib import Path

from PIL import Image, ImageFilter

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
SRC = ROOT / "assets/branding/app_icon.png"
OUT = HERE / "icon-512.png"
SIZE = 512


def main() -> None:
    if not SRC.is_file():
        raise SystemExit(f"Missing icon source: {SRC}")
    img = Image.open(SRC).convert("RGBA")
    w, h = img.size
    side = min(w, h)
    left = (w - side) // 2
    top = (h - side) // 2
    img = img.crop((left, top, left + side, top + side)).resize(
        (SIZE, SIZE), Image.Resampling.LANCZOS
    )
    img = img.filter(ImageFilter.UnsharpMask(radius=1.0, percent=110, threshold=2))
    img.save(OUT, "PNG", optimize=True)
    print("wrote", OUT)


if __name__ == "__main__":
    main()