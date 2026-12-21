import 'package:drift/drift.dart';
import 'languages_and_registers.dart';

class Concepts extends Table {
  TextColumn get id => text()(); // language-agnostic semantic anchor
  TextColumn get canonicalMeaning => text()();
  TextColumn get domain => text()(); // 'greeting', 'souk', 'salah', 'root_family'
  TextColumn get cefrLevel => text().withDefault(const Constant('A1'))();

  @override
  Set<Column> get primaryKey => {id};
}

class Lexemes extends Table {
  TextColumn get id => text()();
  TextColumn get conceptId => text().references(Concepts, #id)();
  TextColumn get registerId => text().references(Registers, #id)();
  TextColumn get writtenForm => text()();
  TextColumn get vocalizedForm => text()(); // with tashkeel / harakat
  TextColumn get transliteration => text().nullable()();
  TextColumn get rootId => text().nullable()(); // links to existing arabic_roots
  TextColumn get waznId => text().nullable()(); // links to existing wazn_patterns
  TextColumn get audioAssetId => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class GrammarExplanations extends Table {
  TextColumn get id => text()();
  TextColumn get targetRegisterId => text().references(Registers, #id)();
  TextColumn get bridgeLanguageCode => text().references(Languages, #code)();
  TextColumn get ruleKey => text()();
  TextColumn get title => text()();
  TextColumn get bodyMarkdown => text()();

  @override
  Set<Column> get primaryKey => {id};
}
