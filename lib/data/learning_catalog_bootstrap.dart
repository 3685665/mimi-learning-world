import 'package:flutter/material.dart';

import '../features/games/engine/game_config.dart';
import '../features/world/domain/models/world_category.dart';
import '../features/world/domain/models/world_product.dart';
import 'datasources/game_catalog_datasource.dart';
import 'datasources/mimi_visuals_datasource.dart';

/// Loads Learning World categories + products into the Clothes-style [WorldCatalog].
abstract final class LearningCatalogBootstrap {
  static bool _ready = false;
  static final List<WorldCategory> categories = [];
  static bool get isReady => _ready;

  static Future<void> ensureLoaded() async {
    if (_ready) return;
    final visuals = await const MimiVisualsDatasource().load();
    final catalog = await const GameCatalogDatasource().loadBundled();
    categories
      ..clear()
      ..addAll(_buildCategories(visuals, catalog));
    _ready = true;
  }

  static List<WorldCategory> _buildCategories(
    MimiVisualsDocument visuals,
    GameCatalogDocument catalog,
  ) {
    final sorted = [...catalog.categories]
      ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    return [
      for (final cat in sorted)
        WorldCategory(
          id: cat.id,
          localizationKey: cat.titleKey,
          iconAsset: visuals.categoryImage(cat.id) ??
              'assets/mimi/categories/${cat.id}.webp',
          themeColor: _parseColor(cat.themeColor),
          products: [
            for (final p in visuals.productsForCategory(cat.id))
              WorldProduct(
                id: p.id,
                categoryId: cat.id,
                localizationKey: p.id,
                imageAsset: p.asset,
              ),
          ],
        ),
    ];
  }

  static Color _parseColor(String hex) {
    final h = hex.replaceFirst('#', '');
    if (h.length == 6) {
      return Color(int.parse('FF$h', radix: 16));
    }
    return const Color(0xFF83C9BB);
  }

  static String productAsset(String categoryId, String productId) {
    for (final cat in categories) {
      if (cat.id != categoryId) continue;
      for (final p in cat.products) {
        if (p.id == productId) return p.imageAsset;
      }
    }
    return 'assets/mimi/categories/$categoryId.webp';
  }

  static WorldCategory categoryById(String id) {
    return categories.firstWhere(
      (c) => c.id == id,
      orElse: () => throw StateError('Unknown category: $id'),
    );
  }
}