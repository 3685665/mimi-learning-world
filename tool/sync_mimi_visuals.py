#!/usr/bin/env python3
"""Copy visuals from all Mimi apps + MyWorld into Learning World assets."""

from __future__ import annotations

import json
import re
import shutil
from pathlib import Path

DESKTOP = Path(__file__).resolve().parents[2]
ROOT = Path(__file__).resolve().parents[1]
CATALOG = ROOT / "assets" / "data" / "game_catalog.json"
OUT_VISUALS = ROOT / "assets" / "data" / "mimi_visuals.json"
CAT_DIR = ROOT / "assets" / "mimi" / "categories"
GAME_DIR = ROOT / "assets" / "mimi" / "games"
PRODUCT_DIR = ROOT / "assets" / "mimi" / "products"

GAMEPLAY_ITEM_COUNT = 6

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
    "animals": PROJECTS["animals"] / "assets/animals/images/categories/farm.webp",
    "food": PROJECTS["supermarket"] / "assets/supermarket/images/categories/fruits.webp",
    "daily_routines": PROJECTS["daily"] / "assets/daily/images/categories/wake_morning.webp",
    "clothes": PROJECTS["clothes"] / "assets/clothes/images/categories/tops.webp",
    "colors_shapes": PROJECTS["myworld"] / "art/source/colorRed.png",
    "vehicles": PROJECTS["vehicles"] / "assets/vehicles/images/categories/road.webp",
    "emotions": PROJECTS["people"] / "assets/people_feelings/images/ui/menu_scene_feelings.webp",
    "home": PROJECTS["home"] / "assets/home/images/categories/living_room.webp",
    "social_skills": PROJECTS["people"] / "assets/people_feelings/images/ui/menu_scene_social_verbs.webp",
    "alphabet": PROJECTS["myworld"] / "assets/images/items/letterA.webp",
    "numbers": PROJECTS["myworld"] / "assets/images/items/number1.webp",
    "body": PROJECTS["people"] / "assets/people_feelings/images/ui/menu_scene_body.webp",
    "weather": PROJECTS["myworld"] / "assets/images/items/weatherSunny.webp",
    "professions": PROJECTS["people"] / "assets/people_feelings/images/ui/menu_scene_jobs.webp",
    "shopping": PROJECTS["supermarket"] / "assets/supermarket/images/categories/cleaning.webp",
}

