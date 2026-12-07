import 'dart:math';

import '../../data/world_catalog.dart';
import '../models/world_product.dart';

/// One target at a time on a shelf of distractors.
class FindProductSession {
  FindProductSession({
    required this.categoryId,
    required this.targetQueue,
    required this.shelfProductIds,
    Random? random,
  }) : _random = random ?? Random();

  factory FindProductSession.newRound({
    required String categoryId,
    int targetCount = 3,
    int shelfSize = 3,
    Random? random,
  }) {
    final rng = random ?? Random();
    final category = WorldCatalog.categoryById(categoryId);
    if (category == null || category.products.isEmpty) {
      return FindProductSession(
        categoryId: categoryId,
        targetQueue: const [],
        shelfProductIds: const [],
        random: rng,
      );
    }
    final pool = category.products.map((p) => p.id).toList()..shuffle(rng);
    final targets = pool.take(targetCount.clamp(1, pool.length)).toList();
    final distractorCount =
        (shelfSize - targets.length).clamp(0, pool.length - targets.length);
    final distractors = pool
        .where((id) => !targets.contains(id))
        .take(distractorCount)
        .toList();
    final shelf = [...targets, ...distractors]..shuffle(rng);
    return FindProductSession(
      categoryId: categoryId,
      targetQueue: targets,
      shelfProductIds: shelf,
      random: rng,
    );
  }

  final String categoryId;
  final List<String> targetQueue;
  final List<String> shelfProductIds;
  final Random _random;

  var _targetIndex = 0;

  String? get currentTargetId =>
      _targetIndex < targetQueue.length ? targetQueue[_targetIndex] : null;

  int get resolvedCount => _targetIndex;

  bool get isComplete => _targetIndex >= targetQueue.length;

  bool isCurrentTarget(String productId) => productId == currentTargetId;

  /// True when the tap advances to the next target.
  bool tapCorrect(String productId) {
    if (productId != currentTargetId) {
      return false;
    }
    _targetIndex++;
    return true;
  }

  WorldProduct? product(String id) => WorldCatalog.productById(id);

  FindProductSession nextRound() {
    return FindProductSession.newRound(categoryId: categoryId, random: _random);
  }
}
