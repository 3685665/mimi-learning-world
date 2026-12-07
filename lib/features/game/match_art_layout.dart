import 'dart:math' as math;

import 'wooden_board.dart';

/// Shared picture sizing for match and listen so art stays the same scale.
abstract final class MatchArtLayout {
  static const gap = 6.0;
  static const labelHeight = 22.0;
  static const rowGap = 12.0;
  static const minArt = 72.0;

  /// Match board: top slots plus bottom draggable pieces.
  static double boardArtSize({
    required double width,
    required double height,
    required int slotCount,
    required int pieceCount,
    required bool labelOnPieces,
    double scale = 1,
    bool promo = false,
  }) {
    final slots = math.max(slotCount, 1);
    final pieces = math.max(pieceCount, 1);
    final shadowMargin = MatchArtMetrics.shadowMargin;

    double forSlotRows(int slotRows) {
      final slotsPerRow = (slots / slotRows).ceil();
      final fromSlotWidth =
          (width - gap * (slotsPerRow + 1)) / slotsPerRow - shadowMargin;
      final fromPieceWidth =
          (width - gap * (pieces + 1)) / pieces - shadowMargin;
      final fromHeight = (height -
              (slotRows - 1) * gap -
              (labelOnPieces ? labelHeight : 0) -
              6) /
          (slotRows + 1) -
          shadowMargin;
      return math.min(
        fromSlotWidth,
        math.min(fromPieceWidth, fromHeight),
      );
    }

    final slotRows = slots >= 4 ? 2 : 1;
    final raw = math.max(
      forSlotRows(1),
      slotRows == 2 ? forSlotRows(2) : 0,
    );
    return math.max(minArt, raw * scale);
  }

  /// Listen quiz: one grid of choices (not match's slot + tray rows).
  static double listenArtSize({
    required double width,
    required double height,
    required int optionCount,
    double scale = 1,
    bool promo = false,
  }) {
    final options = math.max(optionCount, 1);
    final rows = options >= 4 ? 2 : 1;
    final cols = rows == 1 ? options : (options / 2).ceil();
    final shadowMargin = MatchArtMetrics.shadowMargin;

    final fromWidth =
        (width - gap * (cols + 1)) / cols - shadowMargin;
    final labelBand = labelHeight + 4;
    final fromHeight = (height -
            (rows - 1) * gap -
            rows * labelBand -
            8) /
        rows -
        shadowMargin;
    final raw = math.min(fromWidth, fromHeight);
    return math.max(minArt, raw * scale);
  }
}
