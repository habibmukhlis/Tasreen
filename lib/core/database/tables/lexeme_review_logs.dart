import 'package:drift/drift.dart';
import 'user_lexeme_cards.dart';

/// Append-only review event log for v2 lexeme FSRS cards.
///
/// Merged across devices by idempotent union on [id].
class LexemeReviewLogs extends Table {
  /// Globally unique event ID for conflict-free union sync.
  TextColumn get id => text()();

  /// Owner user ID.
  TextColumn get userId => text()();

  /// Foreign key to the owning [UserLexemeCards] row.
  TextColumn get cardId => text().references(UserLexemeCards, #id)();

  /// FSRS rating: 1=Again, 2=Hard, 3=Good, 4=Easy.
  IntColumn get rating => integer()();

  /// Days scheduled as a result of this review.
  RealColumn get scheduledDays => real()();

  /// Days elapsed prior to this review.
  RealColumn get elapsedDays => real()();

  /// Learner response latency in milliseconds.
  IntColumn get durationMs => integer().withDefault(const Constant(0))();

  /// UTC epoch milliseconds when reviewed.
  IntColumn get reviewedAtMs => integer()();

  /// Originating device ID for multi-device auditability.
  TextColumn get deviceId => text().withDefault(const Constant('local'))();

  /// Sync marker: 0 = dirty/local, 1 = uploaded.
  IntColumn get isSynced => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}
