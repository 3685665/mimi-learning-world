/// Play modes inside the world play feature.
enum WorldGameModeId {
  shoppingList,
  findTheProduct,
  memory,
  colorMatching,
  countProducts,
  sizeCompare,
}

extension WorldGameModeIdX on WorldGameModeId {
  String get localizationKey => switch (this) {
        WorldGameModeId.shoppingList => 'game_shopping_list',
        WorldGameModeId.findTheProduct => 'game_find_product',
        WorldGameModeId.memory => 'game_memory',
        WorldGameModeId.colorMatching => 'game_color_match',
        WorldGameModeId.countProducts => 'game_count_products',
        WorldGameModeId.sizeCompare => 'game_size_compare',
      };

  /// All supermarket mini-games are playable.
  bool get availableInV1 => true;
}
