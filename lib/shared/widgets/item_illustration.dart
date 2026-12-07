import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../features/world/data/world_catalog.dart';
import '../../features/world/presentation/widgets/product_art.dart';
import 'pictogram_art.dart';

double responsiveArtSize(
  BuildContext context, {
  double scale = 1,
  double min = 64,
  double max = 168,
}) {
  // The app runs in landscape, so the short side is the height. A phone held
  // sideways gives roughly 360 to 430 of it; a tablet 700 or more. Art is
  // sized off that so the same round fits on both without scrolling.
  final media = MediaQuery.sizeOf(context);
  final compact = media.shortestSide < 400;
  final base = media.shortestSide * (compact ? 0.22 : 0.2);
  return (base * scale).clamp(min, compact ? max * 0.78 : max);
}

abstract final class ItemIllustrationAssets {
  static const remapped = <String, String>{};

  static const vectorOnly = <String>{
    'mealPizza',
    'sweetCake',
  };

}

class ItemIllustration extends StatelessWidget {
  const ItemIllustration({
    super.key,
    required this.itemId,
    this.size = 72,
    this.outlined = false,
    this.shadowed = false,
    this.linesOnly = false,
  });

  final String itemId;
  final double size;
  final bool outlined;
  final bool shadowed;
  final bool linesOnly;

  String get _assetId => ItemIllustrationAssets.remapped[itemId] ?? itemId;

  Widget _vector({required bool linesOnly}) {
    return CustomPaint(
      size: Size.square(size),
      painter: ItemPainter(
        itemId: itemId,
        outlined: outlined || shadowed,
        linesOnly: linesOnly,
      ),
    );
  }

  Widget _ghostHint(Widget child) {
    if (shadowed) {
      return Opacity(opacity: 0.78, child: child);
    }
    if (outlined) {
      return Opacity(opacity: 0.82, child: child);
    }
    return child;
  }

  static bool _isTeachingVisualId(String id) =>
      id.startsWith('color') || id.startsWith('shape');

  @override
  Widget build(BuildContext context) {
    final worldProduct = WorldCatalog.productById(itemId);
    if (worldProduct != null && !_isTeachingVisualId(itemId)) {
      final aisle =
          WorldCatalog.categoryById(worldProduct.categoryId);
      return ProductArt(
        product: worldProduct,
        tint: aisle?.themeColor ?? AppColors.mint,
        size: size,
      );
    }
    if (linesOnly) {
      return Semantics(
        label: itemId,
        image: true,
        child: _vector(linesOnly: true),
      );
    }

    if (ItemIllustrationAssets.vectorOnly.contains(itemId)) {
      final art = _vector(linesOnly: false);
      return Semantics(
        label: itemId,
        image: true,
        child: _ghostHint(art),
      );
    }

    final picture = Image.asset(
      'assets/images/items/$_assetId.webp',
      width: size,
      height: size,
      fit: BoxFit.contain,
      alignment: Alignment.center,
      filterQuality: FilterQuality.high,
      errorBuilder: (context, error, stackTrace) {
        return CustomPaint(
          size: Size.square(size),
          painter: ItemPainter(
            itemId: itemId,
            outlined: outlined || shadowed,
          ),
        );
      },
    );

    return Semantics(
      label: itemId,
      image: true,
      child: _ghostHint(picture),
    );
  }
}

class ItemPainter extends CustomPainter {
  ItemPainter({
    required this.itemId,
    required this.outlined,
    this.linesOnly = false,
  });

  final String itemId;
  final bool outlined;
  final bool linesOnly;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final center = rect.center;

    if (itemId.startsWith('color')) {
      _paintColorChip(canvas, size);
      return;
    }

    if (itemId.startsWith('shape')) {
      _paintShape(canvas, size, center);
      return;
    }

    if (itemId.startsWith('number') || itemId.startsWith('letter')) {
      _paintGlyph(canvas, size);
      return;
    }

