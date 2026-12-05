// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GameCatalogDocument {

 int get version; List<CategoryDefinition> get categories; List<GameDefinition> get games;
/// Create a copy of GameCatalogDocument
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameCatalogDocumentCopyWith<GameCatalogDocument> get copyWith => _$GameCatalogDocumentCopyWithImpl<GameCatalogDocument>(this as GameCatalogDocument, _$identity);

  /// Serializes this GameCatalogDocument to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameCatalogDocument&&(identical(other.version, version) || other.version == version)&&const DeepCollectionEquality().equals(other.categories, categories)&&const DeepCollectionEquality().equals(other.games, games));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,version,const DeepCollectionEquality().hash(categories),const DeepCollectionEquality().hash(games));

@override
String toString() {
  return 'GameCatalogDocument(version: $version, categories: $categories, games: $games)';
}


}

/// @nodoc
abstract mixin class $GameCatalogDocumentCopyWith<$Res>  {
  factory $GameCatalogDocumentCopyWith(GameCatalogDocument value, $Res Function(GameCatalogDocument) _then) = _$GameCatalogDocumentCopyWithImpl;
@useResult
$Res call({
 int version, List<CategoryDefinition> categories, List<GameDefinition> games
});




}
/// @nodoc
class _$GameCatalogDocumentCopyWithImpl<$Res>
    implements $GameCatalogDocumentCopyWith<$Res> {
  _$GameCatalogDocumentCopyWithImpl(this._self, this._then);

  final GameCatalogDocument _self;
  final $Res Function(GameCatalogDocument) _then;

/// Create a copy of GameCatalogDocument
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? version = null,Object? categories = null,Object? games = null,}) {
  return _then(_self.copyWith(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<CategoryDefinition>,games: null == games ? _self.games : games // ignore: cast_nullable_to_non_nullable
as List<GameDefinition>,
  ));
}

}


/// Adds pattern-matching-related methods to [GameCatalogDocument].
extension GameCatalogDocumentPatterns on GameCatalogDocument {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameCatalogDocument value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameCatalogDocument() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameCatalogDocument value)  $default,){
final _that = this;
switch (_that) {
case _GameCatalogDocument():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameCatalogDocument value)?  $default,){
final _that = this;
switch (_that) {
case _GameCatalogDocument() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int version,  List<CategoryDefinition> categories,  List<GameDefinition> games)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameCatalogDocument() when $default != null:
return $default(_that.version,_that.categories,_that.games);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int version,  List<CategoryDefinition> categories,  List<GameDefinition> games)  $default,) {final _that = this;
switch (_that) {
case _GameCatalogDocument():
return $default(_that.version,_that.categories,_that.games);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int version,  List<CategoryDefinition> categories,  List<GameDefinition> games)?  $default,) {final _that = this;
switch (_that) {
case _GameCatalogDocument() when $default != null:
return $default(_that.version,_that.categories,_that.games);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GameCatalogDocument implements GameCatalogDocument {
  const _GameCatalogDocument({required this.version, required final  List<CategoryDefinition> categories, required final  List<GameDefinition> games}): _categories = categories,_games = games;
  factory _GameCatalogDocument.fromJson(Map<String, dynamic> json) => _$GameCatalogDocumentFromJson(json);

@override final  int version;
 final  List<CategoryDefinition> _categories;
@override List<CategoryDefinition> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

 final  List<GameDefinition> _games;
@override List<GameDefinition> get games {
  if (_games is EqualUnmodifiableListView) return _games;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_games);
}


/// Create a copy of GameCatalogDocument
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameCatalogDocumentCopyWith<_GameCatalogDocument> get copyWith => __$GameCatalogDocumentCopyWithImpl<_GameCatalogDocument>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GameCatalogDocumentToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameCatalogDocument&&(identical(other.version, version) || other.version == version)&&const DeepCollectionEquality().equals(other._categories, _categories)&&const DeepCollectionEquality().equals(other._games, _games));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,version,const DeepCollectionEquality().hash(_categories),const DeepCollectionEquality().hash(_games));

@override
String toString() {
  return 'GameCatalogDocument(version: $version, categories: $categories, games: $games)';
}


}

