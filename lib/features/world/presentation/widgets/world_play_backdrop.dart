import 'package:flutter/material.dart';

import '../../../../core/theme/app_motion.dart';
import '../../../../domain/models/play_mode.dart';
import '../../../clothes_catalog/data/clothes_category_ids.dart';
import '../../data/world_backgrounds.dart';
import '../../domain/models/world_game_mode.dart';
import 'market_scene_backdrop.dart';

/// Backdrop stack for supermarket [PlayStage] screens.
class WorldPlayBackdrop extends StatelessWidget {
  const WorldPlayBackdrop({
    super.key,
    required this.categoryId,
    required this.playMode,
    required this.motion,
    this.gameMode,
  });

  final String categoryId;
  final PlayMode playMode;
  final AppMotion motion;
  final WorldGameModeId? gameMode;

  static List<Widget> layers({
    required String categoryId,
    required PlayMode playMode,
    required AppMotion motion,
    WorldGameModeId? gameMode,
  }) {
    return [
      WorldPlayBackdrop(
        categoryId: categoryId,
        playMode: playMode,
        motion: motion,
        gameMode: gameMode,
      ),
    ];
  }

  /// Market mini-game id from an explicit override or [PlayMode] (classic shelf).
  static WorldGameModeId? resolveGameMode({
    required PlayMode playMode,
    WorldGameModeId? gameMode,
  }) {
    return gameMode ?? WorldBackgrounds.gameModeFromPlayMode(playMode);
  }

  static MarketBackdropKind kindFor({
    required String categoryId,
    required PlayMode playMode,
    WorldGameModeId? gameMode,
  }) {
    final hasAisle = categoryId.isNotEmpty;
    if (hasAisle) {
      if (resolveGameMode(playMode: playMode, gameMode: gameMode) != null) {
        return MarketBackdropKind.gameplay;
      }
      return MarketBackdropKind.category;
    }
    return switch (playMode) {
      PlayMode.explore => MarketBackdropKind.aisleGallery,
      _ => MarketBackdropKind.aisleGallery,
    };
  }

  WorldGameModeId? get _resolvedGameMode =>
      resolveGameMode(playMode: playMode, gameMode: gameMode);

  String? _primaryAssetPath(MarketBackdropKind kind) {
    final cat = ClothesCategoryIds.normalize(categoryId);
    if (cat.isEmpty) {
      return null;
    }
    if (kind == MarketBackdropKind.gameplay) {
      final explicitMode = gameMode;
      if (explicitMode != null) {
        return WorldBackgrounds.gameAsset(
          categoryId: cat,
          gameMode: explicitMode,
        );
      }
      if (WorldBackgrounds.classicPlayFileName(playMode) != null) {
        return WorldBackgrounds.classicPlayAsset(
          categoryId: cat,
          playMode: playMode,
        );
      }
      final gm = _resolvedGameMode;
      if (gm != null) {
        return WorldBackgrounds.gameAsset(categoryId: cat, gameMode: gm);
      }
    }
    if (kind == MarketBackdropKind.category) {
      return WorldBackgrounds.categoryAsset(cat);
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final kind = kindFor(
      categoryId: categoryId,
      playMode: playMode,
      gameMode: gameMode,
    );
    final cat = categoryId.isEmpty
        ? null
        : ClothesCategoryIds.normalize(categoryId);
    return MarketSceneBackdrop(
      kind: kind,
      motion: motion,
      categoryId: cat,
      gameMode: _resolvedGameMode,
      assetPath: _primaryAssetPath(kind),
    );
  }
}
