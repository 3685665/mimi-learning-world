import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimens.dart';
import '../../core/theme/app_motion.dart';
import '../../core/theme/play_typography.dart';
import 'home_atmosphere.dart';

/// The one illustrated button used for every menu choice: aisles on the home
/// screen, activities on the aisle shelf, stickers in the album.
///
/// A big picture on a softly tinted plate with a short word underneath. The
/// whole plate is the tap target, so a child who aims at the picture, the
/// edge, or the word all land the same tap.
class PlayCard extends StatelessWidget {
  const PlayCard({
    super.key,
    required this.label,
    required this.tint,
    required this.art,
    required this.motion,
    required this.onTap,
    this.index = 0,
    this.semanticsKey,
    this.badge,
    this.footer,
    this.dimmed = false,
    this.highlighted = false,
    this.showLabel = true,
  });

  final String label;
  final Color tint;

  /// Builds the picture at the side length the card has decided on.
  final Widget Function(double size) art;
  final AppMotion motion;
  final VoidCallback onTap;

  /// Staggers the entrance a little so a grid does not pop in as one block.
  final int index;
  final Key? semanticsKey;

  /// Small marker in the top-start corner (lock, key, "new").
  final Widget? badge;

  /// Thin row under the label, e.g. stars earned.
  final Widget? footer;

  /// Locked or unavailable: still visible, visibly asleep.
  final bool dimmed;

  /// Suggested / last played: a warmer border and a soft glow.
  final bool highlighted;
  final bool showLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      key: semanticsKey,
      button: true,
      label: label,
      child: SweetPopIn(
        motion: motion,
        delay: Duration(milliseconds: 40 * (index % 12)),
        beginScale: 0.9,
        child: SweetTap(
          motion: motion,
          depth: 0.08,
          onTap: onTap,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final w = constraints.maxWidth;
              final h = constraints.maxHeight;
              final compact = h < 150;
              final labelBand = showLabel
                  ? (compact ? 26.0 : 32.0) *
                        MediaQuery.textScalerOf(context).scale(1).clamp(1, 1.3)
                  : 0.0;
              final footerBand = footer == null ? 0.0 : (compact ? 14.0 : 18.0);
              final pad = compact ? 6.0 : 10.0;
              final artSide = math.max(
                24.0,
                math.min(w - pad * 2, h - labelBand - footerBand - pad * 2),
              );
              final radius = (math.min(w, h) * 0.18).clamp(16.0, 30.0);

              return AnimatedOpacity(
                duration: const Duration(milliseconds: 240),
                opacity: dimmed ? 0.5 : 1,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(radius),
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Color.lerp(tint, Colors.white, 0.62)!,
                              const Color(0xFFFFFCF8),
                            ],
                          ),
                          border: Border.all(
                            color: highlighted
                                ? Color.lerp(tint, AppColors.ink, 0.1)!
                                : Colors.white.withValues(alpha: 0.92),
                            width: highlighted ? 3 : 2.2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.ink.withValues(alpha: 0.10),
                              blurRadius: 14,
                              offset: const Offset(0, 6),
                            ),
                            BoxShadow(
                              color: tint.withValues(
                                alpha: highlighted ? 0.55 : 0.28,
                              ),
                              blurRadius: highlighted ? 22 : 10,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned.fill(
                      child: Padding(
                        padding: EdgeInsets.all(pad),
                        child: Column(
                          children: [
                            Expanded(
                              child: Center(
                                child: SizedBox(
                                  width: artSide,
                                  height: artSide,
                                  child: art(artSide),
                                ),
                              ),
                            ),
                            if (showLabel)
                              SizedBox(
                                height: labelBand,
                                child: _LabelPill(
                                  label: label,
                                  tint: tint,
                                  compact: compact,
                                ),
                              ),
                            if (footer != null)
                              SizedBox(
                                height: footerBand,
                                child: Center(child: footer),
                              ),
                          ],
                        ),
                      ),
                    ),
                    if (badge != null)
                      PositionedDirectional(start: -4, top: -4, child: badge!),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _LabelPill extends StatelessWidget {
  const _LabelPill({
    required this.label,
    required this.tint,
    required this.compact,
  });

  final String label;
  final Color tint;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final style = compact
        ? context.playType.navTabCompact.copyWith(shadows: const [])
        : context.playType.itemLabel.copyWith(shadows: const []);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: tint.withValues(alpha: 0.42),
        borderRadius: BorderRadius.circular(AppDimens.radiusPill),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: compact ? 8 : 12),
        child: Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              label,
              maxLines: 1,
              textAlign: TextAlign.center,
              style: style,
            ),
          ),
        ),
      ),
    );
  }
}

/// Earned stars under an aisle card: three slots, filled left to right.
class StarRow extends StatelessWidget {
  const StarRow({
    super.key,
    required this.filled,
    this.total = 3,
    this.size = 14,
  });

  final int filled;
  final int total;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < total; i++)
          Icon(
            Icons.star_rounded,
            size: size,
            color: i < filled ? AppColors.star : AppColors.starEmpty,
          ),
      ],
    );
  }
}

/// Round corner marker on a [PlayCard]; the glyph says why the card sleeps.
class CardBadge extends StatelessWidget {
  const CardBadge({
    super.key,
    required this.icon,
    required this.color,
    this.background = Colors.white,
    this.size = 30,
  });

  final IconData icon;
  final Color color;
  final Color background;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: background,
        shape: BoxShape.circle,
        boxShadow: const [
          BoxShadow(
            color: Color(0x26000000),
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Icon(icon, size: size * 0.6, color: color),
    );
  }
}

/// Picks the column count that gives [count] equal square-ish cards the
/// largest side inside [width] × [height], without any scrolling.
///
/// Returns (columns, rows, cardWidth, cardHeight).
({int columns, int rows, double cardWidth, double cardHeight}) fitCardGrid({
  required int count,
  required double width,
  required double height,
  required double gap,
  double aspect = 1.0,
  int minColumns = 1,
  int maxColumns = 8,
}) {
  var best = (columns: 1, rows: count, cardWidth: 0.0, cardHeight: 0.0);
  var bestSide = -1.0;
  final upper = math.min(maxColumns, math.max(1, count));
  for (var cols = math.max(1, minColumns); cols <= upper; cols++) {
    final rows = (count / cols).ceil();
    final cardW = (width - gap * (cols - 1)) / cols;
    final cardH = (height - gap * (rows - 1)) / rows;
    // The usable side is limited by whichever axis is tighter once the
    // aspect ratio is honoured.
    final side = math.min(cardW, cardH * aspect);
    if (side > bestSide) {
      bestSide = side;
      final w = side;
      final h = side / aspect;
      best = (columns: cols, rows: rows, cardWidth: w, cardHeight: h);
    }
  }
  return best;
}
