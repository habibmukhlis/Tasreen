import 'package:drift/drift.dart';

/// Supported target and bridge languages across the learning platform.
class Languages extends Table {
  /// BCP-47 / ISO 639 code (e.g., 'ar', 'fa', 'prs', 'ps', 'ur', 'tr', 'en').
  TextColumn get code => text()();

  /// Endonym displayed in language pickers (e.g., 'العربية', 'فارسی', 'پښتو').
  TextColumn get nameNative => text()();

  /// Script direction: 'rtl' or 'ltr'.
  TextColumn get direction => text().withDefault(const Constant('rtl'))();

  /// Writing system tag (e.g., 'Arab', 'Latn').
  TextColumn get script => text().withDefault(const Constant('Arab'))();

  /// Whether this language can act as a learner UI / explanation bridge.
  BoolColumn get isBridgeSupported =>
      boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {code};
}