/// @nodoc
abstract mixin class _$GameCatalogDocumentCopyWith<$Res> implements $GameCatalogDocumentCopyWith<$Res> {
  factory _$GameCatalogDocumentCopyWith(_GameCatalogDocument value, $Res Function(_GameCatalogDocument) _then) = __$GameCatalogDocumentCopyWithImpl;
@override @useResult
$Res call({
 int version, List<CategoryDefinition> categories, List<GameDefinition> games
});




}
/// @nodoc
class __$GameCatalogDocumentCopyWithImpl<$Res>
    implements _$GameCatalogDocumentCopyWith<$Res> {
  __$GameCatalogDocumentCopyWithImpl(this._self, this._then);

  final _GameCatalogDocument _self;
  final $Res Function(_GameCatalogDocument) _then;

/// Create a copy of GameCatalogDocument
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? version = null,Object? categories = null,Object? games = null,}) {
  return _then(_GameCatalogDocument(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<CategoryDefinition>,games: null == games ? _self._games : games // ignore: cast_nullable_to_non_nullable
as List<GameDefinition>,
  ));
}


}


/// @nodoc
mixin _$CategoryDefinition {

 String get id; String get titleKey; String get themeColor; int get sortOrder;
/// Create a copy of CategoryDefinition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryDefinitionCopyWith<CategoryDefinition> get copyWith => _$CategoryDefinitionCopyWithImpl<CategoryDefinition>(this as CategoryDefinition, _$identity);

  /// Serializes this CategoryDefinition to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryDefinition&&(identical(other.id, id) || other.id == id)&&(identical(other.titleKey, titleKey) || other.titleKey == titleKey)&&(identical(other.themeColor, themeColor) || other.themeColor == themeColor)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,titleKey,themeColor,sortOrder);

@override
String toString() {
  return 'CategoryDefinition(id: $id, titleKey: $titleKey, themeColor: $themeColor, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class $CategoryDefinitionCopyWith<$Res>  {
  factory $CategoryDefinitionCopyWith(CategoryDefinition value, $Res Function(CategoryDefinition) _then) = _$CategoryDefinitionCopyWithImpl;
@useResult
$Res call({
 String id, String titleKey, String themeColor, int sortOrder
});




}
/// @nodoc
class _$CategoryDefinitionCopyWithImpl<$Res>
    implements $CategoryDefinitionCopyWith<$Res> {
  _$CategoryDefinitionCopyWithImpl(this._self, this._then);

  final CategoryDefinition _self;
  final $Res Function(CategoryDefinition) _then;

/// Create a copy of CategoryDefinition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? titleKey = null,Object? themeColor = null,Object? sortOrder = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,titleKey: null == titleKey ? _self.titleKey : titleKey // ignore: cast_nullable_to_non_nullable
as String,themeColor: null == themeColor ? _self.themeColor : themeColor // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CategoryDefinition].
extension CategoryDefinitionPatterns on CategoryDefinition {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoryDefinition value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryDefinition() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoryDefinition value)  $default,){
final _that = this;
switch (_that) {
case _CategoryDefinition():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoryDefinition value)?  $default,){
final _that = this;
switch (_that) {
case _CategoryDefinition() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String titleKey,  String themeColor,  int sortOrder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryDefinition() when $default != null:
return $default(_that.id,_that.titleKey,_that.themeColor,_that.sortOrder);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String titleKey,  String themeColor,  int sortOrder)  $default,) {final _that = this;
switch (_that) {
case _CategoryDefinition():
return $default(_that.id,_that.titleKey,_that.themeColor,_that.sortOrder);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String titleKey,  String themeColor,  int sortOrder)?  $default,) {final _that = this;
switch (_that) {
case _CategoryDefinition() when $default != null:
return $default(_that.id,_that.titleKey,_that.themeColor,_that.sortOrder);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CategoryDefinition implements CategoryDefinition {
  const _CategoryDefinition({required this.id, required this.titleKey, required this.themeColor, required this.sortOrder});
  factory _CategoryDefinition.fromJson(Map<String, dynamic> json) => _$CategoryDefinitionFromJson(json);

@override final  String id;
@override final  String titleKey;
@override final  String themeColor;
@override final  int sortOrder;

/// Create a copy of CategoryDefinition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryDefinitionCopyWith<_CategoryDefinition> get copyWith => __$CategoryDefinitionCopyWithImpl<_CategoryDefinition>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CategoryDefinitionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryDefinition&&(identical(other.id, id) || other.id == id)&&(identical(other.titleKey, titleKey) || other.titleKey == titleKey)&&(identical(other.themeColor, themeColor) || other.themeColor == themeColor)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,titleKey,themeColor,sortOrder);

@override
String toString() {
  return 'CategoryDefinition(id: $id, titleKey: $titleKey, themeColor: $themeColor, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class _$CategoryDefinitionCopyWith<$Res> implements $CategoryDefinitionCopyWith<$Res> {
  factory _$CategoryDefinitionCopyWith(_CategoryDefinition value, $Res Function(_CategoryDefinition) _then) = __$CategoryDefinitionCopyWithImpl;
@override @useResult
$Res call({
 String id, String titleKey, String themeColor, int sortOrder
});




}
/// @nodoc
class __$CategoryDefinitionCopyWithImpl<$Res>
    implements _$CategoryDefinitionCopyWith<$Res> {
  __$CategoryDefinitionCopyWithImpl(this._self, this._then);

  final _CategoryDefinition _self;
  final $Res Function(_CategoryDefinition) _then;

/// Create a copy of CategoryDefinition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? titleKey = null,Object? themeColor = null,Object? sortOrder = null,}) {
  return _then(_CategoryDefinition(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,titleKey: null == titleKey ? _self.titleKey : titleKey // ignore: cast_nullable_to_non_nullable
as String,themeColor: null == themeColor ? _self.themeColor : themeColor // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$GameDefinition {

 String get id; String get categoryId; String get titleKey; String get descriptionKey; String get mechanic; int get sortOrder; bool get offlineAvailable;
/// Create a copy of GameDefinition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameDefinitionCopyWith<GameDefinition> get copyWith => _$GameDefinitionCopyWithImpl<GameDefinition>(this as GameDefinition, _$identity);

  /// Serializes this GameDefinition to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameDefinition&&(identical(other.id, id) || other.id == id)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.titleKey, titleKey) || other.titleKey == titleKey)&&(identical(other.descriptionKey, descriptionKey) || other.descriptionKey == descriptionKey)&&(identical(other.mechanic, mechanic) || other.mechanic == mechanic)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.offlineAvailable, offlineAvailable) || other.offlineAvailable == offlineAvailable));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,categoryId,titleKey,descriptionKey,mechanic,sortOrder,offlineAvailable);

@override
String toString() {
  return 'GameDefinition(id: $id, categoryId: $categoryId, titleKey: $titleKey, descriptionKey: $descriptionKey, mechanic: $mechanic, sortOrder: $sortOrder, offlineAvailable: $offlineAvailable)';
}


}

/// @nodoc
abstract mixin class $GameDefinitionCopyWith<$Res>  {
  factory $GameDefinitionCopyWith(GameDefinition value, $Res Function(GameDefinition) _then) = _$GameDefinitionCopyWithImpl;
@useResult
$Res call({
 String id, String categoryId, String titleKey, String descriptionKey, String mechanic, int sortOrder, bool offlineAvailable
});




}
/// @nodoc
class _$GameDefinitionCopyWithImpl<$Res>
    implements $GameDefinitionCopyWith<$Res> {
  _$GameDefinitionCopyWithImpl(this._self, this._then);

  final GameDefinition _self;
  final $Res Function(GameDefinition) _then;

/// Create a copy of GameDefinition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? categoryId = null,Object? titleKey = null,Object? descriptionKey = null,Object? mechanic = null,Object? sortOrder = null,Object? offlineAvailable = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,titleKey: null == titleKey ? _self.titleKey : titleKey // ignore: cast_nullable_to_non_nullable
as String,descriptionKey: null == descriptionKey ? _self.descriptionKey : descriptionKey // ignore: cast_nullable_to_non_nullable
as String,mechanic: null == mechanic ? _self.mechanic : mechanic // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,offlineAvailable: null == offlineAvailable ? _self.offlineAvailable : offlineAvailable // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [GameDefinition].
extension GameDefinitionPatterns on GameDefinition {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameDefinition value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameDefinition() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameDefinition value)  $default,){
final _that = this;
switch (_that) {
case _GameDefinition():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameDefinition value)?  $default,){
final _that = this;
switch (_that) {
case _GameDefinition() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String categoryId,  String titleKey,  String descriptionKey,  String mechanic,  int sortOrder,  bool offlineAvailable)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameDefinition() when $default != null:
return $default(_that.id,_that.categoryId,_that.titleKey,_that.descriptionKey,_that.mechanic,_that.sortOrder,_that.offlineAvailable);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String categoryId,  String titleKey,  String descriptionKey,  String mechanic,  int sortOrder,  bool offlineAvailable)  $default,) {final _that = this;
switch (_that) {
case _GameDefinition():
return $default(_that.id,_that.categoryId,_that.titleKey,_that.descriptionKey,_that.mechanic,_that.sortOrder,_that.offlineAvailable);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String categoryId,  String titleKey,  String descriptionKey,  String mechanic,  int sortOrder,  bool offlineAvailable)?  $default,) {final _that = this;
switch (_that) {
case _GameDefinition() when $default != null:
return $default(_that.id,_that.categoryId,_that.titleKey,_that.descriptionKey,_that.mechanic,_that.sortOrder,_that.offlineAvailable);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GameDefinition implements GameDefinition {
  const _GameDefinition({required this.id, required this.categoryId, required this.titleKey, required this.descriptionKey, required this.mechanic, required this.sortOrder, this.offlineAvailable = true});
  factory _GameDefinition.fromJson(Map<String, dynamic> json) => _$GameDefinitionFromJson(json);

@override final  String id;
@override final  String categoryId;
@override final  String titleKey;
@override final  String descriptionKey;
@override final  String mechanic;
@override final  int sortOrder;
@override@JsonKey() final  bool offlineAvailable;

/// Create a copy of GameDefinition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameDefinitionCopyWith<_GameDefinition> get copyWith => __$GameDefinitionCopyWithImpl<_GameDefinition>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GameDefinitionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameDefinition&&(identical(other.id, id) || other.id == id)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.titleKey, titleKey) || other.titleKey == titleKey)&&(identical(other.descriptionKey, descriptionKey) || other.descriptionKey == descriptionKey)&&(identical(other.mechanic, mechanic) || other.mechanic == mechanic)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.offlineAvailable, offlineAvailable) || other.offlineAvailable == offlineAvailable));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,categoryId,titleKey,descriptionKey,mechanic,sortOrder,offlineAvailable);

@override
String toString() {
  return 'GameDefinition(id: $id, categoryId: $categoryId, titleKey: $titleKey, descriptionKey: $descriptionKey, mechanic: $mechanic, sortOrder: $sortOrder, offlineAvailable: $offlineAvailable)';
}


}

/// @nodoc
abstract mixin class _$GameDefinitionCopyWith<$Res> implements $GameDefinitionCopyWith<$Res> {
  factory _$GameDefinitionCopyWith(_GameDefinition value, $Res Function(_GameDefinition) _then) = __$GameDefinitionCopyWithImpl;
@override @useResult
$Res call({
 String id, String categoryId, String titleKey, String descriptionKey, String mechanic, int sortOrder, bool offlineAvailable
});




}
/// @nodoc
class __$GameDefinitionCopyWithImpl<$Res>
    implements _$GameDefinitionCopyWith<$Res> {
  __$GameDefinitionCopyWithImpl(this._self, this._then);

  final _GameDefinition _self;
  final $Res Function(_GameDefinition) _then;

/// Create a copy of GameDefinition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? categoryId = null,Object? titleKey = null,Object? descriptionKey = null,Object? mechanic = null,Object? sortOrder = null,Object? offlineAvailable = null,}) {
  return _then(_GameDefinition(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,titleKey: null == titleKey ? _self.titleKey : titleKey // ignore: cast_nullable_to_non_nullable
as String,descriptionKey: null == descriptionKey ? _self.descriptionKey : descriptionKey // ignore: cast_nullable_to_non_nullable
as String,mechanic: null == mechanic ? _self.mechanic : mechanic // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,offlineAvailable: null == offlineAvailable ? _self.offlineAvailable : offlineAvailable // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$GameConfig {

 GameDefinition get definition; DifficultyLevel get difficulty; String get localeCode; bool get soundEnabled; bool get voiceEnabled; bool get reducedMotion; bool get hintsEnabled;
/// Create a copy of GameConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameConfigCopyWith<GameConfig> get copyWith => _$GameConfigCopyWithImpl<GameConfig>(this as GameConfig, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameConfig&&(identical(other.definition, definition) || other.definition == definition)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.localeCode, localeCode) || other.localeCode == localeCode)&&(identical(other.soundEnabled, soundEnabled) || other.soundEnabled == soundEnabled)&&(identical(other.voiceEnabled, voiceEnabled) || other.voiceEnabled == voiceEnabled)&&(identical(other.reducedMotion, reducedMotion) || other.reducedMotion == reducedMotion)&&(identical(other.hintsEnabled, hintsEnabled) || other.hintsEnabled == hintsEnabled));
}


@override
int get hashCode => Object.hash(runtimeType,definition,difficulty,localeCode,soundEnabled,voiceEnabled,reducedMotion,hintsEnabled);

@override
String toString() {
  return 'GameConfig(definition: $definition, difficulty: $difficulty, localeCode: $localeCode, soundEnabled: $soundEnabled, voiceEnabled: $voiceEnabled, reducedMotion: $reducedMotion, hintsEnabled: $hintsEnabled)';
}


}

/// @nodoc
abstract mixin class $GameConfigCopyWith<$Res>  {
  factory $GameConfigCopyWith(GameConfig value, $Res Function(GameConfig) _then) = _$GameConfigCopyWithImpl;
@useResult
$Res call({
 GameDefinition definition, DifficultyLevel difficulty, String localeCode, bool soundEnabled, bool voiceEnabled, bool reducedMotion, bool hintsEnabled
});


$GameDefinitionCopyWith<$Res> get definition;

}
/// @nodoc
class _$GameConfigCopyWithImpl<$Res>
    implements $GameConfigCopyWith<$Res> {
  _$GameConfigCopyWithImpl(this._self, this._then);

  final GameConfig _self;
  final $Res Function(GameConfig) _then;

/// Create a copy of GameConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? definition = null,Object? difficulty = null,Object? localeCode = null,Object? soundEnabled = null,Object? voiceEnabled = null,Object? reducedMotion = null,Object? hintsEnabled = null,}) {
  return _then(_self.copyWith(
definition: null == definition ? _self.definition : definition // ignore: cast_nullable_to_non_nullable
as GameDefinition,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as DifficultyLevel,localeCode: null == localeCode ? _self.localeCode : localeCode // ignore: cast_nullable_to_non_nullable
as String,soundEnabled: null == soundEnabled ? _self.soundEnabled : soundEnabled // ignore: cast_nullable_to_non_nullable
as bool,voiceEnabled: null == voiceEnabled ? _self.voiceEnabled : voiceEnabled // ignore: cast_nullable_to_non_nullable
as bool,reducedMotion: null == reducedMotion ? _self.reducedMotion : reducedMotion // ignore: cast_nullable_to_non_nullable
as bool,hintsEnabled: null == hintsEnabled ? _self.hintsEnabled : hintsEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of GameConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameDefinitionCopyWith<$Res> get definition {
  
  return $GameDefinitionCopyWith<$Res>(_self.definition, (value) {
    return _then(_self.copyWith(definition: value));
  });
}
}


/// Adds pattern-matching-related methods to [GameConfig].
extension GameConfigPatterns on GameConfig {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameConfig() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameConfig value)  $default,){
final _that = this;
switch (_that) {
case _GameConfig():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameConfig value)?  $default,){
final _that = this;
switch (_that) {
case _GameConfig() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( GameDefinition definition,  DifficultyLevel difficulty,  String localeCode,  bool soundEnabled,  bool voiceEnabled,  bool reducedMotion,  bool hintsEnabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameConfig() when $default != null:
return $default(_that.definition,_that.difficulty,_that.localeCode,_that.soundEnabled,_that.voiceEnabled,_that.reducedMotion,_that.hintsEnabled);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( GameDefinition definition,  DifficultyLevel difficulty,  String localeCode,  bool soundEnabled,  bool voiceEnabled,  bool reducedMotion,  bool hintsEnabled)  $default,) {final _that = this;
switch (_that) {
case _GameConfig():
return $default(_that.definition,_that.difficulty,_that.localeCode,_that.soundEnabled,_that.voiceEnabled,_that.reducedMotion,_that.hintsEnabled);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( GameDefinition definition,  DifficultyLevel difficulty,  String localeCode,  bool soundEnabled,  bool voiceEnabled,  bool reducedMotion,  bool hintsEnabled)?  $default,) {final _that = this;
switch (_that) {
case _GameConfig() when $default != null:
return $default(_that.definition,_that.difficulty,_that.localeCode,_that.soundEnabled,_that.voiceEnabled,_that.reducedMotion,_that.hintsEnabled);case _:
  return null;

}
}

}

/// @nodoc


class _GameConfig implements GameConfig {
  const _GameConfig({required this.definition, required this.difficulty, required this.localeCode, this.soundEnabled = true, this.voiceEnabled = true, this.reducedMotion = false, this.hintsEnabled = true});
  

@override final  GameDefinition definition;
@override final  DifficultyLevel difficulty;
@override final  String localeCode;
@override@JsonKey() final  bool soundEnabled;
@override@JsonKey() final  bool voiceEnabled;
@override@JsonKey() final  bool reducedMotion;
@override@JsonKey() final  bool hintsEnabled;

/// Create a copy of GameConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameConfigCopyWith<_GameConfig> get copyWith => __$GameConfigCopyWithImpl<_GameConfig>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameConfig&&(identical(other.definition, definition) || other.definition == definition)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.localeCode, localeCode) || other.localeCode == localeCode)&&(identical(other.soundEnabled, soundEnabled) || other.soundEnabled == soundEnabled)&&(identical(other.voiceEnabled, voiceEnabled) || other.voiceEnabled == voiceEnabled)&&(identical(other.reducedMotion, reducedMotion) || other.reducedMotion == reducedMotion)&&(identical(other.hintsEnabled, hintsEnabled) || other.hintsEnabled == hintsEnabled));
}


@override
int get hashCode => Object.hash(runtimeType,definition,difficulty,localeCode,soundEnabled,voiceEnabled,reducedMotion,hintsEnabled);

@override
String toString() {
  return 'GameConfig(definition: $definition, difficulty: $difficulty, localeCode: $localeCode, soundEnabled: $soundEnabled, voiceEnabled: $voiceEnabled, reducedMotion: $reducedMotion, hintsEnabled: $hintsEnabled)';
}


}

/// @nodoc
abstract mixin class _$GameConfigCopyWith<$Res> implements $GameConfigCopyWith<$Res> {
  factory _$GameConfigCopyWith(_GameConfig value, $Res Function(_GameConfig) _then) = __$GameConfigCopyWithImpl;
@override @useResult
$Res call({
 GameDefinition definition, DifficultyLevel difficulty, String localeCode, bool soundEnabled, bool voiceEnabled, bool reducedMotion, bool hintsEnabled
});


@override $GameDefinitionCopyWith<$Res> get definition;

}
/// @nodoc
class __$GameConfigCopyWithImpl<$Res>
    implements _$GameConfigCopyWith<$Res> {
  __$GameConfigCopyWithImpl(this._self, this._then);

  final _GameConfig _self;
  final $Res Function(_GameConfig) _then;

/// Create a copy of GameConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? definition = null,Object? difficulty = null,Object? localeCode = null,Object? soundEnabled = null,Object? voiceEnabled = null,Object? reducedMotion = null,Object? hintsEnabled = null,}) {
  return _then(_GameConfig(
definition: null == definition ? _self.definition : definition // ignore: cast_nullable_to_non_nullable
as GameDefinition,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as DifficultyLevel,localeCode: null == localeCode ? _self.localeCode : localeCode // ignore: cast_nullable_to_non_nullable
as String,soundEnabled: null == soundEnabled ? _self.soundEnabled : soundEnabled // ignore: cast_nullable_to_non_nullable
as bool,voiceEnabled: null == voiceEnabled ? _self.voiceEnabled : voiceEnabled // ignore: cast_nullable_to_non_nullable
as bool,reducedMotion: null == reducedMotion ? _self.reducedMotion : reducedMotion // ignore: cast_nullable_to_non_nullable
as bool,hintsEnabled: null == hintsEnabled ? _self.hintsEnabled : hintsEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of GameConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameDefinitionCopyWith<$Res> get definition {
  
  return $GameDefinitionCopyWith<$Res>(_self.definition, (value) {
    return _then(_self.copyWith(definition: value));
  });
}
}

// dart format on
