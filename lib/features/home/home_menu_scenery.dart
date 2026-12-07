import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/theme/app_motion.dart';
import '../../shared/widgets/fairy_backdrop.dart';
import 'home_menu_reference_layout.dart';
import '../world/data/world_backgrounds.dart';
import '../world/presentation/widgets/market_scene_backdrop.dart';

/// Sweet meadow sky behind the habitat menu: clouds, sun, grass, and flowers.
class HomeMenuScenery extends StatefulWidget {
  const HomeMenuScenery({super.key, required this.motion});

  final AppMotion motion;

  /// Matches [HomeMenuPlateBackdrop] sky wash when the plate image loads.
  static const baseColor = HomeMenuPlateBackdrop.baseColor;

  @override
  State<HomeMenuScenery> createState() => _HomeMenuSceneryState();
}

class _HomeMenuSceneryState extends State<HomeMenuScenery>
    with SingleTickerProviderStateMixin {
  AnimationController? _drift;

  @override
  void initState() {
    super.initState();
    if (!widget.motion.isQuiet) {
      _drift = AnimationController(
        vsync: this,
        duration: const Duration(seconds: 56),
      )..repeat();
    }
  }

  @override
  void didUpdateWidget(covariant HomeMenuScenery oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.motion.isQuiet && _drift != null) {
      _drift!.stop();
    } else if (!widget.motion.isQuiet && _drift == null) {
      _drift = AnimationController(
        vsync: this,
        duration: const Duration(seconds: 56),
      )..repeat();
    }
  }

  @override
  void dispose() {
    _drift?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Widget painted(double drift) {
      return ColoredBox(
        color: _SweetMenuSkyPainter.skyTop,
        child: CustomPaint(
          painter: _SweetMenuSkyPainter(drift: drift),
          child: const SizedBox.expand(),
        ),
      );
    }

    if (_drift == null) {
      return painted(0);
    }
    return AnimatedBuilder(
      animation: _drift!,
      builder: (context, _) => painted(_drift!.value),
    );
  }
}

/// Storybook sky for the habitat menu. The card grid covers the middle, so
/// the sun, clouds, and leaves sit in the top band and the meadow in the
/// footer band — those are the parts a child actually sees.
class _SweetMenuSkyPainter extends CustomPainter {
  const _SweetMenuSkyPainter({required this.drift});

  final double drift;

