"""Play Store poster prompts for Mimi Learning World (GenerateImage → promo-art/)."""

from __future__ import annotations

STYLE = (
    "Ultra polished Play Store marketing poster 16:9 landscape. Soft pastel watercolor "
    "children's educational app, warm paper texture, gentle golden sparkles, cinematic depth. "
    "NEVER phone mockup, NO game UI screenshots. Big bubbly English title at top with "
    "yellow-gold fill and thick white outline. Readable subtitle baked into the art. "
    "White circle badge bottom-right when noted: No ads • Offline."
)

MIMI = (
    "Mimi the bunny — match reference exactly: cream fur, pink bow on right ear, large "
    "friendly brown eyes, pink cheeks, soft watercolor outlines like the reference image."
)

PROMPTS: dict[str, str] = {
    "promo-01-hero": (
        f"{MIMI} Hero center waving beside a gentle rainbow arc of fifteen small watercolor "
        "category medallions (animals, food, clothes, ABC, numbers, feelings, vehicles, home, "
        "weather, jobs, shopping, routines, shapes, body, friends). Title: Mimi Learning World! "
        "Subtitle: 15 calm topics · 5 gentle games · EN + TR. Badge: No ads • Offline. "
        f"{STYLE}"
    ),
    "promo-02-five-games": (
        f"{MIMI} On a sunny meadow rug presenting five LARGE story medallions in a fan: "
        "Explore, Listen, Match, Color, Puzzle — each labeled with cute icons. Subtitle baked in: "
        "Five repeatable games in every topic. Sparkle trail hints more playful modes. "
        "Title: Five gentle games. "
        f"{STYLE}"
    ),
    "promo-03-park": (
        f"{MIMI} In a watercolor animal park with friendly lion, dog, bird, fish with tiny labels. "
        "Title: Animal friends! Subtitle: Sounds, homes, and gentle matching. "
        f"{STYLE}"
    ),
    "promo-04-play": (
        f"{MIMI} Kitchen scene with labeled fruits, vegetables, plate, cupcake, spoon — yummy colors. "
        "Title: Food & kitchen words! Subtitle: Match, listen, and sort yummy pictures. "
        f"{STYLE}"
    ),
    "promo-05-kitchen": (
        f"{MIMI} Showing calm emotion faces (happy, calm, sad) in a mirror; heart and star accents. "
        "Title: Name your feelings! Subtitle: Social-emotional play, not therapy. "
        f"{STYLE}"
    ),
    "promo-06-town": (
        f"{MIMI} Beside cute car, train, airplane, boat on a gentle town road and sky. "
        "Title: Zoom & vroom! Subtitle: Vehicles, traffic, and sounds. "
        f"{STYLE}"
    ),
    "promo-07-home": (
        f"{MIMI} Cozy home watercolor: sofa, lamp, bed, garden — labeled household objects. "
        "Title: Home sweet home! Subtitle: Rooms, safety, and daily routines. "
        f"{STYLE}"
    ),
    "promo-08-school": (
        f"{MIMI} With giant friendly letters A B C and numbers 1 2 3 blocks, school backpack. "
        "Title: ABC & 123! Subtitle: Letters, sounds, counting — no pressure. "
        f"{STYLE}"
    ),
    "promo-09-wonder": (
        f"{MIMI} Under soft clouds and sun with weather icons (rain, snow, rainbow) and community helpers. "
        "Title: Weather & helpers! Subtitle: Seasons, jobs, and shopping words. "
        f"{STYLE}"
    ),
    "promo-10-trust": (
        "Calm parent and child silhouette on watercolor hill; shield row icons: Offline, No ads, "
        "Parent gate, Sensory-friendly, No time pressure. Tiny Mimi logo optional in corner. "
        "Title: Built for little learners. Subtitle: Diverse learning needs welcome. "
        f"{STYLE}"
    ),
    "promo-feature-1024x500": (
        f"{MIMI} Large left waving; right side luminous rainbow and fifteen colorful topic orbs. "
        "Golden-hour sky with sparkles. Wide banner composition. Title: Mimi Learning World; "
        "subtitle 15 topics · 5 calm games · offline; tiny No ads and Offline star badges. "
        f"{STYLE}"
    ),
}

MIMI_REF = (
    r"C:\Users\Asus\OneDrive\Desktop\mimi-learning-world\assets\images\ui\mimi\encourage_1.png"
)


def main() -> None:
    for stem, text in PROMPTS.items():
        print(f"\n=== {stem}.jpg ===\n{text[:200]}…")


if __name__ == "__main__":
    main()