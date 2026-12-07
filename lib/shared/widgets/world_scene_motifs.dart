import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

/// Shared drawing primitives for [WorldScene] category backdrops.
abstract final class WorldSceneMotifs {
  static void hills(
    Canvas canvas,
    Size size,
    Color near,
    Color far, {
    double farY = 0.42,
    double nearY = 0.62,
  }) {
    final farPath = Path()
      ..moveTo(0, size.height * farY)
      ..quadraticBezierTo(
        size.width * 0.35,
        size.height * (farY - 0.14),
        size.width,
        size.height * (farY - 0.02),
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(farPath, Paint()..color = far.withValues(alpha: 0.38));

    final nearPath = Path()
      ..moveTo(0, size.height * nearY)
      ..quadraticBezierTo(
        size.width * 0.5,
        size.height * (nearY - 0.12),
        size.width,
        size.height * (nearY + 0.04),
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(nearPath, Paint()..color = near.withValues(alpha: 0.28));
  }

  static void sun(Canvas canvas, Size size, Offset ratio) {
    final c = Offset(size.width * ratio.dx, size.height * ratio.dy);
    canvas.drawCircle(c, 26, Paint()..color = const Color(0x55F6E7A8));
    canvas.drawCircle(c, 16, Paint()..color = const Color(0xCCF0D56A));
    final ray = Paint()
      ..color = const Color(0xAAF0D56A)
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 8; i++) {
      final a = i * math.pi / 4;
      canvas.drawLine(
        c + Offset(math.cos(a) * 20, math.sin(a) * 20),
        c + Offset(math.cos(a) * 30, math.sin(a) * 30),
        ray,
      );
    }
  }

  static void moon(Canvas canvas, Size size, Offset ratio) {
    final c = Offset(size.width * ratio.dx, size.height * ratio.dy);
    canvas.drawCircle(c, 18, Paint()..color = const Color(0xCCF6F0E8));
    canvas.drawCircle(
      c.translate(6, -4),
      16,
      Paint()..color = const Color(0x44B79AD4),
    );
  }

  static void starGlow(
    Canvas canvas,
    Offset center, {
    bool small = false,
  }) {
    final r = small ? 6.0 : 10.0;
    canvas.drawCircle(
      center,
      r * 2.2,
      Paint()..color = const Color(0x44F6E7A8),
    );
    canvas.drawCircle(center, r, Paint()..color = const Color(0xCCF6E7A8));
    if (!small) {
      final ray = Paint()
        ..color = const Color(0xAAF6E7A8)
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round;
      for (var i = 0; i < 4; i++) {
        final a = i * math.pi / 2 + math.pi / 4;
        canvas.drawLine(
          center + Offset(math.cos(a) * r * 1.4, math.sin(a) * r * 1.4),
          center + Offset(math.cos(a) * r * 2.6, math.sin(a) * r * 2.6),
          ray,
        );
      }
    }
  }

  static void skyBand(Canvas canvas, Size size, Color color, {double h = 0.46}) {
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height * h),
      Paint()..color = color.withValues(alpha: 0.22),
    );
  }

  static void cloud(Canvas canvas, Offset c, double r) {
    final paint = Paint()..color = const Color(0xAAFFFCF8);
    canvas.drawCircle(c, r, paint);
    canvas.drawCircle(c.translate(-r * 0.7, 6), r * 0.72, paint);
    canvas.drawCircle(c.translate(r * 0.7, 8), r * 0.64, paint);
  }

  static void counter(Canvas canvas, Size size, Color wood, Color cloth) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, size.height * 0.58, size.width, size.height * 0.42),
        const Radius.circular(18),
      ),
      Paint()..color = wood.withValues(alpha: 0.35),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.08,
          size.height * 0.5,
          size.width * 0.84,
          size.height * 0.12,
        ),
        const Radius.circular(16),
      ),
      Paint()..color = cloth.withValues(alpha: 0.4),
    );
  }

  static void road(Canvas canvas, Size size) {
    final road = Path()
      ..moveTo(0, size.height * 0.72)
      ..lineTo(size.width, size.height * 0.58)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(road, Paint()..color = const Color(0x335C5560));
    final dash = Paint()
      ..color = const Color(0x88F6E7A8)
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 6; i++) {
      final t = 0.12 + i * 0.14;
      canvas.drawLine(
        Offset(size.width * t, size.height * (0.78 - t * 0.12)),
        Offset(size.width * (t + 0.06), size.height * (0.76 - t * 0.12)),
        dash,
      );
    }
  }

  static void room(Canvas canvas, Size size, Color wall) {
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height * 0.56),
      Paint()..color = wall.withValues(alpha: 0.22),
    );
    canvas.drawRect(
      Rect.fromLTWH(0, size.height * 0.56, size.width, size.height * 0.44),
      Paint()..color = const Color(0x33C4A484),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.12,
          size.height * 0.16,
          size.width * 0.22,
          size.height * 0.22,
        ),
        const Radius.circular(12),
      ),
      Paint()..color = const Color(0x66BFDFF0),
    );
  }

  static void rainbow(Canvas canvas, Size size) {
    final center = Offset(size.width * 0.5, size.height * 0.72);
    const bands = [
      Color(0x88F0A8C4),
      Color(0x88F0A56B),
      Color(0x88F0D56A),
      Color(0x888FCB9B),
      Color(0x8889B8E0),
      Color(0x88B79AD4),
    ];
    for (var i = 0; i < bands.length; i++) {
      final r = size.width * (0.42 - i * 0.04);
      canvas.drawArc(
        Rect.fromCenter(center: center, width: r * 2, height: r * 2),
        math.pi,
        math.pi,
        false,
        Paint()
          ..color = bands[i]
          ..style = PaintingStyle.stroke
          ..strokeWidth = 10,
      );
    }
  }

  static void shapeFloaters(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.stroke..strokeWidth = 2.2;
    void circle(Offset c, double r, Color c0) {
      paint.color = c0.withValues(alpha: 0.35);
      canvas.drawCircle(c, r, paint);
    }

    circle(Offset(size.width * 0.18, size.height * 0.22), 14, AppColors.lavender);
    circle(Offset(size.width * 0.78, size.height * 0.18), 11, AppColors.babyBlue);
    paint.color = AppColors.peach.withValues(alpha: 0.38);
    final tri = Path()
      ..moveTo(size.width * 0.62, size.height * 0.28)
      ..lineTo(size.width * 0.72, size.height * 0.28)
      ..lineTo(size.width * 0.67, size.height * 0.18)
      ..close();
    canvas.drawPath(tri, paint);
    paint.color = AppColors.mint.withValues(alpha: 0.35);
    canvas.drawRect(
      Rect.fromCenter(
        center: Offset(size.width * 0.34, size.height * 0.14),
        width: 22,
        height: 22,
      ),
      paint,
    );
  }

  static void ocean(Canvas canvas, Size size, Color water, Color foam) {
    skyBand(canvas, size, water, h: 0.38);
    canvas.drawRect(
      Rect.fromLTWH(0, size.height * 0.38, size.width, size.height * 0.62),
      Paint()..color = water.withValues(alpha: 0.32),
    );
    final wave = Paint()
      ..color = foam.withValues(alpha: 0.45)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 5; i++) {
      final y = size.height * (0.44 + i * 0.08);
      final path = Path()
        ..moveTo(0, y)
        ..quadraticBezierTo(
          size.width * 0.25,
          y - 8,
          size.width * 0.5,
          y,
        )
        ..quadraticBezierTo(
          size.width * 0.75,
          y + 8,
          size.width,
          y,
        );
      canvas.drawPath(path, wave);
    }
  }

  static void flowerField(Canvas canvas, Size size) {
    hills(canvas, size, const Color(0xFFF0A8C4), const Color(0xFFB7E3D0));
    final rng = math.Random(17);
    for (var i = 0; i < 18; i++) {
      final x = rng.nextDouble() * size.width;
      final y = size.height * (0.52 + rng.nextDouble() * 0.38);
      final stem = Paint()
        ..color = const Color(0x558FCB9B)
        ..strokeWidth = 2;
      canvas.drawLine(Offset(x, y), Offset(x, y - 12), stem);
      canvas.drawCircle(
        Offset(x, y - 14),
        4 + rng.nextDouble() * 3,
        Paint()..color = Color.lerp(AppColors.blush, AppColors.peach, rng.nextDouble())!
            .withValues(alpha: 0.55),
      );
    }
  }

  static void grassTufts(Canvas canvas, Size size) {
    hills(canvas, size, const Color(0xFF8FCB9B), const Color(0xFFC5E8B8), nearY: 0.58);
    final paint = Paint()
      ..color = const Color(0x668FCB9B)
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 14; i++) {
      final x = size.width * (0.05 + i * 0.065);
      final base = size.height * 0.68;
      canvas.drawLine(Offset(x, base), Offset(x - 4, base - 14), paint);
      canvas.drawLine(Offset(x, base), Offset(x + 4, base - 12), paint);
    }
  }

  static void stage(Canvas canvas, Size size, Color curtain) {
    skyBand(canvas, size, const Color(0xFF3D323C), h: 0.5);
    final left = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width * 0.22, 0)
      ..lineTo(size.width * 0.08, size.height * 0.55)
      ..lineTo(0, size.height * 0.55)
      ..close();
    final right = Path()
      ..moveTo(size.width, 0)
      ..lineTo(size.width * 0.78, 0)
      ..lineTo(size.width * 0.92, size.height * 0.55)
      ..lineTo(size.width, size.height * 0.55)
      ..close();
    final cPaint = Paint()..color = curtain.withValues(alpha: 0.35);
    canvas.drawPath(left, cPaint);
    canvas.drawPath(right, cPaint);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width * 0.5, size.height * 0.08),
        width: size.width * 0.18,
        height: size.height * 0.06,
      ),
      Paint()..color = const Color(0x66F6E7A8),
    );
  }

  static void musicStaff(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0x44F6E7A8)
      ..strokeWidth = 1.2;
    final left = size.width * 0.62;
    final top = size.height * 0.14;
    for (var i = 0; i < 5; i++) {
      canvas.drawLine(
        Offset(left, top + i * 6),
        Offset(left + size.width * 0.28, top + i * 6),
        paint,
      );
    }
    canvas.drawCircle(
      Offset(left + size.width * 0.12, top + 12),
      5,
      Paint()..color = const Color(0x66F0A8C4),
    );
    canvas.drawCircle(
      Offset(left + size.width * 0.2, top + 6),
      4,
      Paint()..color = const Color(0x66B79AD4),
    );
  }

  static void sportsField(Canvas canvas, Size size) {
    hills(canvas, size, const Color(0xFF8FCB9B), const Color(0xFF9FDCC4), nearY: 0.64);
    canvas.drawRect(
      Rect.fromLTWH(
        size.width * 0.08,
        size.height * 0.52,
        size.width * 0.84,
        size.height * 0.36,
      ),
      Paint()..color = const Color(0x338FCB9B),
    );
    final line = Paint()
      ..color = const Color(0x55FFFCF8)
      ..strokeWidth = 2;
    final mid = size.height * 0.7;
    canvas.drawLine(
      Offset(size.width * 0.08, mid),
      Offset(size.width * 0.92, mid),
      line,
    );
    canvas.drawCircle(
      Offset(size.width * 0.5, mid),
      22,
      Paint()
        ..color = const Color(0x55FFFCF8)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  static void chalkboard(Canvas canvas, Size size) {
    room(canvas, size, const Color(0xFFD9C7F0));
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.18,
          size.height * 0.12,
          size.width * 0.64,
          size.height * 0.28,
        ),
        const Radius.circular(8),
      ),
      Paint()..color = const Color(0x554A6B5A),
    );
    final chalk = Paint()
      ..color = const Color(0x66FFFCF8)
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(size.width * 0.24, size.height * 0.22),
      Offset(size.width * 0.42, size.height * 0.22),
      chalk,
    );
    canvas.drawLine(
      Offset(size.width * 0.48, size.height * 0.28),
      Offset(size.width * 0.72, size.height * 0.28),
      chalk,
    );
  }

  static void alphabetBlocks(Canvas canvas, Size size) {
    chalkboard(canvas, size);
    void block(double x, double y, Color c, String _) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(
            size.width * x,
            size.height * y,
            size.width * 0.08,
            size.height * 0.1,
          ),
          const Radius.circular(4),
        ),
        Paint()..color = c.withValues(alpha: 0.45),
      );
    }

    block(0.22, 0.62, AppColors.babyBlue, 'A');
    block(0.34, 0.64, AppColors.peach, 'B');
    block(0.46, 0.61, AppColors.mint, 'C');
  }

  static void picketFence(Canvas canvas, Size size) {
    hills(canvas, size, const Color(0xFFB7E3D0), const Color(0xFF9FDCC4));
    final post = Paint()..color = const Color(0x55C4A484);
    for (var i = 0; i < 8; i++) {
      final x = size.width * (0.06 + i * 0.11);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x, size.height * 0.58, 8, size.height * 0.22),
          const Radius.circular(3),
        ),
        post,
      );
    }
    canvas.drawRect(
      Rect.fromLTWH(
        size.width * 0.04,
        size.height * 0.62,
        size.width * 0.92,
        6,
      ),
      post,
    );
  }

  static void townSkyline(Canvas canvas, Size size) {
    skyBand(canvas, size, const Color(0xFFBFDFF0), h: 0.5);
    final b = Paint()..color = const Color(0x3389B8E0);
    canvas.drawRect(
      Rect.fromLTWH(size.width * 0.08, size.height * 0.28, size.width * 0.14, size.height * 0.28),
      b,
    );
    canvas.drawRect(
      Rect.fromLTWH(size.width * 0.28, size.height * 0.22, size.width * 0.12, size.height * 0.34),
      b,
    );
    canvas.drawRect(
      Rect.fromLTWH(size.width * 0.48, size.height * 0.26, size.width * 0.16, size.height * 0.3),
      b,
    );
    canvas.drawRect(
      Rect.fromLTWH(size.width * 0.72, size.height * 0.3, size.width * 0.14, size.height * 0.26),
      b,
    );
  }

  static void playmat(Canvas canvas, Size size, Color dot) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.06,
          size.height * 0.48,
          size.width * 0.88,
          size.height * 0.44,
        ),
        const Radius.circular(24),
      ),
      Paint()..color = const Color(0x33F0A8C4),
    );
    for (var row = 0; row < 4; row++) {
      for (var col = 0; col < 7; col++) {
        canvas.drawCircle(
          Offset(
            size.width * (0.12 + col * 0.11),
            size.height * (0.54 + row * 0.09),
          ),
          5,
          Paint()..color = dot.withValues(alpha: 0.22),
        );
      }
    }
  }

  static void windowSunrise(Canvas canvas, Size size) {
    room(canvas, size, const Color(0xFFE8D4B8));
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.58,
          size.height * 0.1,
          size.width * 0.28,
          size.height * 0.26,
        ),
        const Radius.circular(10),
      ),
      Paint()..color = const Color(0x88F6E7A8),
    );
    sun(canvas, size, const Offset(0.72, 0.18));
  }

  static void sparkleFloor(Canvas canvas, Size size) {
    room(canvas, size, const Color(0xFFC8E8E0));
    for (var i = 0; i < 10; i++) {
      final x = size.width * (0.1 + i * 0.08);
      final y = size.height * (0.72 + (i.isEven ? 0 : 0.04));
      starGlow(canvas, Offset(x, y), small: true);
    }
  }

  static void jungle(Canvas canvas, Size size) {
    skyBand(canvas, size, const Color(0xFF8FCB9B), h: 0.42);
    hills(canvas, size, const Color(0xFF6BA878), const Color(0xFF8FCB9B), nearY: 0.55);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width * 0.2, size.height * 0.34),
        width: 40,
        height: 28,
      ),
      Paint()..color = const Color(0x445C5560),
    );
  }

  static void starfield(Canvas canvas, Size size) {
    skyBand(canvas, size, const Color(0xFFB79AD4), h: 0.55);
    starGlow(canvas, Offset(size.width * 0.16, size.height * 0.12));
    starGlow(canvas, Offset(size.width * 0.78, size.height * 0.1), small: true);
    starGlow(canvas, Offset(size.width * 0.62, size.height * 0.22), small: true);
    starGlow(canvas, Offset(size.width * 0.38, size.height * 0.08), small: true);
    moon(canvas, size, const Offset(0.88, 0.14));
  }

  static void heartClouds(Canvas canvas, Size size) {
    room(canvas, size, const Color(0xFFF5C6D8));
    cloud(canvas, Offset(size.width * 0.7, size.height * 0.12), 26);
    final heart = Paint()..color = const Color(0x44F0A8C4);
    void miniHeart(Offset c, double s) {
      final path = Path()
        ..moveTo(c.dx, c.dy + s * 0.3)
        ..cubicTo(
          c.dx + s,
          c.dy - s * 0.2,
          c.dx + s * 0.5,
          c.dy - s,
          c.dx,
          c.dy - s * 0.3,
        )
        ..cubicTo(
          c.dx - s * 0.5,
          c.dy - s,
          c.dx - s,
          c.dy - s * 0.2,
          c.dx,
          c.dy + s * 0.3,
        );
      canvas.drawPath(path, heart);
    }

    miniHeart(Offset(size.width * 0.24, size.height * 0.2), 8);
    miniHeart(Offset(size.width * 0.82, size.height * 0.24), 6);
  }

  static void seasonTrees(Canvas canvas, Size size) {
    hills(canvas, size, const Color(0xFF8FCB9B), const Color(0xFFB7E3D0));
    const foliage = [
      Color(0xFF8FCB9B),
      Color(0xFFF0D56A),
      Color(0xFFF0A56B),
      Color(0xFF89B8E0),
    ];
    for (var i = 0; i < 4; i++) {
      final x = size.width * (0.18 + i * 0.2);
      canvas.drawRect(
        Rect.fromCenter(
          center: Offset(x, size.height * 0.62),
          width: 8,
          height: 28,
        ),
        Paint()..color = const Color(0x55C4A484),
      );
      canvas.drawCircle(
        Offset(x, size.height * 0.52),
        16,
        Paint()..color = foliage[i].withValues(alpha: 0.42),
      );
    }
  }

  static void clockSky(Canvas canvas, Size size) {
    skyBand(canvas, size, const Color(0xFFB8D8F0), h: 0.48);
    cloud(canvas, Offset(size.width * 0.3, size.height * 0.1), 24);
    final c = Offset(size.width * 0.72, size.height * 0.2);
    canvas.drawCircle(c, 22, Paint()..color = const Color(0x55FFFCF8));
    final hand = Paint()
      ..color = const Color(0x886E5E69)
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(c, c + const Offset(0, -12), hand);
    canvas.drawLine(c, c + const Offset(10, 4), hand);
  }

  static void socialCircle(Canvas canvas, Size size) {
    hills(canvas, size, const Color(0xFFF5C6D8), const Color(0xFFE0C8E8));
    canvas.drawCircle(
      Offset(size.width * 0.5, size.height * 0.68),
      size.width * 0.22,
      Paint()
        ..color = const Color(0x33F0A8C4)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );
  }

  static void petCozy(Canvas canvas, Size size) {
    room(canvas, size, const Color(0xFFF3B89A));
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.32,
          size.height * 0.62,
          size.width * 0.36,
          size.height * 0.14,
        ),
        const Radius.circular(20),
      ),
      Paint()..color = const Color(0x44C4A484),
    );
  }

  static void orchard(Canvas canvas, Size size) {
    hills(canvas, size, const Color(0xFF8FCB9B), const Color(0xFFC5E8B8));
    sun(canvas, size, const Offset(0.12, 0.14));
    for (var i = 0; i < 5; i++) {
      final x = size.width * (0.15 + i * 0.16);
      canvas.drawCircle(
        Offset(x, size.height * 0.56),
        18,
        Paint()..color = const Color(0x448FCB9B),
      );
      canvas.drawCircle(
        Offset(x - 6, size.height * 0.52),
        5,
        Paint()..color = const Color(0x66E58B8B),
      );
    }
  }

  static void gardenRows(Canvas canvas, Size size) {
    hills(canvas, size, const Color(0xFF9FDCC4), const Color(0xFFB7E3D0));
    for (var row = 0; row < 4; row++) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(
            size.width * 0.1,
            size.height * (0.56 + row * 0.08),
            size.width * 0.8,
            size.height * 0.05,
          ),
          const Radius.circular(4),
        ),
        Paint()..color = const Color(0x33C4A484),
      );
    }
  }
}
