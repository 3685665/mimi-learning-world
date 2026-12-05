import 'app_database.dart';
import 'database_connection_stub.dart'
    if (dart.library.ffi) 'database_connection_native.dart'
    if (dart.library.js_interop) 'database_connection_web.dart' as impl;

Future<AppDatabase> openAppDatabase() => impl.connectAppDatabase();