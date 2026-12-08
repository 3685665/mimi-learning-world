import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/accessibility/settings_scope.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/l10n/learn_copy.dart';
import '../../core/theme/app_motion.dart';
import '../../shared/services/feedback_service.dart';
import '../../shared/widgets/celebration_screen_fx.dart';
import '../../shared/widgets/home_atmosphere.dart' show SweetBob;
import 'unified_menu_sky.dart';

/// Cozy home plate is the backdrop. Mimi, the hanging sign, and START are
/// separate pieces: she hops when tapped, the sign sways, and the button presses.
class PlayStartScreen extends StatefulWidget {
  const PlayStartScreen({
    super.key,
    required this.onPlay,
    required this.motion,
    this.sky,
    this.embedSky = true,
  });

  final VoidCallback onPlay;
  final AppMotion motion;

  /// When set, sky motion is driven by a parent [UnifiedMenuSky] layer.
  final MenuSkyController? sky;

  /// When false with [sky], only the actors are drawn.
  final bool embedSky;

  static const artWidth = 1024.0;
  static const artHeight = 576.0;

  /// Mimi on the left rug (1024×576 home plate).
  static const mimiSpot = Rect.fromLTRB(
    48 / artWidth,
    168 / artHeight,
    398 / artWidth,
    556 / artHeight,
  );

  /// Hanging sign by the upper-right hooks.
  static const signSpot = Rect.fromLTRB(
    500 / artWidth,
    0,
    988 / artWidth,
    338 / artHeight,
  );

  /// Sage START pill on the open rug.
  static const startSpot = Rect.fromLTRB(
    548 / artWidth,
    392 / artHeight,
    936 / artWidth,
    532 / artHeight,
  );

  /// MyWorld start Mimi loops (see `assets/images/ui/mimi/mimi_*.gif`).
  static const bunnyIdleAsset = 'assets/images/ui/mimi/mimi_encouraging.gif';
  static const bunnyCelebrateAsset =
      'assets/images/ui/mimi/mimi_celebrating.gif';

  /// Still used for reduced motion and store marketing captures.
  static const bunnyStillAsset = 'assets/images/ui/mimi/encourage_1.webp';
  static const signAsset = 'assets/images/ui/start_sign_learning_world.webp';
  static const buttonAsset = 'assets/clothes/images/ui/start_button.webp';

  @override
  State<PlayStartScreen> createState() => _PlayStartScreenState();
}

