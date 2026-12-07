import 'package:flutter/foundation.dart';

import 'game_config.dart';
import 'game_playbook.dart';
import 'gameplay_bundle.dart';

/// Resolved play session for any of the 75 mini-games.
class GameSessionContext {
  GameSessionContext({
    required this.config,
    required this.bundle,
    required this.rules,
    required this.onCompleted,
  });

  final GameConfig config;
  final GameplayBundle bundle;
  final GamePlayRules rules;
  final VoidCallback onCompleted;

  String get gameId => config.definition.id;

  static GameSessionContext resolve({
    required GameConfig config,
    required GameplayBundle bundle,
    required VoidCallback onCompleted,
  }) {
    final rules = GamePlayRules.forGame(
      config.definition.id,
      config.definition.mechanicEnum,
    );
    return GameSessionContext(
      config: config,
      bundle: bundle,
      rules: rules,
      onCompleted: onCompleted,
    );
  }
}