import 'package:drift/drift.dart';
import 'lessons.dart';

/// Declarative polymorphic lesson step decoupled from Flutter UI widgets.
@DataClassName('LessonStepRow')
class LessonSteps extends Table {
  /// Stable ID.
  TextColumn get id => text()();

  /// Owning lesson ID.
  TextColumn get lessonId => text().references(Lessons, #id)();

  /// Zero-based execution order inside the lesson.
  IntColumn get orderIndex => integer()();

  /// One of: 'concept_card', 'root_builder', 'word_bank', 'listening', 'kalaam_weave'.
  TextColumn get stepType => text()();

  /// JSON step payload referencing lexeme IDs, grammar rule keys, tokens, and expected answers.
  TextColumn get payloadJson => text()();

  @override
  Set<Column> get primaryKey => {id};
}
