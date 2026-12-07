import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// Toy-style glyphs for market mini-games (no Material Icons).
class MarketCutePaletteIcon extends StatelessWidget {
  const MarketCutePaletteIcon({
    super.key,
    required this.size,
    this.highlight,
    this.tint,
  });

  final double size;
  final Color? highlight;
  final Color? tint;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _PalettePainter(highlight: highlight, tint: tint),
    );
  }
}

class MarketCuteWalletIcon extends StatelessWidget {
  const MarketCuteWalletIcon({super.key, required this.size, this.tint});

  final double size;
  final Color? tint;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size * 0.88),
      painter: _WalletPainter(tint: tint ?? AppColors.mint),
    );
  }
}

class MarketCuteReceiptIcon extends StatelessWidget {
  const MarketCuteReceiptIcon({super.key, required this.size, this.tint});

  final double size;
  final Color? tint;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size * 1.15),
      painter: _ReceiptPainter(tint: tint ?? AppColors.peach),
    );
  }
}

class MarketCuteCoinTrayIcon extends StatelessWidget {
  const MarketCuteCoinTrayIcon({super.key, required this.size, this.tint});

  final double size;
  final Color? tint;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size * 0.88),
      painter: _CoinTrayPainter(tint: tint ?? AppColors.softYellow),
    );
  }
}

class MarketCuteCoinIcon extends StatelessWidget {
  const MarketCuteCoinIcon({super.key, required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: const _CoinPainter(),
    );
  }
}

class MarketCuteTapHintIcon extends StatelessWidget {
  const MarketCuteTapHintIcon({super.key, required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _TapHintPainter(),
    );
  }
}

class MarketCuteDropHintIcon extends StatelessWidget {
  const MarketCuteDropHintIcon({super.key, required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _DropHintPainter(),
    );
  }
}

class MarketCuteMatchBadge extends StatelessWidget {
  const MarketCuteMatchBadge({super.key, required this.ready, this.size = 36});

  final bool ready;
  final double size;

  @override
  Widget build(BuildContext context) {
    if (!ready) {
      return Text(
        '=',
        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w900,
              height: 1,
              color: AppColors.mutedInk.withValues(alpha: 0.5),
            ),
      );
    }
    return CustomPaint(
      size: Size(size, size),
      painter: const _SparkleCheckPainter(),
    );
  }
}

class _PalettePainter extends CustomPainter {
  _PalettePainter({this.highlight, this.tint});

  final Color? highlight;
  final Color? tint;

  static const _dots = [
    Color(0xFFFF8FAB),
    Color(0xFF7AD4A8),
    Color(0xFF8EC5FF),
    Color(0xFFFFD36E),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final board = Path()
      ..moveTo(w * 0.12, h * 0.42)
      ..quadraticBezierTo(w * 0.08, h * 0.72, w * 0.28, h * 0.86)
      ..quadraticBezierTo(w * 0.62, h * 0.96, w * 0.82, h * 0.72)
      ..quadraticBezierTo(w * 0.94, h * 0.52, w * 0.78, h * 0.32)
      ..quadraticBezierTo(w * 0.58, h * 0.18, w * 0.34, h * 0.24)
      ..close();

    canvas.drawPath(
      board,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color.lerp(tint ?? AppColors.blush, Colors.white, 0.45)!,
            (tint ?? AppColors.blush).withValues(alpha: 0.88),
          ],
        ).createShader(board.getBounds()),
    );
    canvas.drawPath(
      board,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.55)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2,
    );

    canvas.drawCircle(
      Offset(w * 0.72, h * 0.58),
      w * 0.07,
      Paint()..color = Colors.white.withValues(alpha: 0.35),
    );

    for (var i = 0; i < _dots.length; i++) {
      final angle = -math.pi * 0.55 + i * math.pi * 0.32;
      final cx = w * 0.48 + math.cos(angle) * w * 0.22;
      final cy = h * 0.52 + math.sin(angle) * h * 0.2;
      final color = highlight != null && i == 0 ? highlight! : _dots[i];
      canvas.drawCircle(Offset(cx, cy), w * 0.085, Paint()..color = color);
      canvas.drawCircle(
        Offset(cx - w * 0.02, cy - w * 0.02),
        w * 0.022,
        Paint()..color = Colors.white.withValues(alpha: 0.65),
      );
    }

    final brush = Path()
      ..moveTo(w * 0.18, h * 0.18)
      ..lineTo(w * 0.34, h * 0.46)
      ..lineTo(w * 0.28, h * 0.5)
      ..lineTo(w * 0.12, h * 0.22)
      ..close();
    canvas.drawPath(brush, Paint()..color = const Color(0xFFE8C9A0));
    canvas.drawPath(
      Path()
        ..moveTo(w * 0.28, h * 0.46)
        ..lineTo(w * 0.36, h * 0.54)
        ..lineTo(w * 0.3, h * 0.58)
        ..lineTo(w * 0.22, h * 0.5)
        ..close(),
      Paint()..color = const Color(0xFF8B5E3C),
    );
  }

  @override
  bool shouldRepaint(covariant _PalettePainter old) =>
      old.highlight != highlight || old.tint != tint;
}