# Ideal 15 products per category (autism-friendly vocabulary), pulled from sibling apps.
# Each entry: (learning_world_product_id, project_key, path_under_project)
IDEAL_CATEGORY_PRODUCTS: dict[str, list[tuple[str, str, str]]] = {
    "animals": [
        ("dog", "animals", "assets/animals/images/products/pets/dog.webp"),
        ("cat", "animals", "assets/animals/images/products/pets/cat.webp"),
        ("bird", "myworld", "assets/images/items/animalBird.webp"),
        ("fish", "animals", "assets/animals/images/products/pets/goldfish.webp"),
        ("rabbit", "animals", "assets/animals/images/products/farm/rabbit.webp"),
        ("horse", "animals", "assets/animals/images/products/farm/horse.webp"),
        ("cow", "animals", "assets/animals/images/products/farm/cow.webp"),
        ("sheep", "animals", "assets/animals/images/products/farm/sheep.webp"),
        ("chicken", "animals", "assets/animals/images/products/farm/chicken.webp"),
        ("duck", "animals", "assets/animals/images/products/farm/duck.webp"),
        ("pig", "animals", "assets/animals/images/products/farm/pig.webp"),
        ("mouse", "myworld", "assets/images/items/petMouse.webp"),
        ("turtle", "animals", "assets/animals/images/products/pets/turtle.webp"),
        ("elephant", "myworld", "assets/images/items/animalElephant.webp"),
        ("lion", "myworld", "assets/images/items/animalLion.webp"),
    ],
    # Fresh / plate food only (no overlap with shopping shelf).
    "food": [
        ("apple", "supermarket", "assets/supermarket/images/products/fruits/apple.webp"),
        ("banana", "supermarket", "assets/supermarket/images/products/fruits/banana.webp"),
        ("orange", "supermarket", "assets/supermarket/images/products/fruits/orange.webp"),
        ("strawberry", "supermarket", "assets/supermarket/images/products/fruits/strawberry.webp"),
        ("watermelon", "supermarket", "assets/supermarket/images/products/fruits/watermelon.webp"),
        ("grape", "supermarket", "assets/supermarket/images/products/fruits/grape.webp"),
        ("pear", "supermarket", "assets/supermarket/images/products/fruits/pear.webp"),
        ("lemon", "supermarket", "assets/supermarket/images/products/fruits/lemon.webp"),
        ("tomato", "supermarket", "assets/supermarket/images/products/vegetables/tomato.webp"),
        ("cucumber", "supermarket", "assets/supermarket/images/products/vegetables/cucumber.webp"),
        ("carrot", "supermarket", "assets/supermarket/images/products/vegetables/carrot.webp"),
        ("broccoli", "supermarket", "assets/supermarket/images/products/vegetables/broccoli.webp"),
        ("potato", "supermarket", "assets/supermarket/images/products/vegetables/potato.webp"),
        ("corn", "supermarket", "assets/supermarket/images/products/vegetables/corn.webp"),
        ("soup", "myworld", "assets/images/items/mealSoup.webp"),
    ],
    "daily_routines": [
        ("wake_up", "daily", "assets/daily/images/products/wake_morning/waking_up.webp"),
        ("toilet", "home", "assets/home/images/products/bathroom/toilet.webp"),
        ("wash_hands", "daily", "assets/daily/images/products/wash_care/wash_hands.webp"),
        ("brush_teeth", "daily", "assets/daily/images/products/wash_care/brush_teeth.webp"),
        ("wash_face", "daily", "assets/daily/images/products/wash_care/wash_face.webp"),
        ("comb_hair", "daily", "assets/daily/images/products/wash_care/comb_hair.webp"),
        ("get_dressed", "daily", "assets/daily/images/products/wash_care/pick_clean_clothes.webp"),
        ("breakfast", "myworld", "assets/images/items/mealCereal.webp"),
        ("go_school", "myworld", "assets/images/items/placeSchool.webp"),
        ("play_time", "daily", "assets/daily/images/products/learn_play/play_blocks.webp"),
        ("lunch", "daily", "assets/daily/images/products/rest_night/eat_dinner.webp"),
        ("take_bath", "home", "assets/home/images/products/bathroom/bathtub.webp"),
        ("pajamas", "home", "assets/home/images/products/bedroom/pajamas.webp"),
        ("story_time", "daily", "assets/daily/images/products/rest_night/bedtime_story.webp"),
        ("sleep", "daily", "assets/daily/images/products/rest_night/fall_asleep.webp"),
    ],
    "clothes": [
        ("t_shirt", "clothes", "assets/clothes/images/products/tops/t_shirt.webp"),
        ("pants", "clothes", "assets/clothes/images/products/bottoms/jeans.webp"),
        ("shorts", "clothes", "assets/clothes/images/products/bottoms/shorts.webp"),
        ("dress", "clothes", "assets/clothes/images/products/dresses/school_dress.webp"),
        ("skirt", "clothes", "assets/clothes/images/products/bottoms/skirt.webp"),
        ("socks", "clothes", "assets/clothes/images/products/footwear/ankle_socks.webp"),
        ("shoes", "clothes", "assets/clothes/images/products/footwear/sneakers.webp"),
        ("coat", "clothes", "assets/clothes/images/products/outerwear/winter_coat.webp"),
        ("raincoat", "clothes", "assets/clothes/images/products/outerwear/raincoat.webp"),
        ("hat", "clothes", "assets/clothes/images/products/hats_hands/sun_hat.webp"),
        ("gloves", "clothes", "assets/clothes/images/products/hats_hands/gloves.webp"),
        ("pajamas", "clothes", "assets/clothes/images/products/sleepwear/pajamas.webp"),
        ("sweater", "clothes", "assets/clothes/images/products/tops/sweater.webp"),
        ("vest", "clothes", "assets/clothes/images/products/tops/vest.webp"),
        ("apron", "clothes", "assets/clothes/images/products/tops/apron.webp"),
    ],
    "colors_shapes": [
        (pid, "myworld", f"art/source/{pid}.png")
        for pid in (
            "colorRed",
            "colorYellow",
            "colorBlue",
            "colorGreen",
            "colorOrange",
            "colorPurple",
            "colorBlack",
            "colorWhite",
            "colorBrown",
            "shapeCircle",
            "shapeSquare",
            "shapeTriangle",
            "shapeRectangle",
            "shapeStar",
            "shapeHeart",
        )
    ],
    "vehicles": [
        ("vehicleCar", "vehicles", "assets/vehicles/images/products/road/vehicleCar.webp"),
        ("vehicleBus", "vehicles", "assets/vehicles/images/products/road/vehicleBus.webp"),
        ("vehicleTrain", "vehicles", "assets/vehicles/images/products/road/vehicleTrain.webp"),
        ("vehicleBicycle", "vehicles", "assets/vehicles/images/products/road/vehicleBicycle.webp"),
        ("vehicleTruck", "vehicles", "assets/vehicles/images/products/road/vehicleTruck.webp"),
        ("ambulance", "vehicles", "assets/vehicles/images/products/emergency/vehicleAmbulance.webp"),
        ("fire_truck", "vehicles", "assets/vehicles/images/products/emergency/vehicleFireTruck.webp"),
        ("police_car", "vehicles", "assets/vehicles/images/products/emergency/vehiclePoliceCar.webp"),
        ("airplane", "vehicles", "assets/vehicles/images/products/air/vehicleAirplane.webp"),
        ("helicopter", "vehicles", "assets/vehicles/images/products/air/vehicleHelicopter.webp"),
        ("boat", "vehicles", "assets/vehicles/images/products/sea/vehicleBoat.webp"),
        ("taxi", "vehicles", "assets/vehicles/images/products/road/taxi.webp"),
        ("vehicleMotorcycle", "vehicles", "assets/vehicles/images/products/road/vehicleMotorcycle.webp"),
        ("vehicleTractor", "vehicles", "assets/vehicles/images/products/road/vehicleTractor.webp"),
        ("vehicleScooter", "vehicles", "assets/vehicles/images/products/road/vehicleScooter.webp"),
    ],
    "emotions": [
        ("happy", "people", "assets/people_feelings/images/products/feelings/happy.webp"),
        ("sad", "people", "assets/people_feelings/images/products/feelings/sad.webp"),
        ("angry", "people", "assets/people_feelings/images/products/feelings/angry.webp"),
        ("scared", "people", "assets/people_feelings/images/products/feelings/scared.webp"),
        ("calm", "people", "assets/people_feelings/images/products/feelings/calm.webp"),
        ("surprised", "people", "assets/people_feelings/images/products/feelings/surprised.webp"),
        ("tired", "people", "assets/people_feelings/images/products/feelings/tired.webp"),
        ("worried", "people", "assets/people_feelings/images/products/feelings/worried.webp"),
        ("sleepy", "people", "assets/people_feelings/images/products/feelings/sleepy.webp"),
        ("sick", "people", "assets/people_feelings/images/products/feelings/sick.webp"),
        ("shy", "people", "assets/people_feelings/images/products/feelings/shy.webp"),
        ("excited", "people", "assets/people_feelings/images/products/feelings/excited.webp"),
        ("proud", "people", "assets/people_feelings/images/products/feelings/proud.webp"),
        ("curious", "people", "assets/people_feelings/images/products/feelings/curious.webp"),
        ("bored", "people", "assets/people_feelings/images/products/feelings/bored.webp"),
    ],
    "home": [
        ("bed", "home", "assets/home/images/products/bedroom/bed.webp"),
        ("table", "home", "assets/home/images/products/living_room/coffee_table.webp"),
        ("chair", "home", "assets/home/images/products/living_room/armchair.webp"),
        ("sofa", "home", "assets/home/images/products/living_room/sofa.webp"),
        ("door", "home", "assets/home/images/products/house_garden/front_door.webp"),
        ("window", "home", "assets/home/images/products/house_garden/window.webp"),
        ("fridge", "home", "assets/home/images/products/kitchen/refrigerator.webp"),
        ("sink", "home", "assets/home/images/products/kitchen/kitchen_sink.webp"),
        ("toilet", "home", "assets/home/images/products/bathroom/toilet.webp"),
        ("plate", "home", "assets/home/images/products/kitchen/plate.webp"),
        ("cup", "home", "assets/home/images/products/kitchen/cup.webp"),
        ("spoon", "home", "assets/home/images/products/kitchen/spoon.webp"),
        ("tv", "home", "assets/home/images/products/living_room/tv.webp"),
        ("lamp", "home", "assets/home/images/products/living_room/floor_lamp.webp"),
        ("closet", "home", "assets/home/images/products/bedroom/wardrobe.webp"),
    ],
    "social_skills": [
        ("hello", "people", "assets/people_feelings/images/products/polite_words/hello.webp"),
        ("goodbye", "people", "assets/people_feelings/images/products/polite_words/goodbye.webp"),
        ("please", "people", "assets/people_feelings/images/products/polite_words/please.webp"),
        ("thanks", "people", "assets/people_feelings/images/products/polite_words/thank_you.webp"),
        ("sorry", "people", "assets/people_feelings/images/products/polite_words/sorry.webp"),
        ("help", "people", "assets/people_feelings/images/products/social_verbs/help.webp"),
        ("wait", "people", "assets/people_feelings/images/products/social_verbs/wait.webp"),
        ("your_turn", "daily", "assets/daily/images/products/learn_play/wait_turn.webp"),
        ("share", "people", "assets/people_feelings/images/products/social_verbs/share.webp"),
        ("listen", "people", "assets/people_feelings/images/products/social_verbs/listen.webp"),
        ("talk", "people", "assets/people_feelings/images/products/social_verbs/talk.webp"),
        ("play", "people", "assets/people_feelings/images/products/social_verbs/play.webp"),
        ("stop", "people", "assets/people_feelings/images/products/polite_words/no.webp"),
        ("look", "people", "assets/people_feelings/images/products/face/eye.webp"),
        ("come", "people", "assets/people_feelings/images/products/social_verbs/invite.webp"),
    ],
    "alphabet": [
        (f"letter{c}", "myworld", f"assets/images/items/letter{c}.webp")
        for c in "ABCDEFGHIJKLMNO"
    ],
    "numbers": [
        (f"number{n}", "myworld", f"assets/images/items/number{n}.webp")
        for n in range(1, 16)
    ],
    "body": [
        ("eye", "people", "assets/people_feelings/images/products/face/eye.webp"),
        ("ear", "people", "assets/people_feelings/images/products/face/ear.webp"),
        ("nose", "people", "assets/people_feelings/images/products/face/nose.webp"),
        ("mouth", "people", "assets/people_feelings/images/products/face/mouth.webp"),
        ("head", "people", "assets/people_feelings/images/products/body/head.webp"),
        ("arm", "people", "assets/people_feelings/images/products/body/arm.webp"),
        ("hand", "people", "assets/people_feelings/images/products/body/hand.webp"),
        ("leg", "people", "assets/people_feelings/images/products/body/leg.webp"),
        ("foot", "people", "assets/people_feelings/images/products/body/foot.webp"),
        ("finger", "people", "assets/people_feelings/images/products/body/finger.webp"),
        ("knee", "people", "assets/people_feelings/images/products/body/knee.webp"),
        ("shoulder", "people", "assets/people_feelings/images/products/body/shoulder.webp"),
        ("belly", "people", "assets/people_feelings/images/products/body/belly.webp"),
        ("back", "people", "assets/people_feelings/images/products/body/back.webp"),
        ("tooth", "people", "assets/people_feelings/images/products/face/tooth.webp"),
    ],
    "weather": [
        ("weatherSunny", "myworld", "assets/images/items/weatherSunny.webp"),
        ("weatherCloudy", "myworld", "assets/images/items/weatherCloudy.webp"),
        ("weatherRainy", "myworld", "assets/images/items/weatherRainy.webp"),
        ("weatherSnowy", "myworld", "assets/images/items/weatherSnowy.webp"),
        ("weatherWindy", "myworld", "assets/images/items/weatherWindy.webp"),
        ("weatherHot", "myworld", "assets/images/items/weatherHot.webp"),
        ("weatherCold", "myworld", "assets/images/items/weatherCold.webp"),
        ("weatherUmbrella", "myworld", "assets/images/items/weatherUmbrella.webp"),
        ("weatherRainbow", "myworld", "assets/images/items/weatherRainbow.webp"),
        ("weatherNight", "myworld", "assets/images/items/timeNight.webp"),
        ("weatherDay", "myworld", "assets/images/items/timeMorning.webp"),
        ("seasonSpring", "myworld", "assets/images/items/seasonSpring.webp"),
        ("seasonSummer", "myworld", "assets/images/items/seasonSummer.webp"),
        ("seasonAutumn", "myworld", "assets/images/items/seasonAutumn.webp"),
        ("seasonWinter", "myworld", "assets/images/items/seasonWinter.webp"),
    ],
    "professions": [
        ("doctor", "people", "assets/people_feelings/images/products/jobs/doctor.webp"),
        ("nurse", "people", "assets/people_feelings/images/products/jobs/nurse.webp"),
        ("teacher", "people", "assets/people_feelings/images/products/jobs/teacher.webp"),
        ("police", "people", "assets/people_feelings/images/products/jobs/police.webp"),
        ("firefighter", "people", "assets/people_feelings/images/products/jobs/firefighter.webp"),
        ("vet", "people", "assets/people_feelings/images/products/jobs/vet.webp"),
        ("dentist", "people", "assets/people_feelings/images/products/jobs/dentist.webp"),
        ("pharmacist", "people", "assets/people_feelings/images/products/jobs/pharmacist.webp"),
        ("chef", "people", "assets/people_feelings/images/products/jobs/chef.webp"),
        ("farmer", "people", "assets/people_feelings/images/products/jobs/farmer.webp"),
        ("driver", "people", "assets/people_feelings/images/products/jobs/driver.webp"),
        ("mail_carrier", "people", "assets/people_feelings/images/products/jobs/mail_carrier.webp"),
        ("builder", "people", "assets/people_feelings/images/products/jobs/builder.webp"),
        ("gardener", "people", "assets/people_feelings/images/products/jobs/gardener.webp"),
        ("musician", "people", "assets/people_feelings/images/products/jobs/musician.webp"),
    ],
    # Packaged / cart items (no fresh produce overlap with food).
    "shopping": [
        ("bread", "supermarket", "assets/supermarket/images/products/bakery/bread.webp"),
        ("milk", "supermarket", "assets/supermarket/images/products/drinks/milk_drink.webp"),
        ("water", "supermarket", "assets/supermarket/images/products/drinks/water.webp"),
        ("egg", "supermarket", "assets/supermarket/images/products/dairy_breakfast/egg.webp"),
        ("cheese", "supermarket", "assets/supermarket/images/products/dairy_breakfast/cheese.webp"),
        ("yogurt", "supermarket", "assets/supermarket/images/products/dairy_breakfast/yogurt.webp"),
        ("pasta", "supermarket", "assets/supermarket/images/products/dry_foods/pasta.webp"),
        ("rice", "supermarket", "assets/supermarket/images/products/dry_foods/rice.webp"),
        ("chocolate", "supermarket", "assets/supermarket/images/products/snacks/chocolate.webp"),
        ("biscuit", "supermarket", "assets/supermarket/images/products/snacks/biscuit.webp"),
        ("chips", "supermarket", "assets/supermarket/images/products/snacks/chips.webp"),
        ("detergent", "supermarket", "assets/supermarket/images/products/cleaning/laundry_detergent.webp"),
        ("soap", "supermarket", "assets/supermarket/images/products/personal_care/soap.webp"),
        ("tissues", "supermarket", "assets/supermarket/images/products/personal_care/tissue.webp"),
        ("toilet_paper", "supermarket", "assets/supermarket/images/products/cleaning/toilet_paper.webp"),
    ],
}

