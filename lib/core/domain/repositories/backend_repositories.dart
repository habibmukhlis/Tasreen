import '../models/curriculum_models.dart';

/// Read-only curriculum and content pack interface (backed by Drift or JSON pack).
abstract class CurriculumRepository {
  LanguageRecord? getLanguage(String code);
  List<LanguageRecord> getAllLanguages();
  RegisterRecord? getRegister(String id);
  List<RegisterRecord> getRegistersForLanguage(String languageCode);
  ConceptRecord? getConcept(String id);
  LexemeRecord? getLexeme(String id);
  List<LexemeRecord> getLexemesForConcept(String conceptId, {String? registerId});
  GrammarExplanationRecord? getGrammarExplanation({
    required String targetRegisterId,
    required String bridgeLanguageCode,
    required String ruleKey,
  });
  CourseRecord? getCourse(String id);
  List<CourseRecord> getCourses({String? targetRegisterId, String? bridgeLanguageCode});
  List<UnitRecord> getUnitsForCourse(String courseId);
  LessonRecord? getLesson(String id);
  List<LessonRecord> getLessonsForUnit(String unitId);
  List<LessonStepRecord> getStepsForLesson(String lessonId);
}

/// Canonical pre-synthesized audio asset and background download queue interface.
abstract class AudioAssetRepository {
  VoiceProfileRecord? getVoiceProfile(String id);
  List<VoiceProfileRecord> getVoiceProfilesForRegister(String registerId);
  AudioAssetRecord? getAssetById(String id);
  AudioAssetRecord? getAssetByLexemeAndProfile(String lexemeId, String voiceProfileId);
  AudioAssetRecord? getAssetByHash(String textHash);
  void upsertAudioAsset(AudioAssetRecord asset);
  AudioDownloadItem? getDownloadItem(String assetId);
  void upsertDownloadItem(AudioDownloadItem item);
  List<AudioDownloadItem> getDownloadQueue({AudioDownloadStatus? status});
  void enqueueSynthesisJob(TtsSynthesisJob job);
  List<TtsSynthesisJob> getPendingSynthesisJobs();
}

/// Synced learner state interface (FSRS cards, logs, XP ledger, quests, watermarks).
abstract class UserStateRepository {
  FsrsCardState? getCardByLexeme(String userId, String lexemeId);
  FsrsCardState? getCardById(String cardId);
  List<FsrsCardState> getCardsForUser(String userId, {String? registerId});
  void upsertCard(FsrsCardState card);
  void appendReviewLog(FsrsReviewLogEntry log);
  void markReviewLogSynced(String logId);
  List<FsrsReviewLogEntry> getReviewLogsForUser(String userId);
  void appendXpEntry(XpLedgerEntry entry);
  void markXpEntrySynced(String entryId);
  List<XpLedgerEntry> getXpEntriesForUser(String userId);
  int getTotalXp(String userId);
  List<UserQuestProgress> getQuestsForUser(String userId);
  UserQuestProgress? getQuestById(String id);
  void upsertQuest(UserQuestProgress quest);
  int getLastPulledAtMs(String userId);
  void setLastPulledAtMs(String userId, int timestampMs);
  int getLastPushedAtMs(String userId);
  void setLastPushedAtMs(String userId, int timestampMs);
}

/// Remote sync transport abstraction (implemented by Supabase adapter).
abstract class SyncTransport {
  Future<void> pushBatch(SyncBatch batch);
  Future<SyncDelta> pullDelta({
    required String userId,
    required int sinceMs,
    String? cursor,
  });
}

