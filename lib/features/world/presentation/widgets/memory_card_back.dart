import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../game/wooden_board.dart';
import '../../domain/models/world_product.dart';
import 'product_art.dart';

/// Face-down back or face-up product — soft candy-card look for memory.
class MemoryPlayCard extends StatelessWidget {
  /// Single-card watercolor back (golden star), generated for in-game memory.
  static const cardBackAsset =
      'assets/clothes/images/ui/memory_card_back.jpg';

  const MemoryPlayCard({
    super.key,
    required this.extent,
    required this.tint,
    required this.faceUp,
    this.product,
    this.matched = false,
  });

  final double extent;
  final Color tint;
  final bool faceUp;
  final WorldProduct? product;
  final bool matched;

  /// Product art size that fits inside [extent] including floating shadow room.
  static double artSizeForExtent(double extent) {
    const inset = 8.0;
    return math.max(48.0, extent - MatchArtMetrics.shadowMargin - inset);
  }

  Widget _faceDownBack(double radius) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: SizedBox(
        width: extent,
        height: extent,
        child: Image.asset(
          cardBackAsset,
          width: extent,
          height: extent,
          fit: BoxFit.cover,
          alignment: Alignment.center,
          filterQuality: FilterQuality.high,
          errorBuilder: (_, _, _) => CustomPaint(
            painter: _MemoryCardBackPainter(tint: tint),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final radius = (extent * 0.24).clamp(16.0, 34.0);
    final art = artSizeForExtent(extent);
    final innerRadius = (radius - 4).clamp(12.0, 28.0);

    if (!faceUp) {
      final back = SizedBox(
        width: extent,
        height: extent,
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius),
            boxShadow: [
              BoxShadow(
                color: tint.withValues(alpha: 0.2),
                blurRadius: 11,
                offset: const Offset(0, 5),
              ),
              BoxShadow(
                color: AppColors.blush.withValues(alpha: 0.16),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: _faceDownBack(radius),
        ),
      );
      return AnimatedScale(
        scale: 1,
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOutBack,
        child: back,
      );
    }

    final borderColor = matched
        ? AppColors.mint.withValues(alpha: 0.9)
        : tint.withValues(alpha: 0.62);

    final card = SizedBox(
      width: extent,
      height: extent,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius),
          boxShadow: [
            BoxShadow(
              color: tint.withValues(alpha: matched ? 0.28 : 0.2),
              blurRadius: matched ? 14 : 11,
              offset: Offset(0, matched ? 6 : 5),
            ),
            BoxShadow(
              color: AppColors.blush.withValues(alpha: 0.16),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(3),
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(radius - 2),
              border: Border.all(color: Colors.white.withValues(alpha: 0.92), width: 3),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.white,
                  Color.lerp(AppColors.cream, tint, 0.35)!,
                ],
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(innerRadius),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        center: const Alignment(0, -0.35),
                        radius: 1.1,
                        colors: [
                          Colors.white.withValues(alpha: 0.95),
                          tint.withValues(alpha: 0.08),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(extent * 0.04),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(innerRadius * 0.85),
                        color: Colors.white.withValues(alpha: 0.72),
                        border: Border.all(
                          color: borderColor.withValues(alpha: 0.35),
                          width: 2,
                        ),
                      ),
                      child: Center(
                        child: product != null
                            ? ProductArt(
                                product: product!,
                                tint: tint,
                                size: art,
                                lifted: true,
                              )
                            : const SizedBox.shrink(),
                      ),
                    ),
                  ),
                  if (matched)
                    Positioned(
                      top: extent * 0.06,
                      right: extent * 0.06,
                      child: _CornerSticker(
                        icon: Icons.favorite_rounded,
                        color: AppColors.blush,
                        size: extent * 0.16,
                      ),
                    ),
                  if (matched)
                    Positioned(
                      top: extent * 0.06,
                      left: extent * 0.06,
                      child: _CornerSticker(
                        icon: Icons.auto_awesome_rounded,
                        color: AppColors.softYellow,
                        size: extent * 0.14,
                      ),
                    ),
                  Positioned(
                    top: extent * 0.04,
                    left: extent * 0.22,
                    right: extent * 0.22,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(999),
                        gradient: LinearGradient(
                          colors: [
                            Colors.white.withValues(alpha: 0.55),
                            Colors.white.withValues(alpha: 0),
                          ],
                        ),
                      ),
                      child: SizedBox(height: extent * 0.07),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    return AnimatedScale(
      scale: faceUp ? 1.03 : 1,
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutBack,
      child: AnimatedOpacity(
        opacity: matched ? 0.96 : 1,
        duration: const Duration(milliseconds: 200),
        child: card,
      ),
    );
  }
}

class _CornerSticker extends StatelessWidget {
  const _CornerSticker({
    required this.icon,
    required this.color,
    required this.size,
  });