# Source product aisles (15 items each) from sibling Mimi games.
CATEGORY_PRODUCT_SOURCES: dict[str, list[tuple[str, str]]] = {
    "animals": [("animals", "assets/animals/images/products/pets")],
    "food": [("supermarket", "assets/supermarket/images/products/fruits")],
    "daily_routines": [("daily", "assets/daily/images/products/wash_care")],
    "clothes": [("clothes", "assets/clothes/images/products/tops")],
    "colors_shapes": [
        ("myworld", "assets/images/items"),  # filtered below
    ],
    "vehicles": [("vehicles", "assets/vehicles/images/products/road")],
    "emotions": [("people", "assets/people_feelings/images/products/feelings")],
    "home": [("home", "assets/home/images/products/living_room")],
    "social_skills": [("people", "assets/people_feelings/images/products/social_verbs")],
    "alphabet": [("myworld", "assets/images/items")],
    "numbers": [("myworld", "assets/images/items")],
    "body": [("people", "assets/people_feelings/images/products/body")],
    "weather": [("myworld", "assets/images/items")],
    "professions": [("people", "assets/people_feelings/images/products/jobs")],
    "shopping": [("supermarket", "assets/supermarket/images/products/bakery")],
}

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
    out = dest.with_suffix(".webp") if dest.suffix.lower() != ".webp" else dest
    if src.suffix.lower() == ".png":
        try:
            from PIL import Image
        except ImportError as exc:
            raise RuntimeError("Install Pillow for PNG teaching art import") from exc
        with Image.open(src) as im:
            im.save(out, format="WEBP", quality=92, method=6)
    else:
        if out.suffix != src.suffix:
            out = out.with_suffix(src.suffix)
        shutil.copy2(src, out)
    return f"assets/{out.relative_to(ROOT / 'assets').as_posix()}"


