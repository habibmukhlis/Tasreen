import 'dart:convert';

/// Supported language codes and script metadata.
class LanguageRecord {
  final String code;
  final String nameNative;
  final String direction;
  final String script;
  final bool isBridgeSupported;

  const LanguageRecord({
    required this.code,
    required this.nameNative,
    this.direction = 'rtl',
    this.script = 'Arab',
    this.isBridgeSupported = true,
  });

  bool get isRtl => direction.toLowerCase() == 'rtl';

  factory LanguageRecord.fromJson(Map<String, dynamic> json) => LanguageRecord(
        code: json['code'] as String,
        nameNative: json['name_native'] as String,
        direction: (json['direction'] as String?) ?? 'rtl',
        script: (json['script'] as String?) ?? 'Arab',
        isBridgeSupported: (json['is_bridge_supported'] as bool?) ?? true,
      );

  Map<String, dynamic> toJson() => {
        'code': code,
        'name_native': nameNative,
        'direction': direction,
        'script': script,
        'is_bridge_supported': isBridgeSupported,
      };
}

/// Linguistic register isolating classical/Quranic varieties from daily speech.
class RegisterRecord {
  final String id;
  final String languageCode;
  final String slug;
  final String label;
  final bool isDailySpoken;
  final int sortOrder;

  const RegisterRecord({
    required this.id,
    required this.languageCode,
    required this.slug,
    required this.label,
    this.isDailySpoken = false,
    this.sortOrder = 0,
  });

  factory RegisterRecord.fromJson(Map<String, dynamic> json) => RegisterRecord(
        id: json['id'] as String,
        languageCode: json['language_code'] as String,
        slug: json['slug'] as String,
        label: json['label'] as String,
        isDailySpoken: (json['is_daily_spoken'] as bool?) ?? false,
        sortOrder: (json['sort_order'] as int?) ?? 0,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'language_code': languageCode,
        'slug': slug,
        'label': label,
        'is_daily_spoken': isDailySpoken,
        'sort_order': sortOrder,
      };
}

/// Language-agnostic semantic anchor shared across dialects and bridges.
class ConceptRecord {
  final String id;
  final String canonicalMeaning;
  final String domain;
  final String cefrLevel;

  const ConceptRecord({
    required this.id,
    required this.canonicalMeaning,
    required this.domain,
    this.cefrLevel = 'A1',
  });

  factory ConceptRecord.fromJson(Map<String, dynamic> json) => ConceptRecord(
        id: json['id'] as String,
        canonicalMeaning: json['canonical_meaning'] as String,
        domain: json['domain'] as String,
        cefrLevel: (json['cefr_level'] as String?) ?? 'A1',
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'canonical_meaning': canonicalMeaning,
        'domain': domain,
        'cefr_level': cefrLevel,
      };
}

/// Register-scoped lexical form linked to a concept and optional Arabic morphology.
class LexemeRecord {
  final String id;
  final String conceptId;
  final String registerId;
  final String writtenForm;
  final String vocalizedForm;
  final String transliteration;
  final Map<String, String> bridgeGlosses;
  final String? rootId;
  final String? waznId;
  final String? audioAssetId;

  const LexemeRecord({
    required this.id,
    required this.conceptId,
    required this.registerId,
    required this.writtenForm,
    required this.vocalizedForm,
    required this.transliteration,
    required this.bridgeGlosses,
    this.rootId,
    this.waznId,
    this.audioAssetId,
  });

  String glossFor(String bridgeCode, {String fallback = 'en'}) {
    return bridgeGlosses[bridgeCode] ??
        bridgeGlosses[fallback] ??
        (bridgeGlosses.values.isNotEmpty ? bridgeGlosses.values.first : '');
  }

