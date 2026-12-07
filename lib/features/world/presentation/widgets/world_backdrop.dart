import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// Soft market floor and ceiling — no dependency on the old world art.
class WorldBackdrop extends StatelessWidget {
  const WorldBackdrop({super.key, this.showShelves = false});

  final bool showShelves;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFFE8F4FF),
            AppColors.cream,
            const Color(0xFFF5E6D3),
          ],
          stops: const [0, 0.55, 1],
        ),
      ),
      child: CustomPaint(
        painter: _MarketPainter(showShelves: showShelves),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _MarketPainter extends CustomPainter {
  _MarketPainter({required this.showShelves});

  final bool showShelves;

  @override
  void paint(Canvas canvas, Size size) {
    if (showShelves) {
      final shelfPaint = Paint()
        ..color = const Color(0xFF8B7355).withValues(alpha: 0.22);
      for (final y in [0.28, 0.48, 0.68]) {
        final top = size.height * y;
        canvas.drawRect(
          Rect.fromLTWH(0, top, size.width, 8),
          shelfPaint,
        );
        canvas.drawRect(
          Rect.fromLTWH(0, top + 10, size.width, size.height * 0.04),
          Paint()..color = Colors.white.withValues(alpha: 0.08),
        );
      }
      final sign = TextPainter(
        text: TextSpan(
          text: '🛒',
          style: TextStyle(fontSize: size.height * 0.08),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      sign.paint(canvas, Offset(size.width * 0.04, size.height * 0.06));
    }
    final floorTop = size.height * 0.72;
    final floor = Rect.fromLTWH(0, floorTop, size.width, size.height - floorTop);
    canvas.drawRect(
      floor,
      Paint()..color = const Color(0xFFD9C4A8).withValues(alpha: 0.45),
    );
    final line = Paint()
      ..color = Colors.white.withValues(alpha: 0.35)
      ..strokeWidth = 2;
    const tileW = 56.0;
    for (var x = 0.0; x < size.width + tileW; x += tileW) {
      canvas.drawLine(Offset(x, floorTop), Offset(x, size.height), line);
    }
    for (var y = floorTop; y < size.height; y += tileW * 0.6) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), line);
    }
  }

  @override
  bool shouldRepaint(covariant _MarketPainter oldDelegate) =>
      oldDelegate.showShelves != showShelves;
}
