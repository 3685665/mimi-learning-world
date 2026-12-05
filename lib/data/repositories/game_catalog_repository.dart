import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/games/engine/game_config.dart';
import '../datasources/game_catalog_datasource.dart';

final gameCatalogRepositoryProvider = Provider<GameCatalogRepository>((ref) {
  return GameCatalogRepository(const GameCatalogDatasource());
});

final gameCatalogProvider = FutureProvider<GameCatalogDocument>((ref) async {
  return ref.watch(gameCatalogRepositoryProvider).load();
});

class GameCatalogRepository {
  const GameCatalogRepository(this._datasource);

  final GameCatalogDatasource _datasource;

  Future<GameCatalogDocument> load() => _datasource.loadBundled();

  GameDefinition? findGame(GameCatalogDocument doc, String gameId) {
    for (final g in doc.games) {
      if (g.id == gameId) return g;
    }
    return null;
  }

  List<GameDefinition> gamesForCategory(
    GameCatalogDocument doc,
    String categoryId,
  ) {
    return doc.games.where((g) => g.categoryId == categoryId).toList()
      ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
  }
}