import 'package:drift/drift.dart';

class Concepts extends Table {
  TextColumn get id => text()();
  TextColumn get canonicalMeaning => text()();
  TextColumn get domain => text()(); // 'greeting', 'souk', 'salah', 'root_family'
  TextColumn get cefrLevel => text().withDefault(const Constant('A1'))();

  @override
  Set<Column> get primaryKey => {id};
}
