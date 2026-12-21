import 'package:drift/drift.dart';

/// Language-agnostic semantic anchors linking equivalent words across registers and languages.
class Concepts extends Table {
  /// Stable semantic key or UUID (e.g., 'concept_place_of_writing').
  TextColumn get id => text()();

  /// Concise internal English gloss used for authoring and QA.
  TextColumn get canonicalMeaning => text()();

  /// Thematic domain ('greeting', 'souk', 'salah', 'root_family', 'cafe', etc.).
  TextColumn get domain => text()();

  /// CEFR difficulty level ('A1', 'A2', 'B1', 'B2', 'C1').
  TextColumn get cefrLevel => text().withDefault(const Constant('A1'))();

  @override
  Set<Column> get primaryKey => {id};
}
