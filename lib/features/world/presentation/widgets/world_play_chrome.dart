import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/accessibility/settings_scope.dart';
import '../../../../core/theme/app_motion.dart';
import '../../../../domain/models/play_mode.dart';
import '../../../../features/game/play_toys.dart';
import '../../../../features/game/wooden_board.dart';
import '../../../../shared/services/victory_flow.dart';
import '../../../../shared/widgets/play_stage.dart';
import '../../domain/models/world_game_mode.dart';
import '../../l10n/world_copy.dart';
import 'world_play_backdrop.dart';

/// Shared stage chrome so market mini-games match explore / match / quiz.
abstract final class WorldPlayChrome {
  static const picturePadding = EdgeInsets.fromLTRB(4, 0, 4, 24);

  /// Legacy cap reference; shelf art is sized from the grid, not this constant.
  static const shelfArtSize = 112.0;
  static const shelfGridAspectRatio = 0.68;

  /// Overlaid target hint on [FindProductScreen] (picture + label).
  static const findProductFooterReserve = 88.0;

  /// Overlaid color choices on the Colors quiz (prompt + swatches).
  static const colorMatchingFooterReserve = 156.0;

  static const _pictureFirstShelfColumns = 3;

  /// Bul / Renk eşle: fill each grid cell with art up to panel size.
  static FindProductShelfLayout findProductShelfLayout({
    required double width,
    required double height,
    required int itemCount,
    double footerReserve = findProductFooterReserve,
  }) {
    const cols = _pictureFirstShelfColumns;
    const gridPadH = 12.0;
    const gridPadV = 16.0;
    const spacing = 10.0;
    const tilePadV = 8.0;
    const shadow = MatchArtMetrics.shadowMargin;
    const shadowBleed = 4.0;
    const minArt = 56.0;

    final count = itemCount.clamp(1, 99);
    final rows = (count / cols).ceil();

    final usableW = (width - gridPadH).clamp(48.0, width);
    final usableH =
        (height - footerReserve - gridPadV).clamp(64.0, height);

    final cellW = (usableW - spacing * (cols - 1)) / cols;
    final cellH = (usableH - spacing * (rows - 1)) / rows;

    final art = math.max(
      minArt,
      math.min(
        cellW - shadow - shadowBleed,
        cellH - tilePadV - shadow - shadowBleed,
      ),
    );

    final tileHeight = MatchArtMetrics.cellExtent(art) + tilePadV;
    final aspectRatio = cellW / tileHeight;
    final hintArt = math.max(72.0, art * 0.85);

    return FindProductShelfLayout(
      artSize: art,
      aspectRatio: aspectRatio,
      hintArtSize: hintArt,
    );
  }

  /// Shopping list shelf beside the «Get these» column.
  ///
  /// Picks the column count (2 for tiny rounds, otherwise 3–5) that gives the
  /// product pictures the largest side inside the space, so a phone gets two
  /// wide rows instead of three cramped ones.
  static ShoppingListShelfLayout shoppingListShelfLayout({
    required double stageWidth,
    required double stageHeight,
    required int itemCount,
    double listPanelWidth = 0,
    double footerReserve = 0,
    double verticalInset = 0,
  }) {
    const gridPadH = 8.0;
    const gridPadV = 8.0;
    const spacing = 10.0;
    const tilePadV = 12.0;
    const shadow = MatchArtMetrics.shadowMargin;
    const shadowBleed = 6.0;
    const minArt = 58.0;

    final count = itemCount.clamp(1, 99);
    final shelfWidth =
        (stageWidth - listPanelWidth - gridPadH).clamp(120.0, stageWidth);
    final usableH = (stageHeight - footerReserve - verticalInset - gridPadV)
        .clamp(80.0, stageHeight);

    final candidates = count <= 4 ? const [2] : const [3, 4, 5];
    var columns = candidates.first;
    var bestArt = -1.0;
    var cellW = 0.0;
    var rows = 1;
    for (final cols in candidates) {
      final r = (count / cols).ceil();
      final w = (shelfWidth - spacing * (cols - 1)) / cols;
      final h = (usableH - spacing * (r - 1)) / r;
      final art = math.min(
        w - shadow - shadowBleed,
        h - tilePadV - shadow - shadowBleed,
      );
      if (art > bestArt) {
        bestArt = art;
        columns = cols;
        cellW = w;
        rows = r;
      }
    }

    final art = math.max(minArt, bestArt);
    final tileHeight = MatchArtMetrics.cellExtent(art) + tilePadV;
    final aspectRatio = cellW / tileHeight;
    final gridWidth = cellW * columns + spacing * (columns - 1);
    final gridHeight = tileHeight * rows + spacing * (rows - 1);

    return ShoppingListShelfLayout(
      artSize: art,
      aspectRatio: aspectRatio,
      crossAxisCount: columns,
      gridWidth: gridWidth,
      gridHeight: gridHeight,
    );
  }

