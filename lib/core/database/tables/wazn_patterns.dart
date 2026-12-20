import 'package:drift/drift.dart';

/// Morphological Patterns (Awzan), such as Maf'al (مَفْعَل), Fa'ala (فَعَلَ), Fa'il (فَاعِل)
class WaznPatterns extends Table {
  TextColumn get id => text()(); // UUID
  TextColumn get patternNameArabic => text()(); // e.g. 'مَفْعَل' (Maf'al)
  TextColumn get transliteration => text()(); // 'Maf'al'
  TextColumn get patternType => text()(); // 'noun_of_place', 'active_participle', 'verbal_noun'
  TextColumn get slotTemplate => text()(); // 'مَـ[R1]ْـ[R2]َـ[R3]'
  TextColumn get semanticFunctionJson => text()(); // JSON: {"en": "Noun of Place", "ur": "اسم ظرف مکان", ...}

  @override
  Set<Column> get primaryKey => {id};
}
