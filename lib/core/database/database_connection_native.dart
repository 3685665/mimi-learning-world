import 'package:drift_flutter/drift_flutter.dart';

import 'app_database.dart';

Future<AppDatabase> connectAppDatabase() async {
  return AppDatabase(driftDatabase(name: 'mimi_learning_world'));
}