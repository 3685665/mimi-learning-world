#!/usr/bin/env python3
"""
Map all 75 catalog game IDs (English titles) to play kinds and in-game prompts.

Title → kind rules (summary):
  *Match* (same picture)     → matchSame | matchShadow | memoryPairs (socks/coins)
  *Find* / *Name*            → findOnShelf | scenePick | firstLetter
  *Sort* / *Organize* / Room → sortLabeled + room/clothes/color variant
  *Routine* / *Brush* / …    → sequenceRoutine
  *Make* / *Shopping* / …    → simulateRoutine
  *Puzzle* / *Build* / *Complete* → puzzleBuild
  *Count* / *Budget*          → countItems
  *Number* / *Addition*       → numberQuantity | missingNumber | simpleAddition
  *Say* / *Ask* / *Turns*     → communicate (+ answer keyword)
  *Letter Sounds*            → letterSound
"""

from __future__ import annotations

import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
cat = json.loads((ROOT / "assets/data/game_catalog.json").read_text(encoding="utf-8"))

TITLES_EN = {
    g["id"]: g["titleKey"].replace("game_", "").replace("_", " ").title()
    for g in cat["games"]
}


def esc(s: str) -> str:
    return s.replace("\\", "\\\\").replace("'", "\\'")


# --- One play kind per game id (derived from catalog English title) ---
GAME_KIND: dict[str, str] = {
    # Animals
    "match_animals": "matchSame",
    "animal_shadows": "matchShadow",
    "animal_homes": "scenePick",
    "animal_sounds": "scenePick",
    "animal_food": "scenePick",
    # Food
    "fruit_match": "matchSame",
    "fruit_or_vegetable": "sortLabeled",
    "make_a_plate": "simulateRoutine",
    "grocery_shopping": "simulateRoutine",
    "food_by_color": "scenePick",
    # Daily routines
    "brush_teeth": "sequenceRoutine",
    "wash_hands": "sequenceRoutine",
    "morning_routine": "sequenceRoutine",
    "bedtime_routine": "sequenceRoutine",
    "toilet_routine": "sequenceRoutine",
    # Clothes
    "dress_up": "simulateRoutine",
    "sock_match": "memoryPairs",
    "weather_clothes": "scenePick",
    "sort_clothes": "sortLabeled",
    "organize_wardrobe": "sortLabeled",
    # Colors & shapes
    "color_match": "scenePick",
    "shape_puzzle": "puzzleBuild",
    "find_the_color": "scenePick",
    "build_a_picture": "puzzleBuild",
    "shape_sorting": "sortLabeled",
    # Vehicles
    "vehicle_match": "matchSame",
    "land_air_sea": "sortLabeled",
    "complete_vehicle": "scenePick",
    "vehicle_sounds": "scenePick",
    "traffic_puzzle": "puzzleBuild",
    # Emotions
    "emotion_match": "matchSame",
    "name_emotion": "scenePick",
    "how_do_i_feel": "scenePick",
    "what_helps_me": "scenePick",
    "emotion_stories": "sequenceRoutine",
    # Home
    "room_sorting": "sortLabeled",
    "clean_my_room": "sortLabeled",
    "find_object": "findOnShelf",
    "kitchen_helper": "simulateRoutine",
    "home_safety": "scenePick",
    # Social
    "say_hello": "communicate",
    "ask_for_help": "communicate",
    "taking_turns": "communicate",
    "everyday_conversations": "communicate",
    "personal_space": "communicate",
    # Letters
    "letter_match": "matchSame",
    "find_letter": "findOnShelf",
    "letter_sounds": "letterSound",
    "first_letter": "firstLetter",
    "letter_puzzle": "puzzleBuild",
    # Numbers
    "number_match": "matchSame",
    "count_objects": "countItems",
    "number_quantity": "numberQuantity",
    "missing_number": "missingNumber",
    "simple_addition": "simpleAddition",
    # Body
    "body_parts_match": "matchSame",
    "complete_face": "puzzleBuild",
    "body_puzzle": "puzzleBuild",
    "five_senses": "scenePick",
    "body_actions": "scenePick",
    # Weather
    "weather_match": "matchSame",
    "dress_for_weather": "simulateRoutine",
    "season_sorting": "sortLabeled",
    "weather_puzzle": "puzzleBuild",
    "build_a_day": "puzzleBuild",
    # Professions
    "profession_match": "matchSame",
    "tools_for_jobs": "scenePick",
    "who_does_what": "scenePick",
    "dress_worker": "simulateRoutine",
    "community_helpers": "communicate",
    # Shopping
    "shopping_list": "simulateRoutine",
    "find_product": "findOnShelf",
    "checkout": "simulateRoutine",
    "coin_match": "memoryPairs",
    "simple_budget": "countItems",
}

