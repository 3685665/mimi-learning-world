import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// Empty play cart icon — soft pictogram palette, no items inside.
class MarketToyCartIcon extends StatelessWidget {
  const MarketToyCartIcon({
    super.key,
    required this.tint,
    required this.filled,
    this.size = 52,
  });

  final Color tint;
  final bool filled;
  final double size;

  @override
  Widget build(BuildContext context) {
    final h = size;
    final w = size * 0.88;
    return CustomPaint(
      size: Size(w, h),
      painter: _PlayCartPainter(
        accent: tint,
        dimmed: !filled,
      ),
    );
  }
}

/// Classic two-hand shopping cart (side view): wide handle, basket, wheels.
class _PlayCartPainter extends CustomPainter {
  _PlayCartPainter({required this.accent, required this.dimmed});

  final Color accent;
  final bool dimmed;

  static const _basket = Color(0xFF89B8E0);
  static const _basketDeep = Color(0xFF6BA8D8);
  static const _frame = Color(0xFF5C5560);
  static const _wheel = Color(0xFF3D323C);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final alpha = dimmed ? 0.82 : 1.0;

    Color c(Color color) => color.withValues(alpha: color.a * alpha);

    // Wide grip bar — both paws reach this.
    final bar = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.06, h * 0.02, w * 0.88, h * 0.07),
      Radius.circular(h * 0.035),
    );
    canvas.drawRRect(
      bar,
      Paint()..color = c(_frame),
    );
    canvas.drawRRect(
      bar,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.28 * alpha)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6,
    );

    // Handle posts down to the basket back.
    final post = Paint()
      ..color = c(_frame)
      ..strokeWidth = w * 0.045
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(w * 0.12, h * 0.09), Offset(w * 0.14, h * 0.26), post);
    canvas.drawLine(Offset(w * 0.88, h * 0.09), Offset(w * 0.78, h * 0.26), post);

    // Basket body (empty wire cart).
    final basketPath = Path()
      ..moveTo(w * 0.12, h * 0.28)
      ..lineTo(w * 0.08, h * 0.62)
      ..quadraticBezierTo(w * 0.1, h * 0.72, w * 0.22, h * 0.74)
      ..lineTo(w * 0.72, h * 0.74)
      ..quadraticBezierTo(w * 0.86, h * 0.72, w * 0.88, h * 0.58)
      ..lineTo(w * 0.78, h * 0.28)
      ..close();

    canvas.drawPath(
      basketPath,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            c(Color.lerp(accent, _basket, 0.35)!),
            c(_basketDeep),
          ],
        ).createShader(basketPath.getBounds()),
    );
    canvas.drawPath(
      basketPath,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.5 * alpha)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2
        ..strokeJoin = StrokeJoin.round,
    );

    // Empty basket grid lines.
    final grid = Paint()
      ..color = Colors.white.withValues(alpha: 0.45 * alpha)
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round;
    for (var i = 1; i <= 3; i++) {
      final y = h * (0.36 + i * 0.09);
      canvas.drawLine(Offset(w * 0.14, y), Offset(w * 0.82, y), grid);
    }
    canvas.drawLine(Offset(w * 0.32, h * 0.3), Offset(w * 0.28, h * 0.72), grid);
    canvas.drawLine(Offset(w * 0.5, h * 0.29), Offset(w * 0.5, h * 0.73), grid);
    canvas.drawLine(Offset(w * 0.68, h * 0.3), Offset(w * 0.72, h * 0.72), grid);

    // Front lip / child flap hint (empty).
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.18, h * 0.24, w * 0.22, h * 0.06),
        Radius.circular(w * 0.03),
      ),
      Paint()..color = c(_basketDeep.withValues(alpha: 0.85)),
    );

    // Wheels.
    for (final dx in [w * 0.26, w * 0.72]) {
      canvas.drawCircle(
        Offset(dx, h * 0.84),
        w * 0.085,
        Paint()..color = c(_wheel),
      );
      canvas.drawCircle(
        Offset(dx, h * 0.84),
        w * 0.045,
        Paint()..color = Colors.white.withValues(alpha: 0.32 * alpha),
      );
    }

    // Floor shadow under cart.
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.93),
        width: w * 0.62,
        height: h * 0.05,
      ),
      Paint()..color = AppColors.ink.withValues(alpha: 0.12 * alpha),
    );
  }

  @override
  bool shouldRepaint(covariant _PlayCartPainter oldDelegate) =>
      oldDelegate.accent != accent || oldDelegate.dimmed != dimmed;
}