def resolve_ideal_source(pid: str, pkey: str, rel: str) -> Path:
    """MyWorld colour/shape masters live in art/source; fall back to bundled items."""
    primary = resolve_path(pkey, rel)
    if primary.is_file():
        return primary
    if pkey == "myworld" and rel.startswith("art/source/"):
        fallback = resolve_path(pkey, f"assets/images/items/{pid}.webp")
        if fallback.is_file():
            return fallback
    return primary


def _filter_myworld_items(category_id: str, files: list[Path]) -> list[Path]:
    if category_id == "colors_shapes":
        colors = sorted(f for f in files if f.name.startswith("color"))
        shapes = sorted(f for f in files if f.name.startswith("shape"))
        merged = colors[:8] + shapes[:7]
        return merged[:15]
    if category_id == "alphabet":
        letters = [f for f in files if re.match(r"letter[A-Z]\.webp$", f.name)]
        return sorted(letters, key=lambda p: p.name)[:15]
    if category_id == "numbers":
        nums = [f for f in files if re.match(r"number\d+\.webp$", f.name)]

        def num_key(p: Path) -> int:
            m = re.search(r"number(\d+)", p.name)
            return int(m.group(1)) if m else 0

        return sorted(nums, key=num_key)[:15]
    if category_id == "weather":
        picked: list[Path] = []
        for prefix in ("weather", "season", "time"):
            picked.extend(sorted(f for f in files if f.name.startswith(prefix)))
        return picked[:15]
    return sorted(files)[:15]


