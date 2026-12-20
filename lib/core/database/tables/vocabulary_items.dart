import 'package:drift/drift.dart';
import 'arabic_roots.dart';
import 'wazn_patterns.dart';

/// Derived Vocabulary Items linked to roots and wazn patterns
class VocabularyItems extends Table {
  TextColumn get id => text()(); // UUID
  TextColumn get rootId => text().references(ArabicRoots, #id)();
  TextColumn get patternId => text().nullable().references(WaznPatterns, #id)();
  TextColumn get arabicVocalized => text()(); // 'مَكْتَب'
  TextColumn get arabicUnvocalized => text()(); // 'مكتب'
  TextColumn get transliteration => text()(); // 'Maktab'
  TextColumn get translationsJson => text()(); // JSON: {"en": "Office / Desk", "ur": "دفتر / میز", ...}
  TextColumn get cognateFlagsJson => text()(); // JSON: {"ur": {"is_cognate": true, "word": "مکتب"}, ...}
  TextColumn get audioAssetPath => text()(); // Local asset: 'assets/audio/vocab/maktab.opus'

  @override
  Set<Column> get primaryKey => {id};
}
