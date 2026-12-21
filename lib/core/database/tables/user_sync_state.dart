import 'package:drift/drift.dart';

/// Per-user local sync watermark and device metadata for delta push/pull.
class UserSyncState extends Table {
  /// Owner user ID.
  TextColumn get userId => text()();

  /// Stable random ID generated per app installation.
  TextColumn get deviceId => text()();

  /// UTC epoch milliseconds of last successful remote pull.
  IntColumn get lastPulledAtMs => integer().withDefault(const Constant(0))();

  /// UTC epoch milliseconds of last successful remote push.
  IntColumn get lastPushedAtMs => integer().withDefault(const Constant(0))();

  /// Optional opaque pagination cursor returned by the sync server.
  TextColumn get cursor => text().nullable()();

  @override
  Set<Column> get primaryKey => {userId};
}
