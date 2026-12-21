import 'package:drift/drift.dart';
import 'languages.dart';
import 'registers.dart';

/// Versioned course pairing one target register with one bridge language.
class Courses extends Table {
  /// Stable ID (e.g., 'course_ar_lev_from_fa').
  TextColumn get id => text()();

  /// Register being learned.
  TextColumn get targetRegisterId => text().references(Registers, #id)();

  /// Learner's instruction / bridge language.
  TextColumn get bridgeLanguageCode => text().references(Languages, #code)();

  /// Course title localized in bridgeLanguageCode.
  TextColumn get title => text()();

  /// Monotonic content pack version for incremental pack updates.
  IntColumn get version => integer().withDefault(const Constant(1))();

  /// Whether this course is published for learners.
  BoolColumn get isPublished => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}
