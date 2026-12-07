import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../engine/game_config.dart';
import '../engine/game_playbook.dart';
import '../engine/game_session_context.dart';
import '../engine/gameplay_bundle.dart';
import 'intent_games.dart';
import 'mechanic_games.dart';
import 'special_games.dart';

/// Each of the 75 games plays according to its catalog title ([GamePlayKind]).
class MechanicGameScreen extends ConsumerWidget {
  const MechanicGameScreen({
    super.key,
    required this.config,
    required this.onCompleted,
  });

  final GameConfig config;
  final VoidCallback onCompleted;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bundle = GameplayBundle.resolve(ref, config);
    final session = GameSessionContext.resolve(
      config: config,
      bundle: bundle,
      onCompleted: onCompleted,
    );
    final rules = session.rules;

    switch (rules.kind) {
      case GamePlayKind.matchShadow:
        return TapPickGame(
          config: config,
          bundle: bundle,
          rules: rules,
          onCompleted: onCompleted,
          silhouetteTarget: true,
        );
      case GamePlayKind.matchSame:
        return TapPickGame(
          config: config,
          bundle: bundle,
          rules: rules,
          onCompleted: onCompleted,
        );
      case GamePlayKind.memoryPairs:
        return MemoryPairsGame(session: session);
      case GamePlayKind.scenePick:
        return ScenePickGame(session: session);
      case GamePlayKind.findOnShelf:
        return FindOnShelfGame(session: session);
      case GamePlayKind.firstLetter:
        return FirstLetterGame(session: session);
      case GamePlayKind.letterSound:
        return LetterSoundGame(session: session);
      case GamePlayKind.sortLabeled:
        if (rules.variant != GamePlayVariant.none) {
          return ThemedSortingGame(session: session);
        }
        return SortingGame(
          config: config,
          bundle: bundle,
          rules: rules,
          onCompleted: onCompleted,
        );
      case GamePlayKind.sequenceRoutine:
        return SequencingGame(
          config: config,
          bundle: bundle,
          rules: rules,
          onCompleted: onCompleted,
        );
      case GamePlayKind.simulateRoutine:
        return SimulationGame(
          config: config,
          bundle: bundle,
          rules: rules,
          onCompleted: onCompleted,
        );
      case GamePlayKind.puzzleBuild:
        return PuzzleGame(
          config: config,
          bundle: bundle,
          rules: rules,
          onCompleted: onCompleted,
        );
      case GamePlayKind.countItems:
        return CountingGame(
          config: config,
          bundle: bundle,
          rules: rules,
          onCompleted: onCompleted,
        );
      case GamePlayKind.missingNumber:
        return MissingNumberGame(session: session);
      case GamePlayKind.numberQuantity:
        return NumberQuantityGame(session: session);
      case GamePlayKind.simpleAddition:
        return SimpleAdditionGame(session: session);
      case GamePlayKind.communicate:
        return CommunicationGame(
          config: config,
          bundle: bundle,
          rules: rules,
          onCompleted: onCompleted,
        );
    }
  }
}