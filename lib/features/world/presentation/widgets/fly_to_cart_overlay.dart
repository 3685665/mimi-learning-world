import 'package:flutter/material.dart';

import '../../../../core/theme/app_motion.dart';

/// Flies a small product thumbnail into the cart hot-spot.
class FlyToCartOverlay extends StatefulWidget {
  const FlyToCartOverlay({
    super.key,
    required this.start,
    required this.end,
    required this.motion,
    required this.child,
    required this.onFinished,
  });

  final Offset start;
  final Offset end;
  final AppMotion motion;
  final Widget child;
  final VoidCallback onFinished;

  @override
  State<FlyToCartOverlay> createState() => _FlyToCartOverlayState();
}

class _FlyToCartOverlayState extends State<FlyToCartOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _t;

  @override
  void initState() {
    super.initState();
    final duration = widget.motion.isQuiet
        ? Duration.zero
        : const Duration(milliseconds: 520);
    _controller = AnimationController(vsync: this, duration: duration);
    _t = CurvedAnimation(parent: _controller, curve: Curves.easeInOutCubic);
    _controller.forward().whenComplete(() {
      if (mounted) {
        widget.onFinished();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _t,
      builder: (context, child) {
        final t = _t.value;
        final control = Offset(
          (widget.start.dx + widget.end.dx) / 2,
          mathMin(widget.start.dy, widget.end.dy) - 48,
        );
        final a = (1 - t) * (1 - t);
        final b = 2 * (1 - t) * t;
        final c = t * t;
        final pos = Offset(
          a * widget.start.dx + b * control.dx + c * widget.end.dx,
          a * widget.start.dy + b * control.dy + c * widget.end.dy,
        );
        final scale = 1 - t * 0.35;
        const half = 28.0;
        return Positioned(
          left: pos.dx - half,
          top: pos.dy - half,
          child: Transform.scale(scale: scale, child: child),
        );
      },
      child: widget.child,
    );
  }
}

double mathMin(double a, double b) => a < b ? a : b;
