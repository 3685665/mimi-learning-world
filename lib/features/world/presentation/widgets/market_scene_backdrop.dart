import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/theme/app_motion.dart';
import '../../../../domain/models/play_mode.dart';
import '../../data/world_backgrounds.dart';
import '../../data/world_catalog.dart';
import '../../domain/models/world_game_mode.dart';

const _kMarketPlayCream = Color(0xFFFFF3E8);

ColorFilter _desaturateFilter(double amount) {
  if (amount <= 0.001) {
    return const ColorFilter.mode(Colors.transparent, BlendMode.dst);
  }
  final t = amount.clamp(0.0, 1.0);
  final keep = 1 - t;
  return ColorFilter.matrix([
    0.2126 * t + keep,
    0.7152 * t,
    0.0722 * t,
    0,
    0,
    0.2126 * t,
    0.7152 * t + keep,
    0.0722 * t,
    0,
    0,
    0.2126 * t,
    0.7152 * t,
    0.0722 * t + keep,
    0,
    0,
    0,
    0,
    0,
    1,
    0,
  ]);
}

/// Full-bleed watercolor market art with gentle motion (Ken Burns + twinkles).
class MarketSceneBackdrop extends StatefulWidget {
  const MarketSceneBackdrop({
    super.key,
    required this.kind,
    required this.motion,
    this.categoryId,
    this.gameMode,
    this.tintOverride,
    this.clear = false,
    this.assetPath,
  });

  final MarketBackdropKind kind;
  final AppMotion motion;
  final String? categoryId;
  final WorldGameModeId? gameMode;
  final Color? tintOverride;

  /// Full-color plate (no play softening). Used for the START meadow only.
  final bool clear;

  /// When set, uses this bundled JPEG instead of [WorldBackgrounds.resolve].
  final String? assetPath;

  @override
  State<MarketSceneBackdrop> createState() => _MarketSceneBackdropState();
}

