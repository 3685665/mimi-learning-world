import '../../domain/models/game_category.dart';
import '../../domain/models/game_item.dart';
import '../learning_catalog_bootstrap.dart';

abstract final class LearningGameCatalog {
  static List<GameCategory> get categories => [
        for (final aisle in LearningCatalogBootstrap.categories)
          GameCategory(
            id: aisle.id,
            themeColor: aisle.themeColor,
            items: [
              for (final product in aisle.products)
                GameItem(id: product.id, categoryId: aisle.id),
            ],
          ),
      ];
}