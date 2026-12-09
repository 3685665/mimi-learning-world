# Mimi Learning World

Standalone, offline-first Flutter educational app for children with diverse learning needs (including autistic children).

- **15 categories** × **5 mini games** = **75 activities** (catalog in `assets/data/game_catalog.json`)
- **Stack:** Flutter, Riverpod, GoRouter, Drift (SQLite), Freezed, ARB l10n (**11 languages**)
- **Not a medical device:** no diagnosis, assessment, or therapeutic outcome claims

See [docs/PRODUCT_SPEC.md](docs/PRODUCT_SPEC.md) for the full product and technical specification.

## Getting started

```bash
flutter pub get
dart run build_runner build
flutter gen-l10n
flutter run
```

### Web build

Clothes-style play shell (menu, start video, lottie) lives under `assets/clothes/` and
`assets/lottie/`. Copy once from **mimi-kids-clothes** on your Desktop:

```bash
python tool/sync_play_chrome.py
flutter pub get
flutter build web --release --no-wasm-dry-run
```

Or on Windows:

```powershell
.\build_web.ps1
# full clean + serve:
.\run_web_fresh.ps1
```

Output: `build/web/`.

**Notes:**

- Use `--no-wasm-dry-run` so Flutter does not treat the wasm dry-run as a failed build.
- Game categories and product art are only under `assets/mimi/` (this app’s content).
- The Riverpod/Drift scaffold under `lib/app/` is legacy; web entry is `lib/main.dart` → Clothes play stack.

Default parent PIN: `1234` (change in parent dashboard).

In-app languages (11): **English, Turkish, Spanish, French, Portuguese, Arabic, Hindi, Urdu, Bengali, Russian, Chinese** — change under **Grown-up → Settings → Language**.

### Art from other Mimi apps + MyWorld

```bash
python tool/sync_mimi_visuals.py
```

Copies WebP art **and** themed watercolor backgrounds (`assets/mimi/backgrounds/`) from sibling projects on your Desktop (`mimi-kids-home`, `mimi-kids-clothes`, `mimi-kids-animals-world`, `mimi-kids-supermarket`, `mimi-kids-vehicles`, `mimi-kids-daily-routine`, `mimi-kids-people-feelings`, `MyWorld`) into `assets/mimi/`:

- `categories/` — aisle icons
- `products/<category>/` — 15 product images per category (from source game aisles)
- `games/<category>/` — mini-game thumbnails
- `gameItems` in manifest — 6 distinct product images per mini-game for tap choices

Manifest: `assets/data/mimi_visuals.json`.

Paint mode (colouring book) pictures are synced separately into `assets/images/coloring/`:

```bash
python tool/sync_mimi_coloring.py
```

This runs automatically at the end of `sync_mimi_visuals.py`. It copies packed colouring WebPs and palette data from the same sibling apps, keyed to each Learning World product id.

## Project layout

Feature-first clean architecture under `lib/`:

- `app/` — theme, router, localization
- `core/` — database, accessibility
- `features/` — onboarding, home, categories, games, parent area, calm corner, etc.
- `data/` — repositories and bundled JSON catalog

## Status (v0.1 scaffold)

- Navigation shell for all PRD routes
- Data-driven game catalog (75 entries)
- Drift schema for profiles, progress, sensory settings, AAC, schedule
- Generic mini-game placeholder (shared engine contract; per-game art/logic to follow)

## License

Proprietary — Mimi Kids.