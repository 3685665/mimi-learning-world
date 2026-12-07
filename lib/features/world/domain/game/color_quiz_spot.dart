import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../coloring/coloring_page.dart';
import 'product_accent_colors.dart';

/// Where the color quiz arrow points, and which swatch matches that pixel art.
@immutable
class ColorQuizSpot {
  const ColorQuizSpot({
    required this.colorIndex,
    required this.anchor,
    this.regionId,
  });

  final int colorIndex;
  final Offset anchor;
  final int? regionId;

  static const defaultAnchor = Offset(0.5, 0.44);
}

abstract final class ColorQuizSpotResolver {
  static Future<ColorQuizSpot> resolve(String productId) async {
    final teachingIndex = ProductAccentColors.indexForProductId(productId);
    try {
      final page = await ColoringLibrary.load(productId);
      final spot = _spotFromPage(page, teachingIndex);
      if (spot != null) {
        return spot;
      }
    } on Object {
      // Missing coloring pack — fall back below.
    }
    return ColorQuizSpot(
      colorIndex: teachingIndex,
      anchor: defaultAnchorFor(productId),
    );
  }

  static Offset defaultAnchorFor(String productId) {
    // Slight hash so unrelated icons do not all share one dot.
    final h = productId.hashCode.abs();
    final fx = 0.38 + (h % 17) / 100;
    final fy = 0.36 + (h % 23) / 100;
    return Offset(fx.clamp(0.32, 0.68), fy.clamp(0.28, 0.62));
  }

  static ColorQuizSpot? _spotFromPage(ColoringPage page, int teachingIndex) {
    final minPixels = math.max(48, (page.totalPixels * 0.004).round());
    final accum = _RegionAccum(page.regionCount);

    for (var y = 0; y < page.size; y++) {
      for (var x = 0; x < page.size; x++) {
        final region = page.regionIds[y * page.size + x];
        accum.add(region, x, y);
      }
    }

    final teachingSwatch = ProductAccentColors.colorAt(teachingIndex);

    var bestRegion = 0;
    var bestScore = -1.0;

    for (var region = 1; region <= page.regionCount; region++) {
      if (region == page.paperRegion) {
        continue;
      }
      final stats = accum.of(region);
      if (stats.count < minPixels) {
        continue;
      }
      final color = page.trueColors[region];
      if (_isPaperLike(color)) {
        continue;
      }
      if (ProductAccentColors.indexForColor(color) != teachingIndex) {
        continue;
      }
      final shade = page.regionShade[region].toDouble();
      var score = shade * _saturation(color);
      if (_isSkinLike(color)) {
        score *= 0.28;
      }
      if (score > bestScore) {
        bestScore = score;
        bestRegion = region;
      }
    }

    if (bestRegion == 0) {
      var bestDist = double.infinity;
      for (var region = 1; region <= page.regionCount; region++) {
        if (region == page.paperRegion) {
          continue;
        }
        final stats = accum.of(region);
        if (stats.count < minPixels) {
          continue;
        }
        final color = page.trueColors[region];
        if (_isPaperLike(color) || _isSkinLike(color)) {
          continue;
        }
        final dist = _channelDistance(color, teachingSwatch);
        final shade = page.regionShade[region].toDouble();
        final score = dist - shade * 0.002;
        if (score < bestDist) {
          bestDist = score;
          bestRegion = region;
        }
      }
    }

    if (bestRegion == 0) {
      return null;
    }

    final stats = accum.of(bestRegion);
    final anchor = Offset(
      (stats.sumX / stats.count + 0.5) / page.size,
      (stats.sumY / stats.count + 0.5) / page.size,
    );
    return ColorQuizSpot(
      colorIndex: teachingIndex,
      anchor: Offset(
        anchor.dx.clamp(0.12, 0.88),
        anchor.dy.clamp(0.12, 0.88),
      ),
      regionId: bestRegion,
    );
  }

  static double _channelDistance(Color a, Color b) {
    final dr = (a.r - b.r) * 255;
    final dg = (a.g - b.g) * 255;
    final db = (a.b - b.b) * 255;
    return dr * dr + dg * dg + db * db;
  }

  static bool _isPaperLike(Color color) {
    return color.computeLuminance() > 0.88;
  }

  static bool _isSkinLike(Color color) {
    final lum = color.computeLuminance();
    if (lum < 0.28 || lum > 0.82) {
      return false;
    }
    final r = color.r;
    final g = color.g;
    final b = color.b;
    return r > g && g > b * 0.85 && r - b < 0.55;
  }

  static double _saturation(Color color) {
    final max = math.max(color.r, math.max(color.g, color.b));
    final min = math.min(color.r, math.min(color.g, color.b));
    if (max <= 0.001) {
      return 0;
    }
    return (max - min) / max;
  }
}

final class _RegionAccum {
  _RegionAccum(int regionCount)
      : counts = List.filled(regionCount + 1, 0),
        sumX = List.filled(regionCount + 1, 0.0),
        sumY = List.filled(regionCount + 1, 0.0);

  final List<int> counts;
  final List<double> sumX;
  final List<double> sumY;

  void add(int region, int x, int y) {
    if (region <= 0 || region >= counts.length) {
      return;
    }
    counts[region]++;
    sumX[region] += x;
    sumY[region] += y;
  }

  ({int count, double sumX, double sumY}) of(int region) {
    return (count: counts[region], sumX: sumX[region], sumY: sumY[region]);
  }
}
