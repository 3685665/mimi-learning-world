#!/usr/bin/env python3
"""Copy themed watercolor backgrounds from sibling Mimi games into Learning World."""

from __future__ import annotations

import json
import shutil
from pathlib import Path

DESKTOP = Path(__file__).resolve().parents[2]
ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "assets" / "mimi" / "backgrounds"
MANIFEST = ROOT / "assets" / "data" / "mimi_backgrounds.json"

PROJECTS = {
    "animals-world": DESKTOP / "mimi-kids-animals-world",
    "supermarket": DESKTOP / "mimi-kids-supermarket",
    "home": DESKTOP / "mimi-kids-home",
    "daily": DESKTOP / "mimi-kids-daily-routine",
    "vehicles": DESKTOP / "mimi-kids-vehicles",
    "people": DESKTOP / "mimi-kids-people-feelings",
    "clothes": DESKTOP / "mimi-kids-clothes",
}

# Learning category -> (project, backgrounds path under assets/, source aisle id)
CATEGORY_AISLES: dict[str, tuple[str, str, str]] = {
    "animals": ("animals-world", "supermarket/images/backgrounds", "safari"),
    "food": ("supermarket", "supermarket/images/backgrounds", "fruits"),
    "daily_routines": ("daily", "daily/images/backgrounds", "wash_care"),
    "clothes": ("home", "home/images/backgrounds", "kids_room"),
    "colors_shapes": ("home", "home/images/backgrounds", "kids_room"),
    "vehicles": ("vehicles", "vehicles/images/backgrounds", "road"),
    "emotions": ("people", "people_feelings/images/backgrounds", "feelings"),
    "home": ("home", "home/images/backgrounds", "living_room"),
    "social_skills": ("people", "people_feelings/images/backgrounds", "social_verbs"),
    "alphabet": ("home", "home/images/backgrounds", "kids_room"),
    "numbers": ("home", "home/images/backgrounds", "kids_room"),
    "body": ("people", "people_feelings/images/backgrounds", "body"),
    "weather": ("home", "home/images/backgrounds", "house_garden"),
    "professions": ("people", "people_feelings/images/backgrounds", "jobs"),
    "shopping": ("supermarket", "supermarket/images/backgrounds", "bakery"),
}

# Home-menu card art can use a different aisle than gameplay backgrounds.
MENU_SCENE_AISLES: dict[str, str] = {
    "animals": "safari",
}

FALLBACK_PROJECT = "home"
FALLBACK_PREFIX = "home/images/backgrounds"
FALLBACK_AISLE = "living_room"

PLAY_FILES = [
    "explore.jpg",
    "listen.jpg",
    "match.jpg",
    "puzzle.jpg",
    "paint.jpg",
    "shoppingList.jpg",
    "findTheProduct.jpg",
    "memory.jpg",
    "colorMatching.jpg",
    "countProducts.jpg",
    "sizeCompare.jpg",
    "picture_word.jpg",
    "group_photo.jpg",
    "word_sticker.jpg",
]

ALIASES = {"listen.jpg": ["talk_bubble.jpg"]}


def project_assets(project_key: str) -> Path:
    root = PROJECTS[project_key]
    return root / "assets"


def copy_file(src: Path, dst: Path) -> str | None:
    if not src.is_file():
        return None
    dst.parent.mkdir(parents=True, exist_ok=True)
    if src.suffix.lower() in {".jpg", ".jpeg"} and dst.suffix.lower() == ".webp":
        try:
            from PIL import Image

            with Image.open(src) as im:
                im.convert("RGB").save(dst, "WEBP", quality=88)
        except OSError:
            return None
    else:
        shutil.copy2(src, dst)
    return dst.relative_to(ROOT).as_posix()


def resolve_play_file(
    games_dir: Path,
    name: str,
    fallback_dir: Path,
    *,
    aisle_category: Path | None = None,
) -> Path | None:
    direct = games_dir / name
    if direct.is_file():
        return direct
    for alt in ALIASES.get(name, []):
        candidate = games_dir / alt
        if candidate.is_file():
            return candidate
    for fb_name in (
        "colorMatching.jpg",
        "findTheProduct.jpg",
        "memory.jpg",
        "shoppingList.jpg",
        "countProducts.jpg",
    ):
        candidate = games_dir / fb_name
        if candidate.is_file():
            return candidate
    if aisle_category is not None and aisle_category.is_file():
        return aisle_category
    fb = fallback_dir / name
    if fb.is_file():
        return fb
    for alt in ALIASES.get(name, []):
        candidate = fallback_dir / alt
        if candidate.is_file():
            return candidate
    return None


