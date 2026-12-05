import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../shared/models/difficulty_level.dart';
import 'game_mechanic.dart';

part 'game_config.freezed.dart';
part 'game_config.g.dart';

@freezed
abstract class GameCatalogDocument with _$GameCatalogDocument {
  const factory GameCatalogDocument({
    required int version,
    required List<CategoryDefinition> categories,
    required List<GameDefinition> games,
  }) = _GameCatalogDocument;

  factory GameCatalogDocument.fromJson(Map<String, dynamic> json) =>
      _$GameCatalogDocumentFromJson(json);
}

@freezed
abstract class CategoryDefinition with _$CategoryDefinition {
  const factory CategoryDefinition({
    required String id,
    required String titleKey,
    required String themeColor,
    required int sortOrder,
  }) = _CategoryDefinition;

  factory CategoryDefinition.fromJson(Map<String, dynamic> json) =>
      _$CategoryDefinitionFromJson(json);
}

@freezed
abstract class GameDefinition with _$GameDefinition {
  const factory GameDefinition({
    required String id,
    required String categoryId,
    required String titleKey,
    required String descriptionKey,
    required String mechanic,
    required int sortOrder,
    @Default(true) bool offlineAvailable,
  }) = _GameDefinition;

  factory GameDefinition.fromJson(Map<String, dynamic> json) =>
      _$GameDefinitionFromJson(json);
}

extension GameDefinitionX on GameDefinition {
  GameMechanic get mechanicEnum =>
      GameMechanicJson.fromWire(mechanic) ?? GameMechanic.tapSelection;
}

@freezed
abstract class GameConfig with _$GameConfig {
  const factory GameConfig({
    required GameDefinition definition,
    required DifficultyLevel difficulty,
    required String localeCode,
    @Default(true) bool soundEnabled,
    @Default(true) bool voiceEnabled,
    @Default(false) bool reducedMotion,
    @Default(true) bool hintsEnabled,
  }) = _GameConfig;
}