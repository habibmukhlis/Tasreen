import 'package:drift/drift.dart';

/// Append-only XP event ledger for conflict-free multi-device sync and league scoring.
class UserXpLedger extends Table {
  /// Globally unique event ID (UUID) so union merges are idempotent.
  TextColumn get id => text()();

  /// Owner user ID ('local_user' or Supabase auth UUID).
  TextColumn get userId => text()();

  /// One of: 'lesson', 'quest', 'review', 'streak_bonus'.
  TextColumn get sourceType => text()();

  /// Referenced lesson, quest, or card ID.
  TextColumn get sourceId => text()();

  /// XP amount earned (must be non-negative).
  IntColumn get xpAmount => integer()();

  /// UTC epoch milliseconds when earned.
  IntColumn get earnedAtMs => integer()();

  /// Originating device identifier for auditability.
  TextColumn get deviceId => text()();

  /// Sync marker: 0 = dirty/local, 1 = uploaded.
  IntColumn get isSynced => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}