  static const skyTop = Color(0xFF7EC8F8);

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final t = drift * math.pi * 2;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            skyTop,
            Color(0xFFB9E6FC),
            Color(0xFFF6D4EA),
            Color(0xFFFFF4E8),
            Color(0xFFDDF3C6),
            Color(0xFF6FBE62),
          ],
          stops: [0, 0.12, 0.26, 0.58, 0.86, 1],
        ).createShader(rect),
    );

    FairyArt.sun(
      canvas,
      Offset(size.width * 0.9, size.height * 0.055),
      size.height * 0.045,
    );
    FairyArt.rainbow(
      canvas,
      center: Offset(size.width * 0.16, size.height * 0.11),
      radius: size.height * 0.09,
      band: size.height * 0.008,
    );

    const clouds = <(double, double, double)>[
      (0.22, 0.04, 0.03),
      (0.48, 0.075, 0.024),
      (0.7, 0.038, 0.028),
      (0.06, 0.085, 0.02),
    ];
    for (final (x, y, r) in clouds) {
      final dx = math.sin(t + x * 8) * 0.012;
      FairyArt.cloud(
        canvas,
        Offset(size.width * (x + dx), size.height * y),
        size.height * r,
        0.96,
      );
    }

    _leaves(canvas, size);
    _heart(
      canvas,
      Offset(size.width * (0.055 + math.sin(t) * 0.004), size.height * 0.055),
      size.height * 0.016,
      const Color(0xFFFF8FB8),
    );
    _heart(
      canvas,
      Offset(size.width * (0.78 + math.cos(t) * 0.004), size.height * 0.09),
      size.height * 0.012,
      const Color(0xFFFFC0D8),
    );

    FairyArt.hill(
      canvas,
      size,
      const Color(0xFFC8ECA8),
      const Color(0xFFB5E294),
      0.875,
      bulge: 0.07,
    );
    FairyArt.hill(
      canvas,
      size,
      const Color(0xFF8ED37A),
      const Color(0xFF6FBE62),
      0.93,
      bulge: -0.04,
    );
    FairyArt.hill(
      canvas,
      size,
      const Color(0xFF74C266),
      const Color(0xFF4EAA52),
      0.975,
      bulge: 0.05,
    );
    FairyArt.flowers(canvas, size, 0.86, 26, 4);
    _daisies(canvas, size);
  }

  void _leaves(Canvas canvas, Size size) {
    final stem = Paint()
      ..color = const Color(0xFF8A6A48)
      ..strokeWidth = math.max(2, size.height * 0.007)
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset.zero,
      Offset(size.width * 0.14, size.height * 0.015),
      stem,
    );
    canvas.drawLine(
      Offset(size.width * 0.07, size.height * 0.01),
      Offset(size.width * 0.09, size.height * 0.07),
      stem,
    );
    const greens = <Color>[
      Color(0xFF7BC96A),
      Color(0xFFA8E08A),
      Color(0xFF5EAE55),
      Color(0xFF8FD37C),
    ];
    const spots = <(double, double, double)>[
      (0.02, 0.018, 0.03),
      (0.055, 0.012, 0.034),
      (0.095, 0.028, 0.026),
      (0.135, 0.012, 0.022),
      (0.075, 0.055, 0.02),
    ];
    for (var i = 0; i < spots.length; i++) {
      final (x, y, r) = spots[i];
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(size.width * x, size.height * y),
          width: size.height * r * 2.4,
          height: size.height * r * 1.5,
        ),
        Paint()..color = greens[i % greens.length],
      );
    }
  }

  void _daisies(Canvas canvas, Size size) {
    const petals = <Color>[
      Color(0xFFFFFFFF),
      Color(0xFFFFB7D5),
      Color(0xFFFFE7A0),
      Color(0xFFFFC4DE),
    ];
    const spots = <(double, double, double)>[
      (0.08, 0.93, 0.018),
      (0.18, 0.97, 0.014),
      (0.32, 0.925, 0.016),
      (0.46, 0.965, 0.02),
      (0.58, 0.93, 0.015),
      (0.72, 0.97, 0.017),
      (0.86, 0.94, 0.016),
      (0.95, 0.975, 0.013),
    ];
    for (var i = 0; i < spots.length; i++) {
      final (x, y, r) = spots[i];
      _daisy(
        canvas,
        Offset(size.width * x, size.height * y),
        size.height * r,
        petals[i % petals.length],
      );
    }
  }

  void _daisy(Canvas canvas, Offset c, double r, Color petal) {
    final paint = Paint()..color = petal;
    for (var k = 0; k < 8; k++) {
      final a = k * math.pi / 4;
      canvas.drawCircle(
        Offset(c.dx + math.cos(a) * r, c.dy + math.sin(a) * r * 0.7),
        r * 0.7,
        paint,
      );
    }
    canvas.drawCircle(c, r * 0.42, Paint()..color = const Color(0xFFFFD54A));
  }

  void _heart(Canvas canvas, Offset c, double s, Color color) {
    final path = Path()
      ..moveTo(0, 0.35)
      ..cubicTo(-0.95, -0.2, -0.55, -1.05, 0, -0.4)
      ..cubicTo(0.55, -1.05, 0.95, -0.2, 0, 0.35)
      ..close();
    canvas.save();
    canvas.translate(c.dx, c.dy);
    canvas.scale(s);
    canvas.drawPath(path, Paint()..color = color);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _SweetMenuSkyPainter oldDelegate) =>
      oldDelegate.drift != drift;
}

/// Quiet menu backdrop: neutral base, bright card stage, faint edge tints only.
class _SimpleHomeMenuBackdropPainter extends CustomPainter {
  const _SimpleHomeMenuBackdropPainter();

