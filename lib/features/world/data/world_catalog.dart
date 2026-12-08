import '../../../data/learning_catalog_bootstrap.dart';
import '../domain/models/world_category.dart';
import '../domain/models/world_product.dart';

/// Clothes-style catalog API backed by Learning World categories + products.
abstract final class WorldCatalog {
  static const assetRoot = 'assets/mimi';

  static String productImageAsset(String categoryId, String productId) {
    return LearningCatalogBootstrap.productAsset(categoryId, productId);
  }

  static String categoryIconAsset(String categoryId) {
    final cat = maybeCategoryById(categoryId);
    if (cat != null) {
      return cat.iconAsset;
    }
    return '$assetRoot/categories/$categoryId.webp';
  }

  static String groupPhotoAsset(String categoryId) =>
      '$assetRoot/group_photos/$categoryId.jpg';

  static String pictureWordSceneAsset(String categoryId, String productId) {
    return productImageAsset(categoryId, productId);
  }

  static List<WorldCategory> get categories => LearningCatalogBootstrap.categories;

  static WorldCategory? categoryById(String id) => maybeCategoryById(id);

  static WorldCategory? maybeCategoryById(String id) {
    for (final c in categories) {
      if (c.id == id) {
        return c;
      }
    }
    return null;
  }

  static WorldProduct? productById(String id) {
    for (final c in categories) {
      for (final p in c.products) {
        if (p.id == id) {
          return p;
        }
      }
    }
    return null;
  }

  static List<WorldProduct> get allProducts {
    return [for (final c in categories) ...c.products];
  }
}