#!/usr/bin/env python3
"""Write art/learning_group_photo_prompts.jsonl for unified group-photo paintings."""

from __future__ import annotations

import json
import re
from pathlib import Path

from learning_group_photo_mise_en_scene import (
    build_game_backdrop_prompt,
    build_group_photo_prompt,
)

ROOT = Path(__file__).resolve().parents[1]
CAST_JSON = ROOT / "tools" / "learning_group_photo_cast.json"
WORLD_COPY = ROOT / "lib" / "features" / "world" / "l10n" / "world_copy.dart"
VISUALS = ROOT / "assets" / "data" / "mimi_visuals.json"
OUT = ROOT / "art" / "learning_group_photo_prompts.jsonl"
ASSET_ROOT = "assets/mimi"


def _parse_map(source: str, marker: str) -> dict[str, str]:
    chunk = source.split(marker, 1)[1]
    chunk = chunk.split("};", 1)[0]
    return dict(re.findall(r"'([^']+)':\s*'((?:\\'|[^'])*)'", chunk))


def _first_product_asset(category_id: str, cast: list[str], products_index: dict) -> str | None:
    prods = products_index.get(category_id, {})
    for pid in cast:
        rel = prods.get(pid)
        if rel:
            return rel
    return None


def main() -> int:
    cast_data = json.loads(CAST_JSON.read_text(encoding="utf-8"))["categories"]
    world = WORLD_COPY.read_text(encoding="utf-8")
    products_en = _parse_map(world, "_productsEn = ")
    categories_en = _parse_map(world, "_categoriesEn = ")
    vis = json.loads(VISUALS.read_text(encoding="utf-8"))
    products_index: dict[str, dict[str, str]] = {}
    for cat, items in vis["categoryProducts"].items():
        products_index[cat] = {item["id"]: item["asset"] for item in items}

    rows: list[dict] = []
    for category_id in sorted(cast_data.keys()):
        cast = cast_data[category_id]
        title = categories_en.get(category_id, category_id.replace("_", " ").title())
        ref = _first_product_asset(category_id, cast, products_index)
        stage = {
            "id": f"group_photo_{category_id}",
            "out": f"{ASSET_ROOT}/group_photos/{category_id}.jpg",
            "aspect": "16:9",
            "prompt": build_group_photo_prompt(category_id, cast, products_en, title),
        }
        if ref:
            stage["reference"] = ref
        rows.append(stage)
        rows.append(
            {
                "id": f"bg_game_{category_id}_group_photo",
                "out": f"{ASSET_ROOT}/backgrounds/games/{category_id}/group_photo.jpg",
                "aspect": "16:9",
                "prompt": build_game_backdrop_prompt(category_id, title),
            }
        )

    OUT.parent.mkdir(parents=True, exist_ok=True)
    with OUT.open("w", encoding="utf-8") as f:
        for row in rows:
            f.write(json.dumps(row, ensure_ascii=False) + "\n")
    print(f"wrote {len(rows)} rows -> {OUT}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())