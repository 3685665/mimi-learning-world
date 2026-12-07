import 'package:flutter/material.dart';

import '../../shared/layout/plate_layout.dart';
import '../world/data/world_backgrounds.dart';

/// Start plate: home-world watercolor cast (1024×576) + START pill overlay.
abstract final class HomeStartCover {
  static const artWidth = 1024.0;
  static const artHeight = 576.0;

  /// Full mise-en-scène: Mimi and cozy home watercolor (single JPEG).
  static const cast = WorldBackgrounds.startCast;

  /// Meadow gate — Hayvanlar Alemi–style start plate.
  static const meadow = WorldBackgrounds.startMeadow;

  static const startPill = 'assets/clothes/images/ui/start_button.webp';

  /// Bottom-center grass on [cast] for the START pill.
  static const buttonSpot = Rect.fromLTRB(
    319 / artWidth,
    478 / artHeight,
    706 / artWidth,
    568 / artHeight,
  );

  /// Center grass — [MimiBunny] from `assets/images/ui/mimi/idle_*.png`.
  static const mimiSpot = Rect.fromLTRB(
    318 / artWidth,
    118 / artHeight,
    706 / artWidth,
    468 / artHeight,
  );

  static const _coverAlignment = Alignment(0.5, 0.5);

  static StartPlateLayout plateLayout(Size screen) {
    final resolved = PlateLayoutMath.resolve(
      screen,
      artWidth,
      artHeight,
      portraitCoverAlignment: _coverAlignment,
      anchor: buttonSpot,
    );
    return StartPlateLayout(
      rect: resolved.origin & resolved.canvas,
      scale: resolved.scale,
      letterboxed: resolved.letterboxed,
    );
  }

  static Rect mapPlateRect(Size screen, Rect frac) {
    final layout = plateLayout(screen);
    return PlateLayoutMath.mapFraction(
      (
        origin: layout.rect.topLeft,
        canvas: layout.rect.size,
        scale: layout.scale,
      ),
      frac,
    );
  }
}

class StartPlateLayout {
  const StartPlateLayout({
    required this.rect,
    required this.scale,
    this.letterboxed = false,
  });

  final Rect rect;
  final double scale;
  final bool letterboxed;
}
