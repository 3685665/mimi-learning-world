import 'package:drift/drift.dart';
import 'package:drift/wasm.dart';

import 'app_database.dart';

Future<AppDatabase> connectAppDatabase() async {
  return AppDatabase(
    LazyDatabase(() async {
      final wasm = await WasmDatabase.open(
        databaseName: 'mimi_learning_world',
        sqlite3Uri: Uri.parse('sqlite3.wasm'),
        driftWorkerUri: Uri.parse('drift_worker.js'),
      );
      return wasm.resolvedExecutor;
    }),
  );
}