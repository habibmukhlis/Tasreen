import 'package:drift/drift.dart';
import 'languages_and_registers.dart';

class Courses extends Table {
  TextColumn get id => text()();
  TextColumn get targetRegisterId => text().references(Registers, #id)();
  TextColumn get bridgeLanguageCode => text().references(Languages, #code)();
  TextColumn get title => text()();
  IntColumn get version => integer().withDefault(const Constant(1))();
  BoolColumn get isPublished => boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {id};
}

class Units extends Table {
  TextColumn get id => text()();
  TextColumn get courseId => text().references(Courses, #id)();
  IntColumn get orderIndex => integer()();
  TextColumn get title => text()();
  TextColumn get cefrTag => text().withDefault(const Constant('A1'))();

  @override
  Set<Column> get primaryKey => {id};
}

class Lessons extends Table {
  TextColumn get id => text()();
  TextColumn get unitId => text().references(Units, #id)();
  IntColumn get orderIndex => integer()();
  TextColumn get title => text()();
  TextColumn get lessonType => text()(); // 'concept', 'drill', 'story', 'roleplay', 'checkpoint'
  IntColumn get xpReward => integer().withDefault(const Constant(15))();

  @override
  Set<Column> get primaryKey => {id};
}

class LessonSteps extends Table {
  TextColumn get id => text()();
  TextColumn get lessonId => text().references(Lessons, #id)();
  IntColumn get orderIndex => integer()();
  TextColumn get stepType => text()(); // 'concept_card', 'root_builder', 'word_bank', 'listening', 'kalaam_weave'
  TextColumn get payloadJson => text()();

  @override
  Set<Column> get primaryKey => {id};
}