def collect_category_products(category_id: str) -> list[tuple[str, Path]]:
    ideal = IDEAL_CATEGORY_PRODUCTS.get(category_id)
    if ideal:
        out: list[tuple[str, Path]] = []
        for pid, pkey, rel in ideal:
            out.append((pid, resolve_ideal_source(pid, pkey, rel)))
        return out

    specs = CATEGORY_PRODUCT_SOURCES.get(category_id, [])
    collected: list[tuple[str, Path]] = []
    for pkey, rel in specs:
        folder = resolve_path(pkey, rel)
        if not folder.is_dir():
            continue
        files = list(folder.glob("*.webp"))
        if category_id in ("colors_shapes", "alphabet", "numbers", "weather") and rel.endswith(
            "items"
        ):
            picked = _filter_myworld_items(category_id, files)
        else:
            picked = sorted(files)
        collected.extend((p.stem, p) for p in picked)
        if len(collected) >= 15:
            break
    return collected[:15]


def prune_stale_category_products(category_id: str, keep_ids: set[str]) -> None:
    folder = PRODUCT_DIR / category_id
    if not folder.is_dir():
        return
    for path in folder.glob("*.webp"):
        if "_item" in path.stem:
            continue
        if path.stem not in keep_ids:
            path.unlink(missing_ok=True)


