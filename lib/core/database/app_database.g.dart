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

class $LanguagesTable extends Languages
    with TableInfo<$LanguagesTable, Language> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LanguagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
      'code', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameNativeMeta =
      const VerificationMeta('nameNative');
  @override
  late final GeneratedColumn<String> nameNative = GeneratedColumn<String>(
      'name_native', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _directionMeta =
      const VerificationMeta('direction');
  @override
  late final GeneratedColumn<String> direction = GeneratedColumn<String>(
      'direction', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('rtl'));
  static const VerificationMeta _scriptMeta = const VerificationMeta('script');
  @override
  late final GeneratedColumn<String> script = GeneratedColumn<String>(
      'script', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('Arab'));
  static const VerificationMeta _isBridgeSupportedMeta =
      const VerificationMeta('isBridgeSupported');
  @override
  late final GeneratedColumn<bool> isBridgeSupported = GeneratedColumn<bool>(
      'is_bridge_supported', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_bridge_supported" IN (0, 1))'),
      defaultValue: const Constant(true));
  @override
  List<GeneratedColumn> get $columns =>
      [code, nameNative, direction, script, isBridgeSupported];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'languages';
  @override
  VerificationContext validateIntegrity(Insertable<Language> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('code')) {
      context.handle(
          _codeMeta, code.isAcceptableOrUnknown(data['code']!, _codeMeta));
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('name_native')) {
      context.handle(
          _nameNativeMeta,
          nameNative.isAcceptableOrUnknown(
              data['name_native']!, _nameNativeMeta));
    } else if (isInserting) {
      context.missing(_nameNativeMeta);
    }
    if (data.containsKey('direction')) {
      context.handle(_directionMeta,
          direction.isAcceptableOrUnknown(data['direction']!, _directionMeta));
    }
    if (data.containsKey('script')) {
      context.handle(_scriptMeta,
          script.isAcceptableOrUnknown(data['script']!, _scriptMeta));
    }
    if (data.containsKey('is_bridge_supported')) {
      context.handle(
          _isBridgeSupportedMeta,
          isBridgeSupported.isAcceptableOrUnknown(
              data['is_bridge_supported']!, _isBridgeSupportedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {code};
  @override
  Language map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Language(
      code: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}code'])!,
      nameNative: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name_native'])!,
      direction: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}direction'])!,
      script: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}script'])!,
      isBridgeSupported: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}is_bridge_supported'])!,
    );
  }

  @override
  $LanguagesTable createAlias(String alias) {
    return $LanguagesTable(attachedDatabase, alias);
  }
}

class Language extends DataClass implements Insertable<Language> {
  /// BCP-47 / ISO 639 code (e.g., 'ar', 'fa', 'prs', 'ps', 'ur', 'tr', 'en').
  final String code;

  /// Endonym displayed in language pickers (e.g., 'العربية', 'فارسی', 'پښتو').
  final String nameNative;

  /// Script direction: 'rtl' or 'ltr'.
  final String direction;

  /// Writing system tag (e.g., 'Arab', 'Latn').
  final String script;

  /// Whether this language can act as a learner UI / explanation bridge.
  final bool isBridgeSupported;
  const Language(
      {required this.code,
      required this.nameNative,
      required this.direction,
      required this.script,
      required this.isBridgeSupported});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['code'] = Variable<String>(code);
    map['name_native'] = Variable<String>(nameNative);
    map['direction'] = Variable<String>(direction);
    map['script'] = Variable<String>(script);
    map['is_bridge_supported'] = Variable<bool>(isBridgeSupported);
    return map;
  }

  LanguagesCompanion toCompanion(bool nullToAbsent) {
    return LanguagesCompanion(
      code: Value(code),
      nameNative: Value(nameNative),
      direction: Value(direction),
      script: Value(script),
      isBridgeSupported: Value(isBridgeSupported),
    );
  }

  factory Language.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Language(
      code: serializer.fromJson<String>(json['code']),
      nameNative: serializer.fromJson<String>(json['nameNative']),
      direction: serializer.fromJson<String>(json['direction']),
      script: serializer.fromJson<String>(json['script']),
      isBridgeSupported: serializer.fromJson<bool>(json['isBridgeSupported']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'code': serializer.toJson<String>(code),
      'nameNative': serializer.toJson<String>(nameNative),
      'direction': serializer.toJson<String>(direction),
      'script': serializer.toJson<String>(script),
      'isBridgeSupported': serializer.toJson<bool>(isBridgeSupported),
    };
  }

  Language copyWith(
          {String? code,
          String? nameNative,
          String? direction,
          String? script,
          bool? isBridgeSupported}) =>
      Language(
        code: code ?? this.code,
        nameNative: nameNative ?? this.nameNative,
        direction: direction ?? this.direction,
        script: script ?? this.script,
        isBridgeSupported: isBridgeSupported ?? this.isBridgeSupported,
      );
  Language copyWithCompanion(LanguagesCompanion data) {
    return Language(
      code: data.code.present ? data.code.value : this.code,
      nameNative:
          data.nameNative.present ? data.nameNative.value : this.nameNative,
      direction: data.direction.present ? data.direction.value : this.direction,
      script: data.script.present ? data.script.value : this.script,
      isBridgeSupported: data.isBridgeSupported.present
          ? data.isBridgeSupported.value
          : this.isBridgeSupported,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Language(')
          ..write('code: $code, ')
          ..write('nameNative: $nameNative, ')
          ..write('direction: $direction, ')
          ..write('script: $script, ')
          ..write('isBridgeSupported: $isBridgeSupported')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(code, nameNative, direction, script, isBridgeSupported);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Language &&
          other.code == this.code &&
          other.nameNative == this.nameNative &&
          other.direction == this.direction &&
          other.script == this.script &&
          other.isBridgeSupported == this.isBridgeSupported);
}

class LanguagesCompanion extends UpdateCompanion<Language> {
  final Value<String> code;
  final Value<String> nameNative;
  final Value<String> direction;
  final Value<String> script;
  final Value<bool> isBridgeSupported;
  final Value<int> rowid;
  const LanguagesCompanion({
    this.code = const Value.absent(),
    this.nameNative = const Value.absent(),
    this.direction = const Value.absent(),
    this.script = const Value.absent(),
    this.isBridgeSupported = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LanguagesCompanion.insert({
    required String code,
    required String nameNative,
    this.direction = const Value.absent(),
    this.script = const Value.absent(),
    this.isBridgeSupported = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : code = Value(code),
        nameNative = Value(nameNative);
  static Insertable<Language> custom({
    Expression<String>? code,
    Expression<String>? nameNative,
    Expression<String>? direction,
    Expression<String>? script,
    Expression<bool>? isBridgeSupported,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (code != null) 'code': code,
      if (nameNative != null) 'name_native': nameNative,
      if (direction != null) 'direction': direction,
      if (script != null) 'script': script,
      if (isBridgeSupported != null) 'is_bridge_supported': isBridgeSupported,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LanguagesCompanion copyWith(
      {Value<String>? code,
      Value<String>? nameNative,
      Value<String>? direction,
      Value<String>? script,
      Value<bool>? isBridgeSupported,
      Value<int>? rowid}) {
    return LanguagesCompanion(
      code: code ?? this.code,
      nameNative: nameNative ?? this.nameNative,
      direction: direction ?? this.direction,
      script: script ?? this.script,
      isBridgeSupported: isBridgeSupported ?? this.isBridgeSupported,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (nameNative.present) {
      map['name_native'] = Variable<String>(nameNative.value);
    }
    if (direction.present) {
      map['direction'] = Variable<String>(direction.value);
    }
    if (script.present) {
      map['script'] = Variable<String>(script.value);
    }
    if (isBridgeSupported.present) {
      map['is_bridge_supported'] = Variable<bool>(isBridgeSupported.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LanguagesCompanion(')
          ..write('code: $code, ')
          ..write('nameNative: $nameNative, ')
          ..write('direction: $direction, ')
          ..write('script: $script, ')
          ..write('isBridgeSupported: $isBridgeSupported, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RegistersTable extends Registers
    with TableInfo<$RegistersTable, Register> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RegistersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _languageCodeMeta =
      const VerificationMeta('languageCode');
  @override
  late final GeneratedColumn<String> languageCode = GeneratedColumn<String>(
      'language_code', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES languages (code)'));
  static const VerificationMeta _slugMeta = const VerificationMeta('slug');
  @override
  late final GeneratedColumn<String> slug = GeneratedColumn<String>(
      'slug', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
      'label', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _isDailySpokenMeta =
      const VerificationMeta('isDailySpoken');
  @override
  late final GeneratedColumn<bool> isDailySpoken = GeneratedColumn<bool>(
      'is_daily_spoken', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_daily_spoken" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _sortOrderMeta =
      const VerificationMeta('sortOrder');
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
      'sort_order', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  @override
  List<GeneratedColumn> get $columns =>
      [id, languageCode, slug, label, isDailySpoken, sortOrder];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'registers';
  @override
  VerificationContext validateIntegrity(Insertable<Register> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('language_code')) {
      context.handle(
          _languageCodeMeta,
          languageCode.isAcceptableOrUnknown(
              data['language_code']!, _languageCodeMeta));
    } else if (isInserting) {
      context.missing(_languageCodeMeta);
    }
    if (data.containsKey('slug')) {
      context.handle(
          _slugMeta, slug.isAcceptableOrUnknown(data['slug']!, _slugMeta));
    } else if (isInserting) {
      context.missing(_slugMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
          _labelMeta, label.isAcceptableOrUnknown(data['label']!, _labelMeta));
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('is_daily_spoken')) {
      context.handle(
          _isDailySpokenMeta,
          isDailySpoken.isAcceptableOrUnknown(
              data['is_daily_spoken']!, _isDailySpokenMeta));
    }
    if (data.containsKey('sort_order')) {
      context.handle(_sortOrderMeta,
          sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Register map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Register(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      languageCode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}language_code'])!,
      slug: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}slug'])!,
      label: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}label'])!,
      isDailySpoken: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_daily_spoken'])!,
      sortOrder: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sort_order'])!,
    );
  }

  @override
  $RegistersTable createAlias(String alias) {
    return $RegistersTable(attachedDatabase, alias);
  }
}

class Register extends DataClass implements Insertable<Register> {
  /// Stable identifier (e.g., 'ar-quranic', 'ar-msa', 'ar-levantine', 'fa-spoken').
  final String id;

  /// Owning language code.
  final String languageCode;

  /// Machine slug unique within a language ('quranic', 'msa', 'levantine', etc.).
  final String slug;

  /// Human-readable label (e.g., 'Levantine (Daily Spoken)').
  final String label;

  /// True for everyday spoken varieties; false for classical/literary/Quranic registers.
  final bool isDailySpoken;

  /// Display ordering in register selectors.
  final int sortOrder;
  const Register(
      {required this.id,
      required this.languageCode,
      required this.slug,
      required this.label,
      required this.isDailySpoken,
      required this.sortOrder});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['language_code'] = Variable<String>(languageCode);
    map['slug'] = Variable<String>(slug);
    map['label'] = Variable<String>(label);
    map['is_daily_spoken'] = Variable<bool>(isDailySpoken);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  RegistersCompanion toCompanion(bool nullToAbsent) {
    return RegistersCompanion(
      id: Value(id),
      languageCode: Value(languageCode),
      slug: Value(slug),
      label: Value(label),
      isDailySpoken: Value(isDailySpoken),
      sortOrder: Value(sortOrder),
    );
  }

  factory Register.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Register(
      id: serializer.fromJson<String>(json['id']),
      languageCode: serializer.fromJson<String>(json['languageCode']),
      slug: serializer.fromJson<String>(json['slug']),
      label: serializer.fromJson<String>(json['label']),
      isDailySpoken: serializer.fromJson<bool>(json['isDailySpoken']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'languageCode': serializer.toJson<String>(languageCode),
      'slug': serializer.toJson<String>(slug),
      'label': serializer.toJson<String>(label),
      'isDailySpoken': serializer.toJson<bool>(isDailySpoken),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  Register copyWith(
          {String? id,
          String? languageCode,
          String? slug,
          String? label,
          bool? isDailySpoken,
          int? sortOrder}) =>
      Register(
        id: id ?? this.id,
        languageCode: languageCode ?? this.languageCode,
        slug: slug ?? this.slug,
        label: label ?? this.label,
        isDailySpoken: isDailySpoken ?? this.isDailySpoken,
        sortOrder: sortOrder ?? this.sortOrder,
      );
  Register copyWithCompanion(RegistersCompanion data) {
    return Register(
      id: data.id.present ? data.id.value : this.id,
      languageCode: data.languageCode.present
          ? data.languageCode.value
          : this.languageCode,
      slug: data.slug.present ? data.slug.value : this.slug,
      label: data.label.present ? data.label.value : this.label,
      isDailySpoken: data.isDailySpoken.present
          ? data.isDailySpoken.value
          : this.isDailySpoken,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Register(')
          ..write('id: $id, ')
          ..write('languageCode: $languageCode, ')
          ..write('slug: $slug, ')
          ..write('label: $label, ')
          ..write('isDailySpoken: $isDailySpoken, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, languageCode, slug, label, isDailySpoken, sortOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Register &&
          other.id == this.id &&
          other.languageCode == this.languageCode &&
          other.slug == this.slug &&
          other.label == this.label &&
          other.isDailySpoken == this.isDailySpoken &&
          other.sortOrder == this.sortOrder);
}

class RegistersCompanion extends UpdateCompanion<Register> {
  final Value<String> id;
  final Value<String> languageCode;
  final Value<String> slug;
  final Value<String> label;
  final Value<bool> isDailySpoken;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const RegistersCompanion({
    this.id = const Value.absent(),
    this.languageCode = const Value.absent(),
    this.slug = const Value.absent(),
    this.label = const Value.absent(),
    this.isDailySpoken = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RegistersCompanion.insert({
    required String id,
    required String languageCode,
    required String slug,
    required String label,
    this.isDailySpoken = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        languageCode = Value(languageCode),
        slug = Value(slug),
        label = Value(label);
  static Insertable<Register> custom({
    Expression<String>? id,
    Expression<String>? languageCode,
    Expression<String>? slug,
    Expression<String>? label,
    Expression<bool>? isDailySpoken,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (languageCode != null) 'language_code': languageCode,
      if (slug != null) 'slug': slug,
      if (label != null) 'label': label,
      if (isDailySpoken != null) 'is_daily_spoken': isDailySpoken,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RegistersCompanion copyWith(
      {Value<String>? id,
      Value<String>? languageCode,
      Value<String>? slug,
      Value<String>? label,
      Value<bool>? isDailySpoken,
      Value<int>? sortOrder,
      Value<int>? rowid}) {
    return RegistersCompanion(
      id: id ?? this.id,
      languageCode: languageCode ?? this.languageCode,
      slug: slug ?? this.slug,
      label: label ?? this.label,
      isDailySpoken: isDailySpoken ?? this.isDailySpoken,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (languageCode.present) {
      map['language_code'] = Variable<String>(languageCode.value);
    }
    if (slug.present) {
      map['slug'] = Variable<String>(slug.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (isDailySpoken.present) {
      map['is_daily_spoken'] = Variable<bool>(isDailySpoken.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RegistersCompanion(')
          ..write('id: $id, ')
          ..write('languageCode: $languageCode, ')
          ..write('slug: $slug, ')
          ..write('label: $label, ')
          ..write('isDailySpoken: $isDailySpoken, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ConceptsTable extends Concepts with TableInfo<$ConceptsTable, Concept> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ConceptsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _canonicalMeaningMeta =
      const VerificationMeta('canonicalMeaning');
  @override
  late final GeneratedColumn<String> canonicalMeaning = GeneratedColumn<String>(
      'canonical_meaning', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _domainMeta = const VerificationMeta('domain');
  @override
  late final GeneratedColumn<String> domain = GeneratedColumn<String>(
      'domain', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _cefrLevelMeta =
      const VerificationMeta('cefrLevel');
  @override
  late final GeneratedColumn<String> cefrLevel = GeneratedColumn<String>(
      'cefr_level', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('A1'));
  @override
  List<GeneratedColumn> get $columns =>
      [id, canonicalMeaning, domain, cefrLevel];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'concepts';
  @override
  VerificationContext validateIntegrity(Insertable<Concept> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('canonical_meaning')) {
      context.handle(
          _canonicalMeaningMeta,
          canonicalMeaning.isAcceptableOrUnknown(
              data['canonical_meaning']!, _canonicalMeaningMeta));
    } else if (isInserting) {
      context.missing(_canonicalMeaningMeta);
    }
    if (data.containsKey('domain')) {
      context.handle(_domainMeta,
          domain.isAcceptableOrUnknown(data['domain']!, _domainMeta));
    } else if (isInserting) {
      context.missing(_domainMeta);
    }
    if (data.containsKey('cefr_level')) {
      context.handle(_cefrLevelMeta,
          cefrLevel.isAcceptableOrUnknown(data['cefr_level']!, _cefrLevelMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Concept map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Concept(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      canonicalMeaning: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}canonical_meaning'])!,
      domain: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}domain'])!,
      cefrLevel: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}cefr_level'])!,
    );
  }

  @override
  $ConceptsTable createAlias(String alias) {
    return $ConceptsTable(attachedDatabase, alias);
  }
}

class Concept extends DataClass implements Insertable<Concept> {
  /// Stable semantic key or UUID (e.g., 'concept_place_of_writing').
  final String id;

  /// Concise internal English gloss used for authoring and QA.
  final String canonicalMeaning;

  /// Thematic domain ('greeting', 'souk', 'salah', 'root_family', 'cafe', etc.).
  final String domain;

  /// CEFR difficulty level ('A1', 'A2', 'B1', 'B2', 'C1').
  final String cefrLevel;
  const Concept(
      {required this.id,
      required this.canonicalMeaning,
      required this.domain,
      required this.cefrLevel});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['canonical_meaning'] = Variable<String>(canonicalMeaning);
    map['domain'] = Variable<String>(domain);
    map['cefr_level'] = Variable<String>(cefrLevel);
    return map;
  }

  ConceptsCompanion toCompanion(bool nullToAbsent) {
    return ConceptsCompanion(
      id: Value(id),
      canonicalMeaning: Value(canonicalMeaning),
      domain: Value(domain),
      cefrLevel: Value(cefrLevel),
    );
  }

  factory Concept.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Concept(
      id: serializer.fromJson<String>(json['id']),
      canonicalMeaning: serializer.fromJson<String>(json['canonicalMeaning']),
      domain: serializer.fromJson<String>(json['domain']),
      cefrLevel: serializer.fromJson<String>(json['cefrLevel']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'canonicalMeaning': serializer.toJson<String>(canonicalMeaning),
      'domain': serializer.toJson<String>(domain),
      'cefrLevel': serializer.toJson<String>(cefrLevel),
    };
  }

  Concept copyWith(
          {String? id,
          String? canonicalMeaning,
          String? domain,
          String? cefrLevel}) =>
      Concept(
        id: id ?? this.id,
        canonicalMeaning: canonicalMeaning ?? this.canonicalMeaning,
        domain: domain ?? this.domain,
        cefrLevel: cefrLevel ?? this.cefrLevel,
      );
  Concept copyWithCompanion(ConceptsCompanion data) {
    return Concept(
      id: data.id.present ? data.id.value : this.id,
      canonicalMeaning: data.canonicalMeaning.present
          ? data.canonicalMeaning.value
          : this.canonicalMeaning,
      domain: data.domain.present ? data.domain.value : this.domain,
      cefrLevel: data.cefrLevel.present ? data.cefrLevel.value : this.cefrLevel,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Concept(')
          ..write('id: $id, ')
          ..write('canonicalMeaning: $canonicalMeaning, ')
          ..write('domain: $domain, ')
          ..write('cefrLevel: $cefrLevel')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, canonicalMeaning, domain, cefrLevel);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Concept &&
          other.id == this.id &&
          other.canonicalMeaning == this.canonicalMeaning &&
          other.domain == this.domain &&
          other.cefrLevel == this.cefrLevel);
}

class ConceptsCompanion extends UpdateCompanion<Concept> {
  final Value<String> id;
  final Value<String> canonicalMeaning;
  final Value<String> domain;
  final Value<String> cefrLevel;
  final Value<int> rowid;
  const ConceptsCompanion({
    this.id = const Value.absent(),
    this.canonicalMeaning = const Value.absent(),
    this.domain = const Value.absent(),
    this.cefrLevel = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ConceptsCompanion.insert({
    required String id,
    required String canonicalMeaning,
    required String domain,
    this.cefrLevel = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        canonicalMeaning = Value(canonicalMeaning),
        domain = Value(domain);
  static Insertable<Concept> custom({
    Expression<String>? id,
    Expression<String>? canonicalMeaning,
    Expression<String>? domain,
    Expression<String>? cefrLevel,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (canonicalMeaning != null) 'canonical_meaning': canonicalMeaning,
      if (domain != null) 'domain': domain,
      if (cefrLevel != null) 'cefr_level': cefrLevel,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ConceptsCompanion copyWith(
      {Value<String>? id,
      Value<String>? canonicalMeaning,
      Value<String>? domain,
      Value<String>? cefrLevel,
      Value<int>? rowid}) {
    return ConceptsCompanion(
      id: id ?? this.id,
      canonicalMeaning: canonicalMeaning ?? this.canonicalMeaning,
      domain: domain ?? this.domain,
      cefrLevel: cefrLevel ?? this.cefrLevel,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (canonicalMeaning.present) {
      map['canonical_meaning'] = Variable<String>(canonicalMeaning.value);
    }
    if (domain.present) {
      map['domain'] = Variable<String>(domain.value);
    }
    if (cefrLevel.present) {
      map['cefr_level'] = Variable<String>(cefrLevel.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConceptsCompanion(')
          ..write('id: $id, ')
          ..write('canonicalMeaning: $canonicalMeaning, ')
          ..write('domain: $domain, ')
          ..write('cefrLevel: $cefrLevel, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LexemesTable extends Lexemes with TableInfo<$LexemesTable, Lexeme> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LexemesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _conceptIdMeta =
      const VerificationMeta('conceptId');
  @override
  late final GeneratedColumn<String> conceptId = GeneratedColumn<String>(
      'concept_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES concepts (id)'));
  static const VerificationMeta _registerIdMeta =
      const VerificationMeta('registerId');
  @override
  late final GeneratedColumn<String> registerId = GeneratedColumn<String>(
      'register_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES registers (id)'));
  static const VerificationMeta _writtenFormMeta =
      const VerificationMeta('writtenForm');
  @override
  late final GeneratedColumn<String> writtenForm = GeneratedColumn<String>(
      'written_form', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _vocalizedFormMeta =
      const VerificationMeta('vocalizedForm');
  @override
  late final GeneratedColumn<String> vocalizedForm = GeneratedColumn<String>(
      'vocalized_form', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _transliterationMeta =
      const VerificationMeta('transliteration');
  @override
  late final GeneratedColumn<String> transliteration = GeneratedColumn<String>(
      'transliteration', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _bridgeGlossJsonMeta =
      const VerificationMeta('bridgeGlossJson');
  @override
  late final GeneratedColumn<String> bridgeGlossJson = GeneratedColumn<String>(
      'bridge_gloss_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _rootIdMeta = const VerificationMeta('rootId');
  @override
  late final GeneratedColumn<String> rootId = GeneratedColumn<String>(
      'root_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES arabic_roots (id)'));
  static const VerificationMeta _waznIdMeta = const VerificationMeta('waznId');
  @override
  late final GeneratedColumn<String> waznId = GeneratedColumn<String>(
      'wazn_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES wazn_patterns (id)'));
  static const VerificationMeta _audioAssetIdMeta =
      const VerificationMeta('audioAssetId');
  @override
  late final GeneratedColumn<String> audioAssetId = GeneratedColumn<String>(
      'audio_asset_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        conceptId,
        registerId,
        writtenForm,
        vocalizedForm,
        transliteration,
        bridgeGlossJson,
        rootId,
        waznId,
        audioAssetId
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lexemes';
  @override
  VerificationContext validateIntegrity(Insertable<Lexeme> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('concept_id')) {
      context.handle(_conceptIdMeta,
          conceptId.isAcceptableOrUnknown(data['concept_id']!, _conceptIdMeta));
    } else if (isInserting) {
      context.missing(_conceptIdMeta);
    }
    if (data.containsKey('register_id')) {
      context.handle(
          _registerIdMeta,
          registerId.isAcceptableOrUnknown(
              data['register_id']!, _registerIdMeta));
    } else if (isInserting) {
      context.missing(_registerIdMeta);
    }
    if (data.containsKey('written_form')) {
      context.handle(
          _writtenFormMeta,
          writtenForm.isAcceptableOrUnknown(
              data['written_form']!, _writtenFormMeta));
    } else if (isInserting) {
      context.missing(_writtenFormMeta);
    }
    if (data.containsKey('vocalized_form')) {
      context.handle(
          _vocalizedFormMeta,
          vocalizedForm.isAcceptableOrUnknown(
              data['vocalized_form']!, _vocalizedFormMeta));
    } else if (isInserting) {
      context.missing(_vocalizedFormMeta);
    }
    if (data.containsKey('transliteration')) {
      context.handle(
          _transliterationMeta,
          transliteration.isAcceptableOrUnknown(
              data['transliteration']!, _transliterationMeta));
    } else if (isInserting) {
      context.missing(_transliterationMeta);
    }
    if (data.containsKey('bridge_gloss_json')) {
      context.handle(
          _bridgeGlossJsonMeta,
          bridgeGlossJson.isAcceptableOrUnknown(
              data['bridge_gloss_json']!, _bridgeGlossJsonMeta));
    } else if (isInserting) {
      context.missing(_bridgeGlossJsonMeta);
    }
    if (data.containsKey('root_id')) {
      context.handle(_rootIdMeta,
          rootId.isAcceptableOrUnknown(data['root_id']!, _rootIdMeta));
    }
    if (data.containsKey('wazn_id')) {
      context.handle(_waznIdMeta,
          waznId.isAcceptableOrUnknown(data['wazn_id']!, _waznIdMeta));
    }
    if (data.containsKey('audio_asset_id')) {
      context.handle(
          _audioAssetIdMeta,
          audioAssetId.isAcceptableOrUnknown(
              data['audio_asset_id']!, _audioAssetIdMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Lexeme map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Lexeme(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      conceptId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}concept_id'])!,
      registerId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}register_id'])!,
      writtenForm: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}written_form'])!,
      vocalizedForm: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}vocalized_form'])!,
      transliteration: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}transliteration'])!,
      bridgeGlossJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}bridge_gloss_json'])!,
      rootId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}root_id']),
      waznId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}wazn_id']),
      audioAssetId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}audio_asset_id']),
    );
  }

  @override
  $LexemesTable createAlias(String alias) {
    return $LexemesTable(attachedDatabase, alias);
  }
}

class Lexeme extends DataClass implements Insertable<Lexeme> {
  /// Stable UUID or deterministic key (e.g., 'lex_ar_lev_office').
  final String id;

  /// Semantic anchor shared across dialects and bridge languages.
  final String conceptId;

  /// Target register owning this exact form and pronunciation.
  final String registerId;

  /// Standard unvocalized form.
  final String writtenForm;

  /// Fully vocalized form with diacritics / tashkeel used for learning and TTS hashing.
  final String vocalizedForm;

  /// Phonetic transliteration appropriate to the register.
  final String transliteration;

  /// JSON map of bridge-language glosses: {"fa": "...", "ur": "...", "en": "..."}.
  final String bridgeGlossJson;

  /// Optional Arabic consonantal root reference (null for non-Semitic or particle forms).
  final String? rootId;

  /// Optional morphological wazn pattern reference.
  final String? waznId;

  /// Optional reference to a canonical pre-synthesized audio asset ID (kept FK-free to avoid cycles).
  final String? audioAssetId;
  const Lexeme(
      {required this.id,
      required this.conceptId,
      required this.registerId,
      required this.writtenForm,
      required this.vocalizedForm,
      required this.transliteration,
      required this.bridgeGlossJson,
      this.rootId,
      this.waznId,
      this.audioAssetId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['concept_id'] = Variable<String>(conceptId);
    map['register_id'] = Variable<String>(registerId);
    map['written_form'] = Variable<String>(writtenForm);
    map['vocalized_form'] = Variable<String>(vocalizedForm);
    map['transliteration'] = Variable<String>(transliteration);
    map['bridge_gloss_json'] = Variable<String>(bridgeGlossJson);
    if (!nullToAbsent || rootId != null) {
      map['root_id'] = Variable<String>(rootId);
    }
    if (!nullToAbsent || waznId != null) {
      map['wazn_id'] = Variable<String>(waznId);
    }
    if (!nullToAbsent || audioAssetId != null) {
      map['audio_asset_id'] = Variable<String>(audioAssetId);
    }
    return map;
  }

  LexemesCompanion toCompanion(bool nullToAbsent) {
    return LexemesCompanion(
      id: Value(id),
      conceptId: Value(conceptId),
      registerId: Value(registerId),
      writtenForm: Value(writtenForm),
      vocalizedForm: Value(vocalizedForm),
      transliteration: Value(transliteration),
      bridgeGlossJson: Value(bridgeGlossJson),
      rootId:
          rootId == null && nullToAbsent ? const Value.absent() : Value(rootId),
      waznId:
          waznId == null && nullToAbsent ? const Value.absent() : Value(waznId),
      audioAssetId: audioAssetId == null && nullToAbsent
          ? const Value.absent()
          : Value(audioAssetId),
    );
  }

  factory Lexeme.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Lexeme(
      id: serializer.fromJson<String>(json['id']),
      conceptId: serializer.fromJson<String>(json['conceptId']),
      registerId: serializer.fromJson<String>(json['registerId']),
      writtenForm: serializer.fromJson<String>(json['writtenForm']),
      vocalizedForm: serializer.fromJson<String>(json['vocalizedForm']),
      transliteration: serializer.fromJson<String>(json['transliteration']),
      bridgeGlossJson: serializer.fromJson<String>(json['bridgeGlossJson']),
      rootId: serializer.fromJson<String?>(json['rootId']),
      waznId: serializer.fromJson<String?>(json['waznId']),
      audioAssetId: serializer.fromJson<String?>(json['audioAssetId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'conceptId': serializer.toJson<String>(conceptId),
      'registerId': serializer.toJson<String>(registerId),
      'writtenForm': serializer.toJson<String>(writtenForm),
      'vocalizedForm': serializer.toJson<String>(vocalizedForm),
      'transliteration': serializer.toJson<String>(transliteration),
      'bridgeGlossJson': serializer.toJson<String>(bridgeGlossJson),
      'rootId': serializer.toJson<String?>(rootId),
      'waznId': serializer.toJson<String?>(waznId),
      'audioAssetId': serializer.toJson<String?>(audioAssetId),
    };
  }

  Lexeme copyWith(
          {String? id,
          String? conceptId,
          String? registerId,
          String? writtenForm,
          String? vocalizedForm,
          String? transliteration,
          String? bridgeGlossJson,
          Value<String?> rootId = const Value.absent(),
          Value<String?> waznId = const Value.absent(),
          Value<String?> audioAssetId = const Value.absent()}) =>
      Lexeme(
        id: id ?? this.id,
        conceptId: conceptId ?? this.conceptId,
        registerId: registerId ?? this.registerId,
        writtenForm: writtenForm ?? this.writtenForm,
        vocalizedForm: vocalizedForm ?? this.vocalizedForm,
        transliteration: transliteration ?? this.transliteration,
        bridgeGlossJson: bridgeGlossJson ?? this.bridgeGlossJson,
        rootId: rootId.present ? rootId.value : this.rootId,
        waznId: waznId.present ? waznId.value : this.waznId,
        audioAssetId:
            audioAssetId.present ? audioAssetId.value : this.audioAssetId,
      );
  Lexeme copyWithCompanion(LexemesCompanion data) {
    return Lexeme(
      id: data.id.present ? data.id.value : this.id,
      conceptId: data.conceptId.present ? data.conceptId.value : this.conceptId,
      registerId:
          data.registerId.present ? data.registerId.value : this.registerId,
      writtenForm:
          data.writtenForm.present ? data.writtenForm.value : this.writtenForm,
      vocalizedForm: data.vocalizedForm.present
          ? data.vocalizedForm.value
          : this.vocalizedForm,
      transliteration: data.transliteration.present
          ? data.transliteration.value
          : this.transliteration,
      bridgeGlossJson: data.bridgeGlossJson.present
          ? data.bridgeGlossJson.value
          : this.bridgeGlossJson,
      rootId: data.rootId.present ? data.rootId.value : this.rootId,
      waznId: data.waznId.present ? data.waznId.value : this.waznId,
      audioAssetId: data.audioAssetId.present
          ? data.audioAssetId.value
          : this.audioAssetId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Lexeme(')
          ..write('id: $id, ')
          ..write('conceptId: $conceptId, ')
          ..write('registerId: $registerId, ')
          ..write('writtenForm: $writtenForm, ')
          ..write('vocalizedForm: $vocalizedForm, ')
          ..write('transliteration: $transliteration, ')
          ..write('bridgeGlossJson: $bridgeGlossJson, ')
          ..write('rootId: $rootId, ')
          ..write('waznId: $waznId, ')
          ..write('audioAssetId: $audioAssetId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      conceptId,
      registerId,
      writtenForm,
      vocalizedForm,
      transliteration,
      bridgeGlossJson,
      rootId,
      waznId,
      audioAssetId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Lexeme &&
          other.id == this.id &&
          other.conceptId == this.conceptId &&
          other.registerId == this.registerId &&
          other.writtenForm == this.writtenForm &&
          other.vocalizedForm == this.vocalizedForm &&
          other.transliteration == this.transliteration &&
          other.bridgeGlossJson == this.bridgeGlossJson &&
          other.rootId == this.rootId &&
          other.waznId == this.waznId &&
          other.audioAssetId == this.audioAssetId);
}

class LexemesCompanion extends UpdateCompanion<Lexeme> {
  final Value<String> id;
  final Value<String> conceptId;
  final Value<String> registerId;
  final Value<String> writtenForm;
  final Value<String> vocalizedForm;
  final Value<String> transliteration;
  final Value<String> bridgeGlossJson;
  final Value<String?> rootId;
  final Value<String?> waznId;
  final Value<String?> audioAssetId;
  final Value<int> rowid;
  const LexemesCompanion({
    this.id = const Value.absent(),
    this.conceptId = const Value.absent(),
    this.registerId = const Value.absent(),
    this.writtenForm = const Value.absent(),
    this.vocalizedForm = const Value.absent(),
    this.transliteration = const Value.absent(),
    this.bridgeGlossJson = const Value.absent(),
    this.rootId = const Value.absent(),
    this.waznId = const Value.absent(),
    this.audioAssetId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LexemesCompanion.insert({
    required String id,
    required String conceptId,
    required String registerId,
    required String writtenForm,
    required String vocalizedForm,
    required String transliteration,
    required String bridgeGlossJson,
    this.rootId = const Value.absent(),
    this.waznId = const Value.absent(),
    this.audioAssetId = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        conceptId = Value(conceptId),
        registerId = Value(registerId),
        writtenForm = Value(writtenForm),
        vocalizedForm = Value(vocalizedForm),
        transliteration = Value(transliteration),
        bridgeGlossJson = Value(bridgeGlossJson);
  static Insertable<Lexeme> custom({
    Expression<String>? id,
    Expression<String>? conceptId,
    Expression<String>? registerId,
    Expression<String>? writtenForm,
    Expression<String>? vocalizedForm,
    Expression<String>? transliteration,
    Expression<String>? bridgeGlossJson,
    Expression<String>? rootId,
    Expression<String>? waznId,
    Expression<String>? audioAssetId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (conceptId != null) 'concept_id': conceptId,
      if (registerId != null) 'register_id': registerId,
      if (writtenForm != null) 'written_form': writtenForm,
      if (vocalizedForm != null) 'vocalized_form': vocalizedForm,
      if (transliteration != null) 'transliteration': transliteration,
      if (bridgeGlossJson != null) 'bridge_gloss_json': bridgeGlossJson,
      if (rootId != null) 'root_id': rootId,
      if (waznId != null) 'wazn_id': waznId,
      if (audioAssetId != null) 'audio_asset_id': audioAssetId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LexemesCompanion copyWith(
      {Value<String>? id,
      Value<String>? conceptId,
      Value<String>? registerId,
      Value<String>? writtenForm,
      Value<String>? vocalizedForm,
      Value<String>? transliteration,
      Value<String>? bridgeGlossJson,
      Value<String?>? rootId,
      Value<String?>? waznId,
      Value<String?>? audioAssetId,
      Value<int>? rowid}) {
    return LexemesCompanion(
      id: id ?? this.id,
      conceptId: conceptId ?? this.conceptId,
      registerId: registerId ?? this.registerId,
      writtenForm: writtenForm ?? this.writtenForm,
      vocalizedForm: vocalizedForm ?? this.vocalizedForm,
      transliteration: transliteration ?? this.transliteration,
      bridgeGlossJson: bridgeGlossJson ?? this.bridgeGlossJson,
      rootId: rootId ?? this.rootId,
      waznId: waznId ?? this.waznId,
      audioAssetId: audioAssetId ?? this.audioAssetId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (conceptId.present) {
      map['concept_id'] = Variable<String>(conceptId.value);
    }
    if (registerId.present) {
      map['register_id'] = Variable<String>(registerId.value);
    }
    if (writtenForm.present) {
      map['written_form'] = Variable<String>(writtenForm.value);
    }
    if (vocalizedForm.present) {
      map['vocalized_form'] = Variable<String>(vocalizedForm.value);
    }
    if (transliteration.present) {
      map['transliteration'] = Variable<String>(transliteration.value);
    }
    if (bridgeGlossJson.present) {
      map['bridge_gloss_json'] = Variable<String>(bridgeGlossJson.value);
    }
    if (rootId.present) {
      map['root_id'] = Variable<String>(rootId.value);
    }
    if (waznId.present) {
      map['wazn_id'] = Variable<String>(waznId.value);
    }
    if (audioAssetId.present) {
      map['audio_asset_id'] = Variable<String>(audioAssetId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LexemesCompanion(')
          ..write('id: $id, ')
          ..write('conceptId: $conceptId, ')
          ..write('registerId: $registerId, ')
          ..write('writtenForm: $writtenForm, ')
          ..write('vocalizedForm: $vocalizedForm, ')
          ..write('transliteration: $transliteration, ')
          ..write('bridgeGlossJson: $bridgeGlossJson, ')
          ..write('rootId: $rootId, ')
          ..write('waznId: $waznId, ')
          ..write('audioAssetId: $audioAssetId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GrammarExplanationsTable extends GrammarExplanations
    with TableInfo<$GrammarExplanationsTable, GrammarExplanation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GrammarExplanationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _targetRegisterIdMeta =
      const VerificationMeta('targetRegisterId');
  @override
  late final GeneratedColumn<String> targetRegisterId = GeneratedColumn<String>(
      'target_register_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES registers (id)'));
  static const VerificationMeta _bridgeLanguageCodeMeta =
      const VerificationMeta('bridgeLanguageCode');
  @override
  late final GeneratedColumn<String> bridgeLanguageCode =
      GeneratedColumn<String>('bridge_language_code', aliasedName, false,
          type: DriftSqlType.string,
          requiredDuringInsert: true,
          defaultConstraints: GeneratedColumn.constraintIsAlways(
              'REFERENCES languages (code)'));
  static const VerificationMeta _ruleKeyMeta =
      const VerificationMeta('ruleKey');
  @override
  late final GeneratedColumn<String> ruleKey = GeneratedColumn<String>(
      'rule_key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _bodyMarkdownMeta =
      const VerificationMeta('bodyMarkdown');
  @override
  late final GeneratedColumn<String> bodyMarkdown = GeneratedColumn<String>(
      'body_markdown', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _examplesJsonMeta =
      const VerificationMeta('examplesJson');
  @override
  late final GeneratedColumn<String> examplesJson = GeneratedColumn<String>(
      'examples_json', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('[]'));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        targetRegisterId,
        bridgeLanguageCode,
        ruleKey,
        title,
        bodyMarkdown,
        examplesJson
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'grammar_explanations';
  @override
  VerificationContext validateIntegrity(Insertable<GrammarExplanation> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('target_register_id')) {
      context.handle(
          _targetRegisterIdMeta,
          targetRegisterId.isAcceptableOrUnknown(
              data['target_register_id']!, _targetRegisterIdMeta));
    } else if (isInserting) {
      context.missing(_targetRegisterIdMeta);
    }
    if (data.containsKey('bridge_language_code')) {
      context.handle(
          _bridgeLanguageCodeMeta,
          bridgeLanguageCode.isAcceptableOrUnknown(
              data['bridge_language_code']!, _bridgeLanguageCodeMeta));
    } else if (isInserting) {
      context.missing(_bridgeLanguageCodeMeta);
    }
    if (data.containsKey('rule_key')) {
      context.handle(_ruleKeyMeta,
          ruleKey.isAcceptableOrUnknown(data['rule_key']!, _ruleKeyMeta));
    } else if (isInserting) {
      context.missing(_ruleKeyMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('body_markdown')) {
      context.handle(
          _bodyMarkdownMeta,
          bodyMarkdown.isAcceptableOrUnknown(
              data['body_markdown']!, _bodyMarkdownMeta));
    } else if (isInserting) {
      context.missing(_bodyMarkdownMeta);
    }
    if (data.containsKey('examples_json')) {
      context.handle(
          _examplesJsonMeta,
          examplesJson.isAcceptableOrUnknown(
              data['examples_json']!, _examplesJsonMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GrammarExplanation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GrammarExplanation(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      targetRegisterId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}target_register_id'])!,
      bridgeLanguageCode: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}bridge_language_code'])!,
      ruleKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}rule_key'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      bodyMarkdown: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}body_markdown'])!,
      examplesJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}examples_json'])!,
    );
  }

  @override
  $GrammarExplanationsTable createAlias(String alias) {
    return $GrammarExplanationsTable(attachedDatabase, alias);
  }
}

class GrammarExplanation extends DataClass
    implements Insertable<GrammarExplanation> {
  /// Stable ID or UUID.
  final String id;

  /// Register whose grammatical rule is being explained.
  final String targetRegisterId;

  /// Native language in which the explanation is authored (never forced through English).
  final String bridgeLanguageCode;

  /// Logical rule identifier (e.g., 'wazn_mafal_place', 'lev_bi_present').
  final String ruleKey;

  /// Localized headline in the bridge language.
  final String title;

  /// Markdown explanation written for speakers of bridgeLanguageCode.
  final String bodyMarkdown;

  /// JSON list of paired examples in target register and bridge language.
  final String examplesJson;
  const GrammarExplanation(
      {required this.id,
      required this.targetRegisterId,
      required this.bridgeLanguageCode,
      required this.ruleKey,
      required this.title,
      required this.bodyMarkdown,
      required this.examplesJson});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['target_register_id'] = Variable<String>(targetRegisterId);
    map['bridge_language_code'] = Variable<String>(bridgeLanguageCode);
    map['rule_key'] = Variable<String>(ruleKey);
    map['title'] = Variable<String>(title);
    map['body_markdown'] = Variable<String>(bodyMarkdown);
    map['examples_json'] = Variable<String>(examplesJson);
    return map;
  }

  GrammarExplanationsCompanion toCompanion(bool nullToAbsent) {
    return GrammarExplanationsCompanion(
      id: Value(id),
      targetRegisterId: Value(targetRegisterId),
      bridgeLanguageCode: Value(bridgeLanguageCode),
      ruleKey: Value(ruleKey),
      title: Value(title),
      bodyMarkdown: Value(bodyMarkdown),
      examplesJson: Value(examplesJson),
    );
  }

  factory GrammarExplanation.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GrammarExplanation(
      id: serializer.fromJson<String>(json['id']),
      targetRegisterId: serializer.fromJson<String>(json['targetRegisterId']),
      bridgeLanguageCode:
          serializer.fromJson<String>(json['bridgeLanguageCode']),
      ruleKey: serializer.fromJson<String>(json['ruleKey']),
      title: serializer.fromJson<String>(json['title']),
      bodyMarkdown: serializer.fromJson<String>(json['bodyMarkdown']),
      examplesJson: serializer.fromJson<String>(json['examplesJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'targetRegisterId': serializer.toJson<String>(targetRegisterId),
      'bridgeLanguageCode': serializer.toJson<String>(bridgeLanguageCode),
      'ruleKey': serializer.toJson<String>(ruleKey),
      'title': serializer.toJson<String>(title),
      'bodyMarkdown': serializer.toJson<String>(bodyMarkdown),
      'examplesJson': serializer.toJson<String>(examplesJson),
    };
  }

  GrammarExplanation copyWith(
          {String? id,
          String? targetRegisterId,
          String? bridgeLanguageCode,
          String? ruleKey,
          String? title,
          String? bodyMarkdown,
          String? examplesJson}) =>
      GrammarExplanation(
        id: id ?? this.id,
        targetRegisterId: targetRegisterId ?? this.targetRegisterId,
        bridgeLanguageCode: bridgeLanguageCode ?? this.bridgeLanguageCode,
        ruleKey: ruleKey ?? this.ruleKey,
        title: title ?? this.title,
        bodyMarkdown: bodyMarkdown ?? this.bodyMarkdown,
        examplesJson: examplesJson ?? this.examplesJson,
      );
  GrammarExplanation copyWithCompanion(GrammarExplanationsCompanion data) {
    return GrammarExplanation(
      id: data.id.present ? data.id.value : this.id,
      targetRegisterId: data.targetRegisterId.present
          ? data.targetRegisterId.value
          : this.targetRegisterId,
      bridgeLanguageCode: data.bridgeLanguageCode.present
          ? data.bridgeLanguageCode.value
          : this.bridgeLanguageCode,
      ruleKey: data.ruleKey.present ? data.ruleKey.value : this.ruleKey,
      title: data.title.present ? data.title.value : this.title,
      bodyMarkdown: data.bodyMarkdown.present
          ? data.bodyMarkdown.value
          : this.bodyMarkdown,
      examplesJson: data.examplesJson.present
          ? data.examplesJson.value
          : this.examplesJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GrammarExplanation(')
          ..write('id: $id, ')
          ..write('targetRegisterId: $targetRegisterId, ')
          ..write('bridgeLanguageCode: $bridgeLanguageCode, ')
          ..write('ruleKey: $ruleKey, ')
          ..write('title: $title, ')
          ..write('bodyMarkdown: $bodyMarkdown, ')
          ..write('examplesJson: $examplesJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, targetRegisterId, bridgeLanguageCode,
      ruleKey, title, bodyMarkdown, examplesJson);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GrammarExplanation &&
          other.id == this.id &&
          other.targetRegisterId == this.targetRegisterId &&
          other.bridgeLanguageCode == this.bridgeLanguageCode &&
          other.ruleKey == this.ruleKey &&
          other.title == this.title &&
          other.bodyMarkdown == this.bodyMarkdown &&
          other.examplesJson == this.examplesJson);
}

class GrammarExplanationsCompanion extends UpdateCompanion<GrammarExplanation> {
  final Value<String> id;
  final Value<String> targetRegisterId;
  final Value<String> bridgeLanguageCode;
  final Value<String> ruleKey;
  final Value<String> title;
  final Value<String> bodyMarkdown;
  final Value<String> examplesJson;
  final Value<int> rowid;
  const GrammarExplanationsCompanion({
    this.id = const Value.absent(),
    this.targetRegisterId = const Value.absent(),
    this.bridgeLanguageCode = const Value.absent(),
    this.ruleKey = const Value.absent(),
    this.title = const Value.absent(),
    this.bodyMarkdown = const Value.absent(),
    this.examplesJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GrammarExplanationsCompanion.insert({
    required String id,
    required String targetRegisterId,
    required String bridgeLanguageCode,
    required String ruleKey,
    required String title,
    required String bodyMarkdown,
    this.examplesJson = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        targetRegisterId = Value(targetRegisterId),
        bridgeLanguageCode = Value(bridgeLanguageCode),
        ruleKey = Value(ruleKey),
        title = Value(title),
        bodyMarkdown = Value(bodyMarkdown);
  static Insertable<GrammarExplanation> custom({
    Expression<String>? id,
    Expression<String>? targetRegisterId,
    Expression<String>? bridgeLanguageCode,
    Expression<String>? ruleKey,
    Expression<String>? title,
    Expression<String>? bodyMarkdown,
    Expression<String>? examplesJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (targetRegisterId != null) 'target_register_id': targetRegisterId,
      if (bridgeLanguageCode != null)
        'bridge_language_code': bridgeLanguageCode,
      if (ruleKey != null) 'rule_key': ruleKey,
      if (title != null) 'title': title,
      if (bodyMarkdown != null) 'body_markdown': bodyMarkdown,
      if (examplesJson != null) 'examples_json': examplesJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GrammarExplanationsCompanion copyWith(
      {Value<String>? id,
      Value<String>? targetRegisterId,
      Value<String>? bridgeLanguageCode,
      Value<String>? ruleKey,
      Value<String>? title,
      Value<String>? bodyMarkdown,
      Value<String>? examplesJson,
      Value<int>? rowid}) {
    return GrammarExplanationsCompanion(
      id: id ?? this.id,
      targetRegisterId: targetRegisterId ?? this.targetRegisterId,
      bridgeLanguageCode: bridgeLanguageCode ?? this.bridgeLanguageCode,
      ruleKey: ruleKey ?? this.ruleKey,
      title: title ?? this.title,
      bodyMarkdown: bodyMarkdown ?? this.bodyMarkdown,
      examplesJson: examplesJson ?? this.examplesJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (targetRegisterId.present) {
      map['target_register_id'] = Variable<String>(targetRegisterId.value);
    }
    if (bridgeLanguageCode.present) {
      map['bridge_language_code'] = Variable<String>(bridgeLanguageCode.value);
    }
    if (ruleKey.present) {
      map['rule_key'] = Variable<String>(ruleKey.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (bodyMarkdown.present) {
      map['body_markdown'] = Variable<String>(bodyMarkdown.value);
    }
    if (examplesJson.present) {
      map['examples_json'] = Variable<String>(examplesJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GrammarExplanationsCompanion(')
          ..write('id: $id, ')
          ..write('targetRegisterId: $targetRegisterId, ')
          ..write('bridgeLanguageCode: $bridgeLanguageCode, ')
          ..write('ruleKey: $ruleKey, ')
          ..write('title: $title, ')
          ..write('bodyMarkdown: $bodyMarkdown, ')
          ..write('examplesJson: $examplesJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CoursesTable extends Courses with TableInfo<$CoursesTable, Course> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CoursesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _targetRegisterIdMeta =
      const VerificationMeta('targetRegisterId');
  @override
  late final GeneratedColumn<String> targetRegisterId = GeneratedColumn<String>(
      'target_register_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES registers (id)'));
  static const VerificationMeta _bridgeLanguageCodeMeta =
      const VerificationMeta('bridgeLanguageCode');
  @override
  late final GeneratedColumn<String> bridgeLanguageCode =
      GeneratedColumn<String>('bridge_language_code', aliasedName, false,
          type: DriftSqlType.string,
          requiredDuringInsert: true,
          defaultConstraints: GeneratedColumn.constraintIsAlways(
              'REFERENCES languages (code)'));
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _versionMeta =
      const VerificationMeta('version');
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
      'version', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _isPublishedMeta =
      const VerificationMeta('isPublished');
  @override
  late final GeneratedColumn<bool> isPublished = GeneratedColumn<bool>(
      'is_published', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_published" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns =>
      [id, targetRegisterId, bridgeLanguageCode, title, version, isPublished];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'courses';
  @override
  VerificationContext validateIntegrity(Insertable<Course> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('target_register_id')) {
      context.handle(
          _targetRegisterIdMeta,
          targetRegisterId.isAcceptableOrUnknown(
              data['target_register_id']!, _targetRegisterIdMeta));
    } else if (isInserting) {
      context.missing(_targetRegisterIdMeta);
    }
    if (data.containsKey('bridge_language_code')) {
      context.handle(
          _bridgeLanguageCodeMeta,
          bridgeLanguageCode.isAcceptableOrUnknown(
              data['bridge_language_code']!, _bridgeLanguageCodeMeta));
    } else if (isInserting) {
      context.missing(_bridgeLanguageCodeMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('version')) {
      context.handle(_versionMeta,
          version.isAcceptableOrUnknown(data['version']!, _versionMeta));
    }
    if (data.containsKey('is_published')) {
      context.handle(
          _isPublishedMeta,
          isPublished.isAcceptableOrUnknown(
              data['is_published']!, _isPublishedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Course map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Course(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      targetRegisterId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}target_register_id'])!,
      bridgeLanguageCode: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}bridge_language_code'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      version: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}version'])!,
      isPublished: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_published'])!,
    );
  }

  @override
  $CoursesTable createAlias(String alias) {
    return $CoursesTable(attachedDatabase, alias);
  }
}

class Course extends DataClass implements Insertable<Course> {
  /// Stable ID (e.g., 'course_ar_lev_from_fa').
  final String id;

  /// Register being learned.
  final String targetRegisterId;

  /// Learner's instruction / bridge language.
  final String bridgeLanguageCode;

  /// Course title localized in bridgeLanguageCode.
  final String title;

  /// Monotonic content pack version for incremental pack updates.
  final int version;

  /// Whether this course is published for learners.
  final bool isPublished;
  const Course(
      {required this.id,
      required this.targetRegisterId,
      required this.bridgeLanguageCode,
      required this.title,
      required this.version,
      required this.isPublished});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['target_register_id'] = Variable<String>(targetRegisterId);
    map['bridge_language_code'] = Variable<String>(bridgeLanguageCode);
    map['title'] = Variable<String>(title);
    map['version'] = Variable<int>(version);
    map['is_published'] = Variable<bool>(isPublished);
    return map;
  }

  CoursesCompanion toCompanion(bool nullToAbsent) {
    return CoursesCompanion(
      id: Value(id),
      targetRegisterId: Value(targetRegisterId),
      bridgeLanguageCode: Value(bridgeLanguageCode),
      title: Value(title),
      version: Value(version),
      isPublished: Value(isPublished),
    );
  }

  factory Course.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Course(
      id: serializer.fromJson<String>(json['id']),
      targetRegisterId: serializer.fromJson<String>(json['targetRegisterId']),
      bridgeLanguageCode:
          serializer.fromJson<String>(json['bridgeLanguageCode']),
      title: serializer.fromJson<String>(json['title']),
      version: serializer.fromJson<int>(json['version']),
      isPublished: serializer.fromJson<bool>(json['isPublished']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'targetRegisterId': serializer.toJson<String>(targetRegisterId),
      'bridgeLanguageCode': serializer.toJson<String>(bridgeLanguageCode),
      'title': serializer.toJson<String>(title),
      'version': serializer.toJson<int>(version),
      'isPublished': serializer.toJson<bool>(isPublished),
    };
  }

  Course copyWith(
          {String? id,
          String? targetRegisterId,
          String? bridgeLanguageCode,
          String? title,
          int? version,
          bool? isPublished}) =>
      Course(
        id: id ?? this.id,
        targetRegisterId: targetRegisterId ?? this.targetRegisterId,
        bridgeLanguageCode: bridgeLanguageCode ?? this.bridgeLanguageCode,
        title: title ?? this.title,
        version: version ?? this.version,
        isPublished: isPublished ?? this.isPublished,
      );
  Course copyWithCompanion(CoursesCompanion data) {
    return Course(
      id: data.id.present ? data.id.value : this.id,
      targetRegisterId: data.targetRegisterId.present
          ? data.targetRegisterId.value
          : this.targetRegisterId,
      bridgeLanguageCode: data.bridgeLanguageCode.present
          ? data.bridgeLanguageCode.value
          : this.bridgeLanguageCode,
      title: data.title.present ? data.title.value : this.title,
      version: data.version.present ? data.version.value : this.version,
      isPublished:
          data.isPublished.present ? data.isPublished.value : this.isPublished,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Course(')
          ..write('id: $id, ')
          ..write('targetRegisterId: $targetRegisterId, ')
          ..write('bridgeLanguageCode: $bridgeLanguageCode, ')
          ..write('title: $title, ')
          ..write('version: $version, ')
          ..write('isPublished: $isPublished')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, targetRegisterId, bridgeLanguageCode, title, version, isPublished);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Course &&
          other.id == this.id &&
          other.targetRegisterId == this.targetRegisterId &&
          other.bridgeLanguageCode == this.bridgeLanguageCode &&
          other.title == this.title &&
          other.version == this.version &&
          other.isPublished == this.isPublished);
}

class CoursesCompanion extends UpdateCompanion<Course> {
  final Value<String> id;
  final Value<String> targetRegisterId;
  final Value<String> bridgeLanguageCode;
  final Value<String> title;
  final Value<int> version;
  final Value<bool> isPublished;
  final Value<int> rowid;
  const CoursesCompanion({
    this.id = const Value.absent(),
    this.targetRegisterId = const Value.absent(),
    this.bridgeLanguageCode = const Value.absent(),
    this.title = const Value.absent(),
    this.version = const Value.absent(),
    this.isPublished = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CoursesCompanion.insert({
    required String id,
    required String targetRegisterId,
    required String bridgeLanguageCode,
    required String title,
    this.version = const Value.absent(),
    this.isPublished = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        targetRegisterId = Value(targetRegisterId),
        bridgeLanguageCode = Value(bridgeLanguageCode),
        title = Value(title);
  static Insertable<Course> custom({
    Expression<String>? id,
    Expression<String>? targetRegisterId,
    Expression<String>? bridgeLanguageCode,
    Expression<String>? title,
    Expression<int>? version,
    Expression<bool>? isPublished,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (targetRegisterId != null) 'target_register_id': targetRegisterId,
      if (bridgeLanguageCode != null)
        'bridge_language_code': bridgeLanguageCode,
      if (title != null) 'title': title,
      if (version != null) 'version': version,
      if (isPublished != null) 'is_published': isPublished,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CoursesCompanion copyWith(
      {Value<String>? id,
      Value<String>? targetRegisterId,
      Value<String>? bridgeLanguageCode,
      Value<String>? title,
      Value<int>? version,
      Value<bool>? isPublished,
      Value<int>? rowid}) {
    return CoursesCompanion(
      id: id ?? this.id,
      targetRegisterId: targetRegisterId ?? this.targetRegisterId,
      bridgeLanguageCode: bridgeLanguageCode ?? this.bridgeLanguageCode,
      title: title ?? this.title,
      version: version ?? this.version,
      isPublished: isPublished ?? this.isPublished,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (targetRegisterId.present) {
      map['target_register_id'] = Variable<String>(targetRegisterId.value);
    }
    if (bridgeLanguageCode.present) {
      map['bridge_language_code'] = Variable<String>(bridgeLanguageCode.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (isPublished.present) {
      map['is_published'] = Variable<bool>(isPublished.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CoursesCompanion(')
          ..write('id: $id, ')
          ..write('targetRegisterId: $targetRegisterId, ')
          ..write('bridgeLanguageCode: $bridgeLanguageCode, ')
          ..write('title: $title, ')
          ..write('version: $version, ')
          ..write('isPublished: $isPublished, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UnitsTable extends Units with TableInfo<$UnitsTable, Unit> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UnitsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _courseIdMeta =
      const VerificationMeta('courseId');
  @override
  late final GeneratedColumn<String> courseId = GeneratedColumn<String>(
      'course_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES courses (id)'));
  static const VerificationMeta _orderIndexMeta =
      const VerificationMeta('orderIndex');
  @override
  late final GeneratedColumn<int> orderIndex = GeneratedColumn<int>(
      'order_index', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _cefrTagMeta =
      const VerificationMeta('cefrTag');
  @override
  late final GeneratedColumn<String> cefrTag = GeneratedColumn<String>(
      'cefr_tag', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('A1'));
  @override
  List<GeneratedColumn> get $columns =>
      [id, courseId, orderIndex, title, cefrTag];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'units';
  @override
  VerificationContext validateIntegrity(Insertable<Unit> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('course_id')) {
      context.handle(_courseIdMeta,
          courseId.isAcceptableOrUnknown(data['course_id']!, _courseIdMeta));
    } else if (isInserting) {
      context.missing(_courseIdMeta);
    }
    if (data.containsKey('order_index')) {
      context.handle(
          _orderIndexMeta,
          orderIndex.isAcceptableOrUnknown(
              data['order_index']!, _orderIndexMeta));
    } else if (isInserting) {
      context.missing(_orderIndexMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('cefr_tag')) {
      context.handle(_cefrTagMeta,
          cefrTag.isAcceptableOrUnknown(data['cefr_tag']!, _cefrTagMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Unit map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Unit(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      courseId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}course_id'])!,
      orderIndex: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}order_index'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      cefrTag: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}cefr_tag'])!,
    );
  }

  @override
  $UnitsTable createAlias(String alias) {
    return $UnitsTable(attachedDatabase, alias);
  }
}

class Unit extends DataClass implements Insertable<Unit> {
  /// Stable ID.
  final String id;

  /// Owning course ID.
  final String courseId;

  /// Zero-based ordering within the course.
  final int orderIndex;

  /// Unit title localized in the course's bridge language.
  final String title;

  /// Optional CEFR tag ('A1', 'A2', etc.).
  final String cefrTag;
  const Unit(
      {required this.id,
      required this.courseId,
      required this.orderIndex,
      required this.title,
      required this.cefrTag});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['course_id'] = Variable<String>(courseId);
    map['order_index'] = Variable<int>(orderIndex);
    map['title'] = Variable<String>(title);
    map['cefr_tag'] = Variable<String>(cefrTag);
    return map;
  }

  UnitsCompanion toCompanion(bool nullToAbsent) {
    return UnitsCompanion(
      id: Value(id),
      courseId: Value(courseId),
      orderIndex: Value(orderIndex),
      title: Value(title),
      cefrTag: Value(cefrTag),
    );
  }

  factory Unit.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Unit(
      id: serializer.fromJson<String>(json['id']),
      courseId: serializer.fromJson<String>(json['courseId']),
      orderIndex: serializer.fromJson<int>(json['orderIndex']),
      title: serializer.fromJson<String>(json['title']),
      cefrTag: serializer.fromJson<String>(json['cefrTag']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'courseId': serializer.toJson<String>(courseId),
      'orderIndex': serializer.toJson<int>(orderIndex),
      'title': serializer.toJson<String>(title),
      'cefrTag': serializer.toJson<String>(cefrTag),
    };
  }

  Unit copyWith(
          {String? id,
          String? courseId,
          int? orderIndex,
          String? title,
          String? cefrTag}) =>
      Unit(
        id: id ?? this.id,
        courseId: courseId ?? this.courseId,
        orderIndex: orderIndex ?? this.orderIndex,
        title: title ?? this.title,
        cefrTag: cefrTag ?? this.cefrTag,
      );
  Unit copyWithCompanion(UnitsCompanion data) {
    return Unit(
      id: data.id.present ? data.id.value : this.id,
      courseId: data.courseId.present ? data.courseId.value : this.courseId,
      orderIndex:
          data.orderIndex.present ? data.orderIndex.value : this.orderIndex,
      title: data.title.present ? data.title.value : this.title,
      cefrTag: data.cefrTag.present ? data.cefrTag.value : this.cefrTag,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Unit(')
          ..write('id: $id, ')
          ..write('courseId: $courseId, ')
          ..write('orderIndex: $orderIndex, ')
          ..write('title: $title, ')
          ..write('cefrTag: $cefrTag')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, courseId, orderIndex, title, cefrTag);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Unit &&
          other.id == this.id &&
          other.courseId == this.courseId &&
          other.orderIndex == this.orderIndex &&
          other.title == this.title &&
          other.cefrTag == this.cefrTag);
}

class UnitsCompanion extends UpdateCompanion<Unit> {
  final Value<String> id;
  final Value<String> courseId;
  final Value<int> orderIndex;
  final Value<String> title;
  final Value<String> cefrTag;
  final Value<int> rowid;
  const UnitsCompanion({
    this.id = const Value.absent(),
    this.courseId = const Value.absent(),
    this.orderIndex = const Value.absent(),
    this.title = const Value.absent(),
    this.cefrTag = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UnitsCompanion.insert({
    required String id,
    required String courseId,
    required int orderIndex,
    required String title,
    this.cefrTag = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        courseId = Value(courseId),
        orderIndex = Value(orderIndex),
        title = Value(title);
  static Insertable<Unit> custom({
    Expression<String>? id,
    Expression<String>? courseId,
    Expression<int>? orderIndex,
    Expression<String>? title,
    Expression<String>? cefrTag,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (courseId != null) 'course_id': courseId,
      if (orderIndex != null) 'order_index': orderIndex,
      if (title != null) 'title': title,
      if (cefrTag != null) 'cefr_tag': cefrTag,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UnitsCompanion copyWith(
      {Value<String>? id,
      Value<String>? courseId,
      Value<int>? orderIndex,
      Value<String>? title,
      Value<String>? cefrTag,
      Value<int>? rowid}) {
    return UnitsCompanion(
      id: id ?? this.id,
      courseId: courseId ?? this.courseId,
      orderIndex: orderIndex ?? this.orderIndex,
      title: title ?? this.title,
      cefrTag: cefrTag ?? this.cefrTag,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (courseId.present) {
      map['course_id'] = Variable<String>(courseId.value);
    }
    if (orderIndex.present) {
      map['order_index'] = Variable<int>(orderIndex.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (cefrTag.present) {
      map['cefr_tag'] = Variable<String>(cefrTag.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UnitsCompanion(')
          ..write('id: $id, ')
          ..write('courseId: $courseId, ')
          ..write('orderIndex: $orderIndex, ')
          ..write('title: $title, ')
          ..write('cefrTag: $cefrTag, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LessonsTable extends Lessons with TableInfo<$LessonsTable, Lesson> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LessonsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _unitIdMeta = const VerificationMeta('unitId');
  @override
  late final GeneratedColumn<String> unitId = GeneratedColumn<String>(
      'unit_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES units (id)'));
  static const VerificationMeta _orderIndexMeta =
      const VerificationMeta('orderIndex');
  @override
  late final GeneratedColumn<int> orderIndex = GeneratedColumn<int>(
      'order_index', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _lessonTypeMeta =
      const VerificationMeta('lessonType');
  @override
  late final GeneratedColumn<String> lessonType = GeneratedColumn<String>(
      'lesson_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _xpRewardMeta =
      const VerificationMeta('xpReward');
  @override
  late final GeneratedColumn<int> xpReward = GeneratedColumn<int>(
      'xp_reward', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(20));
  @override
  List<GeneratedColumn> get $columns =>
      [id, unitId, orderIndex, title, lessonType, xpReward];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lessons';
  @override
  VerificationContext validateIntegrity(Insertable<Lesson> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('unit_id')) {
      context.handle(_unitIdMeta,
          unitId.isAcceptableOrUnknown(data['unit_id']!, _unitIdMeta));
    } else if (isInserting) {
      context.missing(_unitIdMeta);
    }
    if (data.containsKey('order_index')) {
      context.handle(
          _orderIndexMeta,
          orderIndex.isAcceptableOrUnknown(
              data['order_index']!, _orderIndexMeta));
    } else if (isInserting) {
      context.missing(_orderIndexMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('lesson_type')) {
      context.handle(
          _lessonTypeMeta,
          lessonType.isAcceptableOrUnknown(
              data['lesson_type']!, _lessonTypeMeta));
    } else if (isInserting) {
      context.missing(_lessonTypeMeta);
    }
    if (data.containsKey('xp_reward')) {
      context.handle(_xpRewardMeta,
          xpReward.isAcceptableOrUnknown(data['xp_reward']!, _xpRewardMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Lesson map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Lesson(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      unitId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}unit_id'])!,
      orderIndex: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}order_index'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      lessonType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}lesson_type'])!,
      xpReward: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}xp_reward'])!,
    );
  }

  @override
  $LessonsTable createAlias(String alias) {
    return $LessonsTable(attachedDatabase, alias);
  }
}

class Lesson extends DataClass implements Insertable<Lesson> {
  /// Stable ID.
  final String id;

  /// Owning unit ID.
  final String unitId;

  /// Zero-based ordering within the unit.
  final int orderIndex;

  /// Lesson display title.
  final String title;

  /// One of: 'concept', 'drill', 'story', 'roleplay', 'checkpoint'.
  final String lessonType;

  /// Base XP awarded upon completing the lesson.
  final int xpReward;
  const Lesson(
      {required this.id,
      required this.unitId,
      required this.orderIndex,
      required this.title,
      required this.lessonType,
      required this.xpReward});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['unit_id'] = Variable<String>(unitId);
    map['order_index'] = Variable<int>(orderIndex);
    map['title'] = Variable<String>(title);
    map['lesson_type'] = Variable<String>(lessonType);
    map['xp_reward'] = Variable<int>(xpReward);
    return map;
  }

  LessonsCompanion toCompanion(bool nullToAbsent) {
    return LessonsCompanion(
      id: Value(id),
      unitId: Value(unitId),
      orderIndex: Value(orderIndex),
      title: Value(title),
      lessonType: Value(lessonType),
      xpReward: Value(xpReward),
    );
  }

  factory Lesson.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Lesson(
      id: serializer.fromJson<String>(json['id']),
      unitId: serializer.fromJson<String>(json['unitId']),
      orderIndex: serializer.fromJson<int>(json['orderIndex']),
      title: serializer.fromJson<String>(json['title']),
      lessonType: serializer.fromJson<String>(json['lessonType']),
      xpReward: serializer.fromJson<int>(json['xpReward']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'unitId': serializer.toJson<String>(unitId),
      'orderIndex': serializer.toJson<int>(orderIndex),
      'title': serializer.toJson<String>(title),
      'lessonType': serializer.toJson<String>(lessonType),
      'xpReward': serializer.toJson<int>(xpReward),
    };
  }

  Lesson copyWith(
          {String? id,
          String? unitId,
          int? orderIndex,
          String? title,
          String? lessonType,
          int? xpReward}) =>
      Lesson(
        id: id ?? this.id,
        unitId: unitId ?? this.unitId,
        orderIndex: orderIndex ?? this.orderIndex,
        title: title ?? this.title,
        lessonType: lessonType ?? this.lessonType,
        xpReward: xpReward ?? this.xpReward,
      );
  Lesson copyWithCompanion(LessonsCompanion data) {
    return Lesson(
      id: data.id.present ? data.id.value : this.id,
      unitId: data.unitId.present ? data.unitId.value : this.unitId,
      orderIndex:
          data.orderIndex.present ? data.orderIndex.value : this.orderIndex,
      title: data.title.present ? data.title.value : this.title,
      lessonType:
          data.lessonType.present ? data.lessonType.value : this.lessonType,
      xpReward: data.xpReward.present ? data.xpReward.value : this.xpReward,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Lesson(')
          ..write('id: $id, ')
          ..write('unitId: $unitId, ')
          ..write('orderIndex: $orderIndex, ')
          ..write('title: $title, ')
          ..write('lessonType: $lessonType, ')
          ..write('xpReward: $xpReward')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, unitId, orderIndex, title, lessonType, xpReward);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Lesson &&
          other.id == this.id &&
          other.unitId == this.unitId &&
          other.orderIndex == this.orderIndex &&
          other.title == this.title &&
          other.lessonType == this.lessonType &&
          other.xpReward == this.xpReward);
}

class LessonsCompanion extends UpdateCompanion<Lesson> {
  final Value<String> id;
  final Value<String> unitId;
  final Value<int> orderIndex;
  final Value<String> title;
  final Value<String> lessonType;
  final Value<int> xpReward;
  final Value<int> rowid;
  const LessonsCompanion({
    this.id = const Value.absent(),
    this.unitId = const Value.absent(),
    this.orderIndex = const Value.absent(),
    this.title = const Value.absent(),
    this.lessonType = const Value.absent(),
    this.xpReward = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LessonsCompanion.insert({
    required String id,
    required String unitId,
    required int orderIndex,
    required String title,
    required String lessonType,
    this.xpReward = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        unitId = Value(unitId),
        orderIndex = Value(orderIndex),
        title = Value(title),
        lessonType = Value(lessonType);
  static Insertable<Lesson> custom({
    Expression<String>? id,
    Expression<String>? unitId,
    Expression<int>? orderIndex,
    Expression<String>? title,
    Expression<String>? lessonType,
    Expression<int>? xpReward,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (unitId != null) 'unit_id': unitId,
      if (orderIndex != null) 'order_index': orderIndex,
      if (title != null) 'title': title,
      if (lessonType != null) 'lesson_type': lessonType,
      if (xpReward != null) 'xp_reward': xpReward,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LessonsCompanion copyWith(
      {Value<String>? id,
      Value<String>? unitId,
      Value<int>? orderIndex,
      Value<String>? title,
      Value<String>? lessonType,
      Value<int>? xpReward,
      Value<int>? rowid}) {
    return LessonsCompanion(
      id: id ?? this.id,
      unitId: unitId ?? this.unitId,
      orderIndex: orderIndex ?? this.orderIndex,
      title: title ?? this.title,
      lessonType: lessonType ?? this.lessonType,
      xpReward: xpReward ?? this.xpReward,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (unitId.present) {
      map['unit_id'] = Variable<String>(unitId.value);
    }
    if (orderIndex.present) {
      map['order_index'] = Variable<int>(orderIndex.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (lessonType.present) {
      map['lesson_type'] = Variable<String>(lessonType.value);
    }
    if (xpReward.present) {
      map['xp_reward'] = Variable<int>(xpReward.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LessonsCompanion(')
          ..write('id: $id, ')
          ..write('unitId: $unitId, ')
          ..write('orderIndex: $orderIndex, ')
          ..write('title: $title, ')
          ..write('lessonType: $lessonType, ')
          ..write('xpReward: $xpReward, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LessonStepsTable extends LessonSteps
    with TableInfo<$LessonStepsTable, LessonStepRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LessonStepsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _lessonIdMeta =
      const VerificationMeta('lessonId');
  @override
  late final GeneratedColumn<String> lessonId = GeneratedColumn<String>(
      'lesson_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES lessons (id)'));
  static const VerificationMeta _orderIndexMeta =
      const VerificationMeta('orderIndex');
  @override
  late final GeneratedColumn<int> orderIndex = GeneratedColumn<int>(
      'order_index', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _stepTypeMeta =
      const VerificationMeta('stepType');
  @override
  late final GeneratedColumn<String> stepType = GeneratedColumn<String>(
      'step_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _payloadJsonMeta =
      const VerificationMeta('payloadJson');
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
      'payload_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, lessonId, orderIndex, stepType, payloadJson];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lesson_steps';
  @override
  VerificationContext validateIntegrity(Insertable<LessonStepRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('lesson_id')) {
      context.handle(_lessonIdMeta,
          lessonId.isAcceptableOrUnknown(data['lesson_id']!, _lessonIdMeta));
    } else if (isInserting) {
      context.missing(_lessonIdMeta);
    }
    if (data.containsKey('order_index')) {
      context.handle(
          _orderIndexMeta,
          orderIndex.isAcceptableOrUnknown(
              data['order_index']!, _orderIndexMeta));
    } else if (isInserting) {
      context.missing(_orderIndexMeta);
    }
    if (data.containsKey('step_type')) {
      context.handle(_stepTypeMeta,
          stepType.isAcceptableOrUnknown(data['step_type']!, _stepTypeMeta));
    } else if (isInserting) {
      context.missing(_stepTypeMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
          _payloadJsonMeta,
          payloadJson.isAcceptableOrUnknown(
              data['payload_json']!, _payloadJsonMeta));
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LessonStepRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LessonStepRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      lessonId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}lesson_id'])!,
      orderIndex: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}order_index'])!,
      stepType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}step_type'])!,
      payloadJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payload_json'])!,
    );
  }

  @override
  $LessonStepsTable createAlias(String alias) {
    return $LessonStepsTable(attachedDatabase, alias);
  }
}

class LessonStepRow extends DataClass implements Insertable<LessonStepRow> {
  /// Stable ID.
  final String id;

  /// Owning lesson ID.
  final String lessonId;

  /// Zero-based execution order inside the lesson.
  final int orderIndex;

  /// One of: 'concept_card', 'root_builder', 'word_bank', 'listening', 'kalaam_weave'.
  final String stepType;

  /// JSON step payload referencing lexeme IDs, grammar rule keys, tokens, and expected answers.
  final String payloadJson;
  const LessonStepRow(
      {required this.id,
      required this.lessonId,
      required this.orderIndex,
      required this.stepType,
      required this.payloadJson});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['lesson_id'] = Variable<String>(lessonId);
    map['order_index'] = Variable<int>(orderIndex);
    map['step_type'] = Variable<String>(stepType);
    map['payload_json'] = Variable<String>(payloadJson);
    return map;
  }

  LessonStepsCompanion toCompanion(bool nullToAbsent) {
    return LessonStepsCompanion(
      id: Value(id),
      lessonId: Value(lessonId),
      orderIndex: Value(orderIndex),
      stepType: Value(stepType),
      payloadJson: Value(payloadJson),
    );
  }

  factory LessonStepRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LessonStepRow(
      id: serializer.fromJson<String>(json['id']),
      lessonId: serializer.fromJson<String>(json['lessonId']),
      orderIndex: serializer.fromJson<int>(json['orderIndex']),
      stepType: serializer.fromJson<String>(json['stepType']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'lessonId': serializer.toJson<String>(lessonId),
      'orderIndex': serializer.toJson<int>(orderIndex),
      'stepType': serializer.toJson<String>(stepType),
      'payloadJson': serializer.toJson<String>(payloadJson),
    };
  }

  LessonStepRow copyWith(
          {String? id,
          String? lessonId,
          int? orderIndex,
          String? stepType,
          String? payloadJson}) =>
      LessonStepRow(
        id: id ?? this.id,
        lessonId: lessonId ?? this.lessonId,
        orderIndex: orderIndex ?? this.orderIndex,
        stepType: stepType ?? this.stepType,
        payloadJson: payloadJson ?? this.payloadJson,
      );
  LessonStepRow copyWithCompanion(LessonStepsCompanion data) {
    return LessonStepRow(
      id: data.id.present ? data.id.value : this.id,
      lessonId: data.lessonId.present ? data.lessonId.value : this.lessonId,
      orderIndex:
          data.orderIndex.present ? data.orderIndex.value : this.orderIndex,
      stepType: data.stepType.present ? data.stepType.value : this.stepType,
      payloadJson:
          data.payloadJson.present ? data.payloadJson.value : this.payloadJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LessonStepRow(')
          ..write('id: $id, ')
          ..write('lessonId: $lessonId, ')
          ..write('orderIndex: $orderIndex, ')
          ..write('stepType: $stepType, ')
          ..write('payloadJson: $payloadJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, lessonId, orderIndex, stepType, payloadJson);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LessonStepRow &&
          other.id == this.id &&
          other.lessonId == this.lessonId &&
          other.orderIndex == this.orderIndex &&
          other.stepType == this.stepType &&
          other.payloadJson == this.payloadJson);
}

class LessonStepsCompanion extends UpdateCompanion<LessonStepRow> {
  final Value<String> id;
  final Value<String> lessonId;
  final Value<int> orderIndex;
  final Value<String> stepType;
  final Value<String> payloadJson;
  final Value<int> rowid;
  const LessonStepsCompanion({
    this.id = const Value.absent(),
    this.lessonId = const Value.absent(),
    this.orderIndex = const Value.absent(),
    this.stepType = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LessonStepsCompanion.insert({
    required String id,
    required String lessonId,
    required int orderIndex,
    required String stepType,
    required String payloadJson,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        lessonId = Value(lessonId),
        orderIndex = Value(orderIndex),
        stepType = Value(stepType),
        payloadJson = Value(payloadJson);
  static Insertable<LessonStepRow> custom({
    Expression<String>? id,
    Expression<String>? lessonId,
    Expression<int>? orderIndex,
    Expression<String>? stepType,
    Expression<String>? payloadJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (lessonId != null) 'lesson_id': lessonId,
      if (orderIndex != null) 'order_index': orderIndex,
      if (stepType != null) 'step_type': stepType,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LessonStepsCompanion copyWith(
      {Value<String>? id,
      Value<String>? lessonId,
      Value<int>? orderIndex,
      Value<String>? stepType,
      Value<String>? payloadJson,
      Value<int>? rowid}) {
    return LessonStepsCompanion(
      id: id ?? this.id,
      lessonId: lessonId ?? this.lessonId,
      orderIndex: orderIndex ?? this.orderIndex,
      stepType: stepType ?? this.stepType,
      payloadJson: payloadJson ?? this.payloadJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (lessonId.present) {
      map['lesson_id'] = Variable<String>(lessonId.value);
    }
    if (orderIndex.present) {
      map['order_index'] = Variable<int>(orderIndex.value);
    }
    if (stepType.present) {
      map['step_type'] = Variable<String>(stepType.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LessonStepsCompanion(')
          ..write('id: $id, ')
          ..write('lessonId: $lessonId, ')
          ..write('orderIndex: $orderIndex, ')
          ..write('stepType: $stepType, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VoiceProfilesTable extends VoiceProfiles
    with TableInfo<$VoiceProfilesTable, VoiceProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VoiceProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _speakerNameMeta =
      const VerificationMeta('speakerName');
  @override
  late final GeneratedColumn<String> speakerName = GeneratedColumn<String>(
      'speaker_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _languageCodeMeta =
      const VerificationMeta('languageCode');
  @override
  late final GeneratedColumn<String> languageCode = GeneratedColumn<String>(
      'language_code', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES languages (code)'));
  static const VerificationMeta _registerIdMeta =
      const VerificationMeta('registerId');
  @override
  late final GeneratedColumn<String> registerId = GeneratedColumn<String>(
      'register_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES registers (id)'));
  static const VerificationMeta _modelVersionMeta =
      const VerificationMeta('modelVersion');
  @override
  late final GeneratedColumn<String> modelVersion = GeneratedColumn<String>(
      'model_version', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _isLocalAdapterMeta =
      const VerificationMeta('isLocalAdapter');
  @override
  late final GeneratedColumn<bool> isLocalAdapter = GeneratedColumn<bool>(
      'is_local_adapter', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_local_adapter" IN (0, 1))'),
      defaultValue: const Constant(true));
  @override
  List<GeneratedColumn> get $columns =>
      [id, speakerName, languageCode, registerId, modelVersion, isLocalAdapter];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'voice_profiles';
  @override
  VerificationContext validateIntegrity(Insertable<VoiceProfile> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('speaker_name')) {
      context.handle(
          _speakerNameMeta,
          speakerName.isAcceptableOrUnknown(
              data['speaker_name']!, _speakerNameMeta));
    } else if (isInserting) {
      context.missing(_speakerNameMeta);
    }
    if (data.containsKey('language_code')) {
      context.handle(
          _languageCodeMeta,
          languageCode.isAcceptableOrUnknown(
              data['language_code']!, _languageCodeMeta));
    } else if (isInserting) {
      context.missing(_languageCodeMeta);
    }
    if (data.containsKey('register_id')) {
      context.handle(
          _registerIdMeta,
          registerId.isAcceptableOrUnknown(
              data['register_id']!, _registerIdMeta));
    } else if (isInserting) {
      context.missing(_registerIdMeta);
    }
    if (data.containsKey('model_version')) {
      context.handle(
          _modelVersionMeta,
          modelVersion.isAcceptableOrUnknown(
              data['model_version']!, _modelVersionMeta));
    } else if (isInserting) {
      context.missing(_modelVersionMeta);
    }
    if (data.containsKey('is_local_adapter')) {
      context.handle(
          _isLocalAdapterMeta,
          isLocalAdapter.isAcceptableOrUnknown(
              data['is_local_adapter']!, _isLocalAdapterMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VoiceProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VoiceProfile(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      speakerName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}speaker_name'])!,
      languageCode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}language_code'])!,
      registerId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}register_id'])!,
      modelVersion: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}model_version'])!,
      isLocalAdapter: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_local_adapter'])!,
    );
  }

  @override
  $VoiceProfilesTable createAlias(String alias) {
    return $VoiceProfilesTable(attachedDatabase, alias);
  }
}

class VoiceProfile extends DataClass implements Insertable<VoiceProfile> {
  /// Stable profile ID (e.g., 'hafiz_ar_msa_v1', 'hafiz_fa_spoken_v1').
  final String id;

  /// Speaker attribution name.
  final String speakerName;

  /// Language code covered by this voice profile.
  final String languageCode;

  /// Specific register tuned by this profile/adapter.
  final String registerId;

  /// Model/adapter version tag (e.g., 'qwen3-tts-adapter-ar-v1').
  final String modelVersion;

  /// True if trained as a lightweight adapter over the speaker's local base model.
  final bool isLocalAdapter;
  const VoiceProfile(
      {required this.id,
      required this.speakerName,
      required this.languageCode,
      required this.registerId,
      required this.modelVersion,
      required this.isLocalAdapter});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['speaker_name'] = Variable<String>(speakerName);
    map['language_code'] = Variable<String>(languageCode);
    map['register_id'] = Variable<String>(registerId);
    map['model_version'] = Variable<String>(modelVersion);
    map['is_local_adapter'] = Variable<bool>(isLocalAdapter);
    return map;
  }

  VoiceProfilesCompanion toCompanion(bool nullToAbsent) {
    return VoiceProfilesCompanion(
      id: Value(id),
      speakerName: Value(speakerName),
      languageCode: Value(languageCode),
      registerId: Value(registerId),
      modelVersion: Value(modelVersion),
      isLocalAdapter: Value(isLocalAdapter),
    );
  }

  factory VoiceProfile.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VoiceProfile(
      id: serializer.fromJson<String>(json['id']),
      speakerName: serializer.fromJson<String>(json['speakerName']),
      languageCode: serializer.fromJson<String>(json['languageCode']),
      registerId: serializer.fromJson<String>(json['registerId']),
      modelVersion: serializer.fromJson<String>(json['modelVersion']),
      isLocalAdapter: serializer.fromJson<bool>(json['isLocalAdapter']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'speakerName': serializer.toJson<String>(speakerName),
      'languageCode': serializer.toJson<String>(languageCode),
      'registerId': serializer.toJson<String>(registerId),
      'modelVersion': serializer.toJson<String>(modelVersion),
      'isLocalAdapter': serializer.toJson<bool>(isLocalAdapter),
    };
  }

  VoiceProfile copyWith(
          {String? id,
          String? speakerName,
          String? languageCode,
          String? registerId,
          String? modelVersion,
          bool? isLocalAdapter}) =>
      VoiceProfile(
        id: id ?? this.id,
        speakerName: speakerName ?? this.speakerName,
        languageCode: languageCode ?? this.languageCode,
        registerId: registerId ?? this.registerId,
        modelVersion: modelVersion ?? this.modelVersion,
        isLocalAdapter: isLocalAdapter ?? this.isLocalAdapter,
      );
  VoiceProfile copyWithCompanion(VoiceProfilesCompanion data) {
    return VoiceProfile(
      id: data.id.present ? data.id.value : this.id,
      speakerName:
          data.speakerName.present ? data.speakerName.value : this.speakerName,
      languageCode: data.languageCode.present
          ? data.languageCode.value
          : this.languageCode,
      registerId:
          data.registerId.present ? data.registerId.value : this.registerId,
      modelVersion: data.modelVersion.present
          ? data.modelVersion.value
          : this.modelVersion,
      isLocalAdapter: data.isLocalAdapter.present
          ? data.isLocalAdapter.value
          : this.isLocalAdapter,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VoiceProfile(')
          ..write('id: $id, ')
          ..write('speakerName: $speakerName, ')
          ..write('languageCode: $languageCode, ')
          ..write('registerId: $registerId, ')
          ..write('modelVersion: $modelVersion, ')
          ..write('isLocalAdapter: $isLocalAdapter')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, speakerName, languageCode, registerId, modelVersion, isLocalAdapter);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VoiceProfile &&
          other.id == this.id &&
          other.speakerName == this.speakerName &&
          other.languageCode == this.languageCode &&
          other.registerId == this.registerId &&
          other.modelVersion == this.modelVersion &&
          other.isLocalAdapter == this.isLocalAdapter);
}

class VoiceProfilesCompanion extends UpdateCompanion<VoiceProfile> {
  final Value<String> id;
  final Value<String> speakerName;
  final Value<String> languageCode;
  final Value<String> registerId;
  final Value<String> modelVersion;
  final Value<bool> isLocalAdapter;
  final Value<int> rowid;
  const VoiceProfilesCompanion({
    this.id = const Value.absent(),
    this.speakerName = const Value.absent(),
    this.languageCode = const Value.absent(),
    this.registerId = const Value.absent(),
    this.modelVersion = const Value.absent(),
    this.isLocalAdapter = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VoiceProfilesCompanion.insert({
    required String id,
    required String speakerName,
    required String languageCode,
    required String registerId,
    required String modelVersion,
    this.isLocalAdapter = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        speakerName = Value(speakerName),
        languageCode = Value(languageCode),
        registerId = Value(registerId),
        modelVersion = Value(modelVersion);
  static Insertable<VoiceProfile> custom({
    Expression<String>? id,
    Expression<String>? speakerName,
    Expression<String>? languageCode,
    Expression<String>? registerId,
    Expression<String>? modelVersion,
    Expression<bool>? isLocalAdapter,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (speakerName != null) 'speaker_name': speakerName,
      if (languageCode != null) 'language_code': languageCode,
      if (registerId != null) 'register_id': registerId,
      if (modelVersion != null) 'model_version': modelVersion,
      if (isLocalAdapter != null) 'is_local_adapter': isLocalAdapter,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VoiceProfilesCompanion copyWith(
      {Value<String>? id,
      Value<String>? speakerName,
      Value<String>? languageCode,
      Value<String>? registerId,
      Value<String>? modelVersion,
      Value<bool>? isLocalAdapter,
      Value<int>? rowid}) {
    return VoiceProfilesCompanion(
      id: id ?? this.id,
      speakerName: speakerName ?? this.speakerName,
      languageCode: languageCode ?? this.languageCode,
      registerId: registerId ?? this.registerId,
      modelVersion: modelVersion ?? this.modelVersion,
      isLocalAdapter: isLocalAdapter ?? this.isLocalAdapter,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (speakerName.present) {
      map['speaker_name'] = Variable<String>(speakerName.value);
    }
    if (languageCode.present) {
      map['language_code'] = Variable<String>(languageCode.value);
    }
    if (registerId.present) {
      map['register_id'] = Variable<String>(registerId.value);
    }
    if (modelVersion.present) {
      map['model_version'] = Variable<String>(modelVersion.value);
    }
    if (isLocalAdapter.present) {
      map['is_local_adapter'] = Variable<bool>(isLocalAdapter.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VoiceProfilesCompanion(')
          ..write('id: $id, ')
          ..write('speakerName: $speakerName, ')
          ..write('languageCode: $languageCode, ')
          ..write('registerId: $registerId, ')
          ..write('modelVersion: $modelVersion, ')
          ..write('isLocalAdapter: $isLocalAdapter, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AudioAssetsTable extends AudioAssets
    with TableInfo<$AudioAssetsTable, AudioAsset> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AudioAssetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _voiceProfileIdMeta =
      const VerificationMeta('voiceProfileId');
  @override
  late final GeneratedColumn<String> voiceProfileId = GeneratedColumn<String>(
      'voice_profile_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES voice_profiles (id)'));
  static const VerificationMeta _lexemeIdMeta =
      const VerificationMeta('lexemeId');
  @override
  late final GeneratedColumn<String> lexemeId = GeneratedColumn<String>(
      'lexeme_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _textHashMeta =
      const VerificationMeta('textHash');
  @override
  late final GeneratedColumn<String> textHash = GeneratedColumn<String>(
      'text_hash', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _remoteUrlMeta =
      const VerificationMeta('remoteUrl');
  @override
  late final GeneratedColumn<String> remoteUrl = GeneratedColumn<String>(
      'remote_url', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _localPathMeta =
      const VerificationMeta('localPath');
  @override
  late final GeneratedColumn<String> localPath = GeneratedColumn<String>(
      'local_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _durationMsMeta =
      const VerificationMeta('durationMs');
  @override
  late final GeneratedColumn<int> durationMs = GeneratedColumn<int>(
      'duration_ms', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _formatMeta = const VerificationMeta('format');
  @override
  late final GeneratedColumn<String> format = GeneratedColumn<String>(
      'format', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('opus'));
  static const VerificationMeta _verifiedByHumanMeta =
      const VerificationMeta('verifiedByHuman');
  @override
  late final GeneratedColumn<bool> verifiedByHuman = GeneratedColumn<bool>(
      'verified_by_human', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("verified_by_human" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _updatedAtMsMeta =
      const VerificationMeta('updatedAtMs');
  @override
  late final GeneratedColumn<int> updatedAtMs = GeneratedColumn<int>(
      'updated_at_ms', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        voiceProfileId,
        lexemeId,
        textHash,
        remoteUrl,
        localPath,
        durationMs,
        format,
        verifiedByHuman,
        updatedAtMs
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'audio_assets';
  @override
  VerificationContext validateIntegrity(Insertable<AudioAsset> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('voice_profile_id')) {
      context.handle(
          _voiceProfileIdMeta,
          voiceProfileId.isAcceptableOrUnknown(
              data['voice_profile_id']!, _voiceProfileIdMeta));
    } else if (isInserting) {
      context.missing(_voiceProfileIdMeta);
    }
    if (data.containsKey('lexeme_id')) {
      context.handle(_lexemeIdMeta,
          lexemeId.isAcceptableOrUnknown(data['lexeme_id']!, _lexemeIdMeta));
    }
    if (data.containsKey('text_hash')) {
      context.handle(_textHashMeta,
          textHash.isAcceptableOrUnknown(data['text_hash']!, _textHashMeta));
    } else if (isInserting) {
      context.missing(_textHashMeta);
    }
    if (data.containsKey('remote_url')) {
      context.handle(_remoteUrlMeta,
          remoteUrl.isAcceptableOrUnknown(data['remote_url']!, _remoteUrlMeta));
    }
    if (data.containsKey('local_path')) {
      context.handle(_localPathMeta,
          localPath.isAcceptableOrUnknown(data['local_path']!, _localPathMeta));
    }
    if (data.containsKey('duration_ms')) {
      context.handle(
          _durationMsMeta,
          durationMs.isAcceptableOrUnknown(
              data['duration_ms']!, _durationMsMeta));
    }
    if (data.containsKey('format')) {
      context.handle(_formatMeta,
          format.isAcceptableOrUnknown(data['format']!, _formatMeta));
    }
    if (data.containsKey('verified_by_human')) {
      context.handle(
          _verifiedByHumanMeta,
          verifiedByHuman.isAcceptableOrUnknown(
              data['verified_by_human']!, _verifiedByHumanMeta));
    }
    if (data.containsKey('updated_at_ms')) {
      context.handle(
          _updatedAtMsMeta,
          updatedAtMs.isAcceptableOrUnknown(
              data['updated_at_ms']!, _updatedAtMsMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AudioAsset map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AudioAsset(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      voiceProfileId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}voice_profile_id'])!,
      lexemeId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}lexeme_id']),
      textHash: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}text_hash'])!,
      remoteUrl: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}remote_url']),
      localPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}local_path']),
      durationMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}duration_ms'])!,
      format: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}format'])!,
      verifiedByHuman: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}verified_by_human'])!,
      updatedAtMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}updated_at_ms'])!,
    );
  }

  @override
  $AudioAssetsTable createAlias(String alias) {
    return $AudioAssetsTable(attachedDatabase, alias);
  }
}

class AudioAsset extends DataClass implements Insertable<AudioAsset> {
  /// Stable asset ID.
  final String id;

  /// Voice profile used to produce this clip.
  final String voiceProfileId;

  /// Optional linked lexeme ID (no strict FK to avoid circular migrations).
  final String? lexemeId;

  /// SHA-256 hash of (voiceProfileId + registerId + vocalizedForm) for deduplication.
  final String textHash;

  /// Remote CDN object URL (null until uploaded).
  final String? remoteUrl;

  /// Cached local filesystem path on device (null if not downloaded yet).
  final String? localPath;

  /// Clip duration in milliseconds.
  final int durationMs;

  /// Container/codec format ('opus', 'ogg', 'mp3', 'wav').
  final String format;

  /// True only after human pronunciation/tajweed verification.
  final bool verifiedByHuman;

  /// UTC epoch milliseconds of last metadata update.
  final int updatedAtMs;
  const AudioAsset(
      {required this.id,
      required this.voiceProfileId,
      this.lexemeId,
      required this.textHash,
      this.remoteUrl,
      this.localPath,
      required this.durationMs,
      required this.format,
      required this.verifiedByHuman,
      required this.updatedAtMs});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['voice_profile_id'] = Variable<String>(voiceProfileId);
    if (!nullToAbsent || lexemeId != null) {
      map['lexeme_id'] = Variable<String>(lexemeId);
    }
    map['text_hash'] = Variable<String>(textHash);
    if (!nullToAbsent || remoteUrl != null) {
      map['remote_url'] = Variable<String>(remoteUrl);
    }
    if (!nullToAbsent || localPath != null) {
      map['local_path'] = Variable<String>(localPath);
    }
    map['duration_ms'] = Variable<int>(durationMs);
    map['format'] = Variable<String>(format);
    map['verified_by_human'] = Variable<bool>(verifiedByHuman);
    map['updated_at_ms'] = Variable<int>(updatedAtMs);
    return map;
  }

  AudioAssetsCompanion toCompanion(bool nullToAbsent) {
    return AudioAssetsCompanion(
      id: Value(id),
      voiceProfileId: Value(voiceProfileId),
      lexemeId: lexemeId == null && nullToAbsent
          ? const Value.absent()
          : Value(lexemeId),
      textHash: Value(textHash),
      remoteUrl: remoteUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(remoteUrl),
      localPath: localPath == null && nullToAbsent
          ? const Value.absent()
          : Value(localPath),
      durationMs: Value(durationMs),
      format: Value(format),
      verifiedByHuman: Value(verifiedByHuman),
      updatedAtMs: Value(updatedAtMs),
    );
  }

  factory AudioAsset.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AudioAsset(
      id: serializer.fromJson<String>(json['id']),
      voiceProfileId: serializer.fromJson<String>(json['voiceProfileId']),
      lexemeId: serializer.fromJson<String?>(json['lexemeId']),
      textHash: serializer.fromJson<String>(json['textHash']),
      remoteUrl: serializer.fromJson<String?>(json['remoteUrl']),
      localPath: serializer.fromJson<String?>(json['localPath']),
      durationMs: serializer.fromJson<int>(json['durationMs']),
      format: serializer.fromJson<String>(json['format']),
      verifiedByHuman: serializer.fromJson<bool>(json['verifiedByHuman']),
      updatedAtMs: serializer.fromJson<int>(json['updatedAtMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'voiceProfileId': serializer.toJson<String>(voiceProfileId),
      'lexemeId': serializer.toJson<String?>(lexemeId),
      'textHash': serializer.toJson<String>(textHash),
      'remoteUrl': serializer.toJson<String?>(remoteUrl),
      'localPath': serializer.toJson<String?>(localPath),
      'durationMs': serializer.toJson<int>(durationMs),
      'format': serializer.toJson<String>(format),
      'verifiedByHuman': serializer.toJson<bool>(verifiedByHuman),
      'updatedAtMs': serializer.toJson<int>(updatedAtMs),
    };
  }

  AudioAsset copyWith(
          {String? id,
          String? voiceProfileId,
          Value<String?> lexemeId = const Value.absent(),
          String? textHash,
          Value<String?> remoteUrl = const Value.absent(),
          Value<String?> localPath = const Value.absent(),
          int? durationMs,
          String? format,
          bool? verifiedByHuman,
          int? updatedAtMs}) =>
      AudioAsset(
        id: id ?? this.id,
        voiceProfileId: voiceProfileId ?? this.voiceProfileId,
        lexemeId: lexemeId.present ? lexemeId.value : this.lexemeId,
        textHash: textHash ?? this.textHash,
        remoteUrl: remoteUrl.present ? remoteUrl.value : this.remoteUrl,
        localPath: localPath.present ? localPath.value : this.localPath,
        durationMs: durationMs ?? this.durationMs,
        format: format ?? this.format,
        verifiedByHuman: verifiedByHuman ?? this.verifiedByHuman,
        updatedAtMs: updatedAtMs ?? this.updatedAtMs,
      );
  AudioAsset copyWithCompanion(AudioAssetsCompanion data) {
    return AudioAsset(
      id: data.id.present ? data.id.value : this.id,
      voiceProfileId: data.voiceProfileId.present
          ? data.voiceProfileId.value
          : this.voiceProfileId,
      lexemeId: data.lexemeId.present ? data.lexemeId.value : this.lexemeId,
      textHash: data.textHash.present ? data.textHash.value : this.textHash,
      remoteUrl: data.remoteUrl.present ? data.remoteUrl.value : this.remoteUrl,
      localPath: data.localPath.present ? data.localPath.value : this.localPath,
      durationMs:
          data.durationMs.present ? data.durationMs.value : this.durationMs,
      format: data.format.present ? data.format.value : this.format,
      verifiedByHuman: data.verifiedByHuman.present
          ? data.verifiedByHuman.value
          : this.verifiedByHuman,
      updatedAtMs:
          data.updatedAtMs.present ? data.updatedAtMs.value : this.updatedAtMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AudioAsset(')
          ..write('id: $id, ')
          ..write('voiceProfileId: $voiceProfileId, ')
          ..write('lexemeId: $lexemeId, ')
          ..write('textHash: $textHash, ')
          ..write('remoteUrl: $remoteUrl, ')
          ..write('localPath: $localPath, ')
          ..write('durationMs: $durationMs, ')
          ..write('format: $format, ')
          ..write('verifiedByHuman: $verifiedByHuman, ')
          ..write('updatedAtMs: $updatedAtMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, voiceProfileId, lexemeId, textHash,
      remoteUrl, localPath, durationMs, format, verifiedByHuman, updatedAtMs);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AudioAsset &&
          other.id == this.id &&
          other.voiceProfileId == this.voiceProfileId &&
          other.lexemeId == this.lexemeId &&
          other.textHash == this.textHash &&
          other.remoteUrl == this.remoteUrl &&
          other.localPath == this.localPath &&
          other.durationMs == this.durationMs &&
          other.format == this.format &&
          other.verifiedByHuman == this.verifiedByHuman &&
          other.updatedAtMs == this.updatedAtMs);
}

class AudioAssetsCompanion extends UpdateCompanion<AudioAsset> {
  final Value<String> id;
  final Value<String> voiceProfileId;
  final Value<String?> lexemeId;
  final Value<String> textHash;
  final Value<String?> remoteUrl;
  final Value<String?> localPath;
  final Value<int> durationMs;
  final Value<String> format;
  final Value<bool> verifiedByHuman;
  final Value<int> updatedAtMs;
  final Value<int> rowid;
  const AudioAssetsCompanion({
    this.id = const Value.absent(),
    this.voiceProfileId = const Value.absent(),
    this.lexemeId = const Value.absent(),
    this.textHash = const Value.absent(),
    this.remoteUrl = const Value.absent(),
    this.localPath = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.format = const Value.absent(),
    this.verifiedByHuman = const Value.absent(),
    this.updatedAtMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AudioAssetsCompanion.insert({
    required String id,
    required String voiceProfileId,
    this.lexemeId = const Value.absent(),
    required String textHash,
    this.remoteUrl = const Value.absent(),
    this.localPath = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.format = const Value.absent(),
    this.verifiedByHuman = const Value.absent(),
    this.updatedAtMs = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        voiceProfileId = Value(voiceProfileId),
        textHash = Value(textHash);
  static Insertable<AudioAsset> custom({
    Expression<String>? id,
    Expression<String>? voiceProfileId,
    Expression<String>? lexemeId,
    Expression<String>? textHash,
    Expression<String>? remoteUrl,
    Expression<String>? localPath,
    Expression<int>? durationMs,
    Expression<String>? format,
    Expression<bool>? verifiedByHuman,
    Expression<int>? updatedAtMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (voiceProfileId != null) 'voice_profile_id': voiceProfileId,
      if (lexemeId != null) 'lexeme_id': lexemeId,
      if (textHash != null) 'text_hash': textHash,
      if (remoteUrl != null) 'remote_url': remoteUrl,
      if (localPath != null) 'local_path': localPath,
      if (durationMs != null) 'duration_ms': durationMs,
      if (format != null) 'format': format,
      if (verifiedByHuman != null) 'verified_by_human': verifiedByHuman,
      if (updatedAtMs != null) 'updated_at_ms': updatedAtMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AudioAssetsCompanion copyWith(
      {Value<String>? id,
      Value<String>? voiceProfileId,
      Value<String?>? lexemeId,
      Value<String>? textHash,
      Value<String?>? remoteUrl,
      Value<String?>? localPath,
      Value<int>? durationMs,
      Value<String>? format,
      Value<bool>? verifiedByHuman,
      Value<int>? updatedAtMs,
      Value<int>? rowid}) {
    return AudioAssetsCompanion(
      id: id ?? this.id,
      voiceProfileId: voiceProfileId ?? this.voiceProfileId,
      lexemeId: lexemeId ?? this.lexemeId,
      textHash: textHash ?? this.textHash,
      remoteUrl: remoteUrl ?? this.remoteUrl,
      localPath: localPath ?? this.localPath,
      durationMs: durationMs ?? this.durationMs,
      format: format ?? this.format,
      verifiedByHuman: verifiedByHuman ?? this.verifiedByHuman,
      updatedAtMs: updatedAtMs ?? this.updatedAtMs,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (voiceProfileId.present) {
      map['voice_profile_id'] = Variable<String>(voiceProfileId.value);
    }
    if (lexemeId.present) {
      map['lexeme_id'] = Variable<String>(lexemeId.value);
    }
    if (textHash.present) {
      map['text_hash'] = Variable<String>(textHash.value);
    }
    if (remoteUrl.present) {
      map['remote_url'] = Variable<String>(remoteUrl.value);
    }
    if (localPath.present) {
      map['local_path'] = Variable<String>(localPath.value);
    }
    if (durationMs.present) {
      map['duration_ms'] = Variable<int>(durationMs.value);
    }
    if (format.present) {
      map['format'] = Variable<String>(format.value);
    }
    if (verifiedByHuman.present) {
      map['verified_by_human'] = Variable<bool>(verifiedByHuman.value);
    }
    if (updatedAtMs.present) {
      map['updated_at_ms'] = Variable<int>(updatedAtMs.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AudioAssetsCompanion(')
          ..write('id: $id, ')
          ..write('voiceProfileId: $voiceProfileId, ')
          ..write('lexemeId: $lexemeId, ')
          ..write('textHash: $textHash, ')
          ..write('remoteUrl: $remoteUrl, ')
          ..write('localPath: $localPath, ')
          ..write('durationMs: $durationMs, ')
          ..write('format: $format, ')
          ..write('verifiedByHuman: $verifiedByHuman, ')
          ..write('updatedAtMs: $updatedAtMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AudioDownloadQueueTable extends AudioDownloadQueue
    with TableInfo<$AudioDownloadQueueTable, AudioDownloadQueueData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AudioDownloadQueueTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _assetIdMeta =
      const VerificationMeta('assetId');
  @override
  late final GeneratedColumn<String> assetId = GeneratedColumn<String>(
      'asset_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES audio_assets (id)'));
  static const VerificationMeta _unitIdMeta = const VerificationMeta('unitId');
  @override
  late final GeneratedColumn<String> unitId = GeneratedColumn<String>(
      'unit_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _priorityMeta =
      const VerificationMeta('priority');
  @override
  late final GeneratedColumn<int> priority = GeneratedColumn<int>(
      'priority', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pending'));
  static const VerificationMeta _retryCountMeta =
      const VerificationMeta('retryCount');
  @override
  late final GeneratedColumn<int> retryCount = GeneratedColumn<int>(
      'retry_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _lastErrorMeta =
      const VerificationMeta('lastError');
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
      'last_error', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _updatedAtMsMeta =
      const VerificationMeta('updatedAtMs');
  @override
  late final GeneratedColumn<int> updatedAtMs = GeneratedColumn<int>(
      'updated_at_ms', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  @override
  List<GeneratedColumn> get $columns =>
      [assetId, unitId, priority, status, retryCount, lastError, updatedAtMs];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'audio_download_queue';
  @override
  VerificationContext validateIntegrity(
      Insertable<AudioDownloadQueueData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('asset_id')) {
      context.handle(_assetIdMeta,
          assetId.isAcceptableOrUnknown(data['asset_id']!, _assetIdMeta));
    } else if (isInserting) {
      context.missing(_assetIdMeta);
    }
    if (data.containsKey('unit_id')) {
      context.handle(_unitIdMeta,
          unitId.isAcceptableOrUnknown(data['unit_id']!, _unitIdMeta));
    }
    if (data.containsKey('priority')) {
      context.handle(_priorityMeta,
          priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('retry_count')) {
      context.handle(
          _retryCountMeta,
          retryCount.isAcceptableOrUnknown(
              data['retry_count']!, _retryCountMeta));
    }
    if (data.containsKey('last_error')) {
      context.handle(_lastErrorMeta,
          lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta));
    }
    if (data.containsKey('updated_at_ms')) {
      context.handle(
          _updatedAtMsMeta,
          updatedAtMs.isAcceptableOrUnknown(
              data['updated_at_ms']!, _updatedAtMsMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {assetId};
  @override
  AudioDownloadQueueData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AudioDownloadQueueData(
      assetId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}asset_id'])!,
      unitId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}unit_id']),
      priority: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}priority'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      retryCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}retry_count'])!,
      lastError: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_error']),
      updatedAtMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}updated_at_ms'])!,
    );
  }

  @override
  $AudioDownloadQueueTable createAlias(String alias) {
    return $AudioDownloadQueueTable(attachedDatabase, alias);
  }
}

class AudioDownloadQueueData extends DataClass
    implements Insertable<AudioDownloadQueueData> {
  /// Audio asset waiting to be cached offline.
  final String assetId;

  /// Optional owning unit ID for bulk unit audio pack downloads.
  final String? unitId;

  /// Higher values download first (e.g., active lesson > current unit > prefetch).
  final int priority;

  /// One of: 'pending', 'downloading', 'ready', 'failed'.
  final String status;

  /// Failed download attempts for exponential backoff.
  final int retryCount;

  /// Last failure message, if any.
  final String? lastError;

  /// UTC epoch milliseconds of last status change.
  final int updatedAtMs;
  const AudioDownloadQueueData(
      {required this.assetId,
      this.unitId,
      required this.priority,
      required this.status,
      required this.retryCount,
      this.lastError,
      required this.updatedAtMs});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['asset_id'] = Variable<String>(assetId);
    if (!nullToAbsent || unitId != null) {
      map['unit_id'] = Variable<String>(unitId);
    }
    map['priority'] = Variable<int>(priority);
    map['status'] = Variable<String>(status);
    map['retry_count'] = Variable<int>(retryCount);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    map['updated_at_ms'] = Variable<int>(updatedAtMs);
    return map;
  }

  AudioDownloadQueueCompanion toCompanion(bool nullToAbsent) {
    return AudioDownloadQueueCompanion(
      assetId: Value(assetId),
      unitId:
          unitId == null && nullToAbsent ? const Value.absent() : Value(unitId),
      priority: Value(priority),
      status: Value(status),
      retryCount: Value(retryCount),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      updatedAtMs: Value(updatedAtMs),
    );
  }

  factory AudioDownloadQueueData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AudioDownloadQueueData(
      assetId: serializer.fromJson<String>(json['assetId']),
      unitId: serializer.fromJson<String?>(json['unitId']),
      priority: serializer.fromJson<int>(json['priority']),
      status: serializer.fromJson<String>(json['status']),
      retryCount: serializer.fromJson<int>(json['retryCount']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      updatedAtMs: serializer.fromJson<int>(json['updatedAtMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'assetId': serializer.toJson<String>(assetId),
      'unitId': serializer.toJson<String?>(unitId),
      'priority': serializer.toJson<int>(priority),
      'status': serializer.toJson<String>(status),
      'retryCount': serializer.toJson<int>(retryCount),
      'lastError': serializer.toJson<String?>(lastError),
      'updatedAtMs': serializer.toJson<int>(updatedAtMs),
    };
  }

  AudioDownloadQueueData copyWith(
          {String? assetId,
          Value<String?> unitId = const Value.absent(),
          int? priority,
          String? status,
          int? retryCount,
          Value<String?> lastError = const Value.absent(),
          int? updatedAtMs}) =>
      AudioDownloadQueueData(
        assetId: assetId ?? this.assetId,
        unitId: unitId.present ? unitId.value : this.unitId,
        priority: priority ?? this.priority,
        status: status ?? this.status,
        retryCount: retryCount ?? this.retryCount,
        lastError: lastError.present ? lastError.value : this.lastError,
        updatedAtMs: updatedAtMs ?? this.updatedAtMs,
      );
  AudioDownloadQueueData copyWithCompanion(AudioDownloadQueueCompanion data) {
    return AudioDownloadQueueData(
      assetId: data.assetId.present ? data.assetId.value : this.assetId,
      unitId: data.unitId.present ? data.unitId.value : this.unitId,
      priority: data.priority.present ? data.priority.value : this.priority,
      status: data.status.present ? data.status.value : this.status,
      retryCount:
          data.retryCount.present ? data.retryCount.value : this.retryCount,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      updatedAtMs:
          data.updatedAtMs.present ? data.updatedAtMs.value : this.updatedAtMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AudioDownloadQueueData(')
          ..write('assetId: $assetId, ')
          ..write('unitId: $unitId, ')
          ..write('priority: $priority, ')
          ..write('status: $status, ')
          ..write('retryCount: $retryCount, ')
          ..write('lastError: $lastError, ')
          ..write('updatedAtMs: $updatedAtMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      assetId, unitId, priority, status, retryCount, lastError, updatedAtMs);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AudioDownloadQueueData &&
          other.assetId == this.assetId &&
          other.unitId == this.unitId &&
          other.priority == this.priority &&
          other.status == this.status &&
          other.retryCount == this.retryCount &&
          other.lastError == this.lastError &&
          other.updatedAtMs == this.updatedAtMs);
}

class AudioDownloadQueueCompanion
    extends UpdateCompanion<AudioDownloadQueueData> {
  final Value<String> assetId;
  final Value<String?> unitId;
  final Value<int> priority;
  final Value<String> status;
  final Value<int> retryCount;
  final Value<String?> lastError;
  final Value<int> updatedAtMs;
  final Value<int> rowid;
  const AudioDownloadQueueCompanion({
    this.assetId = const Value.absent(),
    this.unitId = const Value.absent(),
    this.priority = const Value.absent(),
    this.status = const Value.absent(),
    this.retryCount = const Value.absent(),
    this.lastError = const Value.absent(),
    this.updatedAtMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AudioDownloadQueueCompanion.insert({
    required String assetId,
    this.unitId = const Value.absent(),
    this.priority = const Value.absent(),
    this.status = const Value.absent(),
    this.retryCount = const Value.absent(),
    this.lastError = const Value.absent(),
    this.updatedAtMs = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : assetId = Value(assetId);
  static Insertable<AudioDownloadQueueData> custom({
    Expression<String>? assetId,
    Expression<String>? unitId,
    Expression<int>? priority,
    Expression<String>? status,
    Expression<int>? retryCount,
    Expression<String>? lastError,
    Expression<int>? updatedAtMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (assetId != null) 'asset_id': assetId,
      if (unitId != null) 'unit_id': unitId,
      if (priority != null) 'priority': priority,
      if (status != null) 'status': status,
      if (retryCount != null) 'retry_count': retryCount,
      if (lastError != null) 'last_error': lastError,
      if (updatedAtMs != null) 'updated_at_ms': updatedAtMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AudioDownloadQueueCompanion copyWith(
      {Value<String>? assetId,
      Value<String?>? unitId,
      Value<int>? priority,
      Value<String>? status,
      Value<int>? retryCount,
      Value<String?>? lastError,
      Value<int>? updatedAtMs,
      Value<int>? rowid}) {
    return AudioDownloadQueueCompanion(
      assetId: assetId ?? this.assetId,
      unitId: unitId ?? this.unitId,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      retryCount: retryCount ?? this.retryCount,
      lastError: lastError ?? this.lastError,
      updatedAtMs: updatedAtMs ?? this.updatedAtMs,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (assetId.present) {
      map['asset_id'] = Variable<String>(assetId.value);
    }
    if (unitId.present) {
      map['unit_id'] = Variable<String>(unitId.value);
    }
    if (priority.present) {
      map['priority'] = Variable<int>(priority.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (retryCount.present) {
      map['retry_count'] = Variable<int>(retryCount.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (updatedAtMs.present) {
      map['updated_at_ms'] = Variable<int>(updatedAtMs.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AudioDownloadQueueCompanion(')
          ..write('assetId: $assetId, ')
          ..write('unitId: $unitId, ')
          ..write('priority: $priority, ')
          ..write('status: $status, ')
          ..write('retryCount: $retryCount, ')
          ..write('lastError: $lastError, ')
          ..write('updatedAtMs: $updatedAtMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserLexemeCardsTable extends UserLexemeCards
    with TableInfo<$UserLexemeCardsTable, UserLexemeCard> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserLexemeCardsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
      'user_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _lexemeIdMeta =
      const VerificationMeta('lexemeId');
  @override
  late final GeneratedColumn<String> lexemeId = GeneratedColumn<String>(
      'lexeme_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES lexemes (id)'));
  static const VerificationMeta _registerIdMeta =
      const VerificationMeta('registerId');
  @override
  late final GeneratedColumn<String> registerId = GeneratedColumn<String>(
      'register_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES registers (id)'));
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
  static const VerificationMeta _elapsedDaysMeta =
      const VerificationMeta('elapsedDays');
  @override
  late final GeneratedColumn<double> elapsedDays = GeneratedColumn<double>(
      'elapsed_days', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
  static const VerificationMeta _scheduledDaysMeta =
      const VerificationMeta('scheduledDays');
  @override
  late final GeneratedColumn<double> scheduledDays = GeneratedColumn<double>(
      'scheduled_days', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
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
  static const VerificationMeta _dueAtMsMeta =
      const VerificationMeta('dueAtMs');
  @override
  late final GeneratedColumn<int> dueAtMs = GeneratedColumn<int>(
      'due_at_ms', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _lastReviewAtMsMeta =
      const VerificationMeta('lastReviewAtMs');
  @override
  late final GeneratedColumn<int> lastReviewAtMs = GeneratedColumn<int>(
      'last_review_at_ms', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _updatedAtMsMeta =
      const VerificationMeta('updatedAtMs');
  @override
  late final GeneratedColumn<int> updatedAtMs = GeneratedColumn<int>(
      'updated_at_ms', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _deviceIdMeta =
      const VerificationMeta('deviceId');
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
      'device_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('local'));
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
        id,
        userId,
        lexemeId,
        registerId,
        state,
        difficulty,
        stability,
        elapsedDays,
        scheduledDays,
        reps,
        lapses,
        dueAtMs,
        lastReviewAtMs,
        updatedAtMs,
        deviceId,
        isSynced
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_lexeme_cards';
  @override
  VerificationContext validateIntegrity(Insertable<UserLexemeCard> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta,
          userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('lexeme_id')) {
      context.handle(_lexemeIdMeta,
          lexemeId.isAcceptableOrUnknown(data['lexeme_id']!, _lexemeIdMeta));
    } else if (isInserting) {
      context.missing(_lexemeIdMeta);
    }
    if (data.containsKey('register_id')) {
      context.handle(
          _registerIdMeta,
          registerId.isAcceptableOrUnknown(
              data['register_id']!, _registerIdMeta));
    } else if (isInserting) {
      context.missing(_registerIdMeta);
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
    if (data.containsKey('elapsed_days')) {
      context.handle(
          _elapsedDaysMeta,
          elapsedDays.isAcceptableOrUnknown(
              data['elapsed_days']!, _elapsedDaysMeta));
    }
    if (data.containsKey('scheduled_days')) {
      context.handle(
          _scheduledDaysMeta,
          scheduledDays.isAcceptableOrUnknown(
              data['scheduled_days']!, _scheduledDaysMeta));
    }
    if (data.containsKey('reps')) {
      context.handle(
          _repsMeta, reps.isAcceptableOrUnknown(data['reps']!, _repsMeta));
    }
    if (data.containsKey('lapses')) {
      context.handle(_lapsesMeta,
          lapses.isAcceptableOrUnknown(data['lapses']!, _lapsesMeta));
    }
    if (data.containsKey('due_at_ms')) {
      context.handle(_dueAtMsMeta,
          dueAtMs.isAcceptableOrUnknown(data['due_at_ms']!, _dueAtMsMeta));
    } else if (isInserting) {
      context.missing(_dueAtMsMeta);
    }
    if (data.containsKey('last_review_at_ms')) {
      context.handle(
          _lastReviewAtMsMeta,
          lastReviewAtMs.isAcceptableOrUnknown(
              data['last_review_at_ms']!, _lastReviewAtMsMeta));
    }
    if (data.containsKey('updated_at_ms')) {
      context.handle(
          _updatedAtMsMeta,
          updatedAtMs.isAcceptableOrUnknown(
              data['updated_at_ms']!, _updatedAtMsMeta));
    }
    if (data.containsKey('device_id')) {
      context.handle(_deviceIdMeta,
          deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta));
    }
    if (data.containsKey('is_synced')) {
      context.handle(_isSyncedMeta,
          isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserLexemeCard map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserLexemeCard(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      userId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user_id'])!,
      lexemeId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}lexeme_id'])!,
      registerId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}register_id'])!,
      state: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}state'])!,
      difficulty: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}difficulty'])!,
      stability: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}stability'])!,
      elapsedDays: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}elapsed_days'])!,
      scheduledDays: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}scheduled_days'])!,
      reps: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}reps'])!,
      lapses: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}lapses'])!,
      dueAtMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}due_at_ms'])!,
      lastReviewAtMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}last_review_at_ms']),
      updatedAtMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}updated_at_ms'])!,
      deviceId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}device_id'])!,
      isSynced: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}is_synced'])!,
    );
  }

  @override
  $UserLexemeCardsTable createAlias(String alias) {
    return $UserLexemeCardsTable(attachedDatabase, alias);
  }
}

class UserLexemeCard extends DataClass implements Insertable<UserLexemeCard> {
  /// Deterministic composite key: '<userId>:<lexemeId>'.
  final String id;

  /// Owner user ID ('local_default_user' or Supabase auth UUID).
  final String userId;

  /// Target register-scoped lexeme being scheduled.
  final String lexemeId;

  /// Target register ID enforcing strict register isolation when querying due cards.
  final String registerId;

  /// FSRS state: 0=New, 1=Learning, 2=Review, 3=Relearning.
  final int state;

  /// FSRS difficulty D in [1.0, 10.0].
  final double difficulty;

  /// FSRS stability S (interval in days at R=90%).
  final double stability;

  /// Days elapsed between previous and latest review.
  final double elapsedDays;

  /// Days scheduled until next review.
  final double scheduledDays;

  /// Total successful + failed review repetitions.
  final int reps;

  /// Total lapses (Again while in Review state).
  final int lapses;

  /// UTC epoch milliseconds when this card is next due.
  final int dueAtMs;

  /// UTC epoch milliseconds of the latest review (null if never reviewed).
  final int? lastReviewAtMs;

  /// UTC epoch milliseconds of last state mutation for LWW conflict resolution.
  final int updatedAtMs;

  /// Originating device ID used for deterministic LWW tie-breaking.
  final String deviceId;

  /// Sync marker: 0 = dirty/local, 1 = uploaded.
  final int isSynced;
  const UserLexemeCard(
      {required this.id,
      required this.userId,
      required this.lexemeId,
      required this.registerId,
      required this.state,
      required this.difficulty,
      required this.stability,
      required this.elapsedDays,
      required this.scheduledDays,
      required this.reps,
      required this.lapses,
      required this.dueAtMs,
      this.lastReviewAtMs,
      required this.updatedAtMs,
      required this.deviceId,
      required this.isSynced});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['lexeme_id'] = Variable<String>(lexemeId);
    map['register_id'] = Variable<String>(registerId);
    map['state'] = Variable<int>(state);
    map['difficulty'] = Variable<double>(difficulty);
    map['stability'] = Variable<double>(stability);
    map['elapsed_days'] = Variable<double>(elapsedDays);
    map['scheduled_days'] = Variable<double>(scheduledDays);
    map['reps'] = Variable<int>(reps);
    map['lapses'] = Variable<int>(lapses);
    map['due_at_ms'] = Variable<int>(dueAtMs);
    if (!nullToAbsent || lastReviewAtMs != null) {
      map['last_review_at_ms'] = Variable<int>(lastReviewAtMs);
    }
    map['updated_at_ms'] = Variable<int>(updatedAtMs);
    map['device_id'] = Variable<String>(deviceId);
    map['is_synced'] = Variable<int>(isSynced);
    return map;
  }

  UserLexemeCardsCompanion toCompanion(bool nullToAbsent) {
    return UserLexemeCardsCompanion(
      id: Value(id),
      userId: Value(userId),
      lexemeId: Value(lexemeId),
      registerId: Value(registerId),
      state: Value(state),
      difficulty: Value(difficulty),
      stability: Value(stability),
      elapsedDays: Value(elapsedDays),
      scheduledDays: Value(scheduledDays),
      reps: Value(reps),
      lapses: Value(lapses),
      dueAtMs: Value(dueAtMs),
      lastReviewAtMs: lastReviewAtMs == null && nullToAbsent
          ? const Value.absent()
          : Value(lastReviewAtMs),
      updatedAtMs: Value(updatedAtMs),
      deviceId: Value(deviceId),
      isSynced: Value(isSynced),
    );
  }

  factory UserLexemeCard.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserLexemeCard(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      lexemeId: serializer.fromJson<String>(json['lexemeId']),
      registerId: serializer.fromJson<String>(json['registerId']),
      state: serializer.fromJson<int>(json['state']),
      difficulty: serializer.fromJson<double>(json['difficulty']),
      stability: serializer.fromJson<double>(json['stability']),
      elapsedDays: serializer.fromJson<double>(json['elapsedDays']),
      scheduledDays: serializer.fromJson<double>(json['scheduledDays']),
      reps: serializer.fromJson<int>(json['reps']),
      lapses: serializer.fromJson<int>(json['lapses']),
      dueAtMs: serializer.fromJson<int>(json['dueAtMs']),
      lastReviewAtMs: serializer.fromJson<int?>(json['lastReviewAtMs']),
      updatedAtMs: serializer.fromJson<int>(json['updatedAtMs']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      isSynced: serializer.fromJson<int>(json['isSynced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'lexemeId': serializer.toJson<String>(lexemeId),
      'registerId': serializer.toJson<String>(registerId),
      'state': serializer.toJson<int>(state),
      'difficulty': serializer.toJson<double>(difficulty),
      'stability': serializer.toJson<double>(stability),
      'elapsedDays': serializer.toJson<double>(elapsedDays),
      'scheduledDays': serializer.toJson<double>(scheduledDays),
      'reps': serializer.toJson<int>(reps),
      'lapses': serializer.toJson<int>(lapses),
      'dueAtMs': serializer.toJson<int>(dueAtMs),
      'lastReviewAtMs': serializer.toJson<int?>(lastReviewAtMs),
      'updatedAtMs': serializer.toJson<int>(updatedAtMs),
      'deviceId': serializer.toJson<String>(deviceId),
      'isSynced': serializer.toJson<int>(isSynced),
    };
  }

  UserLexemeCard copyWith(
          {String? id,
          String? userId,
          String? lexemeId,
          String? registerId,
          int? state,
          double? difficulty,
          double? stability,
          double? elapsedDays,
          double? scheduledDays,
          int? reps,
          int? lapses,
          int? dueAtMs,
          Value<int?> lastReviewAtMs = const Value.absent(),
          int? updatedAtMs,
          String? deviceId,
          int? isSynced}) =>
      UserLexemeCard(
        id: id ?? this.id,
        userId: userId ?? this.userId,
        lexemeId: lexemeId ?? this.lexemeId,
        registerId: registerId ?? this.registerId,
        state: state ?? this.state,
        difficulty: difficulty ?? this.difficulty,
        stability: stability ?? this.stability,
        elapsedDays: elapsedDays ?? this.elapsedDays,
        scheduledDays: scheduledDays ?? this.scheduledDays,
        reps: reps ?? this.reps,
        lapses: lapses ?? this.lapses,
        dueAtMs: dueAtMs ?? this.dueAtMs,
        lastReviewAtMs:
            lastReviewAtMs.present ? lastReviewAtMs.value : this.lastReviewAtMs,
        updatedAtMs: updatedAtMs ?? this.updatedAtMs,
        deviceId: deviceId ?? this.deviceId,
        isSynced: isSynced ?? this.isSynced,
      );
  UserLexemeCard copyWithCompanion(UserLexemeCardsCompanion data) {
    return UserLexemeCard(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      lexemeId: data.lexemeId.present ? data.lexemeId.value : this.lexemeId,
      registerId:
          data.registerId.present ? data.registerId.value : this.registerId,
      state: data.state.present ? data.state.value : this.state,
      difficulty:
          data.difficulty.present ? data.difficulty.value : this.difficulty,
      stability: data.stability.present ? data.stability.value : this.stability,
      elapsedDays:
          data.elapsedDays.present ? data.elapsedDays.value : this.elapsedDays,
      scheduledDays: data.scheduledDays.present
          ? data.scheduledDays.value
          : this.scheduledDays,
      reps: data.reps.present ? data.reps.value : this.reps,
      lapses: data.lapses.present ? data.lapses.value : this.lapses,
      dueAtMs: data.dueAtMs.present ? data.dueAtMs.value : this.dueAtMs,
      lastReviewAtMs: data.lastReviewAtMs.present
          ? data.lastReviewAtMs.value
          : this.lastReviewAtMs,
      updatedAtMs:
          data.updatedAtMs.present ? data.updatedAtMs.value : this.updatedAtMs,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserLexemeCard(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('lexemeId: $lexemeId, ')
          ..write('registerId: $registerId, ')
          ..write('state: $state, ')
          ..write('difficulty: $difficulty, ')
          ..write('stability: $stability, ')
          ..write('elapsedDays: $elapsedDays, ')
          ..write('scheduledDays: $scheduledDays, ')
          ..write('reps: $reps, ')
          ..write('lapses: $lapses, ')
          ..write('dueAtMs: $dueAtMs, ')
          ..write('lastReviewAtMs: $lastReviewAtMs, ')
          ..write('updatedAtMs: $updatedAtMs, ')
          ..write('deviceId: $deviceId, ')
          ..write('isSynced: $isSynced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      userId,
      lexemeId,
      registerId,
      state,
      difficulty,
      stability,
      elapsedDays,
      scheduledDays,
      reps,
      lapses,
      dueAtMs,
      lastReviewAtMs,
      updatedAtMs,
      deviceId,
      isSynced);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserLexemeCard &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.lexemeId == this.lexemeId &&
          other.registerId == this.registerId &&
          other.state == this.state &&
          other.difficulty == this.difficulty &&
          other.stability == this.stability &&
          other.elapsedDays == this.elapsedDays &&
          other.scheduledDays == this.scheduledDays &&
          other.reps == this.reps &&
          other.lapses == this.lapses &&
          other.dueAtMs == this.dueAtMs &&
          other.lastReviewAtMs == this.lastReviewAtMs &&
          other.updatedAtMs == this.updatedAtMs &&
          other.deviceId == this.deviceId &&
          other.isSynced == this.isSynced);
}

class UserLexemeCardsCompanion extends UpdateCompanion<UserLexemeCard> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> lexemeId;
  final Value<String> registerId;
  final Value<int> state;
  final Value<double> difficulty;
  final Value<double> stability;
  final Value<double> elapsedDays;
  final Value<double> scheduledDays;
  final Value<int> reps;
  final Value<int> lapses;
  final Value<int> dueAtMs;
  final Value<int?> lastReviewAtMs;
  final Value<int> updatedAtMs;
  final Value<String> deviceId;
  final Value<int> isSynced;
  final Value<int> rowid;
  const UserLexemeCardsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.lexemeId = const Value.absent(),
    this.registerId = const Value.absent(),
    this.state = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.stability = const Value.absent(),
    this.elapsedDays = const Value.absent(),
    this.scheduledDays = const Value.absent(),
    this.reps = const Value.absent(),
    this.lapses = const Value.absent(),
    this.dueAtMs = const Value.absent(),
    this.lastReviewAtMs = const Value.absent(),
    this.updatedAtMs = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.isSynced = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserLexemeCardsCompanion.insert({
    required String id,
    required String userId,
    required String lexemeId,
    required String registerId,
    this.state = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.stability = const Value.absent(),
    this.elapsedDays = const Value.absent(),
    this.scheduledDays = const Value.absent(),
    this.reps = const Value.absent(),
    this.lapses = const Value.absent(),
    required int dueAtMs,
    this.lastReviewAtMs = const Value.absent(),
    this.updatedAtMs = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.isSynced = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        userId = Value(userId),
        lexemeId = Value(lexemeId),
        registerId = Value(registerId),
        dueAtMs = Value(dueAtMs);
  static Insertable<UserLexemeCard> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? lexemeId,
    Expression<String>? registerId,
    Expression<int>? state,
    Expression<double>? difficulty,
    Expression<double>? stability,
    Expression<double>? elapsedDays,
    Expression<double>? scheduledDays,
    Expression<int>? reps,
    Expression<int>? lapses,
    Expression<int>? dueAtMs,
    Expression<int>? lastReviewAtMs,
    Expression<int>? updatedAtMs,
    Expression<String>? deviceId,
    Expression<int>? isSynced,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (lexemeId != null) 'lexeme_id': lexemeId,
      if (registerId != null) 'register_id': registerId,
      if (state != null) 'state': state,
      if (difficulty != null) 'difficulty': difficulty,
      if (stability != null) 'stability': stability,
      if (elapsedDays != null) 'elapsed_days': elapsedDays,
      if (scheduledDays != null) 'scheduled_days': scheduledDays,
      if (reps != null) 'reps': reps,
      if (lapses != null) 'lapses': lapses,
      if (dueAtMs != null) 'due_at_ms': dueAtMs,
      if (lastReviewAtMs != null) 'last_review_at_ms': lastReviewAtMs,
      if (updatedAtMs != null) 'updated_at_ms': updatedAtMs,
      if (deviceId != null) 'device_id': deviceId,
      if (isSynced != null) 'is_synced': isSynced,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserLexemeCardsCompanion copyWith(
      {Value<String>? id,
      Value<String>? userId,
      Value<String>? lexemeId,
      Value<String>? registerId,
      Value<int>? state,
      Value<double>? difficulty,
      Value<double>? stability,
      Value<double>? elapsedDays,
      Value<double>? scheduledDays,
      Value<int>? reps,
      Value<int>? lapses,
      Value<int>? dueAtMs,
      Value<int?>? lastReviewAtMs,
      Value<int>? updatedAtMs,
      Value<String>? deviceId,
      Value<int>? isSynced,
      Value<int>? rowid}) {
    return UserLexemeCardsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      lexemeId: lexemeId ?? this.lexemeId,
      registerId: registerId ?? this.registerId,
      state: state ?? this.state,
      difficulty: difficulty ?? this.difficulty,
      stability: stability ?? this.stability,
      elapsedDays: elapsedDays ?? this.elapsedDays,
      scheduledDays: scheduledDays ?? this.scheduledDays,
      reps: reps ?? this.reps,
      lapses: lapses ?? this.lapses,
      dueAtMs: dueAtMs ?? this.dueAtMs,
      lastReviewAtMs: lastReviewAtMs ?? this.lastReviewAtMs,
      updatedAtMs: updatedAtMs ?? this.updatedAtMs,
      deviceId: deviceId ?? this.deviceId,
      isSynced: isSynced ?? this.isSynced,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (lexemeId.present) {
      map['lexeme_id'] = Variable<String>(lexemeId.value);
    }
    if (registerId.present) {
      map['register_id'] = Variable<String>(registerId.value);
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
    if (elapsedDays.present) {
      map['elapsed_days'] = Variable<double>(elapsedDays.value);
    }
    if (scheduledDays.present) {
      map['scheduled_days'] = Variable<double>(scheduledDays.value);
    }
    if (reps.present) {
      map['reps'] = Variable<int>(reps.value);
    }
    if (lapses.present) {
      map['lapses'] = Variable<int>(lapses.value);
    }
    if (dueAtMs.present) {
      map['due_at_ms'] = Variable<int>(dueAtMs.value);
    }
    if (lastReviewAtMs.present) {
      map['last_review_at_ms'] = Variable<int>(lastReviewAtMs.value);
    }
    if (updatedAtMs.present) {
      map['updated_at_ms'] = Variable<int>(updatedAtMs.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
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
    return (StringBuffer('UserLexemeCardsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('lexemeId: $lexemeId, ')
          ..write('registerId: $registerId, ')
          ..write('state: $state, ')
          ..write('difficulty: $difficulty, ')
          ..write('stability: $stability, ')
          ..write('elapsedDays: $elapsedDays, ')
          ..write('scheduledDays: $scheduledDays, ')
          ..write('reps: $reps, ')
          ..write('lapses: $lapses, ')
          ..write('dueAtMs: $dueAtMs, ')
          ..write('lastReviewAtMs: $lastReviewAtMs, ')
          ..write('updatedAtMs: $updatedAtMs, ')
          ..write('deviceId: $deviceId, ')
          ..write('isSynced: $isSynced, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LexemeReviewLogsTable extends LexemeReviewLogs
    with TableInfo<$LexemeReviewLogsTable, LexemeReviewLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LexemeReviewLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
      'user_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _cardIdMeta = const VerificationMeta('cardId');
  @override
  late final GeneratedColumn<String> cardId = GeneratedColumn<String>(
      'card_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES user_lexeme_cards (id)'));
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
  static const VerificationMeta _durationMsMeta =
      const VerificationMeta('durationMs');
  @override
  late final GeneratedColumn<int> durationMs = GeneratedColumn<int>(
      'duration_ms', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _reviewedAtMsMeta =
      const VerificationMeta('reviewedAtMs');
  @override
  late final GeneratedColumn<int> reviewedAtMs = GeneratedColumn<int>(
      'reviewed_at_ms', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _deviceIdMeta =
      const VerificationMeta('deviceId');
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
      'device_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('local'));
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
        id,
        userId,
        cardId,
        rating,
        scheduledDays,
        elapsedDays,
        durationMs,
        reviewedAtMs,
        deviceId,
        isSynced
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lexeme_review_logs';
  @override
  VerificationContext validateIntegrity(Insertable<LexemeReviewLog> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta,
          userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    } else if (isInserting) {
      context.missing(_userIdMeta);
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
    if (data.containsKey('duration_ms')) {
      context.handle(
          _durationMsMeta,
          durationMs.isAcceptableOrUnknown(
              data['duration_ms']!, _durationMsMeta));
    }
    if (data.containsKey('reviewed_at_ms')) {
      context.handle(
          _reviewedAtMsMeta,
          reviewedAtMs.isAcceptableOrUnknown(
              data['reviewed_at_ms']!, _reviewedAtMsMeta));
    } else if (isInserting) {
      context.missing(_reviewedAtMsMeta);
    }
    if (data.containsKey('device_id')) {
      context.handle(_deviceIdMeta,
          deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta));
    }
    if (data.containsKey('is_synced')) {
      context.handle(_isSyncedMeta,
          isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LexemeReviewLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LexemeReviewLog(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      userId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user_id'])!,
      cardId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}card_id'])!,
      rating: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}rating'])!,
      scheduledDays: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}scheduled_days'])!,
      elapsedDays: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}elapsed_days'])!,
      durationMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}duration_ms'])!,
      reviewedAtMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}reviewed_at_ms'])!,
      deviceId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}device_id'])!,
      isSynced: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}is_synced'])!,
    );
  }

  @override
  $LexemeReviewLogsTable createAlias(String alias) {
    return $LexemeReviewLogsTable(attachedDatabase, alias);
  }
}

class LexemeReviewLog extends DataClass implements Insertable<LexemeReviewLog> {
  /// Globally unique event ID for conflict-free union sync.
  final String id;

  /// Owner user ID.
  final String userId;

  /// Foreign key to the owning [UserLexemeCards] row.
  final String cardId;

  /// FSRS rating: 1=Again, 2=Hard, 3=Good, 4=Easy.
  final int rating;

  /// Days scheduled as a result of this review.
  final double scheduledDays;

  /// Days elapsed prior to this review.
  final double elapsedDays;

  /// Learner response latency in milliseconds.
  final int durationMs;

  /// UTC epoch milliseconds when reviewed.
  final int reviewedAtMs;

  /// Originating device ID for multi-device auditability.
  final String deviceId;

  /// Sync marker: 0 = dirty/local, 1 = uploaded.
  final int isSynced;
  const LexemeReviewLog(
      {required this.id,
      required this.userId,
      required this.cardId,
      required this.rating,
      required this.scheduledDays,
      required this.elapsedDays,
      required this.durationMs,
      required this.reviewedAtMs,
      required this.deviceId,
      required this.isSynced});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['card_id'] = Variable<String>(cardId);
    map['rating'] = Variable<int>(rating);
    map['scheduled_days'] = Variable<double>(scheduledDays);
    map['elapsed_days'] = Variable<double>(elapsedDays);
    map['duration_ms'] = Variable<int>(durationMs);
    map['reviewed_at_ms'] = Variable<int>(reviewedAtMs);
    map['device_id'] = Variable<String>(deviceId);
    map['is_synced'] = Variable<int>(isSynced);
    return map;
  }

  LexemeReviewLogsCompanion toCompanion(bool nullToAbsent) {
    return LexemeReviewLogsCompanion(
      id: Value(id),
      userId: Value(userId),
      cardId: Value(cardId),
      rating: Value(rating),
      scheduledDays: Value(scheduledDays),
      elapsedDays: Value(elapsedDays),
      durationMs: Value(durationMs),
      reviewedAtMs: Value(reviewedAtMs),
      deviceId: Value(deviceId),
      isSynced: Value(isSynced),
    );
  }

  factory LexemeReviewLog.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LexemeReviewLog(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      cardId: serializer.fromJson<String>(json['cardId']),
      rating: serializer.fromJson<int>(json['rating']),
      scheduledDays: serializer.fromJson<double>(json['scheduledDays']),
      elapsedDays: serializer.fromJson<double>(json['elapsedDays']),
      durationMs: serializer.fromJson<int>(json['durationMs']),
      reviewedAtMs: serializer.fromJson<int>(json['reviewedAtMs']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      isSynced: serializer.fromJson<int>(json['isSynced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'cardId': serializer.toJson<String>(cardId),
      'rating': serializer.toJson<int>(rating),
      'scheduledDays': serializer.toJson<double>(scheduledDays),
      'elapsedDays': serializer.toJson<double>(elapsedDays),
      'durationMs': serializer.toJson<int>(durationMs),
      'reviewedAtMs': serializer.toJson<int>(reviewedAtMs),
      'deviceId': serializer.toJson<String>(deviceId),
      'isSynced': serializer.toJson<int>(isSynced),
    };
  }

  LexemeReviewLog copyWith(
          {String? id,
          String? userId,
          String? cardId,
          int? rating,
          double? scheduledDays,
          double? elapsedDays,
          int? durationMs,
          int? reviewedAtMs,
          String? deviceId,
          int? isSynced}) =>
      LexemeReviewLog(
        id: id ?? this.id,
        userId: userId ?? this.userId,
        cardId: cardId ?? this.cardId,
        rating: rating ?? this.rating,
        scheduledDays: scheduledDays ?? this.scheduledDays,
        elapsedDays: elapsedDays ?? this.elapsedDays,
        durationMs: durationMs ?? this.durationMs,
        reviewedAtMs: reviewedAtMs ?? this.reviewedAtMs,
        deviceId: deviceId ?? this.deviceId,
        isSynced: isSynced ?? this.isSynced,
      );
  LexemeReviewLog copyWithCompanion(LexemeReviewLogsCompanion data) {
    return LexemeReviewLog(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      cardId: data.cardId.present ? data.cardId.value : this.cardId,
      rating: data.rating.present ? data.rating.value : this.rating,
      scheduledDays: data.scheduledDays.present
          ? data.scheduledDays.value
          : this.scheduledDays,
      elapsedDays:
          data.elapsedDays.present ? data.elapsedDays.value : this.elapsedDays,
      durationMs:
          data.durationMs.present ? data.durationMs.value : this.durationMs,
      reviewedAtMs: data.reviewedAtMs.present
          ? data.reviewedAtMs.value
          : this.reviewedAtMs,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LexemeReviewLog(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('cardId: $cardId, ')
          ..write('rating: $rating, ')
          ..write('scheduledDays: $scheduledDays, ')
          ..write('elapsedDays: $elapsedDays, ')
          ..write('durationMs: $durationMs, ')
          ..write('reviewedAtMs: $reviewedAtMs, ')
          ..write('deviceId: $deviceId, ')
          ..write('isSynced: $isSynced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, userId, cardId, rating, scheduledDays,
      elapsedDays, durationMs, reviewedAtMs, deviceId, isSynced);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LexemeReviewLog &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.cardId == this.cardId &&
          other.rating == this.rating &&
          other.scheduledDays == this.scheduledDays &&
          other.elapsedDays == this.elapsedDays &&
          other.durationMs == this.durationMs &&
          other.reviewedAtMs == this.reviewedAtMs &&
          other.deviceId == this.deviceId &&
          other.isSynced == this.isSynced);
}

class LexemeReviewLogsCompanion extends UpdateCompanion<LexemeReviewLog> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> cardId;
  final Value<int> rating;
  final Value<double> scheduledDays;
  final Value<double> elapsedDays;
  final Value<int> durationMs;
  final Value<int> reviewedAtMs;
  final Value<String> deviceId;
  final Value<int> isSynced;
  final Value<int> rowid;
  const LexemeReviewLogsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.cardId = const Value.absent(),
    this.rating = const Value.absent(),
    this.scheduledDays = const Value.absent(),
    this.elapsedDays = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.reviewedAtMs = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.isSynced = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LexemeReviewLogsCompanion.insert({
    required String id,
    required String userId,
    required String cardId,
    required int rating,
    required double scheduledDays,
    required double elapsedDays,
    this.durationMs = const Value.absent(),
    required int reviewedAtMs,
    this.deviceId = const Value.absent(),
    this.isSynced = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        userId = Value(userId),
        cardId = Value(cardId),
        rating = Value(rating),
        scheduledDays = Value(scheduledDays),
        elapsedDays = Value(elapsedDays),
        reviewedAtMs = Value(reviewedAtMs);
  static Insertable<LexemeReviewLog> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? cardId,
    Expression<int>? rating,
    Expression<double>? scheduledDays,
    Expression<double>? elapsedDays,
    Expression<int>? durationMs,
    Expression<int>? reviewedAtMs,
    Expression<String>? deviceId,
    Expression<int>? isSynced,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (cardId != null) 'card_id': cardId,
      if (rating != null) 'rating': rating,
      if (scheduledDays != null) 'scheduled_days': scheduledDays,
      if (elapsedDays != null) 'elapsed_days': elapsedDays,
      if (durationMs != null) 'duration_ms': durationMs,
      if (reviewedAtMs != null) 'reviewed_at_ms': reviewedAtMs,
      if (deviceId != null) 'device_id': deviceId,
      if (isSynced != null) 'is_synced': isSynced,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LexemeReviewLogsCompanion copyWith(
      {Value<String>? id,
      Value<String>? userId,
      Value<String>? cardId,
      Value<int>? rating,
      Value<double>? scheduledDays,
      Value<double>? elapsedDays,
      Value<int>? durationMs,
      Value<int>? reviewedAtMs,
      Value<String>? deviceId,
      Value<int>? isSynced,
      Value<int>? rowid}) {
    return LexemeReviewLogsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      cardId: cardId ?? this.cardId,
      rating: rating ?? this.rating,
      scheduledDays: scheduledDays ?? this.scheduledDays,
      elapsedDays: elapsedDays ?? this.elapsedDays,
      durationMs: durationMs ?? this.durationMs,
      reviewedAtMs: reviewedAtMs ?? this.reviewedAtMs,
      deviceId: deviceId ?? this.deviceId,
      isSynced: isSynced ?? this.isSynced,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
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
    if (durationMs.present) {
      map['duration_ms'] = Variable<int>(durationMs.value);
    }
    if (reviewedAtMs.present) {
      map['reviewed_at_ms'] = Variable<int>(reviewedAtMs.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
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
    return (StringBuffer('LexemeReviewLogsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('cardId: $cardId, ')
          ..write('rating: $rating, ')
          ..write('scheduledDays: $scheduledDays, ')
          ..write('elapsedDays: $elapsedDays, ')
          ..write('durationMs: $durationMs, ')
          ..write('reviewedAtMs: $reviewedAtMs, ')
          ..write('deviceId: $deviceId, ')
          ..write('isSynced: $isSynced, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserXpLedgerTable extends UserXpLedger
    with TableInfo<$UserXpLedgerTable, UserXpLedgerData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserXpLedgerTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
      'user_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sourceTypeMeta =
      const VerificationMeta('sourceType');
  @override
  late final GeneratedColumn<String> sourceType = GeneratedColumn<String>(
      'source_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sourceIdMeta =
      const VerificationMeta('sourceId');
  @override
  late final GeneratedColumn<String> sourceId = GeneratedColumn<String>(
      'source_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _xpAmountMeta =
      const VerificationMeta('xpAmount');
  @override
  late final GeneratedColumn<int> xpAmount = GeneratedColumn<int>(
      'xp_amount', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _earnedAtMsMeta =
      const VerificationMeta('earnedAtMs');
  @override
  late final GeneratedColumn<int> earnedAtMs = GeneratedColumn<int>(
      'earned_at_ms', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _deviceIdMeta =
      const VerificationMeta('deviceId');
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
      'device_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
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
        id,
        userId,
        sourceType,
        sourceId,
        xpAmount,
        earnedAtMs,
        deviceId,
        isSynced
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_xp_ledger';
  @override
  VerificationContext validateIntegrity(Insertable<UserXpLedgerData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta,
          userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('source_type')) {
      context.handle(
          _sourceTypeMeta,
          sourceType.isAcceptableOrUnknown(
              data['source_type']!, _sourceTypeMeta));
    } else if (isInserting) {
      context.missing(_sourceTypeMeta);
    }
    if (data.containsKey('source_id')) {
      context.handle(_sourceIdMeta,
          sourceId.isAcceptableOrUnknown(data['source_id']!, _sourceIdMeta));
    } else if (isInserting) {
      context.missing(_sourceIdMeta);
    }
    if (data.containsKey('xp_amount')) {
      context.handle(_xpAmountMeta,
          xpAmount.isAcceptableOrUnknown(data['xp_amount']!, _xpAmountMeta));
    } else if (isInserting) {
      context.missing(_xpAmountMeta);
    }
    if (data.containsKey('earned_at_ms')) {
      context.handle(
          _earnedAtMsMeta,
          earnedAtMs.isAcceptableOrUnknown(
              data['earned_at_ms']!, _earnedAtMsMeta));
    } else if (isInserting) {
      context.missing(_earnedAtMsMeta);
    }
    if (data.containsKey('device_id')) {
      context.handle(_deviceIdMeta,
          deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta));
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('is_synced')) {
      context.handle(_isSyncedMeta,
          isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserXpLedgerData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserXpLedgerData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      userId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user_id'])!,
      sourceType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}source_type'])!,
      sourceId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}source_id'])!,
      xpAmount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}xp_amount'])!,
      earnedAtMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}earned_at_ms'])!,
      deviceId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}device_id'])!,
      isSynced: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}is_synced'])!,
    );
  }

  @override
  $UserXpLedgerTable createAlias(String alias) {
    return $UserXpLedgerTable(attachedDatabase, alias);
  }
}

class UserXpLedgerData extends DataClass
    implements Insertable<UserXpLedgerData> {
  /// Globally unique event ID (UUID) so union merges are idempotent.
  final String id;

  /// Owner user ID ('local_user' or Supabase auth UUID).
  final String userId;

  /// One of: 'lesson', 'quest', 'review', 'streak_bonus'.
  final String sourceType;

  /// Referenced lesson, quest, or card ID.
  final String sourceId;

  /// XP amount earned (must be non-negative).
  final int xpAmount;

  /// UTC epoch milliseconds when earned.
  final int earnedAtMs;

  /// Originating device identifier for auditability.
  final String deviceId;

  /// Sync marker: 0 = dirty/local, 1 = uploaded.
  final int isSynced;
  const UserXpLedgerData(
      {required this.id,
      required this.userId,
      required this.sourceType,
      required this.sourceId,
      required this.xpAmount,
      required this.earnedAtMs,
      required this.deviceId,
      required this.isSynced});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['source_type'] = Variable<String>(sourceType);
    map['source_id'] = Variable<String>(sourceId);
    map['xp_amount'] = Variable<int>(xpAmount);
    map['earned_at_ms'] = Variable<int>(earnedAtMs);
    map['device_id'] = Variable<String>(deviceId);
    map['is_synced'] = Variable<int>(isSynced);
    return map;
  }

  UserXpLedgerCompanion toCompanion(bool nullToAbsent) {
    return UserXpLedgerCompanion(
      id: Value(id),
      userId: Value(userId),
      sourceType: Value(sourceType),
      sourceId: Value(sourceId),
      xpAmount: Value(xpAmount),
      earnedAtMs: Value(earnedAtMs),
      deviceId: Value(deviceId),
      isSynced: Value(isSynced),
    );
  }

  factory UserXpLedgerData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserXpLedgerData(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      sourceType: serializer.fromJson<String>(json['sourceType']),
      sourceId: serializer.fromJson<String>(json['sourceId']),
      xpAmount: serializer.fromJson<int>(json['xpAmount']),
      earnedAtMs: serializer.fromJson<int>(json['earnedAtMs']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      isSynced: serializer.fromJson<int>(json['isSynced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'sourceType': serializer.toJson<String>(sourceType),
      'sourceId': serializer.toJson<String>(sourceId),
      'xpAmount': serializer.toJson<int>(xpAmount),
      'earnedAtMs': serializer.toJson<int>(earnedAtMs),
      'deviceId': serializer.toJson<String>(deviceId),
      'isSynced': serializer.toJson<int>(isSynced),
    };
  }

  UserXpLedgerData copyWith(
          {String? id,
          String? userId,
          String? sourceType,
          String? sourceId,
          int? xpAmount,
          int? earnedAtMs,
          String? deviceId,
          int? isSynced}) =>
      UserXpLedgerData(
        id: id ?? this.id,
        userId: userId ?? this.userId,
        sourceType: sourceType ?? this.sourceType,
        sourceId: sourceId ?? this.sourceId,
        xpAmount: xpAmount ?? this.xpAmount,
        earnedAtMs: earnedAtMs ?? this.earnedAtMs,
        deviceId: deviceId ?? this.deviceId,
        isSynced: isSynced ?? this.isSynced,
      );
  UserXpLedgerData copyWithCompanion(UserXpLedgerCompanion data) {
    return UserXpLedgerData(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      sourceType:
          data.sourceType.present ? data.sourceType.value : this.sourceType,
      sourceId: data.sourceId.present ? data.sourceId.value : this.sourceId,
      xpAmount: data.xpAmount.present ? data.xpAmount.value : this.xpAmount,
      earnedAtMs:
          data.earnedAtMs.present ? data.earnedAtMs.value : this.earnedAtMs,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserXpLedgerData(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('sourceType: $sourceType, ')
          ..write('sourceId: $sourceId, ')
          ..write('xpAmount: $xpAmount, ')
          ..write('earnedAtMs: $earnedAtMs, ')
          ..write('deviceId: $deviceId, ')
          ..write('isSynced: $isSynced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, userId, sourceType, sourceId, xpAmount,
      earnedAtMs, deviceId, isSynced);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserXpLedgerData &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.sourceType == this.sourceType &&
          other.sourceId == this.sourceId &&
          other.xpAmount == this.xpAmount &&
          other.earnedAtMs == this.earnedAtMs &&
          other.deviceId == this.deviceId &&
          other.isSynced == this.isSynced);
}

class UserXpLedgerCompanion extends UpdateCompanion<UserXpLedgerData> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> sourceType;
  final Value<String> sourceId;
  final Value<int> xpAmount;
  final Value<int> earnedAtMs;
  final Value<String> deviceId;
  final Value<int> isSynced;
  final Value<int> rowid;
  const UserXpLedgerCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.sourceType = const Value.absent(),
    this.sourceId = const Value.absent(),
    this.xpAmount = const Value.absent(),
    this.earnedAtMs = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.isSynced = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserXpLedgerCompanion.insert({
    required String id,
    required String userId,
    required String sourceType,
    required String sourceId,
    required int xpAmount,
    required int earnedAtMs,
    required String deviceId,
    this.isSynced = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        userId = Value(userId),
        sourceType = Value(sourceType),
        sourceId = Value(sourceId),
        xpAmount = Value(xpAmount),
        earnedAtMs = Value(earnedAtMs),
        deviceId = Value(deviceId);
  static Insertable<UserXpLedgerData> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? sourceType,
    Expression<String>? sourceId,
    Expression<int>? xpAmount,
    Expression<int>? earnedAtMs,
    Expression<String>? deviceId,
    Expression<int>? isSynced,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (sourceType != null) 'source_type': sourceType,
      if (sourceId != null) 'source_id': sourceId,
      if (xpAmount != null) 'xp_amount': xpAmount,
      if (earnedAtMs != null) 'earned_at_ms': earnedAtMs,
      if (deviceId != null) 'device_id': deviceId,
      if (isSynced != null) 'is_synced': isSynced,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserXpLedgerCompanion copyWith(
      {Value<String>? id,
      Value<String>? userId,
      Value<String>? sourceType,
      Value<String>? sourceId,
      Value<int>? xpAmount,
      Value<int>? earnedAtMs,
      Value<String>? deviceId,
      Value<int>? isSynced,
      Value<int>? rowid}) {
    return UserXpLedgerCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      sourceType: sourceType ?? this.sourceType,
      sourceId: sourceId ?? this.sourceId,
      xpAmount: xpAmount ?? this.xpAmount,
      earnedAtMs: earnedAtMs ?? this.earnedAtMs,
      deviceId: deviceId ?? this.deviceId,
      isSynced: isSynced ?? this.isSynced,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (sourceType.present) {
      map['source_type'] = Variable<String>(sourceType.value);
    }
    if (sourceId.present) {
      map['source_id'] = Variable<String>(sourceId.value);
    }
    if (xpAmount.present) {
      map['xp_amount'] = Variable<int>(xpAmount.value);
    }
    if (earnedAtMs.present) {
      map['earned_at_ms'] = Variable<int>(earnedAtMs.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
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
    return (StringBuffer('UserXpLedgerCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('sourceType: $sourceType, ')
          ..write('sourceId: $sourceId, ')
          ..write('xpAmount: $xpAmount, ')
          ..write('earnedAtMs: $earnedAtMs, ')
          ..write('deviceId: $deviceId, ')
          ..write('isSynced: $isSynced, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserQuestsTable extends UserQuests
    with TableInfo<$UserQuestsTable, UserQuest> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserQuestsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
      'user_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _questIdMeta =
      const VerificationMeta('questId');
  @override
  late final GeneratedColumn<String> questId = GeneratedColumn<String>(
      'quest_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _badgeMeta = const VerificationMeta('badge');
  @override
  late final GeneratedColumn<String> badge = GeneratedColumn<String>(
      'badge', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('Active'));
  static const VerificationMeta _progressMeta =
      const VerificationMeta('progress');
  @override
  late final GeneratedColumn<int> progress = GeneratedColumn<int>(
      'progress', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _targetMeta = const VerificationMeta('target');
  @override
  late final GeneratedColumn<int> target = GeneratedColumn<int>(
      'target', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _xpRewardMeta =
      const VerificationMeta('xpReward');
  @override
  late final GeneratedColumn<int> xpReward = GeneratedColumn<int>(
      'xp_reward', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(100));
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('active'));
  static const VerificationMeta _expiresAtMsMeta =
      const VerificationMeta('expiresAtMs');
  @override
  late final GeneratedColumn<int> expiresAtMs = GeneratedColumn<int>(
      'expires_at_ms', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _updatedAtMsMeta =
      const VerificationMeta('updatedAtMs');
  @override
  late final GeneratedColumn<int> updatedAtMs = GeneratedColumn<int>(
      'updated_at_ms', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _deviceIdMeta =
      const VerificationMeta('deviceId');
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
      'device_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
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
        id,
        userId,
        questId,
        title,
        badge,
        progress,
        target,
        xpReward,
        status,
        expiresAtMs,
        updatedAtMs,
        deviceId,
        isSynced
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_quests';
  @override
  VerificationContext validateIntegrity(Insertable<UserQuest> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta,
          userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('quest_id')) {
      context.handle(_questIdMeta,
          questId.isAcceptableOrUnknown(data['quest_id']!, _questIdMeta));
    } else if (isInserting) {
      context.missing(_questIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('badge')) {
      context.handle(
          _badgeMeta, badge.isAcceptableOrUnknown(data['badge']!, _badgeMeta));
    }
    if (data.containsKey('progress')) {
      context.handle(_progressMeta,
          progress.isAcceptableOrUnknown(data['progress']!, _progressMeta));
    }
    if (data.containsKey('target')) {
      context.handle(_targetMeta,
          target.isAcceptableOrUnknown(data['target']!, _targetMeta));
    } else if (isInserting) {
      context.missing(_targetMeta);
    }
    if (data.containsKey('xp_reward')) {
      context.handle(_xpRewardMeta,
          xpReward.isAcceptableOrUnknown(data['xp_reward']!, _xpRewardMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('expires_at_ms')) {
      context.handle(
          _expiresAtMsMeta,
          expiresAtMs.isAcceptableOrUnknown(
              data['expires_at_ms']!, _expiresAtMsMeta));
    }
    if (data.containsKey('updated_at_ms')) {
      context.handle(
          _updatedAtMsMeta,
          updatedAtMs.isAcceptableOrUnknown(
              data['updated_at_ms']!, _updatedAtMsMeta));
    }
    if (data.containsKey('device_id')) {
      context.handle(_deviceIdMeta,
          deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta));
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('is_synced')) {
      context.handle(_isSyncedMeta,
          isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserQuest map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserQuest(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      userId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user_id'])!,
      questId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}quest_id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      badge: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}badge'])!,
      progress: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}progress'])!,
      target: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}target'])!,
      xpReward: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}xp_reward'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      expiresAtMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}expires_at_ms'])!,
      updatedAtMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}updated_at_ms'])!,
      deviceId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}device_id'])!,
      isSynced: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}is_synced'])!,
    );
  }

  @override
  $UserQuestsTable createAlias(String alias) {
    return $UserQuestsTable(attachedDatabase, alias);
  }
}

class UserQuest extends DataClass implements Insertable<UserQuest> {
  /// Composite or UUID primary key (e.g., '<userId>:<questId>').
  final String id;

  /// Owner user ID.
  final String userId;

  /// Quest definition slug.
  final String questId;

  /// Localized quest title.
  final String title;

  /// Badge category ('Active', 'Ranked', 'Daily', 'Practice', 'Locked').
  final String badge;

  /// Current numeric progress.
  final int progress;

  /// Goal threshold to complete the quest.
  final int target;

  /// Bonus XP granted when completed.
  final int xpReward;

  /// One of: 'active', 'completed', 'expired', 'locked'.
  final String status;

  /// UTC epoch milliseconds when this quest expires (0 if non-expiring).
  final int expiresAtMs;

  /// UTC epoch milliseconds of last state mutation.
  final int updatedAtMs;

  /// Originating device ID used for deterministic LWW tie-breaking.
  final String deviceId;

  /// Sync marker: 0 = dirty/local, 1 = uploaded.
  final int isSynced;
  const UserQuest(
      {required this.id,
      required this.userId,
      required this.questId,
      required this.title,
      required this.badge,
      required this.progress,
      required this.target,
      required this.xpReward,
      required this.status,
      required this.expiresAtMs,
      required this.updatedAtMs,
      required this.deviceId,
      required this.isSynced});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['quest_id'] = Variable<String>(questId);
    map['title'] = Variable<String>(title);
    map['badge'] = Variable<String>(badge);
    map['progress'] = Variable<int>(progress);
    map['target'] = Variable<int>(target);
    map['xp_reward'] = Variable<int>(xpReward);
    map['status'] = Variable<String>(status);
    map['expires_at_ms'] = Variable<int>(expiresAtMs);
    map['updated_at_ms'] = Variable<int>(updatedAtMs);
    map['device_id'] = Variable<String>(deviceId);
    map['is_synced'] = Variable<int>(isSynced);
    return map;
  }

  UserQuestsCompanion toCompanion(bool nullToAbsent) {
    return UserQuestsCompanion(
      id: Value(id),
      userId: Value(userId),
      questId: Value(questId),
      title: Value(title),
      badge: Value(badge),
      progress: Value(progress),
      target: Value(target),
      xpReward: Value(xpReward),
      status: Value(status),
      expiresAtMs: Value(expiresAtMs),
      updatedAtMs: Value(updatedAtMs),
      deviceId: Value(deviceId),
      isSynced: Value(isSynced),
    );
  }

  factory UserQuest.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserQuest(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      questId: serializer.fromJson<String>(json['questId']),
      title: serializer.fromJson<String>(json['title']),
      badge: serializer.fromJson<String>(json['badge']),
      progress: serializer.fromJson<int>(json['progress']),
      target: serializer.fromJson<int>(json['target']),
      xpReward: serializer.fromJson<int>(json['xpReward']),
      status: serializer.fromJson<String>(json['status']),
      expiresAtMs: serializer.fromJson<int>(json['expiresAtMs']),
      updatedAtMs: serializer.fromJson<int>(json['updatedAtMs']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      isSynced: serializer.fromJson<int>(json['isSynced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'questId': serializer.toJson<String>(questId),
      'title': serializer.toJson<String>(title),
      'badge': serializer.toJson<String>(badge),
      'progress': serializer.toJson<int>(progress),
      'target': serializer.toJson<int>(target),
      'xpReward': serializer.toJson<int>(xpReward),
      'status': serializer.toJson<String>(status),
      'expiresAtMs': serializer.toJson<int>(expiresAtMs),
      'updatedAtMs': serializer.toJson<int>(updatedAtMs),
      'deviceId': serializer.toJson<String>(deviceId),
      'isSynced': serializer.toJson<int>(isSynced),
    };
  }

  UserQuest copyWith(
          {String? id,
          String? userId,
          String? questId,
          String? title,
          String? badge,
          int? progress,
          int? target,
          int? xpReward,
          String? status,
          int? expiresAtMs,
          int? updatedAtMs,
          String? deviceId,
          int? isSynced}) =>
      UserQuest(
        id: id ?? this.id,
        userId: userId ?? this.userId,
        questId: questId ?? this.questId,
        title: title ?? this.title,
        badge: badge ?? this.badge,
        progress: progress ?? this.progress,
        target: target ?? this.target,
        xpReward: xpReward ?? this.xpReward,
        status: status ?? this.status,
        expiresAtMs: expiresAtMs ?? this.expiresAtMs,
        updatedAtMs: updatedAtMs ?? this.updatedAtMs,
        deviceId: deviceId ?? this.deviceId,
        isSynced: isSynced ?? this.isSynced,
      );
  UserQuest copyWithCompanion(UserQuestsCompanion data) {
    return UserQuest(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      questId: data.questId.present ? data.questId.value : this.questId,
      title: data.title.present ? data.title.value : this.title,
      badge: data.badge.present ? data.badge.value : this.badge,
      progress: data.progress.present ? data.progress.value : this.progress,
      target: data.target.present ? data.target.value : this.target,
      xpReward: data.xpReward.present ? data.xpReward.value : this.xpReward,
      status: data.status.present ? data.status.value : this.status,
      expiresAtMs:
          data.expiresAtMs.present ? data.expiresAtMs.value : this.expiresAtMs,
      updatedAtMs:
          data.updatedAtMs.present ? data.updatedAtMs.value : this.updatedAtMs,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserQuest(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('questId: $questId, ')
          ..write('title: $title, ')
          ..write('badge: $badge, ')
          ..write('progress: $progress, ')
          ..write('target: $target, ')
          ..write('xpReward: $xpReward, ')
          ..write('status: $status, ')
          ..write('expiresAtMs: $expiresAtMs, ')
          ..write('updatedAtMs: $updatedAtMs, ')
          ..write('deviceId: $deviceId, ')
          ..write('isSynced: $isSynced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, userId, questId, title, badge, progress,
      target, xpReward, status, expiresAtMs, updatedAtMs, deviceId, isSynced);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserQuest &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.questId == this.questId &&
          other.title == this.title &&
          other.badge == this.badge &&
          other.progress == this.progress &&
          other.target == this.target &&
          other.xpReward == this.xpReward &&
          other.status == this.status &&
          other.expiresAtMs == this.expiresAtMs &&
          other.updatedAtMs == this.updatedAtMs &&
          other.deviceId == this.deviceId &&
          other.isSynced == this.isSynced);
}

class UserQuestsCompanion extends UpdateCompanion<UserQuest> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> questId;
  final Value<String> title;
  final Value<String> badge;
  final Value<int> progress;
  final Value<int> target;
  final Value<int> xpReward;
  final Value<String> status;
  final Value<int> expiresAtMs;
  final Value<int> updatedAtMs;
  final Value<String> deviceId;
  final Value<int> isSynced;
  final Value<int> rowid;
  const UserQuestsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.questId = const Value.absent(),
    this.title = const Value.absent(),
    this.badge = const Value.absent(),
    this.progress = const Value.absent(),
    this.target = const Value.absent(),
    this.xpReward = const Value.absent(),
    this.status = const Value.absent(),
    this.expiresAtMs = const Value.absent(),
    this.updatedAtMs = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.isSynced = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserQuestsCompanion.insert({
    required String id,
    required String userId,
    required String questId,
    required String title,
    this.badge = const Value.absent(),
    this.progress = const Value.absent(),
    required int target,
    this.xpReward = const Value.absent(),
    this.status = const Value.absent(),
    this.expiresAtMs = const Value.absent(),
    this.updatedAtMs = const Value.absent(),
    required String deviceId,
    this.isSynced = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        userId = Value(userId),
        questId = Value(questId),
        title = Value(title),
        target = Value(target),
        deviceId = Value(deviceId);
  static Insertable<UserQuest> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? questId,
    Expression<String>? title,
    Expression<String>? badge,
    Expression<int>? progress,
    Expression<int>? target,
    Expression<int>? xpReward,
    Expression<String>? status,
    Expression<int>? expiresAtMs,
    Expression<int>? updatedAtMs,
    Expression<String>? deviceId,
    Expression<int>? isSynced,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (questId != null) 'quest_id': questId,
      if (title != null) 'title': title,
      if (badge != null) 'badge': badge,
      if (progress != null) 'progress': progress,
      if (target != null) 'target': target,
      if (xpReward != null) 'xp_reward': xpReward,
      if (status != null) 'status': status,
      if (expiresAtMs != null) 'expires_at_ms': expiresAtMs,
      if (updatedAtMs != null) 'updated_at_ms': updatedAtMs,
      if (deviceId != null) 'device_id': deviceId,
      if (isSynced != null) 'is_synced': isSynced,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserQuestsCompanion copyWith(
      {Value<String>? id,
      Value<String>? userId,
      Value<String>? questId,
      Value<String>? title,
      Value<String>? badge,
      Value<int>? progress,
      Value<int>? target,
      Value<int>? xpReward,
      Value<String>? status,
      Value<int>? expiresAtMs,
      Value<int>? updatedAtMs,
      Value<String>? deviceId,
      Value<int>? isSynced,
      Value<int>? rowid}) {
    return UserQuestsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      questId: questId ?? this.questId,
      title: title ?? this.title,
      badge: badge ?? this.badge,
      progress: progress ?? this.progress,
      target: target ?? this.target,
      xpReward: xpReward ?? this.xpReward,
      status: status ?? this.status,
      expiresAtMs: expiresAtMs ?? this.expiresAtMs,
      updatedAtMs: updatedAtMs ?? this.updatedAtMs,
      deviceId: deviceId ?? this.deviceId,
      isSynced: isSynced ?? this.isSynced,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (questId.present) {
      map['quest_id'] = Variable<String>(questId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (badge.present) {
      map['badge'] = Variable<String>(badge.value);
    }
    if (progress.present) {
      map['progress'] = Variable<int>(progress.value);
    }
    if (target.present) {
      map['target'] = Variable<int>(target.value);
    }
    if (xpReward.present) {
      map['xp_reward'] = Variable<int>(xpReward.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (expiresAtMs.present) {
      map['expires_at_ms'] = Variable<int>(expiresAtMs.value);
    }
    if (updatedAtMs.present) {
      map['updated_at_ms'] = Variable<int>(updatedAtMs.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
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
    return (StringBuffer('UserQuestsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('questId: $questId, ')
          ..write('title: $title, ')
          ..write('badge: $badge, ')
          ..write('progress: $progress, ')
          ..write('target: $target, ')
          ..write('xpReward: $xpReward, ')
          ..write('status: $status, ')
          ..write('expiresAtMs: $expiresAtMs, ')
          ..write('updatedAtMs: $updatedAtMs, ')
          ..write('deviceId: $deviceId, ')
          ..write('isSynced: $isSynced, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserSyncStateTable extends UserSyncState
    with TableInfo<$UserSyncStateTable, UserSyncStateData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserSyncStateTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
      'user_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _deviceIdMeta =
      const VerificationMeta('deviceId');
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
      'device_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _lastPulledAtMsMeta =
      const VerificationMeta('lastPulledAtMs');
  @override
  late final GeneratedColumn<int> lastPulledAtMs = GeneratedColumn<int>(
      'last_pulled_at_ms', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _lastPushedAtMsMeta =
      const VerificationMeta('lastPushedAtMs');
  @override
  late final GeneratedColumn<int> lastPushedAtMs = GeneratedColumn<int>(
      'last_pushed_at_ms', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _cursorMeta = const VerificationMeta('cursor');
  @override
  late final GeneratedColumn<String> cursor = GeneratedColumn<String>(
      'cursor', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [userId, deviceId, lastPulledAtMs, lastPushedAtMs, cursor];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_sync_state';
  @override
  VerificationContext validateIntegrity(Insertable<UserSyncStateData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta,
          userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('device_id')) {
      context.handle(_deviceIdMeta,
          deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta));
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('last_pulled_at_ms')) {
      context.handle(
          _lastPulledAtMsMeta,
          lastPulledAtMs.isAcceptableOrUnknown(
              data['last_pulled_at_ms']!, _lastPulledAtMsMeta));
    }
    if (data.containsKey('last_pushed_at_ms')) {
      context.handle(
          _lastPushedAtMsMeta,
          lastPushedAtMs.isAcceptableOrUnknown(
              data['last_pushed_at_ms']!, _lastPushedAtMsMeta));
    }
    if (data.containsKey('cursor')) {
      context.handle(_cursorMeta,
          cursor.isAcceptableOrUnknown(data['cursor']!, _cursorMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {userId};
  @override
  UserSyncStateData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserSyncStateData(
      userId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user_id'])!,
      deviceId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}device_id'])!,
      lastPulledAtMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}last_pulled_at_ms'])!,
      lastPushedAtMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}last_pushed_at_ms'])!,
      cursor: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}cursor']),
    );
  }

  @override
  $UserSyncStateTable createAlias(String alias) {
    return $UserSyncStateTable(attachedDatabase, alias);
  }
}

class UserSyncStateData extends DataClass
    implements Insertable<UserSyncStateData> {
  /// Owner user ID.
  final String userId;

  /// Stable random ID generated per app installation.
  final String deviceId;

  /// UTC epoch milliseconds of last successful remote pull.
  final int lastPulledAtMs;

  /// UTC epoch milliseconds of last successful remote push.
  final int lastPushedAtMs;

  /// Optional opaque pagination cursor returned by the sync server.
  final String? cursor;
  const UserSyncStateData(
      {required this.userId,
      required this.deviceId,
      required this.lastPulledAtMs,
      required this.lastPushedAtMs,
      this.cursor});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['user_id'] = Variable<String>(userId);
    map['device_id'] = Variable<String>(deviceId);
    map['last_pulled_at_ms'] = Variable<int>(lastPulledAtMs);
    map['last_pushed_at_ms'] = Variable<int>(lastPushedAtMs);
    if (!nullToAbsent || cursor != null) {
      map['cursor'] = Variable<String>(cursor);
    }
    return map;
  }

  UserSyncStateCompanion toCompanion(bool nullToAbsent) {
    return UserSyncStateCompanion(
      userId: Value(userId),
      deviceId: Value(deviceId),
      lastPulledAtMs: Value(lastPulledAtMs),
      lastPushedAtMs: Value(lastPushedAtMs),
      cursor:
          cursor == null && nullToAbsent ? const Value.absent() : Value(cursor),
    );
  }

  factory UserSyncStateData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserSyncStateData(
      userId: serializer.fromJson<String>(json['userId']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      lastPulledAtMs: serializer.fromJson<int>(json['lastPulledAtMs']),
      lastPushedAtMs: serializer.fromJson<int>(json['lastPushedAtMs']),
      cursor: serializer.fromJson<String?>(json['cursor']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'userId': serializer.toJson<String>(userId),
      'deviceId': serializer.toJson<String>(deviceId),
      'lastPulledAtMs': serializer.toJson<int>(lastPulledAtMs),
      'lastPushedAtMs': serializer.toJson<int>(lastPushedAtMs),
      'cursor': serializer.toJson<String?>(cursor),
    };
  }

  UserSyncStateData copyWith(
          {String? userId,
          String? deviceId,
          int? lastPulledAtMs,
          int? lastPushedAtMs,
          Value<String?> cursor = const Value.absent()}) =>
      UserSyncStateData(
        userId: userId ?? this.userId,
        deviceId: deviceId ?? this.deviceId,
        lastPulledAtMs: lastPulledAtMs ?? this.lastPulledAtMs,
        lastPushedAtMs: lastPushedAtMs ?? this.lastPushedAtMs,
        cursor: cursor.present ? cursor.value : this.cursor,
      );
  UserSyncStateData copyWithCompanion(UserSyncStateCompanion data) {
    return UserSyncStateData(
      userId: data.userId.present ? data.userId.value : this.userId,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      lastPulledAtMs: data.lastPulledAtMs.present
          ? data.lastPulledAtMs.value
          : this.lastPulledAtMs,
      lastPushedAtMs: data.lastPushedAtMs.present
          ? data.lastPushedAtMs.value
          : this.lastPushedAtMs,
      cursor: data.cursor.present ? data.cursor.value : this.cursor,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserSyncStateData(')
          ..write('userId: $userId, ')
          ..write('deviceId: $deviceId, ')
          ..write('lastPulledAtMs: $lastPulledAtMs, ')
          ..write('lastPushedAtMs: $lastPushedAtMs, ')
          ..write('cursor: $cursor')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(userId, deviceId, lastPulledAtMs, lastPushedAtMs, cursor);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserSyncStateData &&
          other.userId == this.userId &&
          other.deviceId == this.deviceId &&
          other.lastPulledAtMs == this.lastPulledAtMs &&
          other.lastPushedAtMs == this.lastPushedAtMs &&
          other.cursor == this.cursor);
}

class UserSyncStateCompanion extends UpdateCompanion<UserSyncStateData> {
  final Value<String> userId;
  final Value<String> deviceId;
  final Value<int> lastPulledAtMs;
  final Value<int> lastPushedAtMs;
  final Value<String?> cursor;
  final Value<int> rowid;
  const UserSyncStateCompanion({
    this.userId = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.lastPulledAtMs = const Value.absent(),
    this.lastPushedAtMs = const Value.absent(),
    this.cursor = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserSyncStateCompanion.insert({
    required String userId,
    required String deviceId,
    this.lastPulledAtMs = const Value.absent(),
    this.lastPushedAtMs = const Value.absent(),
    this.cursor = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : userId = Value(userId),
        deviceId = Value(deviceId);
  static Insertable<UserSyncStateData> custom({
    Expression<String>? userId,
    Expression<String>? deviceId,
    Expression<int>? lastPulledAtMs,
    Expression<int>? lastPushedAtMs,
    Expression<String>? cursor,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (userId != null) 'user_id': userId,
      if (deviceId != null) 'device_id': deviceId,
      if (lastPulledAtMs != null) 'last_pulled_at_ms': lastPulledAtMs,
      if (lastPushedAtMs != null) 'last_pushed_at_ms': lastPushedAtMs,
      if (cursor != null) 'cursor': cursor,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserSyncStateCompanion copyWith(
      {Value<String>? userId,
      Value<String>? deviceId,
      Value<int>? lastPulledAtMs,
      Value<int>? lastPushedAtMs,
      Value<String?>? cursor,
      Value<int>? rowid}) {
    return UserSyncStateCompanion(
      userId: userId ?? this.userId,
      deviceId: deviceId ?? this.deviceId,
      lastPulledAtMs: lastPulledAtMs ?? this.lastPulledAtMs,
      lastPushedAtMs: lastPushedAtMs ?? this.lastPushedAtMs,
      cursor: cursor ?? this.cursor,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (lastPulledAtMs.present) {
      map['last_pulled_at_ms'] = Variable<int>(lastPulledAtMs.value);
    }
    if (lastPushedAtMs.present) {
      map['last_pushed_at_ms'] = Variable<int>(lastPushedAtMs.value);
    }
    if (cursor.present) {
      map['cursor'] = Variable<String>(cursor.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserSyncStateCompanion(')
          ..write('userId: $userId, ')
          ..write('deviceId: $deviceId, ')
          ..write('lastPulledAtMs: $lastPulledAtMs, ')
          ..write('lastPushedAtMs: $lastPushedAtMs, ')
          ..write('cursor: $cursor, ')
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
  late final $LanguagesTable languages = $LanguagesTable(this);
  late final $RegistersTable registers = $RegistersTable(this);
  late final $ConceptsTable concepts = $ConceptsTable(this);
  late final $LexemesTable lexemes = $LexemesTable(this);
  late final $GrammarExplanationsTable grammarExplanations =
      $GrammarExplanationsTable(this);
  late final $CoursesTable courses = $CoursesTable(this);
  late final $UnitsTable units = $UnitsTable(this);
  late final $LessonsTable lessons = $LessonsTable(this);
  late final $LessonStepsTable lessonSteps = $LessonStepsTable(this);
  late final $VoiceProfilesTable voiceProfiles = $VoiceProfilesTable(this);
  late final $AudioAssetsTable audioAssets = $AudioAssetsTable(this);
  late final $AudioDownloadQueueTable audioDownloadQueue =
      $AudioDownloadQueueTable(this);
  late final $UserLexemeCardsTable userLexemeCards =
      $UserLexemeCardsTable(this);
  late final $LexemeReviewLogsTable lexemeReviewLogs =
      $LexemeReviewLogsTable(this);
  late final $UserXpLedgerTable userXpLedger = $UserXpLedgerTable(this);
  late final $UserQuestsTable userQuests = $UserQuestsTable(this);
  late final $UserSyncStateTable userSyncState = $UserSyncStateTable(this);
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
        userProgress,
        languages,
        registers,
        concepts,
        lexemes,
        grammarExplanations,
        courses,
        units,
        lessons,
        lessonSteps,
        voiceProfiles,
        audioAssets,
        audioDownloadQueue,
        userLexemeCards,
        lexemeReviewLogs,
        userXpLedger,
        userQuests,
        userSyncState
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

  static MultiTypedResultKey<$LexemesTable, List<Lexeme>> _lexemesRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.lexemes,
          aliasName: 'arabic_roots__id__lexemes__root_id');

  $$LexemesTableProcessedTableManager get lexemesRefs {
    final manager = $$LexemesTableTableManager($_db, $_db.lexemes)
        .filter((f) => f.rootId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_lexemesRefsTable($_db));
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

  Expression<bool> lexemesRefs(
      Expression<bool> Function($$LexemesTableFilterComposer f) f) {
    final $$LexemesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.lexemes,
        getReferencedColumn: (t) => t.rootId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LexemesTableFilterComposer(
              $db: $db,
              $table: $db.lexemes,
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

  Expression<T> lexemesRefs<T extends Object>(
      Expression<T> Function($$LexemesTableAnnotationComposer a) f) {
    final $$LexemesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.lexemes,
        getReferencedColumn: (t) => t.rootId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LexemesTableAnnotationComposer(
              $db: $db,
              $table: $db.lexemes,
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
    PrefetchHooks Function({bool vocabularyItemsRefs, bool lexemesRefs})> {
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
          prefetchHooksCallback: (
              {vocabularyItemsRefs = false, lexemesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (vocabularyItemsRefs) db.vocabularyItems,
                if (lexemesRefs) db.lexemes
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
                        typedResults: items),
                  if (lexemesRefs)
                    await $_getPrefetchedDataByColumns<ArabicRoot,
                            $ArabicRootsTable, Lexeme, $LexemesTable>(
                        currentTable: table,
                        referencedTable:
                            $$ArabicRootsTableReferences._lexemesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ArabicRootsTableReferences(db, table, p0)
                                .lexemesRefs,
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
    PrefetchHooks Function({bool vocabularyItemsRefs, bool lexemesRefs})>;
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

  static MultiTypedResultKey<$LexemesTable, List<Lexeme>> _lexemesRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.lexemes,
          aliasName: 'wazn_patterns__id__lexemes__wazn_id');

  $$LexemesTableProcessedTableManager get lexemesRefs {
    final manager = $$LexemesTableTableManager($_db, $_db.lexemes)
        .filter((f) => f.waznId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_lexemesRefsTable($_db));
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

  Expression<bool> lexemesRefs(
      Expression<bool> Function($$LexemesTableFilterComposer f) f) {
    final $$LexemesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.lexemes,
        getReferencedColumn: (t) => t.waznId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LexemesTableFilterComposer(
              $db: $db,
              $table: $db.lexemes,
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

  Expression<T> lexemesRefs<T extends Object>(
      Expression<T> Function($$LexemesTableAnnotationComposer a) f) {
    final $$LexemesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.lexemes,
        getReferencedColumn: (t) => t.waznId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LexemesTableAnnotationComposer(
              $db: $db,
              $table: $db.lexemes,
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
    PrefetchHooks Function({bool vocabularyItemsRefs, bool lexemesRefs})> {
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
          prefetchHooksCallback: (
              {vocabularyItemsRefs = false, lexemesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (vocabularyItemsRefs) db.vocabularyItems,
                if (lexemesRefs) db.lexemes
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
                        typedResults: items),
                  if (lexemesRefs)
                    await $_getPrefetchedDataByColumns<WaznPattern,
                            $WaznPatternsTable, Lexeme, $LexemesTable>(
                        currentTable: table,
                        referencedTable:
                            $$WaznPatternsTableReferences._lexemesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$WaznPatternsTableReferences(db, table, p0)
                                .lexemesRefs,
                        currentColumn: 'id',
                        referencedColumn: 'wazn_id',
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
    PrefetchHooks Function({bool vocabularyItemsRefs, bool lexemesRefs})>;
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
typedef $$LanguagesTableCreateCompanionBuilder = LanguagesCompanion Function({
  required String code,
  required String nameNative,
  Value<String> direction,
  Value<String> script,
  Value<bool> isBridgeSupported,
  Value<int> rowid,
});
typedef $$LanguagesTableUpdateCompanionBuilder = LanguagesCompanion Function({
  Value<String> code,
  Value<String> nameNative,
  Value<String> direction,
  Value<String> script,
  Value<bool> isBridgeSupported,
  Value<int> rowid,
});

final class $$LanguagesTableReferences
    extends BaseReferences<_$AppDatabase, $LanguagesTable, Language> {
  $$LanguagesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$RegistersTable, List<Register>>
      _registersRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.registers,
              aliasName: 'languages__code__registers__language_code');

  $$RegistersTableProcessedTableManager get registersRefs {
    final manager = $$RegistersTableTableManager($_db, $_db.registers).filter(
        (f) => f.languageCode.code.sqlEquals($_itemColumn<String>('code')!));

    final cache = $_typedResult.readTableOrNull(_registersRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$GrammarExplanationsTable,
      List<GrammarExplanation>> _grammarExplanationsRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.grammarExplanations,
          aliasName:
              'languages__code__grammar_explanations__bridge_language_code');

  $$GrammarExplanationsTableProcessedTableManager get grammarExplanationsRefs {
    final manager = $$GrammarExplanationsTableTableManager(
            $_db, $_db.grammarExplanations)
        .filter((f) =>
            f.bridgeLanguageCode.code.sqlEquals($_itemColumn<String>('code')!));

    final cache =
        $_typedResult.readTableOrNull(_grammarExplanationsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$CoursesTable, List<Course>> _coursesRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.courses,
          aliasName: 'languages__code__courses__bridge_language_code');

  $$CoursesTableProcessedTableManager get coursesRefs {
    final manager = $$CoursesTableTableManager($_db, $_db.courses).filter((f) =>
        f.bridgeLanguageCode.code.sqlEquals($_itemColumn<String>('code')!));

    final cache = $_typedResult.readTableOrNull(_coursesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$VoiceProfilesTable, List<VoiceProfile>>
      _voiceProfilesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.voiceProfiles,
              aliasName: 'languages__code__voice_profiles__language_code');

  $$VoiceProfilesTableProcessedTableManager get voiceProfilesRefs {
    final manager = $$VoiceProfilesTableTableManager($_db, $_db.voiceProfiles)
        .filter((f) =>
            f.languageCode.code.sqlEquals($_itemColumn<String>('code')!));

    final cache = $_typedResult.readTableOrNull(_voiceProfilesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$LanguagesTableFilterComposer
    extends Composer<_$AppDatabase, $LanguagesTable> {
  $$LanguagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get code => $composableBuilder(
      column: $table.code, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nameNative => $composableBuilder(
      column: $table.nameNative, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get direction => $composableBuilder(
      column: $table.direction, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get script => $composableBuilder(
      column: $table.script, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isBridgeSupported => $composableBuilder(
      column: $table.isBridgeSupported,
      builder: (column) => ColumnFilters(column));

  Expression<bool> registersRefs(
      Expression<bool> Function($$RegistersTableFilterComposer f) f) {
    final $$RegistersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.code,
        referencedTable: $db.registers,
        getReferencedColumn: (t) => t.languageCode,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RegistersTableFilterComposer(
              $db: $db,
              $table: $db.registers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> grammarExplanationsRefs(
      Expression<bool> Function($$GrammarExplanationsTableFilterComposer f) f) {
    final $$GrammarExplanationsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.code,
        referencedTable: $db.grammarExplanations,
        getReferencedColumn: (t) => t.bridgeLanguageCode,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$GrammarExplanationsTableFilterComposer(
              $db: $db,
              $table: $db.grammarExplanations,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> coursesRefs(
      Expression<bool> Function($$CoursesTableFilterComposer f) f) {
    final $$CoursesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.code,
        referencedTable: $db.courses,
        getReferencedColumn: (t) => t.bridgeLanguageCode,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CoursesTableFilterComposer(
              $db: $db,
              $table: $db.courses,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> voiceProfilesRefs(
      Expression<bool> Function($$VoiceProfilesTableFilterComposer f) f) {
    final $$VoiceProfilesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.code,
        referencedTable: $db.voiceProfiles,
        getReferencedColumn: (t) => t.languageCode,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VoiceProfilesTableFilterComposer(
              $db: $db,
              $table: $db.voiceProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$LanguagesTableOrderingComposer
    extends Composer<_$AppDatabase, $LanguagesTable> {
  $$LanguagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get code => $composableBuilder(
      column: $table.code, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nameNative => $composableBuilder(
      column: $table.nameNative, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get direction => $composableBuilder(
      column: $table.direction, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get script => $composableBuilder(
      column: $table.script, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isBridgeSupported => $composableBuilder(
      column: $table.isBridgeSupported,
      builder: (column) => ColumnOrderings(column));
}

class $$LanguagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LanguagesTable> {
  $$LanguagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get nameNative => $composableBuilder(
      column: $table.nameNative, builder: (column) => column);

  GeneratedColumn<String> get direction =>
      $composableBuilder(column: $table.direction, builder: (column) => column);

  GeneratedColumn<String> get script =>
      $composableBuilder(column: $table.script, builder: (column) => column);

  GeneratedColumn<bool> get isBridgeSupported => $composableBuilder(
      column: $table.isBridgeSupported, builder: (column) => column);

  Expression<T> registersRefs<T extends Object>(
      Expression<T> Function($$RegistersTableAnnotationComposer a) f) {
    final $$RegistersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.code,
        referencedTable: $db.registers,
        getReferencedColumn: (t) => t.languageCode,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RegistersTableAnnotationComposer(
              $db: $db,
              $table: $db.registers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> grammarExplanationsRefs<T extends Object>(
      Expression<T> Function($$GrammarExplanationsTableAnnotationComposer a)
          f) {
    final $$GrammarExplanationsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.code,
            referencedTable: $db.grammarExplanations,
            getReferencedColumn: (t) => t.bridgeLanguageCode,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$GrammarExplanationsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.grammarExplanations,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> coursesRefs<T extends Object>(
      Expression<T> Function($$CoursesTableAnnotationComposer a) f) {
    final $$CoursesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.code,
        referencedTable: $db.courses,
        getReferencedColumn: (t) => t.bridgeLanguageCode,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CoursesTableAnnotationComposer(
              $db: $db,
              $table: $db.courses,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> voiceProfilesRefs<T extends Object>(
      Expression<T> Function($$VoiceProfilesTableAnnotationComposer a) f) {
    final $$VoiceProfilesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.code,
        referencedTable: $db.voiceProfiles,
        getReferencedColumn: (t) => t.languageCode,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VoiceProfilesTableAnnotationComposer(
              $db: $db,
              $table: $db.voiceProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$LanguagesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LanguagesTable,
    Language,
    $$LanguagesTableFilterComposer,
    $$LanguagesTableOrderingComposer,
    $$LanguagesTableAnnotationComposer,
    $$LanguagesTableCreateCompanionBuilder,
    $$LanguagesTableUpdateCompanionBuilder,
    (Language, $$LanguagesTableReferences),
    Language,
    PrefetchHooks Function(
        {bool registersRefs,
        bool grammarExplanationsRefs,
        bool coursesRefs,
        bool voiceProfilesRefs})> {
  $$LanguagesTableTableManager(_$AppDatabase db, $LanguagesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LanguagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LanguagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LanguagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> code = const Value.absent(),
            Value<String> nameNative = const Value.absent(),
            Value<String> direction = const Value.absent(),
            Value<String> script = const Value.absent(),
            Value<bool> isBridgeSupported = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LanguagesCompanion(
            code: code,
            nameNative: nameNative,
            direction: direction,
            script: script,
            isBridgeSupported: isBridgeSupported,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String code,
            required String nameNative,
            Value<String> direction = const Value.absent(),
            Value<String> script = const Value.absent(),
            Value<bool> isBridgeSupported = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LanguagesCompanion.insert(
            code: code,
            nameNative: nameNative,
            direction: direction,
            script: script,
            isBridgeSupported: isBridgeSupported,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$LanguagesTable, Language>(table),
                    $$LanguagesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {registersRefs = false,
              grammarExplanationsRefs = false,
              coursesRefs = false,
              voiceProfilesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (registersRefs) db.registers,
                if (grammarExplanationsRefs) db.grammarExplanations,
                if (coursesRefs) db.courses,
                if (voiceProfilesRefs) db.voiceProfiles
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (registersRefs)
                    await $_getPrefetchedDataByColumns<Language,
                            $LanguagesTable, Register, $RegistersTable>(
                        currentTable: table,
                        referencedTable:
                            $$LanguagesTableReferences._registersRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$LanguagesTableReferences(db, table, p0)
                                .registersRefs,
                        currentColumn: 'code',
                        referencedColumn: 'language_code',
                        typedResults: items),
                  if (grammarExplanationsRefs)
                    await $_getPrefetchedDataByColumns<
                            Language,
                            $LanguagesTable,
                            GrammarExplanation,
                            $GrammarExplanationsTable>(
                        currentTable: table,
                        referencedTable: $$LanguagesTableReferences
                            ._grammarExplanationsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$LanguagesTableReferences(db, table, p0)
                                .grammarExplanationsRefs,
                        currentColumn: 'code',
                        referencedColumn: 'bridge_language_code',
                        typedResults: items),
                  if (coursesRefs)
                    await $_getPrefetchedDataByColumns<Language,
                            $LanguagesTable, Course, $CoursesTable>(
                        currentTable: table,
                        referencedTable:
                            $$LanguagesTableReferences._coursesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$LanguagesTableReferences(db, table, p0)
                                .coursesRefs,
                        currentColumn: 'code',
                        referencedColumn: 'bridge_language_code',
                        typedResults: items),
                  if (voiceProfilesRefs)
                    await $_getPrefetchedDataByColumns<Language,
                            $LanguagesTable, VoiceProfile, $VoiceProfilesTable>(
                        currentTable: table,
                        referencedTable: $$LanguagesTableReferences
                            ._voiceProfilesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$LanguagesTableReferences(db, table, p0)
                                .voiceProfilesRefs,
                        currentColumn: 'code',
                        referencedColumn: 'language_code',
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$LanguagesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LanguagesTable,
    Language,
    $$LanguagesTableFilterComposer,
    $$LanguagesTableOrderingComposer,
    $$LanguagesTableAnnotationComposer,
    $$LanguagesTableCreateCompanionBuilder,
    $$LanguagesTableUpdateCompanionBuilder,
    (Language, $$LanguagesTableReferences),
    Language,
    PrefetchHooks Function(
        {bool registersRefs,
        bool grammarExplanationsRefs,
        bool coursesRefs,
        bool voiceProfilesRefs})>;
typedef $$RegistersTableCreateCompanionBuilder = RegistersCompanion Function({
  required String id,
  required String languageCode,
  required String slug,
  required String label,
  Value<bool> isDailySpoken,
  Value<int> sortOrder,
  Value<int> rowid,
});
typedef $$RegistersTableUpdateCompanionBuilder = RegistersCompanion Function({
  Value<String> id,
  Value<String> languageCode,
  Value<String> slug,
  Value<String> label,
  Value<bool> isDailySpoken,
  Value<int> sortOrder,
  Value<int> rowid,
});

final class $$RegistersTableReferences
    extends BaseReferences<_$AppDatabase, $RegistersTable, Register> {
  $$RegistersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $LanguagesTable _languageCodeTable(_$AppDatabase db) =>
      db.languages.createAlias('registers__language_code__languages__code');

  $$LanguagesTableProcessedTableManager get languageCode {
    final $_column = $_itemColumn<String>('language_code')!;

    final manager = $$LanguagesTableTableManager($_db, $_db.languages)
        .filter((f) => f.code.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_languageCodeTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$LexemesTable, List<Lexeme>> _lexemesRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.lexemes,
          aliasName: 'registers__id__lexemes__register_id');

  $$LexemesTableProcessedTableManager get lexemesRefs {
    final manager = $$LexemesTableTableManager($_db, $_db.lexemes)
        .filter((f) => f.registerId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_lexemesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$GrammarExplanationsTable,
      List<GrammarExplanation>> _grammarExplanationsRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.grammarExplanations,
          aliasName: 'registers__id__grammar_explanations__target_register_id');

  $$GrammarExplanationsTableProcessedTableManager get grammarExplanationsRefs {
    final manager =
        $$GrammarExplanationsTableTableManager($_db, $_db.grammarExplanations)
            .filter((f) =>
                f.targetRegisterId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_grammarExplanationsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$CoursesTable, List<Course>> _coursesRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.courses,
          aliasName: 'registers__id__courses__target_register_id');

  $$CoursesTableProcessedTableManager get coursesRefs {
    final manager = $$CoursesTableTableManager($_db, $_db.courses).filter(
        (f) => f.targetRegisterId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_coursesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$VoiceProfilesTable, List<VoiceProfile>>
      _voiceProfilesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.voiceProfiles,
              aliasName: 'registers__id__voice_profiles__register_id');

  $$VoiceProfilesTableProcessedTableManager get voiceProfilesRefs {
    final manager = $$VoiceProfilesTableTableManager($_db, $_db.voiceProfiles)
        .filter((f) => f.registerId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_voiceProfilesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$UserLexemeCardsTable, List<UserLexemeCard>>
      _userLexemeCardsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.userLexemeCards,
              aliasName: 'registers__id__user_lexeme_cards__register_id');

  $$UserLexemeCardsTableProcessedTableManager get userLexemeCardsRefs {
    final manager = $$UserLexemeCardsTableTableManager(
            $_db, $_db.userLexemeCards)
        .filter((f) => f.registerId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_userLexemeCardsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$RegistersTableFilterComposer
    extends Composer<_$AppDatabase, $RegistersTable> {
  $$RegistersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get slug => $composableBuilder(
      column: $table.slug, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get label => $composableBuilder(
      column: $table.label, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isDailySpoken => $composableBuilder(
      column: $table.isDailySpoken, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnFilters(column));

  $$LanguagesTableFilterComposer get languageCode {
    final $$LanguagesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.languageCode,
        referencedTable: $db.languages,
        getReferencedColumn: (t) => t.code,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LanguagesTableFilterComposer(
              $db: $db,
              $table: $db.languages,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> lexemesRefs(
      Expression<bool> Function($$LexemesTableFilterComposer f) f) {
    final $$LexemesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.lexemes,
        getReferencedColumn: (t) => t.registerId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LexemesTableFilterComposer(
              $db: $db,
              $table: $db.lexemes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> grammarExplanationsRefs(
      Expression<bool> Function($$GrammarExplanationsTableFilterComposer f) f) {
    final $$GrammarExplanationsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.grammarExplanations,
        getReferencedColumn: (t) => t.targetRegisterId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$GrammarExplanationsTableFilterComposer(
              $db: $db,
              $table: $db.grammarExplanations,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> coursesRefs(
      Expression<bool> Function($$CoursesTableFilterComposer f) f) {
    final $$CoursesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.courses,
        getReferencedColumn: (t) => t.targetRegisterId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CoursesTableFilterComposer(
              $db: $db,
              $table: $db.courses,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> voiceProfilesRefs(
      Expression<bool> Function($$VoiceProfilesTableFilterComposer f) f) {
    final $$VoiceProfilesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.voiceProfiles,
        getReferencedColumn: (t) => t.registerId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VoiceProfilesTableFilterComposer(
              $db: $db,
              $table: $db.voiceProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> userLexemeCardsRefs(
      Expression<bool> Function($$UserLexemeCardsTableFilterComposer f) f) {
    final $$UserLexemeCardsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.userLexemeCards,
        getReferencedColumn: (t) => t.registerId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserLexemeCardsTableFilterComposer(
              $db: $db,
              $table: $db.userLexemeCards,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$RegistersTableOrderingComposer
    extends Composer<_$AppDatabase, $RegistersTable> {
  $$RegistersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get slug => $composableBuilder(
      column: $table.slug, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get label => $composableBuilder(
      column: $table.label, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isDailySpoken => $composableBuilder(
      column: $table.isDailySpoken,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnOrderings(column));

  $$LanguagesTableOrderingComposer get languageCode {
    final $$LanguagesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.languageCode,
        referencedTable: $db.languages,
        getReferencedColumn: (t) => t.code,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LanguagesTableOrderingComposer(
              $db: $db,
              $table: $db.languages,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$RegistersTableAnnotationComposer
    extends Composer<_$AppDatabase, $RegistersTable> {
  $$RegistersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get slug =>
      $composableBuilder(column: $table.slug, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<bool> get isDailySpoken => $composableBuilder(
      column: $table.isDailySpoken, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  $$LanguagesTableAnnotationComposer get languageCode {
    final $$LanguagesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.languageCode,
        referencedTable: $db.languages,
        getReferencedColumn: (t) => t.code,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LanguagesTableAnnotationComposer(
              $db: $db,
              $table: $db.languages,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> lexemesRefs<T extends Object>(
      Expression<T> Function($$LexemesTableAnnotationComposer a) f) {
    final $$LexemesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.lexemes,
        getReferencedColumn: (t) => t.registerId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LexemesTableAnnotationComposer(
              $db: $db,
              $table: $db.lexemes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> grammarExplanationsRefs<T extends Object>(
      Expression<T> Function($$GrammarExplanationsTableAnnotationComposer a)
          f) {
    final $$GrammarExplanationsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.grammarExplanations,
            getReferencedColumn: (t) => t.targetRegisterId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$GrammarExplanationsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.grammarExplanations,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> coursesRefs<T extends Object>(
      Expression<T> Function($$CoursesTableAnnotationComposer a) f) {
    final $$CoursesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.courses,
        getReferencedColumn: (t) => t.targetRegisterId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CoursesTableAnnotationComposer(
              $db: $db,
              $table: $db.courses,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> voiceProfilesRefs<T extends Object>(
      Expression<T> Function($$VoiceProfilesTableAnnotationComposer a) f) {
    final $$VoiceProfilesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.voiceProfiles,
        getReferencedColumn: (t) => t.registerId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VoiceProfilesTableAnnotationComposer(
              $db: $db,
              $table: $db.voiceProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> userLexemeCardsRefs<T extends Object>(
      Expression<T> Function($$UserLexemeCardsTableAnnotationComposer a) f) {
    final $$UserLexemeCardsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.userLexemeCards,
        getReferencedColumn: (t) => t.registerId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserLexemeCardsTableAnnotationComposer(
              $db: $db,
              $table: $db.userLexemeCards,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$RegistersTableTableManager extends RootTableManager<
    _$AppDatabase,
    $RegistersTable,
    Register,
    $$RegistersTableFilterComposer,
    $$RegistersTableOrderingComposer,
    $$RegistersTableAnnotationComposer,
    $$RegistersTableCreateCompanionBuilder,
    $$RegistersTableUpdateCompanionBuilder,
    (Register, $$RegistersTableReferences),
    Register,
    PrefetchHooks Function(
        {bool languageCode,
        bool lexemesRefs,
        bool grammarExplanationsRefs,
        bool coursesRefs,
        bool voiceProfilesRefs,
        bool userLexemeCardsRefs})> {
  $$RegistersTableTableManager(_$AppDatabase db, $RegistersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RegistersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RegistersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RegistersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> languageCode = const Value.absent(),
            Value<String> slug = const Value.absent(),
            Value<String> label = const Value.absent(),
            Value<bool> isDailySpoken = const Value.absent(),
            Value<int> sortOrder = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              RegistersCompanion(
            id: id,
            languageCode: languageCode,
            slug: slug,
            label: label,
            isDailySpoken: isDailySpoken,
            sortOrder: sortOrder,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String languageCode,
            required String slug,
            required String label,
            Value<bool> isDailySpoken = const Value.absent(),
            Value<int> sortOrder = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              RegistersCompanion.insert(
            id: id,
            languageCode: languageCode,
            slug: slug,
            label: label,
            isDailySpoken: isDailySpoken,
            sortOrder: sortOrder,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$RegistersTable, Register>(table),
                    $$RegistersTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {languageCode = false,
              lexemesRefs = false,
              grammarExplanationsRefs = false,
              coursesRefs = false,
              voiceProfilesRefs = false,
              userLexemeCardsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (lexemesRefs) db.lexemes,
                if (grammarExplanationsRefs) db.grammarExplanations,
                if (coursesRefs) db.courses,
                if (voiceProfilesRefs) db.voiceProfiles,
                if (userLexemeCardsRefs) db.userLexemeCards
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
                if (languageCode) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.languageCode,
                    referencedTable:
                        $$RegistersTableReferences._languageCodeTable(db),
                    referencedColumn:
                        $$RegistersTableReferences._languageCodeTable(db).code,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (lexemesRefs)
                    await $_getPrefetchedDataByColumns<Register,
                            $RegistersTable, Lexeme, $LexemesTable>(
                        currentTable: table,
                        referencedTable:
                            $$RegistersTableReferences._lexemesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$RegistersTableReferences(db, table, p0)
                                .lexemesRefs,
                        currentColumn: 'id',
                        referencedColumn: 'register_id',
                        typedResults: items),
                  if (grammarExplanationsRefs)
                    await $_getPrefetchedDataByColumns<
                            Register,
                            $RegistersTable,
                            GrammarExplanation,
                            $GrammarExplanationsTable>(
                        currentTable: table,
                        referencedTable: $$RegistersTableReferences
                            ._grammarExplanationsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$RegistersTableReferences(db, table, p0)
                                .grammarExplanationsRefs,
                        currentColumn: 'id',
                        referencedColumn: 'target_register_id',
                        typedResults: items),
                  if (coursesRefs)
                    await $_getPrefetchedDataByColumns<Register,
                            $RegistersTable, Course, $CoursesTable>(
                        currentTable: table,
                        referencedTable:
                            $$RegistersTableReferences._coursesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$RegistersTableReferences(db, table, p0)
                                .coursesRefs,
                        currentColumn: 'id',
                        referencedColumn: 'target_register_id',
                        typedResults: items),
                  if (voiceProfilesRefs)
                    await $_getPrefetchedDataByColumns<Register,
                            $RegistersTable, VoiceProfile, $VoiceProfilesTable>(
                        currentTable: table,
                        referencedTable: $$RegistersTableReferences
                            ._voiceProfilesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$RegistersTableReferences(db, table, p0)
                                .voiceProfilesRefs,
                        currentColumn: 'id',
                        referencedColumn: 'register_id',
                        typedResults: items),
                  if (userLexemeCardsRefs)
                    await $_getPrefetchedDataByColumns<
                            Register,
                            $RegistersTable,
                            UserLexemeCard,
                            $UserLexemeCardsTable>(
                        currentTable: table,
                        referencedTable: $$RegistersTableReferences
                            ._userLexemeCardsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$RegistersTableReferences(db, table, p0)
                                .userLexemeCardsRefs,
                        currentColumn: 'id',
                        referencedColumn: 'register_id',
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$RegistersTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $RegistersTable,
    Register,
    $$RegistersTableFilterComposer,
    $$RegistersTableOrderingComposer,
    $$RegistersTableAnnotationComposer,
    $$RegistersTableCreateCompanionBuilder,
    $$RegistersTableUpdateCompanionBuilder,
    (Register, $$RegistersTableReferences),
    Register,
    PrefetchHooks Function(
        {bool languageCode,
        bool lexemesRefs,
        bool grammarExplanationsRefs,
        bool coursesRefs,
        bool voiceProfilesRefs,
        bool userLexemeCardsRefs})>;
typedef $$ConceptsTableCreateCompanionBuilder = ConceptsCompanion Function({
  required String id,
  required String canonicalMeaning,
  required String domain,
  Value<String> cefrLevel,
  Value<int> rowid,
});
typedef $$ConceptsTableUpdateCompanionBuilder = ConceptsCompanion Function({
  Value<String> id,
  Value<String> canonicalMeaning,
  Value<String> domain,
  Value<String> cefrLevel,
  Value<int> rowid,
});

final class $$ConceptsTableReferences
    extends BaseReferences<_$AppDatabase, $ConceptsTable, Concept> {
  $$ConceptsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$LexemesTable, List<Lexeme>> _lexemesRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.lexemes,
          aliasName: 'concepts__id__lexemes__concept_id');

  $$LexemesTableProcessedTableManager get lexemesRefs {
    final manager = $$LexemesTableTableManager($_db, $_db.lexemes)
        .filter((f) => f.conceptId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_lexemesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$ConceptsTableFilterComposer
    extends Composer<_$AppDatabase, $ConceptsTable> {
  $$ConceptsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get canonicalMeaning => $composableBuilder(
      column: $table.canonicalMeaning,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get domain => $composableBuilder(
      column: $table.domain, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cefrLevel => $composableBuilder(
      column: $table.cefrLevel, builder: (column) => ColumnFilters(column));

  Expression<bool> lexemesRefs(
      Expression<bool> Function($$LexemesTableFilterComposer f) f) {
    final $$LexemesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.lexemes,
        getReferencedColumn: (t) => t.conceptId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LexemesTableFilterComposer(
              $db: $db,
              $table: $db.lexemes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ConceptsTableOrderingComposer
    extends Composer<_$AppDatabase, $ConceptsTable> {
  $$ConceptsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get canonicalMeaning => $composableBuilder(
      column: $table.canonicalMeaning,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get domain => $composableBuilder(
      column: $table.domain, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cefrLevel => $composableBuilder(
      column: $table.cefrLevel, builder: (column) => ColumnOrderings(column));
}

class $$ConceptsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ConceptsTable> {
  $$ConceptsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get canonicalMeaning => $composableBuilder(
      column: $table.canonicalMeaning, builder: (column) => column);

  GeneratedColumn<String> get domain =>
      $composableBuilder(column: $table.domain, builder: (column) => column);

  GeneratedColumn<String> get cefrLevel =>
      $composableBuilder(column: $table.cefrLevel, builder: (column) => column);

  Expression<T> lexemesRefs<T extends Object>(
      Expression<T> Function($$LexemesTableAnnotationComposer a) f) {
    final $$LexemesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.lexemes,
        getReferencedColumn: (t) => t.conceptId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LexemesTableAnnotationComposer(
              $db: $db,
              $table: $db.lexemes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ConceptsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ConceptsTable,
    Concept,
    $$ConceptsTableFilterComposer,
    $$ConceptsTableOrderingComposer,
    $$ConceptsTableAnnotationComposer,
    $$ConceptsTableCreateCompanionBuilder,
    $$ConceptsTableUpdateCompanionBuilder,
    (Concept, $$ConceptsTableReferences),
    Concept,
    PrefetchHooks Function({bool lexemesRefs})> {
  $$ConceptsTableTableManager(_$AppDatabase db, $ConceptsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ConceptsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ConceptsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ConceptsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> canonicalMeaning = const Value.absent(),
            Value<String> domain = const Value.absent(),
            Value<String> cefrLevel = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ConceptsCompanion(
            id: id,
            canonicalMeaning: canonicalMeaning,
            domain: domain,
            cefrLevel: cefrLevel,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String canonicalMeaning,
            required String domain,
            Value<String> cefrLevel = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ConceptsCompanion.insert(
            id: id,
            canonicalMeaning: canonicalMeaning,
            domain: domain,
            cefrLevel: cefrLevel,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$ConceptsTable, Concept>(table),
                    $$ConceptsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({lexemesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (lexemesRefs) db.lexemes],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (lexemesRefs)
                    await $_getPrefetchedDataByColumns<Concept, $ConceptsTable,
                            Lexeme, $LexemesTable>(
                        currentTable: table,
                        referencedTable:
                            $$ConceptsTableReferences._lexemesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ConceptsTableReferences(db, table, p0)
                                .lexemesRefs,
                        currentColumn: 'id',
                        referencedColumn: 'concept_id',
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$ConceptsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ConceptsTable,
    Concept,
    $$ConceptsTableFilterComposer,
    $$ConceptsTableOrderingComposer,
    $$ConceptsTableAnnotationComposer,
    $$ConceptsTableCreateCompanionBuilder,
    $$ConceptsTableUpdateCompanionBuilder,
    (Concept, $$ConceptsTableReferences),
    Concept,
    PrefetchHooks Function({bool lexemesRefs})>;
typedef $$LexemesTableCreateCompanionBuilder = LexemesCompanion Function({
  required String id,
  required String conceptId,
  required String registerId,
  required String writtenForm,
  required String vocalizedForm,
  required String transliteration,
  required String bridgeGlossJson,
  Value<String?> rootId,
  Value<String?> waznId,
  Value<String?> audioAssetId,
  Value<int> rowid,
});
typedef $$LexemesTableUpdateCompanionBuilder = LexemesCompanion Function({
  Value<String> id,
  Value<String> conceptId,
  Value<String> registerId,
  Value<String> writtenForm,
  Value<String> vocalizedForm,
  Value<String> transliteration,
  Value<String> bridgeGlossJson,
  Value<String?> rootId,
  Value<String?> waznId,
  Value<String?> audioAssetId,
  Value<int> rowid,
});

final class $$LexemesTableReferences
    extends BaseReferences<_$AppDatabase, $LexemesTable, Lexeme> {
  $$LexemesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ConceptsTable _conceptIdTable(_$AppDatabase db) =>
      db.concepts.createAlias('lexemes__concept_id__concepts__id');

  $$ConceptsTableProcessedTableManager get conceptId {
    final $_column = $_itemColumn<String>('concept_id')!;

    final manager = $$ConceptsTableTableManager($_db, $_db.concepts)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_conceptIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $RegistersTable _registerIdTable(_$AppDatabase db) =>
      db.registers.createAlias('lexemes__register_id__registers__id');

  $$RegistersTableProcessedTableManager get registerId {
    final $_column = $_itemColumn<String>('register_id')!;

    final manager = $$RegistersTableTableManager($_db, $_db.registers)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_registerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $ArabicRootsTable _rootIdTable(_$AppDatabase db) =>
      db.arabicRoots.createAlias('lexemes__root_id__arabic_roots__id');

  $$ArabicRootsTableProcessedTableManager? get rootId {
    final $_column = $_itemColumn<String>('root_id');
    if ($_column == null) return null;
    final manager = $$ArabicRootsTableTableManager($_db, $_db.arabicRoots)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_rootIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $WaznPatternsTable _waznIdTable(_$AppDatabase db) =>
      db.waznPatterns.createAlias('lexemes__wazn_id__wazn_patterns__id');

  $$WaznPatternsTableProcessedTableManager? get waznId {
    final $_column = $_itemColumn<String>('wazn_id');
    if ($_column == null) return null;
    final manager = $$WaznPatternsTableTableManager($_db, $_db.waznPatterns)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_waznIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$UserLexemeCardsTable, List<UserLexemeCard>>
      _userLexemeCardsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.userLexemeCards,
              aliasName: 'lexemes__id__user_lexeme_cards__lexeme_id');

  $$UserLexemeCardsTableProcessedTableManager get userLexemeCardsRefs {
    final manager = $$UserLexemeCardsTableTableManager(
            $_db, $_db.userLexemeCards)
        .filter((f) => f.lexemeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_userLexemeCardsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$LexemesTableFilterComposer
    extends Composer<_$AppDatabase, $LexemesTable> {
  $$LexemesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get writtenForm => $composableBuilder(
      column: $table.writtenForm, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get vocalizedForm => $composableBuilder(
      column: $table.vocalizedForm, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get transliteration => $composableBuilder(
      column: $table.transliteration,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get bridgeGlossJson => $composableBuilder(
      column: $table.bridgeGlossJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get audioAssetId => $composableBuilder(
      column: $table.audioAssetId, builder: (column) => ColumnFilters(column));

  $$ConceptsTableFilterComposer get conceptId {
    final $$ConceptsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.conceptId,
        referencedTable: $db.concepts,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ConceptsTableFilterComposer(
              $db: $db,
              $table: $db.concepts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$RegistersTableFilterComposer get registerId {
    final $$RegistersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.registerId,
        referencedTable: $db.registers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RegistersTableFilterComposer(
              $db: $db,
              $table: $db.registers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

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

  $$WaznPatternsTableFilterComposer get waznId {
    final $$WaznPatternsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.waznId,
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

  Expression<bool> userLexemeCardsRefs(
      Expression<bool> Function($$UserLexemeCardsTableFilterComposer f) f) {
    final $$UserLexemeCardsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.userLexemeCards,
        getReferencedColumn: (t) => t.lexemeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserLexemeCardsTableFilterComposer(
              $db: $db,
              $table: $db.userLexemeCards,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$LexemesTableOrderingComposer
    extends Composer<_$AppDatabase, $LexemesTable> {
  $$LexemesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get writtenForm => $composableBuilder(
      column: $table.writtenForm, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get vocalizedForm => $composableBuilder(
      column: $table.vocalizedForm,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get transliteration => $composableBuilder(
      column: $table.transliteration,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get bridgeGlossJson => $composableBuilder(
      column: $table.bridgeGlossJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get audioAssetId => $composableBuilder(
      column: $table.audioAssetId,
      builder: (column) => ColumnOrderings(column));

  $$ConceptsTableOrderingComposer get conceptId {
    final $$ConceptsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.conceptId,
        referencedTable: $db.concepts,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ConceptsTableOrderingComposer(
              $db: $db,
              $table: $db.concepts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$RegistersTableOrderingComposer get registerId {
    final $$RegistersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.registerId,
        referencedTable: $db.registers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RegistersTableOrderingComposer(
              $db: $db,
              $table: $db.registers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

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

  $$WaznPatternsTableOrderingComposer get waznId {
    final $$WaznPatternsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.waznId,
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

class $$LexemesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LexemesTable> {
  $$LexemesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get writtenForm => $composableBuilder(
      column: $table.writtenForm, builder: (column) => column);

  GeneratedColumn<String> get vocalizedForm => $composableBuilder(
      column: $table.vocalizedForm, builder: (column) => column);

  GeneratedColumn<String> get transliteration => $composableBuilder(
      column: $table.transliteration, builder: (column) => column);

  GeneratedColumn<String> get bridgeGlossJson => $composableBuilder(
      column: $table.bridgeGlossJson, builder: (column) => column);

  GeneratedColumn<String> get audioAssetId => $composableBuilder(
      column: $table.audioAssetId, builder: (column) => column);

  $$ConceptsTableAnnotationComposer get conceptId {
    final $$ConceptsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.conceptId,
        referencedTable: $db.concepts,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ConceptsTableAnnotationComposer(
              $db: $db,
              $table: $db.concepts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$RegistersTableAnnotationComposer get registerId {
    final $$RegistersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.registerId,
        referencedTable: $db.registers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RegistersTableAnnotationComposer(
              $db: $db,
              $table: $db.registers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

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

  $$WaznPatternsTableAnnotationComposer get waznId {
    final $$WaznPatternsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.waznId,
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

  Expression<T> userLexemeCardsRefs<T extends Object>(
      Expression<T> Function($$UserLexemeCardsTableAnnotationComposer a) f) {
    final $$UserLexemeCardsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.userLexemeCards,
        getReferencedColumn: (t) => t.lexemeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserLexemeCardsTableAnnotationComposer(
              $db: $db,
              $table: $db.userLexemeCards,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$LexemesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LexemesTable,
    Lexeme,
    $$LexemesTableFilterComposer,
    $$LexemesTableOrderingComposer,
    $$LexemesTableAnnotationComposer,
    $$LexemesTableCreateCompanionBuilder,
    $$LexemesTableUpdateCompanionBuilder,
    (Lexeme, $$LexemesTableReferences),
    Lexeme,
    PrefetchHooks Function(
        {bool conceptId,
        bool registerId,
        bool rootId,
        bool waznId,
        bool userLexemeCardsRefs})> {
  $$LexemesTableTableManager(_$AppDatabase db, $LexemesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LexemesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LexemesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LexemesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> conceptId = const Value.absent(),
            Value<String> registerId = const Value.absent(),
            Value<String> writtenForm = const Value.absent(),
            Value<String> vocalizedForm = const Value.absent(),
            Value<String> transliteration = const Value.absent(),
            Value<String> bridgeGlossJson = const Value.absent(),
            Value<String?> rootId = const Value.absent(),
            Value<String?> waznId = const Value.absent(),
            Value<String?> audioAssetId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LexemesCompanion(
            id: id,
            conceptId: conceptId,
            registerId: registerId,
            writtenForm: writtenForm,
            vocalizedForm: vocalizedForm,
            transliteration: transliteration,
            bridgeGlossJson: bridgeGlossJson,
            rootId: rootId,
            waznId: waznId,
            audioAssetId: audioAssetId,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String conceptId,
            required String registerId,
            required String writtenForm,
            required String vocalizedForm,
            required String transliteration,
            required String bridgeGlossJson,
            Value<String?> rootId = const Value.absent(),
            Value<String?> waznId = const Value.absent(),
            Value<String?> audioAssetId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LexemesCompanion.insert(
            id: id,
            conceptId: conceptId,
            registerId: registerId,
            writtenForm: writtenForm,
            vocalizedForm: vocalizedForm,
            transliteration: transliteration,
            bridgeGlossJson: bridgeGlossJson,
            rootId: rootId,
            waznId: waznId,
            audioAssetId: audioAssetId,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$LexemesTable, Lexeme>(table),
                    $$LexemesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {conceptId = false,
              registerId = false,
              rootId = false,
              waznId = false,
              userLexemeCardsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (userLexemeCardsRefs) db.userLexemeCards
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
                if (conceptId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.conceptId,
                    referencedTable:
                        $$LexemesTableReferences._conceptIdTable(db),
                    referencedColumn:
                        $$LexemesTableReferences._conceptIdTable(db).id,
                  ) as T;
                }
                if (registerId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.registerId,
                    referencedTable:
                        $$LexemesTableReferences._registerIdTable(db),
                    referencedColumn:
                        $$LexemesTableReferences._registerIdTable(db).id,
                  ) as T;
                }
                if (rootId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.rootId,
                    referencedTable: $$LexemesTableReferences._rootIdTable(db),
                    referencedColumn:
                        $$LexemesTableReferences._rootIdTable(db).id,
                  ) as T;
                }
                if (waznId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.waznId,
                    referencedTable: $$LexemesTableReferences._waznIdTable(db),
                    referencedColumn:
                        $$LexemesTableReferences._waznIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (userLexemeCardsRefs)
                    await $_getPrefetchedDataByColumns<Lexeme, $LexemesTable,
                            UserLexemeCard, $UserLexemeCardsTable>(
                        currentTable: table,
                        referencedTable: $$LexemesTableReferences
                            ._userLexemeCardsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$LexemesTableReferences(db, table, p0)
                                .userLexemeCardsRefs,
                        currentColumn: 'id',
                        referencedColumn: 'lexeme_id',
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$LexemesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LexemesTable,
    Lexeme,
    $$LexemesTableFilterComposer,
    $$LexemesTableOrderingComposer,
    $$LexemesTableAnnotationComposer,
    $$LexemesTableCreateCompanionBuilder,
    $$LexemesTableUpdateCompanionBuilder,
    (Lexeme, $$LexemesTableReferences),
    Lexeme,
    PrefetchHooks Function(
        {bool conceptId,
        bool registerId,
        bool rootId,
        bool waznId,
        bool userLexemeCardsRefs})>;
typedef $$GrammarExplanationsTableCreateCompanionBuilder
    = GrammarExplanationsCompanion Function({
  required String id,
  required String targetRegisterId,
  required String bridgeLanguageCode,
  required String ruleKey,
  required String title,
  required String bodyMarkdown,
  Value<String> examplesJson,
  Value<int> rowid,
});
typedef $$GrammarExplanationsTableUpdateCompanionBuilder
    = GrammarExplanationsCompanion Function({
  Value<String> id,
  Value<String> targetRegisterId,
  Value<String> bridgeLanguageCode,
  Value<String> ruleKey,
  Value<String> title,
  Value<String> bodyMarkdown,
  Value<String> examplesJson,
  Value<int> rowid,
});

final class $$GrammarExplanationsTableReferences extends BaseReferences<
    _$AppDatabase, $GrammarExplanationsTable, GrammarExplanation> {
  $$GrammarExplanationsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $RegistersTable _targetRegisterIdTable(_$AppDatabase db) => db
      .registers
      .createAlias('grammar_explanations__target_register_id__registers__id');

  $$RegistersTableProcessedTableManager get targetRegisterId {
    final $_column = $_itemColumn<String>('target_register_id')!;

    final manager = $$RegistersTableTableManager($_db, $_db.registers)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_targetRegisterIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $LanguagesTable _bridgeLanguageCodeTable(_$AppDatabase db) =>
      db.languages.createAlias(
          'grammar_explanations__bridge_language_code__languages__code');

  $$LanguagesTableProcessedTableManager get bridgeLanguageCode {
    final $_column = $_itemColumn<String>('bridge_language_code')!;

    final manager = $$LanguagesTableTableManager($_db, $_db.languages)
        .filter((f) => f.code.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_bridgeLanguageCodeTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$GrammarExplanationsTableFilterComposer
    extends Composer<_$AppDatabase, $GrammarExplanationsTable> {
  $$GrammarExplanationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get ruleKey => $composableBuilder(
      column: $table.ruleKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get bodyMarkdown => $composableBuilder(
      column: $table.bodyMarkdown, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get examplesJson => $composableBuilder(
      column: $table.examplesJson, builder: (column) => ColumnFilters(column));

  $$RegistersTableFilterComposer get targetRegisterId {
    final $$RegistersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.targetRegisterId,
        referencedTable: $db.registers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RegistersTableFilterComposer(
              $db: $db,
              $table: $db.registers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$LanguagesTableFilterComposer get bridgeLanguageCode {
    final $$LanguagesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.bridgeLanguageCode,
        referencedTable: $db.languages,
        getReferencedColumn: (t) => t.code,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LanguagesTableFilterComposer(
              $db: $db,
              $table: $db.languages,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$GrammarExplanationsTableOrderingComposer
    extends Composer<_$AppDatabase, $GrammarExplanationsTable> {
  $$GrammarExplanationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get ruleKey => $composableBuilder(
      column: $table.ruleKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get bodyMarkdown => $composableBuilder(
      column: $table.bodyMarkdown,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get examplesJson => $composableBuilder(
      column: $table.examplesJson,
      builder: (column) => ColumnOrderings(column));

  $$RegistersTableOrderingComposer get targetRegisterId {
    final $$RegistersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.targetRegisterId,
        referencedTable: $db.registers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RegistersTableOrderingComposer(
              $db: $db,
              $table: $db.registers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$LanguagesTableOrderingComposer get bridgeLanguageCode {
    final $$LanguagesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.bridgeLanguageCode,
        referencedTable: $db.languages,
        getReferencedColumn: (t) => t.code,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LanguagesTableOrderingComposer(
              $db: $db,
              $table: $db.languages,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$GrammarExplanationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $GrammarExplanationsTable> {
  $$GrammarExplanationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get ruleKey =>
      $composableBuilder(column: $table.ruleKey, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get bodyMarkdown => $composableBuilder(
      column: $table.bodyMarkdown, builder: (column) => column);

  GeneratedColumn<String> get examplesJson => $composableBuilder(
      column: $table.examplesJson, builder: (column) => column);

  $$RegistersTableAnnotationComposer get targetRegisterId {
    final $$RegistersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.targetRegisterId,
        referencedTable: $db.registers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RegistersTableAnnotationComposer(
              $db: $db,
              $table: $db.registers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$LanguagesTableAnnotationComposer get bridgeLanguageCode {
    final $$LanguagesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.bridgeLanguageCode,
        referencedTable: $db.languages,
        getReferencedColumn: (t) => t.code,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LanguagesTableAnnotationComposer(
              $db: $db,
              $table: $db.languages,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$GrammarExplanationsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $GrammarExplanationsTable,
    GrammarExplanation,
    $$GrammarExplanationsTableFilterComposer,
    $$GrammarExplanationsTableOrderingComposer,
    $$GrammarExplanationsTableAnnotationComposer,
    $$GrammarExplanationsTableCreateCompanionBuilder,
    $$GrammarExplanationsTableUpdateCompanionBuilder,
    (GrammarExplanation, $$GrammarExplanationsTableReferences),
    GrammarExplanation,
    PrefetchHooks Function({bool targetRegisterId, bool bridgeLanguageCode})> {
  $$GrammarExplanationsTableTableManager(
      _$AppDatabase db, $GrammarExplanationsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GrammarExplanationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GrammarExplanationsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GrammarExplanationsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> targetRegisterId = const Value.absent(),
            Value<String> bridgeLanguageCode = const Value.absent(),
            Value<String> ruleKey = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String> bodyMarkdown = const Value.absent(),
            Value<String> examplesJson = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              GrammarExplanationsCompanion(
            id: id,
            targetRegisterId: targetRegisterId,
            bridgeLanguageCode: bridgeLanguageCode,
            ruleKey: ruleKey,
            title: title,
            bodyMarkdown: bodyMarkdown,
            examplesJson: examplesJson,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String targetRegisterId,
            required String bridgeLanguageCode,
            required String ruleKey,
            required String title,
            required String bodyMarkdown,
            Value<String> examplesJson = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              GrammarExplanationsCompanion.insert(
            id: id,
            targetRegisterId: targetRegisterId,
            bridgeLanguageCode: bridgeLanguageCode,
            ruleKey: ruleKey,
            title: title,
            bodyMarkdown: bodyMarkdown,
            examplesJson: examplesJson,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$GrammarExplanationsTable, GrammarExplanation>(
                        table),
                    $$GrammarExplanationsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {targetRegisterId = false, bridgeLanguageCode = false}) {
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
                if (targetRegisterId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.targetRegisterId,
                    referencedTable: $$GrammarExplanationsTableReferences
                        ._targetRegisterIdTable(db),
                    referencedColumn: $$GrammarExplanationsTableReferences
                        ._targetRegisterIdTable(db)
                        .id,
                  ) as T;
                }
                if (bridgeLanguageCode) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.bridgeLanguageCode,
                    referencedTable: $$GrammarExplanationsTableReferences
                        ._bridgeLanguageCodeTable(db),
                    referencedColumn: $$GrammarExplanationsTableReferences
                        ._bridgeLanguageCodeTable(db)
                        .code,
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

typedef $$GrammarExplanationsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $GrammarExplanationsTable,
    GrammarExplanation,
    $$GrammarExplanationsTableFilterComposer,
    $$GrammarExplanationsTableOrderingComposer,
    $$GrammarExplanationsTableAnnotationComposer,
    $$GrammarExplanationsTableCreateCompanionBuilder,
    $$GrammarExplanationsTableUpdateCompanionBuilder,
    (GrammarExplanation, $$GrammarExplanationsTableReferences),
    GrammarExplanation,
    PrefetchHooks Function({bool targetRegisterId, bool bridgeLanguageCode})>;
typedef $$CoursesTableCreateCompanionBuilder = CoursesCompanion Function({
  required String id,
  required String targetRegisterId,
  required String bridgeLanguageCode,
  required String title,
  Value<int> version,
  Value<bool> isPublished,
  Value<int> rowid,
});
typedef $$CoursesTableUpdateCompanionBuilder = CoursesCompanion Function({
  Value<String> id,
  Value<String> targetRegisterId,
  Value<String> bridgeLanguageCode,
  Value<String> title,
  Value<int> version,
  Value<bool> isPublished,
  Value<int> rowid,
});

final class $$CoursesTableReferences
    extends BaseReferences<_$AppDatabase, $CoursesTable, Course> {
  $$CoursesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $RegistersTable _targetRegisterIdTable(_$AppDatabase db) =>
      db.registers.createAlias('courses__target_register_id__registers__id');

  $$RegistersTableProcessedTableManager get targetRegisterId {
    final $_column = $_itemColumn<String>('target_register_id')!;

    final manager = $$RegistersTableTableManager($_db, $_db.registers)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_targetRegisterIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $LanguagesTable _bridgeLanguageCodeTable(_$AppDatabase db) =>
      db.languages
          .createAlias('courses__bridge_language_code__languages__code');

  $$LanguagesTableProcessedTableManager get bridgeLanguageCode {
    final $_column = $_itemColumn<String>('bridge_language_code')!;

    final manager = $$LanguagesTableTableManager($_db, $_db.languages)
        .filter((f) => f.code.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_bridgeLanguageCodeTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$UnitsTable, List<Unit>> _unitsRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.units,
          aliasName: 'courses__id__units__course_id');

  $$UnitsTableProcessedTableManager get unitsRefs {
    final manager = $$UnitsTableTableManager($_db, $_db.units)
        .filter((f) => f.courseId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_unitsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$CoursesTableFilterComposer
    extends Composer<_$AppDatabase, $CoursesTable> {
  $$CoursesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get version => $composableBuilder(
      column: $table.version, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isPublished => $composableBuilder(
      column: $table.isPublished, builder: (column) => ColumnFilters(column));

  $$RegistersTableFilterComposer get targetRegisterId {
    final $$RegistersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.targetRegisterId,
        referencedTable: $db.registers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RegistersTableFilterComposer(
              $db: $db,
              $table: $db.registers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$LanguagesTableFilterComposer get bridgeLanguageCode {
    final $$LanguagesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.bridgeLanguageCode,
        referencedTable: $db.languages,
        getReferencedColumn: (t) => t.code,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LanguagesTableFilterComposer(
              $db: $db,
              $table: $db.languages,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> unitsRefs(
      Expression<bool> Function($$UnitsTableFilterComposer f) f) {
    final $$UnitsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.units,
        getReferencedColumn: (t) => t.courseId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UnitsTableFilterComposer(
              $db: $db,
              $table: $db.units,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$CoursesTableOrderingComposer
    extends Composer<_$AppDatabase, $CoursesTable> {
  $$CoursesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get version => $composableBuilder(
      column: $table.version, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isPublished => $composableBuilder(
      column: $table.isPublished, builder: (column) => ColumnOrderings(column));

  $$RegistersTableOrderingComposer get targetRegisterId {
    final $$RegistersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.targetRegisterId,
        referencedTable: $db.registers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RegistersTableOrderingComposer(
              $db: $db,
              $table: $db.registers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$LanguagesTableOrderingComposer get bridgeLanguageCode {
    final $$LanguagesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.bridgeLanguageCode,
        referencedTable: $db.languages,
        getReferencedColumn: (t) => t.code,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LanguagesTableOrderingComposer(
              $db: $db,
              $table: $db.languages,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$CoursesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CoursesTable> {
  $$CoursesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<bool> get isPublished => $composableBuilder(
      column: $table.isPublished, builder: (column) => column);

  $$RegistersTableAnnotationComposer get targetRegisterId {
    final $$RegistersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.targetRegisterId,
        referencedTable: $db.registers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RegistersTableAnnotationComposer(
              $db: $db,
              $table: $db.registers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$LanguagesTableAnnotationComposer get bridgeLanguageCode {
    final $$LanguagesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.bridgeLanguageCode,
        referencedTable: $db.languages,
        getReferencedColumn: (t) => t.code,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LanguagesTableAnnotationComposer(
              $db: $db,
              $table: $db.languages,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> unitsRefs<T extends Object>(
      Expression<T> Function($$UnitsTableAnnotationComposer a) f) {
    final $$UnitsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.units,
        getReferencedColumn: (t) => t.courseId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UnitsTableAnnotationComposer(
              $db: $db,
              $table: $db.units,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$CoursesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CoursesTable,
    Course,
    $$CoursesTableFilterComposer,
    $$CoursesTableOrderingComposer,
    $$CoursesTableAnnotationComposer,
    $$CoursesTableCreateCompanionBuilder,
    $$CoursesTableUpdateCompanionBuilder,
    (Course, $$CoursesTableReferences),
    Course,
    PrefetchHooks Function(
        {bool targetRegisterId, bool bridgeLanguageCode, bool unitsRefs})> {
  $$CoursesTableTableManager(_$AppDatabase db, $CoursesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CoursesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CoursesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CoursesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> targetRegisterId = const Value.absent(),
            Value<String> bridgeLanguageCode = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<int> version = const Value.absent(),
            Value<bool> isPublished = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CoursesCompanion(
            id: id,
            targetRegisterId: targetRegisterId,
            bridgeLanguageCode: bridgeLanguageCode,
            title: title,
            version: version,
            isPublished: isPublished,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String targetRegisterId,
            required String bridgeLanguageCode,
            required String title,
            Value<int> version = const Value.absent(),
            Value<bool> isPublished = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CoursesCompanion.insert(
            id: id,
            targetRegisterId: targetRegisterId,
            bridgeLanguageCode: bridgeLanguageCode,
            title: title,
            version: version,
            isPublished: isPublished,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$CoursesTable, Course>(table),
                    $$CoursesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {targetRegisterId = false,
              bridgeLanguageCode = false,
              unitsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (unitsRefs) db.units],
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
                if (targetRegisterId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.targetRegisterId,
                    referencedTable:
                        $$CoursesTableReferences._targetRegisterIdTable(db),
                    referencedColumn:
                        $$CoursesTableReferences._targetRegisterIdTable(db).id,
                  ) as T;
                }
                if (bridgeLanguageCode) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.bridgeLanguageCode,
                    referencedTable:
                        $$CoursesTableReferences._bridgeLanguageCodeTable(db),
                    referencedColumn: $$CoursesTableReferences
                        ._bridgeLanguageCodeTable(db)
                        .code,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (unitsRefs)
                    await $_getPrefetchedDataByColumns<Course, $CoursesTable,
                            Unit, $UnitsTable>(
                        currentTable: table,
                        referencedTable:
                            $$CoursesTableReferences._unitsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$CoursesTableReferences(db, table, p0).unitsRefs,
                        currentColumn: 'id',
                        referencedColumn: 'course_id',
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$CoursesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CoursesTable,
    Course,
    $$CoursesTableFilterComposer,
    $$CoursesTableOrderingComposer,
    $$CoursesTableAnnotationComposer,
    $$CoursesTableCreateCompanionBuilder,
    $$CoursesTableUpdateCompanionBuilder,
    (Course, $$CoursesTableReferences),
    Course,
    PrefetchHooks Function(
        {bool targetRegisterId, bool bridgeLanguageCode, bool unitsRefs})>;
typedef $$UnitsTableCreateCompanionBuilder = UnitsCompanion Function({
  required String id,
  required String courseId,
  required int orderIndex,
  required String title,
  Value<String> cefrTag,
  Value<int> rowid,
});
typedef $$UnitsTableUpdateCompanionBuilder = UnitsCompanion Function({
  Value<String> id,
  Value<String> courseId,
  Value<int> orderIndex,
  Value<String> title,
  Value<String> cefrTag,
  Value<int> rowid,
});

final class $$UnitsTableReferences
    extends BaseReferences<_$AppDatabase, $UnitsTable, Unit> {
  $$UnitsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CoursesTable _courseIdTable(_$AppDatabase db) =>
      db.courses.createAlias('units__course_id__courses__id');

  $$CoursesTableProcessedTableManager get courseId {
    final $_column = $_itemColumn<String>('course_id')!;

    final manager = $$CoursesTableTableManager($_db, $_db.courses)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_courseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$LessonsTable, List<Lesson>> _lessonsRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.lessons,
          aliasName: 'units__id__lessons__unit_id');

  $$LessonsTableProcessedTableManager get lessonsRefs {
    final manager = $$LessonsTableTableManager($_db, $_db.lessons)
        .filter((f) => f.unitId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_lessonsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$UnitsTableFilterComposer extends Composer<_$AppDatabase, $UnitsTable> {
  $$UnitsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get orderIndex => $composableBuilder(
      column: $table.orderIndex, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cefrTag => $composableBuilder(
      column: $table.cefrTag, builder: (column) => ColumnFilters(column));

  $$CoursesTableFilterComposer get courseId {
    final $$CoursesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.courseId,
        referencedTable: $db.courses,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CoursesTableFilterComposer(
              $db: $db,
              $table: $db.courses,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> lessonsRefs(
      Expression<bool> Function($$LessonsTableFilterComposer f) f) {
    final $$LessonsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.lessons,
        getReferencedColumn: (t) => t.unitId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LessonsTableFilterComposer(
              $db: $db,
              $table: $db.lessons,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$UnitsTableOrderingComposer
    extends Composer<_$AppDatabase, $UnitsTable> {
  $$UnitsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get orderIndex => $composableBuilder(
      column: $table.orderIndex, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cefrTag => $composableBuilder(
      column: $table.cefrTag, builder: (column) => ColumnOrderings(column));

  $$CoursesTableOrderingComposer get courseId {
    final $$CoursesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.courseId,
        referencedTable: $db.courses,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CoursesTableOrderingComposer(
              $db: $db,
              $table: $db.courses,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$UnitsTableAnnotationComposer
    extends Composer<_$AppDatabase, $UnitsTable> {
  $$UnitsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get orderIndex => $composableBuilder(
      column: $table.orderIndex, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get cefrTag =>
      $composableBuilder(column: $table.cefrTag, builder: (column) => column);

  $$CoursesTableAnnotationComposer get courseId {
    final $$CoursesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.courseId,
        referencedTable: $db.courses,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CoursesTableAnnotationComposer(
              $db: $db,
              $table: $db.courses,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> lessonsRefs<T extends Object>(
      Expression<T> Function($$LessonsTableAnnotationComposer a) f) {
    final $$LessonsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.lessons,
        getReferencedColumn: (t) => t.unitId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LessonsTableAnnotationComposer(
              $db: $db,
              $table: $db.lessons,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$UnitsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $UnitsTable,
    Unit,
    $$UnitsTableFilterComposer,
    $$UnitsTableOrderingComposer,
    $$UnitsTableAnnotationComposer,
    $$UnitsTableCreateCompanionBuilder,
    $$UnitsTableUpdateCompanionBuilder,
    (Unit, $$UnitsTableReferences),
    Unit,
    PrefetchHooks Function({bool courseId, bool lessonsRefs})> {
  $$UnitsTableTableManager(_$AppDatabase db, $UnitsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UnitsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UnitsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UnitsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> courseId = const Value.absent(),
            Value<int> orderIndex = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String> cefrTag = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              UnitsCompanion(
            id: id,
            courseId: courseId,
            orderIndex: orderIndex,
            title: title,
            cefrTag: cefrTag,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String courseId,
            required int orderIndex,
            required String title,
            Value<String> cefrTag = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              UnitsCompanion.insert(
            id: id,
            courseId: courseId,
            orderIndex: orderIndex,
            title: title,
            cefrTag: cefrTag,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$UnitsTable, Unit>(table),
                    $$UnitsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({courseId = false, lessonsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (lessonsRefs) db.lessons],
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
                if (courseId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.courseId,
                    referencedTable: $$UnitsTableReferences._courseIdTable(db),
                    referencedColumn:
                        $$UnitsTableReferences._courseIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (lessonsRefs)
                    await $_getPrefetchedDataByColumns<Unit, $UnitsTable,
                            Lesson, $LessonsTable>(
                        currentTable: table,
                        referencedTable:
                            $$UnitsTableReferences._lessonsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$UnitsTableReferences(db, table, p0).lessonsRefs,
                        currentColumn: 'id',
                        referencedColumn: 'unit_id',
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$UnitsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $UnitsTable,
    Unit,
    $$UnitsTableFilterComposer,
    $$UnitsTableOrderingComposer,
    $$UnitsTableAnnotationComposer,
    $$UnitsTableCreateCompanionBuilder,
    $$UnitsTableUpdateCompanionBuilder,
    (Unit, $$UnitsTableReferences),
    Unit,
    PrefetchHooks Function({bool courseId, bool lessonsRefs})>;
typedef $$LessonsTableCreateCompanionBuilder = LessonsCompanion Function({
  required String id,
  required String unitId,
  required int orderIndex,
  required String title,
  required String lessonType,
  Value<int> xpReward,
  Value<int> rowid,
});
typedef $$LessonsTableUpdateCompanionBuilder = LessonsCompanion Function({
  Value<String> id,
  Value<String> unitId,
  Value<int> orderIndex,
  Value<String> title,
  Value<String> lessonType,
  Value<int> xpReward,
  Value<int> rowid,
});

final class $$LessonsTableReferences
    extends BaseReferences<_$AppDatabase, $LessonsTable, Lesson> {
  $$LessonsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $UnitsTable _unitIdTable(_$AppDatabase db) =>
      db.units.createAlias('lessons__unit_id__units__id');

  $$UnitsTableProcessedTableManager get unitId {
    final $_column = $_itemColumn<String>('unit_id')!;

    final manager = $$UnitsTableTableManager($_db, $_db.units)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_unitIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$LessonStepsTable, List<LessonStepRow>>
      _lessonStepsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.lessonSteps,
              aliasName: 'lessons__id__lesson_steps__lesson_id');

  $$LessonStepsTableProcessedTableManager get lessonStepsRefs {
    final manager = $$LessonStepsTableTableManager($_db, $_db.lessonSteps)
        .filter((f) => f.lessonId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_lessonStepsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$LessonsTableFilterComposer
    extends Composer<_$AppDatabase, $LessonsTable> {
  $$LessonsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get orderIndex => $composableBuilder(
      column: $table.orderIndex, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lessonType => $composableBuilder(
      column: $table.lessonType, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get xpReward => $composableBuilder(
      column: $table.xpReward, builder: (column) => ColumnFilters(column));

  $$UnitsTableFilterComposer get unitId {
    final $$UnitsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.unitId,
        referencedTable: $db.units,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UnitsTableFilterComposer(
              $db: $db,
              $table: $db.units,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> lessonStepsRefs(
      Expression<bool> Function($$LessonStepsTableFilterComposer f) f) {
    final $$LessonStepsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.lessonSteps,
        getReferencedColumn: (t) => t.lessonId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LessonStepsTableFilterComposer(
              $db: $db,
              $table: $db.lessonSteps,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$LessonsTableOrderingComposer
    extends Composer<_$AppDatabase, $LessonsTable> {
  $$LessonsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get orderIndex => $composableBuilder(
      column: $table.orderIndex, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lessonType => $composableBuilder(
      column: $table.lessonType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get xpReward => $composableBuilder(
      column: $table.xpReward, builder: (column) => ColumnOrderings(column));

  $$UnitsTableOrderingComposer get unitId {
    final $$UnitsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.unitId,
        referencedTable: $db.units,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UnitsTableOrderingComposer(
              $db: $db,
              $table: $db.units,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$LessonsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LessonsTable> {
  $$LessonsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get orderIndex => $composableBuilder(
      column: $table.orderIndex, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get lessonType => $composableBuilder(
      column: $table.lessonType, builder: (column) => column);

  GeneratedColumn<int> get xpReward =>
      $composableBuilder(column: $table.xpReward, builder: (column) => column);

  $$UnitsTableAnnotationComposer get unitId {
    final $$UnitsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.unitId,
        referencedTable: $db.units,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UnitsTableAnnotationComposer(
              $db: $db,
              $table: $db.units,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> lessonStepsRefs<T extends Object>(
      Expression<T> Function($$LessonStepsTableAnnotationComposer a) f) {
    final $$LessonStepsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.lessonSteps,
        getReferencedColumn: (t) => t.lessonId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LessonStepsTableAnnotationComposer(
              $db: $db,
              $table: $db.lessonSteps,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$LessonsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LessonsTable,
    Lesson,
    $$LessonsTableFilterComposer,
    $$LessonsTableOrderingComposer,
    $$LessonsTableAnnotationComposer,
    $$LessonsTableCreateCompanionBuilder,
    $$LessonsTableUpdateCompanionBuilder,
    (Lesson, $$LessonsTableReferences),
    Lesson,
    PrefetchHooks Function({bool unitId, bool lessonStepsRefs})> {
  $$LessonsTableTableManager(_$AppDatabase db, $LessonsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LessonsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LessonsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LessonsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> unitId = const Value.absent(),
            Value<int> orderIndex = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String> lessonType = const Value.absent(),
            Value<int> xpReward = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LessonsCompanion(
            id: id,
            unitId: unitId,
            orderIndex: orderIndex,
            title: title,
            lessonType: lessonType,
            xpReward: xpReward,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String unitId,
            required int orderIndex,
            required String title,
            required String lessonType,
            Value<int> xpReward = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LessonsCompanion.insert(
            id: id,
            unitId: unitId,
            orderIndex: orderIndex,
            title: title,
            lessonType: lessonType,
            xpReward: xpReward,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$LessonsTable, Lesson>(table),
                    $$LessonsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({unitId = false, lessonStepsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (lessonStepsRefs) db.lessonSteps],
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
                if (unitId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.unitId,
                    referencedTable: $$LessonsTableReferences._unitIdTable(db),
                    referencedColumn:
                        $$LessonsTableReferences._unitIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (lessonStepsRefs)
                    await $_getPrefetchedDataByColumns<Lesson, $LessonsTable,
                            LessonStepRow, $LessonStepsTable>(
                        currentTable: table,
                        referencedTable:
                            $$LessonsTableReferences._lessonStepsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$LessonsTableReferences(db, table, p0)
                                .lessonStepsRefs,
                        currentColumn: 'id',
                        referencedColumn: 'lesson_id',
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$LessonsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LessonsTable,
    Lesson,
    $$LessonsTableFilterComposer,
    $$LessonsTableOrderingComposer,
    $$LessonsTableAnnotationComposer,
    $$LessonsTableCreateCompanionBuilder,
    $$LessonsTableUpdateCompanionBuilder,
    (Lesson, $$LessonsTableReferences),
    Lesson,
    PrefetchHooks Function({bool unitId, bool lessonStepsRefs})>;
typedef $$LessonStepsTableCreateCompanionBuilder = LessonStepsCompanion
    Function({
  required String id,
  required String lessonId,
  required int orderIndex,
  required String stepType,
  required String payloadJson,
  Value<int> rowid,
});
typedef $$LessonStepsTableUpdateCompanionBuilder = LessonStepsCompanion
    Function({
  Value<String> id,
  Value<String> lessonId,
  Value<int> orderIndex,
  Value<String> stepType,
  Value<String> payloadJson,
  Value<int> rowid,
});

final class $$LessonStepsTableReferences
    extends BaseReferences<_$AppDatabase, $LessonStepsTable, LessonStepRow> {
  $$LessonStepsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $LessonsTable _lessonIdTable(_$AppDatabase db) =>
      db.lessons.createAlias('lesson_steps__lesson_id__lessons__id');

  $$LessonsTableProcessedTableManager get lessonId {
    final $_column = $_itemColumn<String>('lesson_id')!;

    final manager = $$LessonsTableTableManager($_db, $_db.lessons)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_lessonIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$LessonStepsTableFilterComposer
    extends Composer<_$AppDatabase, $LessonStepsTable> {
  $$LessonStepsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get orderIndex => $composableBuilder(
      column: $table.orderIndex, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get stepType => $composableBuilder(
      column: $table.stepType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnFilters(column));

  $$LessonsTableFilterComposer get lessonId {
    final $$LessonsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.lessonId,
        referencedTable: $db.lessons,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LessonsTableFilterComposer(
              $db: $db,
              $table: $db.lessons,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$LessonStepsTableOrderingComposer
    extends Composer<_$AppDatabase, $LessonStepsTable> {
  $$LessonStepsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get orderIndex => $composableBuilder(
      column: $table.orderIndex, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get stepType => $composableBuilder(
      column: $table.stepType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnOrderings(column));

  $$LessonsTableOrderingComposer get lessonId {
    final $$LessonsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.lessonId,
        referencedTable: $db.lessons,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LessonsTableOrderingComposer(
              $db: $db,
              $table: $db.lessons,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$LessonStepsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LessonStepsTable> {
  $$LessonStepsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get orderIndex => $composableBuilder(
      column: $table.orderIndex, builder: (column) => column);

  GeneratedColumn<String> get stepType =>
      $composableBuilder(column: $table.stepType, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => column);

  $$LessonsTableAnnotationComposer get lessonId {
    final $$LessonsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.lessonId,
        referencedTable: $db.lessons,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LessonsTableAnnotationComposer(
              $db: $db,
              $table: $db.lessons,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$LessonStepsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LessonStepsTable,
    LessonStepRow,
    $$LessonStepsTableFilterComposer,
    $$LessonStepsTableOrderingComposer,
    $$LessonStepsTableAnnotationComposer,
    $$LessonStepsTableCreateCompanionBuilder,
    $$LessonStepsTableUpdateCompanionBuilder,
    (LessonStepRow, $$LessonStepsTableReferences),
    LessonStepRow,
    PrefetchHooks Function({bool lessonId})> {
  $$LessonStepsTableTableManager(_$AppDatabase db, $LessonStepsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LessonStepsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LessonStepsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LessonStepsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> lessonId = const Value.absent(),
            Value<int> orderIndex = const Value.absent(),
            Value<String> stepType = const Value.absent(),
            Value<String> payloadJson = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LessonStepsCompanion(
            id: id,
            lessonId: lessonId,
            orderIndex: orderIndex,
            stepType: stepType,
            payloadJson: payloadJson,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String lessonId,
            required int orderIndex,
            required String stepType,
            required String payloadJson,
            Value<int> rowid = const Value.absent(),
          }) =>
              LessonStepsCompanion.insert(
            id: id,
            lessonId: lessonId,
            orderIndex: orderIndex,
            stepType: stepType,
            payloadJson: payloadJson,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$LessonStepsTable, LessonStepRow>(table),
                    $$LessonStepsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({lessonId = false}) {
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
                if (lessonId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.lessonId,
                    referencedTable:
                        $$LessonStepsTableReferences._lessonIdTable(db),
                    referencedColumn:
                        $$LessonStepsTableReferences._lessonIdTable(db).id,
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

typedef $$LessonStepsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LessonStepsTable,
    LessonStepRow,
    $$LessonStepsTableFilterComposer,
    $$LessonStepsTableOrderingComposer,
    $$LessonStepsTableAnnotationComposer,
    $$LessonStepsTableCreateCompanionBuilder,
    $$LessonStepsTableUpdateCompanionBuilder,
    (LessonStepRow, $$LessonStepsTableReferences),
    LessonStepRow,
    PrefetchHooks Function({bool lessonId})>;
typedef $$VoiceProfilesTableCreateCompanionBuilder = VoiceProfilesCompanion
    Function({
  required String id,
  required String speakerName,
  required String languageCode,
  required String registerId,
  required String modelVersion,
  Value<bool> isLocalAdapter,
  Value<int> rowid,
});
typedef $$VoiceProfilesTableUpdateCompanionBuilder = VoiceProfilesCompanion
    Function({
  Value<String> id,
  Value<String> speakerName,
  Value<String> languageCode,
  Value<String> registerId,
  Value<String> modelVersion,
  Value<bool> isLocalAdapter,
  Value<int> rowid,
});

final class $$VoiceProfilesTableReferences
    extends BaseReferences<_$AppDatabase, $VoiceProfilesTable, VoiceProfile> {
  $$VoiceProfilesTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $LanguagesTable _languageCodeTable(_$AppDatabase db) => db.languages
      .createAlias('voice_profiles__language_code__languages__code');

  $$LanguagesTableProcessedTableManager get languageCode {
    final $_column = $_itemColumn<String>('language_code')!;

    final manager = $$LanguagesTableTableManager($_db, $_db.languages)
        .filter((f) => f.code.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_languageCodeTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $RegistersTable _registerIdTable(_$AppDatabase db) =>
      db.registers.createAlias('voice_profiles__register_id__registers__id');

  $$RegistersTableProcessedTableManager get registerId {
    final $_column = $_itemColumn<String>('register_id')!;

    final manager = $$RegistersTableTableManager($_db, $_db.registers)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_registerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$AudioAssetsTable, List<AudioAsset>>
      _audioAssetsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.audioAssets,
              aliasName: 'voice_profiles__id__audio_assets__voice_profile_id');

  $$AudioAssetsTableProcessedTableManager get audioAssetsRefs {
    final manager = $$AudioAssetsTableTableManager($_db, $_db.audioAssets)
        .filter(
            (f) => f.voiceProfileId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_audioAssetsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$VoiceProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $VoiceProfilesTable> {
  $$VoiceProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get speakerName => $composableBuilder(
      column: $table.speakerName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get modelVersion => $composableBuilder(
      column: $table.modelVersion, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isLocalAdapter => $composableBuilder(
      column: $table.isLocalAdapter,
      builder: (column) => ColumnFilters(column));

  $$LanguagesTableFilterComposer get languageCode {
    final $$LanguagesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.languageCode,
        referencedTable: $db.languages,
        getReferencedColumn: (t) => t.code,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LanguagesTableFilterComposer(
              $db: $db,
              $table: $db.languages,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$RegistersTableFilterComposer get registerId {
    final $$RegistersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.registerId,
        referencedTable: $db.registers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RegistersTableFilterComposer(
              $db: $db,
              $table: $db.registers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> audioAssetsRefs(
      Expression<bool> Function($$AudioAssetsTableFilterComposer f) f) {
    final $$AudioAssetsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.audioAssets,
        getReferencedColumn: (t) => t.voiceProfileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AudioAssetsTableFilterComposer(
              $db: $db,
              $table: $db.audioAssets,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$VoiceProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $VoiceProfilesTable> {
  $$VoiceProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get speakerName => $composableBuilder(
      column: $table.speakerName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get modelVersion => $composableBuilder(
      column: $table.modelVersion,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isLocalAdapter => $composableBuilder(
      column: $table.isLocalAdapter,
      builder: (column) => ColumnOrderings(column));

  $$LanguagesTableOrderingComposer get languageCode {
    final $$LanguagesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.languageCode,
        referencedTable: $db.languages,
        getReferencedColumn: (t) => t.code,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LanguagesTableOrderingComposer(
              $db: $db,
              $table: $db.languages,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$RegistersTableOrderingComposer get registerId {
    final $$RegistersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.registerId,
        referencedTable: $db.registers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RegistersTableOrderingComposer(
              $db: $db,
              $table: $db.registers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$VoiceProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $VoiceProfilesTable> {
  $$VoiceProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get speakerName => $composableBuilder(
      column: $table.speakerName, builder: (column) => column);

  GeneratedColumn<String> get modelVersion => $composableBuilder(
      column: $table.modelVersion, builder: (column) => column);

  GeneratedColumn<bool> get isLocalAdapter => $composableBuilder(
      column: $table.isLocalAdapter, builder: (column) => column);

  $$LanguagesTableAnnotationComposer get languageCode {
    final $$LanguagesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.languageCode,
        referencedTable: $db.languages,
        getReferencedColumn: (t) => t.code,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LanguagesTableAnnotationComposer(
              $db: $db,
              $table: $db.languages,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$RegistersTableAnnotationComposer get registerId {
    final $$RegistersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.registerId,
        referencedTable: $db.registers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RegistersTableAnnotationComposer(
              $db: $db,
              $table: $db.registers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> audioAssetsRefs<T extends Object>(
      Expression<T> Function($$AudioAssetsTableAnnotationComposer a) f) {
    final $$AudioAssetsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.audioAssets,
        getReferencedColumn: (t) => t.voiceProfileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AudioAssetsTableAnnotationComposer(
              $db: $db,
              $table: $db.audioAssets,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$VoiceProfilesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $VoiceProfilesTable,
    VoiceProfile,
    $$VoiceProfilesTableFilterComposer,
    $$VoiceProfilesTableOrderingComposer,
    $$VoiceProfilesTableAnnotationComposer,
    $$VoiceProfilesTableCreateCompanionBuilder,
    $$VoiceProfilesTableUpdateCompanionBuilder,
    (VoiceProfile, $$VoiceProfilesTableReferences),
    VoiceProfile,
    PrefetchHooks Function(
        {bool languageCode, bool registerId, bool audioAssetsRefs})> {
  $$VoiceProfilesTableTableManager(_$AppDatabase db, $VoiceProfilesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VoiceProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VoiceProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VoiceProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> speakerName = const Value.absent(),
            Value<String> languageCode = const Value.absent(),
            Value<String> registerId = const Value.absent(),
            Value<String> modelVersion = const Value.absent(),
            Value<bool> isLocalAdapter = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              VoiceProfilesCompanion(
            id: id,
            speakerName: speakerName,
            languageCode: languageCode,
            registerId: registerId,
            modelVersion: modelVersion,
            isLocalAdapter: isLocalAdapter,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String speakerName,
            required String languageCode,
            required String registerId,
            required String modelVersion,
            Value<bool> isLocalAdapter = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              VoiceProfilesCompanion.insert(
            id: id,
            speakerName: speakerName,
            languageCode: languageCode,
            registerId: registerId,
            modelVersion: modelVersion,
            isLocalAdapter: isLocalAdapter,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$VoiceProfilesTable, VoiceProfile>(table),
                    $$VoiceProfilesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {languageCode = false,
              registerId = false,
              audioAssetsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (audioAssetsRefs) db.audioAssets],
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
                if (languageCode) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.languageCode,
                    referencedTable:
                        $$VoiceProfilesTableReferences._languageCodeTable(db),
                    referencedColumn: $$VoiceProfilesTableReferences
                        ._languageCodeTable(db)
                        .code,
                  ) as T;
                }
                if (registerId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.registerId,
                    referencedTable:
                        $$VoiceProfilesTableReferences._registerIdTable(db),
                    referencedColumn:
                        $$VoiceProfilesTableReferences._registerIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (audioAssetsRefs)
                    await $_getPrefetchedDataByColumns<VoiceProfile,
                            $VoiceProfilesTable, AudioAsset, $AudioAssetsTable>(
                        currentTable: table,
                        referencedTable: $$VoiceProfilesTableReferences
                            ._audioAssetsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$VoiceProfilesTableReferences(db, table, p0)
                                .audioAssetsRefs,
                        currentColumn: 'id',
                        referencedColumn: 'voice_profile_id',
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$VoiceProfilesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $VoiceProfilesTable,
    VoiceProfile,
    $$VoiceProfilesTableFilterComposer,
    $$VoiceProfilesTableOrderingComposer,
    $$VoiceProfilesTableAnnotationComposer,
    $$VoiceProfilesTableCreateCompanionBuilder,
    $$VoiceProfilesTableUpdateCompanionBuilder,
    (VoiceProfile, $$VoiceProfilesTableReferences),
    VoiceProfile,
    PrefetchHooks Function(
        {bool languageCode, bool registerId, bool audioAssetsRefs})>;
typedef $$AudioAssetsTableCreateCompanionBuilder = AudioAssetsCompanion
    Function({
  required String id,
  required String voiceProfileId,
  Value<String?> lexemeId,
  required String textHash,
  Value<String?> remoteUrl,
  Value<String?> localPath,
  Value<int> durationMs,
  Value<String> format,
  Value<bool> verifiedByHuman,
  Value<int> updatedAtMs,
  Value<int> rowid,
});
typedef $$AudioAssetsTableUpdateCompanionBuilder = AudioAssetsCompanion
    Function({
  Value<String> id,
  Value<String> voiceProfileId,
  Value<String?> lexemeId,
  Value<String> textHash,
  Value<String?> remoteUrl,
  Value<String?> localPath,
  Value<int> durationMs,
  Value<String> format,
  Value<bool> verifiedByHuman,
  Value<int> updatedAtMs,
  Value<int> rowid,
});

final class $$AudioAssetsTableReferences
    extends BaseReferences<_$AppDatabase, $AudioAssetsTable, AudioAsset> {
  $$AudioAssetsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VoiceProfilesTable _voiceProfileIdTable(_$AppDatabase db) =>
      db.voiceProfiles
          .createAlias('audio_assets__voice_profile_id__voice_profiles__id');

  $$VoiceProfilesTableProcessedTableManager get voiceProfileId {
    final $_column = $_itemColumn<String>('voice_profile_id')!;

    final manager = $$VoiceProfilesTableTableManager($_db, $_db.voiceProfiles)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_voiceProfileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$AudioDownloadQueueTable,
      List<AudioDownloadQueueData>> _audioDownloadQueueRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.audioDownloadQueue,
          aliasName: 'audio_assets__id__audio_download_queue__asset_id');

  $$AudioDownloadQueueTableProcessedTableManager get audioDownloadQueueRefs {
    final manager =
        $$AudioDownloadQueueTableTableManager($_db, $_db.audioDownloadQueue)
            .filter((f) => f.assetId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_audioDownloadQueueRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$AudioAssetsTableFilterComposer
    extends Composer<_$AppDatabase, $AudioAssetsTable> {
  $$AudioAssetsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lexemeId => $composableBuilder(
      column: $table.lexemeId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get textHash => $composableBuilder(
      column: $table.textHash, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get remoteUrl => $composableBuilder(
      column: $table.remoteUrl, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get localPath => $composableBuilder(
      column: $table.localPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get durationMs => $composableBuilder(
      column: $table.durationMs, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get format => $composableBuilder(
      column: $table.format, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get verifiedByHuman => $composableBuilder(
      column: $table.verifiedByHuman,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get updatedAtMs => $composableBuilder(
      column: $table.updatedAtMs, builder: (column) => ColumnFilters(column));

  $$VoiceProfilesTableFilterComposer get voiceProfileId {
    final $$VoiceProfilesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.voiceProfileId,
        referencedTable: $db.voiceProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VoiceProfilesTableFilterComposer(
              $db: $db,
              $table: $db.voiceProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> audioDownloadQueueRefs(
      Expression<bool> Function($$AudioDownloadQueueTableFilterComposer f) f) {
    final $$AudioDownloadQueueTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.audioDownloadQueue,
        getReferencedColumn: (t) => t.assetId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AudioDownloadQueueTableFilterComposer(
              $db: $db,
              $table: $db.audioDownloadQueue,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$AudioAssetsTableOrderingComposer
    extends Composer<_$AppDatabase, $AudioAssetsTable> {
  $$AudioAssetsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lexemeId => $composableBuilder(
      column: $table.lexemeId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get textHash => $composableBuilder(
      column: $table.textHash, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get remoteUrl => $composableBuilder(
      column: $table.remoteUrl, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get localPath => $composableBuilder(
      column: $table.localPath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get durationMs => $composableBuilder(
      column: $table.durationMs, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get format => $composableBuilder(
      column: $table.format, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get verifiedByHuman => $composableBuilder(
      column: $table.verifiedByHuman,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get updatedAtMs => $composableBuilder(
      column: $table.updatedAtMs, builder: (column) => ColumnOrderings(column));

  $$VoiceProfilesTableOrderingComposer get voiceProfileId {
    final $$VoiceProfilesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.voiceProfileId,
        referencedTable: $db.voiceProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VoiceProfilesTableOrderingComposer(
              $db: $db,
              $table: $db.voiceProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AudioAssetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AudioAssetsTable> {
  $$AudioAssetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get lexemeId =>
      $composableBuilder(column: $table.lexemeId, builder: (column) => column);

  GeneratedColumn<String> get textHash =>
      $composableBuilder(column: $table.textHash, builder: (column) => column);

  GeneratedColumn<String> get remoteUrl =>
      $composableBuilder(column: $table.remoteUrl, builder: (column) => column);

  GeneratedColumn<String> get localPath =>
      $composableBuilder(column: $table.localPath, builder: (column) => column);

  GeneratedColumn<int> get durationMs => $composableBuilder(
      column: $table.durationMs, builder: (column) => column);

  GeneratedColumn<String> get format =>
      $composableBuilder(column: $table.format, builder: (column) => column);

  GeneratedColumn<bool> get verifiedByHuman => $composableBuilder(
      column: $table.verifiedByHuman, builder: (column) => column);

  GeneratedColumn<int> get updatedAtMs => $composableBuilder(
      column: $table.updatedAtMs, builder: (column) => column);

  $$VoiceProfilesTableAnnotationComposer get voiceProfileId {
    final $$VoiceProfilesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.voiceProfileId,
        referencedTable: $db.voiceProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VoiceProfilesTableAnnotationComposer(
              $db: $db,
              $table: $db.voiceProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> audioDownloadQueueRefs<T extends Object>(
      Expression<T> Function($$AudioDownloadQueueTableAnnotationComposer a) f) {
    final $$AudioDownloadQueueTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.audioDownloadQueue,
            getReferencedColumn: (t) => t.assetId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$AudioDownloadQueueTableAnnotationComposer(
                  $db: $db,
                  $table: $db.audioDownloadQueue,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$AudioAssetsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AudioAssetsTable,
    AudioAsset,
    $$AudioAssetsTableFilterComposer,
    $$AudioAssetsTableOrderingComposer,
    $$AudioAssetsTableAnnotationComposer,
    $$AudioAssetsTableCreateCompanionBuilder,
    $$AudioAssetsTableUpdateCompanionBuilder,
    (AudioAsset, $$AudioAssetsTableReferences),
    AudioAsset,
    PrefetchHooks Function(
        {bool voiceProfileId, bool audioDownloadQueueRefs})> {
  $$AudioAssetsTableTableManager(_$AppDatabase db, $AudioAssetsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AudioAssetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AudioAssetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AudioAssetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> voiceProfileId = const Value.absent(),
            Value<String?> lexemeId = const Value.absent(),
            Value<String> textHash = const Value.absent(),
            Value<String?> remoteUrl = const Value.absent(),
            Value<String?> localPath = const Value.absent(),
            Value<int> durationMs = const Value.absent(),
            Value<String> format = const Value.absent(),
            Value<bool> verifiedByHuman = const Value.absent(),
            Value<int> updatedAtMs = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AudioAssetsCompanion(
            id: id,
            voiceProfileId: voiceProfileId,
            lexemeId: lexemeId,
            textHash: textHash,
            remoteUrl: remoteUrl,
            localPath: localPath,
            durationMs: durationMs,
            format: format,
            verifiedByHuman: verifiedByHuman,
            updatedAtMs: updatedAtMs,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String voiceProfileId,
            Value<String?> lexemeId = const Value.absent(),
            required String textHash,
            Value<String?> remoteUrl = const Value.absent(),
            Value<String?> localPath = const Value.absent(),
            Value<int> durationMs = const Value.absent(),
            Value<String> format = const Value.absent(),
            Value<bool> verifiedByHuman = const Value.absent(),
            Value<int> updatedAtMs = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AudioAssetsCompanion.insert(
            id: id,
            voiceProfileId: voiceProfileId,
            lexemeId: lexemeId,
            textHash: textHash,
            remoteUrl: remoteUrl,
            localPath: localPath,
            durationMs: durationMs,
            format: format,
            verifiedByHuman: verifiedByHuman,
            updatedAtMs: updatedAtMs,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$AudioAssetsTable, AudioAsset>(table),
                    $$AudioAssetsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {voiceProfileId = false, audioDownloadQueueRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (audioDownloadQueueRefs) db.audioDownloadQueue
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
                if (voiceProfileId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.voiceProfileId,
                    referencedTable:
                        $$AudioAssetsTableReferences._voiceProfileIdTable(db),
                    referencedColumn: $$AudioAssetsTableReferences
                        ._voiceProfileIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (audioDownloadQueueRefs)
                    await $_getPrefetchedDataByColumns<
                            AudioAsset,
                            $AudioAssetsTable,
                            AudioDownloadQueueData,
                            $AudioDownloadQueueTable>(
                        currentTable: table,
                        referencedTable: $$AudioAssetsTableReferences
                            ._audioDownloadQueueRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$AudioAssetsTableReferences(db, table, p0)
                                .audioDownloadQueueRefs,
                        currentColumn: 'id',
                        referencedColumn: 'asset_id',
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$AudioAssetsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AudioAssetsTable,
    AudioAsset,
    $$AudioAssetsTableFilterComposer,
    $$AudioAssetsTableOrderingComposer,
    $$AudioAssetsTableAnnotationComposer,
    $$AudioAssetsTableCreateCompanionBuilder,
    $$AudioAssetsTableUpdateCompanionBuilder,
    (AudioAsset, $$AudioAssetsTableReferences),
    AudioAsset,
    PrefetchHooks Function({bool voiceProfileId, bool audioDownloadQueueRefs})>;
typedef $$AudioDownloadQueueTableCreateCompanionBuilder
    = AudioDownloadQueueCompanion Function({
  required String assetId,
  Value<String?> unitId,
  Value<int> priority,
  Value<String> status,
  Value<int> retryCount,
  Value<String?> lastError,
  Value<int> updatedAtMs,
  Value<int> rowid,
});
typedef $$AudioDownloadQueueTableUpdateCompanionBuilder
    = AudioDownloadQueueCompanion Function({
  Value<String> assetId,
  Value<String?> unitId,
  Value<int> priority,
  Value<String> status,
  Value<int> retryCount,
  Value<String?> lastError,
  Value<int> updatedAtMs,
  Value<int> rowid,
});

final class $$AudioDownloadQueueTableReferences extends BaseReferences<
    _$AppDatabase, $AudioDownloadQueueTable, AudioDownloadQueueData> {
  $$AudioDownloadQueueTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $AudioAssetsTable _assetIdTable(_$AppDatabase db) => db.audioAssets
      .createAlias('audio_download_queue__asset_id__audio_assets__id');

  $$AudioAssetsTableProcessedTableManager get assetId {
    final $_column = $_itemColumn<String>('asset_id')!;

    final manager = $$AudioAssetsTableTableManager($_db, $_db.audioAssets)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_assetIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$AudioDownloadQueueTableFilterComposer
    extends Composer<_$AppDatabase, $AudioDownloadQueueTable> {
  $$AudioDownloadQueueTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get unitId => $composableBuilder(
      column: $table.unitId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get priority => $composableBuilder(
      column: $table.priority, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get retryCount => $composableBuilder(
      column: $table.retryCount, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastError => $composableBuilder(
      column: $table.lastError, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get updatedAtMs => $composableBuilder(
      column: $table.updatedAtMs, builder: (column) => ColumnFilters(column));

  $$AudioAssetsTableFilterComposer get assetId {
    final $$AudioAssetsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.assetId,
        referencedTable: $db.audioAssets,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AudioAssetsTableFilterComposer(
              $db: $db,
              $table: $db.audioAssets,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AudioDownloadQueueTableOrderingComposer
    extends Composer<_$AppDatabase, $AudioDownloadQueueTable> {
  $$AudioDownloadQueueTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get unitId => $composableBuilder(
      column: $table.unitId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get priority => $composableBuilder(
      column: $table.priority, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get retryCount => $composableBuilder(
      column: $table.retryCount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastError => $composableBuilder(
      column: $table.lastError, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get updatedAtMs => $composableBuilder(
      column: $table.updatedAtMs, builder: (column) => ColumnOrderings(column));

  $$AudioAssetsTableOrderingComposer get assetId {
    final $$AudioAssetsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.assetId,
        referencedTable: $db.audioAssets,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AudioAssetsTableOrderingComposer(
              $db: $db,
              $table: $db.audioAssets,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AudioDownloadQueueTableAnnotationComposer
    extends Composer<_$AppDatabase, $AudioDownloadQueueTable> {
  $$AudioDownloadQueueTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get unitId =>
      $composableBuilder(column: $table.unitId, builder: (column) => column);

  GeneratedColumn<int> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get retryCount => $composableBuilder(
      column: $table.retryCount, builder: (column) => column);

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<int> get updatedAtMs => $composableBuilder(
      column: $table.updatedAtMs, builder: (column) => column);

  $$AudioAssetsTableAnnotationComposer get assetId {
    final $$AudioAssetsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.assetId,
        referencedTable: $db.audioAssets,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AudioAssetsTableAnnotationComposer(
              $db: $db,
              $table: $db.audioAssets,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AudioDownloadQueueTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AudioDownloadQueueTable,
    AudioDownloadQueueData,
    $$AudioDownloadQueueTableFilterComposer,
    $$AudioDownloadQueueTableOrderingComposer,
    $$AudioDownloadQueueTableAnnotationComposer,
    $$AudioDownloadQueueTableCreateCompanionBuilder,
    $$AudioDownloadQueueTableUpdateCompanionBuilder,
    (AudioDownloadQueueData, $$AudioDownloadQueueTableReferences),
    AudioDownloadQueueData,
    PrefetchHooks Function({bool assetId})> {
  $$AudioDownloadQueueTableTableManager(
      _$AppDatabase db, $AudioDownloadQueueTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AudioDownloadQueueTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AudioDownloadQueueTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AudioDownloadQueueTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> assetId = const Value.absent(),
            Value<String?> unitId = const Value.absent(),
            Value<int> priority = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<int> retryCount = const Value.absent(),
            Value<String?> lastError = const Value.absent(),
            Value<int> updatedAtMs = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AudioDownloadQueueCompanion(
            assetId: assetId,
            unitId: unitId,
            priority: priority,
            status: status,
            retryCount: retryCount,
            lastError: lastError,
            updatedAtMs: updatedAtMs,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String assetId,
            Value<String?> unitId = const Value.absent(),
            Value<int> priority = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<int> retryCount = const Value.absent(),
            Value<String?> lastError = const Value.absent(),
            Value<int> updatedAtMs = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AudioDownloadQueueCompanion.insert(
            assetId: assetId,
            unitId: unitId,
            priority: priority,
            status: status,
            retryCount: retryCount,
            lastError: lastError,
            updatedAtMs: updatedAtMs,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$AudioDownloadQueueTable,
                        AudioDownloadQueueData>(table),
                    $$AudioDownloadQueueTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({assetId = false}) {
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
                if (assetId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.assetId,
                    referencedTable:
                        $$AudioDownloadQueueTableReferences._assetIdTable(db),
                    referencedColumn: $$AudioDownloadQueueTableReferences
                        ._assetIdTable(db)
                        .id,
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

typedef $$AudioDownloadQueueTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AudioDownloadQueueTable,
    AudioDownloadQueueData,
    $$AudioDownloadQueueTableFilterComposer,
    $$AudioDownloadQueueTableOrderingComposer,
    $$AudioDownloadQueueTableAnnotationComposer,
    $$AudioDownloadQueueTableCreateCompanionBuilder,
    $$AudioDownloadQueueTableUpdateCompanionBuilder,
    (AudioDownloadQueueData, $$AudioDownloadQueueTableReferences),
    AudioDownloadQueueData,
    PrefetchHooks Function({bool assetId})>;
typedef $$UserLexemeCardsTableCreateCompanionBuilder = UserLexemeCardsCompanion
    Function({
  required String id,
  required String userId,
  required String lexemeId,
  required String registerId,
  Value<int> state,
  Value<double> difficulty,
  Value<double> stability,
  Value<double> elapsedDays,
  Value<double> scheduledDays,
  Value<int> reps,
  Value<int> lapses,
  required int dueAtMs,
  Value<int?> lastReviewAtMs,
  Value<int> updatedAtMs,
  Value<String> deviceId,
  Value<int> isSynced,
  Value<int> rowid,
});
typedef $$UserLexemeCardsTableUpdateCompanionBuilder = UserLexemeCardsCompanion
    Function({
  Value<String> id,
  Value<String> userId,
  Value<String> lexemeId,
  Value<String> registerId,
  Value<int> state,
  Value<double> difficulty,
  Value<double> stability,
  Value<double> elapsedDays,
  Value<double> scheduledDays,
  Value<int> reps,
  Value<int> lapses,
  Value<int> dueAtMs,
  Value<int?> lastReviewAtMs,
  Value<int> updatedAtMs,
  Value<String> deviceId,
  Value<int> isSynced,
  Value<int> rowid,
});

final class $$UserLexemeCardsTableReferences extends BaseReferences<
    _$AppDatabase, $UserLexemeCardsTable, UserLexemeCard> {
  $$UserLexemeCardsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $LexemesTable _lexemeIdTable(_$AppDatabase db) =>
      db.lexemes.createAlias('user_lexeme_cards__lexeme_id__lexemes__id');

  $$LexemesTableProcessedTableManager get lexemeId {
    final $_column = $_itemColumn<String>('lexeme_id')!;

    final manager = $$LexemesTableTableManager($_db, $_db.lexemes)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_lexemeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $RegistersTable _registerIdTable(_$AppDatabase db) =>
      db.registers.createAlias('user_lexeme_cards__register_id__registers__id');

  $$RegistersTableProcessedTableManager get registerId {
    final $_column = $_itemColumn<String>('register_id')!;

    final manager = $$RegistersTableTableManager($_db, $_db.registers)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_registerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$LexemeReviewLogsTable, List<LexemeReviewLog>>
      _lexemeReviewLogsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.lexemeReviewLogs,
              aliasName: 'user_lexeme_cards__id__lexeme_review_logs__card_id');

  $$LexemeReviewLogsTableProcessedTableManager get lexemeReviewLogsRefs {
    final manager =
        $$LexemeReviewLogsTableTableManager($_db, $_db.lexemeReviewLogs)
            .filter((f) => f.cardId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_lexemeReviewLogsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$UserLexemeCardsTableFilterComposer
    extends Composer<_$AppDatabase, $UserLexemeCardsTable> {
  $$UserLexemeCardsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get state => $composableBuilder(
      column: $table.state, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get difficulty => $composableBuilder(
      column: $table.difficulty, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get stability => $composableBuilder(
      column: $table.stability, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get elapsedDays => $composableBuilder(
      column: $table.elapsedDays, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get scheduledDays => $composableBuilder(
      column: $table.scheduledDays, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get reps => $composableBuilder(
      column: $table.reps, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get lapses => $composableBuilder(
      column: $table.lapses, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get dueAtMs => $composableBuilder(
      column: $table.dueAtMs, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get lastReviewAtMs => $composableBuilder(
      column: $table.lastReviewAtMs,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get updatedAtMs => $composableBuilder(
      column: $table.updatedAtMs, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get deviceId => $composableBuilder(
      column: $table.deviceId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get isSynced => $composableBuilder(
      column: $table.isSynced, builder: (column) => ColumnFilters(column));

  $$LexemesTableFilterComposer get lexemeId {
    final $$LexemesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.lexemeId,
        referencedTable: $db.lexemes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LexemesTableFilterComposer(
              $db: $db,
              $table: $db.lexemes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$RegistersTableFilterComposer get registerId {
    final $$RegistersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.registerId,
        referencedTable: $db.registers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RegistersTableFilterComposer(
              $db: $db,
              $table: $db.registers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> lexemeReviewLogsRefs(
      Expression<bool> Function($$LexemeReviewLogsTableFilterComposer f) f) {
    final $$LexemeReviewLogsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.lexemeReviewLogs,
        getReferencedColumn: (t) => t.cardId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LexemeReviewLogsTableFilterComposer(
              $db: $db,
              $table: $db.lexemeReviewLogs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$UserLexemeCardsTableOrderingComposer
    extends Composer<_$AppDatabase, $UserLexemeCardsTable> {
  $$UserLexemeCardsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get state => $composableBuilder(
      column: $table.state, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get difficulty => $composableBuilder(
      column: $table.difficulty, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get stability => $composableBuilder(
      column: $table.stability, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get elapsedDays => $composableBuilder(
      column: $table.elapsedDays, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get scheduledDays => $composableBuilder(
      column: $table.scheduledDays,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get reps => $composableBuilder(
      column: $table.reps, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get lapses => $composableBuilder(
      column: $table.lapses, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get dueAtMs => $composableBuilder(
      column: $table.dueAtMs, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get lastReviewAtMs => $composableBuilder(
      column: $table.lastReviewAtMs,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get updatedAtMs => $composableBuilder(
      column: $table.updatedAtMs, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get deviceId => $composableBuilder(
      column: $table.deviceId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get isSynced => $composableBuilder(
      column: $table.isSynced, builder: (column) => ColumnOrderings(column));

  $$LexemesTableOrderingComposer get lexemeId {
    final $$LexemesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.lexemeId,
        referencedTable: $db.lexemes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LexemesTableOrderingComposer(
              $db: $db,
              $table: $db.lexemes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$RegistersTableOrderingComposer get registerId {
    final $$RegistersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.registerId,
        referencedTable: $db.registers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RegistersTableOrderingComposer(
              $db: $db,
              $table: $db.registers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$UserLexemeCardsTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserLexemeCardsTable> {
  $$UserLexemeCardsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<int> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<double> get difficulty => $composableBuilder(
      column: $table.difficulty, builder: (column) => column);

  GeneratedColumn<double> get stability =>
      $composableBuilder(column: $table.stability, builder: (column) => column);

  GeneratedColumn<double> get elapsedDays => $composableBuilder(
      column: $table.elapsedDays, builder: (column) => column);

  GeneratedColumn<double> get scheduledDays => $composableBuilder(
      column: $table.scheduledDays, builder: (column) => column);

  GeneratedColumn<int> get reps =>
      $composableBuilder(column: $table.reps, builder: (column) => column);

  GeneratedColumn<int> get lapses =>
      $composableBuilder(column: $table.lapses, builder: (column) => column);

  GeneratedColumn<int> get dueAtMs =>
      $composableBuilder(column: $table.dueAtMs, builder: (column) => column);

  GeneratedColumn<int> get lastReviewAtMs => $composableBuilder(
      column: $table.lastReviewAtMs, builder: (column) => column);

  GeneratedColumn<int> get updatedAtMs => $composableBuilder(
      column: $table.updatedAtMs, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<int> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);

  $$LexemesTableAnnotationComposer get lexemeId {
    final $$LexemesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.lexemeId,
        referencedTable: $db.lexemes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LexemesTableAnnotationComposer(
              $db: $db,
              $table: $db.lexemes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$RegistersTableAnnotationComposer get registerId {
    final $$RegistersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.registerId,
        referencedTable: $db.registers,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RegistersTableAnnotationComposer(
              $db: $db,
              $table: $db.registers,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> lexemeReviewLogsRefs<T extends Object>(
      Expression<T> Function($$LexemeReviewLogsTableAnnotationComposer a) f) {
    final $$LexemeReviewLogsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.lexemeReviewLogs,
        getReferencedColumn: (t) => t.cardId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LexemeReviewLogsTableAnnotationComposer(
              $db: $db,
              $table: $db.lexemeReviewLogs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$UserLexemeCardsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $UserLexemeCardsTable,
    UserLexemeCard,
    $$UserLexemeCardsTableFilterComposer,
    $$UserLexemeCardsTableOrderingComposer,
    $$UserLexemeCardsTableAnnotationComposer,
    $$UserLexemeCardsTableCreateCompanionBuilder,
    $$UserLexemeCardsTableUpdateCompanionBuilder,
    (UserLexemeCard, $$UserLexemeCardsTableReferences),
    UserLexemeCard,
    PrefetchHooks Function(
        {bool lexemeId, bool registerId, bool lexemeReviewLogsRefs})> {
  $$UserLexemeCardsTableTableManager(
      _$AppDatabase db, $UserLexemeCardsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserLexemeCardsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserLexemeCardsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserLexemeCardsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> userId = const Value.absent(),
            Value<String> lexemeId = const Value.absent(),
            Value<String> registerId = const Value.absent(),
            Value<int> state = const Value.absent(),
            Value<double> difficulty = const Value.absent(),
            Value<double> stability = const Value.absent(),
            Value<double> elapsedDays = const Value.absent(),
            Value<double> scheduledDays = const Value.absent(),
            Value<int> reps = const Value.absent(),
            Value<int> lapses = const Value.absent(),
            Value<int> dueAtMs = const Value.absent(),
            Value<int?> lastReviewAtMs = const Value.absent(),
            Value<int> updatedAtMs = const Value.absent(),
            Value<String> deviceId = const Value.absent(),
            Value<int> isSynced = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              UserLexemeCardsCompanion(
            id: id,
            userId: userId,
            lexemeId: lexemeId,
            registerId: registerId,
            state: state,
            difficulty: difficulty,
            stability: stability,
            elapsedDays: elapsedDays,
            scheduledDays: scheduledDays,
            reps: reps,
            lapses: lapses,
            dueAtMs: dueAtMs,
            lastReviewAtMs: lastReviewAtMs,
            updatedAtMs: updatedAtMs,
            deviceId: deviceId,
            isSynced: isSynced,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String userId,
            required String lexemeId,
            required String registerId,
            Value<int> state = const Value.absent(),
            Value<double> difficulty = const Value.absent(),
            Value<double> stability = const Value.absent(),
            Value<double> elapsedDays = const Value.absent(),
            Value<double> scheduledDays = const Value.absent(),
            Value<int> reps = const Value.absent(),
            Value<int> lapses = const Value.absent(),
            required int dueAtMs,
            Value<int?> lastReviewAtMs = const Value.absent(),
            Value<int> updatedAtMs = const Value.absent(),
            Value<String> deviceId = const Value.absent(),
            Value<int> isSynced = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              UserLexemeCardsCompanion.insert(
            id: id,
            userId: userId,
            lexemeId: lexemeId,
            registerId: registerId,
            state: state,
            difficulty: difficulty,
            stability: stability,
            elapsedDays: elapsedDays,
            scheduledDays: scheduledDays,
            reps: reps,
            lapses: lapses,
            dueAtMs: dueAtMs,
            lastReviewAtMs: lastReviewAtMs,
            updatedAtMs: updatedAtMs,
            deviceId: deviceId,
            isSynced: isSynced,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$UserLexemeCardsTable, UserLexemeCard>(table),
                    $$UserLexemeCardsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {lexemeId = false,
              registerId = false,
              lexemeReviewLogsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (lexemeReviewLogsRefs) db.lexemeReviewLogs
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
                if (lexemeId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.lexemeId,
                    referencedTable:
                        $$UserLexemeCardsTableReferences._lexemeIdTable(db),
                    referencedColumn:
                        $$UserLexemeCardsTableReferences._lexemeIdTable(db).id,
                  ) as T;
                }
                if (registerId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.registerId,
                    referencedTable:
                        $$UserLexemeCardsTableReferences._registerIdTable(db),
                    referencedColumn: $$UserLexemeCardsTableReferences
                        ._registerIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (lexemeReviewLogsRefs)
                    await $_getPrefetchedDataByColumns<
                            UserLexemeCard,
                            $UserLexemeCardsTable,
                            LexemeReviewLog,
                            $LexemeReviewLogsTable>(
                        currentTable: table,
                        referencedTable: $$UserLexemeCardsTableReferences
                            ._lexemeReviewLogsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$UserLexemeCardsTableReferences(db, table, p0)
                                .lexemeReviewLogsRefs,
                        currentColumn: 'id',
                        referencedColumn: 'card_id',
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$UserLexemeCardsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $UserLexemeCardsTable,
    UserLexemeCard,
    $$UserLexemeCardsTableFilterComposer,
    $$UserLexemeCardsTableOrderingComposer,
    $$UserLexemeCardsTableAnnotationComposer,
    $$UserLexemeCardsTableCreateCompanionBuilder,
    $$UserLexemeCardsTableUpdateCompanionBuilder,
    (UserLexemeCard, $$UserLexemeCardsTableReferences),
    UserLexemeCard,
    PrefetchHooks Function(
        {bool lexemeId, bool registerId, bool lexemeReviewLogsRefs})>;
typedef $$LexemeReviewLogsTableCreateCompanionBuilder
    = LexemeReviewLogsCompanion Function({
  required String id,
  required String userId,
  required String cardId,
  required int rating,
  required double scheduledDays,
  required double elapsedDays,
  Value<int> durationMs,
  required int reviewedAtMs,
  Value<String> deviceId,
  Value<int> isSynced,
  Value<int> rowid,
});
typedef $$LexemeReviewLogsTableUpdateCompanionBuilder
    = LexemeReviewLogsCompanion Function({
  Value<String> id,
  Value<String> userId,
  Value<String> cardId,
  Value<int> rating,
  Value<double> scheduledDays,
  Value<double> elapsedDays,
  Value<int> durationMs,
  Value<int> reviewedAtMs,
  Value<String> deviceId,
  Value<int> isSynced,
  Value<int> rowid,
});

final class $$LexemeReviewLogsTableReferences extends BaseReferences<
    _$AppDatabase, $LexemeReviewLogsTable, LexemeReviewLog> {
  $$LexemeReviewLogsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $UserLexemeCardsTable _cardIdTable(_$AppDatabase db) =>
      db.userLexemeCards
          .createAlias('lexeme_review_logs__card_id__user_lexeme_cards__id');

  $$UserLexemeCardsTableProcessedTableManager get cardId {
    final $_column = $_itemColumn<String>('card_id')!;

    final manager =
        $$UserLexemeCardsTableTableManager($_db, $_db.userLexemeCards)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cardIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$LexemeReviewLogsTableFilterComposer
    extends Composer<_$AppDatabase, $LexemeReviewLogsTable> {
  $$LexemeReviewLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get rating => $composableBuilder(
      column: $table.rating, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get scheduledDays => $composableBuilder(
      column: $table.scheduledDays, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get elapsedDays => $composableBuilder(
      column: $table.elapsedDays, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get durationMs => $composableBuilder(
      column: $table.durationMs, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get reviewedAtMs => $composableBuilder(
      column: $table.reviewedAtMs, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get deviceId => $composableBuilder(
      column: $table.deviceId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get isSynced => $composableBuilder(
      column: $table.isSynced, builder: (column) => ColumnFilters(column));

  $$UserLexemeCardsTableFilterComposer get cardId {
    final $$UserLexemeCardsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.cardId,
        referencedTable: $db.userLexemeCards,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserLexemeCardsTableFilterComposer(
              $db: $db,
              $table: $db.userLexemeCards,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$LexemeReviewLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $LexemeReviewLogsTable> {
  $$LexemeReviewLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get rating => $composableBuilder(
      column: $table.rating, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get scheduledDays => $composableBuilder(
      column: $table.scheduledDays,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get elapsedDays => $composableBuilder(
      column: $table.elapsedDays, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get durationMs => $composableBuilder(
      column: $table.durationMs, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get reviewedAtMs => $composableBuilder(
      column: $table.reviewedAtMs,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get deviceId => $composableBuilder(
      column: $table.deviceId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get isSynced => $composableBuilder(
      column: $table.isSynced, builder: (column) => ColumnOrderings(column));

  $$UserLexemeCardsTableOrderingComposer get cardId {
    final $$UserLexemeCardsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.cardId,
        referencedTable: $db.userLexemeCards,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserLexemeCardsTableOrderingComposer(
              $db: $db,
              $table: $db.userLexemeCards,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$LexemeReviewLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LexemeReviewLogsTable> {
  $$LexemeReviewLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<int> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);

  GeneratedColumn<double> get scheduledDays => $composableBuilder(
      column: $table.scheduledDays, builder: (column) => column);

  GeneratedColumn<double> get elapsedDays => $composableBuilder(
      column: $table.elapsedDays, builder: (column) => column);

  GeneratedColumn<int> get durationMs => $composableBuilder(
      column: $table.durationMs, builder: (column) => column);

  GeneratedColumn<int> get reviewedAtMs => $composableBuilder(
      column: $table.reviewedAtMs, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<int> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);

  $$UserLexemeCardsTableAnnotationComposer get cardId {
    final $$UserLexemeCardsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.cardId,
        referencedTable: $db.userLexemeCards,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserLexemeCardsTableAnnotationComposer(
              $db: $db,
              $table: $db.userLexemeCards,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$LexemeReviewLogsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LexemeReviewLogsTable,
    LexemeReviewLog,
    $$LexemeReviewLogsTableFilterComposer,
    $$LexemeReviewLogsTableOrderingComposer,
    $$LexemeReviewLogsTableAnnotationComposer,
    $$LexemeReviewLogsTableCreateCompanionBuilder,
    $$LexemeReviewLogsTableUpdateCompanionBuilder,
    (LexemeReviewLog, $$LexemeReviewLogsTableReferences),
    LexemeReviewLog,
    PrefetchHooks Function({bool cardId})> {
  $$LexemeReviewLogsTableTableManager(
      _$AppDatabase db, $LexemeReviewLogsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LexemeReviewLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LexemeReviewLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LexemeReviewLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> userId = const Value.absent(),
            Value<String> cardId = const Value.absent(),
            Value<int> rating = const Value.absent(),
            Value<double> scheduledDays = const Value.absent(),
            Value<double> elapsedDays = const Value.absent(),
            Value<int> durationMs = const Value.absent(),
            Value<int> reviewedAtMs = const Value.absent(),
            Value<String> deviceId = const Value.absent(),
            Value<int> isSynced = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LexemeReviewLogsCompanion(
            id: id,
            userId: userId,
            cardId: cardId,
            rating: rating,
            scheduledDays: scheduledDays,
            elapsedDays: elapsedDays,
            durationMs: durationMs,
            reviewedAtMs: reviewedAtMs,
            deviceId: deviceId,
            isSynced: isSynced,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String userId,
            required String cardId,
            required int rating,
            required double scheduledDays,
            required double elapsedDays,
            Value<int> durationMs = const Value.absent(),
            required int reviewedAtMs,
            Value<String> deviceId = const Value.absent(),
            Value<int> isSynced = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LexemeReviewLogsCompanion.insert(
            id: id,
            userId: userId,
            cardId: cardId,
            rating: rating,
            scheduledDays: scheduledDays,
            elapsedDays: elapsedDays,
            durationMs: durationMs,
            reviewedAtMs: reviewedAtMs,
            deviceId: deviceId,
            isSynced: isSynced,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$LexemeReviewLogsTable, LexemeReviewLog>(table),
                    $$LexemeReviewLogsTableReferences(db, table, e)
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
                        $$LexemeReviewLogsTableReferences._cardIdTable(db),
                    referencedColumn:
                        $$LexemeReviewLogsTableReferences._cardIdTable(db).id,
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

typedef $$LexemeReviewLogsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LexemeReviewLogsTable,
    LexemeReviewLog,
    $$LexemeReviewLogsTableFilterComposer,
    $$LexemeReviewLogsTableOrderingComposer,
    $$LexemeReviewLogsTableAnnotationComposer,
    $$LexemeReviewLogsTableCreateCompanionBuilder,
    $$LexemeReviewLogsTableUpdateCompanionBuilder,
    (LexemeReviewLog, $$LexemeReviewLogsTableReferences),
    LexemeReviewLog,
    PrefetchHooks Function({bool cardId})>;
typedef $$UserXpLedgerTableCreateCompanionBuilder = UserXpLedgerCompanion
    Function({
  required String id,
  required String userId,
  required String sourceType,
  required String sourceId,
  required int xpAmount,
  required int earnedAtMs,
  required String deviceId,
  Value<int> isSynced,
  Value<int> rowid,
});
typedef $$UserXpLedgerTableUpdateCompanionBuilder = UserXpLedgerCompanion
    Function({
  Value<String> id,
  Value<String> userId,
  Value<String> sourceType,
  Value<String> sourceId,
  Value<int> xpAmount,
  Value<int> earnedAtMs,
  Value<String> deviceId,
  Value<int> isSynced,
  Value<int> rowid,
});

class $$UserXpLedgerTableFilterComposer
    extends Composer<_$AppDatabase, $UserXpLedgerTable> {
  $$UserXpLedgerTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sourceType => $composableBuilder(
      column: $table.sourceType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sourceId => $composableBuilder(
      column: $table.sourceId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get xpAmount => $composableBuilder(
      column: $table.xpAmount, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get earnedAtMs => $composableBuilder(
      column: $table.earnedAtMs, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get deviceId => $composableBuilder(
      column: $table.deviceId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get isSynced => $composableBuilder(
      column: $table.isSynced, builder: (column) => ColumnFilters(column));
}

class $$UserXpLedgerTableOrderingComposer
    extends Composer<_$AppDatabase, $UserXpLedgerTable> {
  $$UserXpLedgerTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sourceType => $composableBuilder(
      column: $table.sourceType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sourceId => $composableBuilder(
      column: $table.sourceId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get xpAmount => $composableBuilder(
      column: $table.xpAmount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get earnedAtMs => $composableBuilder(
      column: $table.earnedAtMs, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get deviceId => $composableBuilder(
      column: $table.deviceId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get isSynced => $composableBuilder(
      column: $table.isSynced, builder: (column) => ColumnOrderings(column));
}

class $$UserXpLedgerTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserXpLedgerTable> {
  $$UserXpLedgerTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get sourceType => $composableBuilder(
      column: $table.sourceType, builder: (column) => column);

  GeneratedColumn<String> get sourceId =>
      $composableBuilder(column: $table.sourceId, builder: (column) => column);

  GeneratedColumn<int> get xpAmount =>
      $composableBuilder(column: $table.xpAmount, builder: (column) => column);

  GeneratedColumn<int> get earnedAtMs => $composableBuilder(
      column: $table.earnedAtMs, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<int> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);
}

class $$UserXpLedgerTableTableManager extends RootTableManager<
    _$AppDatabase,
    $UserXpLedgerTable,
    UserXpLedgerData,
    $$UserXpLedgerTableFilterComposer,
    $$UserXpLedgerTableOrderingComposer,
    $$UserXpLedgerTableAnnotationComposer,
    $$UserXpLedgerTableCreateCompanionBuilder,
    $$UserXpLedgerTableUpdateCompanionBuilder,
    (
      UserXpLedgerData,
      BaseReferences<_$AppDatabase, $UserXpLedgerTable, UserXpLedgerData>
    ),
    UserXpLedgerData,
    PrefetchHooks Function()> {
  $$UserXpLedgerTableTableManager(_$AppDatabase db, $UserXpLedgerTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserXpLedgerTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserXpLedgerTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserXpLedgerTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> userId = const Value.absent(),
            Value<String> sourceType = const Value.absent(),
            Value<String> sourceId = const Value.absent(),
            Value<int> xpAmount = const Value.absent(),
            Value<int> earnedAtMs = const Value.absent(),
            Value<String> deviceId = const Value.absent(),
            Value<int> isSynced = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              UserXpLedgerCompanion(
            id: id,
            userId: userId,
            sourceType: sourceType,
            sourceId: sourceId,
            xpAmount: xpAmount,
            earnedAtMs: earnedAtMs,
            deviceId: deviceId,
            isSynced: isSynced,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String userId,
            required String sourceType,
            required String sourceId,
            required int xpAmount,
            required int earnedAtMs,
            required String deviceId,
            Value<int> isSynced = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              UserXpLedgerCompanion.insert(
            id: id,
            userId: userId,
            sourceType: sourceType,
            sourceId: sourceId,
            xpAmount: xpAmount,
            earnedAtMs: earnedAtMs,
            deviceId: deviceId,
            isSynced: isSynced,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$UserXpLedgerTable, UserXpLedgerData>(table),
                    BaseReferences<_$AppDatabase, $UserXpLedgerTable,
                        UserXpLedgerData>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$UserXpLedgerTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $UserXpLedgerTable,
    UserXpLedgerData,
    $$UserXpLedgerTableFilterComposer,
    $$UserXpLedgerTableOrderingComposer,
    $$UserXpLedgerTableAnnotationComposer,
    $$UserXpLedgerTableCreateCompanionBuilder,
    $$UserXpLedgerTableUpdateCompanionBuilder,
    (
      UserXpLedgerData,
      BaseReferences<_$AppDatabase, $UserXpLedgerTable, UserXpLedgerData>
    ),
    UserXpLedgerData,
    PrefetchHooks Function()>;
typedef $$UserQuestsTableCreateCompanionBuilder = UserQuestsCompanion Function({
  required String id,
  required String userId,
  required String questId,
  required String title,
  Value<String> badge,
  Value<int> progress,
  required int target,
  Value<int> xpReward,
  Value<String> status,
  Value<int> expiresAtMs,
  Value<int> updatedAtMs,
  required String deviceId,
  Value<int> isSynced,
  Value<int> rowid,
});
typedef $$UserQuestsTableUpdateCompanionBuilder = UserQuestsCompanion Function({
  Value<String> id,
  Value<String> userId,
  Value<String> questId,
  Value<String> title,
  Value<String> badge,
  Value<int> progress,
  Value<int> target,
  Value<int> xpReward,
  Value<String> status,
  Value<int> expiresAtMs,
  Value<int> updatedAtMs,
  Value<String> deviceId,
  Value<int> isSynced,
  Value<int> rowid,
});

class $$UserQuestsTableFilterComposer
    extends Composer<_$AppDatabase, $UserQuestsTable> {
  $$UserQuestsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get questId => $composableBuilder(
      column: $table.questId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get badge => $composableBuilder(
      column: $table.badge, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get progress => $composableBuilder(
      column: $table.progress, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get target => $composableBuilder(
      column: $table.target, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get xpReward => $composableBuilder(
      column: $table.xpReward, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get expiresAtMs => $composableBuilder(
      column: $table.expiresAtMs, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get updatedAtMs => $composableBuilder(
      column: $table.updatedAtMs, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get deviceId => $composableBuilder(
      column: $table.deviceId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get isSynced => $composableBuilder(
      column: $table.isSynced, builder: (column) => ColumnFilters(column));
}

class $$UserQuestsTableOrderingComposer
    extends Composer<_$AppDatabase, $UserQuestsTable> {
  $$UserQuestsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get questId => $composableBuilder(
      column: $table.questId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get badge => $composableBuilder(
      column: $table.badge, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get progress => $composableBuilder(
      column: $table.progress, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get target => $composableBuilder(
      column: $table.target, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get xpReward => $composableBuilder(
      column: $table.xpReward, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get expiresAtMs => $composableBuilder(
      column: $table.expiresAtMs, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get updatedAtMs => $composableBuilder(
      column: $table.updatedAtMs, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get deviceId => $composableBuilder(
      column: $table.deviceId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get isSynced => $composableBuilder(
      column: $table.isSynced, builder: (column) => ColumnOrderings(column));
}

class $$UserQuestsTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserQuestsTable> {
  $$UserQuestsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get questId =>
      $composableBuilder(column: $table.questId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get badge =>
      $composableBuilder(column: $table.badge, builder: (column) => column);

  GeneratedColumn<int> get progress =>
      $composableBuilder(column: $table.progress, builder: (column) => column);

  GeneratedColumn<int> get target =>
      $composableBuilder(column: $table.target, builder: (column) => column);

  GeneratedColumn<int> get xpReward =>
      $composableBuilder(column: $table.xpReward, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get expiresAtMs => $composableBuilder(
      column: $table.expiresAtMs, builder: (column) => column);

  GeneratedColumn<int> get updatedAtMs => $composableBuilder(
      column: $table.updatedAtMs, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<int> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);
}

class $$UserQuestsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $UserQuestsTable,
    UserQuest,
    $$UserQuestsTableFilterComposer,
    $$UserQuestsTableOrderingComposer,
    $$UserQuestsTableAnnotationComposer,
    $$UserQuestsTableCreateCompanionBuilder,
    $$UserQuestsTableUpdateCompanionBuilder,
    (UserQuest, BaseReferences<_$AppDatabase, $UserQuestsTable, UserQuest>),
    UserQuest,
    PrefetchHooks Function()> {
  $$UserQuestsTableTableManager(_$AppDatabase db, $UserQuestsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserQuestsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserQuestsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserQuestsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> userId = const Value.absent(),
            Value<String> questId = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String> badge = const Value.absent(),
            Value<int> progress = const Value.absent(),
            Value<int> target = const Value.absent(),
            Value<int> xpReward = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<int> expiresAtMs = const Value.absent(),
            Value<int> updatedAtMs = const Value.absent(),
            Value<String> deviceId = const Value.absent(),
            Value<int> isSynced = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              UserQuestsCompanion(
            id: id,
            userId: userId,
            questId: questId,
            title: title,
            badge: badge,
            progress: progress,
            target: target,
            xpReward: xpReward,
            status: status,
            expiresAtMs: expiresAtMs,
            updatedAtMs: updatedAtMs,
            deviceId: deviceId,
            isSynced: isSynced,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String userId,
            required String questId,
            required String title,
            Value<String> badge = const Value.absent(),
            Value<int> progress = const Value.absent(),
            required int target,
            Value<int> xpReward = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<int> expiresAtMs = const Value.absent(),
            Value<int> updatedAtMs = const Value.absent(),
            required String deviceId,
            Value<int> isSynced = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              UserQuestsCompanion.insert(
            id: id,
            userId: userId,
            questId: questId,
            title: title,
            badge: badge,
            progress: progress,
            target: target,
            xpReward: xpReward,
            status: status,
            expiresAtMs: expiresAtMs,
            updatedAtMs: updatedAtMs,
            deviceId: deviceId,
            isSynced: isSynced,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$UserQuestsTable, UserQuest>(table),
                    BaseReferences<_$AppDatabase, $UserQuestsTable, UserQuest>(
                        db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$UserQuestsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $UserQuestsTable,
    UserQuest,
    $$UserQuestsTableFilterComposer,
    $$UserQuestsTableOrderingComposer,
    $$UserQuestsTableAnnotationComposer,
    $$UserQuestsTableCreateCompanionBuilder,
    $$UserQuestsTableUpdateCompanionBuilder,
    (UserQuest, BaseReferences<_$AppDatabase, $UserQuestsTable, UserQuest>),
    UserQuest,
    PrefetchHooks Function()>;
typedef $$UserSyncStateTableCreateCompanionBuilder = UserSyncStateCompanion
    Function({
  required String userId,
  required String deviceId,
  Value<int> lastPulledAtMs,
  Value<int> lastPushedAtMs,
  Value<String?> cursor,
  Value<int> rowid,
});
typedef $$UserSyncStateTableUpdateCompanionBuilder = UserSyncStateCompanion
    Function({
  Value<String> userId,
  Value<String> deviceId,
  Value<int> lastPulledAtMs,
  Value<int> lastPushedAtMs,
  Value<String?> cursor,
  Value<int> rowid,
});

class $$UserSyncStateTableFilterComposer
    extends Composer<_$AppDatabase, $UserSyncStateTable> {
  $$UserSyncStateTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get deviceId => $composableBuilder(
      column: $table.deviceId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get lastPulledAtMs => $composableBuilder(
      column: $table.lastPulledAtMs,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get lastPushedAtMs => $composableBuilder(
      column: $table.lastPushedAtMs,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cursor => $composableBuilder(
      column: $table.cursor, builder: (column) => ColumnFilters(column));
}

class $$UserSyncStateTableOrderingComposer
    extends Composer<_$AppDatabase, $UserSyncStateTable> {
  $$UserSyncStateTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get deviceId => $composableBuilder(
      column: $table.deviceId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get lastPulledAtMs => $composableBuilder(
      column: $table.lastPulledAtMs,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get lastPushedAtMs => $composableBuilder(
      column: $table.lastPushedAtMs,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cursor => $composableBuilder(
      column: $table.cursor, builder: (column) => ColumnOrderings(column));
}

class $$UserSyncStateTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserSyncStateTable> {
  $$UserSyncStateTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<int> get lastPulledAtMs => $composableBuilder(
      column: $table.lastPulledAtMs, builder: (column) => column);

  GeneratedColumn<int> get lastPushedAtMs => $composableBuilder(
      column: $table.lastPushedAtMs, builder: (column) => column);

  GeneratedColumn<String> get cursor =>
      $composableBuilder(column: $table.cursor, builder: (column) => column);
}

class $$UserSyncStateTableTableManager extends RootTableManager<
    _$AppDatabase,
    $UserSyncStateTable,
    UserSyncStateData,
    $$UserSyncStateTableFilterComposer,
    $$UserSyncStateTableOrderingComposer,
    $$UserSyncStateTableAnnotationComposer,
    $$UserSyncStateTableCreateCompanionBuilder,
    $$UserSyncStateTableUpdateCompanionBuilder,
    (
      UserSyncStateData,
      BaseReferences<_$AppDatabase, $UserSyncStateTable, UserSyncStateData>
    ),
    UserSyncStateData,
    PrefetchHooks Function()> {
  $$UserSyncStateTableTableManager(_$AppDatabase db, $UserSyncStateTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserSyncStateTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserSyncStateTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserSyncStateTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> userId = const Value.absent(),
            Value<String> deviceId = const Value.absent(),
            Value<int> lastPulledAtMs = const Value.absent(),
            Value<int> lastPushedAtMs = const Value.absent(),
            Value<String?> cursor = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              UserSyncStateCompanion(
            userId: userId,
            deviceId: deviceId,
            lastPulledAtMs: lastPulledAtMs,
            lastPushedAtMs: lastPushedAtMs,
            cursor: cursor,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String userId,
            required String deviceId,
            Value<int> lastPulledAtMs = const Value.absent(),
            Value<int> lastPushedAtMs = const Value.absent(),
            Value<String?> cursor = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              UserSyncStateCompanion.insert(
            userId: userId,
            deviceId: deviceId,
            lastPulledAtMs: lastPulledAtMs,
            lastPushedAtMs: lastPushedAtMs,
            cursor: cursor,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$UserSyncStateTable, UserSyncStateData>(table),
                    BaseReferences<_$AppDatabase, $UserSyncStateTable,
                        UserSyncStateData>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$UserSyncStateTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $UserSyncStateTable,
    UserSyncStateData,
    $$UserSyncStateTableFilterComposer,
    $$UserSyncStateTableOrderingComposer,
    $$UserSyncStateTableAnnotationComposer,
    $$UserSyncStateTableCreateCompanionBuilder,
    $$UserSyncStateTableUpdateCompanionBuilder,
    (
      UserSyncStateData,
      BaseReferences<_$AppDatabase, $UserSyncStateTable, UserSyncStateData>
    ),
    UserSyncStateData,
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
  $$LanguagesTableTableManager get languages =>
      $$LanguagesTableTableManager(_db, _db.languages);
  $$RegistersTableTableManager get registers =>
      $$RegistersTableTableManager(_db, _db.registers);
  $$ConceptsTableTableManager get concepts =>
      $$ConceptsTableTableManager(_db, _db.concepts);
  $$LexemesTableTableManager get lexemes =>
      $$LexemesTableTableManager(_db, _db.lexemes);
  $$GrammarExplanationsTableTableManager get grammarExplanations =>
      $$GrammarExplanationsTableTableManager(_db, _db.grammarExplanations);
  $$CoursesTableTableManager get courses =>
      $$CoursesTableTableManager(_db, _db.courses);
  $$UnitsTableTableManager get units =>
      $$UnitsTableTableManager(_db, _db.units);
  $$LessonsTableTableManager get lessons =>
      $$LessonsTableTableManager(_db, _db.lessons);
  $$LessonStepsTableTableManager get lessonSteps =>
      $$LessonStepsTableTableManager(_db, _db.lessonSteps);
  $$VoiceProfilesTableTableManager get voiceProfiles =>
      $$VoiceProfilesTableTableManager(_db, _db.voiceProfiles);
  $$AudioAssetsTableTableManager get audioAssets =>
      $$AudioAssetsTableTableManager(_db, _db.audioAssets);
  $$AudioDownloadQueueTableTableManager get audioDownloadQueue =>
      $$AudioDownloadQueueTableTableManager(_db, _db.audioDownloadQueue);
  $$UserLexemeCardsTableTableManager get userLexemeCards =>
      $$UserLexemeCardsTableTableManager(_db, _db.userLexemeCards);
  $$LexemeReviewLogsTableTableManager get lexemeReviewLogs =>
      $$LexemeReviewLogsTableTableManager(_db, _db.lexemeReviewLogs);
  $$UserXpLedgerTableTableManager get userXpLedger =>
      $$UserXpLedgerTableTableManager(_db, _db.userXpLedger);
  $$UserQuestsTableTableManager get userQuests =>
      $$UserQuestsTableTableManager(_db, _db.userQuests);
  $$UserSyncStateTableTableManager get userSyncState =>
      $$UserSyncStateTableTableManager(_db, _db.userSyncState);
}