PROMPT_EN: dict[str, str] = {
    "match_animals": "Tap the animal that looks the same.",
    "animal_shadows": "Tap the animal that matches the shadow.",
    "animal_homes": "Which animal lives here?",
    "animal_sounds": "Which animal makes this sound?",
    "animal_food": "What food does this animal eat?",
    "fruit_match": "Tap the fruit that matches.",
    "fruit_or_vegetable": "Fruit or vegetable? Tap the right group.",
    "make_a_plate": "Put food on the plate — one step at a time.",
    "grocery_shopping": "Shop for groceries — follow the steps.",
    "food_by_color": "Find food that is this color.",
    "brush_teeth": "Brush teeth — tap each step in order.",
    "wash_hands": "Wash hands — tap each step in order.",
    "morning_routine": "Morning routine — tap steps in order.",
    "bedtime_routine": "Bedtime routine — tap steps in order.",
    "toilet_routine": "Toilet routine — tap steps in order.",
    "dress_up": "Get dressed — tap each clothing step.",
    "sock_match": "Flip cards and find matching sock pairs.",
    "weather_clothes": "Pick clothes for this weather.",
    "sort_clothes": "Sort tops and bottoms.",
    "organize_wardrobe": "Hang up or put away each item.",
    "color_match": "Tap the picture with the same color.",
    "shape_puzzle": "Put the shapes into the puzzle.",
    "find_the_color": "Find everything that is this color.",
    "build_a_picture": "Add pieces to build the picture.",
    "shape_sorting": "Sort shapes and colors apart.",
    "vehicle_match": "Tap the vehicle that matches.",
    "land_air_sea": "Sort each vehicle: land, air, or sea.",
    "complete_vehicle": "Choose the part that completes the vehicle.",
    "vehicle_sounds": "Which vehicle makes this sound?",
    "traffic_puzzle": "Place traffic pieces in order.",
    "emotion_match": "Tap the feeling that matches.",
    "name_emotion": "What emotion is on this face?",
    "how_do_i_feel": "How does this person feel?",
    "what_helps_me": "What helps when you feel this way?",
    "emotion_stories": "Tell the story — tap pictures in order.",
    "room_sorting": "Put each item in the right room.",
    "clean_my_room": "Tidy up — toys away or keep out.",
    "find_object": "Find this object in the room.",
    "kitchen_helper": "Help in the kitchen — steps in order.",
    "home_safety": "Tap the safe choice, not the danger.",
    "say_hello": "Pick a friendly way to say hello.",
    "ask_for_help": "Pick a polite way to ask for help.",
    "taking_turns": "Pick a good way to wait for your turn.",
    "everyday_conversations": "Pick a kind reply.",
    "personal_space": "Pick words that respect personal space.",
    "letter_match": "Tap the letter that matches.",
    "find_letter": "Find this letter on the shelf.",
    "letter_sounds": "Tap the picture that starts with this letter.",
    "first_letter": "Which letter does this picture start with?",
    "letter_puzzle": "Place the letters in order.",
    "number_match": "Tap the number that matches.",
    "count_objects": "How many? Count and tap the number.",
    "number_quantity": "Which number matches how many you see?",
    "missing_number": "What number is missing in the line?",
    "simple_addition": "Add both groups. Tap the total.",
    "body_parts_match": "Tap the body part that matches.",
    "complete_face": "Place eyes, nose, and mouth on the face.",
    "body_puzzle": "Place body parts in the right spots.",
    "five_senses": "Which sense do we use for this?",
    "body_actions": "Tap the action that goes with this picture.",
    "weather_match": "Tap the weather that matches.",
    "dress_for_weather": "Dress for the weather — step by step.",
    "season_sorting": "Sort into season, weather, or time of day.",
    "weather_puzzle": "Put the weather pictures in order.",
    "build_a_day": "Order the day from morning to night.",
    "profession_match": "Tap the worker that matches.",
    "tools_for_jobs": "Which tool does this worker use?",
    "who_does_what": "Who does this kind of work?",
    "dress_worker": "Put on the worker's clothes — in order.",
    "community_helpers": "Pick a word for a community helper.",
    "shopping_list": "Shop from the list — tap items in order.",
    "find_product": "Find this product on the shelf.",
    "checkout": "Pay at the checkout — follow the steps.",
    "coin_match": "Find pairs of the same coins.",
    "simple_budget": "Count what you buy and pick the total.",
}

