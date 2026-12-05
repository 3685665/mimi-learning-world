import 'dart:convert';

import 'package:flutter/services.dart';

import '../../features/games/engine/game_config.dart';

class GameCatalogDatasource {
  const GameCatalogDatasource();

  static const assetPath = 'assets/data/game_catalog.json';

  Future<GameCatalogDocument> loadBundled() async {
    final raw = await rootBundle.loadString(assetPath);
    final json = jsonDecode(raw) as Map<String, dynamic>;
    return GameCatalogDocument.fromJson(json);
  }
}