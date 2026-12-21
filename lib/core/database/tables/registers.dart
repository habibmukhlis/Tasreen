import 'package:drift/drift.dart';
import 'languages.dart';

/// Distinct linguistic registers separating classical/Quranic, formal, and spoken varieties.
class Registers extends Table {
  /// Stable identifier (e.g., 'ar-quranic', 'ar-msa', 'ar-levantine', 'fa-spoken').
  TextColumn get id => text()();

  /// Owning language code.
  TextColumn get languageCode => text().references(Languages, #code)();

  /// Machine slug unique within a language ('quranic', 'msa', 'levantine', etc.).
  TextColumn get slug => text()();

  /// Human-readable label (e.g., 'Levantine (Daily Spoken)').
  TextColumn get label => text()();

  /// True for everyday spoken varieties; false for classical/literary/Quranic registers.
  BoolColumn get isDailySpoken =>
      boolean().withDefault(const Constant(false))();

  /// Display ordering in register selectors.
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}
