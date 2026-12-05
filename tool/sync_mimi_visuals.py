#!/usr/bin/env python3
"""Copy visuals from all Mimi apps + MyWorld into Learning World assets."""

from __future__ import annotations

import json
import shutil
from pathlib import Path

DESKTOP = Path(__file__).resolve().parents[2]
ROOT = Path(__file__).resolve().parents[1]
CATALOG = ROOT / "assets" / "data" / "game_catalog.json"
OUT_VISUALS = ROOT / "assets" / "data" / "mimi_visuals.json"
CAT_DIR = ROOT / "assets" / "mimi" / "categories"
GAME_DIR = ROOT / "assets" / "mimi" / "games"

PROJECTS = {
    "animals": DESKTOP / "mimi-kids-animals-world",
    "home": DESKTOP / "mimi-kids-home",
    "clothes": DESKTOP / "mimi-kids-clothes",
    "supermarket": DESKTOP / "mimi-kids-supermarket",
    "vehicles": DESKTOP / "mimi-kids-vehicles",
    "daily": DESKTOP / "mimi-kids-daily-routine",
    "people": DESKTOP / "mimi-kids-people-feelings",
    "myworld": DESKTOP / "MyWorld",
    "learning": ROOT,
}

CATEGORY_SOURCES = {
    "animals": PROJECTS["animals"] / "assets/animals/images/categories/pets.webp",
    "food": PROJECTS["supermarket"] / "assets/supermarket/images/categories/fruits.webp",
    "daily_routines": PROJECTS["daily"] / "assets/daily/images/categories/wake_morning.webp",
    "clothes": PROJECTS["clothes"] / "assets/clothes/images/categories/tops.webp",
    "colors_shapes": PROJECTS["myworld"] / "assets/images/items/shapeCircle.webp",
    "vehicles": PROJECTS["vehicles"] / "assets/vehicles/images/categories/road.webp",
    "emotions": PROJECTS["people"] / "assets/people_feelings/images/ui/menu_scene_feelings.webp",
    "home": PROJECTS["home"] / "assets/home/images/categories/living_room.webp",
    "social_skills": PROJECTS["people"] / "assets/people_feelings/images/ui/menu_scene_social_verbs.webp",
    "alphabet": PROJECTS["myworld"] / "assets/images/items/letterA.webp",
    "numbers": PROJECTS["myworld"] / "assets/images/items/number1.webp",
    "body": PROJECTS["people"] / "assets/people_feelings/images/ui/menu_scene_body.webp",
    "weather": PROJECTS["myworld"] / "assets/images/items/weatherSunny.webp",
    "professions": PROJECTS["people"] / "assets/people_feelings/images/ui/menu_scene_jobs.webp",
    "shopping": PROJECTS["supermarket"] / "assets/supermarket/images/categories/bakery.webp",
}