/// Complete in-memory backend store for unit tests, previews, and JSON content packs.
class InMemoryBackendStore
    implements CurriculumRepository, AudioAssetRepository, UserStateRepository {
  final Map<String, LanguageRecord> _languages = {};
  final Map<String, RegisterRecord> _registers = {};
  final Map<String, ConceptRecord> _concepts = {};
  final Map<String, LexemeRecord> _lexemes = {};
  final Map<String, GrammarExplanationRecord> _grammar = {};
  final Map<String, CourseRecord> _courses = {};
  final Map<String, UnitRecord> _units = {};
  final Map<String, LessonRecord> _lessons = {};
  final Map<String, LessonStepRecord> _lessonSteps = {};
  final Map<String, VoiceProfileRecord> _voiceProfiles = {};
  final Map<String, AudioAssetRecord> _audioAssets = {};
  final Map<String, AudioDownloadItem> _downloadQueue = {};
  final Map<String, TtsSynthesisJob> _synthesisJobs = {};

  final Map<String, FsrsCardState> _cards = {};
  final Map<String, FsrsReviewLogEntry> _reviewLogs = {};
  final Map<String, XpLedgerEntry> _xpLedger = {};
  final Map<String, UserQuestProgress> _quests = {};
  final Map<String, int> _lastPulledAtMs = {};
  final Map<String, int> _lastPushedAtMs = {};

  static String _grammarKey(String registerId, String bridgeCode, String ruleKey) =>
      '$registerId|$bridgeCode|$ruleKey';

  /// Hydrates immutable curriculum content, voice profiles, and optional assets from a JSON pack.
  void loadFromJsonPack(Map<String, dynamic> pack) {
    for (final raw in (pack['languages'] as List?) ?? const []) {
      final rec = LanguageRecord.fromJson(Map<String, dynamic>.from(raw as Map));
      _languages[rec.code] = rec;
    }
    for (final raw in (pack['registers'] as List?) ?? const []) {
      final rec = RegisterRecord.fromJson(Map<String, dynamic>.from(raw as Map));
      _registers[rec.id] = rec;
    }
    for (final raw in (pack['concepts'] as List?) ?? const []) {
      final rec = ConceptRecord.fromJson(Map<String, dynamic>.from(raw as Map));
      _concepts[rec.id] = rec;
    }
    for (final raw in (pack['lexemes'] as List?) ?? const []) {
      final rec = LexemeRecord.fromJson(Map<String, dynamic>.from(raw as Map));
      _lexemes[rec.id] = rec;
    }
    for (final raw in (pack['grammar_explanations'] as List?) ?? const []) {
      final rec = GrammarExplanationRecord.fromJson(
        Map<String, dynamic>.from(raw as Map),
      );
      _grammar[_grammarKey(rec.targetRegisterId, rec.bridgeLanguageCode, rec.ruleKey)] = rec;
    }
    for (final raw in (pack['courses'] as List?) ?? const []) {
      final rec = CourseRecord.fromJson(Map<String, dynamic>.from(raw as Map));
      _courses[rec.id] = rec;
    }
    for (final raw in (pack['units'] as List?) ?? const []) {
      final rec = UnitRecord.fromJson(Map<String, dynamic>.from(raw as Map));
      _units[rec.id] = rec;
    }
    for (final raw in (pack['lessons'] as List?) ?? const []) {
      final rec = LessonRecord.fromJson(Map<String, dynamic>.from(raw as Map));
      _lessons[rec.id] = rec;
    }
    for (final raw in (pack['lesson_steps'] as List?) ?? const []) {
      final rec = LessonStepRecord.fromJson(Map<String, dynamic>.from(raw as Map));
      _lessonSteps[rec.id] = rec;
    }
    for (final raw in (pack['voice_profiles'] as List?) ?? const []) {
      final rec = VoiceProfileRecord.fromJson(Map<String, dynamic>.from(raw as Map));
      _voiceProfiles[rec.id] = rec;
    }
    for (final raw in (pack['audio_assets'] as List?) ?? const []) {
      final rec = AudioAssetRecord.fromJson(Map<String, dynamic>.from(raw as Map));
      _audioAssets[rec.id] = rec;
    }
  }

  @override
  LanguageRecord? getLanguage(String code) => _languages[code];

  @override
  List<LanguageRecord> getAllLanguages() => _languages.values.toList();

  @override
  RegisterRecord? getRegister(String id) => _registers[id];

  @override
  List<RegisterRecord> getRegistersForLanguage(String languageCode) =>
      _registers.values.where((r) => r.languageCode == languageCode).toList()
        ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));

  @override
  ConceptRecord? getConcept(String id) => _concepts[id];

  @override
  LexemeRecord? getLexeme(String id) => _lexemes[id];

  @override
  List<LexemeRecord> getLexemesForConcept(String conceptId, {String? registerId}) =>
      _lexemes.values
          .where((l) => l.conceptId == conceptId)
          .where((l) => registerId == null || l.registerId == registerId)
          .toList();

  @override
  GrammarExplanationRecord? getGrammarExplanation({
    required String targetRegisterId,
    required String bridgeLanguageCode,
    required String ruleKey,
  }) =>
      _grammar[_grammarKey(targetRegisterId, bridgeLanguageCode, ruleKey)];

  @override
  CourseRecord? getCourse(String id) => _courses[id];

  @override
  List<CourseRecord> getCourses({
    String? targetRegisterId,
    String? bridgeLanguageCode,
  }) =>
      _courses.values
          .where((c) => targetRegisterId == null || c.targetRegisterId == targetRegisterId)
          .where((c) => bridgeLanguageCode == null || c.bridgeLanguageCode == bridgeLanguageCode)
          .toList();

  @override
  List<UnitRecord> getUnitsForCourse(String courseId) =>
      _units.values.where((u) => u.courseId == courseId).toList()
        ..sort((a, b) => a.orderIndex.compareTo(b.orderIndex));

  @override
  LessonRecord? getLesson(String id) => _lessons[id];

  @override
  List<LessonRecord> getLessonsForUnit(String unitId) =>
      _lessons.values.where((l) => l.unitId == unitId).toList()
        ..sort((a, b) => a.orderIndex.compareTo(b.orderIndex));

  @override
  List<LessonStepRecord> getStepsForLesson(String lessonId) =>
      _lessonSteps.values.where((s) => s.lessonId == lessonId).toList()
        ..sort((a, b) => a.orderIndex.compareTo(b.orderIndex));

  @override
  VoiceProfileRecord? getVoiceProfile(String id) => _voiceProfiles[id];

  @override
  List<VoiceProfileRecord> getVoiceProfilesForRegister(String registerId) =>
      _voiceProfiles.values.where((v) => v.registerId == registerId).toList();

  @override
  AudioAssetRecord? getAssetById(String id) => _audioAssets[id];

  @override
  AudioAssetRecord? getAssetByLexemeAndProfile(String lexemeId, String voiceProfileId) {
    for (final asset in _audioAssets.values) {
      if (asset.lexemeId == lexemeId && asset.voiceProfileId == voiceProfileId) {
        return asset;
      }
    }
    return null;
  }

  @override
  AudioAssetRecord? getAssetByHash(String textHash) {
    for (final asset in _audioAssets.values) {
      if (asset.textHash == textHash) return asset;
    }
    return null;
  }

  @override
  void upsertAudioAsset(AudioAssetRecord asset) {
    _audioAssets[asset.id] = asset;
  }

  @override
  AudioDownloadItem? getDownloadItem(String assetId) => _downloadQueue[assetId];

  @override
  void upsertDownloadItem(AudioDownloadItem item) {
    _downloadQueue[item.assetId] = item;
  }

  @override
  List<AudioDownloadItem> getDownloadQueue({AudioDownloadStatus? status}) =>
      _downloadQueue.values
          .where((q) => status == null || q.status == status)
          .toList()
        ..sort((a, b) => b.priority.compareTo(a.priority));

  @override
  void enqueueSynthesisJob(TtsSynthesisJob job) {
    _synthesisJobs.putIfAbsent(job.textHash, () => job);
  }

  @override
  List<TtsSynthesisJob> getPendingSynthesisJobs() => _synthesisJobs.values.toList();

  @override
  FsrsCardState? getCardByLexeme(String userId, String lexemeId) {
    for (final card in _cards.values) {
      if (card.userId == userId && card.lexemeId == lexemeId) return card;
    }
    return null;
  }

  @override
  FsrsCardState? getCardById(String cardId) => _cards[cardId];

  @override
  List<FsrsCardState> getCardsForUser(String userId, {String? registerId}) =>
      _cards.values
          .where((c) => c.userId == userId)
          .where((c) => registerId == null || c.registerId == registerId)
          .toList();

  @override
  void upsertCard(FsrsCardState card) {
    _cards[card.cardId] = card;
  }

  @override
  void appendReviewLog(FsrsReviewLogEntry log) {
    _reviewLogs.putIfAbsent(log.logId, () => log);
  }

  @override
  void markReviewLogSynced(String logId) {
    final existing = _reviewLogs[logId];
    if (existing != null && !existing.isSynced) {
      _reviewLogs[logId] = existing.copyWith(isSynced: true);
    }
  }

  @override
  List<FsrsReviewLogEntry> getReviewLogsForUser(String userId) =>
      _reviewLogs.values.where((l) => l.userId == userId).toList();

  @override
  void appendXpEntry(XpLedgerEntry entry) {
    _xpLedger.putIfAbsent(entry.id, () => entry);
  }

  @override
  void markXpEntrySynced(String entryId) {
    final existing = _xpLedger[entryId];
    if (existing != null && !existing.isSynced) {
      _xpLedger[entryId] = existing.copyWith(isSynced: true);
    }
  }

  @override
  List<XpLedgerEntry> getXpEntriesForUser(String userId) =>
      _xpLedger.values.where((e) => e.userId == userId).toList();

  @override
  int getTotalXp(String userId) => _xpLedger.values
      .where((e) => e.userId == userId)
      .fold(0, (sum, e) => sum + e.xpAmount);

  @override
  List<UserQuestProgress> getQuestsForUser(String userId) =>
      _quests.values.where((q) => q.userId == userId).toList();

  @override
  UserQuestProgress? getQuestById(String id) => _quests[id];

  @override
  void upsertQuest(UserQuestProgress quest) {
    _quests[quest.id] = quest;
  }

  @override
  int getLastPulledAtMs(String userId) => _lastPulledAtMs[userId] ?? 0;

  @override
  void setLastPulledAtMs(String userId, int timestampMs) {
    _lastPulledAtMs[userId] = timestampMs;
  }

  @override
  int getLastPushedAtMs(String userId) => _lastPushedAtMs[userId] ?? 0;

  @override
  void setLastPushedAtMs(String userId, int timestampMs) {
    _lastPushedAtMs[userId] = timestampMs;
  }
}
