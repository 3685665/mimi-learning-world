import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/accessibility/settings_scope.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_motion.dart';
import '../../core/theme/play_typography.dart';
import '../../domain/models/play_mode.dart';
import 'fairy_backdrop.dart';
import 'storybook_decor.dart';

export 'fairy_backdrop.dart' show FairyScene;

/// Fairytale sky behind every screen. Each play mode and menu screen gets its
/// own [FairyScene]; the optional [tint] washes the lower half with the
/// category colour so worlds still read differently inside the same mode.
class WorldBackdrop extends StatelessWidget {
  const WorldBackdrop({super.key, this.tint, this.playMode, this.scene});

  final Color? tint;
  final PlayMode? playMode;

  /// Overrides the scene picked from [playMode].
  final FairyScene? scene;

  FairyScene get _scene {
    if (scene != null) {
      return scene!;
    }
    return switch (playMode) {
      PlayMode.explore => FairyScene.explore,
      PlayMode.match => FairyScene.match,
      PlayMode.listen => FairyScene.listen,
      PlayMode.color => FairyScene.color,
      PlayMode.puzzle => FairyScene.puzzle,
      null => FairyScene.home,
    };
  }

  @override
  Widget build(BuildContext context) {
    final settings = context
        .dependOnInheritedWidgetOfExactType<SettingsScope>()
        ?.notifier
        ?.settings;
    final motion = settings == null ? null : AppMotion.fromSettings(settings);

    final (topStop, washAlpha) = switch (playMode) {
      PlayMode.explore => (0.5, 0.2),
      PlayMode.match => (0.52, 0.18),
      PlayMode.listen => (0.48, 0.22),
      PlayMode.color => (0.54, 0.2),
      PlayMode.puzzle => (0.5, 0.22),
      null => (0.55, 0.0),
    };

    return Stack(
      fit: StackFit.expand,
      children: [
        FairyBackdrop(scene: _scene, motion: motion),
        if (tint != null && washAlpha > 0)
          IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: [topStop, 1],
                  colors: [
                    tint!.withValues(alpha: 0),
                    tint!.withValues(alpha: washAlpha),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class FloatingSweets extends StatefulWidget {
  const FloatingSweets({super.key, required this.motion});

  final AppMotion motion;

  @override
  State<FloatingSweets> createState() => _FloatingSweetsState();
}

class _FloatingSweetsState extends State<FloatingSweets>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 9000),
    );
    if (!widget.motion.isQuiet) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant FloatingSweets oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.motion.isQuiet != widget.motion.isQuiet) {
      if (widget.motion.isQuiet) {
        _controller.stop();
        _controller.value = 0;
      } else {
        _controller.repeat();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.motion.showParticles) {
      return const SizedBox.shrink();
    }

    if (widget.motion.isQuiet) {
      return IgnorePointer(
        child: CustomPaint(
          painter: _SweetsPainter(
            t: 0.18,
            strength: widget.motion.particleStrength,
          ),
          size: Size.infinite,
        ),
      );
    }

    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return CustomPaint(
            painter: _SweetsPainter(
              t: _controller.value,
              strength: widget.motion.particleStrength,
            ),
            size: Size.infinite,
          );
        },
      ),
    );
  }
}

enum _SweetKind { sparkle, heart, dot }

class _SweetsPainter extends CustomPainter {
  const _SweetsPainter({required this.t, this.strength = 1});

  final double t;
  final double strength;

