import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../shared/widgets/item_illustration.dart';

abstract final class WoodenColors {
  static const grooveDeep = Color(0xFF3E2D1E);
  static const slotSilhouette = Color(0xFF4A4038);
  static const highlight = Color(0xFFE6C25A);
}

/// Padding around art so drop shadows fit without shifting the layout grid.
abstract final class MatchArtMetrics {
  static const shadowMargin = 10.0;

  static double cellExtent(double artSize) => artSize + shadowMargin;
}

/// Free-floating item art with a soft drop shadow (no box frame).
class MatchFloatingArt extends StatelessWidget {
  const MatchFloatingArt({
    super.key,
    required this.itemId,
    required this.size,
    this.lifted = false,
    this.selected = false,
  });

  final String itemId;
  final double size;
  final bool lifted;
  final bool selected;

  static const shadowMargin = MatchArtMetrics.shadowMargin;

  @override
  Widget build(BuildContext context) {
    final blur = lifted ? 10.0 : selected ? 8.0 : 6.0;
    final dropY = lifted ? 7.0 : selected ? 5.0 : 4.0;
    final shadowAlpha = lifted ? 0.42 : selected ? 0.38 : 0.34;
    final cell = MatchArtMetrics.cellExtent(size);

    return SizedBox(
      width: cell,
      height: cell,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          Transform.translate(
            offset: Offset(0, dropY),
            child: ImageFiltered(
              imageFilter: ui.ImageFilter.blur(
                sigmaX: blur,
                sigmaY: blur,
              ),
              child: ColorFiltered(
                colorFilter: ColorFilter.mode(
                  WoodenColors.grooveDeep.withValues(alpha: shadowAlpha),
                  BlendMode.srcIn,
                ),
                child: ItemIllustration(itemId: itemId, size: size),
              ),
            ),
          ),
          ItemIllustration(itemId: itemId, size: size),
        ],
      ),
    );
  }
}

/// Carved slot: same asset as a dark inset silhouette, no rectangular well.
class MatchSlotTarget extends StatelessWidget {
  const MatchSlotTarget({
    super.key,
    required this.itemId,
    required this.size,
    required this.highlight,
    this.silhouette = true,
  });

  final String itemId;
  final double size;
  final bool highlight;
  final bool silhouette;

  @override
  Widget build(BuildContext context) {
    final art = size * 0.96;
    final cell = MatchArtMetrics.cellExtent(size);

    return SizedBox(
      width: cell,
      height: cell,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          Transform.translate(
            offset: const Offset(0, 2),
            child: ImageFiltered(
              imageFilter: ui.ImageFilter.blur(sigmaX: 5, sigmaY: 5),
              child: ColorFiltered(
                colorFilter: ColorFilter.mode(
                  Colors.black.withValues(alpha: 0.28),
                  BlendMode.srcIn,
                ),
                child: ItemIllustration(itemId: itemId, size: art),
              ),
            ),
          ),
          ColorFiltered(
            colorFilter: ColorFilter.mode(
              WoodenColors.slotSilhouette.withValues(alpha: 0.88),
              BlendMode.modulate,
            ),
            child: ItemIllustration(
              itemId: itemId,
              size: art,
              outlined: silhouette,
              shadowed: !silhouette,
            ),
          ),
          if (highlight)
            IgnorePointer(
              child: ItemIllustration(
                itemId: itemId,
                size: art * 1.02,
                outlined: true,
              ),
            ),
        ],
      ),
    );
  }
}