class _PlayStartScreenState extends State<PlayStartScreen>
    with TickerProviderStateMixin {
  MenuSkyController? _ownedSky;
  late final AnimationController _idle;
  late final AnimationController _mimiCheer;
  late final AnimationController _signNudge;
  var _mimiCheerBurst = false;

  MenuSkyController get _sky => widget.sky ?? _ownedSky!;

  bool get _quiet => widget.motion.isQuiet;

  bool get _leaving => _sky.leaving;

  @override
  void initState() {
    super.initState();
    if (widget.sky == null) {
      _ownedSky = MenuSkyController(vsync: this, quiet: _quiet);
      if (!_quiet) {
        _ownedSky!.enter.forward();
      }
    }
    _idle = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    );
    _mimiCheer = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _signNudge = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    if (!_quiet) {
      _idle.repeat();
    }
  }

  @override
  void dispose() {
    _ownedSky?.dispose();
    _idle.dispose();
    _mimiCheer.dispose();
    _signNudge.dispose();
    super.dispose();
  }

  Future<void> _onSignTap() async {
    if (_leaving || _quiet || _signNudge.isAnimating) {
      return;
    }
    FeedbackService(SettingsScope.of(context).settings).tapNow();
    await _signNudge.forward(from: 0);
    if (!mounted) {
      return;
    }
    await _signNudge.reverse();
  }

  Future<void> _onMimiTap() async {
    if (_leaving || _mimiCheer.isAnimating) {
      return;
    }
    final feedback = FeedbackService(SettingsScope.of(context).settings);
    feedback.tapNow();
    unawaited(feedback.playCelebrateSound());
    setState(() => _mimiCheerBurst = true);
    if (!_quiet) {
      await _mimiCheer.forward(from: 0);
      await _mimiCheer.reverse();
    }
    if (!mounted) {
      return;
    }
    setState(() => _mimiCheerBurst = false);
  }

  double _in(double start, double end, [Curve curve = Curves.easeOutCubic]) {
    return MenuSkyController.enterWindow(_sky.enter, start, end, curve);
  }

  Future<void> _onStart() async {
    if (_leaving) {
      return;
    }
    final feedback = FeedbackService(SettingsScope.of(context).settings);
    feedback.tapNow();
    unawaited(feedback.playCelebrateSound());
    _idle.stop();
    _sky.leaving = true;
    setState(() {});
    if (mounted) {
      widget.onPlay();
    }
    if (!_quiet) {
      await _sky.runExit();
    } else {
      _sky.exit.value = 1;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final motion = widget.motion;
    final hero = l10n.mimiName;
    final tagline = _tagline(l10n.appTitle, hero);
    final startSemantics = LearnCopy.of(context, 'startHere');

    final content = AnimatedBuilder(
      animation: Listenable.merge([
        _sky.enter,
        _sky.exit,
        _idle,
        _mimiCheer,
        _signNudge,
      ]),
      builder: (context, _) {
        final leaveRaw = _sky.exit.value;
        final rise = MenuSkyController.riseT(leaveRaw, _leaving);
        final cheer = MenuSkyController.cheerT(leaveRaw, _leaving);
        final uiFade = _leaving ? (1 - rise).clamp(0.0, 1.0) : 1.0;
        final wave = math.sin(_idle.value * math.pi * 2);
        final nudge = math.sin(_signNudge.value * math.pi);
        final hop = _mimiCheer.value;
        final mimiIn = _in(0.08, 0.62, Curves.easeOutBack);
        final signIn = _in(0.28, 0.78, Curves.easeOutBack);
        final startIn = _in(0.55, 1.0, Curves.easeOutBack);

        return Stack(
          fit: StackFit.expand,
          clipBehavior: Clip.none,
          children: [
            if (_mimiCheerBurst && !_leaving)
              IgnorePointer(
                child: CelebrationBurst(motion: motion, big: true),
              ),
            LayoutBuilder(
              builder: (context, constraints) {
                final screen = Size(
                  constraints.maxWidth,
                  constraints.maxHeight,
                );
                final mimi = _mapArtRect(screen, PlayStartScreen.mimiSpot);
                final sign = _mapArtRect(screen, PlayStartScreen.signSpot);
                final pill = _mapArtRect(screen, PlayStartScreen.startSpot);
                final celebrateMimi = _leaving;
                final joy = celebrateMimi
                    ? 0.0
                    : math.max(
                        hop,
                        math.sin(cheer.clamp(0.0, 1.0) * math.pi),
                      );
                final hopY = joy * mimi.height * 0.16;
                return Stack(
                  fit: StackFit.expand,
                  clipBehavior: Clip.none,
                  children: [
                    Positioned.fromRect(
                      rect: mimi,
                      child: Opacity(
                        opacity: (uiFade * mimiIn).clamp(0.0, 1.0),
                        child: Transform.translate(
                          offset: Offset(0, (1 - mimiIn) * 40 - hopY),
                          child: Transform.scale(
                            scale: (0.86 + 0.14 * mimiIn).clamp(0.0, 1.0),
                            alignment: Alignment.bottomCenter,
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                _MimiActor(
                                  motion: motion,
                                  label: l10n.mimiHappyLabel,
                                  celebrating: celebrateMimi,
                                  onTap: _leaving ? null : _onMimiTap,
                                ),
                                if (joy > 0.04)
                                  IgnorePointer(child: _JoyHearts(t: joy)),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned.fromRect(
                      rect: sign,
                      child: Opacity(
                        opacity: (uiFade * signIn).clamp(0.0, 1.0),
                        child: Transform.translate(
                          offset: Offset(0, (1 - signIn) * -36),
                          child: Transform.rotate(
                            angle: _quiet
                                ? 0
                                : (wave * 0.022 + nudge * 0.05) * signIn,
                            alignment: Alignment.topCenter,
                            child: _HangingSign(
                              hero: hero,
                              tagline: tagline,
                              onTap: _leaving ? null : _onSignTap,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned.fromRect(
                      rect: pill,
                      child: Opacity(
                        opacity: (uiFade * startIn).clamp(0.0, 1.0),
                        child: Transform.scale(
                          scale: (0.8 + 0.2 * startIn) *
                              (1 + (_quiet ? 0 : (0.5 + 0.5 * wave) * 0.03)),
                          child: _StartButton(
                            semanticsLabel: startSemantics,
                            onPressed: _leaving ? null : _onStart,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        );
      },
    );

    if (widget.sky != null && !widget.embedSky) {
      return Scaffold(
        backgroundColor: Colors.transparent,
        body: content,
      );
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        fit: StackFit.expand,
        children: [
          UnifiedMenuSky(motion: motion, controller: _sky),
          content,
        ],
      ),
    );
  }

  static String _tagline(String fullTitle, String mimiName) {
    final title = fullTitle.trim();
    if (title.toLowerCase().startsWith(mimiName.toLowerCase())) {
      final rest = title.substring(mimiName.length).trim();
      if (rest.isNotEmpty) {
        return rest;
      }
    }
    return title;
  }
}

Rect _mapArtRect(Size screen, Rect frac) {
  final scale = math.max(
    screen.width / PlayStartScreen.artWidth,
    screen.height / PlayStartScreen.artHeight,
  );
  final dispW = PlayStartScreen.artWidth * scale;
  final dispH = PlayStartScreen.artHeight * scale;
  final dx = (screen.width - dispW) / 2;
  final dy = (screen.height - dispH) / 2;
  return Rect.fromLTRB(
    dx + frac.left * dispW,
    dy + frac.top * dispH,
    dx + frac.right * dispW,
    dy + frac.bottom * dispH,
  );
}

class _MimiActor extends StatelessWidget {
  const _MimiActor({
    required this.motion,
    required this.label,
    required this.celebrating,
    required this.onTap,
  });

  static const _crossfadeMs = 320;

  final AppMotion motion;
  final String label;
  final bool celebrating;
  final VoidCallback? onTap;

  Widget _layer(String asset, {required double opacity}) {
    return IgnorePointer(
      child: AnimatedOpacity(
        opacity: opacity,
        duration: const Duration(milliseconds: _crossfadeMs),
        curve: Curves.easeOutCubic,
        child: _MimiFrame(asset: asset),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final quiet = motion.isQuiet;
    final idleAsset = quiet
        ? PlayStartScreen.bunnyStillAsset
        : PlayStartScreen.bunnyIdleAsset;
    final celeAsset = quiet
        ? 'assets/images/ui/mimi/cele_2.webp'
        : PlayStartScreen.bunnyCelebrateAsset;
    final showCelebrate = celebrating;

    Widget body;
    if (quiet) {
      body = _MimiFrame(asset: showCelebrate ? celeAsset : idleAsset);
    } else {
      body = Stack(
        alignment: Alignment.bottomCenter,
        fit: StackFit.expand,
        children: [
          _layer(idleAsset, opacity: showCelebrate ? 0 : 1),
          _layer(celeAsset, opacity: showCelebrate ? 1 : 0),
        ],
      );
    }

    return Semantics(
      button: onTap != null,
      label: label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: quiet || showCelebrate
            ? body
            : SweetBob(
                motion: motion,
                amplitude: 5,
                wobble: 0.012,
                child: body,
              ),
      ),
    );
  }
}

class _MimiFrame extends StatelessWidget {
  const _MimiFrame({required this.asset});

  final String asset;

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Image.asset(
        asset,
        fit: BoxFit.fitHeight,
        width: double.infinity,
        height: double.infinity,
        filterQuality: FilterQuality.high,
        gaplessPlayback: true,
        alignment: Alignment.bottomCenter,
      ),
    );
  }
}

class _HangingSign extends StatelessWidget {
  const _HangingSign({
    required this.hero,
    required this.tagline,
    required this.onTap,
  });

  final String hero;
  final String tagline;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            PlayStartScreen.signAsset,
            fit: BoxFit.fill,
            filterQuality: FilterQuality.high,
          ),
          Opacity(
            opacity: 0,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(hero, style: const TextStyle(fontSize: 32)),
                if (tagline.isNotEmpty)
                  Text(tagline, style: const TextStyle(fontSize: 22)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _JoyHearts extends StatelessWidget {
  const _JoyHearts({required this.t});

  final double t;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _JoyHeartsPainter(t),
      child: const SizedBox.expand(),
    );
  }
}

class _JoyHeartsPainter extends CustomPainter {
  _JoyHeartsPainter(this.t);

  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    final fade = math.sin(t * math.pi).clamp(0.0, 1.0);
    const spots = [0.30, 0.58, 0.76];
    const heights = [0.16, 0.08, 0.28];
    for (var i = 0; i < spots.length; i++) {
      final rise = (t * 0.7 + i * 0.06) * size.height * 0.28;
      final center = Offset(
        size.width * spots[i],
        size.height * heights[i] - rise,
      );
      _heart(
        canvas,
        center,
        size.width * (0.055 + i * 0.008),
        Color.fromARGB((220 * fade).round(), 232, 98, 124),
      );
    }
  }

  void _heart(Canvas canvas, Offset c, double s, Color color) {
    final path = Path()
      ..moveTo(c.dx, c.dy + s * 0.3)
      ..cubicTo(
        c.dx - s,
        c.dy - s * 0.15,
        c.dx - s * 0.15,
        c.dy - s * 0.9,
        c.dx,
        c.dy - s * 0.35,
      )
      ..cubicTo(
        c.dx + s * 0.15,
        c.dy - s * 0.9,
        c.dx + s,
        c.dy - s * 0.15,
        c.dx,
        c.dy + s * 0.3,
      );
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _JoyHeartsPainter oldDelegate) =>
      oldDelegate.t != t;
}

class _StartButton extends StatefulWidget {
  const _StartButton({
    required this.semanticsLabel,
    required this.onPressed,
  });

  final String semanticsLabel;
  final VoidCallback? onPressed;

  @override
  State<_StartButton> createState() => _StartButtonState();
}

class _StartButtonState extends State<_StartButton> {
  var _down = false;

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onPressed != null;
    final pressed = _down && enabled;
    return Semantics(
      button: true,
      label: widget.semanticsLabel,
      child: GestureDetector(
        key: const ValueKey('play-start'),
        behavior: HitTestBehavior.opaque,
        onTapDown: enabled ? (_) => setState(() => _down = true) : null,
        onTapUp: enabled ? (_) => setState(() => _down = false) : null,
        onTapCancel: enabled ? () => setState(() => _down = false) : null,
        onTap: widget.onPressed,
        child: AnimatedScale(
          scale: pressed ? 0.94 : 1,
          duration: const Duration(milliseconds: 110),
          curve: Curves.easeOut,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                PlayStartScreen.buttonAsset,
                fit: BoxFit.fill,
                filterQuality: FilterQuality.high,
              ),
              const Opacity(
                opacity: 0,
                child: Center(
                  child: Text('START', style: TextStyle(fontSize: 28)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}