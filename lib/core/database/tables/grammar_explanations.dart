import 'package:drift/drift.dart';
import 'languages.dart';
import 'registers.dart';

/// Native-to-native grammar explanations keyed by (targetRegisterId, bridgeLanguageCode).
class GrammarExplanations extends Table {
  /// Stable ID or UUID.
  TextColumn get id => text()();

  /// Register whose grammatical rule is being explained.
  TextColumn get targetRegisterId => text().references(Registers, #id)();

  /// Native language in which the explanation is authored (never forced through English).
  TextColumn get bridgeLanguageCode => text().references(Languages, #code)();

  /// Logical rule identifier (e.g., 'wazn_mafal_place', 'lev_bi_present').
  TextColumn get ruleKey => text()();

  /// Localized headline in the bridge language.
  TextColumn get title => text()();

  /// Markdown explanation written for speakers of bridgeLanguageCode.
  TextColumn get bodyMarkdown => text()();

  /// JSON list of paired examples in target register and bridge language.
  TextColumn get examplesJson => text().withDefault(const Constant('[]'))();

  @override
  Set<Column> get primaryKey => {id};
}