def folder_item_specs(
    project_key: str, rel_folder: str, *, start: int = 0, count: int = GAMEPLAY_ITEM_COUNT
) -> list[tuple[str, str]]:
    folder = resolve_path(project_key, rel_folder)
    if not folder.is_dir():
        return []
    files = sorted(folder.glob("*.webp"))
    picked = files[start : start + count]
    base = rel_folder.rstrip("/")
    return [(project_key, f"{base}/{f.name}") for f in picked]


def interleave_pairs(
    left: list[tuple[str, str]],
    right: list[tuple[str, str]],
    *,
    pairs: int = 3,
) -> list[tuple[str, str]]:
    out: list[tuple[str, str]] = []
    for i in range(pairs):
        if i < len(left):
            out.append(left[i])
        if i < len(right):
            out.append(right[i])
    return out[:GAMEPLAY_ITEM_COUNT]


def build_game_item_specs() -> dict[str, list[tuple[str, str]]]:
    """Ordered six-tuples per game id (from sibling Mimi apps)."""
    specs: dict[str, list[tuple[str, str]]] = {}
    wash = "assets/daily/images/products/wash_care"
    wake = "assets/daily/images/products/wake_morning"
    rest = "assets/daily/images/products/rest_night"
    specs["brush_teeth"] = folder_item_specs("daily", wash, start=0)
    specs["wash_hands"] = folder_item_specs("daily", wash, start=6)
    specs["morning_routine"] = folder_item_specs("daily", wake)
    specs["bedtime_routine"] = folder_item_specs("daily", rest)
    specs["toilet_routine"] = folder_item_specs(
        "home", "assets/home/images/products/bathroom"
    )
    specs["make_a_plate"] = folder_item_specs(
        "supermarket", "assets/supermarket/images/products/fruits"
    )
    specs["grocery_shopping"] = folder_item_specs(
        "supermarket", "assets/supermarket/images/products/vegetables"
    )
    specs["dress_up"] = folder_item_specs(
        "clothes", "assets/clothes/images/products/dress_up"
    )
    specs["kitchen_helper"] = folder_item_specs(
        "home", "assets/home/images/products/kitchen"
    )
    specs["shopping_list"] = folder_item_specs(
        "supermarket", "assets/supermarket/images/products/bakery"
    )
    specs["checkout"] = folder_item_specs(
        "supermarket", "assets/supermarket/images/products/drinks"
    )
    specs["dress_for_weather"] = folder_item_specs(
        "clothes", "assets/clothes/images/products/outerwear"
    )
    specs["dress_worker"] = folder_item_specs(
        "people", "assets/people_feelings/images/products/jobs"
    )
    fruits = folder_item_specs(
        "supermarket", "assets/supermarket/images/products/fruits", count=3
    )
    veggies = folder_item_specs(
        "supermarket", "assets/supermarket/images/products/vegetables", count=3
    )
    specs["fruit_or_vegetable"] = fruits + veggies
    land = folder_item_specs(
        "vehicles", "assets/vehicles/images/products/road", count=2
    )
    air = folder_item_specs(
        "vehicles", "assets/vehicles/images/products/air", count=2
    )
    sea = folder_item_specs(
        "vehicles", "assets/vehicles/images/products/sea", count=2
    )
    specs["land_air_sea"] = land + air + sea
    season = folder_item_specs("myworld", "assets/images/items", count=15)
    specs["season_sorting"] = season[:6] if season else []

    homes = folder_item_specs(
        "home", "assets/home/images/products/house_garden", count=3
    )
    pets = folder_item_specs(
        "animals", "assets/animals/images/products/pets", count=3
    )
    specs["animal_homes"] = interleave_pairs(homes, pets)
    farm = folder_item_specs(
        "animals", "assets/animals/images/products/farm", count=3
    )
    specs["animal_food"] = interleave_pairs(pets, farm)
    specs["animal_sounds"] = interleave_pairs(
        pets,
        folder_item_specs("animals", "assets/animals/images/products/pets", start=3, count=3),
    )
    colors = folder_item_specs("myworld", "assets/images/items", count=12)
    colors = [c for c in colors if "color" in c[1].lower()][:3]
    specs["food_by_color"] = interleave_pairs(
        colors,
        folder_item_specs(
            "supermarket", "assets/supermarket/images/products/fruits", count=3
        ),
    )
    specs["weather_clothes"] = interleave_pairs(
        [c for c in season if "weather" in c[1].lower()][:3],
        folder_item_specs("clothes", "assets/clothes/images/products/outerwear", count=3),
    )
    feelings = folder_item_specs(
        "people", "assets/people_feelings/images/products/feelings", count=3
    )
    specs["name_emotion"] = interleave_pairs(
        feelings,
        folder_item_specs(
            "people", "assets/people_feelings/images/products/feelings", start=3, count=3
        ),
    )
    specs["how_do_i_feel"] = interleave_pairs(
        folder_item_specs(
            "people", "assets/people_feelings/images/products/feeling_verbs", count=3
        ),
        feelings,
    )
    specs["what_helps_me"] = interleave_pairs(feelings, feelings)
    specs["five_senses"] = interleave_pairs(
        folder_item_specs("people", "assets/people_feelings/images/products/face", count=3),
        folder_item_specs("people", "assets/people_feelings/images/products/body", count=3),
    )
    specs["home_safety"] = interleave_pairs(
        folder_item_specs("home", "assets/home/images/products/home_parts", count=3),
        folder_item_specs("home", "assets/home/images/products/bathroom", count=3),
    )
    specs["tools_for_jobs"] = interleave_pairs(
        folder_item_specs("people", "assets/people_feelings/images/products/jobs", count=3),
        folder_item_specs("people", "assets/people_feelings/images/products/jobs", start=3, count=3),
    )
    specs["who_does_what"] = interleave_pairs(
        folder_item_specs(
            "people", "assets/people_feelings/images/products/social_verbs", count=3
        ),
        folder_item_specs("people", "assets/people_feelings/images/products/jobs", count=3),
    )
    specs["complete_vehicle"] = interleave_pairs(land, land)
    specs["vehicle_sounds"] = interleave_pairs(
        folder_item_specs(
            "vehicles", "assets/vehicles/images/products/emergency", count=3
        ),
        folder_item_specs("vehicles", "assets/vehicles/images/products/road", count=3),
    )
    letters = folder_item_specs("myworld", "assets/images/items", count=26)
    letters = [x for x in letters if "/letter" in x[1].lower()][:6]
    specs["first_letter"] = letters + folder_item_specs(
        "myworld", "assets/images/items", count=6
    )[:6]
    specs["letter_sounds"] = letters[:6] if letters else []
    specs["find_letter"] = letters[:6] if letters else []
    specs["find_object"] = folder_item_specs(
        "home", "assets/home/images/products/living_room"
    )
    specs["find_product"] = folder_item_specs(
        "supermarket", "assets/supermarket/images/products/fruits"
    )
    specs["emotion_stories"] = folder_item_specs(
        "people", "assets/people_feelings/images/products/feeling_verbs"
    )
    specs["color_match"] = interleave_pairs(colors[:3], colors[:3])
    specs["find_the_color"] = specs["food_by_color"]
    specs["body_actions"] = interleave_pairs(
        folder_item_specs("daily", "assets/daily/images/products/move_body", count=3),
        folder_item_specs("people", "assets/people_feelings/images/products/body", count=3),
    )
    specs["room_sorting"] = interleave_pairs(
        folder_item_specs("home", "assets/home/images/products/living_room", count=3),
        folder_item_specs("home", "assets/home/images/products/bedroom", count=3),
    )
    specs["clean_my_room"] = interleave_pairs(
        folder_item_specs("home", "assets/home/images/products/kids_room", count=3),
        folder_item_specs("home", "assets/home/images/products/living_room", count=3),
    )
    specs["sort_clothes"] = interleave_pairs(
        folder_item_specs("clothes", "assets/clothes/images/products/tops", count=3),
        folder_item_specs("clothes", "assets/clothes/images/products/footwear", count=3),
    )
    specs["organize_wardrobe"] = interleave_pairs(
        folder_item_specs("clothes", "assets/clothes/images/products/tops", count=3),
        folder_item_specs("home", "assets/home/images/products/bedroom", count=3),
    )
    specs["say_hello"] = folder_item_specs(
        "people", "assets/people_feelings/images/products/polite_words"
    )
    specs["ask_for_help"] = specs["say_hello"]
    specs["taking_turns"] = folder_item_specs(
        "people", "assets/people_feelings/images/products/social_verbs"
    )
    specs["everyday_conversations"] = specs["taking_turns"]
    specs["personal_space"] = specs["taking_turns"]
    specs["community_helpers"] = folder_item_specs(
        "people", "assets/people_feelings/images/products/jobs"
    )
    specs["coin_match"] = folder_item_specs("myworld", "assets/images/items", count=6)
    specs["weather_puzzle"] = [
        x for x in season if "weather" in x[1].lower()
    ][:6] or season[:6]
    day = [x for x in season if x[1].lower().split("/")[-1].startswith("time")][:6]
    specs["build_a_day"] = day or season[:6]

    return {k: v for k, v in specs.items() if v}