  final IconData icon;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.88),
        shape: BoxShape.circle,
        border: Border.all(color: color.withValues(alpha: 0.65), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.25),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(size * 0.22),
        child: Icon(icon, size: size * 0.72, color: color.withValues(alpha: 0.92)),
      ),
    );
  }
}

/// Storybook face-down card: aisle tint + golden star (matches hub memory art).
class _MemoryCardBackPainter extends CustomPainter {
  const _MemoryCardBackPainter({required this.tint});

  final Color tint;

  static const _ink = Color(0xFF6A4A38);
  static const _cream = Color(0xFFFFF8F0);
  static const _gold = Color(0xFFF5C84A);
  static const _goldDeep = Color(0xFFE8A830);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final pad = w * 0.06;
    final card = RRect.fromRectAndRadius(
      Rect.fromLTWH(pad, pad, w - pad * 2, h - pad * 2),
      Radius.circular(w * 0.14),
    );

    final wash = Color.lerp(tint, const Color(0xFFE8D4F8), 0.45)!;
    canvas.drawRRect(
      card,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color.lerp(_cream, wash, 0.35)!,
            Color.lerp(wash, tint, 0.25)!,
            Color.lerp(_cream, tint, 0.15)!,
          ],
          stops: const [0, 0.55, 1],
        ).createShader(card.outerRect),
    );

    canvas.drawRRect(
      card,
      Paint()
        ..color = _ink.withValues(alpha: 0.55)
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.028,
    );

    canvas.drawRRect(
      card.deflate(w * 0.035),
      Paint()
        ..color = Colors.white.withValues(alpha: 0.65)
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.012,
    );

    final center = card.outerRect.center;
    _drawStar(canvas, center, w * 0.17, _gold, _goldDeep);
    _drawSparkle(canvas, Offset(w * 0.22, h * 0.24), w * 0.045, const Color(0xFFFFB4C8));
    _drawSparkle(canvas, Offset(w * 0.78, h * 0.28), w * 0.038, const Color(0xFFB8E0FF));
    _drawSparkle(canvas, Offset(w * 0.74, h * 0.72), w * 0.042, const Color(0xFFFFE088));
    _drawSparkle(canvas, Offset(w * 0.26, h * 0.68), w * 0.034, const Color(0xFFD4B8F0));

    for (final dot in <Offset>[
      Offset(w * 0.34, h * 0.38),
      Offset(w * 0.62, h * 0.44),
      Offset(w * 0.58, h * 0.62),
      Offset(w * 0.38, h * 0.56),
    ]) {
      canvas.drawCircle(
        dot,
        w * 0.018,
        Paint()..color = tint.withValues(alpha: 0.35),
      );
    }
  }

  void _drawStar(Canvas canvas, Offset c, double r, Color fill, Color stroke) {
    final path = Path();
    for (var i = 0; i < 5; i++) {
      final outer = i * 4 * math.pi / 5 - math.pi / 2;
      final inner = outer + 2 * math.pi / 5;
      final pOuter = c + Offset(math.cos(outer) * r, math.sin(outer) * r);
      final pInner = c + Offset(math.cos(inner) * r * 0.42, math.sin(inner) * r * 0.42);
      if (i == 0) {
        path.moveTo(pOuter.dx, pOuter.dy);
      } else {
        path.lineTo(pOuter.dx, pOuter.dy);
      }
      path.lineTo(pInner.dx, pInner.dy);
    }
    path.close();
    canvas.drawPath(
      path,
      Paint()
        ..color = fill
        ..style = PaintingStyle.fill,
    );
    canvas.drawPath(
      path,
      Paint()
        ..color = stroke.withValues(alpha: 0.85)
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 0.12
        ..strokeJoin = StrokeJoin.round,
    );
  }

  void _drawSparkle(Canvas canvas, Offset c, double r, Color color) {
    final paint = Paint()
      ..color = color.withValues(alpha: 0.92)
      ..strokeWidth = r * 0.35
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(c - Offset(r, 0), c + Offset(r, 0), paint);
    canvas.drawLine(c - Offset(0, r), c + Offset(0, r), paint);
    canvas.drawLine(
      c - Offset(r * 0.65, r * 0.65),
      c + Offset(r * 0.65, r * 0.65),
      paint..strokeWidth = r * 0.22,
    );
  }

  @override
  bool shouldRepaint(covariant _MemoryCardBackPainter oldDelegate) =>
      oldDelegate.tint != tint;
}
