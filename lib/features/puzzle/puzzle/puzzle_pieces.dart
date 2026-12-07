import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Which way a jigsaw tab points on one edge of a piece.
///
/// `0` is a flat outer border, `1` sticks out and `-1` bites in. Two pieces
/// that share a seam always carry opposite values, which is what makes them
/// look like they belong together.
typedef EdgeDirections = List<List<int>>;

/// The interlocking seams of one puzzle, generated once per picture.
@immutable
class PuzzleCut {
  const PuzzleCut({
    required this.grid,
    required EdgeDirections horizontal,
    required EdgeDirections vertical,
  }) : _horizontal = horizontal,
       _vertical = vertical;

  /// Pieces per side. The app plays a 3x3, nine piece puzzle.
  final int grid;

  /// Seam between `(row, col)` and `(row, col + 1)`.
  final EdgeDirections _horizontal;

  /// Seam between `(row, col)` and `(row + 1, col)`.
  final EdgeDirections _vertical;

  /// How far a tab reaches past the cell, as a fraction of the cell size.
  static const tabReach = 0.2;

  /// Builds a deterministic set of seams so a picture always cuts the same way.
  factory PuzzleCut.forItem(String itemId, {int grid = 3}) {
    final random = math.Random(itemId.hashCode);
    int direction() => random.nextBool() ? 1 : -1;
    return PuzzleCut(
      grid: grid,
      horizontal: [
        for (var row = 0; row < grid; row++)
          [for (var col = 0; col < grid - 1; col++) direction()],
      ],
      vertical: [
        for (var row = 0; row < grid - 1; row++)
          [for (var col = 0; col < grid; col++) direction()],
      ],
    );
  }

  int topEdge(int row, int col) => row == 0 ? 0 : -_vertical[row - 1][col];

  int bottomEdge(int row, int col) => row == grid - 1 ? 0 : _vertical[row][col];

  int leftEdge(int row, int col) => col == 0 ? 0 : -_horizontal[row][col - 1];

  int rightEdge(int row, int col) =>
      col == grid - 1 ? 0 : _horizontal[row][col];

  /// Outline of one piece, positioned as if the whole board started at the
  /// origin and every cell were [cell] wide.
  Path pathFor(int row, int col, double cell) {
    final left = col * cell;
    final top = row * cell;
    final right = left + cell;
    final bottom = top + cell;

    final path = Path()..moveTo(left, top);
    _edge(path, Offset(left, top), Offset(right, top), topEdge(row, col));
    _edge(path, Offset(right, top), Offset(right, bottom), rightEdge(row, col));
    _edge(
      path,
      Offset(right, bottom),
      Offset(left, bottom),
      bottomEdge(row, col),
    );
    _edge(path, Offset(left, bottom), Offset(left, top), leftEdge(row, col));
    return path..close();
  }

  /// Draws one edge, walking the outline clockwise so a positive [direction]
  /// always bulges away from the middle of the piece.
  static void _edge(Path path, Offset from, Offset to, int direction) {
    if (direction == 0) {
      path.lineTo(to.dx, to.dy);
      return;
    }

    final along = to - from;
    // Rotated a quarter turn so it points out of a clockwise outline.
    final out = Offset(along.dy, -along.dx) * direction.toDouble();
    Offset at(double travel, double reach) =>
        from + along * travel + out * reach;

    final neckStart = at(0.42, 0);
    final knobTop = at(0.5, tabReach);
    final neckEnd = at(0.58, 0);

    path.lineTo(neckStart.dx, neckStart.dy);
    // The control points pull back past the neck, which gives the tab the
    // undercut shoulders of a real jigsaw piece.
    final shoulderIn = at(0.38, 0.06);
    final shoulderInTop = at(0.38, tabReach);
    final shoulderOutTop = at(0.62, tabReach);
    final shoulderOut = at(0.62, 0.06);
    path.cubicTo(
      shoulderIn.dx,
      shoulderIn.dy,
      shoulderInTop.dx,
      shoulderInTop.dy,
      knobTop.dx,
      knobTop.dy,
    );
    path.cubicTo(
      shoulderOutTop.dx,
      shoulderOutTop.dy,
      shoulderOut.dx,
      shoulderOut.dy,
      neckEnd.dx,
      neckEnd.dy,
    );
    path.lineTo(to.dx, to.dy);
  }
}

const _seam = Color(0x552E2733);
const _piecePaper = Color(0xFFFFFFFF);

