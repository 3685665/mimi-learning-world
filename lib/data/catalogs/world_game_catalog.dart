import '../../domain/models/game_category.dart';
import '../../domain/models/game_item.dart';
import '../../features/world/data/world_catalog.dart';
import '../../features/world/domain/models/world_category.dart';

/// Supermarket aisles as [GameCategory] rows for explore / match / listen / etc.
abstract final class WorldGameCatalog {
  static List<GameCategory> get categories => [
        for (final aisle in WorldCatalog.categories) _toGameCategory(aisle),
      ];

  static GameCategory _toGameCategory(WorldCategory aisle) {
    return GameCategory(
      id: aisle.id,
      themeColor: aisle.themeColor,
      items: [
        for (final product in aisle.products)
          GameItem(id: product.id, categoryId: aisle.id),
      ],
    );
  }
}
