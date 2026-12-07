import 'dart:math';

import '../../data/world_catalog.dart';
import '../models/world_product.dart';

/// One shopping-list round: pick [targetIds] from the shelf ([shelfProductIds]).
class ShoppingListSession {
  ShoppingListSession({
    required this.categoryId,
    required this.targetIds,
    required this.shelfProductIds,
    Random? random,
  }) : _random = random ?? Random();

  factory ShoppingListSession.newRound({
    required String categoryId,
    int targetCount = 3,
    int shelfSize = 9,
    Random? random,
  }) {
    final rng = random ?? Random();
    final category = WorldCatalog.categoryById(categoryId);
    if (category == null || category.products.isEmpty) {
      return ShoppingListSession(
        categoryId: categoryId,
        targetIds: const [],
        shelfProductIds: const [],
        random: rng,
      );
    }

    final poolIds = category.products.map((p) => p.id).toList();
    final maxShelf = shelfSize.clamp(1, poolIds.length);
    final wantTargets = targetCount.clamp(1, maxShelf);

    final pool = List<String>.from(poolIds)..shuffle(rng);
    final targets = pool.take(wantTargets).toList();
    final targetSet = targets.toSet();
    final distractorSlots = maxShelf - targets.length;
    final distractors = pool
        .where((id) => !targetSet.contains(id))
        .take(distractorSlots)
        .toList();
    final shelf = [...targets, ...distractors]..shuffle(rng);

    return ShoppingListSession(
      categoryId: categoryId,
      targetIds: targets,
      shelfProductIds: shelf,
      random: rng,
    );
  }

  final String categoryId;
  final List<String> targetIds;
  final List<String> shelfProductIds;
  final Random _random;

  final Set<String> _collected = {};

  bool get hasRound => targetIds.isNotEmpty && shelfProductIds.isNotEmpty;

  List<String> get remainingTargets =>
      targetIds.where((id) => !_collected.contains(id)).toList();

  String? get activeTargetId {
    for (final id in targetIds) {
      if (!_collected.contains(id)) {
        return id;
      }
    }
    return null;
  }

  bool get isComplete => hasRound && remainingTargets.isEmpty;

  int get collectedCount => _collected.length;

  double get progress =>
      targetIds.isEmpty ? 0 : collectedCount / targetIds.length;

  bool isTarget(String productId) => targetIds.contains(productId);

  bool isCollected(String productId) => _collected.contains(productId);

  /// True when this tap adds a new item from the list.
  bool collect(String productId) {
    if (!isTarget(productId) || _collected.contains(productId)) {
      return false;
    }
    _collected.add(productId);
    return true;
  }

  WorldProduct? product(String id) => WorldCatalog.productById(id);

  ShoppingListSession nextRound() {
    return ShoppingListSession.newRound(
      categoryId: categoryId,
      random: _random,
    );
  }
}
