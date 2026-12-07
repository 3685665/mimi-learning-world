import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Shared fills, borders, and elevations for play surfaces across the app.
abstract final class AppSurfaces {
  /// Frosted circle behind back / home / stage header buttons.
  static const frostedBlush = Color(0xCCFFF0F5);

  /// Mat gradient center on picture frames (explore, colour, puzzle).
  static const pictureMat = Color(0xFFFFF8F2);

  /// Inner well behind artwork inside a frame.
  static const pictureWell = Color(0xFFFFFDFA);

  /// Soft ink border on picture frames.
  static const pictureBorder = Color(0x442E2733);

  /// Wooden sign accents on checkout and market signage.
  static const woodLight = Color(0xFFC9956A);
  static const woodDeep = Color(0xFF9A6844);
  static const woodSignCream = Color(0xFFFFF9ED);

  /// Intro video letterbox while the clip loads.
  static const openingLetterbox = Color(0xFFF7E8D8);

  static List<BoxShadow> softLift(Color tint, {double strength = 1}) {
    return [
      BoxShadow(
        color: AppColors.ink.withValues(alpha: 0.08 * strength),
        blurRadius: 14,
        offset: const Offset(0, 5),
      ),
      BoxShadow(
        color: tint.withValues(alpha: 0.12 * strength),
        blurRadius: 8,
        offset: const Offset(0, 2),
      ),
    ];
  }

  /// Cream card used on receipts, registers, and market panels.
  static BoxDecoration playCard({
    required Color tint,
    double radius = 22,
    Color fill = AppColors.white,
    double borderWidth = 2.5,
  }) {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(radius),
      color: fill.withValues(alpha: 0.97),
      border: Border.all(
        color: Colors.white.withValues(alpha: 0.88),
        width: borderWidth,
      ),
      boxShadow: softLift(tint),
    );
  }

  /// Outer mat around a square play picture.
  static BoxDecoration pictureFrame({
    required Color tint,
    required double outerRadius,
    double borderWidth = 1.5,
  }) {
    return BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          tint.withValues(alpha: 0.28),
          pictureMat,
          tint.withValues(alpha: 0.18),
        ],
      ),
      borderRadius: BorderRadius.circular(outerRadius),
      border: Border.all(color: pictureBorder, width: borderWidth),
      boxShadow: [
        BoxShadow(
          color: tint.withValues(alpha: 0.22),
          blurRadius: 18,
          offset: const Offset(0, 6),
        ),
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.09),
          blurRadius: 10,
          offset: const Offset(0, 3),
        ),
      ],
    );
  }

  /// Primary kid CTA — candy pill with depth.
  static BoxDecoration candyButton({
    required Color accent,
    bool filled = true,
  }) {
    if (!filled) {
      return BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        color: AppColors.card.withValues(alpha: 0.72),
        border: Border.all(
          color: accent.withValues(alpha: 0.45),
          width: 2,
        ),
      );
    }
    return BoxDecoration(
      borderRadius: BorderRadius.circular(28),
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color.lerp(accent, Colors.white, 0.35)!,
          accent,
          Color.lerp(accent, AppColors.ink, 0.08)!,
        ],
      ),
      border: Border.all(
        color: Colors.white.withValues(alpha: 0.72),
        width: 2.5,
      ),
      boxShadow: [
        BoxShadow(
          color: accent.withValues(alpha: 0.42),
          blurRadius: 14,
          offset: const Offset(0, 5),
        ),
        BoxShadow(
          color: AppColors.ink.withValues(alpha: 0.08),
          blurRadius: 6,
          offset: const Offset(0, 2),
        ),
      ],
    );
  }
}
