import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mimi_learning_world/features/games/engine/game_playbook.dart';
import 'package:mimi_learning_world/features/games/engine/game_config.dart';
import 'package:mimi_learning_world/features/games/engine/game_mechanic.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('all 75 games have playbooks and known mechanics', () async {
    final raw = await rootBundle.loadString('assets/data/game_catalog.json');
    final doc = GameCatalogDocument.fromJson(
      jsonDecode(raw) as Map<String, dynamic>,
    );
    expect(doc.games.length, 75);

    for (final game in doc.games) {
      final mechanic =
          GameMechanicJson.fromWire(game.mechanic) ?? GameMechanic.tapSelection;
      final rules = GamePlayRules.forGame(game.id, mechanic);
      expect(
        rules.descriptionEn.isNotEmpty,
        true,
        reason: 'missing description for ${game.id}',
      );
      expect(
        rules.promptEn.isNotEmpty,
        true,
        reason: 'missing EN prompt for ${game.id}',
      );
      expect(
        rules.promptTr.isNotEmpty,
        true,
        reason: 'missing TR prompt for ${game.id}',
      );
    }
  });
}