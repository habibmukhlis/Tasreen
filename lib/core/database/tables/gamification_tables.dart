import 'package:drift/drift.dart';

class UserXpLedger extends Table {
  TextColumn get id => text()(); // UUID for conflict-free append-only sync
  TextColumn get userId => text()();
  TextColumn get sourceType => text()(); // 'lesson', 'quest', 'review'
  TextColumn get sourceId => text()();
  IntColumn get xpAmount => integer()();
  DateTimeColumn get earnedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

class UserQuests extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get questId => text()();
  IntColumn get progress => integer().withDefault(const Constant(0))();
  IntColumn get target => integer()();
  TextColumn get status => text().withDefault(const Constant('active'))(); // 'active', 'completed', 'expired'
  DateTimeColumn get expiresAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}
