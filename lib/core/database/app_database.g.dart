// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ChildProfilesTable extends ChildProfiles
    with TableInfo<$ChildProfilesTable, ChildProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChildProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _avatarIdMeta = const VerificationMeta(
    'avatarId',
  );
  @override
  late final GeneratedColumn<String> avatarId = GeneratedColumn<String>(
    'avatar_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _languageCodeMeta = const VerificationMeta(
    'languageCode',
  );
  @override
  late final GeneratedColumn<String> languageCode = GeneratedColumn<String>(
    'language_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('tr'),
  );
  static const VerificationMeta _ageRangeMeta = const VerificationMeta(
    'ageRange',
  );
  @override
  late final GeneratedColumn<String> ageRange = GeneratedColumn<String>(
    'age_range',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    displayName,
    avatarId,
    languageCode,
    ageRange,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'child_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChildProfile> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('avatar_id')) {
      context.handle(
        _avatarIdMeta,
        avatarId.isAcceptableOrUnknown(data['avatar_id']!, _avatarIdMeta),
      );
    } else if (isInserting) {
      context.missing(_avatarIdMeta);
    }
    if (data.containsKey('language_code')) {
      context.handle(
        _languageCodeMeta,
        languageCode.isAcceptableOrUnknown(
          data['language_code']!,
          _languageCodeMeta,
        ),
      );
    }
    if (data.containsKey('age_range')) {
      context.handle(
        _ageRangeMeta,
        ageRange.isAcceptableOrUnknown(data['age_range']!, _ageRangeMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ChildProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChildProfile(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      )!,
      avatarId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}avatar_id'],
      )!,
      languageCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language_code'],
      )!,
      ageRange: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}age_range'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ChildProfilesTable createAlias(String alias) {
    return $ChildProfilesTable(attachedDatabase, alias);
  }
}

