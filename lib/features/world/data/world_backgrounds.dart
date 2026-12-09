import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

import '../../../domain/models/play_mode.dart';
import '../domain/models/world_game_mode.dart';
import 'world_catalog.dart';

/// Themed watercolor plates — synced from sibling Mimi games (see tool/sync_mimi_backgrounds.py).
abstract final class WorldBackgrounds {
  static const _prefix = 'assets/mimi/backgrounds';

  static const storefront = '$_prefix/global/storefront.jpg';
  static const startMeadow = '$_prefix/global/start_meadow.jpg';
  static const startCast = '$_prefix/global/start_cast.jpg';
  static const interiorWide = '$_prefix/global/interior_wide.jpg';
  static const globalMenuPlate = '$_prefix/global/menu_home.jpg';
  static const globalCalmMenu = '$_prefix/global/menu_calm.jpg';

  static String globalHome = '$_prefix/global/home.jpg';
  static String globalAisleGallery = '$_prefix/global/aisle_gallery.jpg';

  static String categoryAsset(String categoryId) =>
      '$_prefix/categories/$categoryId.jpg';

  static String? _gameFileName(WorldGameModeId mode) {
    return switch (mode) {
      WorldGameModeId.shoppingList => 'shoppingList',
      WorldGameModeId.findTheProduct => 'findTheProduct',
      WorldGameModeId.memory => 'memory',
      WorldGameModeId.colorMatching => 'colorMatching',
      WorldGameModeId.countProducts => 'countProducts',
      WorldGameModeId.sizeCompare => 'sizeCompare',
    };
  }

  static String? classicPlayFileName(PlayMode mode) {
    return switch (mode) {
      PlayMode.explore => 'explore',
      PlayMode.listen => 'listen',
      PlayMode.match => 'match',
      PlayMode.puzzle => 'puzzle',
      PlayMode.color => 'paint',
    };
  }

  static String categoryMenuSceneAsset(String categoryId) =>
      '$_prefix/menu_scenes/$categoryId.webp';

  static String gameAsset({
    required String categoryId,
    required WorldGameModeId gameMode,
  }) {
    final file = _gameFileName(gameMode)!;
    return '$_prefix/games/$categoryId/$file.jpg';
  }

  static String classicPlayAsset({
    required String categoryId,
    required PlayMode playMode,
  }) {
    final file = classicPlayFileName(playMode)!;
    return '$_prefix/games/$categoryId/$file.jpg';
  }

  static String signatureGameAsset({
    required String categoryId,
    required String sceneId,
  }) =>
      '$_prefix/games/$categoryId/$sceneId.jpg';

  static String resolve({
    required MarketBackdropKind kind,
    String? categoryId,
    WorldGameModeId? gameMode,
  }) {
    switch (kind) {
      case MarketBackdropKind.start:
        return startCast;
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
      MarketBackdropKind.category ||
      MarketBackdropKind.gameplay =>
        0.3,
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
      MarketBackdropKind.category ||
      MarketBackdropKind.gameplay =>
        0.32,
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
      MarketBackdropKind.category ||
      MarketBackdropKind.gameplay =>
        0.82,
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
      MarketBackdropKind.category ||
      MarketBackdropKind.gameplay =>
        0.28,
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