import 'package:drift/drift.dart';

part 'app_database.g.dart';

class ChildProfiles extends Table {
  TextColumn get id => text()();

  TextColumn get displayName => text()();

  TextColumn get avatarId => text()();

  TextColumn get languageCode => text().withDefault(const Constant('en'))();

  TextColumn get ageRange => text().nullable()();

  IntColumn get createdAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class CategorySettings extends Table {
  TextColumn get id => text()();

  TextColumn get childId => text().references(ChildProfiles, #id)();

  TextColumn get categoryId => text()();

  TextColumn get difficulty => text()();

  BoolColumn get enabled => boolean().withDefault(const Constant(true))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class GameSessions extends Table {
  TextColumn get id => text()();

  TextColumn get childId => text().references(ChildProfiles, #id)();

  TextColumn get gameId => text()();

  IntColumn get startedAt => integer()();

  IntColumn get completedAt => integer().nullable()();

  IntColumn get durationSeconds => integer().nullable()();

  TextColumn get completionStatus => text()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class GameProgress extends Table {
  TextColumn get id => text()();

  TextColumn get childId => text().references(ChildProfiles, #id)();

  TextColumn get gameId => text()();

  IntColumn get playCount => integer().withDefault(const Constant(0))();

  IntColumn get completedCount => integer().withDefault(const Constant(0))();

  IntColumn get lastPlayedAt => integer().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class Favorites extends Table {
  TextColumn get id => text()();

  TextColumn get childId => text().references(ChildProfiles, #id)();

  TextColumn get gameId => text()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class SensorySettings extends Table {
  TextColumn get childId => text().references(ChildProfiles, #id)();

  BoolColumn get soundEnabled => boolean().withDefault(const Constant(true))();

  BoolColumn get voiceEnabled => boolean().withDefault(const Constant(true))();

  BoolColumn get musicEnabled => boolean().withDefault(const Constant(false))();

  BoolColumn get reducedMotion => boolean().withDefault(const Constant(false))();

  BoolColumn get hapticEnabled => boolean().withDefault(const Constant(false))();

  TextColumn get animationIntensity =>
      text().withDefault(const Constant('low'))();

  @override
  Set<Column<Object>> get primaryKey => {childId};
}

class CommunicationCards extends Table {
  TextColumn get id => text()();

  TextColumn get childId => text().references(ChildProfiles, #id)();

  TextColumn get cardId => text()();

  TextColumn get customLabel => text().nullable()();

  IntColumn get sortOrder => integer()();

  BoolColumn get enabled => boolean().withDefault(const Constant(true))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class VisualScheduleItems extends Table {
  TextColumn get id => text()();

  TextColumn get childId => text().references(ChildProfiles, #id)();

  TextColumn get title => text()();

  TextColumn get assetId => text()();

  IntColumn get sortOrder => integer()();

  BoolColumn get completed => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DriftDatabase(
  tables: [
    ChildProfiles,
    CategorySettings,
    GameSessions,
    GameProgress,
    Favorites,
    SensorySettings,
    CommunicationCards,
    VisualScheduleItems,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
        },
      );
}