import 'package:drift/drift.dart';
import 'languages.dart';
import 'registers.dart';

class VoiceProfiles extends Table {
  TextColumn get id => text()();
  TextColumn get speakerName => text()();
  TextColumn get languageCode => text().references(Languages, #code)();
  TextColumn get registerId => text().references(Registers, #id)();
  TextColumn get modelVersion => text()(); // e.g., 'qwen3-tts-adapter-ar-v1'

  @override
  Set<Column> get primaryKey => {id};
}

class AudioAssets extends Table {
  TextColumn get id => text()();
  TextColumn get voiceProfileId => text().references(VoiceProfiles, #id)();
  TextColumn get textHash => text()(); // SHA-256 of vocalized text
  TextColumn get remoteUrl => text().nullable()();
  TextColumn get localPath => text().nullable()();
  IntColumn get durationMs => integer().withDefault(const Constant(0))();
  TextColumn get format => text().withDefault(const Constant('opus'))();
  BoolColumn get verifiedByHuman => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}
