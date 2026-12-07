import 'dart:math' as math;

import '../models/game_item.dart';

/// How many correct matches or listen questions one play-through should last.
abstract final class PlaySession {
  /// Listen-quiz questions per category play-through.
  static const standardLength = 15;

  /// Match rounds before the session ends (items per round × this count).
  static const standardMatchRounds = 15;

  static int matchSessionLength(int itemsPerRound) =>
      standardMatchRounds * itemsPerRound;

  /// Builds a fixed-length queue from a category pool, repeating items when
  /// needed. No round contains the same item id twice so match slots stay unique.
  static List<GameItem> buildItemQueue(
    List<GameItem> pool, {
    int length = standardLength,
    required int itemsPerRound,
    math.Random? random,
  }) {
    if (pool.isEmpty) {
      return const [];
    }
    if (length < 1) {
      throw ArgumentError('length must be at least 1.');
    }
    if (itemsPerRound < 1) {
      throw ArgumentError('itemsPerRound must be at least 1.');
    }

    final rng = random ?? math.Random();
    final queue = <GameItem>[];

    while (queue.length < length) {
      final roundStart = queue.length;
      final roundCap = math.min(itemsPerRound, length - roundStart);
      final roundIds = <String>{};
      var guard = 0;

      while (queue.length - roundStart < roundCap && guard < 500) {
        guard++;
        final shuffled = List<GameItem>.from(pool)..shuffle(rng);
        var added = false;
        for (final item in shuffled) {
          if (roundIds.contains(item.id)) {
            continue;
          }
          queue.add(item);
          roundIds.add(item.id);
          added = true;
          if (queue.length - roundStart >= roundCap) {
            break;
          }
        }
        if (!added) {
          queue.add(pool[rng.nextInt(pool.length)]);
        }
      }
    }

    return List<GameItem>.unmodifiable(queue);
  }
}
