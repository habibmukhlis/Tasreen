// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ArabicRootsTable extends ArabicRoots
    with TableInfo<$ArabicRootsTable, ArabicRoot> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ArabicRootsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _rootLettersMeta =
      const VerificationMeta('rootLetters');
  @override
  late final GeneratedColumn<String> rootLetters = GeneratedColumn<String>(
      'root_letters', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _coreMeaningJsonMeta =
      const VerificationMeta('coreMeaningJson');
  @override
  late final GeneratedColumn<String> coreMeaningJson = GeneratedColumn<String>(
      'core_meaning_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _frequencyRankMeta =
      const VerificationMeta('frequencyRank');
  @override
  late final GeneratedColumn<int> frequencyRank = GeneratedColumn<int>(
      'frequency_rank', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, rootLetters, coreMeaningJson, frequencyRank];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'arabic_roots';
  @override
  VerificationContext validateIntegrity(Insertable<ArabicRoot> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('root_letters')) {
      context.handle(
          _rootLettersMeta,
          rootLetters.isAcceptableOrUnknown(
              data['root_letters']!, _rootLettersMeta));
    } else if (isInserting) {
      context.missing(_rootLettersMeta);
    }
    if (data.containsKey('core_meaning_json')) {
      context.handle(
          _coreMeaningJsonMeta,
          coreMeaningJson.isAcceptableOrUnknown(
              data['core_meaning_json']!, _coreMeaningJsonMeta));
    } else if (isInserting) {
      context.missing(_coreMeaningJsonMeta);
    }
    if (data.containsKey('frequency_rank')) {
      context.handle(
          _frequencyRankMeta,
          frequencyRank.isAcceptableOrUnknown(
              data['frequency_rank']!, _frequencyRankMeta));
    } else if (isInserting) {
      context.missing(_frequencyRankMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ArabicRoot map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ArabicRoot(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      rootLetters: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}root_letters'])!,
      coreMeaningJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}core_meaning_json'])!,
      frequencyRank: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}frequency_rank'])!,
    );
  }

  @override
  $ArabicRootsTable createAlias(String alias) {
    return $ArabicRootsTable(attachedDatabase, alias);
  }
}

class ArabicRoot extends DataClass implements Insertable<ArabicRoot> {
  final String id;
  final String rootLetters;
  final String coreMeaningJson;
  final int frequencyRank;
  const ArabicRoot(
      {required this.id,
      required this.rootLetters,
      required this.coreMeaningJson,
      required this.frequencyRank});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['root_letters'] = Variable<String>(rootLetters);
    map['core_meaning_json'] = Variable<String>(coreMeaningJson);
    map['frequency_rank'] = Variable<int>(frequencyRank);
    return map;
  }

  ArabicRootsCompanion toCompanion(bool nullToAbsent) {
    return ArabicRootsCompanion(
      id: Value(id),
      rootLetters: Value(rootLetters),
      coreMeaningJson: Value(coreMeaningJson),
      frequencyRank: Value(frequencyRank),
    );
  }

  factory ArabicRoot.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ArabicRoot(
      id: serializer.fromJson<String>(json['id']),
      rootLetters: serializer.fromJson<String>(json['rootLetters']),
      coreMeaningJson: serializer.fromJson<String>(json['coreMeaningJson']),
      frequencyRank: serializer.fromJson<int>(json['frequencyRank']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'rootLetters': serializer.toJson<String>(rootLetters),
      'coreMeaningJson': serializer.toJson<String>(coreMeaningJson),
      'frequencyRank': serializer.toJson<int>(frequencyRank),
    };
  }

  ArabicRoot copyWith(
          {String? id,
          String? rootLetters,
          String? coreMeaningJson,
          int? frequencyRank}) =>
      ArabicRoot(
        id: id ?? this.id,
        rootLetters: rootLetters ?? this.rootLetters,
        coreMeaningJson: coreMeaningJson ?? this.coreMeaningJson,
        frequencyRank: frequencyRank ?? this.frequencyRank,
      );
  ArabicRoot copyWithCompanion(ArabicRootsCompanion data) {
    return ArabicRoot(
      id: data.id.present ? data.id.value : this.id,
      rootLetters:
          data.rootLetters.present ? data.rootLetters.value : this.rootLetters,
      coreMeaningJson: data.coreMeaningJson.present
          ? data.coreMeaningJson.value
          : this.coreMeaningJson,
      frequencyRank: data.frequencyRank.present
          ? data.frequencyRank.value
          : this.frequencyRank,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ArabicRoot(')
          ..write('id: $id, ')
          ..write('rootLetters: $rootLetters, ')
          ..write('coreMeaningJson: $coreMeaningJson, ')
          ..write('frequencyRank: $frequencyRank')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, rootLetters, coreMeaningJson, frequencyRank);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ArabicRoot &&
          other.id == this.id &&
          other.rootLetters == this.rootLetters &&
          other.coreMeaningJson == this.coreMeaningJson &&
          other.frequencyRank == this.frequencyRank);
}

