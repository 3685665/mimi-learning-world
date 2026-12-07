import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/theme/app_motion.dart';
import '../../domain/models/mimi_mood.dart';
import '../../domain/models/play_mode.dart';
import 'buddy_art.dart';

/// How a friend carries themselves.
///
/// One animation drives all five characters; only these numbers change, which
/// is what makes a monkey read as bouncy and a turtle as unhurried without five
/// hand written animations to keep in step with each other.
@immutable
class BuddyGait {
  const BuddyGait({
    required this.period,
    this.bob = 0.03,
    this.sway = 0.012,
    this.tilt = 0.02,
    this.breathe = 0.02,
    this.flutter = 0,
    this.grounded = true,
  });

  /// Length of one idle cycle.
  final Duration period;

  /// Rise and fall, as a fraction of the character's height.
  final double bob;

  /// Side to side drift, as a fraction of the width.
  final double sway;

  /// Peak lean, in radians.
  final double tilt;

  /// Peak breath, as a share of the character's size.
  final double breathe;

  /// Wing beat: a horizontal squeeze that reads as flapping on a flat picture.
  final double flutter;

  /// Whether the character stands on the ground and so casts a shadow that
  /// tightens as they rise. A butterfly hovers instead.
  final bool grounded;
}

/// One of the five friends who each host a way to play.
///
/// Children remember a face long before they can read a label, so every mode
/// gets its own host rather than the same rabbit wearing five hats.
@immutable
class PlayBuddy {
  const PlayBuddy._({
    required this.mode,
    required this.name,
    required this.gait,
  });

  final PlayMode mode;

  /// Deliberately a short invented name, so it needs no translating and any
  /// three year old can say it.
  final String name;

  final BuddyGait gait;

  static const _otto = PlayBuddy._(
    mode: PlayMode.explore,
    name: 'Otto',
    // An owl watches, so it keeps still and bobs its head.
    gait: BuddyGait(
      period: Duration(milliseconds: 3200),
      bob: 0.018,
      sway: 0.006,
      tilt: 0.03,
      breathe: 0.03,
    ),
  );

  static const _momo = PlayBuddy._(
    mode: PlayMode.match,
    name: 'Momo',
    // The busiest of the five, always half way into the next idea.
    gait: BuddyGait(
      period: Duration(milliseconds: 1900),
      bob: 0.055,
      sway: 0.022,
      tilt: 0.05,
      breathe: 0.025,
    ),
  );

  static const _ella = PlayBuddy._(
    mode: PlayMode.listen,
    name: 'Ella',
    // Heavy and calm, listening with those ears.
    gait: BuddyGait(
      period: Duration(milliseconds: 3600),
      bob: 0.016,
      sway: 0.026,
      tilt: 0.022,
      breathe: 0.028,
    ),
  );

  static const _lulu = PlayBuddy._(
    mode: PlayMode.color,
    name: 'Lulu',
    gait: BuddyGait(
      period: Duration(milliseconds: 1500),
      bob: 0.06,
      sway: 0.05,
      tilt: 0.05,
      breathe: 0.01,
      flutter: 0.09,
      grounded: false,
    ),
  );

  static const _tino = PlayBuddy._(
    mode: PlayMode.puzzle,
    name: 'Tino',
    // Slowest of all, which is exactly the pace a puzzle wants.
    gait: BuddyGait(
      period: Duration(milliseconds: 4400),
      bob: 0.012,
      sway: 0.016,
      tilt: 0.016,
      breathe: 0.022,
    ),
  );

  static PlayBuddy of(PlayMode mode) {
    return switch (mode) {
      PlayMode.explore => _otto,
      PlayMode.match => _momo,
      PlayMode.listen => _ella,
      PlayMode.color => _lulu,
      PlayMode.puzzle => _tino,
    };
  }

  static const all = <PlayBuddy>[_otto, _momo, _ella, _lulu, _tino];
}

/// Draws a friend and keeps them alive.
///
/// The mood decides the performance: idling is a breath and a sway, a nudge is
/// a lean, and a win is a hop with squash and stretch, which is the one piece
/// of cartoon grammar every child already understands.
class PlayBuddyView extends StatefulWidget {
  const PlayBuddyView({
    super.key,
    required this.mode,
    required this.mood,
    required this.motion,
    this.size = 96,
    this.showShadow = true,
  });

  final PlayMode mode;
  final MimiMood mood;
  final AppMotion motion;
  final double size;
  final bool showShadow;

  @override
  State<PlayBuddyView> createState() => _PlayBuddyViewState();
}

