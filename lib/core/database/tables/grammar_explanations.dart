import 'package:drift/drift.dart';
import 'languages.dart';
import 'registers.dart';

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