class _MarketSceneBackdropState extends State<MarketSceneBackdrop>
    with SingleTickerProviderStateMixin {
  late final AnimationController _clock;
  String? _asset;
  String? _fallbackAsset;

  bool get _animated => !widget.motion.isQuiet;

  @override
  void initState() {
    super.initState();
    _clock = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 22),
    );
    if (_animated) {
      _clock.repeat();
    }
    _resolveAssets();
  }

  @override
  void didUpdateWidget(covariant MarketSceneBackdrop oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.kind != widget.kind ||
        oldWidget.categoryId != widget.categoryId ||
        oldWidget.gameMode != widget.gameMode ||
        oldWidget.assetPath != widget.assetPath) {
      _resolveAssets();
    }
    if (_animated && !_clock.isAnimating) {
      _clock.repeat();
    } else if (!_animated && _clock.isAnimating) {
      _clock.stop();
    }
  }

  Future<void> _resolveAssets() async {
    final cat = widget.categoryId;
    final menuScene = cat != null && cat.isNotEmpty
        ? WorldBackgrounds.categoryMenuSceneAsset(cat)
        : null;
    var primary = widget.assetPath ??
        WorldBackgrounds.resolve(
          kind: widget.kind,
          categoryId: widget.categoryId,
          gameMode: widget.gameMode,
        );
    if (widget.kind == MarketBackdropKind.category &&
        widget.assetPath == null &&
        cat != null &&
        cat.isNotEmpty &&
        primary == WorldCatalog.groupPhotoAsset(cat)) {
      primary = WorldBackgrounds.classicPlayAsset(
        categoryId: cat,
        playMode: PlayMode.explore,
      );
    }
    final fallback = switch (widget.kind) {
      MarketBackdropKind.gameplay => cat != null && cat.isNotEmpty
          ? WorldBackgrounds.categoryAsset(cat)
          : WorldBackgrounds.interiorWide,
      MarketBackdropKind.category =>
        menuScene ?? WorldBackgrounds.interiorWide,
      MarketBackdropKind.home => WorldBackgrounds.storefront,
      MarketBackdropKind.aisleGallery => WorldBackgrounds.interiorWide,
      _ => WorldBackgrounds.interiorWide,
    };
    if (await WorldBackgrounds.assetExists(primary)) {
      if (mounted) {
        setState(() {
          _asset = primary;
          _fallbackAsset = fallback == primary ? null : fallback;
        });
      }
      return;
    }
    if (menuScene != null && await WorldBackgrounds.assetExists(menuScene)) {
      if (mounted) {
        setState(() {
          _asset = menuScene;
          _fallbackAsset = null;
        });
      }
      return;
    }
    if (await WorldBackgrounds.assetExists(fallback)) {
      if (mounted) {
        setState(() {
          _asset = fallback;
          _fallbackAsset = null;
        });
      }
      return;
    }
    if (mounted) {
      setState(() {
        _asset = primary;
        _fallbackAsset = WorldBackgrounds.interiorWide;
      });
    }
  }

  @override
  void dispose() {
    _clock.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final kind = widget.kind;
    final asset = _asset;
    if (asset == null) {
      return const ColoredBox(color: _kMarketPlayCream);
    }
    final tint =
        widget.tintOverride ??
        WorldBackgrounds.categoryTint(widget.categoryId);

    final mode = widget.gameMode;
    // The start plate is only the meadow. Mimi, the sign, and START are separate
    // actors lined up to this image, so the plate must not drift.
    final isStartPlate = kind == MarketBackdropKind.start || widget.clear;
    final focal = WorldBackgrounds.focalAlignment(kind, gameMode: mode);
    final scrim = widget.clear
        ? 0.0
        : WorldBackgrounds.scrimStrength(kind, gameMode: mode);
    final desaturate = widget.clear
        ? 0.0
        : WorldBackgrounds.playDesaturate(kind, gameMode: mode);
    final imageOpacity = widget.clear
        ? 1.0
        : WorldBackgrounds.playImageOpacity(kind, gameMode: mode);
    final pastelVeil = widget.clear
        ? 0.0
        : WorldBackgrounds.playPastelVeil(kind, gameMode: mode);
    final motionScale = WorldBackgrounds.playMotionScale(mode);
    final motionBase = WorldBackgrounds.playMotionBaseScale(mode);

    Widget content = AnimatedBuilder(
      animation: _clock,
      builder: (context, child) {
        final t = _animated ? _clock.value : 0.18;
        final wave = math.sin(t * math.pi * 2);
        final wave2 = math.cos(t * math.pi * 2 * 0.73);
        final scale = isStartPlate ? 1.0 : motionBase + wave * motionScale;
        final dx = isStartPlate ? 0.0 : wave2 * 14;
        final dy = isStartPlate ? 0.0 : wave * 9;

        return Stack(
          fit: StackFit.expand,
          clipBehavior: Clip.hardEdge,
          children: [
            Transform.translate(
              offset: Offset(dx, dy),
              child: Transform.scale(
                scale: scale,
                alignment: focal,
                child: child,
              ),
            ),
            if (widget.motion.showParticles && !isStartPlate)
              CustomPaint(
                painter: _SkyTwinklePainter(
                  t: t,
                  strength: widget.motion.particleStrength,
                ),
                size: Size.infinite,
              ),
          ],
        );
      },
      child: _BackdropImage(
        asset: asset,
        fallbackAsset: _fallbackAsset,
        focal: focal,
        desaturate: desaturate,
        opacity: imageOpacity,
      ),
    );

    return Stack(
      fit: StackFit.expand,
      children: [
        content,
        IgnorePointer(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.white.withValues(alpha: scrim * 0.35),
                  Colors.transparent,
                  const Color(0xFFFFF3E8).withValues(alpha: scrim),
                  const Color(0xFF3D323C).withValues(alpha: scrim * 0.12),
                ],
                stops: const [0, 0.35, 0.78, 1],
              ),
            ),
          ),
        ),
        if (tint != null && !widget.clear)
          IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0.45, 1],
                  colors: [
                    tint.withValues(alpha: 0),
                    tint.withValues(alpha: 0.16),
                  ],
                ),
              ),
            ),
          ),
        if (pastelVeil > 0)
          IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0.08, 0.55, 1],
                  colors: [
                    Colors.white.withValues(alpha: pastelVeil * 0.55),
                    _kMarketPlayCream.withValues(alpha: pastelVeil * 0.42),
                    _kMarketPlayCream.withValues(alpha: pastelVeil * 0.65),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _BackdropImage extends StatelessWidget {
  const _BackdropImage({
    required this.asset,
    required this.fallbackAsset,
    required this.focal,
    required this.desaturate,
    required this.opacity,
  });

  final String asset;
  final String? fallbackAsset;
  final Alignment focal;
  final double desaturate;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    Widget wrapEffects(Widget child) {
      var layer = child;
      if (desaturate > 0.001) {
        layer = ColorFiltered(
          colorFilter: _desaturateFilter(desaturate),
          child: layer,
        );
      }
      if (opacity < 0.999) {
        layer = Opacity(opacity: opacity, child: layer);
      }
      return layer;
    }

    return wrapEffects(
      Image.asset(
        asset,
        fit: BoxFit.cover,
        alignment: focal,
        filterQuality: FilterQuality.medium,
        errorBuilder: (_, _, _) {
          final fb = fallbackAsset;
          if (fb != null && fb != asset) {
            return Image.asset(fb, fit: BoxFit.cover, alignment: focal);
          }
          return ColoredBox(
            color: _kMarketPlayCream,
            child: Center(
              child: Icon(
                Icons.storefront_rounded,
                size: 96,
                color: Colors.brown.withValues(alpha: 0.25),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SkyTwinklePainter extends CustomPainter {
  const _SkyTwinklePainter({required this.t, required this.strength});

  final double t;
  final double strength;

  @override
  void paint(Canvas canvas, Size size) {
    final rng = math.Random(19);
    final count = (10 * strength.clamp(0.35, 1.45)).round();
    for (var i = 0; i < count; i++) {
      final phase = rng.nextDouble();
      final tw = 0.4 + 0.6 * math.sin((t * 2.5 + phase) * math.pi * 2);
      final x = size.width * rng.nextDouble();
      final y = size.height * (0.04 + rng.nextDouble() * 0.42);
      final paint = Paint()
        ..color = Colors.white.withValues(alpha: tw * 0.35 * strength);
      _star(canvas, Offset(x, y), 2.5 + tw * 2, paint);
    }
  }

  void _star(Canvas canvas, Offset c, double r, Paint paint) {
    final path = Path()
      ..moveTo(c.dx, c.dy - r)
      ..quadraticBezierTo(c.dx, c.dy, c.dx + r, c.dy)
      ..quadraticBezierTo(c.dx, c.dy, c.dx, c.dy + r)
      ..quadraticBezierTo(c.dx, c.dy, c.dx - r, c.dy)
      ..quadraticBezierTo(c.dx, c.dy, c.dx, c.dy - r)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _SkyTwinklePainter oldDelegate) =>
      oldDelegate.t != t || oldDelegate.strength != strength;
}
