import 'dart:convert';

import 'package:flutter/services.dart';

class MimiVisualsDocument {
  const MimiVisualsDocument({
    required this.categories,
    required this.games,
  });

  final Map<String, String> categories;
  final Map<String, String> games;

  factory MimiVisualsDocument.fromJson(Map<String, dynamic> json) {
    return MimiVisualsDocument(
      categories: Map<String, String>.from(json['categories'] as Map),
      games: Map<String, String>.from(json['games'] as Map),
    );
  }

  String? categoryImage(String categoryId) => categories[categoryId];

  String? gameImage(String gameId) => games[gameId];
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