import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../core/database/app_database.dart';
import '../../core/database/database_provider.dart';

final gameSessionRepositoryProvider = Provider<GameSessionRepository>((ref) {
  return GameSessionRepository(ref.watch(appDatabaseProvider));
});

class GameSessionRepository {
  GameSessionRepository(this._db);

  final AppDatabase _db;
  static const _uuid = Uuid();

  Future<GameSession> start({
    required String childId,
    required String gameId,
  }) async {
    final id = _uuid.v4();
    final started = DateTime.now().millisecondsSinceEpoch;
    await _db.into(_db.gameSessions).insert(
          GameSessionsCompanion.insert(
            id: id,
            childId: childId,
            gameId: gameId,
            startedAt: started,
            completionStatus: 'in_progress',
          ),
        );
    return (await (_db.select(_db.gameSessions)
          ..where((t) => t.id.equals(id)))
        .getSingle());
  }

  Future<void> complete({
    required String sessionId,
    required String childId,
    required String gameId,
  }) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    final session = await (_db.select(_db.gameSessions)
          ..where((t) => t.id.equals(sessionId)))
        .getSingle();
    final duration = ((now - session.startedAt) / 1000).round();

    await (_db.update(_db.gameSessions)..where((t) => t.id.equals(sessionId)))
        .write(
      GameSessionsCompanion(
        completedAt: Value(now),
        durationSeconds: Value(duration),
        completionStatus: const Value('completed'),
      ),
    );

    await _upsertProgress(childId: childId, gameId: gameId, now: now);
  }

  Future<void> _upsertProgress({
    required String childId,
    required String gameId,
    required int now,
  }) async {
    final existing = await (_db.select(_db.gameProgress)
          ..where(
            (t) => t.childId.equals(childId) & t.gameId.equals(gameId),
          ))
        .getSingleOrNull();

    if (existing == null) {
      await _db.into(_db.gameProgress).insert(
            GameProgressCompanion.insert(
              id: _uuid.v4(),
              childId: childId,
              gameId: gameId,
              playCount: const Value(1),
              completedCount: const Value(1),
              lastPlayedAt: Value(now),
            ),
          );
      return;
    }

    await (_db.update(_db.gameProgress)
          ..where((t) => t.id.equals(existing.id)))
        .write(
      GameProgressCompanion(
        playCount: Value(existing.playCount + 1),
        completedCount: Value(existing.completedCount + 1),
        lastPlayedAt: Value(now),
      ),
    );
  }
}