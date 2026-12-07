import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import 'coloring_page.dart';

/// One freehand crayon stroke. Points are fractions of the canvas so a stroke
/// keeps its shape when the layout changes.
class ColoringStroke {
  ColoringStroke({
    required this.color,
    required this.width,
    required this.points,
  });

  final Color color;
  final double width;
  final List<Offset> points;

  ColoringStroke copy() {
    return ColoringStroke(
      color: color,
      width: width,
      points: List<Offset>.of(points),
    );
  }

  bool touches(Offset point, double radius) {
    for (final candidate in points) {
      if ((candidate - point).distance <= radius) {
        return true;
      }
    }
    return false;
  }
}

/// What the child is painting with.
enum ColoringTool { fill, brush, eraser }

/// Mutable painting state for a single [ColoringPage].
///
/// Undo keeps whole snapshots rather than a list of inverse operations. A
/// snapshot is only a few hundred bytes of region colours plus the stroke list,
/// so this stays cheap while being impossible to get wrong.
class ColoringBoard {
  ColoringBoard(this.page) : _regionColors = Uint32List(page.regionCount + 1);

  static const _maxHistory = 40;

  /// Progress needed before the win moment and the next picture.
  static const completionThreshold = 0.95;

  final ColoringPage page;
  final Uint32List _regionColors;
  final List<ColoringStroke> _strokes = <ColoringStroke>[];
  final List<_Snapshot> _history = <_Snapshot>[];

  ColoringStroke? _active;

  int _coverageStamp = 0;
  int _cachedCoverageStamp = -1;
  double? _cachedCoverage;

  Uint32List get regionColors => _regionColors;
  List<ColoringStroke> get strokes => _strokes;
  ColoringStroke? get activeStroke => _active;
  bool get canUndo => _history.isNotEmpty;

  bool get isBlank {
    if (_strokes.isNotEmpty || _active != null) {
      return false;
    }
    for (var region = 1; region <= page.regionCount; region++) {
      if (_regionColors[region] != 0) {
        return false;
      }
    }
    return true;
  }

  /// Share of page pixels that have paint on them, background included.
  ///
  /// Filled regions and crayon strokes both count, weighted by how large each
  /// region is on the page.
  double get coverage {
    if (_cachedCoverage != null && _cachedCoverageStamp == _coverageStamp) {
      return _cachedCoverage!;
    }
    _cachedCoverage = _computeCoverage();
    _cachedCoverageStamp = _coverageStamp;
    return _cachedCoverage!;
  }

  void _touchCoverage() {
    _coverageStamp++;
    _cachedCoverage = null;
  }

  double _computeCoverage() {
    final size = page.size;
    final total = page.totalPixels;
    if (total == 0) {
      return 0;
    }

    final regions = page.regionIds;
    final fills = _regionColors;
    final strokes = <ColoringStroke>[
      ..._strokes,
      ?_active,
    ];

    var painted = 0;
    for (var y = 0; y < size; y++) {
      final fy = (y + 0.5) / size;
      for (var x = 0; x < size; x++) {
        final region = regions[y * size + x];
        if (fills[region] != 0) {
          painted++;
          continue;
        }
        if (strokes.isEmpty) {
          continue;
        }
        final fx = (x + 0.5) / size;
        final point = Offset(fx, fy);
        for (final stroke in strokes) {
          if (_strokeHits(stroke, point)) {
            painted++;
            break;
          }
        }
      }
    }
    return painted / total;
  }

  /// Matches the crayon halo drawn in [ColoringPainter._drawStroke].
  bool _strokeHits(ColoringStroke stroke, Offset point) {
    final radius = stroke.width * 0.64;
    final points = stroke.points;
    if (points.isEmpty) {
      return false;
    }
    if (points.length == 1) {
      return (point - points.first).distance <= radius;
    }
    for (var index = 0; index < points.length - 1; index++) {
      if (_distanceToSegment(point, points[index], points[index + 1]) <=
          radius) {
        return true;
      }
    }
    return false;
  }

  double _distanceToSegment(Offset point, Offset start, Offset end) {
    final along = end - start;
    final lengthSquared = along.dx * along.dx + along.dy * along.dy;
    if (lengthSquared == 0) {
      return (point - start).distance;
    }
    final t = ((point.dx - start.dx) * along.dx +
            (point.dy - start.dy) * along.dy) /
        lengthSquared;
    final clamped = t.clamp(0.0, 1.0);
    final nearest = Offset(
      start.dx + along.dx * clamped,
      start.dy + along.dy * clamped,
    );
    return (point - nearest).distance;
  }

  void _remember() {
    _history.add(
      _Snapshot(
        colors: Uint32List.fromList(_regionColors),
        strokes: [for (final stroke in _strokes) stroke.copy()],
      ),
    );
    if (_history.length > _maxHistory) {
      _history.removeAt(0);
    }
  }

