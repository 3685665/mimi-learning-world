"""Play Store poster prompts — MASTER ASO brief (GenerateImage → promo-art/)."""

from __future__ import annotations

STYLE = (
    "Ultra polished Google Play ASO poster, 16:9 landscape. Clean polished 2D cartoon watercolor "
    "children's game art, soft pastel background, vibrant foreground, cute expressive characters, "
    "smooth rounded shapes, beautiful lighting, subtle shadows, joyful welcoming mood, warm paper "
    "texture, gentle golden sparkles, professional composition. NEVER phone mockup, NO raw app UI "
    "chrome. Big bubbly English headline at top: yellow-gold fill, thick white outline, Fredoka-like "
    "rounded type. Short readable subtitle baked into art. Consistent visual hierarchy."
)

MIMI = (
    "Mimi the bunny — match reference exactly: cream fur, pink bow on right ear, large friendly "
    "brown eyes, pink cheeks; same established Mimi character, do not redesign."
)

BADGE = "Small white circle badge bottom-right: No ads • Offline."

PROMPTS: dict[str, str] = {
    # S1 — Hero / main value (strongest frame)
    "promo-01-hero": (
        f"{MIMI} Strongest hero composition: Mimi center waving, instant brand recognition, rainbow "
        "arc of fifteen topic medallions (animals, food, clothes, ABC, numbers, feelings, vehicles, "
        "home, weather, jobs, shopping, routines, shapes, body, friends). Communicate value in 2 seconds. "
        "Title: Calm learning with Mimi! Subtitle: 15 worlds · 14 games · made for little hands. "
        f"{BADGE} {STYLE}"
    ),
    # S3 — Game variety (file promo-02)
    "promo-02-five-games": (
        f"{MIMI} Show richness of content: many different mini-game activities as large labeled medallions "
        "(Explore, Listen, Match, Color, Puzzle, Find it, Memory, Count, Colors, Big & Small, Word stickers) "
        "in a playful fan around Mimi on a sunny meadow rug; sparkle trail suggests even more. "
        "Title: So much to play! Subtitle: 14 gentle games in every world. "
        f"{STYLE}"
    ),
    # S5 — Skills & discovery (file promo-03)
    "promo-03-park": (
        f"{MIMI} Skills scene: animal park plus color dots, counting blocks 1-2-3, matching pair cards, "
        "vocabulary labels on lion dog bird fish; memory card hint. Show discovery through pictures. "
        "Title: Colors, sounds & matching! Subtitle: Vocabulary and memory at their pace. "
        f"{STYLE}"
    ),
    # S2 — Core gameplay (file promo-04)
    "promo-04-play": (
        f"{MIMI} Most engaging gameplay moment illustrated clearly: large tappable picture cards, golden "
        "glow on matched pair (apple + apple tree), cartoon child finger tapping, musical note for Listen; "
        "fun and simple to understand at a glance. Title: Tap · listen · match! "
        "Subtitle: Easy play — no timers, no pressure. "
        f"{STYLE}"
    ),
    # S6 — Interactive fun (file promo-05)
    "promo-05-kitchen": (
        f"{MIMI} Interactive fun: Mimi and friendly objects child can tap — colorful fruits, spoon, cup, "
        "bouncing stars; emotion faces happy and calm; Mimi pointing at a glowing object. "
        "Title: Touch & discover! Subtitle: Characters, objects, and cozy places to explore. "
        f"{STYLE}"
    ),
    # S8 — Content depth (file promo-06)
    "promo-06-town": (
        f"{MIMI} Depth of content: town scene with vehicles car train plane boat PLUS extra feature hints "
        "(traffic signs, sound icons, puzzle piece, coloring palette) showing many ways to play. "
        "Title: Worlds full of play! Subtitle: Vehicles, sounds, puzzles & more inside. "
        f"{STYLE}"
    ),
    # S7 — Exploration (file promo-07)
    "promo-07-home": (
        f"{MIMI} Beautiful explorable environment: cozy watercolor home cutaway with garden, bedroom, "
        "kitchen labels, path leading to next room, inviting depth. "
        "Title: Explore every room! Subtitle: Home, safety, and daily life words. "
        f"{STYLE}"
    ),
    # S4 — Learning benefits (file promo-08)
    "promo-08-school": (
        f"{MIMI} Learning through interaction: child-sized ABC blocks and 123 cubes being placed together, "
        "picture-word pairs, chalkboard with simple words — education shown by doing not slogans. "
        "Title: Learn by playing! Subtitle: Letters, counting, and first words — gently. "
        f"{STYLE}"
    ),
    # S9 — More to explore (file promo-09)
    "promo-09-wonder": (
        f"{MIMI} Distinctive experience: weather sun rain rainbow snow, seasons tree, doctor firefighter "
        "shopper helpers, shopping basket — unique worlds parents have not seen yet. "
        "Title: Always something new! Subtitle: Weather, jobs, shopping & seasons. "
        f"{STYLE}"
    ),
    # S10 — Brand & trust
    "promo-10-trust": (
        f"{MIMI} small proud cameo corner. Final trust frame: parent and child on soft hill silhouette, "
        "five colorful shield badges labeled Offline, No ads, Parent gate, Sensory-friendly, No time pressure; "
        "Mimi brand warmth, strongest caregiver message. "
        "Title: Safe play you can trust. Subtitle: Made for toddlers · welcome to all learners. "
        f"{STYLE}"
    ),
    "promo-feature-1024x500": (
        f"{MIMI} Large left waving; wide banner golden-hour sky; rainbow and fifteen topic orbs right. "
        "Title: Mimi Learning World. Subtitle: 15 worlds · 14 calm games · offline · no ads. "
        f"{STYLE}"
    ),
}

MIMI_REF = (
    r"C:\Users\Asus\OneDrive\Desktop\mimi-learning-world\assets\images\ui\mimi\encourage_1.png"
)


def main() -> None:
    for stem, text in PROMPTS.items():
        print(f"\n=== {stem}.jpg ===\n{text}\n")


if __name__ == "__main__":
    main()