class _WalletPainter extends CustomPainter {
  _WalletPainter({required this.tint});

  final Color tint;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final body = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.08, h * 0.22, w * 0.84, h * 0.62),
      Radius.circular(w * 0.12),
    );
    canvas.drawRRect(
      body,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color.lerp(tint, Colors.white, 0.55)!,
            tint.withValues(alpha: 0.88),
          ],
        ).createShader(body.outerRect),
    );
    canvas.drawRRect(
      body,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.5)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.52, h * 0.38, w * 0.38, h * 0.28),
        Radius.circular(w * 0.08),
      ),
      Paint()..color = AppColors.softYellow.withValues(alpha: 0.95),
    );
    canvas.drawCircle(
      Offset(w * 0.72, h * 0.52),
      w * 0.05,
      Paint()..color = tint.withValues(alpha: 0.85),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.14, h * 0.14, w * 0.72, h * 0.18),
        Radius.circular(w * 0.06),
      ),
      Paint()..color = tint.withValues(alpha: 0.75),
    );
  }

  @override
  bool shouldRepaint(covariant _WalletPainter old) => old.tint != tint;
}

class _ReceiptPainter extends CustomPainter {
  _ReceiptPainter({required this.tint});

  final Color tint;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final paper = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.18, h * 0.06, w * 0.64, h * 0.88),
      Radius.circular(w * 0.08),
    );
    canvas.drawRRect(
      paper,
      Paint()..color = const Color(0xFFFFF9F2),
    );
    canvas.drawRRect(
      paper,
      Paint()
        ..color = tint.withValues(alpha: 0.75)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2,
    );

    for (var i = 0; i < 4; i++) {
      final y = h * (0.22 + i * 0.14);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(w * 0.28, y, w * (0.42 - i * 0.04), h * 0.05),
          Radius.circular(4),
        ),
        Paint()..color = tint.withValues(alpha: 0.22 + i * 0.04),
      );
    }

    canvas.drawCircle(
      Offset(w * 0.66, h * 0.18),
      w * 0.07,
      Paint()..color = AppColors.mint.withValues(alpha: 0.85),
    );
    canvas.drawPath(
      Path()
        ..moveTo(w * 0.62, h * 0.18)
        ..lineTo(w * 0.65, h * 0.21)
        ..lineTo(w * 0.71, h * 0.15),
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _ReceiptPainter old) => old.tint != tint;
}

class _CoinTrayPainter extends CustomPainter {
  _CoinTrayPainter({required this.tint});

