import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/theme/app_motion.dart';
import '../../data/catalogs/game_catalog.dart';
import '../../domain/models/play_mode.dart';
import 'home_atmosphere.dart';
import 'world_scene.dart';
import 'world_scene_motifs.dart';

/// Full-screen backdrop stack for a category in a specific play mode.
///
/// Each [PlayMode] gets its own base treatment; [WorldScene] stays tied to the
/// category so every world feels different while the game type stays readable.
class PlayBackdrop extends StatelessWidget {
  const PlayBackdrop({
    super.key,
    required this.categoryId,
    required this.playMode,
    required this.motion,
    this.eventId,
    this.promoCapture = false,
    this.tintOverride,
  });

  final String categoryId;
  final PlayMode playMode;
  final AppMotion motion;
  final String? eventId;
  final bool promoCapture;
  final Color? tintOverride;

  /// Layers for [PlayStage.backdrop].
  static List<Widget> layers({
    required String categoryId,
    required PlayMode playMode,
    required AppMotion motion,
    String? eventId,
    bool promoCapture = false,
    Color? tintOverride,
  }) {
    return [
      PlayBackdrop(
        categoryId: categoryId,
        playMode: playMode,
        motion: motion,
        eventId: eventId,
        promoCapture: promoCapture,
        tintOverride: tintOverride,
      ),
    ];
  }

  Color get _tint =>
      tintOverride ?? GameCatalog.byId(categoryId).themeColor;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: _buildLayers(),
    );
  }

  List<Widget> _buildLayers() {
    final tint = _tint;
    final sceneOpacity = switch (playMode) {
      PlayMode.match => 0.8,
      PlayMode.listen => 0.72,
      PlayMode.color => 0.85,
      PlayMode.puzzle => 0.78,
      PlayMode.explore => 1.0,
    };

    return switch (playMode) {
      PlayMode.explore => [
          WorldBackdrop(tint: tint, playMode: playMode),
          if (!promoCapture)
            WorldScene(
              categoryId: categoryId,
              motion: motion,
              eventId: eventId,
              opacity: sceneOpacity,
            ),
          if (!promoCapture) FloatingSweets(motion: motion),
        ],
      PlayMode.match => [
          WorldBackdrop(tint: tint, playMode: playMode),
          if (!promoCapture)
            CustomPaint(
              painter: _MatchPlaymatPainter(tint: tint),
              size: Size.infinite,
            ),
          if (!promoCapture)
            WorldScene(
              categoryId: categoryId,
              motion: motion,
              opacity: sceneOpacity,
            ),
          if (!promoCapture) FloatingSweets(motion: motion),
        ],
      PlayMode.listen => [
          WorldBackdrop(tint: tint, playMode: playMode),
          if (!promoCapture)
            CustomPaint(
              painter: _ListenStagePainter(tint: tint),
              size: Size.infinite,
            ),
          if (!promoCapture)
            WorldScene(
              categoryId: categoryId,
              motion: motion,
              opacity: sceneOpacity,
            ),
          if (!promoCapture) FloatingSweets(motion: motion),
        ],
      PlayMode.color => [
          WorldBackdrop(tint: tint, playMode: playMode),
          if (!promoCapture)
            CustomPaint(
              painter: _ArtPaperPainter(tint: tint),
              size: Size.infinite,
            ),
          if (!promoCapture)
            WorldScene(
              categoryId: categoryId,
              motion: motion,
              opacity: sceneOpacity,
            ),
        ],
      PlayMode.puzzle => [
          WorldBackdrop(tint: tint, playMode: playMode),
          if (!promoCapture)
            CustomPaint(
              painter: _PuzzleMatPainter(tint: tint),
              size: Size.infinite,
            ),
          if (!promoCapture)
            WorldScene(
              categoryId: categoryId,
              motion: motion,
              opacity: sceneOpacity,
            ),
          if (!promoCapture) FloatingSweets(motion: motion),
        ],
    };
  }
}

/// Soft floor mat under the play area — same storybook sky as other modes.
class _MatchPlaymatPainter extends CustomPainter {
  const _MatchPlaymatPainter({required this.tint});

  final Color tint;

  @override
  void paint(Canvas canvas, Size size) {
    final mat = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        size.width * 0.04,
        size.height * 0.38,
        size.width * 0.92,
        size.height * 0.58,
      ),
      Radius.circular(size.shortestSide * 0.06),
    );
    canvas.drawRRect(
      mat,
      Paint()..color = tint.withValues(alpha: 0.12),
    );
    canvas.drawRRect(
      mat,
      Paint()
        ..color = const Color(0x33FFFCF8)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5,
    );

    final dot = Paint()..color = tint.withValues(alpha: 0.1);
    final rng = math.Random(19);
    for (var i = 0; i < 14; i++) {
      canvas.drawCircle(
        Offset(
          mat.left + rng.nextDouble() * mat.width,
          mat.top + rng.nextDouble() * mat.height,
        ),
        3 + rng.nextDouble() * 4,
        dot,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _MatchPlaymatPainter oldDelegate) =>
      oldDelegate.tint != tint;
}

class _ListenStagePainter extends CustomPainter {
  const _ListenStagePainter({required this.tint});

  final Color tint;

  @override
  void paint(Canvas canvas, Size size) {
    final curtain = Paint()..color = tint.withValues(alpha: 0.18);
    canvas.drawPath(
      Path()
        ..moveTo(0, 0)
        ..lineTo(size.width * 0.18, 0)
        ..lineTo(size.width * 0.06, size.height * 0.42)
        ..lineTo(0, size.height * 0.42)
        ..close(),
      curtain,
    );
    canvas.drawPath(
      Path()
        ..moveTo(size.width, 0)
        ..lineTo(size.width * 0.82, 0)
        ..lineTo(size.width * 0.94, size.height * 0.42)
        ..lineTo(size.width, size.height * 0.42)
        ..close(),
      curtain,
    );
    WorldSceneMotifs.musicStaff(canvas, size);
  }

  @override
  bool shouldRepaint(covariant _ListenStagePainter oldDelegate) =>
      oldDelegate.tint != tint;
}

class _ArtPaperPainter extends CustomPainter {
  const _ArtPaperPainter({required this.tint});

  final Color tint;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Rect.fromLTWH(
        size.width * 0.04,
        size.height * 0.06,
        size.width * 0.92,
        size.height * 0.88,
      ),
      Paint()..color = const Color(0x18FFFCF8),
    );
    final rng = math.Random(31);
    for (var i = 0; i < 12; i++) {
      canvas.drawCircle(
        Offset(rng.nextDouble() * size.width, rng.nextDouble() * size.height),
        6 + rng.nextDouble() * 10,
        Paint()..color = tint.withValues(alpha: 0.06 + rng.nextDouble() * 0.06),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ArtPaperPainter oldDelegate) =>
      oldDelegate.tint != tint;
}

class _PuzzleMatPainter extends CustomPainter {
  const _PuzzleMatPainter({required this.tint});

  final Color tint;

  @override
  void paint(Canvas canvas, Size size) {
    final cell = size.shortestSide * 0.08;
    final paint = Paint()..color = tint.withValues(alpha: 0.07);
    for (var x = 0.0; x < size.width; x += cell) {
      for (var y = size.height * 0.35; y < size.height; y += cell) {
        if (((x / cell).floor() + (y / cell).floor()).isEven) {
          canvas.drawRect(Rect.fromLTWH(x, y, cell, cell), paint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _PuzzleMatPainter oldDelegate) =>
      oldDelegate.tint != tint;
}
