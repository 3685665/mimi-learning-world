#!/usr/bin/env python3
"""Ship staged group-photo JPEGs from art/staging into assets per learning_group_photo_prompts.jsonl."""

from __future__ import annotations

import argparse
import json
import math
from pathlib import Path

from PIL import Image, ImageDraw, ImageEnhance, ImageFilter

ROOT = Path(__file__).resolve().parents[1]
JSONL = ROOT / "art" / "learning_group_photo_prompts.jsonl"
STAGING = ROOT / "art" / "staging"
SIZE = (1024, 576)


def _backdrop_from_stage(stage_path: Path, dest: Path) -> None:
    im = Image.open(stage_path).convert("RGB")
    im = im.resize(SIZE, Image.Resampling.LANCZOS)
    base = im.filter(ImageFilter.GaussianBlur(radius=2.4)).convert("RGBA")
    w, h = SIZE
    veil = Image.new("RGBA", SIZE, (255, 252, 248, 0))
    draw = ImageDraw.Draw(veil)
    for y in range(h):
        t = y / max(h - 1, 1)
        alpha = int(12 + 70 * t)
        draw.line([(0, y), (w, y)], fill=(255, 252, 248, alpha))
    out = Image.alpha_composite(base, veil).convert("RGB")
    dest.parent.mkdir(parents=True, exist_ok=True)
    out.save(dest, "JPEG", quality=92, optimize=True)


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--staging", type=Path, default=STAGING)
    parser.add_argument("--only", nargs="*", help="row ids without group_photo_ prefix")
    parser.add_argument("--synth-backdrop", action="store_true", help="blur stage for missing bg rows")
    args = parser.parse_args()

    if not JSONL.is_file():
        print("Run tool/build_learning_group_photo_prompts.py first.")
        return 1

    stage_rows: dict[str, Path] = {}
    for line in JSONL.read_text(encoding="utf-8").splitlines():
        if not line.strip():
            continue
        row = json.loads(line)
        row_id = row["id"]
        if args.only:
            cat = row_id.removeprefix("group_photo_").removeprefix("bg_game_").removesuffix("_group_photo")
            if cat not in args.only and row_id not in args.only:
                continue
        stem = row_id
        src = args.staging / f"{stem}.jpg"
        if not src.is_file():
            alt = args.staging / f"{row_id.removeprefix('bg_game_').removesuffix('_group_photo')}.jpg"
            if row_id.startswith("bg_game_") and alt.is_file():
                src = alt
            else:
                continue
        dest = ROOT / row["out"]
        dest.parent.mkdir(parents=True, exist_ok=True)
        im = Image.open(src).convert("RGB").resize(SIZE, Image.Resampling.LANCZOS)
        im.save(dest, "JPEG", quality=92, optimize=True)
        print(f"  {dest.relative_to(ROOT)}")
        if row_id.startswith("group_photo_"):
            stage_rows[row_id.removeprefix("group_photo_")] = dest

    if args.synth_backdrop:
        for line in JSONL.read_text(encoding="utf-8").splitlines():
            row = json.loads(line)
            if not row["id"].startswith("bg_game_"):
                continue
            cat = row["id"].removeprefix("bg_game_").removesuffix("_group_photo")
            if args.only and cat not in args.only:
                continue
            stage = stage_rows.get(cat) or (ROOT / f"assets/mimi/group_photos/{cat}.jpg")
            dest = ROOT / row["out"]
            if dest.is_file() and not args.only:
                continue
            if stage.is_file():
                _backdrop_from_stage(stage, dest)
                print(f"  backdrop {dest.relative_to(ROOT)}")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())