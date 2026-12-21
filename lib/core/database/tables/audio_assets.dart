import 'package:drift/drift.dart';
import 'voice_profiles.dart';

/// Pre-synthesized or human-recorded canonical audio clips decoupled from lesson rows.
class AudioAssets extends Table {
  /// Stable asset ID.
  TextColumn get id => text()();

  /// Voice profile used to produce this clip.
  TextColumn get voiceProfileId => text().references(VoiceProfiles, #id)();

  /// Optional linked lexeme ID (no strict FK to avoid circular migrations).
  TextColumn get lexemeId => text().nullable()();

  /// SHA-256 hash of (voiceProfileId + registerId + vocalizedForm) for deduplication.
  TextColumn get textHash => text()();

  /// Remote CDN object URL (null until uploaded).
  TextColumn get remoteUrl => text().nullable()();

  /// Cached local filesystem path on device (null if not downloaded yet).
  TextColumn get localPath => text().nullable()();

  /// Clip duration in milliseconds.
  IntColumn get durationMs => integer().withDefault(const Constant(0))();

  /// Container/codec format ('opus', 'ogg', 'mp3', 'wav').
  TextColumn get format => text().withDefault(const Constant('opus'))();

  /// True only after human pronunciation/tajweed verification.
  BoolColumn get verifiedByHuman =>
      boolean().withDefault(const Constant(false))();

  /// UTC epoch milliseconds of last metadata update.
  IntColumn get updatedAtMs => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}
