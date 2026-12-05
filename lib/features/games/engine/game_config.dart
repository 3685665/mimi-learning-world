import 'package:json_annotation/json_annotation.dart';

import '../../../shared/models/difficulty_level.dart';
import 'game_mechanic.dart';

part 'game_config.g.dart';

@JsonSerializable(explicitToJson: true)
class GameCatalogDocument {
  const GameCatalogDocument({
    required this.version,
    required this.categories,
    required this.games,
  });

  final int version;
  final List<CategoryDefinition> categories;
  final List<GameDefinition> games;

  factory GameCatalogDocument.fromJson(Map<String, dynamic> json) =>
      _$GameCatalogDocumentFromJson(json);

  Map<String, dynamic> toJson() => _$GameCatalogDocumentToJson(this);
}

@JsonSerializable()
class CategoryDefinition {
  const CategoryDefinition({
    required this.id,
    required this.titleKey,
    required this.themeColor,
    required this.sortOrder,
  });

  final String id;
  final String titleKey;
  final String themeColor;
  final int sortOrder;

  factory CategoryDefinition.fromJson(Map<String, dynamic> json) =>
      _$CategoryDefinitionFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryDefinitionToJson(this);
}

@JsonSerializable()
class GameDefinition {
  const GameDefinition({
    required this.id,
    required this.categoryId,
    required this.titleKey,
    required this.descriptionKey,
    required this.mechanic,
    required this.sortOrder,
    this.offlineAvailable = true,
  });

  final String id;
  final String categoryId;
  final String titleKey;
  final String descriptionKey;
  final String mechanic;
  final int sortOrder;
  final bool offlineAvailable;

  factory GameDefinition.fromJson(Map<String, dynamic> json) =>
      _$GameDefinitionFromJson(json);

  Map<String, dynamic> toJson() => _$GameDefinitionToJson(this);
}

extension GameDefinitionX on GameDefinition {
  GameMechanic get mechanicEnum =>
      GameMechanicJson.fromWire(mechanic) ?? GameMechanic.tapSelection;
}

class GameConfig {
  const GameConfig({
    required this.definition,
    required this.difficulty,
    required this.localeCode,
    this.soundEnabled = true,
    this.voiceEnabled = true,
    this.reducedMotion = false,
    this.hintsEnabled = true,
  });

  final GameDefinition definition;
  final DifficultyLevel difficulty;
  final String localeCode;
  final bool soundEnabled;
  final bool voiceEnabled;
  final bool reducedMotion;
  final bool hintsEnabled;
}