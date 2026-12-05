import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../core/database/app_database.dart';
import '../../core/database/database_provider.dart';

final childProfileRepositoryProvider = Provider<ChildProfileRepository>((ref) {
  return ChildProfileRepository(ref.watch(appDatabaseProvider));
});

final childProfilesProvider = StreamProvider<List<ChildProfile>>((ref) {
  return ref.watch(childProfileRepositoryProvider).watchAll();
});

final activeChildIdProvider = StateProvider<String?>((ref) => null);

class ChildProfileRepository {
  ChildProfileRepository(this._db);

  final AppDatabase _db;
  static const _uuid = Uuid();

  Stream<List<ChildProfile>> watchAll() {
    return (_db.select(_db.childProfiles)
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .watch();
  }

  Future<ChildProfile?> getById(String id) {
    return (_db.select(_db.childProfiles)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  Future<ChildProfile> create({
    required String displayName,
    String avatarId = 'mimi_default',
    String languageCode = 'en',
    String? ageRange,
  }) async {
    final id = _uuid.v4();
    final now = DateTime.now().millisecondsSinceEpoch;
    final profile = ChildProfilesCompanion.insert(
      id: id,
      displayName: displayName,
      avatarId: avatarId,
      languageCode: Value(languageCode),
      ageRange: Value(ageRange),
      createdAt: now,
    );
    await _db.into(_db.childProfiles).insert(profile);

    await _db.into(_db.sensorySettings).insert(
          SensorySettingsCompanion.insert(childId: id),
        );

    return (await getById(id))!;
  }

  Future<void> ensureDefaultProfile() async {
    final existing = await _db.select(_db.childProfiles).get();
    if (existing.isNotEmpty) return;
    await create(displayName: 'Mimi');
  }
}