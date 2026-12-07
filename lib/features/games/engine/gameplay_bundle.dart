import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/assets/catalog_assets.dart';
import '../../../data/repositories/mimi_visuals_repository.dart';
import 'game_config.dart';

const int roundsToWin = 3;

class GameplayItem {
  const GameplayItem({required this.id, required this.assetPath});

  final String id;
  final String assetPath;
}

class GameplayBundle {
  GameplayBundle({
    required this.heroPath,
    required this.items,
  });

  final String heroPath;
  final List<GameplayItem> items;

  static GameplayBundle resolve(WidgetRef ref, GameConfig config) {
    final def = config.definition;
    final visuals = ref.watch(mimiVisualsProvider).asData?.value;
    final repo = ref.read(mimiVisualsRepositoryProvider);

    if (visuals != null) {
      final paths = repo.gameplayItems(
        visuals,
        categoryId: def.categoryId,
        gameId: def.id,
      );
      final hero = repo.gameAsset(
        visuals,
        categoryId: def.categoryId,
        gameId: def.id,
      );
      final items = paths
          .map(
            (p) => GameplayItem(
              id: p.split('/').last.split('.').first,
              assetPath: p,
            ),
          )
          .toList();
      if (items.isNotEmpty) {
        return GameplayBundle(heroPath: hero, items: items);
      }
      return GameplayBundle(heroPath: hero, items: [_itemFromPath(hero)]);
    }

    final hero = CatalogAssets.gameImage(
      categoryId: def.categoryId,
      gameId: def.id,
    );
    return GameplayBundle(
      heroPath: hero,
      items: List.generate(6, (_) => _itemFromPath(hero)),
    );
  }

  static GameplayItem _itemFromPath(String path) {
    return GameplayItem(
      id: path.split('/').last.split('.').first,
      assetPath: path,
    );
  }

  List<GameplayItem> uniqueItems() {
    final seen = <String>{};
    final out = <GameplayItem>[];
    for (final item in items) {
      if (seen.add(item.id)) out.add(item);
    }
    return out;
  }

  /// Preserves order from [items] / sync script (routines, simulations).
  List<GameplayItem> playOrderItems() => uniqueItems();

  List<GameplayItem> optionsForTarget(
    GameplayItem target,
    int count, {
    Random? random,
  }) {
    final rng = random ?? Random();
    final pool = uniqueItems();
    final distractors = pool.where((i) => i.id != target.id).toList();
    distractors.shuffle(rng);
    final picked = <GameplayItem>[target];
    for (final d in distractors) {
      if (picked.length >= count) break;
      picked.add(d);
    }
    while (picked.length < count && pool.isNotEmpty) {
      picked.add(pool[picked.length % pool.length]);
    }
    picked.shuffle(rng);
    return picked;
  }

  /// Splits items into two buckets (first half / second half) for sorting games.
  (List<GameplayItem> left, List<GameplayItem> right) sortingBuckets() {
    final pool = uniqueItems();
    if (pool.length < 2) {
      return ([pool.first], [pool.first]);
    }
    final mid = (pool.length / 2).ceil();
    return (pool.sublist(0, mid), pool.sublist(mid));
  }
}