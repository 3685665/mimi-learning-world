/// Fifteen Learning World categories on the home map (Clothes-style lands list).
///
/// Fixed PRD order (`docs/PRODUCT_SPEC.md`): familiar worlds first, same every
/// launch — predictable for children who rely on routine (incl. autistic kids).
/// Must match `sortOrder` in `assets/data/game_catalog.json`.
abstract final class LearningLands {
  static const unlockOrder = <String>[
    'animals',
    'food',
    'daily_routines',
    'clothes',
    'colors_shapes',
    'vehicles',
    'emotions',
    'home',
    'social_skills',
    'alphabet',
    'numbers',
    'body',
    'weather',
    'professions',
    'shopping',
  ];

  static const starterCount = 15;
  static const freeAisleCount = 15;
}