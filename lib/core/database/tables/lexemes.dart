import 'package:drift/drift.dart';
import 'arabic_roots.dart';
import 'concepts.dart';
import 'registers.dart';
import 'wazn_patterns.dart';

/// Register-scoped lexical forms linked to semantic concepts and optional Arabic morphology.
class Lexemes extends Table {
  /// Stable UUID or deterministic key (e.g., 'lex_ar_lev_office').
  TextColumn get id => text()();

  /// Semantic anchor shared across dialects and bridge languages.
  TextColumn get conceptId => text().references(Concepts, #id)();

  /// Target register owning this exact form and pronunciation.
  TextColumn get registerId => text().references(Registers, #id)();

  /// Standard unvocalized form.
  TextColumn get writtenForm => text()();

  /// Fully vocalized form with diacritics / tashkeel used for learning and TTS hashing.
  TextColumn get vocalizedForm => text()();

  /// Phonetic transliteration appropriate to the register.
  TextColumn get transliteration => text()();

  /// JSON map of bridge-language glosses: {"fa": "...", "ur": "...", "en": "..."}.
  TextColumn get bridgeGlossJson => text()();

  /// Optional Arabic consonantal root reference (null for non-Semitic or particle forms).
  TextColumn get rootId => text().nullable().references(ArabicRoots, #id)();

  /// Optional morphological wazn pattern reference.
  TextColumn get waznId => text().nullable().references(WaznPatterns, #id)();

  /// Optional reference to a canonical pre-synthesized audio asset ID (kept FK-free to avoid cycles).
  TextColumn get audioAssetId => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