class ArabicRootsCompanion extends UpdateCompanion<ArabicRoot> {
  final Value<String> id;
  final Value<String> rootLetters;
  final Value<String> coreMeaningJson;
  final Value<int> frequencyRank;
  final Value<int> rowid;
  const ArabicRootsCompanion({
    this.id = const Value.absent(),
    this.rootLetters = const Value.absent(),
    this.coreMeaningJson = const Value.absent(),
    this.frequencyRank = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ArabicRootsCompanion.insert({
    required String id,
    required String rootLetters,
    required String coreMeaningJson,
    required int frequencyRank,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        rootLetters = Value(rootLetters),
        coreMeaningJson = Value(coreMeaningJson),
        frequencyRank = Value(frequencyRank);
  static Insertable<ArabicRoot> custom({
    Expression<String>? id,
    Expression<String>? rootLetters,
    Expression<String>? coreMeaningJson,
    Expression<int>? frequencyRank,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (rootLetters != null) 'root_letters': rootLetters,
      if (coreMeaningJson != null) 'core_meaning_json': coreMeaningJson,
      if (frequencyRank != null) 'frequency_rank': frequencyRank,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ArabicRootsCompanion copyWith(
      {Value<String>? id,
      Value<String>? rootLetters,
      Value<String>? coreMeaningJson,
      Value<int>? frequencyRank,
      Value<int>? rowid}) {
    return ArabicRootsCompanion(
      id: id ?? this.id,
      rootLetters: rootLetters ?? this.rootLetters,
      coreMeaningJson: coreMeaningJson ?? this.coreMeaningJson,
      frequencyRank: frequencyRank ?? this.frequencyRank,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (rootLetters.present) {
      map['root_letters'] = Variable<String>(rootLetters.value);
    }
    if (coreMeaningJson.present) {
      map['core_meaning_json'] = Variable<String>(coreMeaningJson.value);
    }
    if (frequencyRank.present) {
      map['frequency_rank'] = Variable<int>(frequencyRank.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ArabicRootsCompanion(')
          ..write('id: $id, ')
          ..write('rootLetters: $rootLetters, ')
          ..write('coreMeaningJson: $coreMeaningJson, ')
          ..write('frequencyRank: $frequencyRank, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WaznPatternsTable extends WaznPatterns
    with TableInfo<$WaznPatternsTable, WaznPattern> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WaznPatternsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _patternNameArabicMeta =
      const VerificationMeta('patternNameArabic');
  @override
  late final GeneratedColumn<String> patternNameArabic =
      GeneratedColumn<String>('pattern_name_arabic', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _transliterationMeta =
      const VerificationMeta('transliteration');
  @override
  late final GeneratedColumn<String> transliteration = GeneratedColumn<String>(
      'transliteration', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _patternTypeMeta =
      const VerificationMeta('patternType');
  @override
  late final GeneratedColumn<String> patternType = GeneratedColumn<String>(
      'pattern_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _slotTemplateMeta =
      const VerificationMeta('slotTemplate');
  @override
  late final GeneratedColumn<String> slotTemplate = GeneratedColumn<String>(
      'slot_template', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _semanticFunctionJsonMeta =
      const VerificationMeta('semanticFunctionJson');
  @override
  late final GeneratedColumn<String> semanticFunctionJson =
      GeneratedColumn<String>('semantic_function_json', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        patternNameArabic,
        transliteration,
        patternType,
        slotTemplate,
        semanticFunctionJson
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'wazn_patterns';
  @override
  VerificationContext validateIntegrity(Insertable<WaznPattern> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('pattern_name_arabic')) {
      context.handle(
          _patternNameArabicMeta,
          patternNameArabic.isAcceptableOrUnknown(
              data['pattern_name_arabic']!, _patternNameArabicMeta));
    } else if (isInserting) {
      context.missing(_patternNameArabicMeta);
    }
    if (data.containsKey('transliteration')) {
      context.handle(
          _transliterationMeta,
          transliteration.isAcceptableOrUnknown(
              data['transliteration']!, _transliterationMeta));
    } else if (isInserting) {
      context.missing(_transliterationMeta);
    }
    if (data.containsKey('pattern_type')) {
      context.handle(
          _patternTypeMeta,
          patternType.isAcceptableOrUnknown(
              data['pattern_type']!, _patternTypeMeta));
    } else if (isInserting) {
      context.missing(_patternTypeMeta);
    }
    if (data.containsKey('slot_template')) {
      context.handle(
          _slotTemplateMeta,
          slotTemplate.isAcceptableOrUnknown(
              data['slot_template']!, _slotTemplateMeta));
    } else if (isInserting) {
      context.missing(_slotTemplateMeta);
    }
    if (data.containsKey('semantic_function_json')) {
      context.handle(
          _semanticFunctionJsonMeta,
          semanticFunctionJson.isAcceptableOrUnknown(
              data['semantic_function_json']!, _semanticFunctionJsonMeta));
    } else if (isInserting) {
      context.missing(_semanticFunctionJsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WaznPattern map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WaznPattern(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      patternNameArabic: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}pattern_name_arabic'])!,
      transliteration: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}transliteration'])!,
      patternType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}pattern_type'])!,
      slotTemplate: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}slot_template'])!,
      semanticFunctionJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}semantic_function_json'])!,
    );
  }

  @override
  $WaznPatternsTable createAlias(String alias) {
    return $WaznPatternsTable(attachedDatabase, alias);
  }
}

class WaznPattern extends DataClass implements Insertable<WaznPattern> {
  final String id;
  final String patternNameArabic;
  final String transliteration;
  final String patternType;
  final String slotTemplate;
  final String semanticFunctionJson;
  const WaznPattern(
      {required this.id,
      required this.patternNameArabic,
      required this.transliteration,
      required this.patternType,
      required this.slotTemplate,
      required this.semanticFunctionJson});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['pattern_name_arabic'] = Variable<String>(patternNameArabic);
    map['transliteration'] = Variable<String>(transliteration);
    map['pattern_type'] = Variable<String>(patternType);
    map['slot_template'] = Variable<String>(slotTemplate);
    map['semantic_function_json'] = Variable<String>(semanticFunctionJson);
    return map;
  }

  WaznPatternsCompanion toCompanion(bool nullToAbsent) {
    return WaznPatternsCompanion(
      id: Value(id),
      patternNameArabic: Value(patternNameArabic),
      transliteration: Value(transliteration),
      patternType: Value(patternType),
      slotTemplate: Value(slotTemplate),
      semanticFunctionJson: Value(semanticFunctionJson),
    );
  }

  factory WaznPattern.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WaznPattern(
      id: serializer.fromJson<String>(json['id']),
      patternNameArabic: serializer.fromJson<String>(json['patternNameArabic']),
      transliteration: serializer.fromJson<String>(json['transliteration']),
      patternType: serializer.fromJson<String>(json['patternType']),
      slotTemplate: serializer.fromJson<String>(json['slotTemplate']),
      semanticFunctionJson:
          serializer.fromJson<String>(json['semanticFunctionJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'patternNameArabic': serializer.toJson<String>(patternNameArabic),
      'transliteration': serializer.toJson<String>(transliteration),
      'patternType': serializer.toJson<String>(patternType),
      'slotTemplate': serializer.toJson<String>(slotTemplate),
      'semanticFunctionJson': serializer.toJson<String>(semanticFunctionJson),
    };
  }

  WaznPattern copyWith(
          {String? id,
          String? patternNameArabic,
          String? transliteration,
          String? patternType,
          String? slotTemplate,
          String? semanticFunctionJson}) =>
      WaznPattern(
        id: id ?? this.id,
        patternNameArabic: patternNameArabic ?? this.patternNameArabic,
        transliteration: transliteration ?? this.transliteration,
        patternType: patternType ?? this.patternType,
        slotTemplate: slotTemplate ?? this.slotTemplate,
        semanticFunctionJson: semanticFunctionJson ?? this.semanticFunctionJson,
      );
  WaznPattern copyWithCompanion(WaznPatternsCompanion data) {
    return WaznPattern(
      id: data.id.present ? data.id.value : this.id,
      patternNameArabic: data.patternNameArabic.present
          ? data.patternNameArabic.value
          : this.patternNameArabic,
      transliteration: data.transliteration.present
          ? data.transliteration.value
          : this.transliteration,
      patternType:
          data.patternType.present ? data.patternType.value : this.patternType,
      slotTemplate: data.slotTemplate.present
          ? data.slotTemplate.value
          : this.slotTemplate,
      semanticFunctionJson: data.semanticFunctionJson.present
          ? data.semanticFunctionJson.value
          : this.semanticFunctionJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WaznPattern(')
          ..write('id: $id, ')
          ..write('patternNameArabic: $patternNameArabic, ')
          ..write('transliteration: $transliteration, ')
          ..write('patternType: $patternType, ')
          ..write('slotTemplate: $slotTemplate, ')
          ..write('semanticFunctionJson: $semanticFunctionJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, patternNameArabic, transliteration,
      patternType, slotTemplate, semanticFunctionJson);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WaznPattern &&
          other.id == this.id &&
          other.patternNameArabic == this.patternNameArabic &&
          other.transliteration == this.transliteration &&
          other.patternType == this.patternType &&
          other.slotTemplate == this.slotTemplate &&
          other.semanticFunctionJson == this.semanticFunctionJson);
}

class WaznPatternsCompanion extends UpdateCompanion<WaznPattern> {
  final Value<String> id;
  final Value<String> patternNameArabic;
  final Value<String> transliteration;
  final Value<String> patternType;
  final Value<String> slotTemplate;
  final Value<String> semanticFunctionJson;
  final Value<int> rowid;
  const WaznPatternsCompanion({
    this.id = const Value.absent(),
    this.patternNameArabic = const Value.absent(),
    this.transliteration = const Value.absent(),
    this.patternType = const Value.absent(),
    this.slotTemplate = const Value.absent(),
    this.semanticFunctionJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WaznPatternsCompanion.insert({
    required String id,
    required String patternNameArabic,
    required String transliteration,
    required String patternType,
    required String slotTemplate,
    required String semanticFunctionJson,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        patternNameArabic = Value(patternNameArabic),
        transliteration = Value(transliteration),
        patternType = Value(patternType),
        slotTemplate = Value(slotTemplate),
        semanticFunctionJson = Value(semanticFunctionJson);
  static Insertable<WaznPattern> custom({
    Expression<String>? id,
    Expression<String>? patternNameArabic,
    Expression<String>? transliteration,
    Expression<String>? patternType,
    Expression<String>? slotTemplate,
    Expression<String>? semanticFunctionJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (patternNameArabic != null) 'pattern_name_arabic': patternNameArabic,
      if (transliteration != null) 'transliteration': transliteration,
      if (patternType != null) 'pattern_type': patternType,
      if (slotTemplate != null) 'slot_template': slotTemplate,
      if (semanticFunctionJson != null)
        'semantic_function_json': semanticFunctionJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WaznPatternsCompanion copyWith(
      {Value<String>? id,
      Value<String>? patternNameArabic,
      Value<String>? transliteration,
      Value<String>? patternType,
      Value<String>? slotTemplate,
      Value<String>? semanticFunctionJson,
      Value<int>? rowid}) {
    return WaznPatternsCompanion(
      id: id ?? this.id,
      patternNameArabic: patternNameArabic ?? this.patternNameArabic,
      transliteration: transliteration ?? this.transliteration,
      patternType: patternType ?? this.patternType,
      slotTemplate: slotTemplate ?? this.slotTemplate,
      semanticFunctionJson: semanticFunctionJson ?? this.semanticFunctionJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (patternNameArabic.present) {
      map['pattern_name_arabic'] = Variable<String>(patternNameArabic.value);
    }
    if (transliteration.present) {
      map['transliteration'] = Variable<String>(transliteration.value);
    }
    if (patternType.present) {
      map['pattern_type'] = Variable<String>(patternType.value);
    }
    if (slotTemplate.present) {
      map['slot_template'] = Variable<String>(slotTemplate.value);
    }
    if (semanticFunctionJson.present) {
      map['semantic_function_json'] =
          Variable<String>(semanticFunctionJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WaznPatternsCompanion(')
          ..write('id: $id, ')
          ..write('patternNameArabic: $patternNameArabic, ')
          ..write('transliteration: $transliteration, ')
          ..write('patternType: $patternType, ')
          ..write('slotTemplate: $slotTemplate, ')
          ..write('semanticFunctionJson: $semanticFunctionJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VocabularyItemsTable extends VocabularyItems
    with TableInfo<$VocabularyItemsTable, VocabularyItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VocabularyItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _rootIdMeta = const VerificationMeta('rootId');
  @override
  late final GeneratedColumn<String> rootId = GeneratedColumn<String>(
      'root_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES arabic_roots (id)'));
  static const VerificationMeta _patternIdMeta =
      const VerificationMeta('patternId');
  @override
  late final GeneratedColumn<String> patternId = GeneratedColumn<String>(
      'pattern_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES wazn_patterns (id)'));
  static const VerificationMeta _arabicVocalizedMeta =
      const VerificationMeta('arabicVocalized');
  @override
  late final GeneratedColumn<String> arabicVocalized = GeneratedColumn<String>(
      'arabic_vocalized', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _arabicUnvocalizedMeta =
      const VerificationMeta('arabicUnvocalized');
  @override
  late final GeneratedColumn<String> arabicUnvocalized =
      GeneratedColumn<String>('arabic_unvocalized', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _transliterationMeta =
      const VerificationMeta('transliteration');
  @override
  late final GeneratedColumn<String> transliteration = GeneratedColumn<String>(
      'transliteration', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _translationsJsonMeta =
      const VerificationMeta('translationsJson');
  @override
  late final GeneratedColumn<String> translationsJson = GeneratedColumn<String>(
      'translations_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _cognateFlagsJsonMeta =
      const VerificationMeta('cognateFlagsJson');
  @override
  late final GeneratedColumn<String> cognateFlagsJson = GeneratedColumn<String>(
      'cognate_flags_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _audioAssetPathMeta =
      const VerificationMeta('audioAssetPath');
  @override
  late final GeneratedColumn<String> audioAssetPath = GeneratedColumn<String>(
      'audio_asset_path', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        rootId,
        patternId,
        arabicVocalized,
        arabicUnvocalized,
        transliteration,
        translationsJson,
        cognateFlagsJson,
        audioAssetPath
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vocabulary_items';
  @override
  VerificationContext validateIntegrity(Insertable<VocabularyItem> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('root_id')) {
      context.handle(_rootIdMeta,
          rootId.isAcceptableOrUnknown(data['root_id']!, _rootIdMeta));
    } else if (isInserting) {
      context.missing(_rootIdMeta);
    }
    if (data.containsKey('pattern_id')) {
      context.handle(_patternIdMeta,
          patternId.isAcceptableOrUnknown(data['pattern_id']!, _patternIdMeta));
    }
    if (data.containsKey('arabic_vocalized')) {
      context.handle(
          _arabicVocalizedMeta,
          arabicVocalized.isAcceptableOrUnknown(
              data['arabic_vocalized']!, _arabicVocalizedMeta));
    } else if (isInserting) {
      context.missing(_arabicVocalizedMeta);
    }
    if (data.containsKey('arabic_unvocalized')) {
      context.handle(
          _arabicUnvocalizedMeta,
          arabicUnvocalized.isAcceptableOrUnknown(
              data['arabic_unvocalized']!, _arabicUnvocalizedMeta));
    } else if (isInserting) {
      context.missing(_arabicUnvocalizedMeta);
    }
    if (data.containsKey('transliteration')) {
      context.handle(
          _transliterationMeta,
          transliteration.isAcceptableOrUnknown(
              data['transliteration']!, _transliterationMeta));
    } else if (isInserting) {
      context.missing(_transliterationMeta);
    }
    if (data.containsKey('translations_json')) {
      context.handle(
          _translationsJsonMeta,
          translationsJson.isAcceptableOrUnknown(
              data['translations_json']!, _translationsJsonMeta));
    } else if (isInserting) {
      context.missing(_translationsJsonMeta);
    }
    if (data.containsKey('cognate_flags_json')) {
      context.handle(
          _cognateFlagsJsonMeta,
          cognateFlagsJson.isAcceptableOrUnknown(
              data['cognate_flags_json']!, _cognateFlagsJsonMeta));
    } else if (isInserting) {
      context.missing(_cognateFlagsJsonMeta);
    }
    if (data.containsKey('audio_asset_path')) {
      context.handle(
          _audioAssetPathMeta,
          audioAssetPath.isAcceptableOrUnknown(
              data['audio_asset_path']!, _audioAssetPathMeta));
    } else if (isInserting) {
      context.missing(_audioAssetPathMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VocabularyItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VocabularyItem(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      rootId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}root_id'])!,
      patternId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}pattern_id']),
      arabicVocalized: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}arabic_vocalized'])!,
      arabicUnvocalized: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}arabic_unvocalized'])!,
      transliteration: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}transliteration'])!,
      translationsJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}translations_json'])!,
      cognateFlagsJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}cognate_flags_json'])!,
      audioAssetPath: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}audio_asset_path'])!,
    );
  }

  @override
  $VocabularyItemsTable createAlias(String alias) {
    return $VocabularyItemsTable(attachedDatabase, alias);
  }
}

class VocabularyItem extends DataClass implements Insertable<VocabularyItem> {
  final String id;
  final String rootId;
  final String? patternId;
  final String arabicVocalized;
  final String arabicUnvocalized;
  final String transliteration;
  final String translationsJson;
  final String cognateFlagsJson;
  final String audioAssetPath;
  const VocabularyItem(
      {required this.id,
      required this.rootId,
      this.patternId,
      required this.arabicVocalized,
      required this.arabicUnvocalized,
      required this.transliteration,
      required this.translationsJson,
      required this.cognateFlagsJson,
      required this.audioAssetPath});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['root_id'] = Variable<String>(rootId);
    if (!nullToAbsent || patternId != null) {
      map['pattern_id'] = Variable<String>(patternId);
    }
    map['arabic_vocalized'] = Variable<String>(arabicVocalized);
    map['arabic_unvocalized'] = Variable<String>(arabicUnvocalized);
    map['transliteration'] = Variable<String>(transliteration);
    map['translations_json'] = Variable<String>(translationsJson);
    map['cognate_flags_json'] = Variable<String>(cognateFlagsJson);
    map['audio_asset_path'] = Variable<String>(audioAssetPath);
    return map;
  }

  VocabularyItemsCompanion toCompanion(bool nullToAbsent) {
    return VocabularyItemsCompanion(
      id: Value(id),
      rootId: Value(rootId),
      patternId: patternId == null && nullToAbsent
          ? const Value.absent()
          : Value(patternId),
      arabicVocalized: Value(arabicVocalized),
      arabicUnvocalized: Value(arabicUnvocalized),
      transliteration: Value(transliteration),
      translationsJson: Value(translationsJson),
      cognateFlagsJson: Value(cognateFlagsJson),
      audioAssetPath: Value(audioAssetPath),
    );
  }

  factory VocabularyItem.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VocabularyItem(
      id: serializer.fromJson<String>(json['id']),
      rootId: serializer.fromJson<String>(json['rootId']),
      patternId: serializer.fromJson<String?>(json['patternId']),
      arabicVocalized: serializer.fromJson<String>(json['arabicVocalized']),
      arabicUnvocalized: serializer.fromJson<String>(json['arabicUnvocalized']),
      transliteration: serializer.fromJson<String>(json['transliteration']),
      translationsJson: serializer.fromJson<String>(json['translationsJson']),
      cognateFlagsJson: serializer.fromJson<String>(json['cognateFlagsJson']),
      audioAssetPath: serializer.fromJson<String>(json['audioAssetPath']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'rootId': serializer.toJson<String>(rootId),
      'patternId': serializer.toJson<String?>(patternId),
      'arabicVocalized': serializer.toJson<String>(arabicVocalized),
      'arabicUnvocalized': serializer.toJson<String>(arabicUnvocalized),
      'transliteration': serializer.toJson<String>(transliteration),
      'translationsJson': serializer.toJson<String>(translationsJson),
      'cognateFlagsJson': serializer.toJson<String>(cognateFlagsJson),
      'audioAssetPath': serializer.toJson<String>(audioAssetPath),
    };
  }

  VocabularyItem copyWith(
          {String? id,
          String? rootId,
          Value<String?> patternId = const Value.absent(),
          String? arabicVocalized,
          String? arabicUnvocalized,
          String? transliteration,
          String? translationsJson,
          String? cognateFlagsJson,
          String? audioAssetPath}) =>
      VocabularyItem(
        id: id ?? this.id,
        rootId: rootId ?? this.rootId,
        patternId: patternId.present ? patternId.value : this.patternId,
        arabicVocalized: arabicVocalized ?? this.arabicVocalized,
        arabicUnvocalized: arabicUnvocalized ?? this.arabicUnvocalized,
        transliteration: transliteration ?? this.transliteration,
        translationsJson: translationsJson ?? this.translationsJson,
        cognateFlagsJson: cognateFlagsJson ?? this.cognateFlagsJson,
        audioAssetPath: audioAssetPath ?? this.audioAssetPath,
      );
  VocabularyItem copyWithCompanion(VocabularyItemsCompanion data) {
    return VocabularyItem(
      id: data.id.present ? data.id.value : this.id,
      rootId: data.rootId.present ? data.rootId.value : this.rootId,
      patternId: data.patternId.present ? data.patternId.value : this.patternId,
      arabicVocalized: data.arabicVocalized.present
          ? data.arabicVocalized.value
          : this.arabicVocalized,
      arabicUnvocalized: data.arabicUnvocalized.present
          ? data.arabicUnvocalized.value
          : this.arabicUnvocalized,
      transliteration: data.transliteration.present
          ? data.transliteration.value
          : this.transliteration,
      translationsJson: data.translationsJson.present
          ? data.translationsJson.value
          : this.translationsJson,
      cognateFlagsJson: data.cognateFlagsJson.present
          ? data.cognateFlagsJson.value
          : this.cognateFlagsJson,
      audioAssetPath: data.audioAssetPath.present
          ? data.audioAssetPath.value
          : this.audioAssetPath,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VocabularyItem(')
          ..write('id: $id, ')
          ..write('rootId: $rootId, ')
          ..write('patternId: $patternId, ')
          ..write('arabicVocalized: $arabicVocalized, ')
          ..write('arabicUnvocalized: $arabicUnvocalized, ')
          ..write('transliteration: $transliteration, ')
          ..write('translationsJson: $translationsJson, ')
          ..write('cognateFlagsJson: $cognateFlagsJson, ')
          ..write('audioAssetPath: $audioAssetPath')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      rootId,
      patternId,
      arabicVocalized,
      arabicUnvocalized,
      transliteration,
      translationsJson,
      cognateFlagsJson,
      audioAssetPath);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VocabularyItem &&
          other.id == this.id &&
          other.rootId == this.rootId &&
          other.patternId == this.patternId &&
          other.arabicVocalized == this.arabicVocalized &&
          other.arabicUnvocalized == this.arabicUnvocalized &&
          other.transliteration == this.transliteration &&
          other.translationsJson == this.translationsJson &&
          other.cognateFlagsJson == this.cognateFlagsJson &&
          other.audioAssetPath == this.audioAssetPath);
}

class VocabularyItemsCompanion extends UpdateCompanion<VocabularyItem> {
  final Value<String> id;
  final Value<String> rootId;
  final Value<String?> patternId;
  final Value<String> arabicVocalized;
  final Value<String> arabicUnvocalized;
  final Value<String> transliteration;
  final Value<String> translationsJson;
  final Value<String> cognateFlagsJson;
  final Value<String> audioAssetPath;
  final Value<int> rowid;
  const VocabularyItemsCompanion({
    this.id = const Value.absent(),
    this.rootId = const Value.absent(),
    this.patternId = const Value.absent(),
    this.arabicVocalized = const Value.absent(),
    this.arabicUnvocalized = const Value.absent(),
    this.transliteration = const Value.absent(),
    this.translationsJson = const Value.absent(),
    this.cognateFlagsJson = const Value.absent(),
    this.audioAssetPath = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VocabularyItemsCompanion.insert({
    required String id,
    required String rootId,
    this.patternId = const Value.absent(),
    required String arabicVocalized,
    required String arabicUnvocalized,
    required String transliteration,
    required String translationsJson,
    required String cognateFlagsJson,
    required String audioAssetPath,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        rootId = Value(rootId),
        arabicVocalized = Value(arabicVocalized),
        arabicUnvocalized = Value(arabicUnvocalized),
        transliteration = Value(transliteration),
        translationsJson = Value(translationsJson),
        cognateFlagsJson = Value(cognateFlagsJson),
        audioAssetPath = Value(audioAssetPath);
  static Insertable<VocabularyItem> custom({
    Expression<String>? id,
    Expression<String>? rootId,
    Expression<String>? patternId,
    Expression<String>? arabicVocalized,
    Expression<String>? arabicUnvocalized,
    Expression<String>? transliteration,
    Expression<String>? translationsJson,
    Expression<String>? cognateFlagsJson,
    Expression<String>? audioAssetPath,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (rootId != null) 'root_id': rootId,
      if (patternId != null) 'pattern_id': patternId,
      if (arabicVocalized != null) 'arabic_vocalized': arabicVocalized,
      if (arabicUnvocalized != null) 'arabic_unvocalized': arabicUnvocalized,
      if (transliteration != null) 'transliteration': transliteration,
      if (translationsJson != null) 'translations_json': translationsJson,
      if (cognateFlagsJson != null) 'cognate_flags_json': cognateFlagsJson,
      if (audioAssetPath != null) 'audio_asset_path': audioAssetPath,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VocabularyItemsCompanion copyWith(
      {Value<String>? id,
      Value<String>? rootId,
      Value<String?>? patternId,
      Value<String>? arabicVocalized,
      Value<String>? arabicUnvocalized,
      Value<String>? transliteration,
      Value<String>? translationsJson,
      Value<String>? cognateFlagsJson,
      Value<String>? audioAssetPath,
      Value<int>? rowid}) {
    return VocabularyItemsCompanion(
      id: id ?? this.id,
      rootId: rootId ?? this.rootId,
      patternId: patternId ?? this.patternId,
      arabicVocalized: arabicVocalized ?? this.arabicVocalized,
      arabicUnvocalized: arabicUnvocalized ?? this.arabicUnvocalized,
      transliteration: transliteration ?? this.transliteration,
      translationsJson: translationsJson ?? this.translationsJson,
      cognateFlagsJson: cognateFlagsJson ?? this.cognateFlagsJson,
      audioAssetPath: audioAssetPath ?? this.audioAssetPath,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (rootId.present) {
      map['root_id'] = Variable<String>(rootId.value);
    }
    if (patternId.present) {
      map['pattern_id'] = Variable<String>(patternId.value);
    }
    if (arabicVocalized.present) {
      map['arabic_vocalized'] = Variable<String>(arabicVocalized.value);
    }
    if (arabicUnvocalized.present) {
      map['arabic_unvocalized'] = Variable<String>(arabicUnvocalized.value);
    }
    if (transliteration.present) {
      map['transliteration'] = Variable<String>(transliteration.value);
    }
    if (translationsJson.present) {
      map['translations_json'] = Variable<String>(translationsJson.value);
    }
    if (cognateFlagsJson.present) {
      map['cognate_flags_json'] = Variable<String>(cognateFlagsJson.value);
    }
    if (audioAssetPath.present) {
      map['audio_asset_path'] = Variable<String>(audioAssetPath.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VocabularyItemsCompanion(')
          ..write('id: $id, ')
          ..write('rootId: $rootId, ')
          ..write('patternId: $patternId, ')
          ..write('arabicVocalized: $arabicVocalized, ')
          ..write('arabicUnvocalized: $arabicUnvocalized, ')
          ..write('transliteration: $transliteration, ')
          ..write('translationsJson: $translationsJson, ')
          ..write('cognateFlagsJson: $cognateFlagsJson, ')
          ..write('audioAssetPath: $audioAssetPath, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserFsrsCardsTable extends UserFsrsCards
    with TableInfo<$UserFsrsCardsTable, UserFsrsCard> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserFsrsCardsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _cardIdMeta = const VerificationMeta('cardId');
  @override
  late final GeneratedColumn<String> cardId = GeneratedColumn<String>(
      'card_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
      'item_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES vocabulary_items (id)'));
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<int> state = GeneratedColumn<int>(
      'state', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _difficultyMeta =
      const VerificationMeta('difficulty');
  @override
  late final GeneratedColumn<double> difficulty = GeneratedColumn<double>(
      'difficulty', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(5.0));
  static const VerificationMeta _stabilityMeta =
      const VerificationMeta('stability');
  @override
  late final GeneratedColumn<double> stability = GeneratedColumn<double>(
      'stability', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
  static const VerificationMeta _dueDateMeta =
      const VerificationMeta('dueDate');
  @override
  late final GeneratedColumn<int> dueDate = GeneratedColumn<int>(
      'due_date', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _lastReviewMeta =
      const VerificationMeta('lastReview');
  @override
  late final GeneratedColumn<int> lastReview = GeneratedColumn<int>(
      'last_review', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _repsMeta = const VerificationMeta('reps');
  @override
  late final GeneratedColumn<int> reps = GeneratedColumn<int>(
      'reps', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _lapsesMeta = const VerificationMeta('lapses');
  @override
  late final GeneratedColumn<int> lapses = GeneratedColumn<int>(
      'lapses', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _isSyncedMeta =
      const VerificationMeta('isSynced');
  @override
  late final GeneratedColumn<int> isSynced = GeneratedColumn<int>(
      'is_synced', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  @override
  List<GeneratedColumn> get $columns => [
        cardId,
        itemId,
        state,
        difficulty,
        stability,
        dueDate,
        lastReview,
        reps,
        lapses,
        isSynced
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_fsrs_cards';
  @override
  VerificationContext validateIntegrity(Insertable<UserFsrsCard> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('card_id')) {
      context.handle(_cardIdMeta,
          cardId.isAcceptableOrUnknown(data['card_id']!, _cardIdMeta));
    } else if (isInserting) {
      context.missing(_cardIdMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(_itemIdMeta,
          itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta));
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('state')) {
      context.handle(
          _stateMeta, state.isAcceptableOrUnknown(data['state']!, _stateMeta));
    }
    if (data.containsKey('difficulty')) {
      context.handle(
          _difficultyMeta,
          difficulty.isAcceptableOrUnknown(
              data['difficulty']!, _difficultyMeta));
    }
    if (data.containsKey('stability')) {
      context.handle(_stabilityMeta,
          stability.isAcceptableOrUnknown(data['stability']!, _stabilityMeta));
    }
    if (data.containsKey('due_date')) {
      context.handle(_dueDateMeta,
          dueDate.isAcceptableOrUnknown(data['due_date']!, _dueDateMeta));
    } else if (isInserting) {
      context.missing(_dueDateMeta);
    }
    if (data.containsKey('last_review')) {
      context.handle(
          _lastReviewMeta,
          lastReview.isAcceptableOrUnknown(
              data['last_review']!, _lastReviewMeta));
    }
    if (data.containsKey('reps')) {
      context.handle(
          _repsMeta, reps.isAcceptableOrUnknown(data['reps']!, _repsMeta));
    }
    if (data.containsKey('lapses')) {
      context.handle(_lapsesMeta,
          lapses.isAcceptableOrUnknown(data['lapses']!, _lapsesMeta));
    }
    if (data.containsKey('is_synced')) {
      context.handle(_isSyncedMeta,
          isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {cardId};
  @override
  UserFsrsCard map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserFsrsCard(
      cardId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}card_id'])!,
      itemId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}item_id'])!,
      state: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}state'])!,
      difficulty: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}difficulty'])!,
      stability: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}stability'])!,
      dueDate: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}due_date'])!,
      lastReview: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}last_review']),
      reps: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}reps'])!,
      lapses: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}lapses'])!,
      isSynced: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}is_synced'])!,
    );
  }

  @override
  $UserFsrsCardsTable createAlias(String alias) {
    return $UserFsrsCardsTable(attachedDatabase, alias);
  }
}

class UserFsrsCard extends DataClass implements Insertable<UserFsrsCard> {
  final String cardId;
  final String itemId;
  final int state;
  final double difficulty;
  final double stability;
  final int dueDate;
  final int? lastReview;
  final int reps;
  final int lapses;
  final int isSynced;
  const UserFsrsCard(
      {required this.cardId,
      required this.itemId,
      required this.state,
      required this.difficulty,
      required this.stability,
      required this.dueDate,
      this.lastReview,
      required this.reps,
      required this.lapses,
      required this.isSynced});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['card_id'] = Variable<String>(cardId);
    map['item_id'] = Variable<String>(itemId);
    map['state'] = Variable<int>(state);
    map['difficulty'] = Variable<double>(difficulty);
    map['stability'] = Variable<double>(stability);
    map['due_date'] = Variable<int>(dueDate);
    if (!nullToAbsent || lastReview != null) {
      map['last_review'] = Variable<int>(lastReview);
    }
    map['reps'] = Variable<int>(reps);
    map['lapses'] = Variable<int>(lapses);
    map['is_synced'] = Variable<int>(isSynced);
    return map;
  }

  UserFsrsCardsCompanion toCompanion(bool nullToAbsent) {
    return UserFsrsCardsCompanion(
      cardId: Value(cardId),
      itemId: Value(itemId),
      state: Value(state),
      difficulty: Value(difficulty),
      stability: Value(stability),
      dueDate: Value(dueDate),
      lastReview: lastReview == null && nullToAbsent
          ? const Value.absent()
          : Value(lastReview),
      reps: Value(reps),
      lapses: Value(lapses),
      isSynced: Value(isSynced),
    );
  }

  factory UserFsrsCard.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserFsrsCard(
      cardId: serializer.fromJson<String>(json['cardId']),
      itemId: serializer.fromJson<String>(json['itemId']),
      state: serializer.fromJson<int>(json['state']),
      difficulty: serializer.fromJson<double>(json['difficulty']),
      stability: serializer.fromJson<double>(json['stability']),
      dueDate: serializer.fromJson<int>(json['dueDate']),
      lastReview: serializer.fromJson<int?>(json['lastReview']),
      reps: serializer.fromJson<int>(json['reps']),
      lapses: serializer.fromJson<int>(json['lapses']),
      isSynced: serializer.fromJson<int>(json['isSynced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'cardId': serializer.toJson<String>(cardId),
      'itemId': serializer.toJson<String>(itemId),
      'state': serializer.toJson<int>(state),
      'difficulty': serializer.toJson<double>(difficulty),
      'stability': serializer.toJson<double>(stability),
      'dueDate': serializer.toJson<int>(dueDate),
      'lastReview': serializer.toJson<int?>(lastReview),
      'reps': serializer.toJson<int>(reps),
      'lapses': serializer.toJson<int>(lapses),
      'isSynced': serializer.toJson<int>(isSynced),
    };
  }

  UserFsrsCard copyWith(
          {String? cardId,
          String? itemId,
          int? state,
          double? difficulty,
          double? stability,
          int? dueDate,
          Value<int?> lastReview = const Value.absent(),
          int? reps,
          int? lapses,
          int? isSynced}) =>
      UserFsrsCard(
        cardId: cardId ?? this.cardId,
        itemId: itemId ?? this.itemId,
        state: state ?? this.state,
        difficulty: difficulty ?? this.difficulty,
        stability: stability ?? this.stability,
        dueDate: dueDate ?? this.dueDate,
        lastReview: lastReview.present ? lastReview.value : this.lastReview,
        reps: reps ?? this.reps,
        lapses: lapses ?? this.lapses,
        isSynced: isSynced ?? this.isSynced,
      );
  UserFsrsCard copyWithCompanion(UserFsrsCardsCompanion data) {
    return UserFsrsCard(
      cardId: data.cardId.present ? data.cardId.value : this.cardId,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      state: data.state.present ? data.state.value : this.state,
      difficulty:
          data.difficulty.present ? data.difficulty.value : this.difficulty,
      stability: data.stability.present ? data.stability.value : this.stability,
      dueDate: data.dueDate.present ? data.dueDate.value : this.dueDate,
      lastReview:
          data.lastReview.present ? data.lastReview.value : this.lastReview,
      reps: data.reps.present ? data.reps.value : this.reps,
      lapses: data.lapses.present ? data.lapses.value : this.lapses,
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserFsrsCard(')
          ..write('cardId: $cardId, ')
          ..write('itemId: $itemId, ')
          ..write('state: $state, ')
          ..write('difficulty: $difficulty, ')
          ..write('stability: $stability, ')
          ..write('dueDate: $dueDate, ')
          ..write('lastReview: $lastReview, ')
          ..write('reps: $reps, ')
          ..write('lapses: $lapses, ')
          ..write('isSynced: $isSynced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(cardId, itemId, state, difficulty, stability,
      dueDate, lastReview, reps, lapses, isSynced);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserFsrsCard &&
          other.cardId == this.cardId &&
          other.itemId == this.itemId &&
          other.state == this.state &&
          other.difficulty == this.difficulty &&
          other.stability == this.stability &&
          other.dueDate == this.dueDate &&
          other.lastReview == this.lastReview &&
          other.reps == this.reps &&
          other.lapses == this.lapses &&
          other.isSynced == this.isSynced);
}

class UserFsrsCardsCompanion extends UpdateCompanion<UserFsrsCard> {
  final Value<String> cardId;
  final Value<String> itemId;
  final Value<int> state;
  final Value<double> difficulty;
  final Value<double> stability;
  final Value<int> dueDate;
  final Value<int?> lastReview;
  final Value<int> reps;
  final Value<int> lapses;
  final Value<int> isSynced;
  final Value<int> rowid;
  const UserFsrsCardsCompanion({
    this.cardId = const Value.absent(),
    this.itemId = const Value.absent(),
    this.state = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.stability = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.lastReview = const Value.absent(),
    this.reps = const Value.absent(),
    this.lapses = const Value.absent(),
    this.isSynced = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserFsrsCardsCompanion.insert({
    required String cardId,
    required String itemId,
    this.state = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.stability = const Value.absent(),
    required int dueDate,
    this.lastReview = const Value.absent(),
    this.reps = const Value.absent(),
    this.lapses = const Value.absent(),
    this.isSynced = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : cardId = Value(cardId),
        itemId = Value(itemId),
        dueDate = Value(dueDate);
  static Insertable<UserFsrsCard> custom({
    Expression<String>? cardId,
    Expression<String>? itemId,
    Expression<int>? state,
    Expression<double>? difficulty,
    Expression<double>? stability,
    Expression<int>? dueDate,
    Expression<int>? lastReview,
    Expression<int>? reps,
    Expression<int>? lapses,
    Expression<int>? isSynced,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (cardId != null) 'card_id': cardId,
      if (itemId != null) 'item_id': itemId,
      if (state != null) 'state': state,
      if (difficulty != null) 'difficulty': difficulty,
      if (stability != null) 'stability': stability,
      if (dueDate != null) 'due_date': dueDate,
      if (lastReview != null) 'last_review': lastReview,
      if (reps != null) 'reps': reps,
      if (lapses != null) 'lapses': lapses,
      if (isSynced != null) 'is_synced': isSynced,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserFsrsCardsCompanion copyWith(
      {Value<String>? cardId,
      Value<String>? itemId,
      Value<int>? state,
      Value<double>? difficulty,
      Value<double>? stability,
      Value<int>? dueDate,
      Value<int?>? lastReview,
      Value<int>? reps,
      Value<int>? lapses,
      Value<int>? isSynced,
      Value<int>? rowid}) {
    return UserFsrsCardsCompanion(
      cardId: cardId ?? this.cardId,
      itemId: itemId ?? this.itemId,
      state: state ?? this.state,
      difficulty: difficulty ?? this.difficulty,
      stability: stability ?? this.stability,
      dueDate: dueDate ?? this.dueDate,
      lastReview: lastReview ?? this.lastReview,
      reps: reps ?? this.reps,
      lapses: lapses ?? this.lapses,
      isSynced: isSynced ?? this.isSynced,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (cardId.present) {
      map['card_id'] = Variable<String>(cardId.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (state.present) {
      map['state'] = Variable<int>(state.value);
    }
    if (difficulty.present) {
      map['difficulty'] = Variable<double>(difficulty.value);
    }
    if (stability.present) {
      map['stability'] = Variable<double>(stability.value);
    }
    if (dueDate.present) {
      map['due_date'] = Variable<int>(dueDate.value);
    }
    if (lastReview.present) {
      map['last_review'] = Variable<int>(lastReview.value);
    }
    if (reps.present) {
      map['reps'] = Variable<int>(reps.value);
    }
    if (lapses.present) {
      map['lapses'] = Variable<int>(lapses.value);
    }
    if (isSynced.present) {
      map['is_synced'] = Variable<int>(isSynced.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserFsrsCardsCompanion(')
          ..write('cardId: $cardId, ')
          ..write('itemId: $itemId, ')
          ..write('state: $state, ')
          ..write('difficulty: $difficulty, ')
          ..write('stability: $stability, ')
          ..write('dueDate: $dueDate, ')
          ..write('lastReview: $lastReview, ')
          ..write('reps: $reps, ')
          ..write('lapses: $lapses, ')
          ..write('isSynced: $isSynced, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FsrsReviewLogsTable extends FsrsReviewLogs
    with TableInfo<$FsrsReviewLogsTable, FsrsReviewLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FsrsReviewLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _logIdMeta = const VerificationMeta('logId');
  @override
  late final GeneratedColumn<String> logId = GeneratedColumn<String>(
      'log_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _cardIdMeta = const VerificationMeta('cardId');
  @override
  late final GeneratedColumn<String> cardId = GeneratedColumn<String>(
      'card_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES user_fsrs_cards (card_id)'));
  static const VerificationMeta _ratingMeta = const VerificationMeta('rating');
  @override
  late final GeneratedColumn<int> rating = GeneratedColumn<int>(
      'rating', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _scheduledDaysMeta =
      const VerificationMeta('scheduledDays');
  @override
  late final GeneratedColumn<double> scheduledDays = GeneratedColumn<double>(
      'scheduled_days', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _elapsedDaysMeta =
      const VerificationMeta('elapsedDays');
  @override
  late final GeneratedColumn<double> elapsedDays = GeneratedColumn<double>(
      'elapsed_days', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _reviewTimestampMeta =
      const VerificationMeta('reviewTimestamp');
  @override
  late final GeneratedColumn<int> reviewTimestamp = GeneratedColumn<int>(
      'review_timestamp', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _isSyncedMeta =
      const VerificationMeta('isSynced');
  @override
  late final GeneratedColumn<int> isSynced = GeneratedColumn<int>(
      'is_synced', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  @override
  List<GeneratedColumn> get $columns => [
        logId,
        cardId,
        rating,
        scheduledDays,
        elapsedDays,
        reviewTimestamp,
        isSynced
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fsrs_review_logs';
  @override
  VerificationContext validateIntegrity(Insertable<FsrsReviewLog> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('log_id')) {
      context.handle(
          _logIdMeta, logId.isAcceptableOrUnknown(data['log_id']!, _logIdMeta));
    } else if (isInserting) {
      context.missing(_logIdMeta);
    }
    if (data.containsKey('card_id')) {
      context.handle(_cardIdMeta,
          cardId.isAcceptableOrUnknown(data['card_id']!, _cardIdMeta));
    } else if (isInserting) {
      context.missing(_cardIdMeta);
    }
    if (data.containsKey('rating')) {
      context.handle(_ratingMeta,
          rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta));
    } else if (isInserting) {
      context.missing(_ratingMeta);
    }
    if (data.containsKey('scheduled_days')) {
      context.handle(
          _scheduledDaysMeta,
          scheduledDays.isAcceptableOrUnknown(
              data['scheduled_days']!, _scheduledDaysMeta));
    } else if (isInserting) {
      context.missing(_scheduledDaysMeta);
    }
    if (data.containsKey('elapsed_days')) {
      context.handle(
          _elapsedDaysMeta,
          elapsedDays.isAcceptableOrUnknown(
              data['elapsed_days']!, _elapsedDaysMeta));
    } else if (isInserting) {
      context.missing(_elapsedDaysMeta);
    }
    if (data.containsKey('review_timestamp')) {
      context.handle(
          _reviewTimestampMeta,
          reviewTimestamp.isAcceptableOrUnknown(
              data['review_timestamp']!, _reviewTimestampMeta));
    } else if (isInserting) {
      context.missing(_reviewTimestampMeta);
    }
    if (data.containsKey('is_synced')) {
      context.handle(_isSyncedMeta,
          isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {logId};
  @override
  FsrsReviewLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FsrsReviewLog(
      logId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}log_id'])!,
      cardId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}card_id'])!,
      rating: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}rating'])!,
      scheduledDays: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}scheduled_days'])!,
      elapsedDays: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}elapsed_days'])!,
      reviewTimestamp: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}review_timestamp'])!,
      isSynced: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}is_synced'])!,
    );
  }

  @override
  $FsrsReviewLogsTable createAlias(String alias) {
    return $FsrsReviewLogsTable(attachedDatabase, alias);
  }
}

class FsrsReviewLog extends DataClass implements Insertable<FsrsReviewLog> {
  final String logId;
  final String cardId;
  final int rating;
  final double scheduledDays;
  final double elapsedDays;
  final int reviewTimestamp;
  final int isSynced;
  const FsrsReviewLog(
      {required this.logId,
      required this.cardId,
      required this.rating,
      required this.scheduledDays,
      required this.elapsedDays,
      required this.reviewTimestamp,
      required this.isSynced});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['log_id'] = Variable<String>(logId);
    map['card_id'] = Variable<String>(cardId);
    map['rating'] = Variable<int>(rating);
    map['scheduled_days'] = Variable<double>(scheduledDays);
    map['elapsed_days'] = Variable<double>(elapsedDays);
    map['review_timestamp'] = Variable<int>(reviewTimestamp);
    map['is_synced'] = Variable<int>(isSynced);
    return map;
  }

  FsrsReviewLogsCompanion toCompanion(bool nullToAbsent) {
    return FsrsReviewLogsCompanion(
      logId: Value(logId),
      cardId: Value(cardId),
      rating: Value(rating),
      scheduledDays: Value(scheduledDays),
      elapsedDays: Value(elapsedDays),
      reviewTimestamp: Value(reviewTimestamp),
      isSynced: Value(isSynced),
    );
  }

  factory FsrsReviewLog.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FsrsReviewLog(
      logId: serializer.fromJson<String>(json['logId']),
      cardId: serializer.fromJson<String>(json['cardId']),
      rating: serializer.fromJson<int>(json['rating']),
      scheduledDays: serializer.fromJson<double>(json['scheduledDays']),
      elapsedDays: serializer.fromJson<double>(json['elapsedDays']),
      reviewTimestamp: serializer.fromJson<int>(json['reviewTimestamp']),
      isSynced: serializer.fromJson<int>(json['isSynced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'logId': serializer.toJson<String>(logId),
      'cardId': serializer.toJson<String>(cardId),
      'rating': serializer.toJson<int>(rating),
      'scheduledDays': serializer.toJson<double>(scheduledDays),
      'elapsedDays': serializer.toJson<double>(elapsedDays),
      'reviewTimestamp': serializer.toJson<int>(reviewTimestamp),
      'isSynced': serializer.toJson<int>(isSynced),
    };
  }

  FsrsReviewLog copyWith(
          {String? logId,
          String? cardId,
          int? rating,
          double? scheduledDays,
          double? elapsedDays,
          int? reviewTimestamp,
          int? isSynced}) =>
      FsrsReviewLog(
        logId: logId ?? this.logId,
        cardId: cardId ?? this.cardId,
        rating: rating ?? this.rating,
        scheduledDays: scheduledDays ?? this.scheduledDays,
        elapsedDays: elapsedDays ?? this.elapsedDays,
        reviewTimestamp: reviewTimestamp ?? this.reviewTimestamp,
        isSynced: isSynced ?? this.isSynced,
      );
  FsrsReviewLog copyWithCompanion(FsrsReviewLogsCompanion data) {
    return FsrsReviewLog(
      logId: data.logId.present ? data.logId.value : this.logId,
      cardId: data.cardId.present ? data.cardId.value : this.cardId,
      rating: data.rating.present ? data.rating.value : this.rating,
      scheduledDays: data.scheduledDays.present
          ? data.scheduledDays.value
          : this.scheduledDays,
      elapsedDays:
          data.elapsedDays.present ? data.elapsedDays.value : this.elapsedDays,
      reviewTimestamp: data.reviewTimestamp.present
          ? data.reviewTimestamp.value
          : this.reviewTimestamp,
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FsrsReviewLog(')
          ..write('logId: $logId, ')
          ..write('cardId: $cardId, ')
          ..write('rating: $rating, ')
          ..write('scheduledDays: $scheduledDays, ')
          ..write('elapsedDays: $elapsedDays, ')
          ..write('reviewTimestamp: $reviewTimestamp, ')
          ..write('isSynced: $isSynced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(logId, cardId, rating, scheduledDays,
      elapsedDays, reviewTimestamp, isSynced);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FsrsReviewLog &&
          other.logId == this.logId &&
          other.cardId == this.cardId &&
          other.rating == this.rating &&
          other.scheduledDays == this.scheduledDays &&
          other.elapsedDays == this.elapsedDays &&
          other.reviewTimestamp == this.reviewTimestamp &&
          other.isSynced == this.isSynced);
}

class FsrsReviewLogsCompanion extends UpdateCompanion<FsrsReviewLog> {
  final Value<String> logId;
  final Value<String> cardId;
  final Value<int> rating;
  final Value<double> scheduledDays;
  final Value<double> elapsedDays;
  final Value<int> reviewTimestamp;
  final Value<int> isSynced;
  final Value<int> rowid;
  const FsrsReviewLogsCompanion({
    this.logId = const Value.absent(),
    this.cardId = const Value.absent(),
    this.rating = const Value.absent(),
    this.scheduledDays = const Value.absent(),
    this.elapsedDays = const Value.absent(),
    this.reviewTimestamp = const Value.absent(),
    this.isSynced = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FsrsReviewLogsCompanion.insert({
    required String logId,
    required String cardId,
    required int rating,
    required double scheduledDays,
    required double elapsedDays,
    required int reviewTimestamp,
    this.isSynced = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : logId = Value(logId),
        cardId = Value(cardId),
        rating = Value(rating),
        scheduledDays = Value(scheduledDays),
        elapsedDays = Value(elapsedDays),
        reviewTimestamp = Value(reviewTimestamp);
  static Insertable<FsrsReviewLog> custom({
    Expression<String>? logId,
    Expression<String>? cardId,
    Expression<int>? rating,
    Expression<double>? scheduledDays,
    Expression<double>? elapsedDays,
    Expression<int>? reviewTimestamp,
    Expression<int>? isSynced,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (logId != null) 'log_id': logId,
      if (cardId != null) 'card_id': cardId,
      if (rating != null) 'rating': rating,
      if (scheduledDays != null) 'scheduled_days': scheduledDays,
      if (elapsedDays != null) 'elapsed_days': elapsedDays,
      if (reviewTimestamp != null) 'review_timestamp': reviewTimestamp,
      if (isSynced != null) 'is_synced': isSynced,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FsrsReviewLogsCompanion copyWith(
      {Value<String>? logId,
      Value<String>? cardId,
      Value<int>? rating,
      Value<double>? scheduledDays,
      Value<double>? elapsedDays,
      Value<int>? reviewTimestamp,
      Value<int>? isSynced,
      Value<int>? rowid}) {
    return FsrsReviewLogsCompanion(
      logId: logId ?? this.logId,
      cardId: cardId ?? this.cardId,
      rating: rating ?? this.rating,
      scheduledDays: scheduledDays ?? this.scheduledDays,
      elapsedDays: elapsedDays ?? this.elapsedDays,
      reviewTimestamp: reviewTimestamp ?? this.reviewTimestamp,
      isSynced: isSynced ?? this.isSynced,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (logId.present) {
      map['log_id'] = Variable<String>(logId.value);
    }
    if (cardId.present) {
      map['card_id'] = Variable<String>(cardId.value);
    }
    if (rating.present) {
      map['rating'] = Variable<int>(rating.value);
    }
    if (scheduledDays.present) {
      map['scheduled_days'] = Variable<double>(scheduledDays.value);
    }
    if (elapsedDays.present) {
      map['elapsed_days'] = Variable<double>(elapsedDays.value);
    }
    if (reviewTimestamp.present) {
      map['review_timestamp'] = Variable<int>(reviewTimestamp.value);
    }
    if (isSynced.present) {
      map['is_synced'] = Variable<int>(isSynced.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FsrsReviewLogsCompanion(')
          ..write('logId: $logId, ')
          ..write('cardId: $cardId, ')
          ..write('rating: $rating, ')
          ..write('scheduledDays: $scheduledDays, ')
          ..write('elapsedDays: $elapsedDays, ')
          ..write('reviewTimestamp: $reviewTimestamp, ')
          ..write('isSynced: $isSynced, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $KalaamStoriesTable extends KalaamStories
    with TableInfo<$KalaamStoriesTable, KalaamStory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $KalaamStoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleJsonMeta =
      const VerificationMeta('titleJson');
  @override
  late final GeneratedColumn<String> titleJson = GeneratedColumn<String>(
      'title_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _difficultyLevelMeta =
      const VerificationMeta('difficultyLevel');
  @override
  late final GeneratedColumn<int> difficultyLevel = GeneratedColumn<int>(
      'difficulty_level', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _contentTokensJsonMeta =
      const VerificationMeta('contentTokensJson');
  @override
  late final GeneratedColumn<String> contentTokensJson =
      GeneratedColumn<String>('content_tokens_json', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, titleJson, difficultyLevel, contentTokensJson];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'kalaam_stories';
  @override
  VerificationContext validateIntegrity(Insertable<KalaamStory> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title_json')) {
      context.handle(_titleJsonMeta,
          titleJson.isAcceptableOrUnknown(data['title_json']!, _titleJsonMeta));
    } else if (isInserting) {
      context.missing(_titleJsonMeta);
    }
    if (data.containsKey('difficulty_level')) {
      context.handle(
          _difficultyLevelMeta,
          difficultyLevel.isAcceptableOrUnknown(
              data['difficulty_level']!, _difficultyLevelMeta));
    } else if (isInserting) {
      context.missing(_difficultyLevelMeta);
    }
    if (data.containsKey('content_tokens_json')) {
      context.handle(
          _contentTokensJsonMeta,
          contentTokensJson.isAcceptableOrUnknown(
              data['content_tokens_json']!, _contentTokensJsonMeta));
    } else if (isInserting) {
      context.missing(_contentTokensJsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  KalaamStory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KalaamStory(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      titleJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title_json'])!,
      difficultyLevel: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}difficulty_level'])!,
      contentTokensJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}content_tokens_json'])!,
    );
  }

  @override
  $KalaamStoriesTable createAlias(String alias) {
    return $KalaamStoriesTable(attachedDatabase, alias);
  }
}

class KalaamStory extends DataClass implements Insertable<KalaamStory> {
  final String id;
  final String titleJson;
  final int difficultyLevel;
  final String contentTokensJson;
  const KalaamStory(
      {required this.id,
      required this.titleJson,
      required this.difficultyLevel,
      required this.contentTokensJson});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title_json'] = Variable<String>(titleJson);
    map['difficulty_level'] = Variable<int>(difficultyLevel);
    map['content_tokens_json'] = Variable<String>(contentTokensJson);
    return map;
  }

  KalaamStoriesCompanion toCompanion(bool nullToAbsent) {
    return KalaamStoriesCompanion(
      id: Value(id),
      titleJson: Value(titleJson),
      difficultyLevel: Value(difficultyLevel),
      contentTokensJson: Value(contentTokensJson),
    );
  }

  factory KalaamStory.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KalaamStory(
      id: serializer.fromJson<String>(json['id']),
      titleJson: serializer.fromJson<String>(json['titleJson']),
      difficultyLevel: serializer.fromJson<int>(json['difficultyLevel']),
      contentTokensJson: serializer.fromJson<String>(json['contentTokensJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'titleJson': serializer.toJson<String>(titleJson),
      'difficultyLevel': serializer.toJson<int>(difficultyLevel),
      'contentTokensJson': serializer.toJson<String>(contentTokensJson),
    };
  }

  KalaamStory copyWith(
          {String? id,
          String? titleJson,
          int? difficultyLevel,
          String? contentTokensJson}) =>
      KalaamStory(
        id: id ?? this.id,
        titleJson: titleJson ?? this.titleJson,
        difficultyLevel: difficultyLevel ?? this.difficultyLevel,
        contentTokensJson: contentTokensJson ?? this.contentTokensJson,
      );
  KalaamStory copyWithCompanion(KalaamStoriesCompanion data) {
    return KalaamStory(
      id: data.id.present ? data.id.value : this.id,
      titleJson: data.titleJson.present ? data.titleJson.value : this.titleJson,
      difficultyLevel: data.difficultyLevel.present
          ? data.difficultyLevel.value
          : this.difficultyLevel,
      contentTokensJson: data.contentTokensJson.present
          ? data.contentTokensJson.value
          : this.contentTokensJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('KalaamStory(')
          ..write('id: $id, ')
          ..write('titleJson: $titleJson, ')
          ..write('difficultyLevel: $difficultyLevel, ')
          ..write('contentTokensJson: $contentTokensJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, titleJson, difficultyLevel, contentTokensJson);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KalaamStory &&
          other.id == this.id &&
          other.titleJson == this.titleJson &&
          other.difficultyLevel == this.difficultyLevel &&
          other.contentTokensJson == this.contentTokensJson);
}

class KalaamStoriesCompanion extends UpdateCompanion<KalaamStory> {
  final Value<String> id;
  final Value<String> titleJson;
  final Value<int> difficultyLevel;
  final Value<String> contentTokensJson;
  final Value<int> rowid;
  const KalaamStoriesCompanion({
    this.id = const Value.absent(),
    this.titleJson = const Value.absent(),
    this.difficultyLevel = const Value.absent(),
    this.contentTokensJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  KalaamStoriesCompanion.insert({
    required String id,
    required String titleJson,
    required int difficultyLevel,
    required String contentTokensJson,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        titleJson = Value(titleJson),
        difficultyLevel = Value(difficultyLevel),
        contentTokensJson = Value(contentTokensJson);
  static Insertable<KalaamStory> custom({
    Expression<String>? id,
    Expression<String>? titleJson,
    Expression<int>? difficultyLevel,
    Expression<String>? contentTokensJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (titleJson != null) 'title_json': titleJson,
      if (difficultyLevel != null) 'difficulty_level': difficultyLevel,
      if (contentTokensJson != null) 'content_tokens_json': contentTokensJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  KalaamStoriesCompanion copyWith(
      {Value<String>? id,
      Value<String>? titleJson,
      Value<int>? difficultyLevel,
      Value<String>? contentTokensJson,
      Value<int>? rowid}) {
    return KalaamStoriesCompanion(
      id: id ?? this.id,
      titleJson: titleJson ?? this.titleJson,
      difficultyLevel: difficultyLevel ?? this.difficultyLevel,
      contentTokensJson: contentTokensJson ?? this.contentTokensJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (titleJson.present) {
      map['title_json'] = Variable<String>(titleJson.value);
    }
    if (difficultyLevel.present) {
      map['difficulty_level'] = Variable<int>(difficultyLevel.value);
    }
    if (contentTokensJson.present) {
      map['content_tokens_json'] = Variable<String>(contentTokensJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KalaamStoriesCompanion(')
          ..write('id: $id, ')
          ..write('titleJson: $titleJson, ')
          ..write('difficultyLevel: $difficultyLevel, ')
          ..write('contentTokensJson: $contentTokensJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OfflineAudioQueueTable extends OfflineAudioQueue
    with TableInfo<$OfflineAudioQueueTable, OfflineAudioQueueData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OfflineAudioQueueTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _queueIdMeta =
      const VerificationMeta('queueId');
  @override
  late final GeneratedColumn<String> queueId = GeneratedColumn<String>(
      'queue_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _targetPhraseArabicMeta =
      const VerificationMeta('targetPhraseArabic');
  @override
  late final GeneratedColumn<String> targetPhraseArabic =
      GeneratedColumn<String>('target_phrase_arabic', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _userAudioFilePathMeta =
      const VerificationMeta('userAudioFilePath');
  @override
  late final GeneratedColumn<String> userAudioFilePath =
      GeneratedColumn<String>('user_audio_file_path', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _recordedAtMeta =
      const VerificationMeta('recordedAt');
  @override
  late final GeneratedColumn<int> recordedAt = GeneratedColumn<int>(
      'recorded_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _targetLanguageMeta =
      const VerificationMeta('targetLanguage');
  @override
  late final GeneratedColumn<String> targetLanguage = GeneratedColumn<String>(
      'target_language', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pending'));
  @override
  List<GeneratedColumn> get $columns => [
        queueId,
        targetPhraseArabic,
        userAudioFilePath,
        recordedAt,
        targetLanguage,
        status
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'offline_audio_queue';
  @override
  VerificationContext validateIntegrity(
      Insertable<OfflineAudioQueueData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('queue_id')) {
      context.handle(_queueIdMeta,
          queueId.isAcceptableOrUnknown(data['queue_id']!, _queueIdMeta));
    } else if (isInserting) {
      context.missing(_queueIdMeta);
    }
    if (data.containsKey('target_phrase_arabic')) {
      context.handle(
          _targetPhraseArabicMeta,
          targetPhraseArabic.isAcceptableOrUnknown(
              data['target_phrase_arabic']!, _targetPhraseArabicMeta));
    } else if (isInserting) {
      context.missing(_targetPhraseArabicMeta);
    }
    if (data.containsKey('user_audio_file_path')) {
      context.handle(
          _userAudioFilePathMeta,
          userAudioFilePath.isAcceptableOrUnknown(
              data['user_audio_file_path']!, _userAudioFilePathMeta));
    } else if (isInserting) {
      context.missing(_userAudioFilePathMeta);
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
          _recordedAtMeta,
          recordedAt.isAcceptableOrUnknown(
              data['recorded_at']!, _recordedAtMeta));
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
    }
    if (data.containsKey('target_language')) {
      context.handle(
          _targetLanguageMeta,
          targetLanguage.isAcceptableOrUnknown(
              data['target_language']!, _targetLanguageMeta));
    } else if (isInserting) {
      context.missing(_targetLanguageMeta);
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {queueId};
  @override
  OfflineAudioQueueData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OfflineAudioQueueData(
      queueId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}queue_id'])!,
      targetPhraseArabic: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}target_phrase_arabic'])!,
      userAudioFilePath: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}user_audio_file_path'])!,
      recordedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}recorded_at'])!,
      targetLanguage: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}target_language'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
    );
  }

  @override
  $OfflineAudioQueueTable createAlias(String alias) {
    return $OfflineAudioQueueTable(attachedDatabase, alias);
  }
}

class OfflineAudioQueueData extends DataClass
    implements Insertable<OfflineAudioQueueData> {
  final String queueId;
  final String targetPhraseArabic;
  final String userAudioFilePath;
  final int recordedAt;
  final String targetLanguage;
  final String status;
  const OfflineAudioQueueData(
      {required this.queueId,
      required this.targetPhraseArabic,
      required this.userAudioFilePath,
      required this.recordedAt,
      required this.targetLanguage,
      required this.status});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['queue_id'] = Variable<String>(queueId);
    map['target_phrase_arabic'] = Variable<String>(targetPhraseArabic);
    map['user_audio_file_path'] = Variable<String>(userAudioFilePath);
    map['recorded_at'] = Variable<int>(recordedAt);
    map['target_language'] = Variable<String>(targetLanguage);
    map['status'] = Variable<String>(status);
    return map;
  }

  OfflineAudioQueueCompanion toCompanion(bool nullToAbsent) {
    return OfflineAudioQueueCompanion(
      queueId: Value(queueId),
      targetPhraseArabic: Value(targetPhraseArabic),
      userAudioFilePath: Value(userAudioFilePath),
      recordedAt: Value(recordedAt),
      targetLanguage: Value(targetLanguage),
      status: Value(status),
    );
  }

  factory OfflineAudioQueueData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OfflineAudioQueueData(
      queueId: serializer.fromJson<String>(json['queueId']),
      targetPhraseArabic:
          serializer.fromJson<String>(json['targetPhraseArabic']),
      userAudioFilePath: serializer.fromJson<String>(json['userAudioFilePath']),
      recordedAt: serializer.fromJson<int>(json['recordedAt']),
      targetLanguage: serializer.fromJson<String>(json['targetLanguage']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'queueId': serializer.toJson<String>(queueId),
      'targetPhraseArabic': serializer.toJson<String>(targetPhraseArabic),
      'userAudioFilePath': serializer.toJson<String>(userAudioFilePath),
      'recordedAt': serializer.toJson<int>(recordedAt),
      'targetLanguage': serializer.toJson<String>(targetLanguage),
      'status': serializer.toJson<String>(status),
    };
  }

  OfflineAudioQueueData copyWith(
          {String? queueId,
          String? targetPhraseArabic,
          String? userAudioFilePath,
          int? recordedAt,
          String? targetLanguage,
          String? status}) =>
      OfflineAudioQueueData(
        queueId: queueId ?? this.queueId,
        targetPhraseArabic: targetPhraseArabic ?? this.targetPhraseArabic,
        userAudioFilePath: userAudioFilePath ?? this.userAudioFilePath,
        recordedAt: recordedAt ?? this.recordedAt,
        targetLanguage: targetLanguage ?? this.targetLanguage,
        status: status ?? this.status,
      );
  OfflineAudioQueueData copyWithCompanion(OfflineAudioQueueCompanion data) {
    return OfflineAudioQueueData(
      queueId: data.queueId.present ? data.queueId.value : this.queueId,
      targetPhraseArabic: data.targetPhraseArabic.present
          ? data.targetPhraseArabic.value
          : this.targetPhraseArabic,
      userAudioFilePath: data.userAudioFilePath.present
          ? data.userAudioFilePath.value
          : this.userAudioFilePath,
      recordedAt:
          data.recordedAt.present ? data.recordedAt.value : this.recordedAt,
      targetLanguage: data.targetLanguage.present
          ? data.targetLanguage.value
          : this.targetLanguage,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OfflineAudioQueueData(')
          ..write('queueId: $queueId, ')
          ..write('targetPhraseArabic: $targetPhraseArabic, ')
          ..write('userAudioFilePath: $userAudioFilePath, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('targetLanguage: $targetLanguage, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(queueId, targetPhraseArabic,
      userAudioFilePath, recordedAt, targetLanguage, status);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OfflineAudioQueueData &&
          other.queueId == this.queueId &&
          other.targetPhraseArabic == this.targetPhraseArabic &&
          other.userAudioFilePath == this.userAudioFilePath &&
          other.recordedAt == this.recordedAt &&
          other.targetLanguage == this.targetLanguage &&
          other.status == this.status);
}

class OfflineAudioQueueCompanion
    extends UpdateCompanion<OfflineAudioQueueData> {
  final Value<String> queueId;
  final Value<String> targetPhraseArabic;
  final Value<String> userAudioFilePath;
  final Value<int> recordedAt;
  final Value<String> targetLanguage;
  final Value<String> status;
  final Value<int> rowid;
  const OfflineAudioQueueCompanion({
    this.queueId = const Value.absent(),
    this.targetPhraseArabic = const Value.absent(),
    this.userAudioFilePath = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.targetLanguage = const Value.absent(),
    this.status = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OfflineAudioQueueCompanion.insert({
    required String queueId,
    required String targetPhraseArabic,
    required String userAudioFilePath,
    required int recordedAt,
    required String targetLanguage,
    this.status = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : queueId = Value(queueId),
        targetPhraseArabic = Value(targetPhraseArabic),
        userAudioFilePath = Value(userAudioFilePath),
        recordedAt = Value(recordedAt),
        targetLanguage = Value(targetLanguage);
  static Insertable<OfflineAudioQueueData> custom({
    Expression<String>? queueId,
    Expression<String>? targetPhraseArabic,
    Expression<String>? userAudioFilePath,
    Expression<int>? recordedAt,
    Expression<String>? targetLanguage,
    Expression<String>? status,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (queueId != null) 'queue_id': queueId,
      if (targetPhraseArabic != null)
        'target_phrase_arabic': targetPhraseArabic,
      if (userAudioFilePath != null) 'user_audio_file_path': userAudioFilePath,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (targetLanguage != null) 'target_language': targetLanguage,
      if (status != null) 'status': status,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OfflineAudioQueueCompanion copyWith(
      {Value<String>? queueId,
      Value<String>? targetPhraseArabic,
      Value<String>? userAudioFilePath,
      Value<int>? recordedAt,
      Value<String>? targetLanguage,
      Value<String>? status,
      Value<int>? rowid}) {
    return OfflineAudioQueueCompanion(
      queueId: queueId ?? this.queueId,
      targetPhraseArabic: targetPhraseArabic ?? this.targetPhraseArabic,
      userAudioFilePath: userAudioFilePath ?? this.userAudioFilePath,
      recordedAt: recordedAt ?? this.recordedAt,
      targetLanguage: targetLanguage ?? this.targetLanguage,
      status: status ?? this.status,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (queueId.present) {
      map['queue_id'] = Variable<String>(queueId.value);
    }
    if (targetPhraseArabic.present) {
      map['target_phrase_arabic'] = Variable<String>(targetPhraseArabic.value);
    }
    if (userAudioFilePath.present) {
      map['user_audio_file_path'] = Variable<String>(userAudioFilePath.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<int>(recordedAt.value);
    }
    if (targetLanguage.present) {
      map['target_language'] = Variable<String>(targetLanguage.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OfflineAudioQueueCompanion(')
          ..write('queueId: $queueId, ')
          ..write('targetPhraseArabic: $targetPhraseArabic, ')
          ..write('userAudioFilePath: $userAudioFilePath, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('targetLanguage: $targetLanguage, ')
          ..write('status: $status, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserProgressTable extends UserProgress
    with TableInfo<$UserProgressTable, UserProgressData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserProgressTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
      'user_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _selectedBridgeLanguageMeta =
      const VerificationMeta('selectedBridgeLanguage');
  @override
  late final GeneratedColumn<String> selectedBridgeLanguage =
      GeneratedColumn<String>('selected_bridge_language', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _dailyStreakMeta =
      const VerificationMeta('dailyStreak');
  @override
  late final GeneratedColumn<int> dailyStreak = GeneratedColumn<int>(
      'daily_streak', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _lastActiveDateMeta =
      const VerificationMeta('lastActiveDate');
  @override
  late final GeneratedColumn<String> lastActiveDate = GeneratedColumn<String>(
      'last_active_date', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _streakFreezeCountMeta =
      const VerificationMeta('streakFreezeCount');
  @override
  late final GeneratedColumn<int> streakFreezeCount = GeneratedColumn<int>(
      'streak_freeze_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(2));
  static const VerificationMeta _totalXpMeta =
      const VerificationMeta('totalXp');
  @override
  late final GeneratedColumn<int> totalXp = GeneratedColumn<int>(
      'total_xp', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _scriptProficiencyLevelMeta =
      const VerificationMeta('scriptProficiencyLevel');
  @override
  late final GeneratedColumn<int> scriptProficiencyLevel = GeneratedColumn<int>(
      'script_proficiency_level', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  @override
  List<GeneratedColumn> get $columns => [
        userId,
        selectedBridgeLanguage,
        dailyStreak,
        lastActiveDate,
        streakFreezeCount,
        totalXp,
        scriptProficiencyLevel
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_progress';
  @override
  VerificationContext validateIntegrity(Insertable<UserProgressData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta,
          userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('selected_bridge_language')) {
      context.handle(
          _selectedBridgeLanguageMeta,
          selectedBridgeLanguage.isAcceptableOrUnknown(
              data['selected_bridge_language']!, _selectedBridgeLanguageMeta));
    } else if (isInserting) {
      context.missing(_selectedBridgeLanguageMeta);
    }
    if (data.containsKey('daily_streak')) {
      context.handle(
          _dailyStreakMeta,
          dailyStreak.isAcceptableOrUnknown(
              data['daily_streak']!, _dailyStreakMeta));
    }
    if (data.containsKey('last_active_date')) {
      context.handle(
          _lastActiveDateMeta,
          lastActiveDate.isAcceptableOrUnknown(
              data['last_active_date']!, _lastActiveDateMeta));
    } else if (isInserting) {
      context.missing(_lastActiveDateMeta);
    }
    if (data.containsKey('streak_freeze_count')) {
      context.handle(
          _streakFreezeCountMeta,
          streakFreezeCount.isAcceptableOrUnknown(
              data['streak_freeze_count']!, _streakFreezeCountMeta));
    }
    if (data.containsKey('total_xp')) {
      context.handle(_totalXpMeta,
          totalXp.isAcceptableOrUnknown(data['total_xp']!, _totalXpMeta));
    }
    if (data.containsKey('script_proficiency_level')) {
      context.handle(
          _scriptProficiencyLevelMeta,
          scriptProficiencyLevel.isAcceptableOrUnknown(
              data['script_proficiency_level']!, _scriptProficiencyLevelMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {userId};
  @override
  UserProgressData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserProgressData(
      userId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user_id'])!,
      selectedBridgeLanguage: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}selected_bridge_language'])!,
      dailyStreak: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}daily_streak'])!,
      lastActiveDate: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}last_active_date'])!,
      streakFreezeCount: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}streak_freeze_count'])!,
      totalXp: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}total_xp'])!,
      scriptProficiencyLevel: attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}script_proficiency_level'])!,
    );
  }

  @override
  $UserProgressTable createAlias(String alias) {
    return $UserProgressTable(attachedDatabase, alias);
  }
}

class UserProgressData extends DataClass
    implements Insertable<UserProgressData> {
  final String userId;
  final String selectedBridgeLanguage;
  final int dailyStreak;
  final String lastActiveDate;
  final int streakFreezeCount;
  final int totalXp;
  final int scriptProficiencyLevel;
  const UserProgressData(
      {required this.userId,
      required this.selectedBridgeLanguage,
      required this.dailyStreak,
      required this.lastActiveDate,
      required this.streakFreezeCount,
      required this.totalXp,
      required this.scriptProficiencyLevel});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['user_id'] = Variable<String>(userId);
    map['selected_bridge_language'] = Variable<String>(selectedBridgeLanguage);
    map['daily_streak'] = Variable<int>(dailyStreak);
    map['last_active_date'] = Variable<String>(lastActiveDate);
    map['streak_freeze_count'] = Variable<int>(streakFreezeCount);
    map['total_xp'] = Variable<int>(totalXp);
    map['script_proficiency_level'] = Variable<int>(scriptProficiencyLevel);
    return map;
  }

  UserProgressCompanion toCompanion(bool nullToAbsent) {
    return UserProgressCompanion(
      userId: Value(userId),
      selectedBridgeLanguage: Value(selectedBridgeLanguage),
      dailyStreak: Value(dailyStreak),
      lastActiveDate: Value(lastActiveDate),
      streakFreezeCount: Value(streakFreezeCount),
      totalXp: Value(totalXp),
      scriptProficiencyLevel: Value(scriptProficiencyLevel),
    );
  }

  factory UserProgressData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserProgressData(
      userId: serializer.fromJson<String>(json['userId']),
      selectedBridgeLanguage:
          serializer.fromJson<String>(json['selectedBridgeLanguage']),
      dailyStreak: serializer.fromJson<int>(json['dailyStreak']),
      lastActiveDate: serializer.fromJson<String>(json['lastActiveDate']),
      streakFreezeCount: serializer.fromJson<int>(json['streakFreezeCount']),
      totalXp: serializer.fromJson<int>(json['totalXp']),
      scriptProficiencyLevel:
          serializer.fromJson<int>(json['scriptProficiencyLevel']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'userId': serializer.toJson<String>(userId),
      'selectedBridgeLanguage':
          serializer.toJson<String>(selectedBridgeLanguage),
      'dailyStreak': serializer.toJson<int>(dailyStreak),
      'lastActiveDate': serializer.toJson<String>(lastActiveDate),
      'streakFreezeCount': serializer.toJson<int>(streakFreezeCount),
      'totalXp': serializer.toJson<int>(totalXp),
      'scriptProficiencyLevel': serializer.toJson<int>(scriptProficiencyLevel),
    };
  }

  UserProgressData copyWith(
          {String? userId,
          String? selectedBridgeLanguage,
          int? dailyStreak,
          String? lastActiveDate,
          int? streakFreezeCount,
          int? totalXp,
          int? scriptProficiencyLevel}) =>
      UserProgressData(
        userId: userId ?? this.userId,
        selectedBridgeLanguage:
            selectedBridgeLanguage ?? this.selectedBridgeLanguage,
        dailyStreak: dailyStreak ?? this.dailyStreak,
        lastActiveDate: lastActiveDate ?? this.lastActiveDate,
        streakFreezeCount: streakFreezeCount ?? this.streakFreezeCount,
        totalXp: totalXp ?? this.totalXp,
        scriptProficiencyLevel:
            scriptProficiencyLevel ?? this.scriptProficiencyLevel,
      );
  UserProgressData copyWithCompanion(UserProgressCompanion data) {
    return UserProgressData(
      userId: data.userId.present ? data.userId.value : this.userId,
      selectedBridgeLanguage: data.selectedBridgeLanguage.present
          ? data.selectedBridgeLanguage.value
          : this.selectedBridgeLanguage,
      dailyStreak:
          data.dailyStreak.present ? data.dailyStreak.value : this.dailyStreak,
      lastActiveDate: data.lastActiveDate.present
          ? data.lastActiveDate.value
          : this.lastActiveDate,
      streakFreezeCount: data.streakFreezeCount.present
          ? data.streakFreezeCount.value
          : this.streakFreezeCount,
      totalXp: data.totalXp.present ? data.totalXp.value : this.totalXp,
      scriptProficiencyLevel: data.scriptProficiencyLevel.present
          ? data.scriptProficiencyLevel.value
          : this.scriptProficiencyLevel,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserProgressData(')
          ..write('userId: $userId, ')
          ..write('selectedBridgeLanguage: $selectedBridgeLanguage, ')
          ..write('dailyStreak: $dailyStreak, ')
          ..write('lastActiveDate: $lastActiveDate, ')
          ..write('streakFreezeCount: $streakFreezeCount, ')
          ..write('totalXp: $totalXp, ')
          ..write('scriptProficiencyLevel: $scriptProficiencyLevel')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(userId, selectedBridgeLanguage, dailyStreak,
      lastActiveDate, streakFreezeCount, totalXp, scriptProficiencyLevel);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserProgressData &&
          other.userId == this.userId &&
          other.selectedBridgeLanguage == this.selectedBridgeLanguage &&
          other.dailyStreak == this.dailyStreak &&
          other.lastActiveDate == this.lastActiveDate &&
          other.streakFreezeCount == this.streakFreezeCount &&
          other.totalXp == this.totalXp &&
          other.scriptProficiencyLevel == this.scriptProficiencyLevel);
}

class UserProgressCompanion extends UpdateCompanion<UserProgressData> {
  final Value<String> userId;
  final Value<String> selectedBridgeLanguage;
  final Value<int> dailyStreak;
  final Value<String> lastActiveDate;
  final Value<int> streakFreezeCount;
  final Value<int> totalXp;
  final Value<int> scriptProficiencyLevel;
  final Value<int> rowid;
  const UserProgressCompanion({
    this.userId = const Value.absent(),
    this.selectedBridgeLanguage = const Value.absent(),
    this.dailyStreak = const Value.absent(),
    this.lastActiveDate = const Value.absent(),
    this.streakFreezeCount = const Value.absent(),
    this.totalXp = const Value.absent(),
    this.scriptProficiencyLevel = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserProgressCompanion.insert({
    required String userId,
    required String selectedBridgeLanguage,
    this.dailyStreak = const Value.absent(),
    required String lastActiveDate,
    this.streakFreezeCount = const Value.absent(),
    this.totalXp = const Value.absent(),
    this.scriptProficiencyLevel = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : userId = Value(userId),
        selectedBridgeLanguage = Value(selectedBridgeLanguage),
        lastActiveDate = Value(lastActiveDate);
  static Insertable<UserProgressData> custom({
    Expression<String>? userId,
    Expression<String>? selectedBridgeLanguage,
    Expression<int>? dailyStreak,
    Expression<String>? lastActiveDate,
    Expression<int>? streakFreezeCount,
    Expression<int>? totalXp,
    Expression<int>? scriptProficiencyLevel,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (userId != null) 'user_id': userId,
      if (selectedBridgeLanguage != null)
        'selected_bridge_language': selectedBridgeLanguage,
      if (dailyStreak != null) 'daily_streak': dailyStreak,
      if (lastActiveDate != null) 'last_active_date': lastActiveDate,
      if (streakFreezeCount != null) 'streak_freeze_count': streakFreezeCount,
      if (totalXp != null) 'total_xp': totalXp,
      if (scriptProficiencyLevel != null)
        'script_proficiency_level': scriptProficiencyLevel,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserProgressCompanion copyWith(
      {Value<String>? userId,
      Value<String>? selectedBridgeLanguage,
      Value<int>? dailyStreak,
      Value<String>? lastActiveDate,
      Value<int>? streakFreezeCount,
      Value<int>? totalXp,
      Value<int>? scriptProficiencyLevel,
      Value<int>? rowid}) {
    return UserProgressCompanion(
      userId: userId ?? this.userId,
      selectedBridgeLanguage:
          selectedBridgeLanguage ?? this.selectedBridgeLanguage,
      dailyStreak: dailyStreak ?? this.dailyStreak,
      lastActiveDate: lastActiveDate ?? this.lastActiveDate,
      streakFreezeCount: streakFreezeCount ?? this.streakFreezeCount,
      totalXp: totalXp ?? this.totalXp,
      scriptProficiencyLevel:
          scriptProficiencyLevel ?? this.scriptProficiencyLevel,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (selectedBridgeLanguage.present) {
      map['selected_bridge_language'] =
          Variable<String>(selectedBridgeLanguage.value);
    }
    if (dailyStreak.present) {
      map['daily_streak'] = Variable<int>(dailyStreak.value);
    }
    if (lastActiveDate.present) {
      map['last_active_date'] = Variable<String>(lastActiveDate.value);
    }
    if (streakFreezeCount.present) {
      map['streak_freeze_count'] = Variable<int>(streakFreezeCount.value);
    }
    if (totalXp.present) {
      map['total_xp'] = Variable<int>(totalXp.value);
    }
    if (scriptProficiencyLevel.present) {
      map['script_proficiency_level'] =
          Variable<int>(scriptProficiencyLevel.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserProgressCompanion(')
          ..write('userId: $userId, ')
          ..write('selectedBridgeLanguage: $selectedBridgeLanguage, ')
          ..write('dailyStreak: $dailyStreak, ')
          ..write('lastActiveDate: $lastActiveDate, ')
          ..write('streakFreezeCount: $streakFreezeCount, ')
          ..write('totalXp: $totalXp, ')
          ..write('scriptProficiencyLevel: $scriptProficiencyLevel, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ArabicRootsTable arabicRoots = $ArabicRootsTable(this);
  late final $WaznPatternsTable waznPatterns = $WaznPatternsTable(this);
  late final $VocabularyItemsTable vocabularyItems =
      $VocabularyItemsTable(this);
  late final $UserFsrsCardsTable userFsrsCards = $UserFsrsCardsTable(this);
  late final $FsrsReviewLogsTable fsrsReviewLogs = $FsrsReviewLogsTable(this);
  late final $KalaamStoriesTable kalaamStories = $KalaamStoriesTable(this);
  late final $OfflineAudioQueueTable offlineAudioQueue =
      $OfflineAudioQueueTable(this);
  late final $UserProgressTable userProgress = $UserProgressTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        arabicRoots,
        waznPatterns,
        vocabularyItems,
        userFsrsCards,
        fsrsReviewLogs,
        kalaamStories,
        offlineAudioQueue,
        userProgress
      ];
}

typedef $$ArabicRootsTableCreateCompanionBuilder = ArabicRootsCompanion
    Function({
  required String id,
  required String rootLetters,
  required String coreMeaningJson,
  required int frequencyRank,
  Value<int> rowid,
});
typedef $$ArabicRootsTableUpdateCompanionBuilder = ArabicRootsCompanion
    Function({
  Value<String> id,
  Value<String> rootLetters,
  Value<String> coreMeaningJson,
  Value<int> frequencyRank,
  Value<int> rowid,
});

final class $$ArabicRootsTableReferences
    extends BaseReferences<_$AppDatabase, $ArabicRootsTable, ArabicRoot> {
  $$ArabicRootsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$VocabularyItemsTable, List<VocabularyItem>>
      _vocabularyItemsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.vocabularyItems,
              aliasName: 'arabic_roots__id__vocabulary_items__root_id');

  $$VocabularyItemsTableProcessedTableManager get vocabularyItemsRefs {
    final manager =
        $$VocabularyItemsTableTableManager($_db, $_db.vocabularyItems)
            .filter((f) => f.rootId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_vocabularyItemsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$ArabicRootsTableFilterComposer
    extends Composer<_$AppDatabase, $ArabicRootsTable> {
  $$ArabicRootsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get rootLetters => $composableBuilder(
      column: $table.rootLetters, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get coreMeaningJson => $composableBuilder(
      column: $table.coreMeaningJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get frequencyRank => $composableBuilder(
      column: $table.frequencyRank, builder: (column) => ColumnFilters(column));

  Expression<bool> vocabularyItemsRefs(
      Expression<bool> Function($$VocabularyItemsTableFilterComposer f) f) {
    final $$VocabularyItemsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.vocabularyItems,
        getReferencedColumn: (t) => t.rootId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VocabularyItemsTableFilterComposer(
              $db: $db,
              $table: $db.vocabularyItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ArabicRootsTableOrderingComposer
    extends Composer<_$AppDatabase, $ArabicRootsTable> {
  $$ArabicRootsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get rootLetters => $composableBuilder(
      column: $table.rootLetters, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get coreMeaningJson => $composableBuilder(
      column: $table.coreMeaningJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get frequencyRank => $composableBuilder(
      column: $table.frequencyRank,
      builder: (column) => ColumnOrderings(column));
}

class $$ArabicRootsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ArabicRootsTable> {
  $$ArabicRootsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get rootLetters => $composableBuilder(
      column: $table.rootLetters, builder: (column) => column);

  GeneratedColumn<String> get coreMeaningJson => $composableBuilder(
      column: $table.coreMeaningJson, builder: (column) => column);

  GeneratedColumn<int> get frequencyRank => $composableBuilder(
      column: $table.frequencyRank, builder: (column) => column);

  Expression<T> vocabularyItemsRefs<T extends Object>(
      Expression<T> Function($$VocabularyItemsTableAnnotationComposer a) f) {
    final $$VocabularyItemsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.vocabularyItems,
        getReferencedColumn: (t) => t.rootId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VocabularyItemsTableAnnotationComposer(
              $db: $db,
              $table: $db.vocabularyItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ArabicRootsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ArabicRootsTable,
    ArabicRoot,
    $$ArabicRootsTableFilterComposer,
    $$ArabicRootsTableOrderingComposer,
    $$ArabicRootsTableAnnotationComposer,
    $$ArabicRootsTableCreateCompanionBuilder,
    $$ArabicRootsTableUpdateCompanionBuilder,
    (ArabicRoot, $$ArabicRootsTableReferences),
    ArabicRoot,
    PrefetchHooks Function({bool vocabularyItemsRefs})> {
  $$ArabicRootsTableTableManager(_$AppDatabase db, $ArabicRootsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ArabicRootsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ArabicRootsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ArabicRootsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> rootLetters = const Value.absent(),
            Value<String> coreMeaningJson = const Value.absent(),
            Value<int> frequencyRank = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ArabicRootsCompanion(
            id: id,
            rootLetters: rootLetters,
            coreMeaningJson: coreMeaningJson,
            frequencyRank: frequencyRank,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String rootLetters,
            required String coreMeaningJson,
            required int frequencyRank,
            Value<int> rowid = const Value.absent(),
          }) =>
              ArabicRootsCompanion.insert(
            id: id,
            rootLetters: rootLetters,
            coreMeaningJson: coreMeaningJson,
            frequencyRank: frequencyRank,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$ArabicRootsTable, ArabicRoot>(table),
                    $$ArabicRootsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({vocabularyItemsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (vocabularyItemsRefs) db.vocabularyItems
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (vocabularyItemsRefs)
                    await $_getPrefetchedDataByColumns<
                            ArabicRoot,
                            $ArabicRootsTable,
                            VocabularyItem,
                            $VocabularyItemsTable>(
                        currentTable: table,
                        referencedTable: $$ArabicRootsTableReferences
                            ._vocabularyItemsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ArabicRootsTableReferences(db, table, p0)
                                .vocabularyItemsRefs,
                        currentColumn: 'id',
                        referencedColumn: 'root_id',
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$ArabicRootsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ArabicRootsTable,
    ArabicRoot,
    $$ArabicRootsTableFilterComposer,
    $$ArabicRootsTableOrderingComposer,
    $$ArabicRootsTableAnnotationComposer,
    $$ArabicRootsTableCreateCompanionBuilder,
    $$ArabicRootsTableUpdateCompanionBuilder,
    (ArabicRoot, $$ArabicRootsTableReferences),
    ArabicRoot,
    PrefetchHooks Function({bool vocabularyItemsRefs})>;
typedef $$WaznPatternsTableCreateCompanionBuilder = WaznPatternsCompanion
    Function({
  required String id,
  required String patternNameArabic,
  required String transliteration,
  required String patternType,
  required String slotTemplate,
  required String semanticFunctionJson,
  Value<int> rowid,
});
typedef $$WaznPatternsTableUpdateCompanionBuilder = WaznPatternsCompanion
    Function({
  Value<String> id,
  Value<String> patternNameArabic,
  Value<String> transliteration,
  Value<String> patternType,
  Value<String> slotTemplate,
  Value<String> semanticFunctionJson,
  Value<int> rowid,
});

final class $$WaznPatternsTableReferences
    extends BaseReferences<_$AppDatabase, $WaznPatternsTable, WaznPattern> {
  $$WaznPatternsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$VocabularyItemsTable, List<VocabularyItem>>
      _vocabularyItemsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.vocabularyItems,
              aliasName: 'wazn_patterns__id__vocabulary_items__pattern_id');

  $$VocabularyItemsTableProcessedTableManager get vocabularyItemsRefs {
    final manager = $$VocabularyItemsTableTableManager(
            $_db, $_db.vocabularyItems)
        .filter((f) => f.patternId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_vocabularyItemsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$WaznPatternsTableFilterComposer
    extends Composer<_$AppDatabase, $WaznPatternsTable> {
  $$WaznPatternsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get patternNameArabic => $composableBuilder(
      column: $table.patternNameArabic,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get transliteration => $composableBuilder(
      column: $table.transliteration,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get patternType => $composableBuilder(
      column: $table.patternType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get slotTemplate => $composableBuilder(
      column: $table.slotTemplate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get semanticFunctionJson => $composableBuilder(
      column: $table.semanticFunctionJson,
      builder: (column) => ColumnFilters(column));

  Expression<bool> vocabularyItemsRefs(
      Expression<bool> Function($$VocabularyItemsTableFilterComposer f) f) {
    final $$VocabularyItemsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.vocabularyItems,
        getReferencedColumn: (t) => t.patternId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VocabularyItemsTableFilterComposer(
              $db: $db,
              $table: $db.vocabularyItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$WaznPatternsTableOrderingComposer
    extends Composer<_$AppDatabase, $WaznPatternsTable> {
  $$WaznPatternsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get patternNameArabic => $composableBuilder(
      column: $table.patternNameArabic,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get transliteration => $composableBuilder(
      column: $table.transliteration,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get patternType => $composableBuilder(
      column: $table.patternType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get slotTemplate => $composableBuilder(
      column: $table.slotTemplate,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get semanticFunctionJson => $composableBuilder(
      column: $table.semanticFunctionJson,
      builder: (column) => ColumnOrderings(column));
}

class $$WaznPatternsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WaznPatternsTable> {
  $$WaznPatternsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get patternNameArabic => $composableBuilder(
      column: $table.patternNameArabic, builder: (column) => column);

  GeneratedColumn<String> get transliteration => $composableBuilder(
      column: $table.transliteration, builder: (column) => column);

  GeneratedColumn<String> get patternType => $composableBuilder(
      column: $table.patternType, builder: (column) => column);

  GeneratedColumn<String> get slotTemplate => $composableBuilder(
      column: $table.slotTemplate, builder: (column) => column);

  GeneratedColumn<String> get semanticFunctionJson => $composableBuilder(
      column: $table.semanticFunctionJson, builder: (column) => column);

  Expression<T> vocabularyItemsRefs<T extends Object>(
      Expression<T> Function($$VocabularyItemsTableAnnotationComposer a) f) {
    final $$VocabularyItemsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.vocabularyItems,
        getReferencedColumn: (t) => t.patternId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VocabularyItemsTableAnnotationComposer(
              $db: $db,
              $table: $db.vocabularyItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$WaznPatternsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $WaznPatternsTable,
    WaznPattern,
    $$WaznPatternsTableFilterComposer,
    $$WaznPatternsTableOrderingComposer,
    $$WaznPatternsTableAnnotationComposer,
    $$WaznPatternsTableCreateCompanionBuilder,
    $$WaznPatternsTableUpdateCompanionBuilder,
    (WaznPattern, $$WaznPatternsTableReferences),
    WaznPattern,
    PrefetchHooks Function({bool vocabularyItemsRefs})> {
  $$WaznPatternsTableTableManager(_$AppDatabase db, $WaznPatternsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WaznPatternsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WaznPatternsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WaznPatternsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> patternNameArabic = const Value.absent(),
            Value<String> transliteration = const Value.absent(),
            Value<String> patternType = const Value.absent(),
            Value<String> slotTemplate = const Value.absent(),
            Value<String> semanticFunctionJson = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              WaznPatternsCompanion(
            id: id,
            patternNameArabic: patternNameArabic,
            transliteration: transliteration,
            patternType: patternType,
            slotTemplate: slotTemplate,
            semanticFunctionJson: semanticFunctionJson,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String patternNameArabic,
            required String transliteration,
            required String patternType,
            required String slotTemplate,
            required String semanticFunctionJson,
            Value<int> rowid = const Value.absent(),
          }) =>
              WaznPatternsCompanion.insert(
            id: id,
            patternNameArabic: patternNameArabic,
            transliteration: transliteration,
            patternType: patternType,
            slotTemplate: slotTemplate,
            semanticFunctionJson: semanticFunctionJson,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$WaznPatternsTable, WaznPattern>(table),
                    $$WaznPatternsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({vocabularyItemsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (vocabularyItemsRefs) db.vocabularyItems
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (vocabularyItemsRefs)
                    await $_getPrefetchedDataByColumns<
                            WaznPattern,
                            $WaznPatternsTable,
                            VocabularyItem,
                            $VocabularyItemsTable>(
                        currentTable: table,
                        referencedTable: $$WaznPatternsTableReferences
                            ._vocabularyItemsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$WaznPatternsTableReferences(db, table, p0)
                                .vocabularyItemsRefs,
                        currentColumn: 'id',
                        referencedColumn: 'pattern_id',
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$WaznPatternsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $WaznPatternsTable,
    WaznPattern,
    $$WaznPatternsTableFilterComposer,
    $$WaznPatternsTableOrderingComposer,
    $$WaznPatternsTableAnnotationComposer,
    $$WaznPatternsTableCreateCompanionBuilder,
    $$WaznPatternsTableUpdateCompanionBuilder,
    (WaznPattern, $$WaznPatternsTableReferences),
    WaznPattern,
    PrefetchHooks Function({bool vocabularyItemsRefs})>;
typedef $$VocabularyItemsTableCreateCompanionBuilder = VocabularyItemsCompanion
    Function({
  required String id,
  required String rootId,
  Value<String?> patternId,
  required String arabicVocalized,
  required String arabicUnvocalized,
  required String transliteration,
  required String translationsJson,
  required String cognateFlagsJson,
  required String audioAssetPath,
  Value<int> rowid,
});
typedef $$VocabularyItemsTableUpdateCompanionBuilder = VocabularyItemsCompanion
    Function({
  Value<String> id,
  Value<String> rootId,
  Value<String?> patternId,
  Value<String> arabicVocalized,
  Value<String> arabicUnvocalized,
  Value<String> transliteration,
  Value<String> translationsJson,
  Value<String> cognateFlagsJson,
  Value<String> audioAssetPath,
  Value<int> rowid,
});

final class $$VocabularyItemsTableReferences extends BaseReferences<
    _$AppDatabase, $VocabularyItemsTable, VocabularyItem> {
  $$VocabularyItemsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $ArabicRootsTable _rootIdTable(_$AppDatabase db) =>
      db.arabicRoots.createAlias('vocabulary_items__root_id__arabic_roots__id');

  $$ArabicRootsTableProcessedTableManager get rootId {
    final $_column = $_itemColumn<String>('root_id')!;

    final manager = $$ArabicRootsTableTableManager($_db, $_db.arabicRoots)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_rootIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $WaznPatternsTable _patternIdTable(_$AppDatabase db) => db.waznPatterns
      .createAlias('vocabulary_items__pattern_id__wazn_patterns__id');

  $$WaznPatternsTableProcessedTableManager? get patternId {
    final $_column = $_itemColumn<String>('pattern_id');
    if ($_column == null) return null;
    final manager = $$WaznPatternsTableTableManager($_db, $_db.waznPatterns)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_patternIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$UserFsrsCardsTable, List<UserFsrsCard>>
      _userFsrsCardsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.userFsrsCards,
              aliasName: 'vocabulary_items__id__user_fsrs_cards__item_id');

  $$UserFsrsCardsTableProcessedTableManager get userFsrsCardsRefs {
    final manager = $$UserFsrsCardsTableTableManager($_db, $_db.userFsrsCards)
        .filter((f) => f.itemId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_userFsrsCardsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$VocabularyItemsTableFilterComposer
    extends Composer<_$AppDatabase, $VocabularyItemsTable> {
  $$VocabularyItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get arabicVocalized => $composableBuilder(
      column: $table.arabicVocalized,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get arabicUnvocalized => $composableBuilder(
      column: $table.arabicUnvocalized,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get transliteration => $composableBuilder(
      column: $table.transliteration,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get translationsJson => $composableBuilder(
      column: $table.translationsJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cognateFlagsJson => $composableBuilder(
      column: $table.cognateFlagsJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get audioAssetPath => $composableBuilder(
      column: $table.audioAssetPath,
      builder: (column) => ColumnFilters(column));

  $$ArabicRootsTableFilterComposer get rootId {
    final $$ArabicRootsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.rootId,
        referencedTable: $db.arabicRoots,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ArabicRootsTableFilterComposer(
              $db: $db,
              $table: $db.arabicRoots,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WaznPatternsTableFilterComposer get patternId {
    final $$WaznPatternsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.patternId,
        referencedTable: $db.waznPatterns,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WaznPatternsTableFilterComposer(
              $db: $db,
              $table: $db.waznPatterns,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> userFsrsCardsRefs(
      Expression<bool> Function($$UserFsrsCardsTableFilterComposer f) f) {
    final $$UserFsrsCardsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.userFsrsCards,
        getReferencedColumn: (t) => t.itemId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserFsrsCardsTableFilterComposer(
              $db: $db,
              $table: $db.userFsrsCards,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$VocabularyItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $VocabularyItemsTable> {
  $$VocabularyItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get arabicVocalized => $composableBuilder(
      column: $table.arabicVocalized,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get arabicUnvocalized => $composableBuilder(
      column: $table.arabicUnvocalized,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get transliteration => $composableBuilder(
      column: $table.transliteration,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get translationsJson => $composableBuilder(
      column: $table.translationsJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cognateFlagsJson => $composableBuilder(
      column: $table.cognateFlagsJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get audioAssetPath => $composableBuilder(
      column: $table.audioAssetPath,
      builder: (column) => ColumnOrderings(column));

  $$ArabicRootsTableOrderingComposer get rootId {
    final $$ArabicRootsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.rootId,
        referencedTable: $db.arabicRoots,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ArabicRootsTableOrderingComposer(
              $db: $db,
              $table: $db.arabicRoots,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WaznPatternsTableOrderingComposer get patternId {
    final $$WaznPatternsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.patternId,
        referencedTable: $db.waznPatterns,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WaznPatternsTableOrderingComposer(
              $db: $db,
              $table: $db.waznPatterns,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$VocabularyItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $VocabularyItemsTable> {
  $$VocabularyItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get arabicVocalized => $composableBuilder(
      column: $table.arabicVocalized, builder: (column) => column);

  GeneratedColumn<String> get arabicUnvocalized => $composableBuilder(
      column: $table.arabicUnvocalized, builder: (column) => column);

  GeneratedColumn<String> get transliteration => $composableBuilder(
      column: $table.transliteration, builder: (column) => column);

  GeneratedColumn<String> get translationsJson => $composableBuilder(
      column: $table.translationsJson, builder: (column) => column);

  GeneratedColumn<String> get cognateFlagsJson => $composableBuilder(
      column: $table.cognateFlagsJson, builder: (column) => column);

  GeneratedColumn<String> get audioAssetPath => $composableBuilder(
      column: $table.audioAssetPath, builder: (column) => column);

  $$ArabicRootsTableAnnotationComposer get rootId {
    final $$ArabicRootsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.rootId,
        referencedTable: $db.arabicRoots,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ArabicRootsTableAnnotationComposer(
              $db: $db,
              $table: $db.arabicRoots,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$WaznPatternsTableAnnotationComposer get patternId {
    final $$WaznPatternsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.patternId,
        referencedTable: $db.waznPatterns,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WaznPatternsTableAnnotationComposer(
              $db: $db,
              $table: $db.waznPatterns,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> userFsrsCardsRefs<T extends Object>(
      Expression<T> Function($$UserFsrsCardsTableAnnotationComposer a) f) {
    final $$UserFsrsCardsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.userFsrsCards,
        getReferencedColumn: (t) => t.itemId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserFsrsCardsTableAnnotationComposer(
              $db: $db,
              $table: $db.userFsrsCards,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$VocabularyItemsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $VocabularyItemsTable,
    VocabularyItem,
    $$VocabularyItemsTableFilterComposer,
    $$VocabularyItemsTableOrderingComposer,
    $$VocabularyItemsTableAnnotationComposer,
    $$VocabularyItemsTableCreateCompanionBuilder,
    $$VocabularyItemsTableUpdateCompanionBuilder,
    (VocabularyItem, $$VocabularyItemsTableReferences),
    VocabularyItem,
    PrefetchHooks Function(
        {bool rootId, bool patternId, bool userFsrsCardsRefs})> {
  $$VocabularyItemsTableTableManager(
      _$AppDatabase db, $VocabularyItemsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VocabularyItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VocabularyItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VocabularyItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> rootId = const Value.absent(),
            Value<String?> patternId = const Value.absent(),
            Value<String> arabicVocalized = const Value.absent(),
            Value<String> arabicUnvocalized = const Value.absent(),
            Value<String> transliteration = const Value.absent(),
            Value<String> translationsJson = const Value.absent(),
            Value<String> cognateFlagsJson = const Value.absent(),
            Value<String> audioAssetPath = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              VocabularyItemsCompanion(
            id: id,
            rootId: rootId,
            patternId: patternId,
            arabicVocalized: arabicVocalized,
            arabicUnvocalized: arabicUnvocalized,
            transliteration: transliteration,
            translationsJson: translationsJson,
            cognateFlagsJson: cognateFlagsJson,
            audioAssetPath: audioAssetPath,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String rootId,
            Value<String?> patternId = const Value.absent(),
            required String arabicVocalized,
            required String arabicUnvocalized,
            required String transliteration,
            required String translationsJson,
            required String cognateFlagsJson,
            required String audioAssetPath,
            Value<int> rowid = const Value.absent(),
          }) =>
              VocabularyItemsCompanion.insert(
            id: id,
            rootId: rootId,
            patternId: patternId,
            arabicVocalized: arabicVocalized,
            arabicUnvocalized: arabicUnvocalized,
            transliteration: transliteration,
            translationsJson: translationsJson,
            cognateFlagsJson: cognateFlagsJson,
            audioAssetPath: audioAssetPath,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$VocabularyItemsTable, VocabularyItem>(table),
                    $$VocabularyItemsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {rootId = false, patternId = false, userFsrsCardsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (userFsrsCardsRefs) db.userFsrsCards
              ],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (rootId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.rootId,
                    referencedTable:
                        $$VocabularyItemsTableReferences._rootIdTable(db),
                    referencedColumn:
                        $$VocabularyItemsTableReferences._rootIdTable(db).id,
                  ) as T;
                }
                if (patternId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.patternId,
                    referencedTable:
                        $$VocabularyItemsTableReferences._patternIdTable(db),
                    referencedColumn:
                        $$VocabularyItemsTableReferences._patternIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (userFsrsCardsRefs)
                    await $_getPrefetchedDataByColumns<
                            VocabularyItem,
                            $VocabularyItemsTable,
                            UserFsrsCard,
                            $UserFsrsCardsTable>(
                        currentTable: table,
                        referencedTable: $$VocabularyItemsTableReferences
                            ._userFsrsCardsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$VocabularyItemsTableReferences(db, table, p0)
                                .userFsrsCardsRefs,
                        currentColumn: 'id',
                        referencedColumn: 'item_id',
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$VocabularyItemsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $VocabularyItemsTable,
    VocabularyItem,
    $$VocabularyItemsTableFilterComposer,
    $$VocabularyItemsTableOrderingComposer,
    $$VocabularyItemsTableAnnotationComposer,
    $$VocabularyItemsTableCreateCompanionBuilder,
    $$VocabularyItemsTableUpdateCompanionBuilder,
    (VocabularyItem, $$VocabularyItemsTableReferences),
    VocabularyItem,
    PrefetchHooks Function(
        {bool rootId, bool patternId, bool userFsrsCardsRefs})>;
typedef $$UserFsrsCardsTableCreateCompanionBuilder = UserFsrsCardsCompanion
    Function({
  required String cardId,
  required String itemId,
  Value<int> state,
  Value<double> difficulty,
  Value<double> stability,
  required int dueDate,
  Value<int?> lastReview,
  Value<int> reps,
  Value<int> lapses,
  Value<int> isSynced,
  Value<int> rowid,
});
typedef $$UserFsrsCardsTableUpdateCompanionBuilder = UserFsrsCardsCompanion
    Function({
  Value<String> cardId,
  Value<String> itemId,
  Value<int> state,
  Value<double> difficulty,
  Value<double> stability,
  Value<int> dueDate,
  Value<int?> lastReview,
  Value<int> reps,
  Value<int> lapses,
  Value<int> isSynced,
  Value<int> rowid,
});

final class $$UserFsrsCardsTableReferences
    extends BaseReferences<_$AppDatabase, $UserFsrsCardsTable, UserFsrsCard> {
  $$UserFsrsCardsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $VocabularyItemsTable _itemIdTable(_$AppDatabase db) =>
      db.vocabularyItems
          .createAlias('user_fsrs_cards__item_id__vocabulary_items__id');

  $$VocabularyItemsTableProcessedTableManager get itemId {
    final $_column = $_itemColumn<String>('item_id')!;

    final manager =
        $$VocabularyItemsTableTableManager($_db, $_db.vocabularyItems)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_itemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$FsrsReviewLogsTable, List<FsrsReviewLog>>
      _fsrsReviewLogsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.fsrsReviewLogs,
              aliasName: 'user_fsrs_cards__card_id__fsrs_review_logs__card_id');

  $$FsrsReviewLogsTableProcessedTableManager get fsrsReviewLogsRefs {
    final manager = $$FsrsReviewLogsTableTableManager($_db, $_db.fsrsReviewLogs)
        .filter(
            (f) => f.cardId.cardId.sqlEquals($_itemColumn<String>('card_id')!));

    final cache = $_typedResult.readTableOrNull(_fsrsReviewLogsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$UserFsrsCardsTableFilterComposer
    extends Composer<_$AppDatabase, $UserFsrsCardsTable> {
  $$UserFsrsCardsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get cardId => $composableBuilder(
      column: $table.cardId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get state => $composableBuilder(
      column: $table.state, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get difficulty => $composableBuilder(
      column: $table.difficulty, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get stability => $composableBuilder(
      column: $table.stability, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get dueDate => $composableBuilder(
      column: $table.dueDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get lastReview => $composableBuilder(
      column: $table.lastReview, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get reps => $composableBuilder(
      column: $table.reps, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get lapses => $composableBuilder(
      column: $table.lapses, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get isSynced => $composableBuilder(
      column: $table.isSynced, builder: (column) => ColumnFilters(column));

  $$VocabularyItemsTableFilterComposer get itemId {
    final $$VocabularyItemsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.itemId,
        referencedTable: $db.vocabularyItems,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VocabularyItemsTableFilterComposer(
              $db: $db,
              $table: $db.vocabularyItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> fsrsReviewLogsRefs(
      Expression<bool> Function($$FsrsReviewLogsTableFilterComposer f) f) {
    final $$FsrsReviewLogsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.cardId,
        referencedTable: $db.fsrsReviewLogs,
        getReferencedColumn: (t) => t.cardId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FsrsReviewLogsTableFilterComposer(
              $db: $db,
              $table: $db.fsrsReviewLogs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$UserFsrsCardsTableOrderingComposer
    extends Composer<_$AppDatabase, $UserFsrsCardsTable> {
  $$UserFsrsCardsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get cardId => $composableBuilder(
      column: $table.cardId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get state => $composableBuilder(
      column: $table.state, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get difficulty => $composableBuilder(
      column: $table.difficulty, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get stability => $composableBuilder(
      column: $table.stability, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get dueDate => $composableBuilder(
      column: $table.dueDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get lastReview => $composableBuilder(
      column: $table.lastReview, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get reps => $composableBuilder(
      column: $table.reps, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get lapses => $composableBuilder(
      column: $table.lapses, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get isSynced => $composableBuilder(
      column: $table.isSynced, builder: (column) => ColumnOrderings(column));

  $$VocabularyItemsTableOrderingComposer get itemId {
    final $$VocabularyItemsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.itemId,
        referencedTable: $db.vocabularyItems,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VocabularyItemsTableOrderingComposer(
              $db: $db,
              $table: $db.vocabularyItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$UserFsrsCardsTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserFsrsCardsTable> {
  $$UserFsrsCardsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get cardId =>
      $composableBuilder(column: $table.cardId, builder: (column) => column);

  GeneratedColumn<int> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<double> get difficulty => $composableBuilder(
      column: $table.difficulty, builder: (column) => column);

  GeneratedColumn<double> get stability =>
      $composableBuilder(column: $table.stability, builder: (column) => column);

  GeneratedColumn<int> get dueDate =>
      $composableBuilder(column: $table.dueDate, builder: (column) => column);

  GeneratedColumn<int> get lastReview => $composableBuilder(
      column: $table.lastReview, builder: (column) => column);

  GeneratedColumn<int> get reps =>
      $composableBuilder(column: $table.reps, builder: (column) => column);

  GeneratedColumn<int> get lapses =>
      $composableBuilder(column: $table.lapses, builder: (column) => column);

  GeneratedColumn<int> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);

  $$VocabularyItemsTableAnnotationComposer get itemId {
    final $$VocabularyItemsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.itemId,
        referencedTable: $db.vocabularyItems,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VocabularyItemsTableAnnotationComposer(
              $db: $db,
              $table: $db.vocabularyItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> fsrsReviewLogsRefs<T extends Object>(
      Expression<T> Function($$FsrsReviewLogsTableAnnotationComposer a) f) {
    final $$FsrsReviewLogsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.cardId,
        referencedTable: $db.fsrsReviewLogs,
        getReferencedColumn: (t) => t.cardId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FsrsReviewLogsTableAnnotationComposer(
              $db: $db,
              $table: $db.fsrsReviewLogs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$UserFsrsCardsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $UserFsrsCardsTable,
    UserFsrsCard,
    $$UserFsrsCardsTableFilterComposer,
    $$UserFsrsCardsTableOrderingComposer,
    $$UserFsrsCardsTableAnnotationComposer,
    $$UserFsrsCardsTableCreateCompanionBuilder,
    $$UserFsrsCardsTableUpdateCompanionBuilder,
    (UserFsrsCard, $$UserFsrsCardsTableReferences),
    UserFsrsCard,
    PrefetchHooks Function({bool itemId, bool fsrsReviewLogsRefs})> {
  $$UserFsrsCardsTableTableManager(_$AppDatabase db, $UserFsrsCardsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserFsrsCardsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserFsrsCardsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserFsrsCardsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> cardId = const Value.absent(),
            Value<String> itemId = const Value.absent(),
            Value<int> state = const Value.absent(),
            Value<double> difficulty = const Value.absent(),
            Value<double> stability = const Value.absent(),
            Value<int> dueDate = const Value.absent(),
            Value<int?> lastReview = const Value.absent(),
            Value<int> reps = const Value.absent(),
            Value<int> lapses = const Value.absent(),
            Value<int> isSynced = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              UserFsrsCardsCompanion(
            cardId: cardId,
            itemId: itemId,
            state: state,
            difficulty: difficulty,
            stability: stability,
            dueDate: dueDate,
            lastReview: lastReview,
            reps: reps,
            lapses: lapses,
            isSynced: isSynced,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String cardId,
            required String itemId,
            Value<int> state = const Value.absent(),
            Value<double> difficulty = const Value.absent(),
            Value<double> stability = const Value.absent(),
            required int dueDate,
            Value<int?> lastReview = const Value.absent(),
            Value<int> reps = const Value.absent(),
            Value<int> lapses = const Value.absent(),
            Value<int> isSynced = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              UserFsrsCardsCompanion.insert(
            cardId: cardId,
            itemId: itemId,
            state: state,
            difficulty: difficulty,
            stability: stability,
            dueDate: dueDate,
            lastReview: lastReview,
            reps: reps,
            lapses: lapses,
            isSynced: isSynced,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$UserFsrsCardsTable, UserFsrsCard>(table),
                    $$UserFsrsCardsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {itemId = false, fsrsReviewLogsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (fsrsReviewLogsRefs) db.fsrsReviewLogs
              ],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (itemId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.itemId,
                    referencedTable:
                        $$UserFsrsCardsTableReferences._itemIdTable(db),
                    referencedColumn:
                        $$UserFsrsCardsTableReferences._itemIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (fsrsReviewLogsRefs)
                    await $_getPrefetchedDataByColumns<
                            UserFsrsCard,
                            $UserFsrsCardsTable,
                            FsrsReviewLog,
                            $FsrsReviewLogsTable>(
                        currentTable: table,
                        referencedTable: $$UserFsrsCardsTableReferences
                            ._fsrsReviewLogsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$UserFsrsCardsTableReferences(db, table, p0)
                                .fsrsReviewLogsRefs,
                        currentColumn: 'card_id',
                        referencedColumn: 'card_id',
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$UserFsrsCardsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $UserFsrsCardsTable,
    UserFsrsCard,
    $$UserFsrsCardsTableFilterComposer,
    $$UserFsrsCardsTableOrderingComposer,
    $$UserFsrsCardsTableAnnotationComposer,
    $$UserFsrsCardsTableCreateCompanionBuilder,
    $$UserFsrsCardsTableUpdateCompanionBuilder,
    (UserFsrsCard, $$UserFsrsCardsTableReferences),
    UserFsrsCard,
    PrefetchHooks Function({bool itemId, bool fsrsReviewLogsRefs})>;
typedef $$FsrsReviewLogsTableCreateCompanionBuilder = FsrsReviewLogsCompanion
    Function({
  required String logId,
  required String cardId,
  required int rating,
  required double scheduledDays,
  required double elapsedDays,
  required int reviewTimestamp,
  Value<int> isSynced,
  Value<int> rowid,
});
typedef $$FsrsReviewLogsTableUpdateCompanionBuilder = FsrsReviewLogsCompanion
    Function({
  Value<String> logId,
  Value<String> cardId,
  Value<int> rating,
  Value<double> scheduledDays,
  Value<double> elapsedDays,
  Value<int> reviewTimestamp,
  Value<int> isSynced,
  Value<int> rowid,
});

final class $$FsrsReviewLogsTableReferences
    extends BaseReferences<_$AppDatabase, $FsrsReviewLogsTable, FsrsReviewLog> {
  $$FsrsReviewLogsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $UserFsrsCardsTable _cardIdTable(_$AppDatabase db) => db.userFsrsCards
      .createAlias('fsrs_review_logs__card_id__user_fsrs_cards__card_id');

  $$UserFsrsCardsTableProcessedTableManager get cardId {
    final $_column = $_itemColumn<String>('card_id')!;

    final manager = $$UserFsrsCardsTableTableManager($_db, $_db.userFsrsCards)
        .filter((f) => f.cardId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cardIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$FsrsReviewLogsTableFilterComposer
    extends Composer<_$AppDatabase, $FsrsReviewLogsTable> {
  $$FsrsReviewLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get logId => $composableBuilder(
      column: $table.logId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get rating => $composableBuilder(
      column: $table.rating, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get scheduledDays => $composableBuilder(
      column: $table.scheduledDays, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get elapsedDays => $composableBuilder(
      column: $table.elapsedDays, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get reviewTimestamp => $composableBuilder(
      column: $table.reviewTimestamp,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get isSynced => $composableBuilder(
      column: $table.isSynced, builder: (column) => ColumnFilters(column));

  $$UserFsrsCardsTableFilterComposer get cardId {
    final $$UserFsrsCardsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.cardId,
        referencedTable: $db.userFsrsCards,
        getReferencedColumn: (t) => t.cardId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserFsrsCardsTableFilterComposer(
              $db: $db,
              $table: $db.userFsrsCards,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FsrsReviewLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $FsrsReviewLogsTable> {
  $$FsrsReviewLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get logId => $composableBuilder(
      column: $table.logId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get rating => $composableBuilder(
      column: $table.rating, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get scheduledDays => $composableBuilder(
      column: $table.scheduledDays,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get elapsedDays => $composableBuilder(
      column: $table.elapsedDays, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get reviewTimestamp => $composableBuilder(
      column: $table.reviewTimestamp,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get isSynced => $composableBuilder(
      column: $table.isSynced, builder: (column) => ColumnOrderings(column));

  $$UserFsrsCardsTableOrderingComposer get cardId {
    final $$UserFsrsCardsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.cardId,
        referencedTable: $db.userFsrsCards,
        getReferencedColumn: (t) => t.cardId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserFsrsCardsTableOrderingComposer(
              $db: $db,
              $table: $db.userFsrsCards,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FsrsReviewLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FsrsReviewLogsTable> {
  $$FsrsReviewLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get logId =>
      $composableBuilder(column: $table.logId, builder: (column) => column);

  GeneratedColumn<int> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);

  GeneratedColumn<double> get scheduledDays => $composableBuilder(
      column: $table.scheduledDays, builder: (column) => column);

  GeneratedColumn<double> get elapsedDays => $composableBuilder(
      column: $table.elapsedDays, builder: (column) => column);

  GeneratedColumn<int> get reviewTimestamp => $composableBuilder(
      column: $table.reviewTimestamp, builder: (column) => column);

  GeneratedColumn<int> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);

  $$UserFsrsCardsTableAnnotationComposer get cardId {
    final $$UserFsrsCardsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.cardId,
        referencedTable: $db.userFsrsCards,
        getReferencedColumn: (t) => t.cardId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserFsrsCardsTableAnnotationComposer(
              $db: $db,
              $table: $db.userFsrsCards,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FsrsReviewLogsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $FsrsReviewLogsTable,
    FsrsReviewLog,
    $$FsrsReviewLogsTableFilterComposer,
    $$FsrsReviewLogsTableOrderingComposer,
    $$FsrsReviewLogsTableAnnotationComposer,
    $$FsrsReviewLogsTableCreateCompanionBuilder,
    $$FsrsReviewLogsTableUpdateCompanionBuilder,
    (FsrsReviewLog, $$FsrsReviewLogsTableReferences),
    FsrsReviewLog,
    PrefetchHooks Function({bool cardId})> {
  $$FsrsReviewLogsTableTableManager(
      _$AppDatabase db, $FsrsReviewLogsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FsrsReviewLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FsrsReviewLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FsrsReviewLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> logId = const Value.absent(),
            Value<String> cardId = const Value.absent(),
            Value<int> rating = const Value.absent(),
            Value<double> scheduledDays = const Value.absent(),
            Value<double> elapsedDays = const Value.absent(),
            Value<int> reviewTimestamp = const Value.absent(),
            Value<int> isSynced = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              FsrsReviewLogsCompanion(
            logId: logId,
            cardId: cardId,
            rating: rating,
            scheduledDays: scheduledDays,
            elapsedDays: elapsedDays,
            reviewTimestamp: reviewTimestamp,
            isSynced: isSynced,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String logId,
            required String cardId,
            required int rating,
            required double scheduledDays,
            required double elapsedDays,
            required int reviewTimestamp,
            Value<int> isSynced = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              FsrsReviewLogsCompanion.insert(
            logId: logId,
            cardId: cardId,
            rating: rating,
            scheduledDays: scheduledDays,
            elapsedDays: elapsedDays,
            reviewTimestamp: reviewTimestamp,
            isSynced: isSynced,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$FsrsReviewLogsTable, FsrsReviewLog>(table),
                    $$FsrsReviewLogsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({cardId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (cardId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.cardId,
                    referencedTable:
                        $$FsrsReviewLogsTableReferences._cardIdTable(db),
                    referencedColumn:
                        $$FsrsReviewLogsTableReferences._cardIdTable(db).cardId,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$FsrsReviewLogsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $FsrsReviewLogsTable,
    FsrsReviewLog,
    $$FsrsReviewLogsTableFilterComposer,
    $$FsrsReviewLogsTableOrderingComposer,
    $$FsrsReviewLogsTableAnnotationComposer,
    $$FsrsReviewLogsTableCreateCompanionBuilder,
    $$FsrsReviewLogsTableUpdateCompanionBuilder,
    (FsrsReviewLog, $$FsrsReviewLogsTableReferences),
    FsrsReviewLog,
    PrefetchHooks Function({bool cardId})>;
typedef $$KalaamStoriesTableCreateCompanionBuilder = KalaamStoriesCompanion
    Function({
  required String id,
  required String titleJson,
  required int difficultyLevel,
  required String contentTokensJson,
  Value<int> rowid,
});
typedef $$KalaamStoriesTableUpdateCompanionBuilder = KalaamStoriesCompanion
    Function({
  Value<String> id,
  Value<String> titleJson,
  Value<int> difficultyLevel,
  Value<String> contentTokensJson,
  Value<int> rowid,
});

class $$KalaamStoriesTableFilterComposer
    extends Composer<_$AppDatabase, $KalaamStoriesTable> {
  $$KalaamStoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get titleJson => $composableBuilder(
      column: $table.titleJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get difficultyLevel => $composableBuilder(
      column: $table.difficultyLevel,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get contentTokensJson => $composableBuilder(
      column: $table.contentTokensJson,
      builder: (column) => ColumnFilters(column));
}

class $$KalaamStoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $KalaamStoriesTable> {
  $$KalaamStoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get titleJson => $composableBuilder(
      column: $table.titleJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get difficultyLevel => $composableBuilder(
      column: $table.difficultyLevel,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get contentTokensJson => $composableBuilder(
      column: $table.contentTokensJson,
      builder: (column) => ColumnOrderings(column));
}

class $$KalaamStoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $KalaamStoriesTable> {
  $$KalaamStoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get titleJson =>
      $composableBuilder(column: $table.titleJson, builder: (column) => column);

  GeneratedColumn<int> get difficultyLevel => $composableBuilder(
      column: $table.difficultyLevel, builder: (column) => column);

  GeneratedColumn<String> get contentTokensJson => $composableBuilder(
      column: $table.contentTokensJson, builder: (column) => column);
}

class $$KalaamStoriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $KalaamStoriesTable,
    KalaamStory,
    $$KalaamStoriesTableFilterComposer,
    $$KalaamStoriesTableOrderingComposer,
    $$KalaamStoriesTableAnnotationComposer,
    $$KalaamStoriesTableCreateCompanionBuilder,
    $$KalaamStoriesTableUpdateCompanionBuilder,
    (
      KalaamStory,
      BaseReferences<_$AppDatabase, $KalaamStoriesTable, KalaamStory>
    ),
    KalaamStory,
    PrefetchHooks Function()> {
  $$KalaamStoriesTableTableManager(_$AppDatabase db, $KalaamStoriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$KalaamStoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$KalaamStoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$KalaamStoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> titleJson = const Value.absent(),
            Value<int> difficultyLevel = const Value.absent(),
            Value<String> contentTokensJson = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              KalaamStoriesCompanion(
            id: id,
            titleJson: titleJson,
            difficultyLevel: difficultyLevel,
            contentTokensJson: contentTokensJson,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String titleJson,
            required int difficultyLevel,
            required String contentTokensJson,
            Value<int> rowid = const Value.absent(),
          }) =>
              KalaamStoriesCompanion.insert(
            id: id,
            titleJson: titleJson,
            difficultyLevel: difficultyLevel,
            contentTokensJson: contentTokensJson,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$KalaamStoriesTable, KalaamStory>(table),
                    BaseReferences<_$AppDatabase, $KalaamStoriesTable,
                        KalaamStory>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$KalaamStoriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $KalaamStoriesTable,
    KalaamStory,
    $$KalaamStoriesTableFilterComposer,
    $$KalaamStoriesTableOrderingComposer,
    $$KalaamStoriesTableAnnotationComposer,
    $$KalaamStoriesTableCreateCompanionBuilder,
    $$KalaamStoriesTableUpdateCompanionBuilder,
    (
      KalaamStory,
      BaseReferences<_$AppDatabase, $KalaamStoriesTable, KalaamStory>
    ),
    KalaamStory,
    PrefetchHooks Function()>;
typedef $$OfflineAudioQueueTableCreateCompanionBuilder
    = OfflineAudioQueueCompanion Function({
  required String queueId,
  required String targetPhraseArabic,
  required String userAudioFilePath,
  required int recordedAt,
  required String targetLanguage,
  Value<String> status,
  Value<int> rowid,
});
typedef $$OfflineAudioQueueTableUpdateCompanionBuilder
    = OfflineAudioQueueCompanion Function({
  Value<String> queueId,
  Value<String> targetPhraseArabic,
  Value<String> userAudioFilePath,
  Value<int> recordedAt,
  Value<String> targetLanguage,
  Value<String> status,
  Value<int> rowid,
});

class $$OfflineAudioQueueTableFilterComposer
    extends Composer<_$AppDatabase, $OfflineAudioQueueTable> {
  $$OfflineAudioQueueTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get queueId => $composableBuilder(
      column: $table.queueId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get targetPhraseArabic => $composableBuilder(
      column: $table.targetPhraseArabic,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get userAudioFilePath => $composableBuilder(
      column: $table.userAudioFilePath,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get recordedAt => $composableBuilder(
      column: $table.recordedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get targetLanguage => $composableBuilder(
      column: $table.targetLanguage,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));
}

class $$OfflineAudioQueueTableOrderingComposer
    extends Composer<_$AppDatabase, $OfflineAudioQueueTable> {
  $$OfflineAudioQueueTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get queueId => $composableBuilder(
      column: $table.queueId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get targetPhraseArabic => $composableBuilder(
      column: $table.targetPhraseArabic,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get userAudioFilePath => $composableBuilder(
      column: $table.userAudioFilePath,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get recordedAt => $composableBuilder(
      column: $table.recordedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get targetLanguage => $composableBuilder(
      column: $table.targetLanguage,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));
}

class $$OfflineAudioQueueTableAnnotationComposer
    extends Composer<_$AppDatabase, $OfflineAudioQueueTable> {
  $$OfflineAudioQueueTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get queueId =>
      $composableBuilder(column: $table.queueId, builder: (column) => column);

  GeneratedColumn<String> get targetPhraseArabic => $composableBuilder(
      column: $table.targetPhraseArabic, builder: (column) => column);

  GeneratedColumn<String> get userAudioFilePath => $composableBuilder(
      column: $table.userAudioFilePath, builder: (column) => column);

  GeneratedColumn<int> get recordedAt => $composableBuilder(
      column: $table.recordedAt, builder: (column) => column);

  GeneratedColumn<String> get targetLanguage => $composableBuilder(
      column: $table.targetLanguage, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);
}

class $$OfflineAudioQueueTableTableManager extends RootTableManager<
    _$AppDatabase,
    $OfflineAudioQueueTable,
    OfflineAudioQueueData,
    $$OfflineAudioQueueTableFilterComposer,
    $$OfflineAudioQueueTableOrderingComposer,
    $$OfflineAudioQueueTableAnnotationComposer,
    $$OfflineAudioQueueTableCreateCompanionBuilder,
    $$OfflineAudioQueueTableUpdateCompanionBuilder,
    (
      OfflineAudioQueueData,
      BaseReferences<_$AppDatabase, $OfflineAudioQueueTable,
          OfflineAudioQueueData>
    ),
    OfflineAudioQueueData,
    PrefetchHooks Function()> {
  $$OfflineAudioQueueTableTableManager(
      _$AppDatabase db, $OfflineAudioQueueTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OfflineAudioQueueTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OfflineAudioQueueTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OfflineAudioQueueTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> queueId = const Value.absent(),
            Value<String> targetPhraseArabic = const Value.absent(),
            Value<String> userAudioFilePath = const Value.absent(),
            Value<int> recordedAt = const Value.absent(),
            Value<String> targetLanguage = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              OfflineAudioQueueCompanion(
            queueId: queueId,
            targetPhraseArabic: targetPhraseArabic,
            userAudioFilePath: userAudioFilePath,
            recordedAt: recordedAt,
            targetLanguage: targetLanguage,
            status: status,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String queueId,
            required String targetPhraseArabic,
            required String userAudioFilePath,
            required int recordedAt,
            required String targetLanguage,
            Value<String> status = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              OfflineAudioQueueCompanion.insert(
            queueId: queueId,
            targetPhraseArabic: targetPhraseArabic,
            userAudioFilePath: userAudioFilePath,
            recordedAt: recordedAt,
            targetLanguage: targetLanguage,
            status: status,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$OfflineAudioQueueTable, OfflineAudioQueueData>(
                        table),
                    BaseReferences<_$AppDatabase, $OfflineAudioQueueTable,
                        OfflineAudioQueueData>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$OfflineAudioQueueTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $OfflineAudioQueueTable,
    OfflineAudioQueueData,
    $$OfflineAudioQueueTableFilterComposer,
    $$OfflineAudioQueueTableOrderingComposer,
    $$OfflineAudioQueueTableAnnotationComposer,
    $$OfflineAudioQueueTableCreateCompanionBuilder,
    $$OfflineAudioQueueTableUpdateCompanionBuilder,
    (
      OfflineAudioQueueData,
      BaseReferences<_$AppDatabase, $OfflineAudioQueueTable,
          OfflineAudioQueueData>
    ),
    OfflineAudioQueueData,
    PrefetchHooks Function()>;
typedef $$UserProgressTableCreateCompanionBuilder = UserProgressCompanion
    Function({
  required String userId,
  required String selectedBridgeLanguage,
  Value<int> dailyStreak,
  required String lastActiveDate,
  Value<int> streakFreezeCount,
  Value<int> totalXp,
  Value<int> scriptProficiencyLevel,
  Value<int> rowid,
});
typedef $$UserProgressTableUpdateCompanionBuilder = UserProgressCompanion
    Function({
  Value<String> userId,
  Value<String> selectedBridgeLanguage,
  Value<int> dailyStreak,
  Value<String> lastActiveDate,
  Value<int> streakFreezeCount,
  Value<int> totalXp,
  Value<int> scriptProficiencyLevel,
  Value<int> rowid,
});

class $$UserProgressTableFilterComposer
    extends Composer<_$AppDatabase, $UserProgressTable> {
  $$UserProgressTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get selectedBridgeLanguage => $composableBuilder(
      column: $table.selectedBridgeLanguage,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get dailyStreak => $composableBuilder(
      column: $table.dailyStreak, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastActiveDate => $composableBuilder(
      column: $table.lastActiveDate,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get streakFreezeCount => $composableBuilder(
      column: $table.streakFreezeCount,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get totalXp => $composableBuilder(
      column: $table.totalXp, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get scriptProficiencyLevel => $composableBuilder(
      column: $table.scriptProficiencyLevel,
      builder: (column) => ColumnFilters(column));
}

class $$UserProgressTableOrderingComposer
    extends Composer<_$AppDatabase, $UserProgressTable> {
  $$UserProgressTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get selectedBridgeLanguage => $composableBuilder(
      column: $table.selectedBridgeLanguage,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get dailyStreak => $composableBuilder(
      column: $table.dailyStreak, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastActiveDate => $composableBuilder(
      column: $table.lastActiveDate,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get streakFreezeCount => $composableBuilder(
      column: $table.streakFreezeCount,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get totalXp => $composableBuilder(
      column: $table.totalXp, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get scriptProficiencyLevel => $composableBuilder(
      column: $table.scriptProficiencyLevel,
      builder: (column) => ColumnOrderings(column));
}

class $$UserProgressTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserProgressTable> {
  $$UserProgressTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get selectedBridgeLanguage => $composableBuilder(
      column: $table.selectedBridgeLanguage, builder: (column) => column);

  GeneratedColumn<int> get dailyStreak => $composableBuilder(
      column: $table.dailyStreak, builder: (column) => column);

  GeneratedColumn<String> get lastActiveDate => $composableBuilder(
      column: $table.lastActiveDate, builder: (column) => column);

  GeneratedColumn<int> get streakFreezeCount => $composableBuilder(
      column: $table.streakFreezeCount, builder: (column) => column);

  GeneratedColumn<int> get totalXp =>
      $composableBuilder(column: $table.totalXp, builder: (column) => column);

  GeneratedColumn<int> get scriptProficiencyLevel => $composableBuilder(
      column: $table.scriptProficiencyLevel, builder: (column) => column);
}

class $$UserProgressTableTableManager extends RootTableManager<
    _$AppDatabase,
    $UserProgressTable,
    UserProgressData,
    $$UserProgressTableFilterComposer,
    $$UserProgressTableOrderingComposer,
    $$UserProgressTableAnnotationComposer,
    $$UserProgressTableCreateCompanionBuilder,
    $$UserProgressTableUpdateCompanionBuilder,
    (
      UserProgressData,
      BaseReferences<_$AppDatabase, $UserProgressTable, UserProgressData>
    ),
    UserProgressData,
    PrefetchHooks Function()> {
  $$UserProgressTableTableManager(_$AppDatabase db, $UserProgressTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserProgressTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserProgressTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserProgressTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> userId = const Value.absent(),
            Value<String> selectedBridgeLanguage = const Value.absent(),
            Value<int> dailyStreak = const Value.absent(),
            Value<String> lastActiveDate = const Value.absent(),
            Value<int> streakFreezeCount = const Value.absent(),
            Value<int> totalXp = const Value.absent(),
            Value<int> scriptProficiencyLevel = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              UserProgressCompanion(
            userId: userId,
            selectedBridgeLanguage: selectedBridgeLanguage,
            dailyStreak: dailyStreak,
            lastActiveDate: lastActiveDate,
            streakFreezeCount: streakFreezeCount,
            totalXp: totalXp,
            scriptProficiencyLevel: scriptProficiencyLevel,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String userId,
            required String selectedBridgeLanguage,
            Value<int> dailyStreak = const Value.absent(),
            required String lastActiveDate,
            Value<int> streakFreezeCount = const Value.absent(),
            Value<int> totalXp = const Value.absent(),
            Value<int> scriptProficiencyLevel = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              UserProgressCompanion.insert(
            userId: userId,
            selectedBridgeLanguage: selectedBridgeLanguage,
            dailyStreak: dailyStreak,
            lastActiveDate: lastActiveDate,
            streakFreezeCount: streakFreezeCount,
            totalXp: totalXp,
            scriptProficiencyLevel: scriptProficiencyLevel,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$UserProgressTable, UserProgressData>(table),
                    BaseReferences<_$AppDatabase, $UserProgressTable,
                        UserProgressData>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$UserProgressTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $UserProgressTable,
    UserProgressData,
    $$UserProgressTableFilterComposer,
    $$UserProgressTableOrderingComposer,
    $$UserProgressTableAnnotationComposer,
    $$UserProgressTableCreateCompanionBuilder,
    $$UserProgressTableUpdateCompanionBuilder,
    (
      UserProgressData,
      BaseReferences<_$AppDatabase, $UserProgressTable, UserProgressData>
    ),
    UserProgressData,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ArabicRootsTableTableManager get arabicRoots =>
      $$ArabicRootsTableTableManager(_db, _db.arabicRoots);
  $$WaznPatternsTableTableManager get waznPatterns =>
      $$WaznPatternsTableTableManager(_db, _db.waznPatterns);
  $$VocabularyItemsTableTableManager get vocabularyItems =>
      $$VocabularyItemsTableTableManager(_db, _db.vocabularyItems);
  $$UserFsrsCardsTableTableManager get userFsrsCards =>
      $$UserFsrsCardsTableTableManager(_db, _db.userFsrsCards);
  $$FsrsReviewLogsTableTableManager get fsrsReviewLogs =>
      $$FsrsReviewLogsTableTableManager(_db, _db.fsrsReviewLogs);
  $$KalaamStoriesTableTableManager get kalaamStories =>
      $$KalaamStoriesTableTableManager(_db, _db.kalaamStories);
  $$OfflineAudioQueueTableTableManager get offlineAudioQueue =>
      $$OfflineAudioQueueTableTableManager(_db, _db.offlineAudioQueue);
  $$UserProgressTableTableManager get userProgress =>
      $$UserProgressTableTableManager(_db, _db.userProgress);
}
