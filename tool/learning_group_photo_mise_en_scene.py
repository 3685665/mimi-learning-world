"""Unified group-photo prompts for Mimi Learning World habitats."""

from __future__ import annotations

STYLE_HEADER = (
    "Children's educational app watercolor illustration. "
    "Sweet soft suluboya: wet pastel washes, warm brown pencil outlines, rounded cute 2D shapes, "
    "mint cream peach sky-blue tones, gentle golden-hour daylight. Landscape 16:9. "
    "ONE unified painting — every subject shares the same ground plane, light direction, and soft "
    "contact shadows; NOT cutout collage, NOT sticker paste, NOT floating icons, NOT magenta studio. "
    "CRITICAL — absolutely NO typography: NO titles, NO brand names, NO banners, NO signs, "
    "NO captions, NO labels under objects, NO speech bubbles with words, NO watermarks, NO logos. "
    "NO Mimi rabbit mascot."
)

ANIMALS_STYLE = (
    f"{STYLE_HEADER} Cute friendly animals with expressive faces allowed. "
    "NO people, NO humans."
)

OBJECTS_STYLE = (
    f"{STYLE_HEADER} Fully painted lesson objects; toddler-safe cute design. "
    "NO people, NO human faces, NO mascots."
)

EMOTIONS_STYLE = (
    f"{STYLE_HEADER} Emotion lesson faces — simple round child-style emotion bubbles or faces "
    "showing feelings only; NO full human bodies, NO realistic portraits."
)

JOBS_STYLE = (
    f"{STYLE_HEADER} Profession lesson — friendly uniformed workers as simple cute characters "
    "waist-up or full body, diverse but stylized; NO logos, NO readable badges."
)

_COMPOSITION = (
    "One real class group-photo moment: ten subjects in two rows of five. "
    "Back row five (slightly smaller, a step behind); front row five (closer, slightly larger). "
    "Front row fills gaps between back row neighbors. Eye-level camera, soft depth, neighbors do not overlap faces. "
    "All feet on the same floor, rug, grass, or path — do not float. Do not add extra props beyond the cast. "
    "Never paint text, titles, or labels anywhere in the scene."
)

_SLOT_LABELS = (
    "back row far left",
    "back row left-center",
    "back row center",
    "back row right-center",
    "back row far right",
    "front row far left",
    "front row left-center",
    "front row center",
    "front row right-center",
    "front row far right",
)

SETTINGS: dict[str, str] = {
    "animals": (
        "Sunny farm meadow with soft fence, wildflowers, and distant hills — "
        "open space for ten friendly animals to pose together."
    ),
    "food": (
        "Farmers market wooden stall and woven baskets on a sunny path — "
        "fresh fruit and vegetables grouped for a class photo."
    ),
    "daily_routines": (
        "Bright bathroom-and-morning corner vignette: tile floor, mirror glow, small stool; "
        "daily routine objects and scenes posed together."
    ),
    "clothes": (
        "Cozy wardrobe corner with round rug and curtain light — "
        "children's clothes items standing in rows like a fashion class photo."
    ),
    "colors_shapes": (
        "Art table studio with soft paint jars in background — "
        "color chips and one circle shape posed on a round rug."
    ),
    "vehicles": (
        "Quiet town street with pastel houses and striped crosswalk — "
        "cars, buses, bikes, and emergency vehicles lined up for a photo."
    ),
    "emotions": (
        "Soft playground lawn with flower dots and gentle trees — "
        "ten emotion faces or emoji-style feeling characters in two rows."
    ),
    "home": (
        "Cozy living-and-kitchen corner: wood floor, window glow, open shelf silhouettes — "
        "household furniture and fixtures posed together."
    ),
    "social_skills": (
        "Friendly playground lawn with chalkboard kept blank and out of focus — "
        "ten pictorial gesture scenes (wave, share, listen) with NO written words."
    ),
    "alphabet": (
        "Playroom corner with soft bunting and toy blocks — "
        "ten colorful wooden alphabet props in two rows (pictorial blocks only, no words on walls)."
    ),
    "numbers": (
        "Counting corner with abacus silhouette — "
        "ten colorful counting props in two rows (pictorial only, no written numbers on walls)."
    ),
    "body": (
        "Bright toddlers playroom with teddy bear, soft blocks, round cream rug — "
        "ten full-body chibi children in a class photo; each child teaches ONE body area with "
        "an EXTRA CLEAR exaggerated gesture toddlers imitate instantly; optional soft pastel "
        "glow ring around only that part (still attached to body). NO detached parts, NO floating "
        "limbs, NO cut-off anatomy."
    ),
    "weather": (
        "Sky-to-ground weather scene: grass, cloud strip, soft horizon — "
        "weather symbols and props (sun, cloud, umbrella, rainbow…) grouped on ground."
    ),
    "professions": (
        "Community helper parade on a village square — "
        "ten uniformed workers (doctor, teacher, firefighter…) in two rows."
    ),
    "shopping": (
        "Bakery-grocery aisle endcap with wooden shelves and warm light — "
        "packaged foods (bread, milk, eggs…) posed on floor together."
    ),
}