  static const _bits = <(double, double, double, _SweetKind, Color)>[
    (0.08, 0.10, 0.00, _SweetKind.sparkle, Color(0xFFE6C25A)),
    (0.22, 0.22, 0.18, _SweetKind.heart, AppColors.blush),
    (0.74, 0.08, 0.42, _SweetKind.sparkle, Color(0xFFF6E7A8)),
    (0.90, 0.16, 0.61, _SweetKind.heart, AppColors.lavender),
    (0.12, 0.42, 0.27, _SweetKind.dot, AppColors.mint),
    (0.86, 0.38, 0.73, _SweetKind.sparkle, AppColors.peach),
    (0.48, 0.06, 0.11, _SweetKind.heart, Color(0xFFF0A8C4)),
    (0.64, 0.28, 0.88, _SweetKind.dot, AppColors.babyBlue),
    (0.34, 0.14, 0.55, _SweetKind.sparkle, AppColors.lavender),
    (0.05, 0.30, 0.93, _SweetKind.heart, AppColors.peach),
    (0.58, 0.12, 0.33, _SweetKind.sparkle, Color(0xFFE6C25A)),
    (0.40, 0.36, 0.77, _SweetKind.heart, AppColors.mint),
    (0.78, 0.20, 0.05, _SweetKind.dot, AppColors.blush),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final limit = strength > 1.2 ? _bits.length : (strength < 0.6 ? 4 : 7);
    for (final bit in _bits.take(limit)) {
      final phase = bit.$3;
      final drift = math.sin((t + phase) * math.pi * 2);
      final rise = ((t * 0.35 + phase) % 1.0);
      final x = bit.$1 * size.width + drift * 10;
      final y = (bit.$2 * size.height * 0.55) - rise * 18;
      final pulse =
          0.42 + 0.58 * (0.5 + 0.5 * math.sin((t + phase) * math.pi * 4));
      final paint = Paint()
        ..color = bit.$5.withValues(
          alpha: (0.12 + pulse * 0.28) * strength.clamp(0.3, 1.4),
        );

      switch (bit.$4) {
        case _SweetKind.sparkle:
          _sparkle(canvas, Offset(x, y), 5.5 + pulse * 2.4, paint);
        case _SweetKind.heart:
          _heart(canvas, Offset(x, y), 5.2 + pulse * 1.6, paint);
        case _SweetKind.dot:
          canvas.drawCircle(Offset(x, y), 2.1 + pulse * 0.8, paint);
      }
    }
  }

  void _sparkle(Canvas canvas, Offset c, double r, Paint paint) {
    final path = Path()
      ..moveTo(c.dx, c.dy - r)
      ..quadraticBezierTo(c.dx, c.dy, c.dx + r, c.dy)
      ..quadraticBezierTo(c.dx, c.dy, c.dx, c.dy + r)
      ..quadraticBezierTo(c.dx, c.dy, c.dx - r, c.dy)
      ..quadraticBezierTo(c.dx, c.dy, c.dx, c.dy - r)
      ..close();
    canvas.drawPath(path, paint);
  }

  void _heart(Canvas canvas, Offset c, double s, Paint paint) {
    final path = Path()
      ..moveTo(c.dx, c.dy + s * 0.38)
      ..cubicTo(
        c.dx + s * 1.05,
        c.dy - s * 0.18,
        c.dx + s * 0.55,
        c.dy - s * 0.95,
        c.dx,
        c.dy - s * 0.28,
      )
      ..cubicTo(
        c.dx - s * 0.55,
        c.dy - s * 0.95,
        c.dx - s * 1.05,
        c.dy - s * 0.18,
        c.dx,
        c.dy + s * 0.38,
      );
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _SweetsPainter oldDelegate) =>
      oldDelegate.t != t || oldDelegate.strength != strength;
}

class SweetBob extends StatefulWidget {
  const SweetBob({
    super.key,
    required this.motion,
    required this.child,
    this.amplitude = 5,
    this.wobble = 0.02,
    this.phase = 0,
  });

  final AppMotion motion;
  final Widget child;
  final double amplitude;
  final double wobble;
  final double phase;

  @override
  State<SweetBob> createState() => _SweetBobState();
}

