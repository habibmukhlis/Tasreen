import 'package:drift/drift.dart';
import 'languages.dart';

class Registers extends Table {
  TextColumn get id => text()();
  TextColumn get languageCode => text().references(Languages, #code)();
  TextColumn get slug => text()(); // 'quranic', 'msa', 'levantine', 'egyptian', 'gulf', 'spoken_dari', 'formal_fa'
  TextColumn get label => text()();
  BoolColumn get isDailySpoken => boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {id};
}
