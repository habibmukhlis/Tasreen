import 'package:drift/drift.dart';

class Languages extends Table {
  TextColumn get code => text()(); // e.g. 'ar', 'fa', 'prs', 'ps', 'ur', 'tr', 'en'
  TextColumn get nameNative => text()();
  TextColumn get nameEn => text()();
  TextColumn get direction => text().withDefault(const Constant('rtl'))(); // 'rtl' | 'ltr'
  TextColumn get script => text().withDefault(const Constant('Arabic'))();

  @override
  Set<Column> get primaryKey => {code};
}

class Registers extends Table {
  TextColumn get id => text()(); // e.g. 'ar_quranic', 'ar_msa', 'ar_levantine', 'prs_spoken'
  TextColumn get languageCode => text().references(Languages, #code)();
  TextColumn get slug => text()(); // 'quranic', 'msa', 'levantine', 'egyptian', 'gulf', 'spoken_dari'
  TextColumn get label => text()();
  BoolColumn get isDailySpoken => boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {id};
}