def sync_globals(manifest: dict) -> None:
    global_dir = OUT / "global"
    global_dir.mkdir(parents=True, exist_ok=True)
    g: dict[str, str] = {}

    home_bg = project_assets("home") / FALLBACK_PREFIX
    aw = project_assets("animals-world")

    pairs: list[tuple[str, Path, str]] = [
        ("home", home_bg / "global" / "home.jpg", "home.jpg"),
        ("aisleGallery", home_bg / "global" / "aisle_gallery.jpg", "aisle_gallery.jpg"),
        ("interiorWide", home_bg / "interior_wide.jpg", "interior_wide.jpg"),
        ("storefront", home_bg / "storefront.jpg", "storefront.jpg"),
        ("startMeadow", aw / "animals/images/start/meadow_gate.jpg", "start_meadow.jpg"),
        (
            "menuHome",
            aw / "supermarket/images/backgrounds/global/home.jpg",
            "menu_home.jpg",
        ),
    ]

    for key, src, fname in pairs:
        rel = copy_file(src, global_dir / fname)
        if rel:
            g[key] = rel

    # Learning World start plate (1024×576): Mimi + sign + START hotspots in code.
    start_cast = global_dir / "start_cast.jpg"
    if start_cast.is_file():
        g["startCast"] = start_cast.relative_to(ROOT).as_posix()
    else:
        rel = copy_file(
            aw / "animals/images/start/meadow_gate.jpg",
            start_cast,
        )
        if rel:
            g["startCast"] = rel

    calm_src = project_assets("clothes") / "clothes/images/ui/menu_calm_backdrop.jpg"
    calm_rel = copy_file(calm_src, global_dir / "menu_calm.jpg")
    if calm_rel:
        g["menuCalm"] = calm_rel

    ref_src = project_assets("clothes") / "clothes/images/ui/menu_reference_backdrop.jpg"
    ref_rel = copy_file(ref_src, global_dir / "menu_home.jpg")
    if ref_rel:
        g["menuHome"] = ref_rel

    manifest["global"] = g


def sync_category(cid: str, manifest: dict) -> None:
    project_key, prefix, aisle = CATEGORY_AISLES[cid]
    base = project_assets(project_key) / prefix
    fallback_games = project_assets(FALLBACK_PROJECT) / FALLBACK_PREFIX / "games" / FALLBACK_AISLE

    cat_src = base / "categories" / f"{aisle}.jpg"
    cat_dst = OUT / "categories" / f"{cid}.jpg"
    cat_rel = copy_file(cat_src, cat_dst)

    games_src = base / "games" / aisle
    games_dst = OUT / "games" / cid
    games_dst.mkdir(parents=True, exist_ok=True)
    play_paths: dict[str, str] = {}

    aisle_cat = base / "categories" / f"{aisle}.jpg"
    for fname in PLAY_FILES:
        src = resolve_play_file(
            games_src,
            fname,
            fallback_games,
            aisle_category=aisle_cat,
        )
        if src is None:
            continue
        rel = copy_file(src, games_dst / fname)
        if rel:
            play_paths[fname[:-4]] = rel

    ui_roots = {
        "animals-world": "supermarket/images/ui",
        "supermarket": "supermarket/images/ui",
        "home": "home/images/ui",
        "daily": "daily/images/ui",
        "vehicles": "vehicles/images/ui",
        "people": "people_feelings/images/ui",
    }
    scene_aisle = MENU_SCENE_AISLES.get(cid, aisle)
    menu_scene_candidates = []
    ui_rel = ui_roots.get(project_key)
    if ui_rel:
        ui_dir = project_assets(project_key) / ui_rel
        if project_key in ("supermarket", "animals-world"):
            menu_scene_candidates.append(ui_dir / f"menu_{scene_aisle}.jpg")
        menu_scene_candidates.append(ui_dir / f"menu_scene_{scene_aisle}.webp")
    menu_scene_candidates.extend(
        [
            project_assets("people")
            / f"people_feelings/images/ui/menu_scene_{scene_aisle}.webp",
            project_assets("home") / f"home/images/ui/menu_scene_{scene_aisle}.webp",
        ]
    )
    menu_rel = None
    menu_dst = OUT / "menu_scenes" / f"{cid}.webp"
    for candidate in menu_scene_candidates:
        menu_rel = copy_file(candidate, menu_dst)
        if menu_rel:
            break

    manifest["categories"][cid] = {
        "category": cat_rel,
        "menuScene": menu_rel,
        "source": f"{project_key}:{scene_aisle}",
        "play": play_paths,
    }


def main() -> int:
    manifest: dict = {"global": {}, "categories": {}}
    OUT.mkdir(parents=True, exist_ok=True)

    sync_globals(manifest)

    for cid in CATEGORY_AISLES:
        sync_category(cid, manifest)

    MANIFEST.write_text(json.dumps(manifest, indent=2), encoding="utf-8")
    print(f"Wrote {MANIFEST.relative_to(ROOT)}")
    missing = [k for k, v in manifest["categories"].items() if not v.get("category")]
    if missing:
        print("Missing category plates:", ", ".join(missing))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())