import 'package:drift/drift.dart';

/// Tri-Literal Consonantal Arabic Roots (e.g., ك - ت - ب)
class ArabicRoots extends Table {
  TextColumn get id => text()(); // UUID
  TextColumn get rootLetters => text()(); // e.g. 'ك-ت-ب'
  TextColumn get coreMeaningJson => text()(); // JSON: {"en": "Writing", "ur": "لکھنا", "fa": "نوشتن", "ps": "لیکل", "tr": "Yazmak"}
  IntColumn get frequencyRank => integer()(); // 1 to 50 for initial seed

  @override
  Set<Column> get primaryKey => {id};
}