  static const _top = Color(0xFFF2F5F9);
  static const _mid = Color(0xFFFAFAF8);
  static const _bottom = Color(0xFFF4F3EF);

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width <= 0 || size.height <= 0) return;
    final rect = Offset.zero & size;

    canvas.drawRect(
      rect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [_top, _mid, _bottom],
          stops: [0, 0.5, 1],
        ).createShader(rect),
    );

    final stage = Offset(size.width * 0.5, size.height * 0.4);
    final stageR = math.max(size.width, size.height) * 0.58;
    canvas.drawCircle(
      stage,
      stageR,
      Paint()
        ..shader = RadialGradient(
          center: Alignment.center,
          radius: 1,
          colors: [
            Colors.white.withValues(alpha: 0.72),
            Colors.white.withValues(alpha: 0.18),
            Colors.transparent,
          ],
          stops: const [0, 0.45, 1],
        ).createShader(Rect.fromCircle(center: stage, radius: stageR)),
    );

    _mist(
      canvas,
      Offset(size.width * 0.04, size.height * 0.1),
      size.shortestSide * 0.38,
      const Color(0xFFC5D9EE),
      0.055,
    );
    _mist(
      canvas,
      Offset(size.width * 0.97, size.height * 0.14),
      size.shortestSide * 0.32,
      const Color(0xFFE4D6EF),
      0.045,
    );
    _mist(
      canvas,
      Offset(size.width * 0.88, size.height * 0.92),
      size.shortestSide * 0.36,
      const Color(0xFFD5E8D8),
      0.05,
    );

    final dockBand = Rect.fromLTWH(
      0,
      size.height * 0.8,
      size.width,
      size.height * 0.2,
    );
    canvas.drawRect(
      dockBand,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.transparent,
            _bottom.withValues(alpha: 0.65),
          ],
        ).createShader(dockBand),
    );
  }

  void _mist(
    Canvas canvas,
    Offset center,
    double radius,
    Color color,
    double alpha,
  ) {
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = color.withValues(alpha: alpha)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, radius * 0.42),
    );
  }

  @override
  bool shouldRepaint(covariant _SimpleHomeMenuBackdropPainter oldDelegate) =>
      false;
}

/// Habitat menu plate, or a category watercolor when [categoryId] is set.
class HomeMenuPlateBackdrop extends StatelessWidget {
  const HomeMenuPlateBackdrop({
    super.key,
    required this.motion,
    this.categoryId,
    this.simple = false,
  });

  final AppMotion motion;
  final String? categoryId;

  /// When true, a soft wash behind category cards (no meadow plate art).
  final bool simple;

  static const baseColor = Color(0xFFFAFAF8);

  /// Calm meadow wash for the simplified home menu (cards sit on a light scrim).
  static const calmMenuAsset =
      'assets/clothes/images/ui/menu_calm_backdrop.jpg';

  /// Full-width watercolor: sky and meadow at the edges, open glade in the middle.
  static const mainMenuAsset =
      'assets/clothes/images/ui/menu_reference_backdrop.jpg';

  @override
  Widget build(BuildContext context) {
    final cat = categoryId;
    if (cat != null && cat.isNotEmpty) {
      return SizedBox.expand(
        child: MarketSceneBackdrop(
          kind: MarketBackdropKind.category,
          categoryId: cat,
          motion: motion,
        ),
      );
    }
    if (!simple) {
      return LayoutBuilder(
        builder: (context, constraints) {
          final screen = Size(constraints.maxWidth, constraints.maxHeight);
          if (screen.width <= 0 || screen.height <= 0) {
            return ColoredBox(color: baseColor);
          }
          final plate = HomeMenuReferenceLayout.plateRect(screen);
          return ColoredBox(
            color: baseColor,
            child: ClipRect(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Positioned.fromRect(
                    rect: plate,
                    child: Image.asset(
                      mainMenuAsset,
                      fit: BoxFit.fill,
                      filterQuality: FilterQuality.high,
                      errorBuilder: (_, _, _) => HomeMenuScenery(motion: motion),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    }
    return const _CalmHomeMenuBackdrop();
  }
}

/// Main home menu: calm watercolor plate + light scrim so cards stay readable.
class _CalmHomeMenuBackdrop extends StatelessWidget {
  const _CalmHomeMenuBackdrop();

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: HomeMenuPlateBackdrop.baseColor,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            HomeMenuPlateBackdrop.calmMenuAsset,
            fit: BoxFit.cover,
            alignment: const Alignment(0.5, 0.36),
            filterQuality: FilterQuality.medium,
            errorBuilder: _calmBackdropError,
          ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0x33FFFFFF),
                  Color(0x52FFFFFF),
                  Color(0x40FFFFFF),
                ],
                stops: [0, 0.42, 1],
              ),
            ),
          ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(0.5, 0.38),
                radius: 0.92,
                colors: [
                  Color(0x66FFFFFF),
                  Color(0x24FFFFFF),
                  Color(0x00FFFFFF),
                ],
                stops: [0, 0.55, 1],
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _calmBackdropError(
    BuildContext context,
    Object error,
    StackTrace? stackTrace,
  ) {
    return const CustomPaint(
      painter: _SimpleHomeMenuBackdropPainter(),
      child: SizedBox.expand(),
    );
  }
}
