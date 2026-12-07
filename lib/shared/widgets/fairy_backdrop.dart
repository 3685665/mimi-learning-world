import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/theme/app_motion.dart';

/// Which storybook sky a screen gets. Every scene shares the same fairytale
/// language (pastel sky, rolling hills, clouds, cubes, stars) but each one has
/// its own palette and landmarks so screens feel like different places.
enum FairyScene {
  start,
  home,
  explore,
  match,
  listen,
  color,
  puzzle,
  album,
  settings,
  paywall,
}

class FairyPalette {
  const FairyPalette({
    required this.skyTop,
    required this.skyMid,
    required this.skyBottom,
    required this.hillFar,
    required this.hillMid,
    required this.hillNear,
    required this.hillNearDeep,
    this.rainbowX,
    this.castleX,
    this.sunX,
    this.cubeCount = 6,
    this.starCount = 10,
    this.flowerCount = 12,
    this.cloudAlpha = 0.92,
    this.hillFarY = 0.62,
    this.hillMidY = 0.7,
    this.hillNearY = 0.8,
  });

  final Color skyTop;
  final Color skyMid;
  final Color skyBottom;
  final Color hillFar;
  final Color hillMid;
  final Color hillNear;
  final Color hillNearDeep;

  /// Horizontal anchor (0..1) for the rainbow, or null for none.
  final double? rainbowX;

  /// Horizontal anchor (0..1) for the castle, or null for none.
  final double? castleX;

  /// Horizontal anchor (0..1) for the sun, or null for none.
  final double? sunX;

  final int cubeCount;
  final int starCount;
  final int flowerCount;
  final double cloudAlpha;
  final double hillFarY;
  final double hillMidY;
  final double hillNearY;

