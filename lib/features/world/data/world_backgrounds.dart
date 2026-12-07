import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

import '../../../domain/models/play_mode.dart';
import '../domain/models/world_game_mode.dart';
import 'world_catalog.dart';

/// Habitat backdrops — category webp art with safe fallbacks.
abstract final class WorldBackgrounds {
  static const _categoryBase = 'assets/mimi/categories';
  static const _gameBase = 'assets/mimi/games';

  static String get storefront => interiorWide;

  static String startPlate(String categoryId) => categoryAsset(categoryId);

  static String get interiorWide => '$_categoryBase/animals.webp';

  static String globalHome = interiorWide;
  static String globalAisleGallery = interiorWide;

  static String categoryAsset(String categoryId) =>
      WorldCatalog.categoryIconAsset(categoryId);

  static String? _gameFileName(WorldGameModeId mode) {
    return switch (mode) {
      WorldGameModeId.shoppingList => 'shopping_list',
      WorldGameModeId.findTheProduct => 'find_product',
      WorldGameModeId.memory => 'memory',
      WorldGameModeId.colorMatching => 'color_match',
      WorldGameModeId.countProducts => 'count_objects',
      WorldGameModeId.sizeCompare => 'size_compare',
    };
  }

  static String? classicPlayFileName(PlayMode mode) {
    return switch (mode) {
      PlayMode.explore => 'explore',
      PlayMode.listen => 'listen',
      PlayMode.match => 'match',
      PlayMode.puzzle => 'puzzle',
      PlayMode.color => 'color',
    };
  }

  static String categoryMenuSceneAsset(String categoryId) =>
      categoryAsset(categoryId);

  static String gameAsset({
    required String categoryId,
    required WorldGameModeId gameMode,
  }) {
    final file = _gameFileName(gameMode)!;
    return '$_gameBase/$categoryId/$file.webp';
  }

  static String classicPlayAsset({
    required String categoryId,
    required PlayMode playMode,
  }) {
    final file = classicPlayFileName(playMode)!;
    return '$_gameBase/$categoryId/$file.webp';
  }

  static String signatureGameAsset({
    required String categoryId,
    required String sceneId,
  }) =>
      '$_gameBase/$categoryId/$sceneId.webp';

  static String resolve({
    required MarketBackdropKind kind,
    String? categoryId,
    WorldGameModeId? gameMode,
  }) {
    switch (kind) {
      case MarketBackdropKind.start:
        return categoryId != null && categoryId.isNotEmpty
            ? startPlate(categoryId)
            : interiorWide;
      case MarketBackdropKind.home:
        return globalHome;
      case MarketBackdropKind.aisleGallery:
        return globalAisleGallery;
      case MarketBackdropKind.category:
        if (categoryId != null && categoryId.isNotEmpty) {
          return categoryAsset(categoryId);
        }
        return interiorWide;
      case MarketBackdropKind.gameplay:
        if (categoryId != null && categoryId.isNotEmpty && gameMode != null) {
          return gameAsset(categoryId: categoryId, gameMode: gameMode);
        }
        if (categoryId != null && categoryId.isNotEmpty) {
          return categoryAsset(categoryId);
        }
        return interiorWide;
    }
  }

  static WorldGameModeId? gameModeFromPlayMode(PlayMode playMode) {
    return switch (playMode) {
      PlayMode.match => WorldGameModeId.shoppingList,
      PlayMode.listen => WorldGameModeId.findTheProduct,
      PlayMode.puzzle => WorldGameModeId.memory,
      PlayMode.color => WorldGameModeId.colorMatching,
      PlayMode.explore => WorldGameModeId.shoppingList,
    };
  }

  static Color? categoryTint(String? categoryId) {
    if (categoryId == null || categoryId.isEmpty) {
      return null;
    }
    return WorldCatalog.maybeCategoryById(categoryId)?.themeColor;
  }

  static Alignment focalAlignment(
    MarketBackdropKind kind, {
    WorldGameModeId? gameMode,
  }) {
    return switch (kind) {
      MarketBackdropKind.start => Alignment.center,
      MarketBackdropKind.home => Alignment.center,
      MarketBackdropKind.aisleGallery => const Alignment(0, -0.22),
      MarketBackdropKind.category => const Alignment(0, -0.08),
      MarketBackdropKind.gameplay => const Alignment(0, -0.12),
    };
  }

  static double scrimStrength(
    MarketBackdropKind kind, {
    WorldGameModeId? gameMode,
  }) {
    return switch (kind) {
      MarketBackdropKind.start => 0,
      MarketBackdropKind.home => 0.06,
      MarketBackdropKind.aisleGallery => 0.26,
      MarketBackdropKind.category => 0.3,
      MarketBackdropKind.gameplay => 0.32,
    };
  }

  static bool softensForPlay(MarketBackdropKind kind) {
    return switch (kind) {
      MarketBackdropKind.aisleGallery ||
      MarketBackdropKind.category ||
      MarketBackdropKind.gameplay => true,
      _ => false,
    };
  }

  static double playDesaturate(
    MarketBackdropKind kind, {
    WorldGameModeId? gameMode,
  }) {
    if (!softensForPlay(kind)) {
      return 0;
    }
    return switch (kind) {
      MarketBackdropKind.gameplay => 0.24,
      MarketBackdropKind.category => 0.32,
      MarketBackdropKind.aisleGallery => 0.26,
      _ => 0,
    };
  }

  static double playImageOpacity(
    MarketBackdropKind kind, {
    WorldGameModeId? gameMode,
  }) {
    if (!softensForPlay(kind)) {
      return 1;
    }
    return switch (kind) {
      MarketBackdropKind.gameplay => 0.88,
      MarketBackdropKind.category => 0.82,
      MarketBackdropKind.aisleGallery => 0.86,
      _ => 1,
    };
  }

  static double playPastelVeil(
    MarketBackdropKind kind, {
    WorldGameModeId? gameMode,
  }) {
    if (!softensForPlay(kind)) {
      return 0;
    }
    return switch (kind) {
      MarketBackdropKind.gameplay => 0.2,
      MarketBackdropKind.category => 0.28,
      MarketBackdropKind.aisleGallery => 0.22,
      _ => 0,
    };
  }

  static double playMotionScale(WorldGameModeId? gameMode) => 0.018;

  static double playMotionBaseScale(WorldGameModeId? gameMode) => 1.08;

  static Future<bool> assetExists(String path) async {
    try {
      await rootBundle.load(path);
      return true;
    } catch (_) {
      return false;
    }
  }
}

enum MarketBackdropKind { start, home, aisleGallery, category, gameplay }