STYLE_BY_CATEGORY: dict[str, str] = {
    "animals": ANIMALS_STYLE,
    "emotions": EMOTIONS_STYLE,
    "professions": JOBS_STYLE,
}

# Full-body poses — one child per slot; gesture must read instantly for toddlers.
BODY_GESTURES: dict[str, str] = {
    "eye": "full-body child pointing both index fingers at own wide-open eyes, soft glow on eyes",
    "ear": "full-body child cupping one hand behind ear leaning in, soft glow on ear",
    "nose": "full-body child touching nose tip with one finger, soft glow on nose",
    "mouth": "full-body child big open smile with hands on cheeks, soft glow on mouth",
    "head": "full-body child patting top of own head with both hands, soft glow on head",
    "arm": "full-body child stretching one arm straight out sideways, soft glow on that arm",
    "hand": "full-body child waving big open palm toward camera, soft glow on that hand",
    "leg": "full-body child high marching knee raised, soft glow on raised leg",
    "foot": "full-body child lifting one foot toward viewer showing shoe sole, soft glow on foot",
    "finger": "full-body child holding up ONE index finger close to chest, soft glow on finger",
}


def display_name(product_id: str, labels: dict[str, str]) -> str:
    if product_id in labels:
        return labels[product_id]
    if product_id.startswith("letter") and len(product_id) == 7:
        ch = product_id[-1]
        return f"chunky painted wooden alphabet block «{ch}» (glyph only, no caption)"
    if product_id.startswith("number"):
        n = product_id[6:]
        return f"chunky painted counting block «{n}» (digit glyph only, no caption)"
    if product_id.startswith("color"):
        tail = product_id[5:]
        return f"{tail} color"
    if product_id.startswith("shape"):
        return product_id[5:]
    if product_id.startswith("weather"):
        return product_id[7:]
    if product_id.startswith("vehicle"):
        return product_id[7:]
    return product_id.replace("_", " ").title()


def build_group_photo_prompt(
    category_id: str,
    cast_ids: list[str],
    labels: dict[str, str],
    category_title: str,
) -> str:
    style = STYLE_BY_CATEGORY.get(category_id, OBJECTS_STYLE)
    setting = SETTINGS.get(category_id, "Soft pastel learning habitat with open floor for a group photo.")
    if category_id == "body":
        names = [BODY_GESTURES.get(pid, display_name(pid, labels)) for pid in cast_ids]
    else:
        names = [display_name(pid, labels) for pid in cast_ids]
    slots = ", ".join(
        f"{label}: painted «{name}»"
        for label, name in zip(_SLOT_LABELS, names)
    )
    return (
        f"{style} Group photo for «{category_title}». Setting: {setting} "
        f"{_COMPOSITION} Cast layout left-to-right — {slots}."
    )


def build_game_backdrop_prompt(category_id: str, category_title: str) -> str:
    setting = SETTINGS.get(category_id, "Soft pastel learning room.")
    return (
        f"{OBJECTS_STYLE} Landscape 16:9 mobile game backdrop — MUST NOT compete with foreground. "
        "Lower 60% is soft empty cream-mint wash with faint floor texture only for UI. "
        "Upper 40% only: very soft habitat silhouettes at 20% contrast matching the group-photo setting. "
        "NO characters, NO lesson objects, NO bold focal props, NO text. "
        f"Group-photo backdrop for «{category_title}»: {setting}"
    )