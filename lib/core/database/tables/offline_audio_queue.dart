import 'package:drift/drift.dart';

/// Offline Audio Grading Queue for 3-tier offline speaking fallback
class OfflineAudioQueue extends Table {
  TextColumn get queueId => text()(); // UUID
  TextColumn get targetPhraseArabic => text()();
  TextColumn get userAudioFilePath => text()();
  IntColumn get recordedAt => integer()(); // Unix epoch milliseconds
  TextColumn get targetLanguage => text()(); // e.g. 'ur', 'tr', 'fa', 'ps', 'en'
  TextColumn get status => text().withDefault(const Constant('pending'))(); // 'pending', 'uploading', 'graded', 'failed'

  @override
  Set<Column> get primaryKey => {queueId};
}
