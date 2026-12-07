import 'dart:math' as math;

import '../models/game_item.dart';

enum PlacementOutcome { correct, incorrect, alreadyPlaced, unknownItem }

class MatchingSession {
  const MatchingSession({
    required this.allItems,
    required this.itemsPerRound,
    required this.placedIds,
    required this.roundStartIndex,
    required this.slotOrder,
    required this.trayOrder,
  });

  factory MatchingSession.start({
    required List<GameItem> allItems,
    required int itemsPerRound,
    math.Random? random,
  }) {
    if (allItems.isEmpty) {
      throw ArgumentError('A matching session needs at least one item.');
    }
    if (itemsPerRound < 1) {
      throw ArgumentError('itemsPerRound must be at least 1.');
    }
    final roundItems = _roundItemsAt(allItems, 0, itemsPerRound);
    final order = _shuffleRound(roundItems, random ?? math.Random());
    return MatchingSession(
      allItems: List<GameItem>.unmodifiable(allItems),
      itemsPerRound: itemsPerRound,
      placedIds: const {},
      roundStartIndex: 0,
      slotOrder: order.slot,
      trayOrder: order.tray,
    );
  }

  final List<GameItem> allItems;
  final int itemsPerRound;
  final Set<String> placedIds;
  final int roundStartIndex;

  /// Top-row slot order for the current round (shuffled).
  final List<String> slotOrder;

  /// Bottom-tray order for the current round (shuffled independently).
  final List<String> trayOrder;

  Map<String, GameItem> get _byId => {
    for (final item in allItems) item.id: item,
  };

  static List<GameItem> _roundItemsAt(
    List<GameItem> items,
    int startIndex,
    int itemsPerRound,
  ) {
    final remaining = items.length - startIndex;
    if (remaining <= 0) {
      return const [];
    }
    return items
        .skip(startIndex)
        .take(math.min(itemsPerRound, remaining))
        .toList(growable: false);
  }

  static ({List<String> slot, List<String> tray}) _shuffleRound(
    List<GameItem> roundItems,
    math.Random random,
  ) {
    final ids = roundItems.map((item) => item.id).toList(growable: false);
    final slot = List<String>.from(ids)..shuffle(random);
    final tray = List<String>.from(ids)..shuffle(random);
    return (slot: slot, tray: tray);
  }

  int get totalCount => allItems.length;

  /// Matches finished in earlier rounds plus the current round.
  int get completedMatches => roundStartIndex + placedIds.length;

  int get placedCount => completedMatches;

  bool get isComplete =>
      isRoundComplete && completedMatches >= totalCount;

  List<GameItem> get currentRoundItems {
    return slotOrder.map((id) => _byId[id]!).toList(growable: false);
  }

  List<GameItem> get unplacedInRound {
    return trayOrder
        .where((id) => !placedIds.contains(id))
        .map((id) => _byId[id]!)
        .toList(growable: false);
  }

  bool get isRoundComplete {
    return currentRoundItems.isNotEmpty &&
        currentRoundItems.every((item) => placedIds.contains(item.id));
  }

  PlacementOutcome evaluate(String itemId, String targetId) {
    final exists = allItems.any((item) => item.id == itemId);
    if (!exists) {
      return PlacementOutcome.unknownItem;
    }
    if (placedIds.contains(itemId)) {
      return PlacementOutcome.alreadyPlaced;
    }
    return itemId == targetId
        ? PlacementOutcome.correct
        : PlacementOutcome.incorrect;
  }

  MatchingSession placeCorrect(String itemId) {
    if (placedIds.contains(itemId)) {
      return this;
    }
    return MatchingSession(
      allItems: allItems,
      itemsPerRound: itemsPerRound,
      placedIds: {...placedIds, itemId},
      roundStartIndex: roundStartIndex,
      slotOrder: slotOrder,
      trayOrder: trayOrder,
    );
  }

  MatchingSession advanceRound({math.Random? random}) {
    if (!isRoundComplete || isComplete) {
      return this;
    }
    final nextStart = roundStartIndex + currentRoundItems.length;
    final roundItems = _roundItemsAt(allItems, nextStart, itemsPerRound);
    final order = _shuffleRound(roundItems, random ?? math.Random());
    return MatchingSession(
      allItems: allItems,
      itemsPerRound: itemsPerRound,
      placedIds: const {},
      roundStartIndex: nextStart,
      slotOrder: order.slot,
      trayOrder: order.tray,
    );
  }

  MatchingSession restart() {
    return MatchingSession.start(
      allItems: allItems,
      itemsPerRound: itemsPerRound,
    );
  }
}
