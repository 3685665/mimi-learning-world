import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/theme/app_motion.dart';
import 'item_illustration.dart';

enum _LivingStyle { smile, wave, breathe }

/// Menu tiles: same webp art as games, with gentle invite motion.
class PickerIllustration extends StatefulWidget {
  const PickerIllustration({
    super.key,
    required this.itemId,
    required this.size,
    required this.motion,
    required this.tint,
    this.seed = 0,
  });

  final String itemId;
  final double size;
  final AppMotion motion;
  final Color tint;
  final int seed;

  @override
  State<PickerIllustration> createState() => _PickerIllustrationState();
}

class _PickerIllustrationState extends State<PickerIllustration>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 3800 + (widget.seed % 6) * 400),
    );
    if (!widget.motion.isQuiet) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant PickerIllustration oldWidget) {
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

  static _LivingStyle _styleFor(String id) {
    if (id.startsWith('emotion')) {
      return _LivingStyle.smile;
    }
    if (id.startsWith('action') ||
        id.startsWith('social') ||
        id.startsWith('person') ||
        id.startsWith('job') ||
        id.startsWith('animal') ||
        id.startsWith('pet') ||
        id.startsWith('dino') ||
        id.startsWith('bug') ||
        id.startsWith('sea') ||
        id.startsWith('people')) {
      return _LivingStyle.wave;
    }
    return _LivingStyle.breathe;
  }

  @override
  Widget build(BuildContext context) {
    final style = _styleFor(widget.itemId);
    final art = ItemIllustration(itemId: widget.itemId, size: widget.size);

    if (widget.motion.isQuiet) {
      return SizedBox(
        width: widget.size,
        height: widget.size,
        child: art,
      );
    }

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = (_controller.value + widget.seed * 0.07) % 1.0;
        final wave = math.sin((t + widget.seed * 0.11) * math.pi * 2);
        final hop = -math.pow((wave + 1) * 0.5, 1.6).toDouble() * 5;
        final glow = (math.sin(t * math.pi * 4 + widget.seed) + 1) * 0.5;

        Widget body = child!;

        switch (style) {
          case _LivingStyle.smile:
            body = Transform.scale(
              scale: 1 + wave * 0.035,
              alignment: Alignment.bottomCenter,
              child: body,
            );
          case _LivingStyle.breathe:
            body = Transform.scale(
              scale: 1 + wave * 0.028,
              alignment: Alignment.center,
              child: body,
            );
          case _LivingStyle.wave:
            body = Transform.rotate(
              angle: wave * 0.06,
              alignment: Alignment.bottomCenter,
              child: body,
            );
        }

        return SizedBox(
          width: widget.size,
          height: widget.size,
          child: ClipRect(
            child: Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.hardEdge,
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        widget.tint.withValues(alpha: 0.12 + glow * 0.06),
                        Colors.transparent,
                      ],
                      stops: const [0.45, 1],
                    ),
                  ),
                  child: SizedBox(
                    width: widget.size * 0.92,
                    height: widget.size * 0.92,
                  ),
                ),
                Transform.translate(
                  offset: Offset(0, hop),
                  child: body,
                ),
              ],
            ),
          ),
        );
      },
      child: art,
    );
  }
}
