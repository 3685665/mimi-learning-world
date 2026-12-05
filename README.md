# Mimi Learning World

Standalone, offline-first Flutter educational app for children with diverse learning needs (including autistic children).

- **15 categories** × **5 mini games** = **75 activities** (catalog in `assets/data/game_catalog.json`)
- **Stack:** Flutter, Riverpod, GoRouter, Drift (SQLite), Freezed, ARB l10n (EN + TR)
- **Not a medical device:** no diagnosis, assessment, or therapeutic outcome claims

See [docs/PRODUCT_SPEC.md](docs/PRODUCT_SPEC.md) for the full product and technical specification.

## Getting started

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter gen-l10n
flutter run
```

Default parent PIN: `1234` (change in parent dashboard).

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