  /// Pours [color] into the region under [fraction]. Returns false when the
  /// tap changed nothing, so the caller can skip a repaint and a sound.
  bool fillAt(Offset fraction, Color color) {
    final region = page.regionAtFraction(fraction.dx, fraction.dy);
    if (region == 0) {
      return false;
    }
    final value = color.toARGB32();
    if (_regionColors[region] == value) {
      return false;
    }
    _remember();
    _regionColors[region] = value;
    _touchCoverage();
    return true;
  }

  void beginStroke(Offset fraction, Color color, double width) {
    _remember();
    _active = ColoringStroke(color: color, width: width, points: [fraction]);
  }

  void extendStroke(Offset fraction) {
    final active = _active;
    if (active == null) {
      return;
    }
    final last = active.points.last;
    // Skip points the child barely moved so the path stays light to draw.
    if ((fraction - last).distance < 0.004) {
      return;
    }
    active.points.add(fraction);
    _touchCoverage();
  }

  void endStroke() {
    final active = _active;
    _active = null;
    if (active == null) {
      return;
    }
    _strokes.add(active);
    _touchCoverage();
  }

  /// Rubs out strokes and poured colour under [fraction].
  bool eraseAt(Offset fraction, double radius, {required bool first}) {
    var changed = false;
    final remaining = <ColoringStroke>[];
    for (final stroke in _strokes) {
      if (stroke.touches(fraction, radius)) {
        changed = true;
      } else {
        remaining.add(stroke);
      }
    }

    final region = page.regionAtFraction(fraction.dx, fraction.dy);
    final clearsFill = region != 0 && _regionColors[region] != 0;
    if (!changed && !clearsFill) {
      return false;
    }
    if (first) {
      _remember();
    }
    _strokes
      ..clear()
      ..addAll(remaining);
    if (clearsFill) {
      _regionColors[region] = 0;
    }
    _touchCoverage();
    return true;
  }

  void undo() {
    if (_history.isEmpty) {
      return;
    }
    final snapshot = _history.removeLast();
    _regionColors.setAll(0, snapshot.colors);
    _strokes
      ..clear()
      ..addAll(snapshot.strokes);
    _active = null;
    _touchCoverage();
  }

  void clear() {
    if (isBlank) {
      return;
    }
    _remember();
    _regionColors.fillRange(0, _regionColors.length, 0);
    _strokes.clear();
    _active = null;
    _touchCoverage();
  }
}

class _Snapshot {
  const _Snapshot({required this.colors, required this.strokes});

  final Uint32List colors;
  final List<ColoringStroke> strokes;
}

/// Builds the flat colour layer that sits under the printed outline.
///
/// Unfilled pixels stay fully transparent so the paper grain under the page
/// can show through. Poured colour is shaded only a little, so a child's red
/// still reads as the red they picked rather than a muddy watercolour stain.
Future<ui.Image> buildFillImage(ColoringPage page, Uint32List regionColors) {
  final count = page.size * page.size;
  final out = Uint8List(count * 4);

  for (var index = 0; index < count; index++) {
    final offset = index * 4;
    final region = page.regionIds[index];
    final argb = regionColors[region];
    if (argb == 0) {
      continue;
    }

    final mean = page.regionShade[region];
    // 256 means "exactly this region's average brightness".
    final relative = (page.shade[index] << 8) ~/ (mean == 0 ? 1 : mean);
    var factor = 232 + ((48 * relative) >> 8);
    if (factor < 210) {
      factor = 210;
    } else if (factor > 276) {
      factor = 276;
    }

    final red = ((argb >> 16 & 0xFF) * factor) >> 8;
    final green = ((argb >> 8 & 0xFF) * factor) >> 8;
    final blue = ((argb & 0xFF) * factor) >> 8;
    out[offset] = red > 255 ? 255 : red;
    out[offset + 1] = green > 255 ? 255 : green;
    out[offset + 2] = blue > 255 ? 255 : blue;
    out[offset + 3] = 0xFF;
  }

  return _decode(out, page.size);
}

/// Ink of the printed line. A warm near-black reads as a crayon book rather
/// than a photocopy, and is kinder to look at for a long sitting.
const coloringInk = Color(0xFF3A2E2C);

/// Builds the printed outline layer that sits on top of everything.
///
/// Uses the packed stroke from the generator as-is (no extra contour dilation).
Future<ui.Image> buildOutlineImage(ColoringPage page) {
  final size = page.size;
  final count = size * size;
  final regions = page.regionIds;
  final paper = page.paperRegion;

  final ink = Uint8List(count);
  for (var index = 0; index < count; index++) {
    if (regions[index] != paper) {
      ink[index] = page.outline[index];
    }
  }

  final out = Uint8List(count * 4);
  for (var y = 0; y < size; y++) {
    for (var x = 0; x < size; x++) {
      final index = y * size + x;
      var sum = 0;
      var samples = 0;
      for (var dy = -1; dy <= 1; dy++) {
        final yy = y + dy;
        if (yy < 0 || yy >= size) {
          continue;
        }
        for (var dx = -1; dx <= 1; dx++) {
          final xx = x + dx;
          if (xx < 0 || xx >= size) {
            continue;
          }
          sum += ink[yy * size + xx];
          samples++;
        }
      }
      final smoothed = sum ~/ (samples == 0 ? 1 : samples);
      out[index * 4 + 3] = smoothed < 28 ? 0 : smoothed;
    }
  }
  return _decode(out, page.size);
}

