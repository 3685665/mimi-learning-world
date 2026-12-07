#!/usr/bin/env python3
"""Copy shared Clothes play chrome into this repo (menus, start, lottie, fonts).

Learning World categories/products stay under assets/mimi/. This script only
brings UI shell assets from a sibling mimi-kids-clothes checkout.
"""

from __future__ import annotations

import shutil
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DESKTOP = ROOT.parent
CLOTHES = DESKTOP / "mimi-kids-clothes"

COPIES: list[tuple[Path, Path]] = [
    (CLOTHES / "assets" / "clothes" / "images" / "ui", ROOT / "assets" / "clothes" / "images" / "ui"),
    (CLOTHES / "assets" / "clothes" / "images" / "start", ROOT / "assets" / "clothes" / "images" / "start"),
    (CLOTHES / "assets" / "images" / "ui", ROOT / "assets" / "images" / "ui"),
    (CLOTHES / "assets" / "images" / "coloring", ROOT / "assets" / "images" / "coloring"),
    (CLOTHES / "assets" / "lottie", ROOT / "assets" / "lottie"),
    (CLOTHES / "assets" / "fonts", ROOT / "assets" / "fonts"),
    (CLOTHES / "assets" / "video" / "opening.mp4", ROOT / "assets" / "video" / "opening.mp4"),
]


def main() -> int:
    if not CLOTHES.is_dir():
        print(f"Missing clothes project: {CLOTHES}", file=sys.stderr)
        print("Clone or copy mimi-kids-clothes next to mimi-learning-world.", file=sys.stderr)
        return 1

    for src, dst in COPIES:
        if not src.exists():
            print(f"Skip missing source: {src}", file=sys.stderr)
            continue
        if src.is_file():
            dst.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(src, dst)
            print(f"Copied file {dst.relative_to(ROOT)}")
        else:
            if dst.exists():
                shutil.rmtree(dst)
            shutil.copytree(src, dst)
            print(f"Copied tree {dst.relative_to(ROOT)}")

    print("Done. Run: flutter pub get && flutter build web --release --no-wasm-dry-run")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())