  static FairyPalette of(FairyScene scene) {
    return switch (scene) {
      FairyScene.start => const FairyPalette(
          skyTop: Color(0xFF9ED8FF),
          skyMid: Color(0xFFF6C9E6),
          skyBottom: Color(0xFFFFE3F0),
          hillFar: Color(0xFFB7E3A8),
          hillMid: Color(0xFF8ED07E),
          hillNear: Color(0xFF6DBE5E),
          hillNearDeep: Color(0xFF4FA548),
          rainbowX: 0.08,
          castleX: 0.9,
          cubeCount: 7,
          starCount: 12,
          flowerCount: 16,
        ),
      FairyScene.home => const FairyPalette(
          skyTop: Color(0xFFA9D6F5),
          skyMid: Color(0xFFEFCFEA),
          skyBottom: Color(0xFFFFEAF1),
          hillFar: Color(0xFFBFE6B0),
          hillMid: Color(0xFF95D385),
          hillNear: Color(0xFF74C263),
          hillNearDeep: Color(0xFF56AA4C),
          rainbowX: 0.86,
          castleX: 0.14,
          cubeCount: 5,
          starCount: 10,
          flowerCount: 12,
          hillFarY: 0.66,
          hillMidY: 0.74,
          hillNearY: 0.84,
        ),
      FairyScene.explore => const FairyPalette(
          skyTop: Color(0xFF7FC8F5),
          skyMid: Color(0xFFB9E3FB),
          skyBottom: Color(0xFFE9F6FF),
          hillFar: Color(0xFFB3E2B8),
          hillMid: Color(0xFF8CD48F),
          hillNear: Color(0xFF6CC271),
          hillNearDeep: Color(0xFF4EAA58),
          sunX: 0.84,
          cubeCount: 4,
          starCount: 4,
          flowerCount: 10,
          hillFarY: 0.64,
          hillMidY: 0.73,
          hillNearY: 0.83,
        ),
      FairyScene.match => const FairyPalette(
          skyTop: Color(0xFF8FDCD2),
          skyMid: Color(0xFFC6F0E8),
          skyBottom: Color(0xFFF0FBF6),
          hillFar: Color(0xFFB9E9C8),
          hillMid: Color(0xFF8FD8A8),
          hillNear: Color(0xFF6FC78C),
          hillNearDeep: Color(0xFF52AF72),
          castleX: 0.9,
          cubeCount: 9,
          starCount: 6,
          flowerCount: 8,
          hillFarY: 0.66,
          hillMidY: 0.75,
          hillNearY: 0.85,
        ),
      FairyScene.listen => const FairyPalette(
          skyTop: Color(0xFFFFC6A8),
          skyMid: Color(0xFFFFD9C2),
          skyBottom: Color(0xFFFFF0E2),
          hillFar: Color(0xFFD9DFA4),
          hillMid: Color(0xFFB4D48A),
          hillNear: Color(0xFF8FC46F),
          hillNearDeep: Color(0xFF6DAB57),
          sunX: 0.16,
          cubeCount: 4,
          starCount: 9,
          flowerCount: 10,
          hillFarY: 0.64,
          hillMidY: 0.73,
          hillNearY: 0.84,
        ),
      FairyScene.color => const FairyPalette(
          skyTop: Color(0xFFF7BBD9),
          skyMid: Color(0xFFFBD7E9),
          skyBottom: Color(0xFFFFEFF6),
          hillFar: Color(0xFFD9C6EE),
          hillMid: Color(0xFFB8D9A8),
          hillNear: Color(0xFF8FCB84),
          hillNearDeep: Color(0xFF6DB66A),
          rainbowX: 0.5,
          cubeCount: 5,
          starCount: 8,
          flowerCount: 22,
          hillFarY: 0.66,
          hillMidY: 0.75,
          hillNearY: 0.85,
        ),
      FairyScene.puzzle => const FairyPalette(
          skyTop: Color(0xFF9F98E6),
          skyMid: Color(0xFFCDB6EE),
          skyBottom: Color(0xFFF3E6FF),
          hillFar: Color(0xFFB9B4E6),
          hillMid: Color(0xFF97C9A8),
          hillNear: Color(0xFF74B98A),
          hillNearDeep: Color(0xFF569E71),
          castleX: 0.5,
          cubeCount: 7,
          starCount: 16,
          flowerCount: 8,
          hillFarY: 0.66,
          hillMidY: 0.75,
          hillNearY: 0.85,
        ),
      FairyScene.album => const FairyPalette(
          skyTop: Color(0xFFFFD48A),
          skyMid: Color(0xFFFFE3B8),
          skyBottom: Color(0xFFFFF4E3),
          hillFar: Color(0xFFCFE0A4),
          hillMid: Color(0xFFA9D18A),
          hillNear: Color(0xFF86C26F),
          hillNearDeep: Color(0xFF66AA58),
          sunX: 0.5,
          rainbowX: 0.12,
          cubeCount: 3,
          starCount: 14,
          flowerCount: 12,
          hillFarY: 0.68,
          hillMidY: 0.77,
          hillNearY: 0.86,
        ),
      FairyScene.settings => const FairyPalette(
          skyTop: Color(0xFFBFD9EE),
          skyMid: Color(0xFFDDEAF4),
          skyBottom: Color(0xFFF3F6F9),
          hillFar: Color(0xFFC8DEC4),
          hillMid: Color(0xFFA9CFA4),
          hillNear: Color(0xFF8CBE88),
          hillNearDeep: Color(0xFF70A76F),
          cubeCount: 2,
          starCount: 3,
          flowerCount: 6,
          cloudAlpha: 0.8,
          hillFarY: 0.7,
          hillMidY: 0.79,
          hillNearY: 0.88,
        ),
      FairyScene.paywall => const FairyPalette(
          skyTop: Color(0xFFB59BEB),
          skyMid: Color(0xFFE7C4EE),
          skyBottom: Color(0xFFFFE6F3),
          hillFar: Color(0xFFC9B9EA),
          hillMid: Color(0xFFA3D2AE),
          hillNear: Color(0xFF7FC08F),
          hillNearDeep: Color(0xFF61A877),
          rainbowX: 0.16,
          castleX: 0.82,
          cubeCount: 6,
          starCount: 18,
          flowerCount: 10,
          hillFarY: 0.66,
          hillMidY: 0.75,
          hillNearY: 0.85,
        ),
    };
  }
}

/// Full-bleed fairytale sky: a static layer (sky, landmarks, hills, flowers)
/// and a gently animated one (clouds drift, cubes bob, stars twinkle).
class FairyBackdrop extends StatefulWidget {
  const FairyBackdrop({
    super.key,
    required this.scene,
    this.motion,
  });

  final FairyScene scene;

  /// When null the backdrop is static, which is what widget tests and quiet
  /// motion settings want.
  final AppMotion? motion;

  @override
  State<FairyBackdrop> createState() => _FairyBackdropState();
}

