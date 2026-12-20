import 'package:drift/drift.dart';
import 'vocabulary_items.dart';

/// Free Spaced Repetition Scheduler (FSRS v5) Cards
class UserFsrsCards extends Table {
  TextColumn get cardId => text()(); // UUID
  TextColumn get itemId => text().references(VocabularyItems, #id)();
  IntColumn get state => integer().withDefault(const Constant(0))(); // 0=New, 1=Learning, 2=Review, 3=Relearning
  RealColumn get difficulty => real().withDefault(const Constant(5.0))(); // FSRS D (1.0 to 10.0)
  RealColumn get stability => real().withDefault(const Constant(0.0))(); // FSRS S (in days)
  IntColumn get dueDate => integer()(); // Unix epoch milliseconds
  IntColumn get lastReview => integer().nullable()(); // Unix epoch milliseconds
  IntColumn get reps => integer().withDefault(const Constant(0))();
  IntColumn get lapses => integer().withDefault(const Constant(0))();
  IntColumn get isSynced => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {cardId};
}
