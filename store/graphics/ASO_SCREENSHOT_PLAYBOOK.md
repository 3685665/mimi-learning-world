# Mimi Learning World — Google Play ASO screenshot playbook (10 frames)

**Goal:** Maximize listing conversion for parents of toddlers, preschoolers, and families seeking calm, sensory-friendly learning (including autistic children).

**Deliverables:** `screenshots/phone-1.png` … `phone-10.png` (1920×1080), plus tablet variants. Source art: `promo-art/promo-*.jpg`.

**Brand:** Use only established Mimi watercolor style and Mimi bunny (cream fur, pink bow, brown eyes). Fredoka-style bubbly titles; pastel backgrounds; no phone device frames; no raw UI chrome.

**Play phone upload limit:** 8 images — recommended order: **1, 2, 3, 4, 5, 7, 8, 10**.

---

## Visual story (export index → file)

| # | ASO role | Source JPG | Headline (in art) | Parent takeaway (2 sec) |
|---|----------|------------|-------------------|-------------------------|
| 1 | **Hero / value** | `promo-01-hero` | Calm learning with Mimi! | 15 worlds, 14 games, offline |
| 2 | **Core gameplay** | `promo-04-play` | Tap · listen · match! | Obvious tap-to-play; no pressure |
| 3 | **Game variety** | `promo-02-five-games` | So much to play! | 14 games in every world |
| 4 | **Learning** | `promo-08-school` | Learn by playing! | Letters & counting through play |
| 5 | **Skills** | `promo-03-park` | Colors, sounds & matching! | Vocabulary, memory, discovery |
| 6 | **Interactive fun** | `promo-05-kitchen` | Touch & discover! | Tap objects, characters, places |
| 7 | **Exploration** | `promo-07-home` | Explore every room! | Home, safety, routines |
| 8 | **Content depth** | `promo-06-town` | Worlds full of play! | Vehicles + puzzles & more |
| 9 | **More to explore** | `promo-09-wonder` | Always something new! | Weather, jobs, shopping |
| 10 | **Brand & trust** | `promo-10-trust` | Safe play you can trust | Parent gate, sensory-friendly |

---

## Frame-by-frame creative spec

### 1 — Hero
- **Visual:** Mimi center, rainbow arc of 15 topic medallions, sparkle, strongest composition in the set.
- **Copy:** Subtitle `15 calm topics · 14 gentle games · 11 languages`. Badge: `No ads • Offline`.
- **Why:** Brand + scope in one glance; anchors the carousel.

### 2 — Core gameplay
- **Visual:** Illustrated “Match” moment — two large picture cards, soft glow on a pair, Mimi encouraging; optional subtle child hand silhouette (no device bezel).
- **Copy:** `Match pictures that go together` / `Hear words · tap to answer`.
- **Why:** Proves the app is interactive, not a static book.

### 3 — Game variety
- **Visual:** Fan or grid of labeled mode icons: Explore, Listen, Match, Color, Puzzle, Find it, Memory, Count (+ hint of more).
- **Copy:** `14 repeatable games in every world`.
- **Why:** Fights “one trick app” objection.

### 4 — Learning benefits
- **Visual:** ABC blocks, 123, backpack, chalk-friendly school palette.
- **Copy:** `Letters, sounds, counting — no pressure`.
- **Why:** Educational intent without worksheet aesthetic.

### 5 — Skills & discovery
- **Visual:** Animal park, labeled creatures, sound-wave accents.
- **Copy:** `Sounds, homes, and gentle matching`.
- **Why:** Concrete skills parents search for.

### 6 — Interactive fun
- **Visual:** Emotion faces in mirror, hearts, calm expressions.
- **Copy:** `Social-emotional play, not therapy`.
- **Why:** Differentiator for spectrum-friendly positioning; sets expectations.

### 7 — Exploration
- **Visual:** Cozy home cross-section, labeled objects.
- **Copy:** `Rooms, safety, and daily routines`.
- **Why:** Shows breadth beyond “ABC app”.

### 8 — Content depth
- **Visual:** Town strip with car, train, plane, boat.
- **Copy:** `Vehicles, traffic, and sounds`.
- **Why:** Another dense world; reinforces “lots inside”.

### 9 — More to explore
- **Visual:** Weather icons + community helpers.
- **Copy:** `Seasons, jobs, and shopping words`.
- **Why:** Late-carousel depth for scrollers.

### 10 — Final trust
- **Visual:** Parent–child hill silhouette, five trust shields, Mimi corner cameo.
- **Copy:** `Diverse learning needs welcome`. Badges: offline, no ads, parent gate, sensory-friendly, no timers.
- **Why:** Closes with safety and caregiver control.

---

## Regeneration workflow

```bash
# 1) Generate JPGs via Cursor GenerateImage using store/graphics/promo_ai_prompts.py
#    (reference: assets/images/ui/mimi/encourage_1.png)
# 2) Copy into promo-art/
python store/install_promo_art.py
# 3) Export PNGs
python store/graphics/rebuild_store_graphics.py
```

---

## A/B ideas (later)

- Swap #4 / #5 for markets prioritizing emotions vs. literacy.
- Localize baked-in headline text for TR storefront using same layout.
- Test hero subtitle: “Calm learning for sensitive kids” vs. topic count line.