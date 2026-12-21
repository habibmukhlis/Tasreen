import 'package:drift/drift.dart';
import 'concepts.dart';
import 'registers.dart';
import 'audio_assets.dart';

class Lexemes extends Table {
  TextColumn get id => text()();
  TextColumn get conceptId => text().references(Concepts, #id)();
  TextColumn get registerId => text().references(Registers, #id)();
  TextColumn get writtenForm => text()();
  TextColumn get vocalizedForm => text().nullable()(); // tashkeel / vowelized form
  TextColumn get transliteration => text().nullable()();
  TextColumn get rootId => text().nullable()(); // links to arabic_roots.id when applicable
  TextColumn get waznId => text().nullable()(); // links to wazn_patterns.id when applicable
  TextColumn get audioAssetId => text().nullable().references(AudioAssets, #id)();

  @override
  Set<Column> get primaryKey => {id};
}
