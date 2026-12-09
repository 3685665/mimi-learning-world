#!/usr/bin/env python3
"""Copy paint (colouring) data for Learning World catalog products from sibling Mimi apps."""

from __future__ import annotations

import json
import re
import shutil
import sys
from pathlib import Path

try:
    from PIL import Image
except ImportError:
    print("Install Pillow: pip install Pillow", file=sys.stderr)
    raise SystemExit(1)

DESKTOP = Path(__file__).resolve().parents[2]
ROOT = Path(__file__).resolve().parents[1]
VISUALS = ROOT / "assets" / "data" / "mimi_visuals.json"
OUT_DIR = ROOT / "assets" / "images" / "coloring"
PALETTE_FILE = OUT_DIR / "palettes.json"
BRIDGE_DART = ROOT / "lib" / "features" / "world" / "data" / "product_pictogram_bridge.dart"

PROJECTS = {
    "animals": DESKTOP / "mimi-kids-animals-world",
    "home": DESKTOP / "mimi-kids-home",
    "clothes": DESKTOP / "mimi-kids-clothes",
    "supermarket": DESKTOP / "mimi-kids-supermarket",
    "vehicles": DESKTOP / "mimi-kids-vehicles",
    "daily": DESKTOP / "mimi-kids-daily-routine",
    "people": DESKTOP / "mimi-kids-people-feelings",
    "myworld": DESKTOP / "MyWorld",
}

# Learning category -> primary sibling project (matches sync_mimi_visuals product sources).
CATEGORY_PROJECT: dict[str, str] = {
    "animals": "animals",
    "food": "supermarket",
    "daily_routines": "daily",
    "clothes": "clothes",
    "colors_shapes": "myworld",
    "vehicles": "vehicles",
    "emotions": "people",
    "home": "home",
    "social_skills": "people",
    "alphabet": "myworld",
    "numbers": "myworld",
    "body": "people",
    "weather": "myworld",
    "professions": "people",
    "shopping": "supermarket",
}

FALLBACK_PROJECTS = (
    "myworld",
    "home",
    "daily",
    "people",
    "animals",
    "supermarket",
    "vehicles",
    "clothes",
)


def load_pictogram_bridge() -> dict[str, str]:
    text = BRIDGE_DART.read_text(encoding="utf-8")
    return {m.group(1): m.group(2) for m in re.finditer(r"'([^']+)': '([^']+)'", text)}


def legacy_art_id(product_id: str, pictogram: dict[str, str]) -> str:
    return pictogram.get(product_id, product_id)


def coloring_roots() -> dict[str, tuple[dict, Path]]:
    out: dict[str, tuple[dict, Path]] = {}
    for key, root in PROJECTS.items():
        col_dir = root / "assets" / "images" / "coloring"
        pal_path = col_dir / "palettes.json"
        if not pal_path.is_file():
            continue
        out[key] = (json.loads(pal_path.read_text(encoding="utf-8")), col_dir)
    return out


def find_source(
    product_id: str,
    legacy_id: str,
    primary: str,
    banks: dict[str, tuple[dict, Path]],
) -> tuple[str, dict, Path] | None:
    order = [primary, *FALLBACK_PROJECTS]
    seen: set[str] = set()
    for proj in order:
        if proj in seen or proj not in banks:
            continue
        seen.add(proj)
        pal, col_dir = banks[proj]
        for art_id in (product_id, legacy_id):
            if art_id not in pal:
                continue
            for ext in (".webp", ".png"):
                src = col_dir / f"{art_id}{ext}"
                if src.is_file():
                    return art_id, pal[art_id], src
    return None


def write_coloring_webp(src: Path, dest: Path) -> None:
    dest.parent.mkdir(parents=True, exist_ok=True)
    if src.suffix.lower() == ".webp":
        shutil.copy2(src, dest)
        return
    with Image.open(src) as im:
        im.save(dest, format="WEBP", quality=92, method=6)


def main() -> int:
    if not VISUALS.is_file():
        print(f"Run sync_mimi_visuals.py first (missing {VISUALS})", file=sys.stderr)
        return 1

    pictogram = load_pictogram_bridge()
    banks = coloring_roots()
    if not banks:
        print("No sibling coloring libraries found on Desktop.", file=sys.stderr)
        return 1

    visuals = json.loads(VISUALS.read_text(encoding="utf-8"))
    products = visuals.get("categoryProducts") or {}

    merged: dict[str, object] = {}
    if PALETTE_FILE.is_file():
        merged = json.loads(PALETTE_FILE.read_text(encoding="utf-8"))

    copied = 0
    missing: list[str] = []

    for category_id, entries in products.items():
        primary = CATEGORY_PROJECT.get(category_id, "myworld")
        for entry in entries:
            product_id = entry["id"]
            legacy_id = legacy_art_id(product_id, pictogram)
            hit = find_source(product_id, legacy_id, primary, banks)
            if hit is None:
                missing.append(f"{category_id}:{product_id}")
                continue

            _art_id, palette_entry, src = hit
            dest = OUT_DIR / f"{product_id}.webp"
            write_coloring_webp(src, dest)
            merged[product_id] = palette_entry
            copied += 1

    OUT_DIR.mkdir(parents=True, exist_ok=True)
    PALETTE_FILE.write_text(json.dumps(merged, indent=2), encoding="utf-8")

    print(f"Paint assets: {copied} pictures, palettes.json keys: {len(merged)}")
    if missing:
        print(f"Still missing colouring ({len(missing)}):")
        for line in missing:
            print(f"  {line}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())