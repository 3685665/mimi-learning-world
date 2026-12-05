abstract final class CatalogAssets {
  static String categoryImage(String categoryId) =>
      'assets/mimi/categories/$categoryId.webp';

  static String gameImage({
    required String categoryId,
    required String gameId,
  }) =>
      'assets/mimi/games/$categoryId/$gameId.webp';

  static const mimiIdle = 'assets/mimi/characters/mimi_idle.webp';
}