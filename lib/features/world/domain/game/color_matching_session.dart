import 'dart:math';

import 'package:flutter/material.dart';

import '../../data/world_catalog.dart';
import 'product_accent_colors.dart';
import '../models/world_product.dart';

class ColorMatchingSession {
  ColorMatchingSession({
    required this.categoryId,
    required this.targetColor,
    required this.targetColorId,
    required this.matchingIds,
    required this.shelfProductIds,
    Random? random,
  }) : _random = random ?? Random();

  factory ColorMatchingSession.newRound({
    required String categoryId,
    int shelfSize = 3,
    Random? random,
  }) {
    final rng = random ?? Random();
    final category = WorldCatalog.categoryById(categoryId);
    if (category == null || category.products.isEmpty) {
      return _empty(categoryId, rng);
    }

    final anchors = [
      for (final p in category.products)
        if (ProductAccentColors.hasDominantColor(p.id)) p.id,
    ]..shuffle(rng);

    for (final anchorId in anchors) {
      final built = _buildRound(
        categoryId: categoryId,
        products: category.products,
        anchorId: anchorId,
        shelfSize: shelfSize,
        random: rng,
      );
      if (built != null) {
        return built;
      }
    }
    return _empty(categoryId, rng);
  }

  static ColorMatchingSession _empty(String categoryId, Random rng) {
    return ColorMatchingSession(
      categoryId: categoryId,
      targetColor: ProductAccentColors.colorAt(0),
      targetColorId: ProductAccentColors.colorIds.first,
      matchingIds: const [],
      shelfProductIds: const [],
      random: rng,
    );
  }

  static ColorMatchingSession? _buildRound({
    required String categoryId,
    required List<WorldProduct> products,
    required String anchorId,
    required int shelfSize,
    required Random random,
  }) {
    WorldProduct? anchor;
    for (final p in products) {
      if (p.id == anchorId) {
        anchor = p;
        break;
      }
    }
    if (anchor == null || !ProductAccentColors.hasDominantColor(anchor.id)) {
      return null;
    }

    final targetColor = ProductAccentColors.displayColorForProductId(anchor.id);
    final targetColorId = ProductAccentColors.colorIdForProductId(anchor.id);
    final colorsOnShelf = <String>{targetColorId};
    final distractors = <String>[];

    final pool = [
      for (final p in products)
        if (p.id != anchor.id && ProductAccentColors.hasDominantColor(p.id))
          p.id,
    ]..shuffle(random);

    for (final id in pool) {
      final colorId = ProductAccentColors.colorIdForProductId(id);
      if (colorsOnShelf.contains(colorId)) {
        continue;
      }
      distractors.add(id);
      colorsOnShelf.add(colorId);
      if (distractors.length >= shelfSize - 1) {
        break;
      }
    }
    if (distractors.length < shelfSize - 1) {
      return null;
    }

    final shelf = [anchor.id, ...distractors]..shuffle(random);
    return ColorMatchingSession(
      categoryId: categoryId,
      targetColor: targetColor,
      targetColorId: targetColorId,
      matchingIds: [anchor.id],
      shelfProductIds: shelf,
      random: random,
    );
  }

  final String categoryId;
  final Color targetColor;
  final String targetColorId;
  final List<String> matchingIds;
  final List<String> shelfProductIds;
  final Random _random;

  bool get isPlayable =>
      matchingIds.isNotEmpty && shelfProductIds.length >= 3;

  bool get isComplete => _found.isNotEmpty;

  final Set<String> _found = {};

  int get foundCount => _found.length;

  bool isFound(String productId) => _found.contains(productId);

  bool shouldMatch(String productId) => matchingIds.contains(productId);

  bool tap(String productId) {
    if (!shouldMatch(productId) || _found.contains(productId)) {
      return false;
    }
    _found.add(productId);
    return true;
  }

  WorldProduct? product(String id) => WorldCatalog.productById(id);

  ColorMatchingSession nextRound() {
    return ColorMatchingSession.newRound(categoryId: categoryId, random: _random);
  }
}