class _SweetBobState extends State<SweetBob>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.motion.float == Duration.zero
          ? const Duration(milliseconds: 2400)
          : widget.motion.float,
    );
    if (!widget.motion.isQuiet) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(covariant SweetBob oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.motion.isQuiet != widget.motion.isQuiet) {
      if (widget.motion.isQuiet) {
        _controller.stop();
        _controller.value = 0;
      } else {
        _controller.repeat(reverse: true);
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.motion.isQuiet) {
      return widget.child;
    }

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final wave = math.sin((_controller.value + widget.phase) * math.pi);
        return Transform.translate(
          offset: Offset(wave * 1.4, -wave * widget.amplitude),
          child: Transform.rotate(angle: wave * widget.wobble, child: child),
        );
      },
      child: widget.child,
    );
  }
}

class SweetPopIn extends StatefulWidget {
  const SweetPopIn({
    super.key,
    required this.motion,
    required this.child,
    this.delay = Duration.zero,
    this.beginScale = 0.86,
  });

  final AppMotion motion;
  final Widget child;
  final Duration delay;
  final double beginScale;

  @override
  State<SweetPopIn> createState() => _SweetPopInState();
}

class _SweetPopInState extends State<SweetPopIn>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.motion.pop == Duration.zero
          ? const Duration(milliseconds: 1)
          : widget.motion.pop,
    );
    if (widget.motion.isQuiet || widget.motion.pop == Duration.zero) {
      _controller.value = 1;
    } else if (widget.delay == Duration.zero) {
      _controller.forward();
    } else {
      _timer = Timer(widget.delay, () {
        if (mounted) {
          _controller.forward();
        }
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final animation = CurvedAnimation(
      parent: _controller,
      curve: widget.motion.popCurve,
    );

    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final t = animation.value.clamp(0.0, 1.2);
        return Opacity(
          opacity: t.clamp(0.0, 1.0),
          child: Transform.scale(
            scale: widget.beginScale + (1 - widget.beginScale) * t,
            child: child,
          ),
        );
      },
      child: widget.child,
    );
  }
}

/// Gives anything tappable the give of a real button.
///
/// Small children press hard and hold on, so the squash follows the finger down
/// and springs back past its own size on release; without that they tap again,
/// assuming nothing happened.
class SweetTap extends StatefulWidget {
  const SweetTap({
    super.key,
    required this.motion,
    required this.onTap,
    required this.child,
    this.depth = 0.06,
  });

  final AppMotion motion;
  final VoidCallback onTap;
  final Widget child;

  /// How far the child shrinks while held.
  final double depth;

  @override
  State<SweetTap> createState() => _SweetTapState();
}

class _SweetTapState extends State<SweetTap>
    with SingleTickerProviderStateMixin {
  late final AnimationController _press;

  @override
  void initState() {
    super.initState();
    _press = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 130),
      reverseDuration: const Duration(milliseconds: 240),
    );
  }

  @override
  void dispose() {
    _press.dispose();
    super.dispose();
  }

  void _down() {
    if (!widget.motion.isQuiet) {
      _press.forward();
    }
  }

  void _up() {
    if (!widget.motion.isQuiet) {
      _press.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.motion.isQuiet) {
      return GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onTap,
        child: widget.child,
      );
    }

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => _down(),
      onTapUp: (_) => _up(),
      onTapCancel: _up,
      onTap: widget.onTap,
      child: AnimatedBuilder(
        animation: _press,
        builder: (context, child) {
          // easeOutBack on the way back up is the overshoot that reads as spring.
          final t = _press.status == AnimationStatus.reverse
              ? Curves.easeOutBack.transform(_press.value)
              : Curves.easeOut.transform(_press.value);
          return Transform.scale(scale: 1 - t * widget.depth, child: child);
        },
        child: widget.child,
      ),
    );
  }
}

/// Bounces its child once every time [trigger] changes.
///
/// The picture reacting to being tapped is what tells a child their tap was the
/// thing that made the app speak, which is most of what "responsive" means at
/// three years old.
class PopPulse extends StatefulWidget {
  const PopPulse({
    super.key,
    required this.trigger,
    required this.motion,
    required this.child,
    this.strength = 0.09,
  });

  final int trigger;
  final AppMotion motion;
  final Widget child;
  final double strength;

  @override
  State<PopPulse> createState() => _PopPulseState();
}

