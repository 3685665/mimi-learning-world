import 'game_mechanic.dart';

part '_game_playbook_data.dart';

/// How play works — aligned with each catalog game title.
enum GamePlayKind {
  matchSame,
  matchShadow,
  memoryPairs,
  scenePick,
  findOnShelf,
  sortLabeled,
  sequenceRoutine,
  simulateRoutine,
  puzzleBuild,
  countItems,
  missingNumber,
  numberQuantity,
  simpleAddition,
  communicate,
  firstLetter,
  letterSound,
}

enum GamePlayVariant {
  none,
  sortFruitVeg,
  sortLandAirSea,
  sortColorShape,
  sortSeason,
  sortHomeRooms,
  sortHomeTidy,
  sortClothing,
  missingNumber,
  numberQuantity,
  simpleAddition,
  memoryPairs,
}

class GamePlayRules {
  const GamePlayRules({
    required this.kind,
    required this.variant,
    required this.preserveItemOrder,
    required this.promptEn,
    required this.promptTr,
    required this.descriptionEn,
    required this.descriptionTr,
  });

  final GamePlayKind kind;
  final GamePlayVariant variant;
  final bool preserveItemOrder;
  final String promptEn;
  final String promptTr;
  final String descriptionEn;
  final String descriptionTr;

  static GamePlayRules forGame(String gameId, GameMechanic mechanic) {
    final kind = _kinds[gameId] ?? _kindFromMechanic(mechanic);
    final variant = _variants[gameId] ?? GamePlayVariant.none;
    final ordered = kind == GamePlayKind.sequenceRoutine ||
        kind == GamePlayKind.simulateRoutine ||
        kind == GamePlayKind.puzzleBuild ||
        variant == GamePlayVariant.memoryPairs;
    return GamePlayRules(
      kind: kind,
      variant: variant,
      preserveItemOrder: ordered,
      promptEn: _promptEn[gameId] ?? _fallbackPromptEn(mechanic),
      promptTr: _promptTr[gameId] ?? _fallbackPromptTr(mechanic),
      descriptionEn: _descEn[gameId] ?? _promptEn[gameId] ?? '',
      descriptionTr: _descTr[gameId] ?? _promptTr[gameId] ?? '',
    );
  }

  static GamePlayKind _kindFromMechanic(GameMechanic mechanic) {
    return switch (mechanic) {
      GameMechanic.matching => GamePlayKind.matchSame,
      GameMechanic.shadowMatching => GamePlayKind.matchShadow,
      GameMechanic.tapSelection => GamePlayKind.findOnShelf,
      GameMechanic.sorting => GamePlayKind.sortLabeled,
      GameMechanic.sequencing => GamePlayKind.sequenceRoutine,
      GameMechanic.puzzle => GamePlayKind.puzzleBuild,
      GameMechanic.counting => GamePlayKind.countItems,
      GameMechanic.simulation => GamePlayKind.simulateRoutine,
      GameMechanic.communication => GamePlayKind.communicate,
      _ => GamePlayKind.matchSame,
    };
  }

  static String promptFor(String gameId, GameMechanic mechanic, bool turkish) {
    final rules = forGame(gameId, mechanic);
    return turkish ? rules.promptTr : rules.promptEn;
  }

  static String descriptionFor(
    String gameId,
    GameMechanic mechanic, {
    required bool turkish,
  }) {
    final rules = forGame(gameId, mechanic);
    return turkish ? rules.descriptionTr : rules.descriptionEn;
  }

  /// Preferred communication-card id substring for social phrase games.
  static String? communicationAnswerKeyword(String gameId) {
    return _commAnswerKeyword[gameId];
  }

  static String _fallbackPromptEn(GameMechanic mechanic) {
    return switch (mechanic) {
      GameMechanic.matching => 'Match the picture',
      GameMechanic.shadowMatching => 'Find the same picture in shadow',
      GameMechanic.tapSelection => 'Tap the correct picture',
      GameMechanic.sorting => 'Sort into the right group',
      GameMechanic.sequencing => 'Tap the pictures in order',
      GameMechanic.puzzle => 'Put each piece in the right place',
      GameMechanic.counting => 'Count and tap the number',
      GameMechanic.simulation => 'Follow the steps in order',
      GameMechanic.communication => 'Choose the best word',
      _ => 'Let\'s play',
    };
  }

  static String _fallbackPromptTr(GameMechanic mechanic) {
    return switch (mechanic) {
      GameMechanic.matching => 'Aynı resmi eşleştir',
      GameMechanic.shadowMatching => 'Gölgeyle aynı resmi bul',
      GameMechanic.tapSelection => 'Doğru resme dokun',
      GameMechanic.sorting => 'Doğru gruba koy',
      GameMechanic.sequencing => 'Resimlere sırayla dokun',
      GameMechanic.puzzle => 'Parçaları doğru yere koy',
      GameMechanic.counting => 'Say ve sayıya dokun',
      GameMechanic.simulation => 'Adımları sırayla yap',
      GameMechanic.communication => 'En iyi kelimeyi seç',
      _ => 'Oynayalım',
    };
  }
}