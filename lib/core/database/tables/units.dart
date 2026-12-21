import 'package:drift/drift.dart';
import 'courses.dart';

/// Ordered thematic unit inside a course.
class Units extends Table {
  /// Stable ID.
  TextColumn get id => text()();

  /// Owning course ID.
  TextColumn get courseId => text().references(Courses, #id)();

  /// Zero-based ordering within the course.
  IntColumn get orderIndex => integer()();

  /// Unit title localized in the course's bridge language.
  TextColumn get title => text()();

  /// Optional CEFR tag ('A1', 'A2', etc.).
  TextColumn get cefrTag => text().withDefault(const Constant('A1'))();

  @override
  Set<Column> get primaryKey => {id};
}