class _PlayBuddyViewState extends State<PlayBuddyView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  PlayBuddy get _buddy => PlayBuddy.of(widget.mode);

  Duration get _period {
    final base = _buddy.gait.period;
    return switch (widget.mood) {
      MimiMood.idle || MimiMood.happy => base,
      MimiMood.encouraging => base * 0.55,
      MimiMood.celebrating => const Duration(milliseconds: 620),
      MimiMood.sleeping => base * 2.2,
    };
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: _period);
    if (!widget.motion.isQuiet) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant PlayBuddyView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.mood != widget.mood || oldWidget.mode != widget.mode) {
      _controller.duration = _period;
      if (!widget.motion.isQuiet) {
        _controller
          ..reset()
          ..repeat();
      }
    }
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
    final buddy = _buddy;

    if (widget.motion.isQuiet) {
      return Semantics(
        label: buddy.name,
        image: true,
        child: SizedBox(
          width: widget.size,
          height: widget.size,
          child: CustomPaint(
            size: Size.square(widget.size),
            painter: BuddyArt(mode: widget.mode, mood: widget.mood, t: 0),
          ),
        ),
      );
    }

    return Semantics(
      label: buddy.name,
      image: true,
      child: SizedBox(
        width: widget.size,
        height: widget.size,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) => _pose(
            buddy,
            CustomPaint(
              size: Size.square(widget.size),
              painter: BuddyArt(
                mode: widget.mode,
                mood: widget.mood,
                t: _controller.value,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _pose(PlayBuddy buddy, Widget child) {
    final gait = buddy.gait;
    final t = _controller.value;
    final turn = t * math.pi * 2;

    // One slow wave for the body and one at double speed for the breath, so the
    // two never line up and the loop stops looking like a loop.
    final wave = math.sin(turn);
    final breath = math.sin(turn * 2);

    var lift = wave * gait.bob;
    var drift = math.sin(turn + math.pi / 3) * gait.sway;
    var lean = wave * gait.tilt;
    var scaleX = 1 + breath * gait.breathe * 0.5;
    var scaleY = 1 + breath * gait.breathe;

    switch (widget.mood) {
      case MimiMood.idle:
      case MimiMood.happy:
        break;
      case MimiMood.encouraging:
        // Leaning in and beckoning, rather than simply faster idling.
        lean = wave * (gait.tilt + 0.06);
        drift = wave * (gait.sway + 0.02);
        lift = math.sin(turn * 2).abs() * gait.bob * 1.4;
      case MimiMood.celebrating:
        // A hop: crouch, stretch upward, land and squash.
        final hop = math.sin(turn).clamp(0.0, 1.0);
        final landing = math.max(0.0, -math.sin(turn));
        lift = -hop * 0.13 + landing * 0.01;
        lean = math.sin(turn * 2) * 0.09;
        scaleY = 1 + hop * 0.07 - landing * 0.09;
        scaleX = 1 - hop * 0.04 + landing * 0.08;
      case MimiMood.sleeping:
        lift = wave * gait.bob * 0.4;
        drift = 0;
        lean = 0.05;
        scaleY = 1 + breath * gait.breathe * 1.6;
        scaleX = 1 + breath * gait.breathe * 0.8;
    }

    if (gait.flutter > 0) {
      // Wings, faked by squeezing the picture horizontally on a fast cycle.
      scaleX *= 1 - math.sin(turn * 3).abs() * gait.flutter;
    }

    final shadowSquash = gait.grounded ? 1 - lift.abs() * 2.2 : 1.0;

    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        if (widget.showShadow && gait.grounded)
          Positioned(
            bottom: widget.size * 0.045,
            child: _GroundShadow(
              width: widget.size * 0.46 * shadowSquash.clamp(0.45, 1.0),
              height: widget.size * 0.075,
              opacity: 0.16 * shadowSquash.clamp(0.3, 1.0),
            ),
          ),
        Transform.translate(
          offset: Offset(drift * widget.size, lift * widget.size),
          child: Transform.rotate(
            angle: lean,
            // Squash and stretch has to happen around the feet, or the
            // character sinks into the floor as it flattens.
            child: Transform(
              alignment: Alignment.bottomCenter,
              transform: Matrix4.diagonal3Values(scaleX, scaleY, 1),
              child: child,
            ),
          ),
        ),
      ],
    );
  }
}

class _GroundShadow extends StatelessWidget {
  const _GroundShadow({
    required this.width,
    required this.height,
    required this.opacity,
  });

  final double width;
  final double height;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: const Color(0xFF7A6A63).withValues(alpha: opacity),
          borderRadius: BorderRadius.all(Radius.elliptical(width, height)),
        ),
      ),
    );
  }
}