# Per-game overrides (relative to a project root key).
GAME_OVERRIDES: dict[str, tuple[str, str]] = {
    "match_animals": ("animals", "assets/animals/images/products/pets/cat.webp"),
    "animal_shadows": ("animals", "assets/animals/images/products/pets/dog.webp"),
    "animal_homes": ("home", "assets/home/images/products/house_garden/sandbox.webp"),
    "animal_sounds": ("animals", "assets/animals/images/products/pets/parrot.webp"),
    "animal_food": ("animals", "assets/animals/images/products/farm/chicken.webp"),
    "fruit_match": ("supermarket", "assets/supermarket/images/products/fruits/apple.webp"),
    "fruit_or_vegetable": ("supermarket", "assets/supermarket/images/products/vegetables/carrot.webp"),
    "make_a_plate": ("supermarket", "assets/supermarket/images/products/fruits/banana.webp"),
    "grocery_shopping": ("supermarket", "assets/supermarket/images/products/fruits/strawberry.webp"),
    "food_by_color": ("myworld", "assets/images/items/colorRed.webp"),
    "brush_teeth": ("daily", "assets/daily/images/products/wash_care/brush_teeth.webp"),
    "wash_hands": ("daily", "assets/daily/images/products/wash_care/wash_hands.webp"),
    "morning_routine": ("daily", "assets/daily/images/products/wake_morning/make_bed.webp"),
    "bedtime_routine": ("daily", "assets/daily/images/products/rest_night/bedtime_story.webp"),
    "toilet_routine": ("home", "assets/home/images/products/bathroom/toilet.webp"),
    "dress_up": ("clothes", "assets/clothes/images/products/dress_up/crown.webp"),
    "sock_match": ("clothes", "assets/clothes/images/products/footwear/sneakers.webp"),
    "weather_clothes": ("clothes", "assets/clothes/images/products/outerwear/raincoat.webp"),
    "sort_clothes": ("clothes", "assets/clothes/images/products/tops/t_shirt.webp"),
    "organize_wardrobe": ("home", "assets/home/images/products/bedroom/wardrobe.webp"),
    "color_match": ("myworld", "assets/images/items/colorBlue.webp"),
    "shape_puzzle": ("myworld", "assets/images/items/shapeStar.webp"),
    "find_the_color": ("myworld", "assets/images/items/colorGreen.webp"),
    "build_a_picture": ("myworld", "assets/images/items/schoolPaint.webp"),
    "shape_sorting": ("myworld", "assets/images/items/shapeSquare.webp"),
    "vehicle_match": ("vehicles", "assets/vehicles/images/products/road/vehicleCar.webp"),
    "land_air_sea": ("vehicles", "assets/vehicles/images/products/air/vehicleAirplane.webp"),
    "complete_vehicle": ("vehicles", "assets/vehicles/images/products/road/vehicleBus.webp"),
    "vehicle_sounds": ("vehicles", "assets/vehicles/images/products/emergency/vehicleFireTruck.webp"),
    "traffic_puzzle": ("vehicles", "assets/vehicles/images/products/road_garage/traffic_light.webp"),
    "emotion_match": ("people", "assets/people_feelings/images/products/feelings/happy.webp"),
    "name_emotion": ("people", "assets/people_feelings/images/products/feelings/sad.webp"),
    "how_do_i_feel": ("people", "assets/people_feelings/images/products/feelings/excited.webp"),
    "what_helps_me": ("people", "assets/people_feelings/images/products/feelings/calm.webp"),
    "emotion_stories": ("people", "assets/people_feelings/images/products/feeling_verbs/smile.webp"),
    "room_sorting": ("home", "assets/home/images/products/living_room/sofa.webp"),
    "clean_my_room": ("home", "assets/home/images/products/kids_room/toy_box.webp"),
    "find_object": ("home", "assets/home/images/products/living_room/book.webp"),
    "kitchen_helper": ("home", "assets/home/images/products/kitchen/plate.webp"),
    "home_safety": ("home", "assets/home/images/products/home_parts/smoke_detector.webp"),
    "say_hello": ("people", "assets/people_feelings/images/products/polite_words/hello.webp"),
    "ask_for_help": ("people", "assets/people_feelings/images/products/social_verbs/help.webp"),
    "taking_turns": ("daily", "assets/daily/images/products/learn_play/wait_turn.webp"),
    "everyday_conversations": ("people", "assets/people_feelings/images/products/social_verbs/talk.webp"),
    "personal_space": ("people", "assets/people_feelings/images/products/social_verbs/hug.webp"),
    "letter_match": ("myworld", "assets/images/items/letterB.webp"),
    "find_letter": ("myworld", "assets/images/items/letterC.webp"),
    "letter_sounds": ("myworld", "assets/images/items/letterD.webp"),
    "first_letter": ("myworld", "assets/images/items/letterE.webp"),
    "letter_puzzle": ("myworld", "assets/images/items/letterF.webp"),
    "number_match": ("myworld", "assets/images/items/number2.webp"),
    "count_objects": ("myworld", "assets/images/items/number3.webp"),
    "number_quantity": ("myworld", "assets/images/items/number4.webp"),
    "missing_number": ("myworld", "assets/images/items/number5.webp"),
    "simple_addition": ("myworld", "assets/images/items/number6.webp"),
    "body_parts_match": ("people", "assets/people_feelings/images/products/body/hand.webp"),
    "complete_face": ("people", "assets/people_feelings/images/products/face/eye.webp"),
    "body_puzzle": ("people", "assets/people_feelings/images/products/body/foot.webp"),
    "five_senses": ("people", "assets/people_feelings/images/products/face/nose.webp"),
    "body_actions": ("daily", "assets/daily/images/products/move_body/jump_play.webp"),
    "weather_match": ("myworld", "assets/images/items/weatherRainy.webp"),
    "dress_for_weather": ("myworld", "assets/images/items/seasonMittem.webp"),
    "season_sorting": ("myworld", "assets/images/items/timeMorning.webp"),
    "weather_puzzle": ("myworld", "assets/images/items/weatherSnowy.webp"),
    "build_a_day": ("myworld", "assets/images/items/timeAfternoon.webp"),
    "profession_match": ("people", "assets/people_feelings/images/products/jobs/doctor.webp"),
    "tools_for_jobs": ("people", "assets/people_feelings/images/products/jobs/firefighter.webp"),
    "who_does_what": ("people", "assets/people_feelings/images/products/jobs/teacher.webp"),
    "dress_worker": ("people", "assets/people_feelings/images/products/jobs/police.webp"),
    "community_helpers": ("people", "assets/people_feelings/images/products/jobs/vet.webp"),
    "shopping_list": ("supermarket", "assets/supermarket/images/products/bakery/bread.webp"),
    "find_product": ("supermarket", "assets/supermarket/images/products/drinks/milk_drink.webp"),
    "checkout": ("supermarket", "assets/supermarket/images/products/snacks/biscuit.webp"),
    "coin_match": ("myworld", "assets/images/items/utensilPlate.webp"),
    "simple_budget": ("supermarket", "assets/supermarket/images/products/fruits/pear.webp"),
}

