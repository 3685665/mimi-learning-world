"""Copy Cursor-generated promo JPGs into store/graphics/promo-art/."""

from __future__ import annotations

import shutil
from pathlib import Path

ASSETS = Path(
    r"C:\Users\Asus\.cursor\projects\c-Users-Asus-OneDrive-Desktop-mimi-learning-world\assets"
)
DEST = Path(__file__).resolve().parent / "graphics" / "promo-art"

NAMES = (
    "promo-01-hero",
    "promo-02-five-games",
    "promo-03-park",
    "promo-04-play",
    "promo-05-kitchen",
    "promo-06-town",
    "promo-07-home",
    "promo-08-school",
    "promo-09-wonder",
    "promo-10-trust",
    "promo-feature-1024x500",
)


def main() -> None:
    DEST.mkdir(parents=True, exist_ok=True)
    n = 0
    for stem in NAMES:
        src = ASSETS / f"{stem}.jpg"
        if not src.is_file():
            print("missing", stem)
            continue
        dest = DEST / f"{stem}.jpg"
        shutil.copy2(src, dest)
        n += 1
    print(f"installed {n} posters → {DEST}")


if __name__ == "__main__":
    main()