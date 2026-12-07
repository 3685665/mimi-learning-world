import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_motion.dart';
import '../../core/theme/play_typography.dart';

/// User-selected free LottieFiles animations (see assets/lottie/LICENSE.txt).
abstract final class CelebrationLottieAssets {
  static const pool = <String>[
    'assets/lottie/fireworks_teal_red.lottie',
    'assets/lottie/celebration_01.lottie',
    'assets/lottie/celebration_02.lottie',
    'assets/lottie/animation_celebrate.lottie',
    'assets/lottie/pink_confetti.lottie',
    'assets/lottie/confetti.lottie',
    'assets/lottie/free_fireworks.lottie',
    'assets/lottie/balloons_flying_up.lottie',
    'assets/lottie/ribbon_celebration.lottie',
    'assets/lottie/celebrations_animation.lottie',
    'assets/lottie/celebration_0101ft.lottie',
  ];

  static final _deck = <String>[];
  static final _rng = math.Random();
  static var _warmStarted = false;

  /// Cycles through every file in [pool] before any repeat (fair shuffle deck).
  static String pick([math.Random? random]) {
    if (_deck.isEmpty) {
      _deck.addAll(pool);
      _deck.shuffle(random ?? _rng);
    }
    return _deck.removeLast();
  }

  /// Decode all celebration files once so slow assets (e.g. balloons) still show.
  static Future<void> warmUp() async {
    if (_warmStarted) {
      return;
    }
    _warmStarted = true;
    for (final path in pool) {
      try {
        await AssetLottie(path).load();
      } catch (_) {
        // Runtime errorBuilder handles missing/broken files.
      }
    }
  }
}

/// Full-screen win FX with a centered praise ribbon (match-style celebration).
abstract final class CelebrationScreenFx {
  static void Function()? _dismissActive;

  /// Removes the celebration overlay early (e.g. before the next match round).
  static void dismissActive() {
    _dismissActive?.call();
    _dismissActive = null;
  }

  static Future<void> run(
    BuildContext context, {
    required AppMotion motion,
    required bool intense,
    required String message,
  }) async {
    if (motion.isQuiet) {
      return;
    }
    unawaited(CelebrationLottieAssets.warmUp());
    final overlay = Overlay.maybeOf(context, rootOverlay: true);
    if (overlay == null) {
      return;
    }

    final completer = Completer<void>();
    late OverlayEntry entry;
    void finishFx() {
      if (_dismissActive == finishFx) {
        _dismissActive = null;
      }
      entry.remove();
      if (!completer.isCompleted) {
        completer.complete();
      }
    }

    entry = OverlayEntry(
      builder: (ctx) => _CelebrationFxLayer(
        motion: motion,
        intense: intense,
        message: message,
        onDone: finishFx,
      ),
    );
    overlay.insert(entry);
    _dismissActive = finishFx;

    final watchdog = motion.isQuiet
        ? Duration.zero
        : intense
            ? motion.celebrateBurstBig + const Duration(seconds: 2)
            : motion.celebrateBurst + const Duration(seconds: 2);
    if (watchdog > Duration.zero) {
      unawaited(
        Future<void>.delayed(watchdog, () {
          if (!completer.isCompleted) {
            finishFx();
          }
        }),
      );
    }

    await completer.future;
  }
}

class _CelebrationFxLayer extends StatefulWidget {
  const _CelebrationFxLayer({
    required this.motion,
    required this.intense,
    required this.message,
    required this.onDone,
  });

  final AppMotion motion;
  final bool intense;
  final String message;
  final VoidCallback onDone;

  @override
  State<_CelebrationFxLayer> createState() => _CelebrationFxLayerState();
}

