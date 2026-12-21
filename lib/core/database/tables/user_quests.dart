import 'package:drift/drift.dart';

/// Learner-scoped quest progress synced across devices via LWW on updatedAtMs.
class UserQuests extends Table {
  /// Composite or UUID primary key (e.g., '<userId>:<questId>').
  TextColumn get id => text()();

  /// Owner user ID.
  TextColumn get userId => text()();

  /// Quest definition slug.
  TextColumn get questId => text()();

  /// Localized quest title.
  TextColumn get title => text()();

  /// Badge category ('Active', 'Ranked', 'Daily', 'Practice', 'Locked').
  TextColumn get badge => text().withDefault(const Constant('Active'))();

  /// Current numeric progress.
  IntColumn get progress => integer().withDefault(const Constant(0))();

  /// Goal threshold to complete the quest.
  IntColumn get target => integer()();

  /// Bonus XP granted when completed.
  IntColumn get xpReward => integer().withDefault(const Constant(100))();

  /// One of: 'active', 'completed', 'expired', 'locked'.
  TextColumn get status => text().withDefault(const Constant('active'))();

  /// UTC epoch milliseconds when this quest expires (0 if non-expiring).
  IntColumn get expiresAtMs => integer().withDefault(const Constant(0))();

  /// UTC epoch milliseconds of last state mutation.
  IntColumn get updatedAtMs => integer().withDefault(const Constant(0))();

  /// Originating device ID used for deterministic LWW tie-breaking.
  TextColumn get deviceId => text()();

  /// Sync marker: 0 = dirty/local, 1 = uploaded.
  IntColumn get isSynced => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}