Future<ui.Image> _decode(Uint8List rgba, int size) {
  final completer = Completer<ui.Image>();
  ui.decodeImageFromPixels(
    rgba,
    size,
    size,
    ui.PixelFormat.rgba8888,
    completer.complete,
  );
  return completer.future;
}

/// Paints paper, poured colour, crayon strokes and the printed outline.
class ColoringPainter extends CustomPainter {
  ColoringPainter({
    required this.fill,
    required this.outline,
    required this.strokes,
    required this.activeStroke,
    required this.revision,
  });

  final ui.Image? fill;
  final ui.Image? outline;
  final List<ColoringStroke> strokes;
  final ColoringStroke? activeStroke;

  /// Bumped by the screen whenever the painting changed, because the stroke
  /// list is mutated in place rather than replaced.
  final int revision;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(rect, Paint()..color = const Color(0xFFFFFDF7));
    _paintPaper(canvas, size);

    final image = fill;
    if (image != null) {
      canvas.drawImageRect(
        image,
        Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()),
        rect,
        Paint()..filterQuality = FilterQuality.high,
      );
    }

    canvas.save();
    canvas.clipRect(rect);
    for (final stroke in strokes) {
      _drawStroke(canvas, size, stroke);
    }
    final active = activeStroke;
    if (active != null) {
      _drawStroke(canvas, size, active);
    }
    canvas.restore();

    final lines = outline;
    if (lines != null) {
      canvas.drawImageRect(
        lines,
        Rect.fromLTWH(0, 0, lines.width.toDouble(), lines.height.toDouble()),
        rect,
        Paint()
          // The line map is drawn well above its own resolution on a tablet, so
          // it is sampled at the best quality the engine offers rather than the
          // fill's cheaper filter; anything less turns a whisker into a smudge.
          ..filterQuality = FilterQuality.high
          ..colorFilter = const ColorFilter.mode(coloringInk, BlendMode.srcIn),
      );
    }
  }

  /// A hint of paper grain, so the page does not read as a blank screen.
  void _paintPaper(Canvas canvas, Size size) {
    final grain = Paint()..color = const Color(0x0EBFA98C);
    final step = size.shortestSide / 9;
    for (var index = 0; index < 9; index++) {
      final y = step * index + step * 0.5;
      canvas.drawCircle(
        Offset(size.width * (index.isEven ? 0.24 : 0.72), y),
        step * 0.62,
        grain,
      );
    }
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = const RadialGradient(
          radius: 0.85,
          colors: [Color(0x00000000), Color(0x0A6B5B4A)],
        ).createShader(Offset.zero & size),
    );
  }

  void _drawStroke(Canvas canvas, Size size, ColoringStroke stroke) {
    final width = stroke.width * size.shortestSide;

    Offset scale(Offset point) =>
        Offset(point.dx * size.width, point.dy * size.height);

    if (stroke.points.length == 1) {
      canvas.drawCircle(
        scale(stroke.points.first),
        width / 2,
        Paint()..color = stroke.color,
      );
      return;
    }

    // Corners are rounded off through the midpoints between samples, because a
    // finger dragged across glass arrives as a polyline and a child's crayon
    // never has hard corners in it.
    final path = Path();
    var previous = scale(stroke.points.first);
    path.moveTo(previous.dx, previous.dy);
    for (var index = 1; index < stroke.points.length; index++) {
      final point = scale(stroke.points[index]);
      final middle = (previous + point) / 2;
      path.quadraticBezierTo(previous.dx, previous.dy, middle.dx, middle.dy);
      previous = point;
    }
    path.lineTo(previous.dx, previous.dy);

    // A soft halo under a firm core is what makes wax read as wax instead of a
    // vector line.
    canvas.drawPath(
      path,
      Paint()
        ..color = stroke.color.withValues(alpha: 0.34)
        ..strokeWidth = width * 1.28
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, width * 0.16),
    );
    canvas.drawPath(
      path,
      Paint()
        ..color = stroke.color
        ..strokeWidth = width
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke,
    );
  }

  @override
  bool shouldRepaint(covariant ColoringPainter oldDelegate) {
    return oldDelegate.revision != revision ||
        oldDelegate.fill != fill ||
        oldDelegate.outline != outline;
  }
}
