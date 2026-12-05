# Mimi Learning World

Standalone, offline-first Flutter educational app for children with diverse learning needs (including autistic children).

- **15 categories** × **5 mini games** = **75 activities** (catalog in `assets/data/game_catalog.json`)
- **Stack:** Flutter, Riverpod, GoRouter, Drift (SQLite), Freezed, ARB l10n (EN + TR)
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

```bash
flutter build web --no-wasm-dry-run
```

Output: `build/web/`.

**Notes:**

- Game catalog JSON no longer uses Freezed (Dart 3.13 + web compiler fix).
- SQLite on web requires `web/sqlite3.wasm` and `web/drift_worker.js` (committed in repo). Regenerate worker after drift upgrade: `dart compile js -O2 -o web/drift_worker.js tool/compile_drift_worker.dart`

Default parent PIN: `1234` (change in parent dashboard).

Default UI language: **English** (`tr` still supported via device locale).

### Art from other Mimi apps + MyWorld

```bash
python tool/sync_mimi_visuals.py
```

Copies WebP art from sibling projects on your Desktop (`mimi-kids-home`, `mimi-kids-clothes`, `mimi-kids-animals-world`, `mimi-kids-supermarket`, `mimi-kids-vehicles`, `mimi-kids-daily-routine`, `mimi-kids-people-feelings`, `MyWorld`) into `assets/mimi/`:

- `categories/` — aisle icons
- `products/<category>/` — 15 product images per category (from source game aisles)
- `games/<category>/` — mini-game thumbnails
- `gameItems` in manifest — 6 distinct product images per mini-game for tap choices

Manifest: `assets/data/mimi_visuals.json`.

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