PROMPT_TR: dict[str, str] = {
    "match_animals": "Aynı görünen hayvana dokun.",
    "animal_shadows": "Gölgeyle aynı hayvana dokun.",
    "animal_homes": "Burada hangi hayvan yaşar?",
    "animal_sounds": "Bu sesi hangi hayvan çıkarır?",
    "animal_food": "Bu hayvan ne yer?",
    "fruit_match": "Aynı meyveye dokun.",
    "fruit_or_vegetable": "Meyve mi, sebze mi? Doğru gruba koy.",
    "make_a_plate": "Tabağı sırayla doldur.",
    "grocery_shopping": "Market alışverişi adımlarını yap.",
    "food_by_color": "Bu renkte olan yemeği bul.",
    "brush_teeth": "Diş fırçala — adımlara sırayla dokun.",
    "wash_hands": "El yıka — adımlara sırayla dokun.",
    "morning_routine": "Sabah rutini — sırayla dokun.",
    "bedtime_routine": "Uyku rutini — sırayla dokun.",
    "toilet_routine": "Tuvalet rutini — sırayla dokun.",
    "dress_up": "Giyin — her adıma dokun.",
    "sock_match": "Kartları çevir, çorap çiftini bul.",
    "weather_clothes": "Bu hava için kıyafet seç.",
    "sort_clothes": "Üst ve alt giyimi ayır.",
    "organize_wardrobe": "Dolaba as veya yerine koy.",
    "color_match": "Aynı renkteki resme dokun.",
    "shape_puzzle": "Şekilleri yapboza yerleştir.",
    "find_the_color": "Bu renkte olan her şeyi bul.",
    "build_a_picture": "Resmi parçalarla tamamla.",
    "shape_sorting": "Şekil ve renkleri ayır.",
    "vehicle_match": "Aynı taşıta dokun.",
    "land_air_sea": "Taşıdı kara, hava veya denize koy.",
    "complete_vehicle": "Taşıtı tamamlayan parçayı seç.",
    "vehicle_sounds": "Bu sesi hangi taşıt çıkarır?",
    "traffic_puzzle": "Trafik parçalarını sıraya koy.",
    "emotion_match": "Aynı duyguya dokun.",
    "name_emotion": "Bu yüzde hangi duygu var?",
    "how_do_i_feel": "Bu kişi nasıl hisseder?",
    "what_helps_me": "Böyle hissedince ne iyi gelir?",
    "emotion_stories": "Hikâyeyi anlat — resimlere sırayla dokun.",
    "room_sorting": "Eşyayı doğru odaya koy.",
    "clean_my_room": "Topla — oyuncak kutuya mı, dışarıda mı?",
    "find_object": "Odada bu eşyayı bul.",
    "kitchen_helper": "Mutfakta yardım et — sırayla.",
    "home_safety": "Güvenli olanı seç.",
    "say_hello": "Dostça merhaba sözü seç.",
    "ask_for_help": "Yardım istemenin nazik yolunu seç.",
    "taking_turns": "Sıra beklerken iyi bir söz seç.",
    "everyday_conversations": "Nazik bir cevap seç.",
    "personal_space": "Kişisel alana saygılı söz seç.",
    "letter_match": "Aynı harfe dokun.",
    "find_letter": "Rafta bu harfi bul.",
    "letter_sounds": "Bu harfle başlayan resme dokun.",
    "first_letter": "Bu resim hangi harfle başlar?",
    "letter_puzzle": "Harfleri sıraya koy.",
    "number_match": "Aynı sayıya dokun.",
    "count_objects": "Kaç tane? Say ve sayıya dokun.",
    "number_quantity": "Gördüğün kadar hangi sayı?",
    "missing_number": "Sıradaki eksik sayı hangisi?",
    "simple_addition": "İki grubu topla, sonucu seç.",
    "body_parts_match": "Aynı vücut parçasına dokun.",
    "complete_face": "Göz, burun, ağızı yüze yerleştir.",
    "body_puzzle": "Vücut parçalarını doğru yere koy.",
    "five_senses": "Bunun için hangi duyuyu kullanırız?",
    "body_actions": "Bu resimle eşleşen harekete dokun.",
    "weather_match": "Aynı hava durumuna dokun.",
    "dress_for_weather": "Havaya göre giyin — adım adım.",
    "season_sorting": "Mevsim, hava veya günün zamanı.",
    "weather_puzzle": "Hava resimlerini sıraya koy.",
    "build_a_day": "Günü sabahdan geceye sırala.",
    "profession_match": "Eşleşen mesleğe dokun.",
    "tools_for_jobs": "Bu işçi hangi aleti kullanır?",
    "who_does_what": "Bu işi kim yapar?",
    "dress_worker": "İşçiyi giydir — sırayla.",
    "community_helpers": "Topluluk yardımcısı sözü seç.",
    "shopping_list": "Listeden al — sırayla dokun.",
    "find_product": "Rafta bu ürünü bul.",
    "checkout": "Kasada ödeme adımlarını yap.",
    "coin_match": "Aynı paraların çiftini bul.",
    "simple_budget": "Aldıklarını say ve toplamı seç.",
}