class _PopPulseState extends State<PopPulse>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 460),
    );
  }

  @override
  void didUpdateWidget(covariant PopPulse oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.trigger != widget.trigger && !widget.motion.isQuiet) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.motion.isQuiet) {
      return widget.child;
    }
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        // A squash, a stretch and a settle, in one pass of a decaying sine.
        final t = _controller.value;
        final decay = (1 - t) * (1 - t);
        final wobble = math.sin(t * math.pi * 3) * decay;
        return Transform.scale(
          scaleX: 1 - wobble * widget.strength * 0.6,
          scaleY: 1 + wobble * widget.strength,
          child: Transform.rotate(angle: wobble * 0.035, child: child),
        );
      },
      child: widget.child,
    );
  }
}

class SparkleTwinkle extends StatefulWidget {
  const SparkleTwinkle({super.key, required this.motion, this.size = 14});

  final AppMotion motion;
  final double size;

  @override
  State<SparkleTwinkle> createState() => _SparkleTwinkleState();
}

class _SparkleTwinkleState extends State<SparkleTwinkle>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.motion.twinkle == Duration.zero
          ? const Duration(milliseconds: 1200)
          : widget.motion.twinkle,
    );
    if (!widget.motion.isQuiet) {
      _controller.repeat(reverse: true);
    } else {
      _controller.value = 0.7;
    }
  }

  @override
  void didUpdateWidget(covariant SparkleTwinkle oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.motion.isQuiet != widget.motion.isQuiet) {
      if (widget.motion.isQuiet) {
        _controller.stop();
        _controller.value = 0.7;
      } else {
        _controller.repeat(reverse: true);
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final pulse = 0.72 + _controller.value * 0.38;
        return Transform.scale(
          scale: pulse,
          child: CustomPaint(
            size: Size.square(widget.size),
            painter: _TwinklePainter(alpha: 0.55 + _controller.value * 0.45),
          ),
        );
      },
    );
  }
}

class _TwinklePainter extends CustomPainter {
  const _TwinklePainter({required this.alpha});

  final double alpha;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFE6C25A).withValues(alpha: alpha);
    final c = Offset(size.width / 2, size.height / 2);
    final r = size.shortestSide * 0.42;
    final path = Path()
      ..moveTo(c.dx, c.dy - r)
      ..quadraticBezierTo(c.dx, c.dy, c.dx + r, c.dy)
      ..quadraticBezierTo(c.dx, c.dy, c.dx, c.dy + r)
      ..quadraticBezierTo(c.dx, c.dy, c.dx - r, c.dy)
      ..quadraticBezierTo(c.dx, c.dy, c.dx, c.dy - r)
      ..close();
    canvas.drawPath(path, paint);
    canvas.drawCircle(c, r * 0.22, paint);
  }

  @override
  bool shouldRepaint(covariant _TwinklePainter oldDelegate) =>
      oldDelegate.alpha != alpha;
}

class CandyTitle extends StatelessWidget {
  const CandyTitle({
    super.key,
    required this.label,
    required this.motion,
    this.compact = false,
    this.color,
  });

  final String label;
  final AppMotion motion;
  final bool compact;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SparkleTwinkle(motion: motion, size: compact ? 12 : 16),
        const SizedBox(width: 4),
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: compact ? 240 : 300),
          child: StoryRibbon(
            label: label,
            color: color ?? AppColors.blush,
            compact: compact,
          ),
        ),
        const SizedBox(width: 4),
        SparkleTwinkle(motion: motion, size: compact ? 11 : 13),
      ],
    );
  }
}

/// Which way the little tail of a [SpeechCloud] points.
enum CloudTail {
  /// Towards a friend standing to the left of the cloud.
  left,

  /// Towards a friend standing above the cloud, as on the stage rail.
  up,

  /// Towards a friend standing to the right of the cloud.
  right,
}

class SpeechCloud extends StatelessWidget {
  const SpeechCloud({
    super.key,
    required this.text,
    this.maxLines = 3,
    this.maxWidth = 220,
    this.tail = CloudTail.left,
    this.textAlign,
  });