void _paintPiece(
  Canvas canvas,
  ui.Image image,
  PuzzleCut cut,
  int row,
  int col,
  double cell,
  Offset origin,
) {
  final path = cut.pathFor(row, col, cell).shift(origin);
  final board = Rect.fromLTWH(
    origin.dx,
    origin.dy,
    cell * cut.grid,
    cell * cut.grid,
  );

  canvas.save();
  canvas.clipPath(path);
  canvas.drawRect(board, Paint()..color = _piecePaper);
  canvas.drawImageRect(
    image,
    Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()),
    board,
    Paint()..filterQuality = FilterQuality.medium,
  );
  canvas.restore();

  canvas.drawPath(
    path,
    Paint()
      ..color = _seam
      ..style = PaintingStyle.stroke
      ..strokeWidth = math.max(1, cell * 0.012),
  );
}

/// Draws a single loose piece, centred in a box that leaves room for its tabs.
class PuzzlePiecePainter extends CustomPainter {
  const PuzzlePiecePainter({
    required this.image,
    required this.cut,
    required this.row,
    required this.col,
  });

  final ui.Image image;
  final PuzzleCut cut;
  final int row;
  final int col;

  /// Side of the box a piece of [cell] size needs, tabs included.
  static double boxFor(double cell) => cell * (1 + 2 * PuzzleCut.tabReach);

  @override
  void paint(Canvas canvas, Size size) {
    final cell = size.shortestSide / (1 + 2 * PuzzleCut.tabReach);
    final margin = cell * PuzzleCut.tabReach;
    _paintPiece(
      canvas,
      image,
      cut,
      row,
      col,
      cell,
      Offset(margin - col * cell, margin - row * cell),
    );
  }

  @override
  bool shouldRepaint(covariant PuzzlePiecePainter oldDelegate) {
    return oldDelegate.image != image ||
        oldDelegate.row != row ||
        oldDelegate.col != col ||
        oldDelegate.cut != cut;
  }
}

/// Draws the board: empty sockets, a faint guide, and whatever is solved.
class PuzzleBoardPainter extends CustomPainter {
  const PuzzleBoardPainter({
    required this.image,
    required this.cut,
    required this.placed,
    required this.showGuide,
    required this.highlight,
    this.boardTint = const Color(0xFFB7E3D0),
  });

  final ui.Image image;
  final PuzzleCut cut;
  final Set<int> placed;
  final bool showGuide;

  /// Slot the child is currently hovering a piece over, or null.
  final int? highlight;

  /// Soft wash behind the artwork so empty sockets are not plain white.
  final Color boardTint;

  @override
  void paint(Canvas canvas, Size size) {
    final board = Offset.zero & size;
    canvas.drawRect(
      board,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            boardTint.withValues(alpha: 0.18),
            const Color(0xFFFFF8F2),
            boardTint.withValues(alpha: 0.28),
          ],
        ).createShader(board),
    );

    final cell = size.shortestSide / cut.grid;

    for (var row = 0; row < cut.grid; row++) {
      for (var col = 0; col < cut.grid; col++) {
        final index = row * cut.grid + col;
        if (placed.contains(index)) {
          continue;
        }
        final path = cut.pathFor(row, col, cell);
        canvas.drawPath(path, Paint()..color = boardTint.withValues(alpha: 0.14));
        if (showGuide) {
          canvas.save();
          canvas.clipPath(path);
          final guideBoard = Rect.fromLTWH(0, 0, cell * cut.grid, cell * cut.grid);
          canvas.drawRect(guideBoard, Paint()..color = _piecePaper);
          canvas.drawImageRect(
            image,
            Rect.fromLTWH(
              0,
              0,
              image.width.toDouble(),
              image.height.toDouble(),
            ),
            guideBoard,
            Paint()..filterQuality = FilterQuality.medium,
          );
          canvas.drawRect(
            board,
            Paint()..color = boardTint.withValues(alpha: 0.42),
          );
          canvas.restore();
        }
        canvas.drawPath(
          path,
          Paint()
            ..color = index == highlight
                ? const Color(0xAA2FA37C)
                : const Color(0x662E2733)
            ..style = PaintingStyle.stroke
            ..strokeWidth = index == highlight ? 3 : 1.4,
        );
      }
    }

    // Solved pieces go on afterwards so their tabs overlap the empty sockets
    // rather than being cut off by them.
    for (final index in placed) {
      _paintPiece(
        canvas,
        image,
        cut,
        index ~/ cut.grid,
        index % cut.grid,
        cell,
        Offset.zero,
      );
    }
  }

  @override
  bool shouldRepaint(covariant PuzzleBoardPainter oldDelegate) {
    return oldDelegate.image != image ||
        oldDelegate.cut != cut ||
        oldDelegate.showGuide != showGuide ||
        oldDelegate.highlight != highlight ||
        oldDelegate.boardTint != boardTint ||
        !setEquals(oldDelegate.placed, placed);
  }
}