GAME_ITEM_SPECS = build_game_item_specs()


def copy_gameplay_items(
    gid: str, cid: str, specs: list[tuple[str, str]]
) -> list[str]:
    assets: list[str] = []
    for i, (pkey, rel) in enumerate(specs):
        src = resolve_path(pkey, rel)
        assets.append(
            copy_asset(src, PRODUCT_DIR / cid / f"{gid}_item{i}.webp")
        )
    while len(assets) < GAMEPLAY_ITEM_COUNT:
        assets.append(assets[-1])
    return assets[:GAMEPLAY_ITEM_COUNT]


def pick_fallback(category_id: str, index: int) -> Path:
    pool = CATEGORY_POOLS.get(category_id, [])
    if pool:
        key, rel = pool[index % len(pool)]
        return resolve_path(key, rel)
    return CATEGORY_SOURCES[category_id]


def main() -> None:
    catalog = json.loads(CATALOG.read_text(encoding="utf-8"))
    visuals: dict = {
        "categories": {},
        "games": {},
        "categoryProducts": {},
        "gameItems": {},
    }
    missing: list[str] = []

    CAT_DIR.mkdir(parents=True, exist_ok=True)

    category_product_assets: dict[str, list[str]] = {}

    for cat in catalog["categories"]:
        cid = cat["id"]
        src = CATEGORY_SOURCES.get(cid)
        if src and src.is_file():
            visuals["categories"][cid] = copy_asset(src, CAT_DIR / f"{cid}.webp")
        else:
            missing.append(f"category:{cid}:{src}")

        picked = collect_category_products(cid)
        prune_stale_category_products(cid, {pid for pid, _ in picked})

        product_entries = []
        product_paths: list[str] = []
        for pid, src_file in picked:
            try:
                asset = copy_asset(src_file, PRODUCT_DIR / cid / f"{pid}.webp")
                product_entries.append({"id": pid, "asset": asset})
                product_paths.append(asset)
            except FileNotFoundError as exc:
                missing.append(f"product:{cid}:{pid}:{exc}")
        visuals["categoryProducts"][cid] = product_entries
        category_product_assets[cid] = product_paths

    thumb_index: dict[str, int] = {}
    game_slot: dict[str, int] = {}
    for game in sorted(catalog["games"], key=lambda g: g["sortOrder"]):
        gid = game["id"]
        cid = game["categoryId"]
        slot = game_slot.get(cid, 0)
        game_slot[cid] = slot + 1
        try:
            if gid in GAME_OVERRIDES:
                pkey, rel = GAME_OVERRIDES[gid]
                src = resolve_path(pkey, rel)
            else:
                i = thumb_index.get(cid, 0)
                thumb_index[cid] = i + 1
                src = pick_fallback(cid, i)
            visuals["games"][gid] = copy_asset(src, GAME_DIR / cid / f"{gid}.webp")
        except (FileNotFoundError, KeyError) as exc:
            missing.append(f"game:{gid}:{exc}")

        if gid in GAME_ITEM_SPECS:
            try:
                visuals["gameItems"][gid] = copy_gameplay_items(
                    gid, cid, GAME_ITEM_SPECS[gid]
                )
            except FileNotFoundError as exc:
                missing.append(f"gameItems:{gid}:{exc}")
        else:
            pool = category_product_assets.get(cid) or []
            if pool:
                start = (slot * GAMEPLAY_ITEM_COUNT) % len(pool)
                items = [
                    pool[(start + i) % len(pool)] for i in range(GAMEPLAY_ITEM_COUNT)
                ]
                visuals["gameItems"][gid] = items
            elif gid in GAME_OVERRIDES:
                pkey, rel = GAME_OVERRIDES[gid]
                try:
                    asset = copy_asset(
                        resolve_path(pkey, rel),
                        PRODUCT_DIR / cid / f"{gid}_0.webp",
                    )
                    visuals["gameItems"][gid] = [asset] * GAMEPLAY_ITEM_COUNT
                except FileNotFoundError as exc:
                    missing.append(f"gameItems:{gid}:{exc}")

    OUT_VISUALS.write_text(json.dumps(visuals, indent=2), encoding="utf-8")
    product_count = sum(len(v) for v in visuals["categoryProducts"].values())
    print(
        f"Categories: {len(visuals['categories'])}, "
        f"games: {len(visuals['games'])}, "
        f"category products: {product_count}, "
        f"game item sets: {len(visuals['gameItems'])}"
    )
    if missing:
        print("MISSING:")
        for line in missing:
            print(" ", line)


if __name__ == "__main__":
    main()
    import subprocess
    import sys

    tool_dir = Path(__file__).resolve().parent
    subprocess.run([sys.executable, str(tool_dir / "sync_mimi_backgrounds.py")], check=True)
    subprocess.run([sys.executable, str(tool_dir / "sync_mimi_coloring.py")], check=True)