class _CelebrationFxLayerState extends State<_CelebrationFxLayer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _clock;
  late final String _lottieAsset;
  late final math.Random _rand;
  var _playbackStarted = false;

  @override
  void initState() {
    super.initState();
    _rand = math.Random();
    _lottieAsset = CelebrationLottieAssets.pick(_rand);
    _clock = AnimationController(vsync: this);
  }

  @override
  void dispose() {
    _clock.dispose();
    super.dispose();
  }

  void _startPlayback(LottieComposition composition) {
    if (_playbackStarted || !mounted) {
      return;
    }
    _playbackStarted = true;

    final cap = widget.intense
        ? widget.motion.celebrateBurstBig
        : widget.motion.celebrateBurst;
    final playDuration = composition.duration <= cap
        ? composition.duration
        : cap;

    _runClock(playDuration);
  }

  void _runClock(Duration duration) {
    if (duration <= Duration.zero) {
      widget.onDone();
      return;
    }
    _clock
      ..duration = duration
      ..forward(from: 0).whenComplete(() {
        if (mounted) {
          widget.onDone();
        }
      });
  }

  void _fallbackPlayback() {
    if (_playbackStarted || !mounted) {
      return;
    }
    _playbackStarted = true;
    _runClock(
      widget.intense
          ? widget.motion.celebrateBurstBig
          : widget.motion.celebrateBurst,
    );
  }

  double _interval(double start, double end) {
    final v = _clock.value;
    if (v <= start) {
      return 0;
    }
    if (v >= end) {
      return 1;
    }
    return (v - start) / (end - start);
  }

  @override
  Widget build(BuildContext context) {
    final type = Theme.of(context).extension<PlayTypography>();
    final titleStyle = type?.sectionTitle.copyWith(
          color: const Color(0xFF4A3528),
          fontSize: widget.intense ? 36 : 30,
          letterSpacing: 0.4,
          shadows: const [
            Shadow(
              color: Color(0x88FFF8F2),
              blurRadius: 10,
              offset: Offset(0, 1),
            ),
          ],
        ) ??
        TextStyle(
          fontSize: widget.intense ? 36 : 30,
          fontWeight: FontWeight.w700,
          color: const Color(0xFF4A3528),
        );

    final ribbonT = Curves.easeOutBack.transform(_interval(0.04, 0.38));
    final dimT = Curves.easeOutCubic.transform(_interval(0, 0.22));
    final showFx = widget.motion.showParticles;
    final fxOpacity =
        (0.45 + widget.motion.particleStrength * 0.55).clamp(0.0, 1.0);

    return IgnorePointer(
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (showFx)
            RepaintBoundary(
              child: Opacity(
                opacity: fxOpacity,
                child: Transform.scale(
                  scale: widget.intense ? 1.08 : 1.0,
                  child: Lottie.asset(
                    _lottieAsset,
                    controller: _clock,
                    fit: BoxFit.cover,
                    repeat: false,
                    onLoaded: _startPlayback,
                    errorBuilder: (context, error, stackTrace) {
                      WidgetsBinding.instance.addPostFrameCallback(
                        (_) => _fallbackPlayback(),
                      );
                      return const SizedBox.shrink();
                    },
                  ),
                ),
              ),
            )
          else
            _CelebrationFxPlaybackStarter(onStart: _fallbackPlayback),
          Opacity(
            opacity: dimT * 0.52,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(0, -0.04),
                  radius: 1.15,
                  colors: [
                    AppColors.softYellow.withValues(alpha: 0.55),
                    AppColors.blush.withValues(alpha: 0.45),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Center(
            child: Transform.translate(
              offset: Offset(0, (1 - ribbonT) * 42),
              child: Opacity(
                opacity: ribbonT.clamp(0.0, 1.0),
                child: Transform.scale(
                  scale: 0.62 + ribbonT * 0.38,
                  child: _CelebrationPraiseRibbon(
                    title: widget.message,
                    titleStyle: titleStyle,
                    intense: widget.intense,
                    shimmer: _interval(0.32, 0.78),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Starts the ribbon timeline when particles are off (no Lottie load callback).
class _CelebrationFxPlaybackStarter extends StatefulWidget {
  const _CelebrationFxPlaybackStarter({required this.onStart});

  final VoidCallback onStart;

  @override
  State<_CelebrationFxPlaybackStarter> createState() =>
      _CelebrationFxPlaybackStarterState();
}

class _CelebrationFxPlaybackStarterState
    extends State<_CelebrationFxPlaybackStarter> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => widget.onStart());
  }

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class _CelebrationPraiseRibbon extends StatelessWidget {
  const _CelebrationPraiseRibbon({
    required this.title,
    required this.titleStyle,
    required this.intense,
    required this.shimmer,
  });

  final String title;
  final TextStyle titleStyle;
  final bool intense;
  final double shimmer;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _RibbonPainter(intense: intense, shimmer: shimmer),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          intense ? 44 : 34,
          intense ? 22 : 18,
          intense ? 44 : 34,
          intense ? 26 : 22,
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: intense ? 380 : 340),
          child: Text(
            title,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: titleStyle,
          ),
        ),
      ),
    );
  }
}

class _RibbonPainter extends CustomPainter {
  const _RibbonPainter({required this.intense, required this.shimmer});

  final bool intense;
  final double shimmer;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final r = RRect.fromRectAndRadius(
      rect,
      Radius.circular(intense ? 32 : 28),
    );
    canvas.drawShadow(
      Path()..addRRect(r),
      AppColors.lavender.withValues(alpha: 0.48),
      16,
      false,
    );
    canvas.drawRRect(
      r,
      Paint()
        ..shader = ui.Gradient.linear(
          rect.topLeft,
          rect.bottomRight,
          [
            const Color(0xFFFFF8F2),
            AppColors.peach.withValues(alpha: 0.48),
            const Color(0xFFFFF8F2),
          ],
        ),
    );
    if (shimmer > 0 && shimmer < 1) {
      final sx = rect.width * (-0.2 + shimmer * 1.4);
      canvas.drawRect(
        Rect.fromLTWH(sx, 0, rect.width * 0.24, rect.height),
        Paint()
          ..shader = ui.Gradient.linear(
            Offset(sx, 0),
            Offset(sx + rect.width * 0.24, 0),
            [
              Colors.transparent,
              Colors.white.withValues(alpha: 0.6),
              Colors.transparent,
            ],
          ),
      );
    }
    canvas.drawRRect(
      r,
      Paint()
        ..color = AppColors.softYellow.withValues(alpha: 0.68)
        ..style = PaintingStyle.stroke
        ..strokeWidth = intense ? 3.4 : 2.8,
    );
  }

  @override
  bool shouldRepaint(covariant _RibbonPainter oldDelegate) =>
      oldDelegate.intense != intense || oldDelegate.shimmer != shimmer;
}

/// In-stack full-screen burst (start screen, intro) — lighter than [CelebrationScreenFx].
class CelebrationBurst extends StatefulWidget {
  const CelebrationBurst({super.key, required this.motion, this.big = false});

  final AppMotion motion;
  final bool big;

  @override
  State<CelebrationBurst> createState() => _CelebrationBurstState();
}

class _CelebrationBurstState extends State<CelebrationBurst>
    with SingleTickerProviderStateMixin {
  late final AnimationController _clock;
  late final String _lottieAsset;
  var _playbackStarted = false;

  @override
  void initState() {
    super.initState();
    _lottieAsset = CelebrationLottieAssets.pick();
    _clock = AnimationController(vsync: this);
    if (widget.motion.isQuiet) {
      _clock.value = 1;
    }
  }

  @override
  void dispose() {
    _clock.dispose();
    super.dispose();
  }

  void _startPlayback(LottieComposition composition) {
    if (_playbackStarted || !mounted || widget.motion.isQuiet) {
      return;
    }
    _playbackStarted = true;
    final cap = widget.big
        ? widget.motion.celebrateBurstBig
        : widget.motion.celebrateBurst;
    _clock
      ..duration =
          composition.duration <= cap ? composition.duration : cap
      ..forward(from: 0);
  }

  double _interval(double start, double end) {
    final v = _clock.value;
    if (v <= start) {
      return 0;
    }
    if (v >= end) {
      return 1;
    }
    return (v - start) / (end - start);
  }

  @override
  Widget build(BuildContext context) {
    if (widget.motion.isQuiet) {
      return const SizedBox.shrink();
    }
    final glow = Curves.easeOut.transform(_interval(0, 0.35));
    final showFx = widget.motion.showParticles;
    final fxOpacity =
        (0.4 + widget.motion.particleStrength * 0.5).clamp(0.0, 1.0);

    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _clock,
        builder: (context, _) {
          return Stack(
            fit: StackFit.expand,
            children: [
              Opacity(
                opacity: glow * 0.45,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      center: const Alignment(0, -0.08),
                      radius: 1.05,
                      colors: [
                        AppColors.softYellow.withValues(alpha: 0.55),
                        AppColors.blush.withValues(alpha: 0.35),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
              if (showFx)
                RepaintBoundary(
                  child: Opacity(
                    opacity: fxOpacity,
                    child: Transform.scale(
                      scale: widget.big ? 1.06 : 0.98,
                      child: Lottie.asset(
                        _lottieAsset,
                        controller: _clock,
                        fit: BoxFit.cover,
                        repeat: false,
                        onLoaded: _startPlayback,
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
