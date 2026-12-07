import 'dart:math';

import '../../data/world_catalog.dart';
import '../models/world_product.dart';

/// Flip cards to find matching product pairs.
class MemorySession {
  MemorySession({
    required this.categoryId,
    required this.cardProductIds,
    Random? random,
  }) : _random = random ?? Random();

  factory MemorySession.newRound({
    required String categoryId,
    int pairCount = 4,
    Random? random,
  }) {
    final rng = random ?? Random();
    final category = WorldCatalog.categoryById(categoryId);
    if (category == null || category.products.isEmpty) {
      return MemorySession(
        categoryId: categoryId,
        cardProductIds: const [],
        random: rng,
      );
    }
    final pool = category.products.map((p) => p.id).toList()..shuffle(rng);
    final pairs = pool.take(pairCount.clamp(2, pool.length)).toList();
    final cards = [...pairs, ...pairs]..shuffle(rng);
    return MemorySession(
      categoryId: categoryId,
      cardProductIds: cards,
      random: rng,
    );
  }

  final String categoryId;
  final List<String> cardProductIds;
  final Random _random;

  final Set<int> _matchedIndices = {};
  int? _firstIndex;
  int? _secondIndex;
  var _locked = false;

  int? get firstIndex => _firstIndex;
  int? get secondIndex => _secondIndex;
  bool get isLocked => _locked;

  bool get isComplete => _matchedIndices.length >= cardProductIds.length;

  int get matchedPairCount => _matchedIndices.length ~/ 2;

  bool isFaceUp(int index) =>
      _matchedIndices.contains(index) ||
      index == _firstIndex ||
      index == _secondIndex;

  bool isMatched(int index) => _matchedIndices.contains(index);

  /// Starts or completes a two-card turn. Returns outcome for UI feedback.
  MemoryTapOutcome tap(int index) {
    if (_locked ||
        index < 0 ||
        index >= cardProductIds.length ||
        _matchedIndices.contains(index) ||
        index == _firstIndex) {
      return MemoryTapOutcome.ignored;
    }
    if (_firstIndex == null) {
      _firstIndex = index;
      return MemoryTapOutcome.revealed;
    }
    _secondIndex = index;
    final a = cardProductIds[_firstIndex!];
    final b = cardProductIds[index];
    if (a == b) {
      _matchedIndices.add(_firstIndex!);
      _matchedIndices.add(index);
      _firstIndex = null;
      _secondIndex = null;
      return MemoryTapOutcome.match;
    }
    _locked = true;
    return MemoryTapOutcome.mismatch;
  }

  void resolveMismatch() {
    _firstIndex = null;
    _secondIndex = null;
    _locked = false;
  }

  WorldProduct? productAt(int index) {
    if (index < 0 || index >= cardProductIds.length) {
      return null;
    }
    return WorldCatalog.productById(cardProductIds[index]);
  }

  MemorySession nextRound({int? pairCount}) {
    return MemorySession.newRound(
      categoryId: categoryId,
      pairCount: pairCount ?? 4,
      random: _random,
    );
  }
}

enum MemoryTapOutcome { ignored, revealed, match, mismatch }