  final Color tint;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final tray = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.06, h * 0.28, w * 0.88, h * 0.58),
      Radius.circular(w * 0.14),
    );
    canvas.drawRRect(
      tray,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color.lerp(tint, Colors.white, 0.5)!,
            tint.withValues(alpha: 0.82),
          ],
        ).createShader(tray.outerRect),
    );
    canvas.drawRRect(
      tray,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.55)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4,
    );

    for (final dx in [w * 0.28, w * 0.5, w * 0.72]) {
      _drawCoin(canvas, Offset(dx, h * 0.52), w * 0.14);
    }
  }

  void _drawCoin(Canvas canvas, Offset c, double r) {
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = const RadialGradient(
          colors: [Color(0xFFFFF0C8), Color(0xFFE6C25A)],
        ).createShader(Rect.fromCircle(center: c, radius: r)),
    );
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..color = const Color(0xFFD4A843)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8,
    );
  }

  @override
  bool shouldRepaint(covariant _CoinTrayPainter old) => old.tint != tint;
}

class _CoinPainter extends CustomPainter {
  const _CoinPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final r = size.width / 2;
    final c = Offset(r, r);
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = const RadialGradient(
          colors: [Color(0xFFFFF0C8), Color(0xFFE6C25A), Color(0xFFD4A843)],
        ).createShader(Rect.fromCircle(center: c, radius: r)),
    );
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..color = const Color(0xFFC9982E)
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 0.12,
    );
    canvas.drawCircle(
      Offset(c.dx - r * 0.22, c.dy - r * 0.22),
      r * 0.18,
      Paint()..color = Colors.white.withValues(alpha: 0.55),
    );
    final tp = TextPainter(
      text: TextSpan(
        text: 'M',
        style: TextStyle(
          fontSize: r * 0.72,
          fontWeight: FontWeight.w900,
          color: AppColors.ink.withValues(alpha: 0.35),
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, Offset(c.dx - tp.width / 2, c.dy - tp.height / 2));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _TapHintPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final finger = Path()
      ..moveTo(w * 0.46, h * 0.08)
      ..quadraticBezierTo(w * 0.62, h * 0.2, w * 0.58, h * 0.42)
      ..quadraticBezierTo(w * 0.54, h * 0.58, w * 0.42, h * 0.62)
      ..quadraticBezierTo(w * 0.28, h * 0.66, w * 0.26, h * 0.5)
      ..quadraticBezierTo(w * 0.24, h * 0.32, w * 0.38, h * 0.22)
      ..close();
    canvas.drawPath(finger, Paint()..color = AppColors.peach.withValues(alpha: 0.95));
    canvas.drawPath(
      finger,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.45)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8,
    );
    canvas.drawCircle(
      Offset(w * 0.5, h * 0.78),
      w * 0.16,
      Paint()
        ..color = AppColors.mint.withValues(alpha: 0.25)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _DropHintPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    for (var i = 0; i < 3; i++) {
      final y = h * (0.18 + i * 0.22);
      canvas.drawCircle(
        Offset(w * 0.5, y),
        w * (0.11 - i * 0.015),
        Paint()..color = AppColors.softYellow.withValues(alpha: 0.55 - i * 0.1),
      );
    }
    final arrow = Path()
      ..moveTo(w * 0.5, h * 0.12)
      ..lineTo(w * 0.5, h * 0.72)
      ..moveTo(w * 0.38, h * 0.58)
      ..lineTo(w * 0.5, h * 0.72)
      ..lineTo(w * 0.62, h * 0.58);
    canvas.drawPath(
      arrow,
      Paint()
        ..color = AppColors.mutedInk.withValues(alpha: 0.35)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.8
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _SparkleCheckPainter extends CustomPainter {
  const _SparkleCheckPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final c = Offset(w / 2, w / 2);
    canvas.drawCircle(
      c,
      w * 0.46,
      Paint()..color = AppColors.mint.withValues(alpha: 0.22),
    );
    canvas.drawCircle(
      c,
      w * 0.46,
      Paint()
        ..color = AppColors.mint
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.6,
    );
    canvas.drawPath(
      Path()
        ..moveTo(w * 0.28, w * 0.5)
        ..lineTo(w * 0.44, w * 0.66)
        ..lineTo(w * 0.72, w * 0.34),
      Paint()
        ..color = AppColors.mint
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.4
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
    canvas.drawCircle(
      Offset(w * 0.78, w * 0.22),
      w * 0.06,
      Paint()..color = AppColors.softYellow.withValues(alpha: 0.95),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
