import 'package:drift/drift.dart';

class Languages extends Table {
  TextColumn get code => text()(); // e.g., 'ar', 'fa', 'prs', 'ps', 'ur', 'tr', 'en'
  TextColumn get nameNative => text()();
  TextColumn get nameEnglish => text()();
  TextColumn get direction => text().withDefault(const Constant('rtl'))(); // 'rtl' | 'ltr'
  TextColumn get script => text().withDefault(const Constant('Arab'))();

  @override
  Set<Column> get primaryKey => {code};
}