CATEGORY_POOLS: dict[str, list[tuple[str, str]]] = {
    "animals": [
        ("animals", "assets/animals/images/products/pets/kitten.webp"),
        ("animals", "assets/animals/images/products/farm/cow.webp"),
        ("myworld", "assets/images/items/animalBear.webp"),
    ],
    "food": [
        ("supermarket", "assets/supermarket/images/products/fruits/orange.webp"),
        ("myworld", "assets/images/items/fruitApple.webp"),
    ],
}


def resolve_path(project_key: str, rel: str) -> Path:
    return PROJECTS[project_key] / rel


def copy_asset(src: Path, dest: Path) -> str:
    if not src.is_file():
        raise FileNotFoundError(src)
    dest.parent.mkdir(parents=True, exist_ok=True)
    if dest.suffix != src.suffix:
        dest = dest.with_suffix(src.suffix)
    shutil.copy2(src, dest)
    return f"assets/{dest.relative_to(ROOT / 'assets').as_posix()}"


def pick_fallback(category_id: str, index: int) -> Path:
    pool = CATEGORY_POOLS.get(category_id, [])
    if pool:
        key, rel = pool[index % len(pool)]
        return resolve_path(key, rel)
    return CATEGORY_SOURCES[category_id]


def main() -> None:
    catalog = json.loads(CATALOG.read_text(encoding="utf-8"))
    visuals = {"categories": {}, "games": {}}
    missing: list[str] = []

    CAT_DIR.mkdir(parents=True, exist_ok=True)

    for cat in catalog["categories"]:
        cid = cat["id"]
        src = CATEGORY_SOURCES.get(cid)
        if src and src.is_file():
            asset = copy_asset(src, CAT_DIR / f"{cid}.webp")
            visuals["categories"][cid] = asset
        else:
            missing.append(f"category:{cid}:{src}")

    per_cat_index: dict[str, int] = {}
    for game in sorted(catalog["games"], key=lambda g: g["sortOrder"]):
        gid = game["id"]
        cid = game["categoryId"]
        try:
            if gid in GAME_OVERRIDES:
                pkey, rel = GAME_OVERRIDES[gid]
                src = resolve_path(pkey, rel)
            else:
                i = per_cat_index.get(cid, 0)
                per_cat_index[cid] = i + 1
                src = pick_fallback(cid, i)
            dest = GAME_DIR / cid / f"{gid}.webp"
            visuals["games"][gid] = copy_asset(src, dest)
        except (FileNotFoundError, KeyError) as exc:
            missing.append(f"game:{gid}:{exc}")

    OUT_VISUALS.write_text(json.dumps(visuals, indent=2), encoding="utf-8")
    print(f"Categories: {len(visuals['categories'])}, games: {len(visuals['games'])}")
    if missing:
        print("MISSING:")
        for line in missing:
            print(" ", line)


if __name__ == "__main__":
    main()