class _FairyBackdropState extends State<FairyBackdrop>
    with SingleTickerProviderStateMixin {
  late final AnimationController _clock;

  bool get _animated =>
      widget.motion != null && !widget.motion!.isQuiet;

  @override
  void initState() {
    super.initState();
    _clock = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 18),
    );
    if (_animated) {
      _clock.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant FairyBackdrop oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_animated && !_clock.isAnimating) {
      _clock.repeat();
    } else if (!_animated && _clock.isAnimating) {
      _clock.stop();
    }
  }

  @override
  void dispose() {
    _clock.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = FairyPalette.of(widget.scene);
    return Stack(
      fit: StackFit.expand,
      children: [
        RepaintBoundary(
          child: CustomPaint(
            painter: _FairyStaticPainter(palette: palette, seed: widget.scene.index),
            size: Size.infinite,
          ),
        ),
        if (_animated)
          AnimatedBuilder(
            animation: _clock,
            builder: (context, _) {
              return CustomPaint(
                painter: _FairyMotionPainter(
                  palette: palette,
                  t: _clock.value,
                  seed: widget.scene.index,
                ),
                size: Size.infinite,
              );
            },
          )
        else
          CustomPaint(
            painter: _FairyMotionPainter(
              palette: palette,
              t: 0.3,
              seed: widget.scene.index,
            ),
            size: Size.infinite,
          ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Static layer

class _FairyStaticPainter extends CustomPainter {
  const _FairyStaticPainter({required this.palette, required this.seed});

  final FairyPalette palette;
  final int seed;

  @override
  void paint(Canvas canvas, Size size) {
    final p = palette;
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [p.skyTop, p.skyMid, p.skyBottom],
          stops: const [0, 0.55, 1],
        ).createShader(Offset.zero & size),
    );

    if (p.sunX != null) {
      FairyArt.sun(canvas, Offset(size.width * p.sunX!, size.height * 0.2),
          size.shortestSide * 0.09);
    }
    if (p.rainbowX != null) {
      FairyArt.rainbow(
        canvas,
        center: Offset(size.width * p.rainbowX!, size.height * (p.hillFarY + 0.02)),
        radius: size.width * 0.3,
        band: size.shortestSide * 0.022,
      );
    }
    if (p.castleX != null) {
      FairyArt.castle(
        canvas,
        anchor: Offset(size.width * p.castleX!, size.height * (p.hillFarY + 0.03)),
        height: size.height * 0.26,
      );
    }

    FairyArt.hill(canvas, size, p.hillFar, p.hillFar, p.hillFarY, bulge: 0.1);
    FairyArt.hill(canvas, size, p.hillMid, p.hillMid, p.hillMidY, bulge: -0.08);
    FairyArt.hill(canvas, size, p.hillNear, p.hillNearDeep, p.hillNearY, bulge: 0.06);

    FairyArt.bushes(canvas, size, p.hillNearDeep, p.hillNearY, seed);
    FairyArt.flowers(canvas, size, p.hillNearY, p.flowerCount, seed);
  }

  @override
  bool shouldRepaint(covariant _FairyStaticPainter oldDelegate) =>
      oldDelegate.palette != palette || oldDelegate.seed != seed;
}

// ---------------------------------------------------------------------------
// Animated layer

class _FairyMotionPainter extends CustomPainter {
  const _FairyMotionPainter({
    required this.palette,
    required this.t,
    required this.seed,
  });

  final FairyPalette palette;
  final double t;
  final int seed;

  static const _cubeColors = <Color>[
    Color(0xFFF7A8C9),
    Color(0xFF8FCBF5),
    Color(0xFFF9D66B),
    Color(0xFFB9E39A),
    Color(0xFFCDB6EE),
    Color(0xFFFFB98A),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final rng = math.Random(seed * 31 + 7);
    final horizon = size.height * palette.hillFarY;

    // Clouds drift right to left at three depths.
    for (var i = 0; i < 6; i++) {
      final depth = 0.55 + rng.nextDouble() * 0.7;
      final speed = 0.35 + depth * 0.45;
      final phase = rng.nextDouble();
      final x = ((phase - t * speed) % 1.25) * size.width * 1.25 - size.width * 0.12;
      final y = size.height * (0.06 + rng.nextDouble() * 0.36);
      FairyArt.cloud(
        canvas,
        Offset(x, y),
        size.shortestSide * 0.075 * depth,
        palette.cloudAlpha,
      );
    }

    // Floating cubes bob up and down and tilt a little.
    for (var i = 0; i < palette.cubeCount; i++) {
      final cx = size.width * (0.06 + rng.nextDouble() * 0.88);
      final cy = size.height * (0.08 + rng.nextDouble() * 0.5);
      final phase = rng.nextDouble();
      final s = size.shortestSide * (0.035 + rng.nextDouble() * 0.03);
      final wave = math.sin((t * 2 + phase) * math.pi * 2);
      FairyArt.cube(
        canvas,
        Offset(cx, cy + wave * s * 0.35),
        s,
        _cubeColors[i % _cubeColors.length],
        angle: -0.22 + rng.nextDouble() * 0.44 + wave * 0.04,
        heart: i.isOdd,
      );
    }

    // Stars twinkle.
    for (var i = 0; i < palette.starCount; i++) {
      final sx = size.width * rng.nextDouble();
      final sy = math.min(horizon - 8, size.height * (0.04 + rng.nextDouble() * 0.6));
      final phase = rng.nextDouble();
      final tw = 0.5 + 0.5 * math.sin((t * 3 + phase) * math.pi * 2);
      final r = size.shortestSide * (0.008 + rng.nextDouble() * 0.012) * (0.75 + tw * 0.5);
      FairyArt.star(canvas, Offset(sx, sy), r, 0.55 + tw * 0.45);
    }
  }

  @override
  bool shouldRepaint(covariant _FairyMotionPainter oldDelegate) =>
      oldDelegate.t != t || oldDelegate.palette != palette;
}

// ---------------------------------------------------------------------------
// Drawing primitives shared with the start screen

abstract final class FairyArt {
  static void hill(
    Canvas canvas,
    Size size,
    Color top,
    Color bottom,
    double y, {
    double bulge = 0.08,
  }) {
    final baseY = size.height * y;
    final path = Path()
      ..moveTo(0, baseY + size.height * 0.02)
      ..cubicTo(
        size.width * 0.2,
        baseY - size.height * (0.08 + bulge),
        size.width * 0.45,
        baseY - size.height * (0.02 - bulge * 0.5),
        size.width * 0.62,
        baseY - size.height * 0.05,
      )
      ..cubicTo(
        size.width * 0.78,
        baseY - size.height * 0.09,
        size.width * 0.9,
        baseY - size.height * 0.02,
        size.width,
        baseY - size.height * 0.03,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(
      path,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [top, bottom],
        ).createShader(Rect.fromLTWH(0, baseY - size.height * 0.12, size.width, size.height)),
    );
  }

  static void bushes(Canvas canvas, Size size, Color color, double hillY, int seed) {
    final rng = math.Random(seed * 17 + 3);
    final paint = Paint()..color = color.withValues(alpha: 0.85);
    for (var side = 0; side < 2; side++) {
      final baseX = side == 0 ? size.width * 0.04 : size.width * 0.94;
      final baseY = size.height * (hillY + 0.04 + rng.nextDouble() * 0.05);
      for (var i = 0; i < 4; i++) {
        final r = size.shortestSide * (0.04 + rng.nextDouble() * 0.045);
        canvas.drawCircle(
          Offset(baseX + (i - 1.5) * r * 1.1, baseY + (i.isEven ? 0 : r * 0.35)),
          r,
          paint,
        );
      }
    }
  }

  static void flowers(Canvas canvas, Size size, double hillY, int count, int seed) {
    final rng = math.Random(seed * 13 + 5);
    const petals = <Color>[
      Color(0xFFFFB3D1),
      Color(0xFFFFFFFF),
      Color(0xFFFFD1E8),
      Color(0xFFFFE9A8),
    ];
    for (var i = 0; i < count; i++) {
      final x = size.width * rng.nextDouble();
      final y = size.height * (hillY + 0.03 + rng.nextDouble() * (0.96 - hillY - 0.03));
      final r = size.shortestSide * (0.006 + rng.nextDouble() * 0.006);
      final petal = Paint()..color = petals[rng.nextInt(petals.length)];
      for (var k = 0; k < 5; k++) {
        final a = k * math.pi * 2 / 5;
        canvas.drawCircle(Offset(x + math.cos(a) * r, y + math.sin(a) * r), r * 0.8, petal);
      }
      canvas.drawCircle(Offset(x, y), r * 0.55, Paint()..color = const Color(0xFFFFD54A));
    }
  }

  static void cloud(Canvas canvas, Offset c, double r, double alpha) {
    final paint = Paint()..color = Colors.white.withValues(alpha: alpha);
    final shade = Paint()..color = const Color(0xFFE8D6F0).withValues(alpha: alpha * 0.45);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: c.translate(0, r * 0.35), width: r * 4.2, height: r * 1.3),
        Radius.circular(r),
      ),
      shade,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: c.translate(0, r * 0.25), width: r * 4.2, height: r * 1.2),
        Radius.circular(r),
      ),
      paint,
    );
    canvas.drawCircle(c.translate(-r * 1.1, 0), r * 0.95, paint);
    canvas.drawCircle(c.translate(0, -r * 0.35), r * 1.25, paint);
    canvas.drawCircle(c.translate(r * 1.2, -r * 0.05), r * 0.9, paint);
  }

  static void sun(Canvas canvas, Offset c, double r) {
    canvas.drawCircle(c, r * 2.2, Paint()..color = const Color(0x33FFF0A8));
    canvas.drawCircle(c, r * 1.5, Paint()..color = const Color(0x44FFE58A));
    canvas.drawCircle(c, r, Paint()..color = const Color(0xFFFFE27A));
    canvas.drawCircle(c.translate(-r * 0.25, -r * 0.25), r * 0.45, Paint()..color = const Color(0x66FFFFFF));
  }

  static void rainbow(
    Canvas canvas, {
    required Offset center,
    required double radius,
    required double band,
  }) {
    const colors = <Color>[
      Color(0xFFFF8FA8),
      Color(0xFFFFB37A),
      Color(0xFFFFE07A),
      Color(0xFFA6E68A),
      Color(0xFF8FD0F5),
      Color(0xFFC9A8F0),
    ];
    for (var i = 0; i < colors.length; i++) {
      final r = radius - i * band;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: r),
        math.pi,
        math.pi,
        false,
        Paint()
          ..color = colors[i].withValues(alpha: 0.72)
          ..style = PaintingStyle.stroke
          ..strokeWidth = band,
      );
    }
  }

  static void castle(Canvas canvas, {required Offset anchor, required double height}) {
    final u = height / 10;
    final x = anchor.dx;
    final base = anchor.dy;
    const wall = Color(0xFFF6C3DA);
    const wallShade = Color(0xFFE9A7C6);
    const roof = Color(0xFFE0619A);
    const window = Color(0xFF9B5A8A);

    void tower(double cx, double w, double h, {bool flag = false}) {
      final rect = Rect.fromLTWH(cx - w / 2, base - h, w, h);
      canvas.drawRect(rect, Paint()..color = wall);
      canvas.drawRect(
        Rect.fromLTWH(cx + w * 0.15, base - h, w * 0.35, h),
        Paint()..color = wallShade,
      );
      final roofPath = Path()
        ..moveTo(cx - w * 0.7, base - h)
        ..lineTo(cx, base - h - w * 1.3)
        ..lineTo(cx + w * 0.7, base - h)
        ..close();
      canvas.drawPath(roofPath, Paint()..color = roof);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset(cx, base - h * 0.55), width: w * 0.32, height: w * 0.5),
          Radius.circular(w * 0.16),
        ),
        Paint()..color = window,
      );
      if (flag) {
        final top = Offset(cx, base - h - w * 1.3);
        canvas.drawLine(top, top.translate(0, -u * 0.9), Paint()
          ..color = const Color(0xFF8A5A7A)
          ..strokeWidth = math.max(1.2, u * 0.08));
        final flagPath = Path()
          ..moveTo(top.dx, top.dy - u * 0.9)
          ..lineTo(top.dx + u * 0.7, top.dy - u * 0.65)
          ..lineTo(top.dx, top.dy - u * 0.4)
          ..close();
        canvas.drawPath(flagPath, Paint()..color = const Color(0xFFFF5F7A));
      }
    }

    // Main body with battlements.
    final body = Rect.fromLTWH(x - u * 2.4, base - u * 4.6, u * 4.8, u * 4.6);
    canvas.drawRect(body, Paint()..color = wall);
    for (var i = 0; i < 5; i++) {
      canvas.drawRect(
        Rect.fromLTWH(body.left + i * u * 1.0 + u * 0.1, body.top - u * 0.5, u * 0.6, u * 0.5),
        Paint()..color = wallShade,
      );
    }
    // Door.
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        Rect.fromLTWH(x - u * 0.55, base - u * 1.5, u * 1.1, u * 1.5),
        topLeft: Radius.circular(u * 0.55),
        topRight: Radius.circular(u * 0.55),
      ),
      Paint()..color = window,
    );
    tower(x - u * 2.6, u * 1.5, u * 6.2);
    tower(x + u * 2.6, u * 1.5, u * 6.2);
    tower(x, u * 1.7, u * 7.6, flag: true);
  }

  static void cube(
    Canvas canvas,
    Offset c,
    double s,
    Color color, {
    double angle = 0,
    bool heart = false,
  }) {
    canvas.save();
    canvas.translate(c.dx, c.dy);
    canvas.rotate(angle);
    final d = s * 0.28;
    final front = Rect.fromCenter(center: Offset.zero, width: s, height: s);
    final lighter = Color.lerp(color, Colors.white, 0.38)!;
    final darker = Color.lerp(color, const Color(0xFF6B4A78), 0.32)!;

    final top = Path()
      ..moveTo(front.left, front.top)
      ..lineTo(front.left + d, front.top - d)
      ..lineTo(front.right + d, front.top - d)
      ..lineTo(front.right, front.top)
      ..close();
    final side = Path()
      ..moveTo(front.right, front.top)
      ..lineTo(front.right + d, front.top - d)
      ..lineTo(front.right + d, front.bottom - d)
      ..lineTo(front.right, front.bottom)
      ..close();
    canvas.drawPath(top, Paint()..color = lighter);
    canvas.drawPath(side, Paint()..color = darker);
    canvas.drawRRect(
      RRect.fromRectAndRadius(front, Radius.circular(s * 0.14)),
      Paint()..color = color,
    );
    final glyph = Paint()..color = Colors.white.withValues(alpha: 0.92);
    if (heart) {
      canvas.drawPath(_heartPath(Offset.zero, s * 0.26), glyph);
    } else {
      canvas.drawPath(starPath(Offset.zero, s * 0.3), glyph);
    }
    canvas.restore();
  }

  static void star(Canvas canvas, Offset c, double r, double alpha) {
    canvas.drawCircle(c, r * 2.4, Paint()..color = const Color(0xFFFFF1A8).withValues(alpha: alpha * 0.25));
    canvas.drawPath(starPath(c, r), Paint()..color = const Color(0xFFFFD54A).withValues(alpha: alpha));
  }

  static Path starPath(Offset c, double r) {
    final path = Path();
    for (var i = 0; i < 10; i++) {
      final rr = i.isEven ? r : r * 0.48;
      final a = -math.pi / 2 + i * math.pi / 5;
      final p = c + Offset(math.cos(a) * rr, math.sin(a) * rr);
      if (i == 0) {
        path.moveTo(p.dx, p.dy);
      } else {
        path.lineTo(p.dx, p.dy);
      }
    }
    return path..close();
  }

  static Path _heartPath(Offset c, double s) {
    return Path()
      ..moveTo(c.dx, c.dy + s * 0.9)
      ..cubicTo(c.dx + s * 1.5, c.dy - s * 0.1, c.dx + s * 0.8, c.dy - s * 1.2, c.dx, c.dy - s * 0.4)
      ..cubicTo(c.dx - s * 0.8, c.dy - s * 1.2, c.dx - s * 1.5, c.dy - s * 0.1, c.dx, c.dy + s * 0.9)
      ..close();
  }

  /// Yellow accent strokes fanning out from one side, like the mockup.
  static void accentStrokes(Canvas canvas, Offset c, double len, {bool flip = false}) {
    final paint = Paint()
      ..color = const Color(0xFFFFD54A)
      ..strokeWidth = math.max(2.5, len * 0.14)
      ..strokeCap = StrokeCap.round;
    final dir = flip ? -1.0 : 1.0;
    for (var i = -1; i <= 1; i++) {
      final a = i * 0.42;
      final from = c + Offset(math.cos(a) * len * 0.25 * dir, math.sin(a) * len * 0.25);
      final to = c + Offset(math.cos(a) * len * dir, math.sin(a) * len);
      canvas.drawLine(from, to, paint);
    }
  }
}
