import 'package:drift/drift.dart';
import 'units.dart';

/// Single bite-sized lesson within a unit.
class Lessons extends Table {
  /// Stable ID.
  TextColumn get id => text()();

  /// Owning unit ID.
  TextColumn get unitId => text().references(Units, #id)();

  /// Zero-based ordering within the unit.
  IntColumn get orderIndex => integer()();

  /// Lesson display title.
  TextColumn get title => text()();

  /// One of: 'concept', 'drill', 'story', 'roleplay', 'checkpoint'.
  TextColumn get lessonType => text()();

  /// Base XP awarded upon completing the lesson.
  IntColumn get xpReward => integer().withDefault(const Constant(20))();

  @override
  Set<Column> get primaryKey => {id};
}
