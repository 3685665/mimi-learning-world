import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../models/world_product.dart';
import 'clothes_accent_map.dart';
import 'product_accent_map.dart';

/// Kid color swatches for the Colors game — same hues as the colors lesson.
abstract final class ProductAccentColors {
  static const red = 0;
  static const orange = 1;
  static const yellow = 2;
  static const green = 3;
  static const blue = 4;
  static const purple = 5;
  static const pink = 6;
  static const brown = 7;
  static const black = 8;
  static const white = 9;
  static const gray = 10;

  static const colorIds = <String>[
    'colorRed',
    'colorOrange',
    'colorYellow',
    'colorGreen',
    'colorBlue',
    'colorPurple',
    'colorPink',
    'colorBrown',
    'colorBlack',
    'colorWhite',
    'colorGray',
  ];

  static List<Color> get palette => [
    for (final id in colorIds) AppColors.colorSwatches[id]!,
  ];

  static Color colorAt(int index) =>
      AppColors.colorSwatches[colorIds[index.clamp(0, colorIds.length - 1)]]!;

  static String colorIdAt(int index) =>
      colorIds[index.clamp(0, colorIds.length - 1)];

  static int indexForColor(Color color) {
    var best = red;
    var bestDist = double.infinity;
    for (var i = 0; i < colorIds.length; i++) {
      final d = _channelDistance(color, colorAt(i));
      if (d < bestDist) {
        bestDist = d;
        best = i;
      }
    }
    return best;
  }

  static double _channelDistance(Color a, Color b) {
    final dr = (a.r - b.r) * 255;
    final dg = (a.g - b.g) * 255;
    final db = (a.b - b.b) * 255;
    return dr * dr + dg * dg + db * db;
  }

  /// Teaching shapes in [colors_shapes] carry a kid-visible fill hue.
  static const shapeDisplayColors = <String, Color>{
    'shapeArrow': Color(0xFF89C4E6),
    'shapeCircle': Color(0xFF8EC8E8),
    'shapeCloud': Color(0xFFB9D8F0),
    'shapeCrescent': Color(0xFFF4D27A),
    'shapeDiamond': Color(0xFF7EC4DE),
    'shapeHeart': Color(0xFFF0A3B8),
    'shapeHexagon': Color(0xFF86D0B0),
  };

  static bool _isLessonColorId(String productId) =>
      AppColors.colorSwatches.containsKey(productId);

  static bool hasDominantColor(String productId) {
    if (_isLessonColorId(productId)) {
      return true;
    }
    if (shapeDisplayColors.containsKey(productId)) {
      return true;
    }
    if (ProductAccentMap.quizDisplayArgbByProductId.containsKey(productId)) {
      return ProductAccentMap.paletteIndexByProductId.containsKey(productId);
    }
    if (ClothesAccentMap.quizDisplayArgbByProductId.containsKey(productId)) {
      return ClothesAccentMap.paletteIndexByProductId.containsKey(productId);
    }
    return false;
  }

  static Color displayColorForProductId(String productId) {
    final lesson = AppColors.colorSwatches[productId];
    if (lesson != null) {
      return lesson;
    }
    final shape = shapeDisplayColors[productId];
    if (shape != null) {
      return shape;
    }
    final homeArgb = ProductAccentMap.quizDisplayArgbByProductId[productId];
    if (homeArgb != null) {
      return Color(homeArgb);
    }
    final clothesArgb = ClothesAccentMap.quizDisplayArgbByProductId[productId];
    if (clothesArgb != null) {
      return Color(clothesArgb);
    }
    return forProductId(productId);
  }

  static int indexForProductId(String productId) {
    final lesson = AppColors.colorSwatches[productId];
    if (lesson != null) {
      final idx = colorIds.indexOf(productId);
      if (idx >= 0) {
        return idx;
      }
      return indexForColor(lesson);
    }
    final shape = shapeDisplayColors[productId];
    if (shape != null) {
      return indexForColor(shape);
    }
    final clothesIndex = ClothesAccentMap.paletteIndexByProductId[productId];
    if (clothesIndex != null) {
      return clothesIndex.clamp(0, colorIds.length - 1);
    }
    final index = ProductAccentMap.paletteIndexByProductId[productId];
    if (index != null) {
      return index.clamp(0, colorIds.length - 1);
    }
    return productId.hashCode.abs() % colorIds.length;
  }

  static Color forProductId(String productId) =>
      colorAt(indexForProductId(productId));

  static String colorIdForProductId(String productId) {
    if (_isLessonColorId(productId)) {
      return productId;
    }
    if (shapeDisplayColors.containsKey(productId)) {
      return 'shape_$productId';
    }
    return colorIdAt(indexForProductId(productId));
  }

  static bool sameAccent(Color a, Color b) => a.toARGB32() == b.toARGB32();

  static List<String> productIdsMatching(
    Iterable<WorldProduct> products,
    Color color,
  ) {
    return [
      for (final p in products)
        if (sameAccent(forProductId(p.id), color)) p.id,
    ];
  }
}
