// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GameCatalogDocument _$GameCatalogDocumentFromJson(Map<String, dynamic> json) =>
    GameCatalogDocument(
      version: (json['version'] as num).toInt(),
      categories: (json['categories'] as List<dynamic>)
          .map((e) => CategoryDefinition.fromJson(e as Map<String, dynamic>))
          .toList(),
      games: (json['games'] as List<dynamic>)
          .map((e) => GameDefinition.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GameCatalogDocumentToJson(
  GameCatalogDocument instance,
) => <String, dynamic>{
  'version': instance.version,
  'categories': instance.categories.map((e) => e.toJson()).toList(),
  'games': instance.games.map((e) => e.toJson()).toList(),
};

CategoryDefinition _$CategoryDefinitionFromJson(Map<String, dynamic> json) =>
    CategoryDefinition(
      id: json['id'] as String,
      titleKey: json['titleKey'] as String,
      themeColor: json['themeColor'] as String,
      sortOrder: (json['sortOrder'] as num).toInt(),
    );

Map<String, dynamic> _$CategoryDefinitionToJson(CategoryDefinition instance) =>
    <String, dynamic>{
      'id': instance.id,
      'titleKey': instance.titleKey,
      'themeColor': instance.themeColor,
      'sortOrder': instance.sortOrder,
    };

GameDefinition _$GameDefinitionFromJson(Map<String, dynamic> json) =>
    GameDefinition(
      id: json['id'] as String,
      categoryId: json['categoryId'] as String,
      titleKey: json['titleKey'] as String,
      descriptionKey: json['descriptionKey'] as String,
      mechanic: json['mechanic'] as String,
      sortOrder: (json['sortOrder'] as num).toInt(),
      offlineAvailable: json['offlineAvailable'] as bool? ?? true,
    );

Map<String, dynamic> _$GameDefinitionToJson(GameDefinition instance) =>
    <String, dynamic>{
      'id': instance.id,
      'categoryId': instance.categoryId,
      'titleKey': instance.titleKey,
      'descriptionKey': instance.descriptionKey,
      'mechanic': instance.mechanic,
      'sortOrder': instance.sortOrder,
      'offlineAvailable': instance.offlineAvailable,
    };
