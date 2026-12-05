import 'dart:convert';

import 'package:flutter/services.dart';

class MimiProductVisual {
  const MimiProductVisual({required this.id, required this.asset});

  final String id;
  final String asset;

  factory MimiProductVisual.fromJson(Map<String, dynamic> json) {
    return MimiProductVisual(
      id: json['id'] as String,
      asset: json['asset'] as String,
    );
  }
}

class MimiVisualsDocument {
  const MimiVisualsDocument({
    required this.categories,
    required this.games,
    required this.categoryProducts,
    required this.gameItems,
  });

  final Map<String, String> categories;
  final Map<String, String> games;
  final Map<String, List<MimiProductVisual>> categoryProducts;
  final Map<String, List<String>> gameItems;

  factory MimiVisualsDocument.fromJson(Map<String, dynamic> json) {
    final rawProducts = json['categoryProducts'] as Map<String, dynamic>? ?? {};
    final products = <String, List<MimiProductVisual>>{};
    for (final entry in rawProducts.entries) {
      final list = entry.value as List<dynamic>;
      products[entry.key] = [
        for (final item in list)
          MimiProductVisual.fromJson(item as Map<String, dynamic>),
      ];
    }

    final rawItems = json['gameItems'] as Map<String, dynamic>? ?? {};
    final gameItems = <String, List<String>>{};
    for (final entry in rawItems.entries) {
      gameItems[entry.key] = [
        for (final path in entry.value as List<dynamic>) path as String,
      ];
    }

    return MimiVisualsDocument(
      categories: Map<String, String>.from(json['categories'] as Map),
      games: Map<String, String>.from(json['games'] as Map),
      categoryProducts: products,
      gameItems: gameItems,
    );
  }

  String? categoryImage(String categoryId) => categories[categoryId];

  String? gameImage(String gameId) => games[gameId];

  List<MimiProductVisual> productsForCategory(String categoryId) =>
      categoryProducts[categoryId] ?? const [];

  List<String> itemsForGame(String gameId) => gameItems[gameId] ?? const [];
}

class MimiVisualsDatasource {
  const MimiVisualsDatasource();

  static const path = 'assets/data/mimi_visuals.json';

  Future<MimiVisualsDocument> load() async {
    final raw = await rootBundle.loadString(path);
    return MimiVisualsDocument.fromJson(
      jsonDecode(raw) as Map<String, dynamic>,
    );
  }
}