class ChildProfile extends DataClass implements Insertable<ChildProfile> {
  final String id;
  final String displayName;
  final String avatarId;
  final String languageCode;
  final String? ageRange;
  final int createdAt;
  const ChildProfile({
    required this.id,
    required this.displayName,
    required this.avatarId,
    required this.languageCode,
    this.ageRange,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['display_name'] = Variable<String>(displayName);
    map['avatar_id'] = Variable<String>(avatarId);
    map['language_code'] = Variable<String>(languageCode);
    if (!nullToAbsent || ageRange != null) {
      map['age_range'] = Variable<String>(ageRange);
    }
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  ChildProfilesCompanion toCompanion(bool nullToAbsent) {
    return ChildProfilesCompanion(
      id: Value(id),
      displayName: Value(displayName),
      avatarId: Value(avatarId),
      languageCode: Value(languageCode),
      ageRange: ageRange == null && nullToAbsent
          ? const Value.absent()
          : Value(ageRange),
      createdAt: Value(createdAt),
    );
  }

  factory ChildProfile.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChildProfile(
      id: serializer.fromJson<String>(json['id']),
      displayName: serializer.fromJson<String>(json['displayName']),
      avatarId: serializer.fromJson<String>(json['avatarId']),
      languageCode: serializer.fromJson<String>(json['languageCode']),
      ageRange: serializer.fromJson<String?>(json['ageRange']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'displayName': serializer.toJson<String>(displayName),
      'avatarId': serializer.toJson<String>(avatarId),
      'languageCode': serializer.toJson<String>(languageCode),
      'ageRange': serializer.toJson<String?>(ageRange),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  ChildProfile copyWith({
    String? id,
    String? displayName,
    String? avatarId,
    String? languageCode,
    Value<String?> ageRange = const Value.absent(),
    int? createdAt,
  }) => ChildProfile(
    id: id ?? this.id,
    displayName: displayName ?? this.displayName,
    avatarId: avatarId ?? this.avatarId,
    languageCode: languageCode ?? this.languageCode,
    ageRange: ageRange.present ? ageRange.value : this.ageRange,
    createdAt: createdAt ?? this.createdAt,
  );
  ChildProfile copyWithCompanion(ChildProfilesCompanion data) {
    return ChildProfile(
      id: data.id.present ? data.id.value : this.id,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      avatarId: data.avatarId.present ? data.avatarId.value : this.avatarId,
      languageCode: data.languageCode.present
          ? data.languageCode.value
          : this.languageCode,
      ageRange: data.ageRange.present ? data.ageRange.value : this.ageRange,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChildProfile(')
          ..write('id: $id, ')
          ..write('displayName: $displayName, ')
          ..write('avatarId: $avatarId, ')
          ..write('languageCode: $languageCode, ')
          ..write('ageRange: $ageRange, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, displayName, avatarId, languageCode, ageRange, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChildProfile &&
          other.id == this.id &&
          other.displayName == this.displayName &&
          other.avatarId == this.avatarId &&
          other.languageCode == this.languageCode &&
          other.ageRange == this.ageRange &&
          other.createdAt == this.createdAt);
}

class ChildProfilesCompanion extends UpdateCompanion<ChildProfile> {
  final Value<String> id;
  final Value<String> displayName;
  final Value<String> avatarId;
  final Value<String> languageCode;
  final Value<String?> ageRange;
  final Value<int> createdAt;
  final Value<int> rowid;
  const ChildProfilesCompanion({
    this.id = const Value.absent(),
    this.displayName = const Value.absent(),
    this.avatarId = const Value.absent(),
    this.languageCode = const Value.absent(),
    this.ageRange = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChildProfilesCompanion.insert({
    required String id,
    required String displayName,
    required String avatarId,
    this.languageCode = const Value.absent(),
    this.ageRange = const Value.absent(),
    required int createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       displayName = Value(displayName),
       avatarId = Value(avatarId),
       createdAt = Value(createdAt);
  static Insertable<ChildProfile> custom({
    Expression<String>? id,
    Expression<String>? displayName,
    Expression<String>? avatarId,
    Expression<String>? languageCode,
    Expression<String>? ageRange,
    Expression<int>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (displayName != null) 'display_name': displayName,
      if (avatarId != null) 'avatar_id': avatarId,
      if (languageCode != null) 'language_code': languageCode,
      if (ageRange != null) 'age_range': ageRange,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChildProfilesCompanion copyWith({
    Value<String>? id,
    Value<String>? displayName,
    Value<String>? avatarId,
    Value<String>? languageCode,
    Value<String?>? ageRange,
    Value<int>? createdAt,
    Value<int>? rowid,
  }) {
    return ChildProfilesCompanion(
      id: id ?? this.id,
      displayName: displayName ?? this.displayName,
      avatarId: avatarId ?? this.avatarId,
      languageCode: languageCode ?? this.languageCode,
      ageRange: ageRange ?? this.ageRange,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (avatarId.present) {
      map['avatar_id'] = Variable<String>(avatarId.value);
    }
    if (languageCode.present) {
      map['language_code'] = Variable<String>(languageCode.value);
    }
    if (ageRange.present) {
      map['age_range'] = Variable<String>(ageRange.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChildProfilesCompanion(')
          ..write('id: $id, ')
          ..write('displayName: $displayName, ')
          ..write('avatarId: $avatarId, ')
          ..write('languageCode: $languageCode, ')
          ..write('ageRange: $ageRange, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CategorySettingsTable extends CategorySettings
    with TableInfo<$CategorySettingsTable, CategorySetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategorySettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _childIdMeta = const VerificationMeta(
    'childId',
  );
  @override
  late final GeneratedColumn<String> childId = GeneratedColumn<String>(
    'child_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<String> categoryId = GeneratedColumn<String>(
    'category_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _difficultyMeta = const VerificationMeta(
    'difficulty',
  );
  @override
  late final GeneratedColumn<String> difficulty = GeneratedColumn<String>(
    'difficulty',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    childId,
    categoryId,
    difficulty,
    enabled,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'category_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<CategorySetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('child_id')) {
      context.handle(
        _childIdMeta,
        childId.isAcceptableOrUnknown(data['child_id']!, _childIdMeta),
      );
    } else if (isInserting) {
      context.missing(_childIdMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('difficulty')) {
      context.handle(
        _difficultyMeta,
        difficulty.isAcceptableOrUnknown(data['difficulty']!, _difficultyMeta),
      );
    } else if (isInserting) {
      context.missing(_difficultyMeta);
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CategorySetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CategorySetting(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      childId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}child_id'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_id'],
      )!,
      difficulty: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}difficulty'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
    );
  }

  @override
  $CategorySettingsTable createAlias(String alias) {
    return $CategorySettingsTable(attachedDatabase, alias);
  }
}

class CategorySetting extends DataClass implements Insertable<CategorySetting> {
  final String id;
  final String childId;
  final String categoryId;
  final String difficulty;
  final bool enabled;
  const CategorySetting({
    required this.id,
    required this.childId,
    required this.categoryId,
    required this.difficulty,
    required this.enabled,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['child_id'] = Variable<String>(childId);
    map['category_id'] = Variable<String>(categoryId);
    map['difficulty'] = Variable<String>(difficulty);
    map['enabled'] = Variable<bool>(enabled);
    return map;
  }

  CategorySettingsCompanion toCompanion(bool nullToAbsent) {
    return CategorySettingsCompanion(
      id: Value(id),
      childId: Value(childId),
      categoryId: Value(categoryId),
      difficulty: Value(difficulty),
      enabled: Value(enabled),
    );
  }

  factory CategorySetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CategorySetting(
      id: serializer.fromJson<String>(json['id']),
      childId: serializer.fromJson<String>(json['childId']),
      categoryId: serializer.fromJson<String>(json['categoryId']),
      difficulty: serializer.fromJson<String>(json['difficulty']),
      enabled: serializer.fromJson<bool>(json['enabled']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'childId': serializer.toJson<String>(childId),
      'categoryId': serializer.toJson<String>(categoryId),
      'difficulty': serializer.toJson<String>(difficulty),
      'enabled': serializer.toJson<bool>(enabled),
    };
  }

  CategorySetting copyWith({
    String? id,
    String? childId,
    String? categoryId,
    String? difficulty,
    bool? enabled,
  }) => CategorySetting(
    id: id ?? this.id,
    childId: childId ?? this.childId,
    categoryId: categoryId ?? this.categoryId,
    difficulty: difficulty ?? this.difficulty,
    enabled: enabled ?? this.enabled,
  );
  CategorySetting copyWithCompanion(CategorySettingsCompanion data) {
    return CategorySetting(
      id: data.id.present ? data.id.value : this.id,
      childId: data.childId.present ? data.childId.value : this.childId,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      difficulty: data.difficulty.present
          ? data.difficulty.value
          : this.difficulty,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CategorySetting(')
          ..write('id: $id, ')
          ..write('childId: $childId, ')
          ..write('categoryId: $categoryId, ')
          ..write('difficulty: $difficulty, ')
          ..write('enabled: $enabled')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, childId, categoryId, difficulty, enabled);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CategorySetting &&
          other.id == this.id &&
          other.childId == this.childId &&
          other.categoryId == this.categoryId &&
          other.difficulty == this.difficulty &&
          other.enabled == this.enabled);
}

class CategorySettingsCompanion extends UpdateCompanion<CategorySetting> {
  final Value<String> id;
  final Value<String> childId;
  final Value<String> categoryId;
  final Value<String> difficulty;
  final Value<bool> enabled;
  final Value<int> rowid;
  const CategorySettingsCompanion({
    this.id = const Value.absent(),
    this.childId = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.enabled = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CategorySettingsCompanion.insert({
    required String id,
    required String childId,
    required String categoryId,
    required String difficulty,
    this.enabled = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       childId = Value(childId),
       categoryId = Value(categoryId),
       difficulty = Value(difficulty);
  static Insertable<CategorySetting> custom({
    Expression<String>? id,
    Expression<String>? childId,
    Expression<String>? categoryId,
    Expression<String>? difficulty,
    Expression<bool>? enabled,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (childId != null) 'child_id': childId,
      if (categoryId != null) 'category_id': categoryId,
      if (difficulty != null) 'difficulty': difficulty,
      if (enabled != null) 'enabled': enabled,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CategorySettingsCompanion copyWith({
    Value<String>? id,
    Value<String>? childId,
    Value<String>? categoryId,
    Value<String>? difficulty,
    Value<bool>? enabled,
    Value<int>? rowid,
  }) {
    return CategorySettingsCompanion(
      id: id ?? this.id,
      childId: childId ?? this.childId,
      categoryId: categoryId ?? this.categoryId,
      difficulty: difficulty ?? this.difficulty,
      enabled: enabled ?? this.enabled,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (childId.present) {
      map['child_id'] = Variable<String>(childId.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (difficulty.present) {
      map['difficulty'] = Variable<String>(difficulty.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategorySettingsCompanion(')
          ..write('id: $id, ')
          ..write('childId: $childId, ')
          ..write('categoryId: $categoryId, ')
          ..write('difficulty: $difficulty, ')
          ..write('enabled: $enabled, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GameSessionsTable extends GameSessions
    with TableInfo<$GameSessionsTable, GameSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GameSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _childIdMeta = const VerificationMeta(
    'childId',
  );
  @override
  late final GeneratedColumn<String> childId = GeneratedColumn<String>(
    'child_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gameIdMeta = const VerificationMeta('gameId');
  @override
  late final GeneratedColumn<String> gameId = GeneratedColumn<String>(
    'game_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<int> startedAt = GeneratedColumn<int>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<int> completedAt = GeneratedColumn<int>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _durationSecondsMeta = const VerificationMeta(
    'durationSeconds',
  );
  @override
  late final GeneratedColumn<int> durationSeconds = GeneratedColumn<int>(
    'duration_seconds',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _completionStatusMeta = const VerificationMeta(
    'completionStatus',
  );
  @override
  late final GeneratedColumn<String> completionStatus = GeneratedColumn<String>(
    'completion_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    childId,
    gameId,
    startedAt,
    completedAt,
    durationSeconds,
    completionStatus,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'game_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<GameSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('child_id')) {
      context.handle(
        _childIdMeta,
        childId.isAcceptableOrUnknown(data['child_id']!, _childIdMeta),
      );
    } else if (isInserting) {
      context.missing(_childIdMeta);
    }
    if (data.containsKey('game_id')) {
      context.handle(
        _gameIdMeta,
        gameId.isAcceptableOrUnknown(data['game_id']!, _gameIdMeta),
      );
    } else if (isInserting) {
      context.missing(_gameIdMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    if (data.containsKey('duration_seconds')) {
      context.handle(
        _durationSecondsMeta,
        durationSeconds.isAcceptableOrUnknown(
          data['duration_seconds']!,
          _durationSecondsMeta,
        ),
      );
    }
    if (data.containsKey('completion_status')) {
      context.handle(
        _completionStatusMeta,
        completionStatus.isAcceptableOrUnknown(
          data['completion_status']!,
          _completionStatusMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_completionStatusMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GameSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GameSession(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      childId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}child_id'],
      )!,
      gameId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}game_id'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}started_at'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}completed_at'],
      ),
      durationSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_seconds'],
      ),
      completionStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}completion_status'],
      )!,
    );
  }

  @override
  $GameSessionsTable createAlias(String alias) {
    return $GameSessionsTable(attachedDatabase, alias);
  }
}

class GameSession extends DataClass implements Insertable<GameSession> {
  final String id;
  final String childId;
  final String gameId;
  final int startedAt;
  final int? completedAt;
  final int? durationSeconds;
  final String completionStatus;
  const GameSession({
    required this.id,
    required this.childId,
    required this.gameId,
    required this.startedAt,
    this.completedAt,
    this.durationSeconds,
    required this.completionStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['child_id'] = Variable<String>(childId);
    map['game_id'] = Variable<String>(gameId);
    map['started_at'] = Variable<int>(startedAt);
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<int>(completedAt);
    }
    if (!nullToAbsent || durationSeconds != null) {
      map['duration_seconds'] = Variable<int>(durationSeconds);
    }
    map['completion_status'] = Variable<String>(completionStatus);
    return map;
  }

  GameSessionsCompanion toCompanion(bool nullToAbsent) {
    return GameSessionsCompanion(
      id: Value(id),
      childId: Value(childId),
      gameId: Value(gameId),
      startedAt: Value(startedAt),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
      durationSeconds: durationSeconds == null && nullToAbsent
          ? const Value.absent()
          : Value(durationSeconds),
      completionStatus: Value(completionStatus),
    );
  }

  factory GameSession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GameSession(
      id: serializer.fromJson<String>(json['id']),
      childId: serializer.fromJson<String>(json['childId']),
      gameId: serializer.fromJson<String>(json['gameId']),
      startedAt: serializer.fromJson<int>(json['startedAt']),
      completedAt: serializer.fromJson<int?>(json['completedAt']),
      durationSeconds: serializer.fromJson<int?>(json['durationSeconds']),
      completionStatus: serializer.fromJson<String>(json['completionStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'childId': serializer.toJson<String>(childId),
      'gameId': serializer.toJson<String>(gameId),
      'startedAt': serializer.toJson<int>(startedAt),
      'completedAt': serializer.toJson<int?>(completedAt),
      'durationSeconds': serializer.toJson<int?>(durationSeconds),
      'completionStatus': serializer.toJson<String>(completionStatus),
    };
  }

  GameSession copyWith({
    String? id,
    String? childId,
    String? gameId,
    int? startedAt,
    Value<int?> completedAt = const Value.absent(),
    Value<int?> durationSeconds = const Value.absent(),
    String? completionStatus,
  }) => GameSession(
    id: id ?? this.id,
    childId: childId ?? this.childId,
    gameId: gameId ?? this.gameId,
    startedAt: startedAt ?? this.startedAt,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
    durationSeconds: durationSeconds.present
        ? durationSeconds.value
        : this.durationSeconds,
    completionStatus: completionStatus ?? this.completionStatus,
  );
  GameSession copyWithCompanion(GameSessionsCompanion data) {
    return GameSession(
      id: data.id.present ? data.id.value : this.id,
      childId: data.childId.present ? data.childId.value : this.childId,
      gameId: data.gameId.present ? data.gameId.value : this.gameId,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      durationSeconds: data.durationSeconds.present
          ? data.durationSeconds.value
          : this.durationSeconds,
      completionStatus: data.completionStatus.present
          ? data.completionStatus.value
          : this.completionStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GameSession(')
          ..write('id: $id, ')
          ..write('childId: $childId, ')
          ..write('gameId: $gameId, ')
          ..write('startedAt: $startedAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('completionStatus: $completionStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    childId,
    gameId,
    startedAt,
    completedAt,
    durationSeconds,
    completionStatus,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GameSession &&
          other.id == this.id &&
          other.childId == this.childId &&
          other.gameId == this.gameId &&
          other.startedAt == this.startedAt &&
          other.completedAt == this.completedAt &&
          other.durationSeconds == this.durationSeconds &&
          other.completionStatus == this.completionStatus);
}

class GameSessionsCompanion extends UpdateCompanion<GameSession> {
  final Value<String> id;
  final Value<String> childId;
  final Value<String> gameId;
  final Value<int> startedAt;
  final Value<int?> completedAt;
  final Value<int?> durationSeconds;
  final Value<String> completionStatus;
  final Value<int> rowid;
  const GameSessionsCompanion({
    this.id = const Value.absent(),
    this.childId = const Value.absent(),
    this.gameId = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.completionStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GameSessionsCompanion.insert({
    required String id,
    required String childId,
    required String gameId,
    required int startedAt,
    this.completedAt = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    required String completionStatus,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       childId = Value(childId),
       gameId = Value(gameId),
       startedAt = Value(startedAt),
       completionStatus = Value(completionStatus);
  static Insertable<GameSession> custom({
    Expression<String>? id,
    Expression<String>? childId,
    Expression<String>? gameId,
    Expression<int>? startedAt,
    Expression<int>? completedAt,
    Expression<int>? durationSeconds,
    Expression<String>? completionStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (childId != null) 'child_id': childId,
      if (gameId != null) 'game_id': gameId,
      if (startedAt != null) 'started_at': startedAt,
      if (completedAt != null) 'completed_at': completedAt,
      if (durationSeconds != null) 'duration_seconds': durationSeconds,
      if (completionStatus != null) 'completion_status': completionStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GameSessionsCompanion copyWith({
    Value<String>? id,
    Value<String>? childId,
    Value<String>? gameId,
    Value<int>? startedAt,
    Value<int?>? completedAt,
    Value<int?>? durationSeconds,
    Value<String>? completionStatus,
    Value<int>? rowid,
  }) {
    return GameSessionsCompanion(
      id: id ?? this.id,
      childId: childId ?? this.childId,
      gameId: gameId ?? this.gameId,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt ?? this.completedAt,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      completionStatus: completionStatus ?? this.completionStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (childId.present) {
      map['child_id'] = Variable<String>(childId.value);
    }
    if (gameId.present) {
      map['game_id'] = Variable<String>(gameId.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<int>(startedAt.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<int>(completedAt.value);
    }
    if (durationSeconds.present) {
      map['duration_seconds'] = Variable<int>(durationSeconds.value);
    }
    if (completionStatus.present) {
      map['completion_status'] = Variable<String>(completionStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GameSessionsCompanion(')
          ..write('id: $id, ')
          ..write('childId: $childId, ')
          ..write('gameId: $gameId, ')
          ..write('startedAt: $startedAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('completionStatus: $completionStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GameProgressTable extends GameProgress
    with TableInfo<$GameProgressTable, GameProgressData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GameProgressTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _childIdMeta = const VerificationMeta(
    'childId',
  );
  @override
  late final GeneratedColumn<String> childId = GeneratedColumn<String>(
    'child_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gameIdMeta = const VerificationMeta('gameId');
  @override
  late final GeneratedColumn<String> gameId = GeneratedColumn<String>(
    'game_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _playCountMeta = const VerificationMeta(
    'playCount',
  );
  @override
  late final GeneratedColumn<int> playCount = GeneratedColumn<int>(
    'play_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _completedCountMeta = const VerificationMeta(
    'completedCount',
  );
  @override
  late final GeneratedColumn<int> completedCount = GeneratedColumn<int>(
    'completed_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastPlayedAtMeta = const VerificationMeta(
    'lastPlayedAt',
  );
  @override
  late final GeneratedColumn<int> lastPlayedAt = GeneratedColumn<int>(
    'last_played_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    childId,
    gameId,
    playCount,
    completedCount,
    lastPlayedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'game_progress';
  @override
  VerificationContext validateIntegrity(
    Insertable<GameProgressData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('child_id')) {
      context.handle(
        _childIdMeta,
        childId.isAcceptableOrUnknown(data['child_id']!, _childIdMeta),
      );
    } else if (isInserting) {
      context.missing(_childIdMeta);
    }
    if (data.containsKey('game_id')) {
      context.handle(
        _gameIdMeta,
        gameId.isAcceptableOrUnknown(data['game_id']!, _gameIdMeta),
      );
    } else if (isInserting) {
      context.missing(_gameIdMeta);
    }
    if (data.containsKey('play_count')) {
      context.handle(
        _playCountMeta,
        playCount.isAcceptableOrUnknown(data['play_count']!, _playCountMeta),
      );
    }
    if (data.containsKey('completed_count')) {
      context.handle(
        _completedCountMeta,
        completedCount.isAcceptableOrUnknown(
          data['completed_count']!,
          _completedCountMeta,
        ),
      );
    }
    if (data.containsKey('last_played_at')) {
      context.handle(
        _lastPlayedAtMeta,
        lastPlayedAt.isAcceptableOrUnknown(
          data['last_played_at']!,
          _lastPlayedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GameProgressData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GameProgressData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      childId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}child_id'],
      )!,
      gameId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}game_id'],
      )!,
      playCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}play_count'],
      )!,
      completedCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}completed_count'],
      )!,
      lastPlayedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_played_at'],
      ),
    );
  }

  @override
  $GameProgressTable createAlias(String alias) {
    return $GameProgressTable(attachedDatabase, alias);
  }
}

class GameProgressData extends DataClass
    implements Insertable<GameProgressData> {
  final String id;
  final String childId;
  final String gameId;
  final int playCount;
  final int completedCount;
  final int? lastPlayedAt;
  const GameProgressData({
    required this.id,
    required this.childId,
    required this.gameId,
    required this.playCount,
    required this.completedCount,
    this.lastPlayedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['child_id'] = Variable<String>(childId);
    map['game_id'] = Variable<String>(gameId);
    map['play_count'] = Variable<int>(playCount);
    map['completed_count'] = Variable<int>(completedCount);
    if (!nullToAbsent || lastPlayedAt != null) {
      map['last_played_at'] = Variable<int>(lastPlayedAt);
    }
    return map;
  }

  GameProgressCompanion toCompanion(bool nullToAbsent) {
    return GameProgressCompanion(
      id: Value(id),
      childId: Value(childId),
      gameId: Value(gameId),
      playCount: Value(playCount),
      completedCount: Value(completedCount),
      lastPlayedAt: lastPlayedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastPlayedAt),
    );
  }

  factory GameProgressData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GameProgressData(
      id: serializer.fromJson<String>(json['id']),
      childId: serializer.fromJson<String>(json['childId']),
      gameId: serializer.fromJson<String>(json['gameId']),
      playCount: serializer.fromJson<int>(json['playCount']),
      completedCount: serializer.fromJson<int>(json['completedCount']),
      lastPlayedAt: serializer.fromJson<int?>(json['lastPlayedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'childId': serializer.toJson<String>(childId),
      'gameId': serializer.toJson<String>(gameId),
      'playCount': serializer.toJson<int>(playCount),
      'completedCount': serializer.toJson<int>(completedCount),
      'lastPlayedAt': serializer.toJson<int?>(lastPlayedAt),
    };
  }

  GameProgressData copyWith({
    String? id,
    String? childId,
    String? gameId,
    int? playCount,
    int? completedCount,
    Value<int?> lastPlayedAt = const Value.absent(),
  }) => GameProgressData(
    id: id ?? this.id,
    childId: childId ?? this.childId,
    gameId: gameId ?? this.gameId,
    playCount: playCount ?? this.playCount,
    completedCount: completedCount ?? this.completedCount,
    lastPlayedAt: lastPlayedAt.present ? lastPlayedAt.value : this.lastPlayedAt,
  );
  GameProgressData copyWithCompanion(GameProgressCompanion data) {
    return GameProgressData(
      id: data.id.present ? data.id.value : this.id,
      childId: data.childId.present ? data.childId.value : this.childId,
      gameId: data.gameId.present ? data.gameId.value : this.gameId,
      playCount: data.playCount.present ? data.playCount.value : this.playCount,
      completedCount: data.completedCount.present
          ? data.completedCount.value
          : this.completedCount,
      lastPlayedAt: data.lastPlayedAt.present
          ? data.lastPlayedAt.value
          : this.lastPlayedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GameProgressData(')
          ..write('id: $id, ')
          ..write('childId: $childId, ')
          ..write('gameId: $gameId, ')
          ..write('playCount: $playCount, ')
          ..write('completedCount: $completedCount, ')
          ..write('lastPlayedAt: $lastPlayedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, childId, gameId, playCount, completedCount, lastPlayedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GameProgressData &&
          other.id == this.id &&
          other.childId == this.childId &&
          other.gameId == this.gameId &&
          other.playCount == this.playCount &&
          other.completedCount == this.completedCount &&
          other.lastPlayedAt == this.lastPlayedAt);
}

class GameProgressCompanion extends UpdateCompanion<GameProgressData> {
  final Value<String> id;
  final Value<String> childId;
  final Value<String> gameId;
  final Value<int> playCount;
  final Value<int> completedCount;
  final Value<int?> lastPlayedAt;
  final Value<int> rowid;
  const GameProgressCompanion({
    this.id = const Value.absent(),
    this.childId = const Value.absent(),
    this.gameId = const Value.absent(),
    this.playCount = const Value.absent(),
    this.completedCount = const Value.absent(),
    this.lastPlayedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GameProgressCompanion.insert({
    required String id,
    required String childId,
    required String gameId,
    this.playCount = const Value.absent(),
    this.completedCount = const Value.absent(),
    this.lastPlayedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       childId = Value(childId),
       gameId = Value(gameId);
  static Insertable<GameProgressData> custom({
    Expression<String>? id,
    Expression<String>? childId,
    Expression<String>? gameId,
    Expression<int>? playCount,
    Expression<int>? completedCount,
    Expression<int>? lastPlayedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (childId != null) 'child_id': childId,
      if (gameId != null) 'game_id': gameId,
      if (playCount != null) 'play_count': playCount,
      if (completedCount != null) 'completed_count': completedCount,
      if (lastPlayedAt != null) 'last_played_at': lastPlayedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GameProgressCompanion copyWith({
    Value<String>? id,
    Value<String>? childId,
    Value<String>? gameId,
    Value<int>? playCount,
    Value<int>? completedCount,
    Value<int?>? lastPlayedAt,
    Value<int>? rowid,
  }) {
    return GameProgressCompanion(
      id: id ?? this.id,
      childId: childId ?? this.childId,
      gameId: gameId ?? this.gameId,
      playCount: playCount ?? this.playCount,
      completedCount: completedCount ?? this.completedCount,
      lastPlayedAt: lastPlayedAt ?? this.lastPlayedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (childId.present) {
      map['child_id'] = Variable<String>(childId.value);
    }
    if (gameId.present) {
      map['game_id'] = Variable<String>(gameId.value);
    }
    if (playCount.present) {
      map['play_count'] = Variable<int>(playCount.value);
    }
    if (completedCount.present) {
      map['completed_count'] = Variable<int>(completedCount.value);
    }
    if (lastPlayedAt.present) {
      map['last_played_at'] = Variable<int>(lastPlayedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GameProgressCompanion(')
          ..write('id: $id, ')
          ..write('childId: $childId, ')
          ..write('gameId: $gameId, ')
          ..write('playCount: $playCount, ')
          ..write('completedCount: $completedCount, ')
          ..write('lastPlayedAt: $lastPlayedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FavoritesTable extends Favorites
    with TableInfo<$FavoritesTable, Favorite> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FavoritesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _childIdMeta = const VerificationMeta(
    'childId',
  );
  @override
  late final GeneratedColumn<String> childId = GeneratedColumn<String>(
    'child_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gameIdMeta = const VerificationMeta('gameId');
  @override
  late final GeneratedColumn<String> gameId = GeneratedColumn<String>(
    'game_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, childId, gameId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'favorites';
  @override
  VerificationContext validateIntegrity(
    Insertable<Favorite> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('child_id')) {
      context.handle(
        _childIdMeta,
        childId.isAcceptableOrUnknown(data['child_id']!, _childIdMeta),
      );
    } else if (isInserting) {
      context.missing(_childIdMeta);
    }
    if (data.containsKey('game_id')) {
      context.handle(
        _gameIdMeta,
        gameId.isAcceptableOrUnknown(data['game_id']!, _gameIdMeta),
      );
    } else if (isInserting) {
      context.missing(_gameIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Favorite map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Favorite(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      childId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}child_id'],
      )!,
      gameId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}game_id'],
      )!,
    );
  }

  @override
  $FavoritesTable createAlias(String alias) {
    return $FavoritesTable(attachedDatabase, alias);
  }
}

class Favorite extends DataClass implements Insertable<Favorite> {
  final String id;
  final String childId;
  final String gameId;
  const Favorite({
    required this.id,
    required this.childId,
    required this.gameId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['child_id'] = Variable<String>(childId);
    map['game_id'] = Variable<String>(gameId);
    return map;
  }

  FavoritesCompanion toCompanion(bool nullToAbsent) {
    return FavoritesCompanion(
      id: Value(id),
      childId: Value(childId),
      gameId: Value(gameId),
    );
  }

  factory Favorite.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Favorite(
      id: serializer.fromJson<String>(json['id']),
      childId: serializer.fromJson<String>(json['childId']),
      gameId: serializer.fromJson<String>(json['gameId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'childId': serializer.toJson<String>(childId),
      'gameId': serializer.toJson<String>(gameId),
    };
  }

  Favorite copyWith({String? id, String? childId, String? gameId}) => Favorite(
    id: id ?? this.id,
    childId: childId ?? this.childId,
    gameId: gameId ?? this.gameId,
  );
  Favorite copyWithCompanion(FavoritesCompanion data) {
    return Favorite(
      id: data.id.present ? data.id.value : this.id,
      childId: data.childId.present ? data.childId.value : this.childId,
      gameId: data.gameId.present ? data.gameId.value : this.gameId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Favorite(')
          ..write('id: $id, ')
          ..write('childId: $childId, ')
          ..write('gameId: $gameId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, childId, gameId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Favorite &&
          other.id == this.id &&
          other.childId == this.childId &&
          other.gameId == this.gameId);
}

class FavoritesCompanion extends UpdateCompanion<Favorite> {
  final Value<String> id;
  final Value<String> childId;
  final Value<String> gameId;
  final Value<int> rowid;
  const FavoritesCompanion({
    this.id = const Value.absent(),
    this.childId = const Value.absent(),
    this.gameId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FavoritesCompanion.insert({
    required String id,
    required String childId,
    required String gameId,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       childId = Value(childId),
       gameId = Value(gameId);
  static Insertable<Favorite> custom({
    Expression<String>? id,
    Expression<String>? childId,
    Expression<String>? gameId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (childId != null) 'child_id': childId,
      if (gameId != null) 'game_id': gameId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FavoritesCompanion copyWith({
    Value<String>? id,
    Value<String>? childId,
    Value<String>? gameId,
    Value<int>? rowid,
  }) {
    return FavoritesCompanion(
      id: id ?? this.id,
      childId: childId ?? this.childId,
      gameId: gameId ?? this.gameId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (childId.present) {
      map['child_id'] = Variable<String>(childId.value);
    }
    if (gameId.present) {
      map['game_id'] = Variable<String>(gameId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FavoritesCompanion(')
          ..write('id: $id, ')
          ..write('childId: $childId, ')
          ..write('gameId: $gameId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SensorySettingsTable extends SensorySettings
    with TableInfo<$SensorySettingsTable, SensorySetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SensorySettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _childIdMeta = const VerificationMeta(
    'childId',
  );
  @override
  late final GeneratedColumn<String> childId = GeneratedColumn<String>(
    'child_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _soundEnabledMeta = const VerificationMeta(
    'soundEnabled',
  );
  @override
  late final GeneratedColumn<bool> soundEnabled = GeneratedColumn<bool>(
    'sound_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sound_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _voiceEnabledMeta = const VerificationMeta(
    'voiceEnabled',
  );
  @override
  late final GeneratedColumn<bool> voiceEnabled = GeneratedColumn<bool>(
    'voice_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("voice_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _musicEnabledMeta = const VerificationMeta(
    'musicEnabled',
  );
  @override
  late final GeneratedColumn<bool> musicEnabled = GeneratedColumn<bool>(
    'music_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("music_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _reducedMotionMeta = const VerificationMeta(
    'reducedMotion',
  );
  @override
  late final GeneratedColumn<bool> reducedMotion = GeneratedColumn<bool>(
    'reduced_motion',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("reduced_motion" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _hapticEnabledMeta = const VerificationMeta(
    'hapticEnabled',
  );
  @override
  late final GeneratedColumn<bool> hapticEnabled = GeneratedColumn<bool>(
    'haptic_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("haptic_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _animationIntensityMeta =
      const VerificationMeta('animationIntensity');
  @override
  late final GeneratedColumn<String> animationIntensity =
      GeneratedColumn<String>(
        'animation_intensity',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('low'),
      );
  @override
  List<GeneratedColumn> get $columns => [
    childId,
    soundEnabled,
    voiceEnabled,
    musicEnabled,
    reducedMotion,
    hapticEnabled,
    animationIntensity,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sensory_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<SensorySetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('child_id')) {
      context.handle(
        _childIdMeta,
        childId.isAcceptableOrUnknown(data['child_id']!, _childIdMeta),
      );
    } else if (isInserting) {
      context.missing(_childIdMeta);
    }
    if (data.containsKey('sound_enabled')) {
      context.handle(
        _soundEnabledMeta,
        soundEnabled.isAcceptableOrUnknown(
          data['sound_enabled']!,
          _soundEnabledMeta,
        ),
      );
    }
    if (data.containsKey('voice_enabled')) {
      context.handle(
        _voiceEnabledMeta,
        voiceEnabled.isAcceptableOrUnknown(
          data['voice_enabled']!,
          _voiceEnabledMeta,
        ),
      );
    }
    if (data.containsKey('music_enabled')) {
      context.handle(
        _musicEnabledMeta,
        musicEnabled.isAcceptableOrUnknown(
          data['music_enabled']!,
          _musicEnabledMeta,
        ),
      );
    }
    if (data.containsKey('reduced_motion')) {
      context.handle(
        _reducedMotionMeta,
        reducedMotion.isAcceptableOrUnknown(
          data['reduced_motion']!,
          _reducedMotionMeta,
        ),
      );
    }
    if (data.containsKey('haptic_enabled')) {
      context.handle(
        _hapticEnabledMeta,
        hapticEnabled.isAcceptableOrUnknown(
          data['haptic_enabled']!,
          _hapticEnabledMeta,
        ),
      );
    }
    if (data.containsKey('animation_intensity')) {
      context.handle(
        _animationIntensityMeta,
        animationIntensity.isAcceptableOrUnknown(
          data['animation_intensity']!,
          _animationIntensityMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {childId};
  @override
  SensorySetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SensorySetting(
      childId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}child_id'],
      )!,
      soundEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sound_enabled'],
      )!,
      voiceEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}voice_enabled'],
      )!,
      musicEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}music_enabled'],
      )!,
      reducedMotion: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}reduced_motion'],
      )!,
      hapticEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}haptic_enabled'],
      )!,
      animationIntensity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}animation_intensity'],
      )!,
    );
  }

  @override
  $SensorySettingsTable createAlias(String alias) {
    return $SensorySettingsTable(attachedDatabase, alias);
  }
}

class SensorySetting extends DataClass implements Insertable<SensorySetting> {
  final String childId;
  final bool soundEnabled;
  final bool voiceEnabled;
  final bool musicEnabled;
  final bool reducedMotion;
  final bool hapticEnabled;
  final String animationIntensity;
  const SensorySetting({
    required this.childId,
    required this.soundEnabled,
    required this.voiceEnabled,
    required this.musicEnabled,
    required this.reducedMotion,
    required this.hapticEnabled,
    required this.animationIntensity,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['child_id'] = Variable<String>(childId);
    map['sound_enabled'] = Variable<bool>(soundEnabled);
    map['voice_enabled'] = Variable<bool>(voiceEnabled);
    map['music_enabled'] = Variable<bool>(musicEnabled);
    map['reduced_motion'] = Variable<bool>(reducedMotion);
    map['haptic_enabled'] = Variable<bool>(hapticEnabled);
    map['animation_intensity'] = Variable<String>(animationIntensity);
    return map;
  }

  SensorySettingsCompanion toCompanion(bool nullToAbsent) {
    return SensorySettingsCompanion(
      childId: Value(childId),
      soundEnabled: Value(soundEnabled),
      voiceEnabled: Value(voiceEnabled),
      musicEnabled: Value(musicEnabled),
      reducedMotion: Value(reducedMotion),
      hapticEnabled: Value(hapticEnabled),
      animationIntensity: Value(animationIntensity),
    );
  }

  factory SensorySetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SensorySetting(
      childId: serializer.fromJson<String>(json['childId']),
      soundEnabled: serializer.fromJson<bool>(json['soundEnabled']),
      voiceEnabled: serializer.fromJson<bool>(json['voiceEnabled']),
      musicEnabled: serializer.fromJson<bool>(json['musicEnabled']),
      reducedMotion: serializer.fromJson<bool>(json['reducedMotion']),
      hapticEnabled: serializer.fromJson<bool>(json['hapticEnabled']),
      animationIntensity: serializer.fromJson<String>(
        json['animationIntensity'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'childId': serializer.toJson<String>(childId),
      'soundEnabled': serializer.toJson<bool>(soundEnabled),
      'voiceEnabled': serializer.toJson<bool>(voiceEnabled),
      'musicEnabled': serializer.toJson<bool>(musicEnabled),
      'reducedMotion': serializer.toJson<bool>(reducedMotion),
      'hapticEnabled': serializer.toJson<bool>(hapticEnabled),
      'animationIntensity': serializer.toJson<String>(animationIntensity),
    };
  }

  SensorySetting copyWith({
    String? childId,
    bool? soundEnabled,
    bool? voiceEnabled,
    bool? musicEnabled,
    bool? reducedMotion,
    bool? hapticEnabled,
    String? animationIntensity,
  }) => SensorySetting(
    childId: childId ?? this.childId,
    soundEnabled: soundEnabled ?? this.soundEnabled,
    voiceEnabled: voiceEnabled ?? this.voiceEnabled,
    musicEnabled: musicEnabled ?? this.musicEnabled,
    reducedMotion: reducedMotion ?? this.reducedMotion,
    hapticEnabled: hapticEnabled ?? this.hapticEnabled,
    animationIntensity: animationIntensity ?? this.animationIntensity,
  );
  SensorySetting copyWithCompanion(SensorySettingsCompanion data) {
    return SensorySetting(
      childId: data.childId.present ? data.childId.value : this.childId,
      soundEnabled: data.soundEnabled.present
          ? data.soundEnabled.value
          : this.soundEnabled,
      voiceEnabled: data.voiceEnabled.present
          ? data.voiceEnabled.value
          : this.voiceEnabled,
      musicEnabled: data.musicEnabled.present
          ? data.musicEnabled.value
          : this.musicEnabled,
      reducedMotion: data.reducedMotion.present
          ? data.reducedMotion.value
          : this.reducedMotion,
      hapticEnabled: data.hapticEnabled.present
          ? data.hapticEnabled.value
          : this.hapticEnabled,
      animationIntensity: data.animationIntensity.present
          ? data.animationIntensity.value
          : this.animationIntensity,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SensorySetting(')
          ..write('childId: $childId, ')
          ..write('soundEnabled: $soundEnabled, ')
          ..write('voiceEnabled: $voiceEnabled, ')
          ..write('musicEnabled: $musicEnabled, ')
          ..write('reducedMotion: $reducedMotion, ')
          ..write('hapticEnabled: $hapticEnabled, ')
          ..write('animationIntensity: $animationIntensity')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    childId,
    soundEnabled,
    voiceEnabled,
    musicEnabled,
    reducedMotion,
    hapticEnabled,
    animationIntensity,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SensorySetting &&
          other.childId == this.childId &&
          other.soundEnabled == this.soundEnabled &&
          other.voiceEnabled == this.voiceEnabled &&
          other.musicEnabled == this.musicEnabled &&
          other.reducedMotion == this.reducedMotion &&
          other.hapticEnabled == this.hapticEnabled &&
          other.animationIntensity == this.animationIntensity);
}

class SensorySettingsCompanion extends UpdateCompanion<SensorySetting> {
  final Value<String> childId;
  final Value<bool> soundEnabled;
  final Value<bool> voiceEnabled;
  final Value<bool> musicEnabled;
  final Value<bool> reducedMotion;
  final Value<bool> hapticEnabled;
  final Value<String> animationIntensity;
  final Value<int> rowid;
  const SensorySettingsCompanion({
    this.childId = const Value.absent(),
    this.soundEnabled = const Value.absent(),
    this.voiceEnabled = const Value.absent(),
    this.musicEnabled = const Value.absent(),
    this.reducedMotion = const Value.absent(),
    this.hapticEnabled = const Value.absent(),
    this.animationIntensity = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SensorySettingsCompanion.insert({
    required String childId,
    this.soundEnabled = const Value.absent(),
    this.voiceEnabled = const Value.absent(),
    this.musicEnabled = const Value.absent(),
    this.reducedMotion = const Value.absent(),
    this.hapticEnabled = const Value.absent(),
    this.animationIntensity = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : childId = Value(childId);
  static Insertable<SensorySetting> custom({
    Expression<String>? childId,
    Expression<bool>? soundEnabled,
    Expression<bool>? voiceEnabled,
    Expression<bool>? musicEnabled,
    Expression<bool>? reducedMotion,
    Expression<bool>? hapticEnabled,
    Expression<String>? animationIntensity,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (childId != null) 'child_id': childId,
      if (soundEnabled != null) 'sound_enabled': soundEnabled,
      if (voiceEnabled != null) 'voice_enabled': voiceEnabled,
      if (musicEnabled != null) 'music_enabled': musicEnabled,
      if (reducedMotion != null) 'reduced_motion': reducedMotion,
      if (hapticEnabled != null) 'haptic_enabled': hapticEnabled,
      if (animationIntensity != null) 'animation_intensity': animationIntensity,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SensorySettingsCompanion copyWith({
    Value<String>? childId,
    Value<bool>? soundEnabled,
    Value<bool>? voiceEnabled,
    Value<bool>? musicEnabled,
    Value<bool>? reducedMotion,
    Value<bool>? hapticEnabled,
    Value<String>? animationIntensity,
    Value<int>? rowid,
  }) {
    return SensorySettingsCompanion(
      childId: childId ?? this.childId,
      soundEnabled: soundEnabled ?? this.soundEnabled,
      voiceEnabled: voiceEnabled ?? this.voiceEnabled,
      musicEnabled: musicEnabled ?? this.musicEnabled,
      reducedMotion: reducedMotion ?? this.reducedMotion,
      hapticEnabled: hapticEnabled ?? this.hapticEnabled,
      animationIntensity: animationIntensity ?? this.animationIntensity,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (childId.present) {
      map['child_id'] = Variable<String>(childId.value);
    }
    if (soundEnabled.present) {
      map['sound_enabled'] = Variable<bool>(soundEnabled.value);
    }
    if (voiceEnabled.present) {
      map['voice_enabled'] = Variable<bool>(voiceEnabled.value);
    }
    if (musicEnabled.present) {
      map['music_enabled'] = Variable<bool>(musicEnabled.value);
    }
    if (reducedMotion.present) {
      map['reduced_motion'] = Variable<bool>(reducedMotion.value);
    }
    if (hapticEnabled.present) {
      map['haptic_enabled'] = Variable<bool>(hapticEnabled.value);
    }
    if (animationIntensity.present) {
      map['animation_intensity'] = Variable<String>(animationIntensity.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SensorySettingsCompanion(')
          ..write('childId: $childId, ')
          ..write('soundEnabled: $soundEnabled, ')
          ..write('voiceEnabled: $voiceEnabled, ')
          ..write('musicEnabled: $musicEnabled, ')
          ..write('reducedMotion: $reducedMotion, ')
          ..write('hapticEnabled: $hapticEnabled, ')
          ..write('animationIntensity: $animationIntensity, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CommunicationCardsTable extends CommunicationCards
    with TableInfo<$CommunicationCardsTable, CommunicationCard> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CommunicationCardsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _childIdMeta = const VerificationMeta(
    'childId',
  );
  @override
  late final GeneratedColumn<String> childId = GeneratedColumn<String>(
    'child_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cardIdMeta = const VerificationMeta('cardId');
  @override
  late final GeneratedColumn<String> cardId = GeneratedColumn<String>(
    'card_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _customLabelMeta = const VerificationMeta(
    'customLabel',
  );
  @override
  late final GeneratedColumn<String> customLabel = GeneratedColumn<String>(
    'custom_label',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    childId,
    cardId,
    customLabel,
    sortOrder,
    enabled,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'communication_cards';
  @override
  VerificationContext validateIntegrity(
    Insertable<CommunicationCard> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('child_id')) {
      context.handle(
        _childIdMeta,
        childId.isAcceptableOrUnknown(data['child_id']!, _childIdMeta),
      );
    } else if (isInserting) {
      context.missing(_childIdMeta);
    }
    if (data.containsKey('card_id')) {
      context.handle(
        _cardIdMeta,
        cardId.isAcceptableOrUnknown(data['card_id']!, _cardIdMeta),
      );
    } else if (isInserting) {
      context.missing(_cardIdMeta);
    }
    if (data.containsKey('custom_label')) {
      context.handle(
        _customLabelMeta,
        customLabel.isAcceptableOrUnknown(
          data['custom_label']!,
          _customLabelMeta,
        ),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CommunicationCard map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CommunicationCard(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      childId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}child_id'],
      )!,
      cardId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}card_id'],
      )!,
      customLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}custom_label'],
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
    );
  }

  @override
  $CommunicationCardsTable createAlias(String alias) {
    return $CommunicationCardsTable(attachedDatabase, alias);
  }
}

class CommunicationCard extends DataClass
    implements Insertable<CommunicationCard> {
  final String id;
  final String childId;
  final String cardId;
  final String? customLabel;
  final int sortOrder;
  final bool enabled;
  const CommunicationCard({
    required this.id,
    required this.childId,
    required this.cardId,
    this.customLabel,
    required this.sortOrder,
    required this.enabled,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['child_id'] = Variable<String>(childId);
    map['card_id'] = Variable<String>(cardId);
    if (!nullToAbsent || customLabel != null) {
      map['custom_label'] = Variable<String>(customLabel);
    }
    map['sort_order'] = Variable<int>(sortOrder);
    map['enabled'] = Variable<bool>(enabled);
    return map;
  }

  CommunicationCardsCompanion toCompanion(bool nullToAbsent) {
    return CommunicationCardsCompanion(
      id: Value(id),
      childId: Value(childId),
      cardId: Value(cardId),
      customLabel: customLabel == null && nullToAbsent
          ? const Value.absent()
          : Value(customLabel),
      sortOrder: Value(sortOrder),
      enabled: Value(enabled),
    );
  }

  factory CommunicationCard.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CommunicationCard(
      id: serializer.fromJson<String>(json['id']),
      childId: serializer.fromJson<String>(json['childId']),
      cardId: serializer.fromJson<String>(json['cardId']),
      customLabel: serializer.fromJson<String?>(json['customLabel']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      enabled: serializer.fromJson<bool>(json['enabled']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'childId': serializer.toJson<String>(childId),
      'cardId': serializer.toJson<String>(cardId),
      'customLabel': serializer.toJson<String?>(customLabel),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'enabled': serializer.toJson<bool>(enabled),
    };
  }

  CommunicationCard copyWith({
    String? id,
    String? childId,
    String? cardId,
    Value<String?> customLabel = const Value.absent(),
    int? sortOrder,
    bool? enabled,
  }) => CommunicationCard(
    id: id ?? this.id,
    childId: childId ?? this.childId,
    cardId: cardId ?? this.cardId,
    customLabel: customLabel.present ? customLabel.value : this.customLabel,
    sortOrder: sortOrder ?? this.sortOrder,
    enabled: enabled ?? this.enabled,
  );
  CommunicationCard copyWithCompanion(CommunicationCardsCompanion data) {
    return CommunicationCard(
      id: data.id.present ? data.id.value : this.id,
      childId: data.childId.present ? data.childId.value : this.childId,
      cardId: data.cardId.present ? data.cardId.value : this.cardId,
      customLabel: data.customLabel.present
          ? data.customLabel.value
          : this.customLabel,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CommunicationCard(')
          ..write('id: $id, ')
          ..write('childId: $childId, ')
          ..write('cardId: $cardId, ')
          ..write('customLabel: $customLabel, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('enabled: $enabled')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, childId, cardId, customLabel, sortOrder, enabled);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CommunicationCard &&
          other.id == this.id &&
          other.childId == this.childId &&
          other.cardId == this.cardId &&
          other.customLabel == this.customLabel &&
          other.sortOrder == this.sortOrder &&
          other.enabled == this.enabled);
}

class CommunicationCardsCompanion extends UpdateCompanion<CommunicationCard> {
  final Value<String> id;
  final Value<String> childId;
  final Value<String> cardId;
  final Value<String?> customLabel;
  final Value<int> sortOrder;
  final Value<bool> enabled;
  final Value<int> rowid;
  const CommunicationCardsCompanion({
    this.id = const Value.absent(),
    this.childId = const Value.absent(),
    this.cardId = const Value.absent(),
    this.customLabel = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.enabled = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CommunicationCardsCompanion.insert({
    required String id,
    required String childId,
    required String cardId,
    this.customLabel = const Value.absent(),
    required int sortOrder,
    this.enabled = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       childId = Value(childId),
       cardId = Value(cardId),
       sortOrder = Value(sortOrder);
  static Insertable<CommunicationCard> custom({
    Expression<String>? id,
    Expression<String>? childId,
    Expression<String>? cardId,
    Expression<String>? customLabel,
    Expression<int>? sortOrder,
    Expression<bool>? enabled,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (childId != null) 'child_id': childId,
      if (cardId != null) 'card_id': cardId,
      if (customLabel != null) 'custom_label': customLabel,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (enabled != null) 'enabled': enabled,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CommunicationCardsCompanion copyWith({
    Value<String>? id,
    Value<String>? childId,
    Value<String>? cardId,
    Value<String?>? customLabel,
    Value<int>? sortOrder,
    Value<bool>? enabled,
    Value<int>? rowid,
  }) {
    return CommunicationCardsCompanion(
      id: id ?? this.id,
      childId: childId ?? this.childId,
      cardId: cardId ?? this.cardId,
      customLabel: customLabel ?? this.customLabel,
      sortOrder: sortOrder ?? this.sortOrder,
      enabled: enabled ?? this.enabled,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (childId.present) {
      map['child_id'] = Variable<String>(childId.value);
    }
    if (cardId.present) {
      map['card_id'] = Variable<String>(cardId.value);
    }
    if (customLabel.present) {
      map['custom_label'] = Variable<String>(customLabel.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CommunicationCardsCompanion(')
          ..write('id: $id, ')
          ..write('childId: $childId, ')
          ..write('cardId: $cardId, ')
          ..write('customLabel: $customLabel, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('enabled: $enabled, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VisualScheduleItemsTable extends VisualScheduleItems
    with TableInfo<$VisualScheduleItemsTable, VisualScheduleItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VisualScheduleItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _childIdMeta = const VerificationMeta(
    'childId',
  );
  @override
  late final GeneratedColumn<String> childId = GeneratedColumn<String>(
    'child_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _assetIdMeta = const VerificationMeta(
    'assetId',
  );
  @override
  late final GeneratedColumn<String> assetId = GeneratedColumn<String>(
    'asset_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completedMeta = const VerificationMeta(
    'completed',
  );
  @override
  late final GeneratedColumn<bool> completed = GeneratedColumn<bool>(
    'completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    childId,
    title,
    assetId,
    sortOrder,
    completed,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'visual_schedule_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<VisualScheduleItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('child_id')) {
      context.handle(
        _childIdMeta,
        childId.isAcceptableOrUnknown(data['child_id']!, _childIdMeta),
      );
    } else if (isInserting) {
      context.missing(_childIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('asset_id')) {
      context.handle(
        _assetIdMeta,
        assetId.isAcceptableOrUnknown(data['asset_id']!, _assetIdMeta),
      );
    } else if (isInserting) {
      context.missing(_assetIdMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    if (data.containsKey('completed')) {
      context.handle(
        _completedMeta,
        completed.isAcceptableOrUnknown(data['completed']!, _completedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VisualScheduleItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VisualScheduleItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      childId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}child_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      assetId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}asset_id'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      completed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}completed'],
      )!,
    );
  }

  @override
  $VisualScheduleItemsTable createAlias(String alias) {
    return $VisualScheduleItemsTable(attachedDatabase, alias);
  }
}

class VisualScheduleItem extends DataClass
    implements Insertable<VisualScheduleItem> {
  final String id;
  final String childId;
  final String title;
  final String assetId;
  final int sortOrder;
  final bool completed;
  const VisualScheduleItem({
    required this.id,
    required this.childId,
    required this.title,
    required this.assetId,
    required this.sortOrder,
    required this.completed,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['child_id'] = Variable<String>(childId);
    map['title'] = Variable<String>(title);
    map['asset_id'] = Variable<String>(assetId);
    map['sort_order'] = Variable<int>(sortOrder);
    map['completed'] = Variable<bool>(completed);
    return map;
  }

  VisualScheduleItemsCompanion toCompanion(bool nullToAbsent) {
    return VisualScheduleItemsCompanion(
      id: Value(id),
      childId: Value(childId),
      title: Value(title),
      assetId: Value(assetId),
      sortOrder: Value(sortOrder),
      completed: Value(completed),
    );
  }

  factory VisualScheduleItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VisualScheduleItem(
      id: serializer.fromJson<String>(json['id']),
      childId: serializer.fromJson<String>(json['childId']),
      title: serializer.fromJson<String>(json['title']),
      assetId: serializer.fromJson<String>(json['assetId']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      completed: serializer.fromJson<bool>(json['completed']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'childId': serializer.toJson<String>(childId),
      'title': serializer.toJson<String>(title),
      'assetId': serializer.toJson<String>(assetId),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'completed': serializer.toJson<bool>(completed),
    };
  }

  VisualScheduleItem copyWith({
    String? id,
    String? childId,
    String? title,
    String? assetId,
    int? sortOrder,
    bool? completed,
  }) => VisualScheduleItem(
    id: id ?? this.id,
    childId: childId ?? this.childId,
    title: title ?? this.title,
    assetId: assetId ?? this.assetId,
    sortOrder: sortOrder ?? this.sortOrder,
    completed: completed ?? this.completed,
  );
  VisualScheduleItem copyWithCompanion(VisualScheduleItemsCompanion data) {
    return VisualScheduleItem(
      id: data.id.present ? data.id.value : this.id,
      childId: data.childId.present ? data.childId.value : this.childId,
      title: data.title.present ? data.title.value : this.title,
      assetId: data.assetId.present ? data.assetId.value : this.assetId,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      completed: data.completed.present ? data.completed.value : this.completed,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VisualScheduleItem(')
          ..write('id: $id, ')
          ..write('childId: $childId, ')
          ..write('title: $title, ')
          ..write('assetId: $assetId, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('completed: $completed')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, childId, title, assetId, sortOrder, completed);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VisualScheduleItem &&
          other.id == this.id &&
          other.childId == this.childId &&
          other.title == this.title &&
          other.assetId == this.assetId &&
          other.sortOrder == this.sortOrder &&
          other.completed == this.completed);
}

class VisualScheduleItemsCompanion extends UpdateCompanion<VisualScheduleItem> {
  final Value<String> id;
  final Value<String> childId;
  final Value<String> title;
  final Value<String> assetId;
  final Value<int> sortOrder;
  final Value<bool> completed;
  final Value<int> rowid;
  const VisualScheduleItemsCompanion({
    this.id = const Value.absent(),
    this.childId = const Value.absent(),
    this.title = const Value.absent(),
    this.assetId = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.completed = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VisualScheduleItemsCompanion.insert({
    required String id,
    required String childId,
    required String title,
    required String assetId,
    required int sortOrder,
    this.completed = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       childId = Value(childId),
       title = Value(title),
       assetId = Value(assetId),
       sortOrder = Value(sortOrder);
  static Insertable<VisualScheduleItem> custom({
    Expression<String>? id,
    Expression<String>? childId,
    Expression<String>? title,
    Expression<String>? assetId,
    Expression<int>? sortOrder,
    Expression<bool>? completed,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (childId != null) 'child_id': childId,
      if (title != null) 'title': title,
      if (assetId != null) 'asset_id': assetId,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (completed != null) 'completed': completed,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VisualScheduleItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? childId,
    Value<String>? title,
    Value<String>? assetId,
    Value<int>? sortOrder,
    Value<bool>? completed,
    Value<int>? rowid,
  }) {
    return VisualScheduleItemsCompanion(
      id: id ?? this.id,
      childId: childId ?? this.childId,
      title: title ?? this.title,
      assetId: assetId ?? this.assetId,
      sortOrder: sortOrder ?? this.sortOrder,
      completed: completed ?? this.completed,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (childId.present) {
      map['child_id'] = Variable<String>(childId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (assetId.present) {
      map['asset_id'] = Variable<String>(assetId.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (completed.present) {
      map['completed'] = Variable<bool>(completed.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VisualScheduleItemsCompanion(')
          ..write('id: $id, ')
          ..write('childId: $childId, ')
          ..write('title: $title, ')
          ..write('assetId: $assetId, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('completed: $completed, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ChildProfilesTable childProfiles = $ChildProfilesTable(this);
  late final $CategorySettingsTable categorySettings = $CategorySettingsTable(
    this,
  );
  late final $GameSessionsTable gameSessions = $GameSessionsTable(this);
  late final $GameProgressTable gameProgress = $GameProgressTable(this);
  late final $FavoritesTable favorites = $FavoritesTable(this);
  late final $SensorySettingsTable sensorySettings = $SensorySettingsTable(
    this,
  );
  late final $CommunicationCardsTable communicationCards =
      $CommunicationCardsTable(this);
  late final $VisualScheduleItemsTable visualScheduleItems =
      $VisualScheduleItemsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    childProfiles,
    categorySettings,
    gameSessions,
    gameProgress,
    favorites,
    sensorySettings,
    communicationCards,
    visualScheduleItems,
  ];
}

typedef $$ChildProfilesTableCreateCompanionBuilder =
    ChildProfilesCompanion Function({
      required String id,
      required String displayName,
      required String avatarId,
      Value<String> languageCode,
      Value<String?> ageRange,
      required int createdAt,
      Value<int> rowid,
    });
typedef $$ChildProfilesTableUpdateCompanionBuilder =
    ChildProfilesCompanion Function({
      Value<String> id,
      Value<String> displayName,
      Value<String> avatarId,
      Value<String> languageCode,
      Value<String?> ageRange,
      Value<int> createdAt,
      Value<int> rowid,
    });

class $$ChildProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $ChildProfilesTable> {
  $$ChildProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get avatarId => $composableBuilder(
    column: $table.avatarId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ageRange => $composableBuilder(
    column: $table.ageRange,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ChildProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $ChildProfilesTable> {
  $$ChildProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get avatarId => $composableBuilder(
    column: $table.avatarId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ageRange => $composableBuilder(
    column: $table.ageRange,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ChildProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChildProfilesTable> {
  $$ChildProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get avatarId =>
      $composableBuilder(column: $table.avatarId, builder: (column) => column);

  GeneratedColumn<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ageRange =>
      $composableBuilder(column: $table.ageRange, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$ChildProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ChildProfilesTable,
          ChildProfile,
          $$ChildProfilesTableFilterComposer,
          $$ChildProfilesTableOrderingComposer,
          $$ChildProfilesTableAnnotationComposer,
          $$ChildProfilesTableCreateCompanionBuilder,
          $$ChildProfilesTableUpdateCompanionBuilder,
          (
            ChildProfile,
            BaseReferences<_$AppDatabase, $ChildProfilesTable, ChildProfile>,
          ),
          ChildProfile,
          PrefetchHooks Function()
        > {
  $$ChildProfilesTableTableManager(_$AppDatabase db, $ChildProfilesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChildProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChildProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChildProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> displayName = const Value.absent(),
                Value<String> avatarId = const Value.absent(),
                Value<String> languageCode = const Value.absent(),
                Value<String?> ageRange = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChildProfilesCompanion(
                id: id,
                displayName: displayName,
                avatarId: avatarId,
                languageCode: languageCode,
                ageRange: ageRange,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String displayName,
                required String avatarId,
                Value<String> languageCode = const Value.absent(),
                Value<String?> ageRange = const Value.absent(),
                required int createdAt,
                Value<int> rowid = const Value.absent(),
              }) => ChildProfilesCompanion.insert(
                id: id,
                displayName: displayName,
                avatarId: avatarId,
                languageCode: languageCode,
                ageRange: ageRange,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ChildProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ChildProfilesTable,
      ChildProfile,
      $$ChildProfilesTableFilterComposer,
      $$ChildProfilesTableOrderingComposer,
      $$ChildProfilesTableAnnotationComposer,
      $$ChildProfilesTableCreateCompanionBuilder,
      $$ChildProfilesTableUpdateCompanionBuilder,
      (
        ChildProfile,
        BaseReferences<_$AppDatabase, $ChildProfilesTable, ChildProfile>,
      ),
      ChildProfile,
      PrefetchHooks Function()
    >;
typedef $$CategorySettingsTableCreateCompanionBuilder =
    CategorySettingsCompanion Function({
      required String id,
      required String childId,
      required String categoryId,
      required String difficulty,
      Value<bool> enabled,
      Value<int> rowid,
    });
typedef $$CategorySettingsTableUpdateCompanionBuilder =
    CategorySettingsCompanion Function({
      Value<String> id,
      Value<String> childId,
      Value<String> categoryId,
      Value<String> difficulty,
      Value<bool> enabled,
      Value<int> rowid,
    });

class $$CategorySettingsTableFilterComposer
    extends Composer<_$AppDatabase, $CategorySettingsTable> {
  $$CategorySettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get childId => $composableBuilder(
    column: $table.childId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CategorySettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $CategorySettingsTable> {
  $$CategorySettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get childId => $composableBuilder(
    column: $table.childId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CategorySettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategorySettingsTable> {
  $$CategorySettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get childId =>
      $composableBuilder(column: $table.childId, builder: (column) => column);

  GeneratedColumn<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);
}

class $$CategorySettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CategorySettingsTable,
          CategorySetting,
          $$CategorySettingsTableFilterComposer,
          $$CategorySettingsTableOrderingComposer,
          $$CategorySettingsTableAnnotationComposer,
          $$CategorySettingsTableCreateCompanionBuilder,
          $$CategorySettingsTableUpdateCompanionBuilder,
          (
            CategorySetting,
            BaseReferences<
              _$AppDatabase,
              $CategorySettingsTable,
              CategorySetting
            >,
          ),
          CategorySetting,
          PrefetchHooks Function()
        > {
  $$CategorySettingsTableTableManager(
    _$AppDatabase db,
    $CategorySettingsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategorySettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategorySettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategorySettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> childId = const Value.absent(),
                Value<String> categoryId = const Value.absent(),
                Value<String> difficulty = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CategorySettingsCompanion(
                id: id,
                childId: childId,
                categoryId: categoryId,
                difficulty: difficulty,
                enabled: enabled,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String childId,
                required String categoryId,
                required String difficulty,
                Value<bool> enabled = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CategorySettingsCompanion.insert(
                id: id,
                childId: childId,
                categoryId: categoryId,
                difficulty: difficulty,
                enabled: enabled,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CategorySettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CategorySettingsTable,
      CategorySetting,
      $$CategorySettingsTableFilterComposer,
      $$CategorySettingsTableOrderingComposer,
      $$CategorySettingsTableAnnotationComposer,
      $$CategorySettingsTableCreateCompanionBuilder,
      $$CategorySettingsTableUpdateCompanionBuilder,
      (
        CategorySetting,
        BaseReferences<_$AppDatabase, $CategorySettingsTable, CategorySetting>,
      ),
      CategorySetting,
      PrefetchHooks Function()
    >;
typedef $$GameSessionsTableCreateCompanionBuilder =
    GameSessionsCompanion Function({
      required String id,
      required String childId,
      required String gameId,
      required int startedAt,
      Value<int?> completedAt,
      Value<int?> durationSeconds,
      required String completionStatus,
      Value<int> rowid,
    });
typedef $$GameSessionsTableUpdateCompanionBuilder =
    GameSessionsCompanion Function({
      Value<String> id,
      Value<String> childId,
      Value<String> gameId,
      Value<int> startedAt,
      Value<int?> completedAt,
      Value<int?> durationSeconds,
      Value<String> completionStatus,
      Value<int> rowid,
    });

class $$GameSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $GameSessionsTable> {
  $$GameSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get childId => $composableBuilder(
    column: $table.childId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gameId => $composableBuilder(
    column: $table.gameId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get completionStatus => $composableBuilder(
    column: $table.completionStatus,
    builder: (column) => ColumnFilters(column),
  );
}

class $$GameSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $GameSessionsTable> {
  $$GameSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get childId => $composableBuilder(
    column: $table.childId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gameId => $composableBuilder(
    column: $table.gameId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get completionStatus => $composableBuilder(
    column: $table.completionStatus,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GameSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $GameSessionsTable> {
  $$GameSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get childId =>
      $composableBuilder(column: $table.childId, builder: (column) => column);

  GeneratedColumn<String> get gameId =>
      $composableBuilder(column: $table.gameId, builder: (column) => column);

  GeneratedColumn<int> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<int> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<String> get completionStatus => $composableBuilder(
    column: $table.completionStatus,
    builder: (column) => column,
  );
}

class $$GameSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GameSessionsTable,
          GameSession,
          $$GameSessionsTableFilterComposer,
          $$GameSessionsTableOrderingComposer,
          $$GameSessionsTableAnnotationComposer,
          $$GameSessionsTableCreateCompanionBuilder,
          $$GameSessionsTableUpdateCompanionBuilder,
          (
            GameSession,
            BaseReferences<_$AppDatabase, $GameSessionsTable, GameSession>,
          ),
          GameSession,
          PrefetchHooks Function()
        > {
  $$GameSessionsTableTableManager(_$AppDatabase db, $GameSessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GameSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GameSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GameSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> childId = const Value.absent(),
                Value<String> gameId = const Value.absent(),
                Value<int> startedAt = const Value.absent(),
                Value<int?> completedAt = const Value.absent(),
                Value<int?> durationSeconds = const Value.absent(),
                Value<String> completionStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GameSessionsCompanion(
                id: id,
                childId: childId,
                gameId: gameId,
                startedAt: startedAt,
                completedAt: completedAt,
                durationSeconds: durationSeconds,
                completionStatus: completionStatus,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String childId,
                required String gameId,
                required int startedAt,
                Value<int?> completedAt = const Value.absent(),
                Value<int?> durationSeconds = const Value.absent(),
                required String completionStatus,
                Value<int> rowid = const Value.absent(),
              }) => GameSessionsCompanion.insert(
                id: id,
                childId: childId,
                gameId: gameId,
                startedAt: startedAt,
                completedAt: completedAt,
                durationSeconds: durationSeconds,
                completionStatus: completionStatus,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GameSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GameSessionsTable,
      GameSession,
      $$GameSessionsTableFilterComposer,
      $$GameSessionsTableOrderingComposer,
      $$GameSessionsTableAnnotationComposer,
      $$GameSessionsTableCreateCompanionBuilder,
      $$GameSessionsTableUpdateCompanionBuilder,
      (
        GameSession,
        BaseReferences<_$AppDatabase, $GameSessionsTable, GameSession>,
      ),
      GameSession,
      PrefetchHooks Function()
    >;
typedef $$GameProgressTableCreateCompanionBuilder =
    GameProgressCompanion Function({
      required String id,
      required String childId,
      required String gameId,
      Value<int> playCount,
      Value<int> completedCount,
      Value<int?> lastPlayedAt,
      Value<int> rowid,
    });
typedef $$GameProgressTableUpdateCompanionBuilder =
    GameProgressCompanion Function({
      Value<String> id,
      Value<String> childId,
      Value<String> gameId,
      Value<int> playCount,
      Value<int> completedCount,
      Value<int?> lastPlayedAt,
      Value<int> rowid,
    });

class $$GameProgressTableFilterComposer
    extends Composer<_$AppDatabase, $GameProgressTable> {
  $$GameProgressTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get childId => $composableBuilder(
    column: $table.childId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gameId => $composableBuilder(
    column: $table.gameId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get playCount => $composableBuilder(
    column: $table.playCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get completedCount => $composableBuilder(
    column: $table.completedCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastPlayedAt => $composableBuilder(
    column: $table.lastPlayedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$GameProgressTableOrderingComposer
    extends Composer<_$AppDatabase, $GameProgressTable> {
  $$GameProgressTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get childId => $composableBuilder(
    column: $table.childId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gameId => $composableBuilder(
    column: $table.gameId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get playCount => $composableBuilder(
    column: $table.playCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get completedCount => $composableBuilder(
    column: $table.completedCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastPlayedAt => $composableBuilder(
    column: $table.lastPlayedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GameProgressTableAnnotationComposer
    extends Composer<_$AppDatabase, $GameProgressTable> {
  $$GameProgressTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get childId =>
      $composableBuilder(column: $table.childId, builder: (column) => column);

  GeneratedColumn<String> get gameId =>
      $composableBuilder(column: $table.gameId, builder: (column) => column);

  GeneratedColumn<int> get playCount =>
      $composableBuilder(column: $table.playCount, builder: (column) => column);

  GeneratedColumn<int> get completedCount => $composableBuilder(
    column: $table.completedCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastPlayedAt => $composableBuilder(
    column: $table.lastPlayedAt,
    builder: (column) => column,
  );
}

class $$GameProgressTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GameProgressTable,
          GameProgressData,
          $$GameProgressTableFilterComposer,
          $$GameProgressTableOrderingComposer,
          $$GameProgressTableAnnotationComposer,
          $$GameProgressTableCreateCompanionBuilder,
          $$GameProgressTableUpdateCompanionBuilder,
          (
            GameProgressData,
            BaseReferences<_$AppDatabase, $GameProgressTable, GameProgressData>,
          ),
          GameProgressData,
          PrefetchHooks Function()
        > {
  $$GameProgressTableTableManager(_$AppDatabase db, $GameProgressTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GameProgressTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GameProgressTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GameProgressTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> childId = const Value.absent(),
                Value<String> gameId = const Value.absent(),
                Value<int> playCount = const Value.absent(),
                Value<int> completedCount = const Value.absent(),
                Value<int?> lastPlayedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GameProgressCompanion(
                id: id,
                childId: childId,
                gameId: gameId,
                playCount: playCount,
                completedCount: completedCount,
                lastPlayedAt: lastPlayedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String childId,
                required String gameId,
                Value<int> playCount = const Value.absent(),
                Value<int> completedCount = const Value.absent(),
                Value<int?> lastPlayedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GameProgressCompanion.insert(
                id: id,
                childId: childId,
                gameId: gameId,
                playCount: playCount,
                completedCount: completedCount,
                lastPlayedAt: lastPlayedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GameProgressTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GameProgressTable,
      GameProgressData,
      $$GameProgressTableFilterComposer,
      $$GameProgressTableOrderingComposer,
      $$GameProgressTableAnnotationComposer,
      $$GameProgressTableCreateCompanionBuilder,
      $$GameProgressTableUpdateCompanionBuilder,
      (
        GameProgressData,
        BaseReferences<_$AppDatabase, $GameProgressTable, GameProgressData>,
      ),
      GameProgressData,
      PrefetchHooks Function()
    >;
typedef $$FavoritesTableCreateCompanionBuilder =
    FavoritesCompanion Function({
      required String id,
      required String childId,
      required String gameId,
      Value<int> rowid,
    });
typedef $$FavoritesTableUpdateCompanionBuilder =
    FavoritesCompanion Function({
      Value<String> id,
      Value<String> childId,
      Value<String> gameId,
      Value<int> rowid,
    });

class $$FavoritesTableFilterComposer
    extends Composer<_$AppDatabase, $FavoritesTable> {
  $$FavoritesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get childId => $composableBuilder(
    column: $table.childId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gameId => $composableBuilder(
    column: $table.gameId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FavoritesTableOrderingComposer
    extends Composer<_$AppDatabase, $FavoritesTable> {
  $$FavoritesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get childId => $composableBuilder(
    column: $table.childId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gameId => $composableBuilder(
    column: $table.gameId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FavoritesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FavoritesTable> {
  $$FavoritesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get childId =>
      $composableBuilder(column: $table.childId, builder: (column) => column);

  GeneratedColumn<String> get gameId =>
      $composableBuilder(column: $table.gameId, builder: (column) => column);
}

class $$FavoritesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FavoritesTable,
          Favorite,
          $$FavoritesTableFilterComposer,
          $$FavoritesTableOrderingComposer,
          $$FavoritesTableAnnotationComposer,
          $$FavoritesTableCreateCompanionBuilder,
          $$FavoritesTableUpdateCompanionBuilder,
          (Favorite, BaseReferences<_$AppDatabase, $FavoritesTable, Favorite>),
          Favorite,
          PrefetchHooks Function()
        > {
  $$FavoritesTableTableManager(_$AppDatabase db, $FavoritesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FavoritesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FavoritesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FavoritesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> childId = const Value.absent(),
                Value<String> gameId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FavoritesCompanion(
                id: id,
                childId: childId,
                gameId: gameId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String childId,
                required String gameId,
                Value<int> rowid = const Value.absent(),
              }) => FavoritesCompanion.insert(
                id: id,
                childId: childId,
                gameId: gameId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FavoritesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FavoritesTable,
      Favorite,
      $$FavoritesTableFilterComposer,
      $$FavoritesTableOrderingComposer,
      $$FavoritesTableAnnotationComposer,
      $$FavoritesTableCreateCompanionBuilder,
      $$FavoritesTableUpdateCompanionBuilder,
      (Favorite, BaseReferences<_$AppDatabase, $FavoritesTable, Favorite>),
      Favorite,
      PrefetchHooks Function()
    >;
typedef $$SensorySettingsTableCreateCompanionBuilder =
    SensorySettingsCompanion Function({
      required String childId,
      Value<bool> soundEnabled,
      Value<bool> voiceEnabled,
      Value<bool> musicEnabled,
      Value<bool> reducedMotion,
      Value<bool> hapticEnabled,
      Value<String> animationIntensity,
      Value<int> rowid,
    });
typedef $$SensorySettingsTableUpdateCompanionBuilder =
    SensorySettingsCompanion Function({
      Value<String> childId,
      Value<bool> soundEnabled,
      Value<bool> voiceEnabled,
      Value<bool> musicEnabled,
      Value<bool> reducedMotion,
      Value<bool> hapticEnabled,
      Value<String> animationIntensity,
      Value<int> rowid,
    });

class $$SensorySettingsTableFilterComposer
    extends Composer<_$AppDatabase, $SensorySettingsTable> {
  $$SensorySettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get childId => $composableBuilder(
    column: $table.childId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get soundEnabled => $composableBuilder(
    column: $table.soundEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get voiceEnabled => $composableBuilder(
    column: $table.voiceEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get musicEnabled => $composableBuilder(
    column: $table.musicEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get reducedMotion => $composableBuilder(
    column: $table.reducedMotion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hapticEnabled => $composableBuilder(
    column: $table.hapticEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get animationIntensity => $composableBuilder(
    column: $table.animationIntensity,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SensorySettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $SensorySettingsTable> {
  $$SensorySettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get childId => $composableBuilder(
    column: $table.childId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get soundEnabled => $composableBuilder(
    column: $table.soundEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get voiceEnabled => $composableBuilder(
    column: $table.voiceEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get musicEnabled => $composableBuilder(
    column: $table.musicEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get reducedMotion => $composableBuilder(
    column: $table.reducedMotion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hapticEnabled => $composableBuilder(
    column: $table.hapticEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get animationIntensity => $composableBuilder(
    column: $table.animationIntensity,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SensorySettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SensorySettingsTable> {
  $$SensorySettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get childId =>
      $composableBuilder(column: $table.childId, builder: (column) => column);

  GeneratedColumn<bool> get soundEnabled => $composableBuilder(
    column: $table.soundEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get voiceEnabled => $composableBuilder(
    column: $table.voiceEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get musicEnabled => $composableBuilder(
    column: $table.musicEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get reducedMotion => $composableBuilder(
    column: $table.reducedMotion,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hapticEnabled => $composableBuilder(
    column: $table.hapticEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<String> get animationIntensity => $composableBuilder(
    column: $table.animationIntensity,
    builder: (column) => column,
  );
}

class $$SensorySettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SensorySettingsTable,
          SensorySetting,
          $$SensorySettingsTableFilterComposer,
          $$SensorySettingsTableOrderingComposer,
          $$SensorySettingsTableAnnotationComposer,
          $$SensorySettingsTableCreateCompanionBuilder,
          $$SensorySettingsTableUpdateCompanionBuilder,
          (
            SensorySetting,
            BaseReferences<
              _$AppDatabase,
              $SensorySettingsTable,
              SensorySetting
            >,
          ),
          SensorySetting,
          PrefetchHooks Function()
        > {
  $$SensorySettingsTableTableManager(
    _$AppDatabase db,
    $SensorySettingsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SensorySettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SensorySettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SensorySettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> childId = const Value.absent(),
                Value<bool> soundEnabled = const Value.absent(),
                Value<bool> voiceEnabled = const Value.absent(),
                Value<bool> musicEnabled = const Value.absent(),
                Value<bool> reducedMotion = const Value.absent(),
                Value<bool> hapticEnabled = const Value.absent(),
                Value<String> animationIntensity = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SensorySettingsCompanion(
                childId: childId,
                soundEnabled: soundEnabled,
                voiceEnabled: voiceEnabled,
                musicEnabled: musicEnabled,
                reducedMotion: reducedMotion,
                hapticEnabled: hapticEnabled,
                animationIntensity: animationIntensity,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String childId,
                Value<bool> soundEnabled = const Value.absent(),
                Value<bool> voiceEnabled = const Value.absent(),
                Value<bool> musicEnabled = const Value.absent(),
                Value<bool> reducedMotion = const Value.absent(),
                Value<bool> hapticEnabled = const Value.absent(),
                Value<String> animationIntensity = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SensorySettingsCompanion.insert(
                childId: childId,
                soundEnabled: soundEnabled,
                voiceEnabled: voiceEnabled,
                musicEnabled: musicEnabled,
                reducedMotion: reducedMotion,
                hapticEnabled: hapticEnabled,
                animationIntensity: animationIntensity,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SensorySettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SensorySettingsTable,
      SensorySetting,
      $$SensorySettingsTableFilterComposer,
      $$SensorySettingsTableOrderingComposer,
      $$SensorySettingsTableAnnotationComposer,
      $$SensorySettingsTableCreateCompanionBuilder,
      $$SensorySettingsTableUpdateCompanionBuilder,
      (
        SensorySetting,
        BaseReferences<_$AppDatabase, $SensorySettingsTable, SensorySetting>,
      ),
      SensorySetting,
      PrefetchHooks Function()
    >;
typedef $$CommunicationCardsTableCreateCompanionBuilder =
    CommunicationCardsCompanion Function({
      required String id,
      required String childId,
      required String cardId,
      Value<String?> customLabel,
      required int sortOrder,
      Value<bool> enabled,
      Value<int> rowid,
    });
typedef $$CommunicationCardsTableUpdateCompanionBuilder =
    CommunicationCardsCompanion Function({
      Value<String> id,
      Value<String> childId,
      Value<String> cardId,
      Value<String?> customLabel,
      Value<int> sortOrder,
      Value<bool> enabled,
      Value<int> rowid,
    });

class $$CommunicationCardsTableFilterComposer
    extends Composer<_$AppDatabase, $CommunicationCardsTable> {
  $$CommunicationCardsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get childId => $composableBuilder(
    column: $table.childId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cardId => $composableBuilder(
    column: $table.cardId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customLabel => $composableBuilder(
    column: $table.customLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CommunicationCardsTableOrderingComposer
    extends Composer<_$AppDatabase, $CommunicationCardsTable> {
  $$CommunicationCardsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get childId => $composableBuilder(
    column: $table.childId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cardId => $composableBuilder(
    column: $table.cardId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customLabel => $composableBuilder(
    column: $table.customLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CommunicationCardsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CommunicationCardsTable> {
  $$CommunicationCardsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get childId =>
      $composableBuilder(column: $table.childId, builder: (column) => column);

  GeneratedColumn<String> get cardId =>
      $composableBuilder(column: $table.cardId, builder: (column) => column);

  GeneratedColumn<String> get customLabel => $composableBuilder(
    column: $table.customLabel,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);
}

class $$CommunicationCardsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CommunicationCardsTable,
          CommunicationCard,
          $$CommunicationCardsTableFilterComposer,
          $$CommunicationCardsTableOrderingComposer,
          $$CommunicationCardsTableAnnotationComposer,
          $$CommunicationCardsTableCreateCompanionBuilder,
          $$CommunicationCardsTableUpdateCompanionBuilder,
          (
            CommunicationCard,
            BaseReferences<
              _$AppDatabase,
              $CommunicationCardsTable,
              CommunicationCard
            >,
          ),
          CommunicationCard,
          PrefetchHooks Function()
        > {
  $$CommunicationCardsTableTableManager(
    _$AppDatabase db,
    $CommunicationCardsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CommunicationCardsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CommunicationCardsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CommunicationCardsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> childId = const Value.absent(),
                Value<String> cardId = const Value.absent(),
                Value<String?> customLabel = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CommunicationCardsCompanion(
                id: id,
                childId: childId,
                cardId: cardId,
                customLabel: customLabel,
                sortOrder: sortOrder,
                enabled: enabled,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String childId,
                required String cardId,
                Value<String?> customLabel = const Value.absent(),
                required int sortOrder,
                Value<bool> enabled = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CommunicationCardsCompanion.insert(
                id: id,
                childId: childId,
                cardId: cardId,
                customLabel: customLabel,
                sortOrder: sortOrder,
                enabled: enabled,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CommunicationCardsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CommunicationCardsTable,
      CommunicationCard,
      $$CommunicationCardsTableFilterComposer,
      $$CommunicationCardsTableOrderingComposer,
      $$CommunicationCardsTableAnnotationComposer,
      $$CommunicationCardsTableCreateCompanionBuilder,
      $$CommunicationCardsTableUpdateCompanionBuilder,
      (
        CommunicationCard,
        BaseReferences<
          _$AppDatabase,
          $CommunicationCardsTable,
          CommunicationCard
        >,
      ),
      CommunicationCard,
      PrefetchHooks Function()
    >;
typedef $$VisualScheduleItemsTableCreateCompanionBuilder =
    VisualScheduleItemsCompanion Function({
      required String id,
      required String childId,
      required String title,
      required String assetId,
      required int sortOrder,
      Value<bool> completed,
      Value<int> rowid,
    });
typedef $$VisualScheduleItemsTableUpdateCompanionBuilder =
    VisualScheduleItemsCompanion Function({
      Value<String> id,
      Value<String> childId,
      Value<String> title,
      Value<String> assetId,
      Value<int> sortOrder,
      Value<bool> completed,
      Value<int> rowid,
    });

class $$VisualScheduleItemsTableFilterComposer
    extends Composer<_$AppDatabase, $VisualScheduleItemsTable> {
  $$VisualScheduleItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get childId => $composableBuilder(
    column: $table.childId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get assetId => $composableBuilder(
    column: $table.assetId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get completed => $composableBuilder(
    column: $table.completed,
    builder: (column) => ColumnFilters(column),
  );
}

class $$VisualScheduleItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $VisualScheduleItemsTable> {
  $$VisualScheduleItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get childId => $composableBuilder(
    column: $table.childId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get assetId => $composableBuilder(
    column: $table.assetId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get completed => $composableBuilder(
    column: $table.completed,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VisualScheduleItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $VisualScheduleItemsTable> {
  $$VisualScheduleItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get childId =>
      $composableBuilder(column: $table.childId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get assetId =>
      $composableBuilder(column: $table.assetId, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<bool> get completed =>
      $composableBuilder(column: $table.completed, builder: (column) => column);
}

class $$VisualScheduleItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VisualScheduleItemsTable,
          VisualScheduleItem,
          $$VisualScheduleItemsTableFilterComposer,
          $$VisualScheduleItemsTableOrderingComposer,
          $$VisualScheduleItemsTableAnnotationComposer,
          $$VisualScheduleItemsTableCreateCompanionBuilder,
          $$VisualScheduleItemsTableUpdateCompanionBuilder,
          (
            VisualScheduleItem,
            BaseReferences<
              _$AppDatabase,
              $VisualScheduleItemsTable,
              VisualScheduleItem
            >,
          ),
          VisualScheduleItem,
          PrefetchHooks Function()
        > {
  $$VisualScheduleItemsTableTableManager(
    _$AppDatabase db,
    $VisualScheduleItemsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VisualScheduleItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VisualScheduleItemsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$VisualScheduleItemsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> childId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> assetId = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<bool> completed = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VisualScheduleItemsCompanion(
                id: id,
                childId: childId,
                title: title,
                assetId: assetId,
                sortOrder: sortOrder,
                completed: completed,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String childId,
                required String title,
                required String assetId,
                required int sortOrder,
                Value<bool> completed = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VisualScheduleItemsCompanion.insert(
                id: id,
                childId: childId,
                title: title,
                assetId: assetId,
                sortOrder: sortOrder,
                completed: completed,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$VisualScheduleItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VisualScheduleItemsTable,
      VisualScheduleItem,
      $$VisualScheduleItemsTableFilterComposer,
      $$VisualScheduleItemsTableOrderingComposer,
      $$VisualScheduleItemsTableAnnotationComposer,
      $$VisualScheduleItemsTableCreateCompanionBuilder,
      $$VisualScheduleItemsTableUpdateCompanionBuilder,
      (
        VisualScheduleItem,
        BaseReferences<
          _$AppDatabase,
          $VisualScheduleItemsTable,
          VisualScheduleItem
        >,
      ),
      VisualScheduleItem,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ChildProfilesTableTableManager get childProfiles =>
      $$ChildProfilesTableTableManager(_db, _db.childProfiles);
  $$CategorySettingsTableTableManager get categorySettings =>
      $$CategorySettingsTableTableManager(_db, _db.categorySettings);
  $$GameSessionsTableTableManager get gameSessions =>
      $$GameSessionsTableTableManager(_db, _db.gameSessions);
  $$GameProgressTableTableManager get gameProgress =>
      $$GameProgressTableTableManager(_db, _db.gameProgress);
  $$FavoritesTableTableManager get favorites =>
      $$FavoritesTableTableManager(_db, _db.favorites);
  $$SensorySettingsTableTableManager get sensorySettings =>
      $$SensorySettingsTableTableManager(_db, _db.sensorySettings);
  $$CommunicationCardsTableTableManager get communicationCards =>
      $$CommunicationCardsTableTableManager(_db, _db.communicationCards);
  $$VisualScheduleItemsTableTableManager get visualScheduleItems =>
      $$VisualScheduleItemsTableTableManager(_db, _db.visualScheduleItems);
}
