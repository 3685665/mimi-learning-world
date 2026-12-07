import 'package:flutter/material.dart';

/// One big picture and a pulsing color circle — match it to a swatch below.
class ToddlerColorQuizArt extends StatefulWidget {
  const ToddlerColorQuizArt({
    super.key,
    required this.portrait,
    required this.focusColor,
    required this.side,
  });

  final Widget portrait;
  final Color focusColor;
  final double side;

  @override
  State<ToddlerColorQuizArt> createState() => _ToddlerColorQuizArtState();
}

class _ToddlerColorQuizArtState extends State<ToddlerColorQuizArt>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulse;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dot = widget.side * 0.22;
    return SizedBox(
      width: widget.side,
      height: widget.side,
      child: AnimatedBuilder(
        animation: _pulse,
        builder: (context, child) {
          final t = Curves.easeInOut.transform(_pulse.value);
          final scale = 0.92 + t * 0.14;
          return Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              child!,
              Transform.scale(
                scale: scale,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: widget.focusColor.withValues(alpha: 0.88),
                    border: Border.all(color: Colors.white, width: 5),
                    boxShadow: [
                      BoxShadow(
                        color: widget.focusColor.withValues(alpha: 0.55),
                        blurRadius: 18 + t * 10,
                        spreadRadius: 2 + t * 3,
                      ),
                    ],
                  ),
                  child: SizedBox(width: dot, height: dot),
                ),
              ),
            ],
          );
        },
        child: Center(child: widget.portrait),
      ),
    );
  }
}