  final String text;
  final int maxLines;
  final double maxWidth;
  final CloudTail tail;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    // The cloud is used on every screen, so it reads the motion preference
    // itself rather than asking each caller to pass it along.
    final settings = context
        .dependOnInheritedWidgetOfExactType<SettingsScope>()
        ?.notifier
        ?.settings;
    final quiet = settings != null && AppMotion.fromSettings(settings).isQuiet;

    final bubble = _bubble(context, quiet);
    return switch (tail) {
      CloudTail.left => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomPaint(
            size: const Size(12, 20),
            painter: const _CloudTailPainter(),
          ),
          Flexible(child: bubble),
        ],
      ),
      CloudTail.up => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // The painter draws a tail pointing left; a quarter turn clockwise
          // makes it point up at the friend.
          RotatedBox(
            quarterTurns: 1,
            child: CustomPaint(
              size: const Size(12, 20),
              painter: const _CloudTailPainter(),
            ),
          ),
          bubble,
        ],
      ),
      CloudTail.right => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(child: bubble),
          // Mirrored so the tail points right.
          Transform.flip(
            flipX: true,
            child: CustomPaint(
              size: const Size(12, 20),
              painter: const _CloudTailPainter(),
            ),
          ),
        ],
      ),
    };
  }

  Widget _bubble(BuildContext context, bool quiet) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0xE6FFFCF8),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(
          color: const Color(0xFFF0C9D8).withValues(alpha: 0.55),
          width: 1.4,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 11, 16, 12),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomPaint(
              size: const Size(14, 13),
              painter: const _MiniHeartPainter(),
            ),
            const SizedBox(width: 8),
            // Flexible so a tight parent (a narrow side column) shrinks the
            // text instead of the cloud overflowing.
            Flexible(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxWidth),
                // A new line fades up out of the old one, so the child sees
                // that Mimi said something new rather than the words simply
                // being different when they next look.
                child: AnimatedSwitcher(
                  duration: quiet
                      ? Duration.zero
                      : const Duration(milliseconds: 260),
                  switchInCurve: Curves.easeOutCubic,
                  switchOutCurve: Curves.easeIn,
                  layoutBuilder: (current, previous) => Stack(
                    alignment: Alignment.centerLeft,
                    children: [...previous, ?current],
                  ),
                  transitionBuilder: (child, animation) => FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0, 0.25),
                        end: Offset.zero,
                      ).animate(animation),
                      child: child,
                    ),
                  ),
                  child: Text(
                    text,
                    key: ValueKey(text),
                    maxLines: maxLines,
                    textAlign: textAlign,
                    overflow: TextOverflow.ellipsis,
                    style: context.playType.prompt,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CloudTailPainter extends CustomPainter {
  const _CloudTailPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final fill = Paint()..color = const Color(0xFFFFFCF8);
    final edge = Paint()
      ..color = const Color(0xFFF0C9D8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeJoin = StrokeJoin.round;

    final path = Path()
      ..moveTo(size.width - 1, 5)
      ..quadraticBezierTo(
        1,
        size.height * 0.48,
        size.width - 1,
        size.height - 4,
      )
      ..close();
    canvas.drawPath(path, fill);
    canvas.drawPath(path, edge);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _MiniHeartPainter extends CustomPainter {
  const _MiniHeartPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xFFF0A8C4);
    final c = Offset(size.width / 2, size.height / 2);
    final s = size.shortestSide * 0.48;
    final path = Path()
      ..moveTo(c.dx, c.dy + s * 0.42)
      ..cubicTo(
        c.dx + s * 1.1,
        c.dy - s * 0.12,
        c.dx + s * 0.52,
        c.dy - s * 1.0,
        c.dx,
        c.dy - s * 0.22,
      )
      ..cubicTo(
        c.dx - s * 0.52,
        c.dy - s * 1.0,
        c.dx - s * 1.1,
        c.dy - s * 0.12,
        c.dx,
        c.dy + s * 0.42,
      );
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
