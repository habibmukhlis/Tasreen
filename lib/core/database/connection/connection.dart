import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

/// Constructs a platform-adaptive database connection:
/// - Native (Android, iOS, Linux, Windows, macOS): SQLite via dart:ffi with background isolate support
/// - Web: WebAssembly SQLite (sqlite3.wasm + drift_worker.js)
QueryExecutor constructDb({
  String dbName = 'arabiflow_db',
  bool inMemory = false,
}) {
  if (inMemory) {
    return driftDatabase(
      name: dbName,
      native: const DriftNativeOptions(
        shareAcrossIsolates: false,
      ),
    );
  }

  return driftDatabase(
    name: dbName,
    native: const DriftNativeOptions(
      shareAcrossIsolates: true,
    ),
    web: DriftWebOptions(
      sqlite3Wasm: Uri.parse('sqlite3.wasm'),
      driftWorker: Uri.parse('drift_worker.js'),
    ),
  );
}
