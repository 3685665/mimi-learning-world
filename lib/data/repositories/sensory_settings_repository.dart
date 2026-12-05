import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database/app_database.dart';
import '../../core/database/database_provider.dart';

final sensorySettingsRepositoryProvider =
    Provider<SensorySettingsRepository>((ref) {
  return SensorySettingsRepository(ref.watch(appDatabaseProvider));
});

final sensorySettingsProvider =
    StreamProvider.family<SensorySetting, String>((ref, childId) {
  return ref.watch(sensorySettingsRepositoryProvider).watch(childId);
});

class SensorySettingsRepository {
  SensorySettingsRepository(this._db);

  final AppDatabase _db;

  Stream<SensorySetting> watch(String childId) {
    return (_db.select(_db.sensorySettings)
          ..where((t) => t.childId.equals(childId)))
        .watchSingle();
  }

  Future<void> updateSound(String childId, bool value) async {
    await (_db.update(_db.sensorySettings)
          ..where((t) => t.childId.equals(childId)))
        .write(SensorySettingsCompanion(soundEnabled: Value(value)));
  }

  Future<void> updateVoice(String childId, bool value) async {
    await (_db.update(_db.sensorySettings)
          ..where((t) => t.childId.equals(childId)))
        .write(SensorySettingsCompanion(voiceEnabled: Value(value)));
  }

  Future<void> updateMusic(String childId, bool value) async {
    await (_db.update(_db.sensorySettings)
          ..where((t) => t.childId.equals(childId)))
        .write(SensorySettingsCompanion(musicEnabled: Value(value)));
  }

  Future<void> updateReducedMotion(String childId, bool value) async {
    await (_db.update(_db.sensorySettings)
          ..where((t) => t.childId.equals(childId)))
        .write(SensorySettingsCompanion(reducedMotion: Value(value)));
  }

  Future<void> updateHaptics(String childId, bool value) async {
    await (_db.update(_db.sensorySettings)
          ..where((t) => t.childId.equals(childId)))
        .write(SensorySettingsCompanion(hapticEnabled: Value(value)));
  }
}