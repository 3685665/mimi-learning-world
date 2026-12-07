import 'dart:math';

import '../../data/world_catalog.dart';
import '../models/world_product.dart';

/// Count how many of one product are shown; pick the number.
class CountProductsSession {
  CountProductsSession({
    required this.categoryId,
    required this.productId,
    required this.displayCount,
    required this.choices,
    Random? random,
  }) : _random = random ?? Random();

  factory CountProductsSession.newRound({
    required String categoryId,
    Random? random,
  }) {
    final rng = random ?? Random();
    final category = WorldCatalog.categoryById(categoryId);
    if (category == null || category.products.isEmpty) {
      return CountProductsSession(
        categoryId: categoryId,
        productId: '',
        displayCount: 0,
        choices: const [],
        random: rng,
      );
    }
    final pool = category.products.map((p) => p.id).toList()..shuffle(rng);
    final productId = pool.first;
    final displayCount = 2 + rng.nextInt(4);
    final wrong = <int>{};
    while (wrong.length < 3) {
      final n = 1 + rng.nextInt(6);
      if (n != displayCount) {
        wrong.add(n);
      }
    }
    final choices = [displayCount, ...wrong]..shuffle(rng);
    return CountProductsSession(
      categoryId: categoryId,
      productId: productId,
      displayCount: displayCount,
      choices: choices,
      random: rng,
    );
  }

  final String categoryId;
  final String productId;
  final int displayCount;
  final List<int> choices;
  final Random _random;

  var _answered = false;
  var _wasCorrect = false;

  bool get isComplete => _answered && _wasCorrect;

  bool get answered => _answered;

  bool answer(int value) {
    if (_answered) {
      return false;
    }
    _answered = true;
    _wasCorrect = value == displayCount;
    return _wasCorrect;
  }

  WorldProduct? get product =>
      productId.isEmpty ? null : WorldCatalog.productById(productId);

  CountProductsSession nextRound() {
    return CountProductsSession.newRound(categoryId: categoryId, random: _random);
  }
}