    paintPictogram(
      canvas,
      size,
      itemId: itemId,
      outlined: outlined,
      linesOnly: linesOnly,
    );
  }

  static const _glyphColors = [
    Color(0xFFE58B8B),
    Color(0xFF89B8E0),
    Color(0xFFF0D56A),
    Color(0xFF8FCB9B),
    Color(0xFFF0A56B),
    Color(0xFFB79AD4),
    Color(0xFFF0A8C4),
    Color(0xFF7DC8C2),
    Color(0xFFC4A484),
    Color(0xFF5D7AA3),
    Color(0xFFF3B89A),
    Color(0xFF86D0B0),
    Color(0xFFC7B4F0),
    Color(0xFFE6C25A),
    Color(0xFF8EC8E8),
  ];

  void _paintGlyph(Canvas canvas, Size size) {
    final isLetter = itemId.startsWith('letter');
    final glyph = isLetter
        ? itemId.substring('letter'.length)
        : itemId.substring('number'.length);
    final index = isLetter
        ? glyph.codeUnitAt(0) - 65
        : (int.tryParse(glyph) ?? 1) - 1;
    final color = _glyphColors[index % _glyphColors.length];
    final chip = RRect.fromRectAndRadius(
      (Offset.zero & size).deflate(size.width * 0.1),
      Radius.circular(size.width * 0.22),
    );
    _paintCutePath(canvas, size, Path()..addRRect(chip), color);

    final painter = TextPainter(
      text: TextSpan(
        text: glyph,
        style: TextStyle(
          fontFamily: 'Fredoka',
          fontSize: size.width * (glyph.length > 1 ? 0.38 : 0.48),
          fontWeight: FontWeight.w700,
          color: outlined
              ? AppColors.ink.withValues(alpha: 0.72)
              : AppColors.ink,
          height: 1,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: size.width);
    painter.paint(
      canvas,
      Offset(
        (size.width - painter.width) / 2,
        (size.height - painter.height) / 2,
      ),
    );
    painter.dispose();
  }

  void _paintColorChip(Canvas canvas, Size size) {
    final color = AppColors.colorSwatches[itemId] ?? AppColors.lavender;
    final w = size.width;
    final h = size.height;
    final body = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.30, h * 0.14, w * 0.40, h * 0.68),
      Radius.circular(w * 0.07),
    );
    canvas.drawRRect(body, Paint()..color = color);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.30, h * 0.14, w * 0.40, h * 0.14),
        Radius.circular(w * 0.05),
      ),
      Paint()..color = const Color(0xFFF7F3EE),
    );
    for (var i = 0; i < 4; i++) {
      final y = h * (0.24 + i * 0.04);
      canvas.drawLine(
        Offset(w * 0.30, y),
        Offset(w * 0.70, y),
        Paint()
          ..color = AppColors.ink.withValues(alpha: 0.08)
          ..strokeWidth = w * 0.012,
      );
    }
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.36, h * 0.78, w * 0.28, h * 0.10),
        Radius.circular(w * 0.04),
      ),
      Paint()..color = color.withValues(alpha: 0.85),
    );
    canvas.drawRRect(
      body,
      Paint()
        ..color = AppColors.ink.withValues(alpha: 0.12)
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.025,
    );
  }

  void _paintShape(Canvas canvas, Size size, Offset center) {
    final path = _shapePath(size, center);
    final color = _shapeColor(itemId);
    _paintCutePath(canvas, size, path, color);
  }

  Color _shapeColor(String id) {
    return switch (id) {
      'shapeCircle' => const Color(0xFF8EC8E8),
      'shapeSquare' => const Color(0xFFC7B4F0),
      'shapeTriangle' => const Color(0xFFF3B48A),
      'shapeStar' => const Color(0xFFF2D56B),
      'shapeHeart' => const Color(0xFFF0A3B8),
      'shapeRectangle' => const Color(0xFF8ED4B5),
      'shapeOval' => const Color(0xFFB7A8E0),
      'shapeDiamond' => const Color(0xFF7EC4DE),
      'shapePentagon' => const Color(0xFFF2B07A),
      'shapeHexagon' => const Color(0xFF86D0B0),
      'shapeCrescent' => const Color(0xFFF4D27A),
      'shapePlus' => const Color(0xFFF0A8C4),
      'shapeOctagon' => const Color(0xFFC4B0E8),
      'shapeArrow' => const Color(0xFF89C4E6),
      'shapeCloud' => const Color(0xFFB9D8F0),
      _ => AppColors.lavender,
    };
  }

  Path _shapePath(Size size, Offset center) {
    switch (itemId) {
      case 'shapeCircle':
        return Path()
          ..addOval(Rect.fromCircle(center: center, radius: size.width * 0.34));
      case 'shapeSquare':
        return Path()..addRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: center,
              width: size.width * 0.58,
              height: size.width * 0.58,
            ),
            Radius.circular(size.width * 0.06),
          ),
        );
      case 'shapeTriangle':
        return _roundPoints([
          Offset(center.dx, size.height * 0.16),
          Offset(size.width * 0.82, size.height * 0.8),
          Offset(size.width * 0.18, size.height * 0.8),
        ], size.width * 0.08);
      case 'shapeStar':
        return _starPath(center, size.width * 0.36, 5);
      case 'shapeHeart':
        return _heartPath(size);
      case 'shapeRectangle':
        return Path()..addRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: center,
              width: size.width * 0.78,
              height: size.height * 0.36,
            ),
            Radius.circular(size.width * 0.07),
          ),
        );
      case 'shapeOval':
        return Path()..addOval(
          Rect.fromCenter(
            center: center,
            width: size.width * 0.72,
            height: size.height * 0.4,
          ),
        );
      case 'shapeDiamond':
        return _roundPoints([
          Offset(center.dx, size.height * 0.12),
          Offset(size.width * 0.86, center.dy),
          Offset(center.dx, size.height * 0.88),
          Offset(size.width * 0.14, center.dy),
        ], size.width * 0.07);
      case 'shapePentagon':
        return _regularPath(
          center,
          size.width * 0.36,
          5,
          -math.pi / 2,
          size.width * 0.07,
        );
      case 'shapeHexagon':
        return _regularPath(center, size.width * 0.35, 6, 0, size.width * 0.07);
      case 'shapeCrescent':
        return _crescentPath(center, size.width * 0.34);
      case 'shapePlus':
        return _plusPath(center, size.width);
      case 'shapeOctagon':
        return _regularPath(
          center,
          size.width * 0.34,
          8,
          math.pi / 8,
          size.width * 0.06,
        );
      case 'shapeArrow':
        return _roundPoints([
          Offset(center.dx, size.height * 0.12),
          Offset(size.width * 0.82, size.height * 0.46),
          Offset(size.width * 0.62, size.height * 0.46),
          Offset(size.width * 0.62, size.height * 0.86),
          Offset(size.width * 0.38, size.height * 0.86),
          Offset(size.width * 0.38, size.height * 0.46),
          Offset(size.width * 0.18, size.height * 0.46),
        ], size.width * 0.06);
      case 'shapeCloud':
        return _cloudPath(size);
      default:
        return Path()
          ..addOval(Rect.fromCircle(center: center, radius: size.width * 0.3));
    }
  }

  void _paintCutePath(Canvas canvas, Size size, Path path, Color color) {
    if (!outlined) {
      final shadow = Paint()
        ..color = color.withValues(alpha: 0.22)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3);
      canvas.drawPath(path.shift(Offset(0, size.height * 0.035)), shadow);
      canvas.drawPath(path, Paint()..color = color);
      canvas.save();
      canvas.clipPath(path);
      canvas.drawCircle(
        Offset(size.width * 0.36, size.height * 0.34),
        size.width * 0.14,
        Paint()..color = Colors.white.withValues(alpha: 0.38),
      );
      canvas.restore();
      canvas.drawPath(
        path,
        Paint()
          ..color = Colors.white.withValues(alpha: 0.28)
          ..style = PaintingStyle.stroke
          ..strokeWidth = size.width * 0.03,
      );
      return;
    }

    canvas.drawPath(path, Paint()..color = color.withValues(alpha: 0.55));
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = size.width * 0.07
        ..strokeJoin = StrokeJoin.round
        ..strokeCap = StrokeCap.round,
    );
  }

  Path _roundPoints(List<Offset> points, double radius) {
    final path = Path();
    if (points.length < 3) {
      return path;
    }
    for (var i = 0; i < points.length; i++) {
      final previous = points[(i - 1 + points.length) % points.length];
      final current = points[i];
      final next = points[(i + 1) % points.length];
      final toPrev = previous - current;
      final toNext = next - current;
      final distPrev = toPrev.distance;
      final distNext = toNext.distance;
      final step = math.min(radius, math.min(distPrev, distNext) * 0.42);
      final start = current + (toPrev / distPrev) * step;
      final end = current + (toNext / distNext) * step;
      if (i == 0) {
        path.moveTo(start.dx, start.dy);
      } else {
        path.lineTo(start.dx, start.dy);
      }
      path.quadraticBezierTo(current.dx, current.dy, end.dx, end.dy);
    }
    path.close();
    return path;
  }

  Path _regularPath(
    Offset center,
    double radius,
    int sides,
    double start,
    double corner,
  ) {
    final points = <Offset>[
      for (var i = 0; i < sides; i++)
        Offset(
          center.dx + radius * math.cos(start + i * 2 * math.pi / sides),
          center.dy + radius * math.sin(start + i * 2 * math.pi / sides),
        ),
    ];
    return _roundPoints(points, corner);
  }

  Path _starPath(Offset center, double radius, int points) {
    final vertices = <Offset>[];
    for (var i = 0; i < points * 2; i++) {
      final r = i.isEven ? radius : radius * 0.42;
      final angle = -math.pi / 2 + i * math.pi / points;
      vertices.add(
        Offset(
          center.dx + r * math.cos(angle),
          center.dy + r * math.sin(angle),
        ),
      );
    }
    return _roundPoints(vertices, radius * 0.12);
  }

  Path _heartPath(Size size) {
    final w = size.width;
    final h = size.height;
    return Path()
      ..moveTo(w * 0.5, h * 0.8)
      ..cubicTo(w * 0.14, h * 0.58, w * 0.1, h * 0.3, w * 0.32, h * 0.24)
      ..cubicTo(w * 0.44, h * 0.2, w * 0.5, h * 0.32, w * 0.5, h * 0.4)
      ..cubicTo(w * 0.5, h * 0.32, w * 0.56, h * 0.2, w * 0.68, h * 0.24)
      ..cubicTo(w * 0.9, h * 0.3, w * 0.86, h * 0.58, w * 0.5, h * 0.8)
      ..close();
  }

  Path _crescentPath(Offset center, double radius) {
    final full = Path()
      ..addOval(Rect.fromCircle(center: center, radius: radius));
    final cut = Path()
      ..addOval(
        Rect.fromCircle(
          center: center.translate(radius * 0.36, -radius * 0.08),
          radius: radius * 0.82,
        ),
      );
    return Path.combine(PathOperation.difference, full, cut);
  }

  Path _plusPath(Offset center, double width) {
    final arm = width * 0.2;
    final length = width * 0.62;
    final radius = Radius.circular(arm * 0.46);
    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: center, width: length, height: arm),
          radius,
        ),
      )
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: center, width: arm, height: length),
          radius,
        ),
      );
    return path;
  }

  Path _cloudPath(Size size) {
    final path = Path();
    path.addOval(
      Rect.fromCircle(
        center: Offset(size.width * 0.32, size.height * 0.56),
        radius: size.width * 0.16,
      ),
    );
    path.addOval(
      Rect.fromCircle(
        center: Offset(size.width * 0.5, size.height * 0.42),
        radius: size.width * 0.2,
      ),
    );
    path.addOval(
      Rect.fromCircle(
        center: Offset(size.width * 0.7, size.height * 0.54),
        radius: size.width * 0.17,
      ),
    );
    path.addRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.22,
          size.height * 0.52,
          size.width * 0.56,
          size.height * 0.2,
        ),
        Radius.circular(size.width * 0.1),
      ),
    );
    return path;
  }

  @override
  bool shouldRepaint(covariant ItemPainter oldDelegate) {
    return oldDelegate.itemId != itemId ||
        oldDelegate.outlined != outlined ||
        oldDelegate.linesOnly != linesOnly;
  }
}
