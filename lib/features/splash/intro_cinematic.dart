import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/l10n/generated/app_localizations.dart';
import '../../core/theme/app_motion.dart';
import '../../data/catalogs/category_previews.dart';
import '../../domain/models/mimi_mood.dart';
import '../../domain/models/play_mode.dart';
import '../world/data/world_backgrounds.dart';
import '../world/presentation/widgets/market_scene_backdrop.dart';
import '../../shared/widgets/celebration_screen_fx.dart';
import '../../shared/widgets/home_atmosphere.dart' show CandyTitle, SweetBob;
import '../../shared/widgets/mimi_bunny.dart';
import '../../shared/widgets/picker_illustration.dart';
import '../game/play_toys.dart';
import '../home/world_play.dart' show PlayModeStyle;

/// Short game-themed motion when there is no `assets/video/opening.mp4` yet.
class IntroCinematic extends StatefulWidget {
  const IntroCinematic({
    super.key,
    required this.motion,
    required this.onFinished,
  });

  final AppMotion motion;
  final VoidCallback onFinished;

  static const duration = Duration(milliseconds: 7800);

  @override
  State<IntroCinematic> createState() => _IntroCinematicState();
}

class _IntroCinematicState extends State<IntroCinematic>
    with SingleTickerProviderStateMixin {
  late final AnimationController _clock;

  @override
  void initState() {
    super.initState();
    _clock = AnimationController(vsync: this, duration: IntroCinematic.duration)
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          widget.onFinished();
        }
      });
    if (widget.motion.isQuiet) {
      _clock.value = 1;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        widget.onFinished();
      });
    } else {
      _clock.forward();
    }
  }

  @override
  void dispose() {
    _clock.dispose();
    super.dispose();
  }

  double _interval(double start, double end) {
    final t = _clock.value;
    if (t <= start) {
      return 0;
    }
    if (t >= end) {
      return 1;
    }
    return ((t - start) / (end - start)).clamp(0.0, 1.0);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final motion = widget.motion;
    final sky = Curves.easeOutCubic.transform(_interval(0, 0.18));
    final mimi = Curves.easeOutBack.transform(_interval(0.08, 0.38));
    final tagline = Curves.easeOutCubic.transform(_interval(0.62, 0.88));
    final burst = _interval(0.48, 0.72) > 0.05;

    final modes = PlayMode.values;
    final size = MediaQuery.sizeOf(context);
    final orbit = size.shortestSide * 0.34;

    return Stack(
      fit: StackFit.expand,
      children: [
        Opacity(
          opacity: sky.clamp(0.0, 1.0),
          child: MarketSceneBackdrop(
            kind: MarketBackdropKind.start,
            motion: motion,
          ),
        ),
        if (burst) CelebrationBurst(motion: motion, big: true),
        ...[
          for (final (index, mode) in modes.indexed)
            _OrbitingToy(
              progress: _clock,
              start: 0.22 + index * 0.09,
              end: 0.58 + index * 0.04,
              angle: -math.pi / 2 + index * (math.pi * 2 / modes.length),
              radius: orbit,
              itemId: CategoryPreviews.forPlayMode(mode),
              tint: PlayModeStyle.of(context, mode).color,
              motion: motion,
              seed: index,
            ),
        ],
        Center(
          child: Opacity(
            opacity: mimi.clamp(0.0, 1.0),
            child: Transform.scale(
              scale: 0.55 + 0.45 * mimi,
              child: Transform.translate(
                offset: Offset(0, (1 - mimi) * 36),
                child: SweetBob(
                  motion: motion,
                  amplitude: 8,
                  child: MimiBunny(
                    mood: MimiMood.celebrating,
                    motion: motion,
                    size: (size.height * 0.28).clamp(120.0, 200.0),
                  ),
                ),
              ),
            ),
          ),
        ),
        SafeArea(
          child: Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 28),
              child: Opacity(
                opacity: tagline.clamp(0.0, 1.0),
                child: Transform.translate(
                  offset: Offset(0, (1 - tagline) * 18),
                  child: CandyTitle(label: l10n.appTitle, motion: motion),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _OrbitingToy extends StatelessWidget {
  const _OrbitingToy({
    required this.progress,
    required this.start,
    required this.end,
    required this.angle,
    required this.radius,
    required this.itemId,
    required this.tint,
    required this.motion,
    required this.seed,
  });

  final Animation<double> progress;
  final double start;
  final double end;
  final double angle;
  final double radius;
  final String itemId;
  final Color tint;
  final AppMotion motion;
  final int seed;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: progress,
      builder: (context, child) {
        final t = Curves.easeOutCubic.transform(
          progress.value <= start
              ? 0
              : progress.value >= end
              ? 1
              : ((progress.value - start) / (end - start)).clamp(0.0, 1.0),
        );
        final fade = (math.sin(t * math.pi)).clamp(0.0, 1.0);
        final r = radius * (0.72 + 0.28 * t);
        final center = Offset(
          MediaQuery.sizeOf(context).width / 2 + math.cos(angle) * r,
          MediaQuery.sizeOf(context).height * 0.46 + math.sin(angle) * r * 0.55,
        );
        return Positioned(
          left: center.dx - 36,
          top: center.dy - 36,
          child: Opacity(
            opacity: fade,
            child: Transform.scale(
              scale: 0.65 + 0.35 * t,
              child: child,
            ),
          ),
        );
      },
      child: PickerIllustration(
        itemId: itemId,
        size: 72,
        motion: motion,
        tint: tint,
        seed: seed,
      ),
    );
  }
}
