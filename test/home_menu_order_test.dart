import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mimi_learning_world/data/catalogs/learning_lands.dart';
import 'package:mimi_learning_world/features/games/engine/game_config.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('home menu category order matches game catalog sortOrder', () async {
    final raw = await rootBundle.loadString('assets/data/game_catalog.json');
    final doc = GameCatalogDocument.fromJson(
      jsonDecode(raw) as Map<String, dynamic>,
    );
    final fromCatalog = [...doc.categories]
      ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    final ids = fromCatalog.map((c) => c.id).toList();
    expect(
      LearningLands.unlockOrder,
      ids,
      reason: 'main menu must follow catalog sortOrder for a stable layout',
    );
  });
}