  factory LexemeRecord.fromJson(Map<String, dynamic> json) {
    final rawGlosses = json['bridge_glosses'] ??
        (json['bridge_gloss_json'] is String
            ? jsonDecode(json['bridge_gloss_json'] as String)
            : <String, dynamic>{});
    final glossMap = <String, String>{};
    if (rawGlosses is Map) {
      rawGlosses.forEach((k, v) {
        if (k is String && v != null) glossMap[k] = v.toString();
      });
    }
    return LexemeRecord(
      id: json['id'] as String,
      conceptId: json['concept_id'] as String,
      registerId: json['register_id'] as String,
      writtenForm: json['written_form'] as String,
      vocalizedForm: json['vocalized_form'] as String,
      transliteration: (json['transliteration'] as String?) ?? '',
      bridgeGlosses: glossMap,
      rootId: json['root_id'] as String?,
      waznId: json['wazn_id'] as String?,
      audioAssetId: json['audio_asset_id'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'concept_id': conceptId,
        'register_id': registerId,
        'written_form': writtenForm,
        'vocalized_form': vocalizedForm,
        'transliteration': transliteration,
        'bridge_glosses': bridgeGlosses,
        'root_id': rootId,
        'wazn_id': waznId,
        'audio_asset_id': audioAssetId,
      };
}

/// Native-to-native grammar explanation keyed by (targetRegisterId, bridgeLanguageCode, ruleKey).
class GrammarExplanationRecord {
  final String id;
  final String targetRegisterId;
  final String bridgeLanguageCode;
  final String ruleKey;
  final String title;
  final String bodyMarkdown;
  final List<Map<String, dynamic>> examples;

  const GrammarExplanationRecord({
    required this.id,
    required this.targetRegisterId,
    required this.bridgeLanguageCode,
    required this.ruleKey,
    required this.title,
    required this.bodyMarkdown,
    this.examples = const [],
  });

  factory GrammarExplanationRecord.fromJson(Map<String, dynamic> json) {
    final rawExamples = json['examples'] ??
        (json['examples_json'] is String
            ? jsonDecode(json['examples_json'] as String)
            : const []);
    final examples = <Map<String, dynamic>>[];
    if (rawExamples is List) {
      for (final item in rawExamples) {
        if (item is Map) {
          examples.add(Map<String, dynamic>.from(item));
        }
      }
    }
    return GrammarExplanationRecord(
      id: json['id'] as String,
      targetRegisterId: json['target_register_id'] as String,
      bridgeLanguageCode: json['bridge_language_code'] as String,
      ruleKey: json['rule_key'] as String,
      title: json['title'] as String,
      bodyMarkdown: json['body_markdown'] as String,
      examples: examples,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'target_register_id': targetRegisterId,
        'bridge_language_code': bridgeLanguageCode,
        'rule_key': ruleKey,
        'title': title,
        'body_markdown': bodyMarkdown,
        'examples': examples,
      };
}

class CourseRecord {
  final String id;
  final String targetRegisterId;
  final String bridgeLanguageCode;
  final String title;
  final int version;
  final bool isPublished;

  const CourseRecord({
    required this.id,
    required this.targetRegisterId,
    required this.bridgeLanguageCode,
    required this.title,
    this.version = 1,
    this.isPublished = false,
  });

  factory CourseRecord.fromJson(Map<String, dynamic> json) => CourseRecord(
        id: json['id'] as String,
        targetRegisterId: json['target_register_id'] as String,
        bridgeLanguageCode: json['bridge_language_code'] as String,
        title: json['title'] as String,
        version: (json['version'] as int?) ?? 1,
        isPublished: (json['is_published'] as bool?) ?? false,
      );
}

class UnitRecord {
  final String id;
  final String courseId;
  final int orderIndex;
  final String title;
  final String cefrTag;

  const UnitRecord({
    required this.id,
    required this.courseId,
    required this.orderIndex,
    required this.title,
    this.cefrTag = 'A1',
  });

  factory UnitRecord.fromJson(Map<String, dynamic> json) => UnitRecord(
        id: json['id'] as String,
        courseId: json['course_id'] as String,
        orderIndex: json['order_index'] as int,
        title: json['title'] as String,
        cefrTag: (json['cefr_tag'] as String?) ?? 'A1',
      );
}

class LessonRecord {
  final String id;
  final String unitId;
  final int orderIndex;
  final String title;
  final String lessonType;
  final int xpReward;

  const LessonRecord({
    required this.id,
    required this.unitId,
    required this.orderIndex,
    required this.title,
    required this.lessonType,
    this.xpReward = 20,
  });

  factory LessonRecord.fromJson(Map<String, dynamic> json) => LessonRecord(
        id: json['id'] as String,
        unitId: json['unit_id'] as String,
        orderIndex: json['order_index'] as int,
        title: json['title'] as String,
        lessonType: json['lesson_type'] as String,
        xpReward: (json['xp_reward'] as int?) ?? 20,
      );
}

enum LessonStepType {
  conceptCard('concept_card'),
  rootBuilder('root_builder'),
  wordBank('word_bank'),
  listening('listening'),
  kalaamWeave('kalaam_weave');

  final String slug;
  const LessonStepType(this.slug);

  static LessonStepType fromSlug(String value) {
    return LessonStepType.values.firstWhere(
      (e) => e.slug == value,
      orElse: () => throw ArgumentError('Unknown step_type: $value'),
    );
  }
}

class LessonStepRecord {
  final String id;
  final String lessonId;
  final int orderIndex;
  final LessonStepType stepType;
  final Map<String, dynamic> payload;

  const LessonStepRecord({
    required this.id,
    required this.lessonId,
    required this.orderIndex,
    required this.stepType,
    required this.payload,
  });

  factory LessonStepRecord.fromJson(Map<String, dynamic> json) {
    final rawPayload = json['payload'] ??
        (json['payload_json'] is String
            ? jsonDecode(json['payload_json'] as String)
            : <String, dynamic>{});
    return LessonStepRecord(
      id: json['id'] as String,
      lessonId: json['lesson_id'] as String,
      orderIndex: json['order_index'] as int,
      stepType: LessonStepType.fromSlug(json['step_type'] as String),
      payload: Map<String, dynamic>.from(rawPayload as Map),
    );
  }
}

class VoiceProfileRecord {
  final String id;
  final String speakerName;
  final String languageCode;
  final String registerId;
  final String modelVersion;
  final bool isLocalAdapter;

  const VoiceProfileRecord({
    required this.id,
    required this.speakerName,
    required this.languageCode,
    required this.registerId,
    required this.modelVersion,
    this.isLocalAdapter = true,
  });

  factory VoiceProfileRecord.fromJson(Map<String, dynamic> json) =>
      VoiceProfileRecord(
        id: json['id'] as String,
        speakerName: json['speaker_name'] as String,
        languageCode: json['language_code'] as String,
        registerId: json['register_id'] as String,
        modelVersion: json['model_version'] as String,
        isLocalAdapter: (json['is_local_adapter'] as bool?) ?? true,
      );
}

class AudioAssetRecord {
  final String id;
  final String voiceProfileId;
  final String? lexemeId;
  final String textHash;
  final String? remoteUrl;
  final String? localPath;
  final int durationMs;
  final String format;
  final bool verifiedByHuman;
  final int updatedAtMs;

  const AudioAssetRecord({
    required this.id,
    required this.voiceProfileId,
    this.lexemeId,
    required this.textHash,
    this.remoteUrl,
    this.localPath,
    this.durationMs = 0,
    this.format = 'opus',
    this.verifiedByHuman = false,
    this.updatedAtMs = 0,
  });

  AudioAssetRecord copyWith({
    String? remoteUrl,
    String? localPath,
    int? durationMs,
    bool? verifiedByHuman,
    int? updatedAtMs,
  }) =>
      AudioAssetRecord(
        id: id,
        voiceProfileId: voiceProfileId,
        lexemeId: lexemeId,
        textHash: textHash,
        remoteUrl: remoteUrl ?? this.remoteUrl,
        localPath: localPath ?? this.localPath,
        durationMs: durationMs ?? this.durationMs,
        format: format,
        verifiedByHuman: verifiedByHuman ?? this.verifiedByHuman,
        updatedAtMs: updatedAtMs ?? this.updatedAtMs,
      );

  factory AudioAssetRecord.fromJson(Map<String, dynamic> json) =>
      AudioAssetRecord(
        id: json['id'] as String,
        voiceProfileId: json['voice_profile_id'] as String,
        lexemeId: json['lexeme_id'] as String?,
        textHash: json['text_hash'] as String,
        remoteUrl: json['remote_url'] as String?,
        localPath: json['local_path'] as String?,
        durationMs: (json['duration_ms'] as int?) ?? 0,
        format: (json['format'] as String?) ?? 'opus',
        verifiedByHuman: (json['verified_by_human'] as bool?) ?? false,
        updatedAtMs: (json['updated_at_ms'] as int?) ?? 0,
      );
}

enum AudioDownloadStatus {
  pending('pending'),
  downloading('downloading'),
  ready('ready'),
  failed('failed');

  final String slug;
  const AudioDownloadStatus(this.slug);
}

class AudioDownloadItem {
  final String assetId;
  final String? unitId;
  final int priority;
  final AudioDownloadStatus status;
  final int retryCount;
  final String? lastError;
  final int updatedAtMs;

  const AudioDownloadItem({
    required this.assetId,
    this.unitId,
    this.priority = 0,
    this.status = AudioDownloadStatus.pending,
    this.retryCount = 0,
    this.lastError,
    this.updatedAtMs = 0,
  });

  AudioDownloadItem copyWith({
    int? priority,
    AudioDownloadStatus? status,
    int? retryCount,
    String? lastError,
    int? updatedAtMs,
  }) =>
      AudioDownloadItem(
        assetId: assetId,
        unitId: unitId,
        priority: priority ?? this.priority,
        status: status ?? this.status,
        retryCount: retryCount ?? this.retryCount,
        lastError: lastError ?? this.lastError,
        updatedAtMs: updatedAtMs ?? this.updatedAtMs,
      );
}

enum AudioResolutionKind {
  localReady,
  remoteStreamAndQueued,
  missingNeedsSynthesis,
}

class AudioResolutionResult {
  final AudioResolutionKind kind;
  final String lexemeId;
  final String voiceProfileId;
  final String textHash;
  final String? localPath;
  final String? remoteUrl;
  final String? assetId;

  const AudioResolutionResult({
    required this.kind,
    required this.lexemeId,
    required this.voiceProfileId,
    required this.textHash,
    this.localPath,
    this.remoteUrl,
    this.assetId,
  });
}

class TtsSynthesisJob {
  final String textHash;
  final String lexemeId;
  final String registerId;
  final String voiceProfileId;
  final String vocalizedText;
  final int requestedAtMs;

  const TtsSynthesisJob({
    required this.textHash,
    required this.lexemeId,
    required this.registerId,
    required this.voiceProfileId,
    required this.vocalizedText,
    required this.requestedAtMs,
  });
}

enum FsrsRating {
  again(1),
  hard(2),
  good(3),
  easy(4);

  final int value;
  const FsrsRating(this.value);
}

enum FsrsCardPhase {
  isNew('new'),
  learning('learning'),
  review('review'),
  relearning('relearning');

  final String slug;
  const FsrsCardPhase(this.slug);
}

class FsrsCardState {
  final String cardId;
  final String userId;
  final String lexemeId;
  final String registerId;
  final double stability;
  final double difficulty;
  final int elapsedDays;
  final int scheduledDays;
  final int reps;
  final int lapses;
  final FsrsCardPhase phase;
  final int dueAtMs;
  final int lastReviewedAtMs;
  final int updatedAtMs;
  final String deviceId;
  final bool isSynced;

  const FsrsCardState({
    required this.cardId,
    required this.userId,
    required this.lexemeId,
    required this.registerId,
    this.stability = 0.0,
    this.difficulty = 5.0,
    this.elapsedDays = 0,
    this.scheduledDays = 0,
    this.reps = 0,
    this.lapses = 0,
    this.phase = FsrsCardPhase.isNew,
    this.dueAtMs = 0,
    this.lastReviewedAtMs = 0,
    required this.updatedAtMs,
    required this.deviceId,
    this.isSynced = false,
  });

  FsrsCardState copyWith({
    double? stability,
    double? difficulty,
    int? elapsedDays,
    int? scheduledDays,
    int? reps,
    int? lapses,
    FsrsCardPhase? phase,
    int? dueAtMs,
    int? lastReviewedAtMs,
    int? updatedAtMs,
    String? deviceId,
    bool? isSynced,
  }) =>
      FsrsCardState(
        cardId: cardId,
        userId: userId,
        lexemeId: lexemeId,
        registerId: registerId,
        stability: stability ?? this.stability,
        difficulty: difficulty ?? this.difficulty,
        elapsedDays: elapsedDays ?? this.elapsedDays,
        scheduledDays: scheduledDays ?? this.scheduledDays,
        reps: reps ?? this.reps,
        lapses: lapses ?? this.lapses,
        phase: phase ?? this.phase,
        dueAtMs: dueAtMs ?? this.dueAtMs,
        lastReviewedAtMs: lastReviewedAtMs ?? this.lastReviewedAtMs,
        updatedAtMs: updatedAtMs ?? this.updatedAtMs,
        deviceId: deviceId ?? this.deviceId,
        isSynced: isSynced ?? this.isSynced,
      );
}

class FsrsReviewLogEntry {
  final String logId;
  final String cardId;
  final String userId;
  final FsrsRating rating;
  final int reviewedAtMs;
  final int durationMs;
  final String deviceId;
  final bool isSynced;

  const FsrsReviewLogEntry({
    required this.logId,
    required this.cardId,
    required this.userId,
    required this.rating,
    required this.reviewedAtMs,
    required this.durationMs,
    required this.deviceId,
    this.isSynced = false,
  });

  FsrsReviewLogEntry copyWith({bool? isSynced}) => FsrsReviewLogEntry(
        logId: logId,
        cardId: cardId,
        userId: userId,
        rating: rating,
        reviewedAtMs: reviewedAtMs,
        durationMs: durationMs,
        deviceId: deviceId,
        isSynced: isSynced ?? this.isSynced,
      );
}

class XpLedgerEntry {
  final String id;
  final String userId;
  final String sourceType;
  final String sourceId;
  final int xpAmount;
  final int earnedAtMs;
  final String deviceId;
  final bool isSynced;

  const XpLedgerEntry({
    required this.id,
    required this.userId,
    required this.sourceType,
    required this.sourceId,
    required this.xpAmount,
    required this.earnedAtMs,
    required this.deviceId,
    this.isSynced = false,
  });

  XpLedgerEntry copyWith({bool? isSynced}) => XpLedgerEntry(
        id: id,
        userId: userId,
        sourceType: sourceType,
        sourceId: sourceId,
        xpAmount: xpAmount,
        earnedAtMs: earnedAtMs,
        deviceId: deviceId,
        isSynced: isSynced ?? this.isSynced,
      );
}

class UserQuestProgress {
  final String id;
  final String userId;
  final String questId;
  final String title;
  final String badge;
  final int progress;
  final int target;
  final int xpReward;
  final String status;
  final int expiresAtMs;
  final int updatedAtMs;
  final String deviceId;
  final bool isSynced;

  const UserQuestProgress({
    required this.id,
    required this.userId,
    required this.questId,
    required this.title,
    this.badge = 'Active',
    this.progress = 0,
    required this.target,
    this.xpReward = 100,
    this.status = 'active',
    this.expiresAtMs = 0,
    required this.updatedAtMs,
    required this.deviceId,
    this.isSynced = false,
  });

  UserQuestProgress copyWith({
    int? progress,
    String? status,
    int? updatedAtMs,
    String? deviceId,
    bool? isSynced,
  }) =>
      UserQuestProgress(
        id: id,
        userId: userId,
        questId: questId,
        title: title,
        badge: badge,
        progress: progress ?? this.progress,
        target: target,
        xpReward: xpReward,
        status: status ?? this.status,
        expiresAtMs: expiresAtMs,
        updatedAtMs: updatedAtMs ?? this.updatedAtMs,
        deviceId: deviceId ?? this.deviceId,
        isSynced: isSynced ?? this.isSynced,
      );
}

class ResolvedLessonStep {
  final LessonStepRecord step;
  final List<LexemeRecord> lexemes;
  final Map<String, String> bridgeGlosses;
  final GrammarExplanationRecord? grammarExplanation;
  final Map<String, AudioResolutionResult> audioResolutions;
  final bool isInjectedReview;
  final String? sourceCardId;

  const ResolvedLessonStep({
    required this.step,
    required this.lexemes,
    required this.bridgeGlosses,
    this.grammarExplanation,
    this.audioResolutions = const {},
    this.isInjectedReview = false,
    this.sourceCardId,
  });
}

class LessonSession {
  final CourseRecord course;
  final RegisterRecord targetRegister;
  final LanguageRecord bridgeLanguage;
  final LessonRecord lesson;
  final List<ResolvedLessonStep> steps;

  const LessonSession({
    required this.course,
    required this.targetRegister,
    required this.bridgeLanguage,
    required this.lesson,
    required this.steps,
  });
}

class StepGradeResult {
  final bool isCorrect;
  final String feedbackKey;
  final Object? expectedAnswer;
  final FsrsRating suggestedRating;
  final int elapsedMs;

  const StepGradeResult({
    required this.isCorrect,
    required this.feedbackKey,
    this.expectedAnswer,
    required this.suggestedRating,
    required this.elapsedMs,
  });
}

class SyncBatch {
  final String userId;
  final String deviceId;
  final List<FsrsCardState> dirtyCards;
  final List<FsrsReviewLogEntry> dirtyLogs;
  final List<XpLedgerEntry> dirtyXp;
  final List<UserQuestProgress> dirtyQuests;

  const SyncBatch({
    required this.userId,
    required this.deviceId,
    this.dirtyCards = const [],
    this.dirtyLogs = const [],
    this.dirtyXp = const [],
    this.dirtyQuests = const [],
  });

  bool get isEmpty =>
      dirtyCards.isEmpty &&
      dirtyLogs.isEmpty &&
      dirtyXp.isEmpty &&
      dirtyQuests.isEmpty;
}

class SyncDelta {
  final int serverTimeMs;
  final String? cursor;
  final List<FsrsCardState> cards;
  final List<FsrsReviewLogEntry> logs;
  final List<XpLedgerEntry> xpEntries;
  final List<UserQuestProgress> quests;
  final List<AudioAssetRecord> audioAssets;

  const SyncDelta({
    required this.serverTimeMs,
    this.cursor,
    this.cards = const [],
    this.logs = const [],
    this.xpEntries = const [],
    this.quests = const [],
    this.audioAssets = const [],
  });
}

class SyncMergeSummary {
  final int pushedCards;
  final int pushedLogs;
  final int pushedXp;
  final int pushedQuests;
  final int mergedCards;
  final int mergedLogs;
  final int mergedXp;
  final int mergedQuests;
  final int mergedAudioAssets;

  const SyncMergeSummary({
    this.pushedCards = 0,
    this.pushedLogs = 0,
    this.pushedXp = 0,
    this.pushedQuests = 0,
    this.mergedCards = 0,
    this.mergedLogs = 0,
    this.mergedXp = 0,
    this.mergedQuests = 0,
    this.mergedAudioAssets = 0,
  });
}