VARIANTS = {
    "fruit_or_vegetable": "sortFruitVeg",
    "land_air_sea": "sortLandAirSea",
    "shape_sorting": "sortColorShape",
    "season_sorting": "sortSeason",
    "room_sorting": "sortHomeRooms",
    "clean_my_room": "sortHomeTidy",
    "sort_clothes": "sortClothing",
    "organize_wardrobe": "sortClothing",
}

COMM_ANSWER: dict[str, str] = {
    "say_hello": "hello",
    "ask_for_help": "help",
    "taking_turns": "wait",
    "everyday_conversations": "talk",
    "personal_space": "hug",
    "community_helpers": "doctor",
}

MECH_FALLBACK_KIND = {
    "matching": "matchSame",
    "shadow_matching": "matchShadow",
    "tap_selection": "findOnShelf",
    "sorting": "sortLabeled",
    "sequencing": "sequenceRoutine",
    "puzzle": "puzzleBuild",
    "counting": "countItems",
    "simulation": "simulateRoutine",
    "communication": "communicate",
}


def main() -> None:
    game_ids = {g["id"] for g in cat["games"]}
    assert len(game_ids) == 75
    missing = game_ids - set(GAME_KIND)
    if missing:
        raise SystemExit(f"GAME_KIND missing: {sorted(missing)}")

    lines_kind = []
    lines_var = [f"    '{gid}': GamePlayVariant.{v}," for gid, v in sorted(VARIANTS.items())]
    lines_comm = [
        f"    '{gid}': '{esc(kw)}'," for gid, kw in sorted(COMM_ANSWER.items())
    ]
    lines_en, lines_tr, lines_desc_en, lines_desc_tr = [], [], [], []

    for g in sorted(cat["games"], key=lambda x: x["id"]):
        gid = g["id"]
        kind = GAME_KIND[gid]
        lines_kind.append(f"    '{gid}': GamePlayKind.{kind},")
        lines_en.append(f"    '{gid}': '{esc(PROMPT_EN[gid])}',")
        lines_tr.append(f"    '{gid}': '{esc(PROMPT_TR[gid])}',")
        lines_desc_en.append(f"    '{gid}': '{esc(PROMPT_EN[gid])}',")
        lines_desc_tr.append(f"    '{gid}': '{esc(PROMPT_TR[gid])}',")

    dart_out = ROOT / "lib/features/games/engine/_game_playbook_data.dart"
    dart_out.write_text(
        """// GENERATED by tool/gen_playbook_dart.py — do not edit by hand.

part of 'game_playbook.dart';

const _kinds = <String, GamePlayKind>{
"""
        + "\n".join(lines_kind)
        + """
};

const _variants = <String, GamePlayVariant>{
"""
        + "\n".join(lines_var)
        + """
};

const _commAnswerKeyword = <String, String>{
"""
        + "\n".join(lines_comm)
        + """
};

const _promptEn = <String, String>{
"""
        + "\n".join(lines_en)
        + """
};

const _promptTr = <String, String>{
"""
        + "\n".join(lines_tr)
        + """
};

const _descEn = <String, String>{
"""
        + "\n".join(lines_desc_en)
        + """
};

const _descTr = <String, String>{
"""
        + "\n".join(lines_desc_tr)
        + """
};
""",
        encoding="utf-8",
    )

    # Human-readable map for designers / QA
    titles = json.loads(
        (ROOT / "lib/core/l10n/catalog_copy.dart").read_text(encoding="utf-8")
        if False
        else "{}"
    )
    md_lines = [
        "# Game play map (75 titles)",
        "",
        "| ID | English title (in app) | Play kind | In-game goal |",
        "|----|------------------------|-----------|--------------|",
    ]
    for g in sorted(cat["games"], key=lambda x: x["sortOrder"]):
        gid = g["id"]
        title = PROMPT_EN[gid].split("—")[0].split(".")[0][:40]
        from_catalog = gid.replace("_", " ").title()
        md_lines.append(
            f"| `{gid}` | {from_catalog} | `{GAME_KIND[gid]}` | {PROMPT_EN[gid]} |"
        )
    (ROOT / "docs/GAME_PLAY_MAP.md").write_text("\n".join(md_lines) + "\n", encoding="utf-8")

    print("Wrote", dart_out, "and docs/GAME_PLAY_MAP.md for", len(game_ids), "games")


if __name__ == "__main__":
    main()