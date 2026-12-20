import 'package:drift/drift.dart';

/// Kalaam Contextual Stories for Diglot Weave fading-reader
///
/// Tokens in [contentTokensJson] are structured as:
/// [
///   {
///     "vocab_id": "optional_vocab_uuid_or_null",
///     "surface_ar": "كِتَابًا",
///     "surface_bridge": {
///       "en": "a book",
///       "ur": "ایک کتاب",
///       "fa": "یک کتاب",
///       "ps": "یو کتاب",
///       "tr": "bir kitap"
///     },
///     "static_text": null
///   }
/// ]
class KalaamStories extends Table {
  TextColumn get id => text()(); // UUID
  TextColumn get titleJson => text()(); // JSON map of title in 5 languages
  IntColumn get difficultyLevel => integer()(); // 1 to 5
  TextColumn get contentTokensJson => text()(); // Structured JSON tokens

  @override
  Set<Column> get primaryKey => {id};
}