  /// Space for the overlaid number picker at the bottom of [CountProductsScreen].
  static const countFooterReserve = 118.0;

  /// Count game: fill the stage with repeated product art (2–5 copies per round).
  ///
  /// Uses [MatchArtMetrics.cellExtent] so floating shadows do not spill past the grid.
  static double countDisplayArtSize({
    required double width,
    required double height,
    required int displayCount,
    double footerReserve = countFooterReserve,
  }) {
    final n = displayCount.clamp(1, 99);
    const gap = 10.0;
    const minArt = 56.0;
    const shadow = MatchArtMetrics.shadowMargin;
    const edgeSlack = 6.0;
    final usableHeight = (height - footerReserve - edgeSlack).clamp(48.0, height);

    final rows = n <= 4 ? 1 : 2;
    final cols = rows == 1 ? n : (n / 2).ceil();

    final cellFromWidth = (width - edgeSlack * 2 - gap * (cols - 1)) / cols;
    final cellFromHeight =
        (usableHeight - gap * (rows - 1)) / rows;
    final cell = math.min(cellFromWidth, cellFromHeight);
    final art = cell - shadow;
    return math.max(minArt, art);
  }

  static List<Widget> backdrop(
    BuildContext context,
    String categoryId, {
    PlayMode playMode = PlayMode.match,
    WorldGameModeId? gameMode,
  }) {
    final motion = AppMotion.fromSettings(SettingsScope.of(context).settings);
    return WorldPlayBackdrop.layers(
      categoryId: categoryId,
      playMode: playMode,
      motion: motion,
      gameMode: gameMode,
    );
  }

  /// Leaves the game for the aisle's shelves.
  static Widget homeLeading(BuildContext context) => const StageBackButton();

  /// One step back inside the market flow (hub → aisles → games).
  static Widget backLeading(BuildContext context) {
    return StageButton(
      tooltip: WorldCopy.of(context, 'world_back'),
      icon: Icons.arrow_back_rounded,
      onPressed: () => Navigator.of(context).maybePop(),
    );
  }

  /// Hub screens use the wide interior; no single-aisle overlay.
  static String get hubBackdropCategory => '';

  /// Same win moment as match / puzzle — praise, Lottie, then the next round.
  static Future<void> celebrateRoundAndAdvance(
    BuildContext context, {
    required AppMotion motion,
    required VoidCallback onAdvance,
  }) {
    return VictoryFlow.celebrateAndContinue(
      context: context,
      motion: motion,
      onContinue: () async {
        onAdvance();
      },
    );
  }

  static List<Widget> nextRoundFooter(
    BuildContext context, {
    required bool visible,
    required VoidCallback onNext,
  }) {
    if (!visible) {
      return const [];
    }
    return [
      CandyActionButton(
        label: WorldCopy.of(context, 'world_great_job'),
        onPressed: onNext,
      ),
    ];
  }
}

/// Layout numbers for the find-it shelf grid (computed from panel size).
class FindProductShelfLayout {
  const FindProductShelfLayout({
    required this.artSize,
    required this.aspectRatio,
    required this.hintArtSize,
  });

  final double artSize;
  final double aspectRatio;
  final double hintArtSize;
}

class ShoppingListShelfLayout {
  const ShoppingListShelfLayout({
    required this.artSize,
    required this.aspectRatio,
    required this.crossAxisCount,
    required this.gridWidth,
    required this.gridHeight,
  });

  final double artSize;
  final double aspectRatio;
  final int crossAxisCount;
  final double gridWidth;
  final double gridHeight;
}
