import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/accessibility/settings_scope.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_motion.dart';
import '../../domain/models/mimi_mood.dart';
import '../../shared/widgets/home_atmosphere.dart' show SweetBob;
import '../world/data/world_backgrounds.dart';
import '../world/presentation/widgets/market_scene_backdrop.dart';
import '../../shared/widgets/mimi_bunny.dart';
import '../../shared/widgets/storybook_decor.dart';

/// Full-screen title card after the opening clip — Mimi, title, then menu.
class OpeningBrandScreen extends StatefulWidget {
  const OpeningBrandScreen({
    super.key,
    required this.onFinished,
    this.presentation = OpeningBrandPresentation.cinematic,
    this.allowSkip = false,
    this.skipKey,
  });

  final VoidCallback onFinished;
  final OpeningBrandPresentation presentation;
  final bool allowSkip;
  final Key? skipKey;

  static const cinematicDuration = Duration(milliseconds: 3400);
  static const cinematicHold = Duration(milliseconds: 1000);
  static const quickDuration = Duration(milliseconds: 880);
  static const quickHold = Duration(milliseconds: 420);

  @override
  State<OpeningBrandScreen> createState() => _OpeningBrandScreenState();
}

enum OpeningBrandPresentation { cinematic, quick }

class _OpeningBrandScreenState extends State<OpeningBrandScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _intro;
  late final CurvedAnimation _hop;
  late final CurvedAnimation _title;
  late final CurvedAnimation _glow;
  late final CurvedAnimation _backdrop;
  var _finished = false;
  Timer? _holdTimer;

  bool get _cinematic =>
      widget.presentation == OpeningBrandPresentation.cinematic;

  Duration get _duration =>
      _cinematic ? OpeningBrandScreen.cinematicDuration : OpeningBrandScreen.quickDuration;

  Duration get _holdAfter =>
      _cinematic ? OpeningBrandScreen.cinematicHold : OpeningBrandScreen.quickHold;

  @override
  void initState() {
    super.initState();
    _intro = AnimationController(vsync: this, duration: _duration)
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          _scheduleFinish();
        }
      });
    _hop = CurvedAnimation(
      parent: _intro,
      curve: Interval(0, _cinematic ? 0.46 : 0.55, curve: Curves.easeOutBack),
    );
    _title = CurvedAnimation(
      parent: _intro,
      curve: Interval(
        _cinematic ? 0.22 : 0.28,
        _cinematic ? 0.82 : 0.94,
        curve: Curves.easeOutCubic,
      ),
    );
    _glow = CurvedAnimation(
      parent: _intro,
      curve: Interval(0, 0.6, curve: Curves.easeOut),
    );
    _backdrop = CurvedAnimation(
      parent: _intro,
      curve: const Interval(0, 0.35, curve: Curves.easeOut),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      _intro.forward();
    });
  }

  void _scheduleFinish() {
    _holdTimer?.cancel();
    _holdTimer = Timer(_holdAfter, () {
      if (mounted) {
        _complete();
      }
    });
  }

  void _complete() {
    if (_finished || !mounted) {
      return;
    }
    _finished = true;
    widget.onFinished();
  }

  @override
  void dispose() {
    _holdTimer?.cancel();
    _hop.dispose();
    _title.dispose();
    _glow.dispose();
    _backdrop.dispose();
    _intro.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final motion = AppMotion.fromSettings(SettingsScope.of(context).settings);
    final body = OpeningBrandReveal(
      hop: _hop,
      title: _title,
      glow: _glow,
      backdrop: _backdrop,
      motion: motion,
      cinematic: _cinematic,
    );

    if (!widget.allowSkip) {
      return body;
    }

    return GestureDetector(
      key: widget.skipKey,
      behavior: HitTestBehavior.opaque,
      onTap: _complete,
      child: body,
    );
  }
}

class OpeningBrandReveal extends StatelessWidget {
  const OpeningBrandReveal({
    super.key,
    required this.hop,
    required this.title,
    required this.glow,
    required this.backdrop,
    required this.motion,
    required this.cinematic,
  });

  final Animation<double> hop;
  final Animation<double> title;
  final Animation<double> glow;
  final Animation<double> backdrop;
  final AppMotion motion;
  final bool cinematic;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppColors.cream,
      body: Stack(
        fit: StackFit.expand,
        children: [
          FadeTransition(
            opacity: backdrop,
            child: MarketSceneBackdrop(
              kind: MarketBackdropKind.start,
              motion: motion,
            ),
          ),
          AnimatedBuilder(
            animation: glow,
            builder: (context, _) {
              final t = glow.value;
              return DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment(0, cinematic ? -0.1 : -0.16),
                    radius: cinematic ? 1.0 : 0.88,
                    colors: [
                      const Color(0xFFFFE4F0).withValues(alpha: 0.5 * t),
                      const Color(0xFFE8F4FF).withValues(alpha: 0.22 * t),
                      Colors.transparent,
                    ],
                    stops: const [0, 0.48, 1],
                  ),
                ),
              );
            },
          ),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final mimiSize = (constraints.maxHeight * (cinematic ? 0.42 : 0.58))
                    .clamp(120.0, cinematic ? 210.0 : 240.0);

                final mimiWidget = AnimatedBuilder(
                  animation: hop,
                  builder: (context, child) {
                    final t = hop.value;
                    final bounce = math.sin(t * math.pi) * (cinematic ? 22 : 18);
                    return Opacity(
                      opacity: t.clamp(0.0, 1.0),
                      child: Transform.translate(
                        offset: Offset(
                          cinematic ? bounce * 0.15 : -(1 - t) * 90 + bounce * 0.3,
                          cinematic
                              ? (1 - t) * 56 - bounce
                              : (1 - t) * 48 - bounce,
                        ),
                        child: Transform.scale(
                          scale: 0.42 + 0.58 * t,
                          child: Transform.rotate(
                            angle: (1 - t) * (cinematic ? -0.08 : -0.12),
                            child: child,
                          ),
                        ),
                      ),
                    );
                  },
                  child: SweetBob(
                    motion: motion,
                    amplitude: cinematic ? 8 : 6,
                    child: MimiBunny(
                      mood: MimiMood.celebrating,
                      motion: motion,
                      size: mimiSize,
                    ),
                  ),
                );

                final titleWidget = AnimatedBuilder(
                  animation: title,
                  builder: (context, child) {
                    final t = title.value;
                    return Opacity(
                      opacity: t.clamp(0.0, 1.0),
                      child: Transform.translate(
                        offset: Offset(0, (1 - t) * (cinematic ? 24 : 14)),
                        child: Transform.scale(
                          scale: 0.82 + 0.18 * Curves.easeOutBack.transform(t),
                          child: child,
                        ),
                      ),
                    );
                  },
                  child: StoryRibbonTitle(
                    label: l10n.appTitle,
                    compact: !cinematic,
                  ),
                );

                return Center(
                  child: cinematic
                      ? Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            mimiWidget,
                            SizedBox(height: cinematic ? 16 : 12),
                            titleWidget,
                          ],
                        )
                      : Row(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            mimiWidget,
                            const SizedBox(width: 20),
                            titleWidget,
                          ],
                        ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// Game title ribbon without twinkle or shine effects.
class StoryRibbonTitle extends StatelessWidget {
  const StoryRibbonTitle({
    super.key,
    required this.label,
    this.compact = false,
  });

  final String label;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: AppColors.blush.withValues(alpha: 0.28),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: StoryRibbon(
        label: label,
        color: AppColors.blush,
        compact: compact,
      ),
    );
  }
}
