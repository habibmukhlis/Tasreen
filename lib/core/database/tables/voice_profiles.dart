import 'package:drift/drift.dart';
import 'languages.dart';
import 'registers.dart';

/// Versioned speaker/adapter profile used to generate canonical TTS audio packs.
class VoiceProfiles extends Table {
  /// Stable profile ID (e.g., 'hafiz_ar_msa_v1', 'hafiz_fa_spoken_v1').
  TextColumn get id => text()();

  /// Speaker attribution name.
  TextColumn get speakerName => text()();

  /// Language code covered by this voice profile.
  TextColumn get languageCode => text().references(Languages, #code)();

  /// Specific register tuned by this profile/adapter.
  TextColumn get registerId => text().references(Registers, #id)();

  /// Model/adapter version tag (e.g., 'qwen3-tts-adapter-ar-v1').
  TextColumn get modelVersion => text()();

  /// True if trained as a lightweight adapter over the speaker's local base model.
  BoolColumn get isLocalAdapter =>
      boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {id};
}
