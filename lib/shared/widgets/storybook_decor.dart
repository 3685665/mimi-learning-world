import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class StoryRibbon extends StatelessWidget {
  const StoryRibbon({
    super.key,
    required this.label,
    required this.color,
    this.compact = false,
  });

  final String label;
  final Color color;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return IntrinsicWidth(
      child: CustomPaint(
        painter: _RibbonPainter(color: color),
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            compact ? 22 : 28,
            compact ? 7 : 9,
            compact ? 22 : 28,
            compact ? 8 : 10,
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: AppColors.ink,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.15,
              height: 1.1,
            ),
          ),
        ),
      ),
    );
  }
}

class _RibbonPainter extends CustomPainter {
  const _RibbonPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final fill = Color.lerp(color, const Color(0xFFFFF6EE), 0.28)!;
    final edge = Color.lerp(color, const Color(0xFF8A6A4A), 0.22)!;
    final notch = size.height * 0.5;
    final fold = 16.0;

    final path = Path()
      ..moveTo(fold, 1)
      ..lineTo(size.width - fold, 1)
      ..lineTo(size.width - 2, notch)
      ..lineTo(size.width - fold, size.height - 1)
      ..lineTo(fold, size.height - 1)
      ..lineTo(2, notch)
      ..close();

    canvas.drawShadow(path, color.withValues(alpha: 0.35), 6, false);
    canvas.drawPath(path, Paint()..color = fill);
    canvas.drawPath(
      path,
      Paint()
        ..color = edge.withValues(alpha: 0.7)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6,
    );

    final shine = Path()
      ..moveTo(fold + 8, 4)
      ..lineTo(size.width - fold - 8, 4)
      ..lineTo(size.width - fold - 14, 8)
      ..lineTo(fold + 14, 8)
      ..close();
    canvas.drawPath(
      shine,
      Paint()..color = const Color(0xFFFFFFF8).withValues(alpha: 0.35),
    );
  }

  @override
  bool shouldRepaint(covariant _RibbonPainter oldDelegate) =>
      oldDelegate.color != color;
}

class StoryPlateFrame extends StatelessWidget {
  const StoryPlateFrame({super.key, required this.color, required this.child});

  final Color color;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      foregroundPainter: _PlateFramePainter(color: color),
      child: child,
    );
  }
}

class _PlateFramePainter extends CustomPainter {
  const _PlateFramePainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(7, 7, size.width - 14, size.height - 14),
      const Radius.circular(22),
    );
    final gold = Color.lerp(const Color(0xFFE6C25A), color, 0.35)!;
    canvas.drawRRect(
      rect,
      Paint()
        ..color = gold.withValues(alpha: 0.9)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(11, 11, size.width - 22, size.height - 22),
        const Radius.circular(18),
      ),
      Paint()
        ..color = const Color(0xFFFFFFF8).withValues(alpha: 0.55)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4,
    );

    final spark = Paint()..color = gold.withValues(alpha: 0.8);
    void star(Offset c) {
      canvas.drawCircle(c, 2.2, spark);
    }

    star(Offset(18, 18));
    star(Offset(size.width - 18, 18));
    star(Offset(18, size.height - 18));
    star(Offset(size.width - 18, size.height - 18));
  }

  @override
  bool shouldRepaint(covariant _PlateFramePainter oldDelegate) =>
      oldDelegate.color != color;
}
