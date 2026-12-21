import 'package:drift/drift.dart';
import 'lexemes.dart';
import 'registers.dart';

/// Multi-user, register-scoped FSRS v5 scheduling state keyed by (userId, lexemeId).
///
/// Complements legacy v1 [UserFsrsCards] (which stays bound to [VocabularyItems])
/// so existing v1 screens and tests remain unaffected while v2 courses track any
/// dialect, Quranic, Persian, Dari, or Pashto lexeme independently.
class UserLexemeCards extends Table {
  /// Deterministic composite key: '<userId>:<lexemeId>'.
  TextColumn get id => text()();

  /// Owner user ID ('local_default_user' or Supabase auth UUID).
  TextColumn get userId => text()();

  /// Target register-scoped lexeme being scheduled.
  TextColumn get lexemeId => text().references(Lexemes, #id)();

  /// Target register ID enforcing strict register isolation when querying due cards.
  TextColumn get registerId => text().references(Registers, #id)();

  /// FSRS state: 0=New, 1=Learning, 2=Review, 3=Relearning.
  IntColumn get state => integer().withDefault(const Constant(0))();

  /// FSRS difficulty D in [1.0, 10.0].
  RealColumn get difficulty => real().withDefault(const Constant(5.0))();

  /// FSRS stability S (interval in days at R=90%).
  RealColumn get stability => real().withDefault(const Constant(0.0))();

  /// Days elapsed between previous and latest review.
  RealColumn get elapsedDays => real().withDefault(const Constant(0.0))();

  /// Days scheduled until next review.
  RealColumn get scheduledDays => real().withDefault(const Constant(0.0))();

  /// Total successful + failed review repetitions.
  IntColumn get reps => integer().withDefault(const Constant(0))();

  /// Total lapses (Again while in Review state).
  IntColumn get lapses => integer().withDefault(const Constant(0))();

  /// UTC epoch milliseconds when this card is next due.
  IntColumn get dueAtMs => integer()();

  /// UTC epoch milliseconds of the latest review (null if never reviewed).
  IntColumn get lastReviewAtMs => integer().nullable()();

  /// UTC epoch milliseconds of last state mutation for LWW conflict resolution.
  IntColumn get updatedAtMs => integer().withDefault(const Constant(0))();

  /// Originating device ID used for deterministic LWW tie-breaking.
  TextColumn get deviceId => text().withDefault(const Constant('local'))();

  /// Sync marker: 0 = dirty/local, 1 = uploaded.
  IntColumn get isSynced => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}
