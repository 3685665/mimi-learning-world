import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_database.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  throw UnimplementedError('Override in main()');
});

Future<AppDatabase> openAppDatabase() async {
  return AppDatabase(
    driftDatabase(name: 'mimi_learning_world'),
  );
}