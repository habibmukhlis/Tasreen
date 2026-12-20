import 'package:drift/drift.dart';
import 'user_fsrs_cards.dart';

/// FSRS Review Logs for audit trail and dynamic retrievability computation
class FsrsReviewLogs extends Table {
  TextColumn get logId => text()(); // UUID
  TextColumn get cardId => text().references(UserFsrsCards, #cardId)();
  IntColumn get rating => integer()(); // 1=Again, 2=Hard, 3=Good, 4=Easy
  RealColumn get scheduledDays => real()();
  RealColumn get elapsedDays => real()();
  IntColumn get reviewTimestamp => integer()(); // Unix epoch milliseconds
  IntColumn get isSynced => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {logId};
}
