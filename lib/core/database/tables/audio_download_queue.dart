import 'package:drift/drift.dart';
import 'audio_assets.dart';

/// Background download queue for canonical TTS / lesson audio assets.
///
/// Separate from [OfflineAudioQueue], which queues learner-recorded speaking attempts.
class AudioDownloadQueue extends Table {
  /// Audio asset waiting to be cached offline.
  TextColumn get assetId => text().references(AudioAssets, #id)();

  /// Optional owning unit ID for bulk unit audio pack downloads.
  TextColumn get unitId => text().nullable()();

  /// Higher values download first (e.g., active lesson > current unit > prefetch).
  IntColumn get priority => integer().withDefault(const Constant(0))();

  /// One of: 'pending', 'downloading', 'ready', 'failed'.
  TextColumn get status => text().withDefault(const Constant('pending'))();

  /// Failed download attempts for exponential backoff.
  IntColumn get retryCount => integer().withDefault(const Constant(0))();

  /// Last failure message, if any.
  TextColumn get lastError => text().nullable()();

  /// UTC epoch milliseconds of last status change.
  IntColumn get updatedAtMs => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {assetId};
}
