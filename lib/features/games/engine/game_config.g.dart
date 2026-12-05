// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GameCatalogDocument _$GameCatalogDocumentFromJson(Map<String, dynamic> json) =>
    _GameCatalogDocument(
      version: (json['version'] as num).toInt(),
      categories: (json['categories'] as List<dynamic>)
          .map((e) => CategoryDefinition.fromJson(e as Map<String, dynamic>))
          .toList(),
      games: (json['games'] as List<dynamic>)
          .map((e) => GameDefinition.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GameCatalogDocumentToJson(
  _GameCatalogDocument instance,
) => <String, dynamic>{
  'version': instance.version,
  'categories': instance.categories,
  'games': instance.games,
};

_CategoryDefinition _$CategoryDefinitionFromJson(Map<String, dynamic> json) =>
    _CategoryDefinition(
      id: json['id'] as String,
      titleKey: json['titleKey'] as String,
      themeColor: json['themeColor'] as String,
      sortOrder: (json['sortOrder'] as num).toInt(),
    );

Map<String, dynamic> _$CategoryDefinitionToJson(_CategoryDefinition instance) =>
    <String, dynamic>{
      'id': instance.id,
      'titleKey': instance.titleKey,
      'themeColor': instance.themeColor,
      'sortOrder': instance.sortOrder,
    };

_GameDefinition _$GameDefinitionFromJson(Map<String, dynamic> json) =>
    _GameDefinition(
      id: json['id'] as String,
      categoryId: json['categoryId'] as String,
      titleKey: json['titleKey'] as String,
      descriptionKey: json['descriptionKey'] as String,
      mechanic: json['mechanic'] as String,
      sortOrder: (json['sortOrder'] as num).toInt(),
      offlineAvailable: json['offlineAvailable'] as bool? ?? true,
    );

Map<String, dynamic> _$GameDefinitionToJson(_GameDefinition instance) =>
    <String, dynamic>{
      'id': instance.id,
      'categoryId': instance.categoryId,
      'titleKey': instance.titleKey,
      'descriptionKey': instance.descriptionKey,
      'mechanic': instance.mechanic,
      'sortOrder': instance.sortOrder,
      'offlineAvailable': instance.offlineAvailable,
    };
