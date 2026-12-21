import 'package:drift/drift.dart';
import 'connection/connection.dart';
import 'seed/seed_data.dart';
import 'seed/seed_v2_data.dart';
import 'tables/arabic_roots.dart';
import 'tables/backend_v2_tables.dart';
import 'tables/fsrs_review_logs.dart';
import 'tables/kalaam_stories.dart';
import 'tables/offline_audio_queue.dart';
import 'tables/user_fsrs_cards.dart';
import 'tables/user_progress.dart';
import 'tables/vocabulary_items.dart';
import 'tables/wazn_patterns.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [
  // v1 core tables
  ArabicRoots,
  WaznPatterns,
  VocabularyItems,
  UserFsrsCards,
  FsrsReviewLogs,
  KalaamStories,
  OfflineAudioQueue,
  UserProgress,
  // v2 multi-register, bridge-language, audio pipeline, and sync tables
  Languages,
  Registers,
  Concepts,
  Lexemes,
  GrammarExplanations,
  Courses,
  Units,
  Lessons,
  LessonSteps,
  VoiceProfiles,
  AudioAssets,
  AudioDownloadQueue,
  UserLexemeCards,
  LexemeReviewLogs,
  UserXpLedger,
  UserQuests,
  UserSyncState,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? constructDb());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (Migrator m) async {
          await m.createAll();
          await seedInitialData();
          await seedV2Data();
        },
        onUpgrade: (Migrator m, int from, int to) async {
          if (from < 2) {
            // Create parent tables before children to honor FK constraints.
            await m.createTable(languages);
            await m.createTable(registers);
            await m.createTable(concepts);
            await m.createTable(lexemes);
            await m.createTable(grammarExplanations);
            await m.createTable(courses);
            await m.createTable(units);
            await m.createTable(lessons);
            await m.createTable(lessonSteps);
            await m.createTable(voiceProfiles);
            await m.createTable(audioAssets);
            await m.createTable(audioDownloadQueue);
            await m.createTable(userLexemeCards);
            await m.createTable(lexemeReviewLogs);
            await m.createTable(userXpLedger);
            await m.createTable(userQuests);
            await m.createTable(userSyncState);
            await seedV2Data();
          }
        },
      );

  /// Seeds v1 dataset: Top 10 Arabic Roots, 50 derived words,
  /// Awzan templates, cognates, FSRS cards, and Kalaam stories.
  Future<void> seedInitialData() async {
    await batch((b) {
      b.insertAll(
        arabicRoots,
        SeedData.roots.map(
          (r) => ArabicRootsCompanion.insert(
            id: r.id,
            rootLetters: r.rootLetters,
            coreMeaningJson: r.coreMeaningJson,
            frequencyRank: r.frequencyRank,
          ),
        ),
        mode: InsertMode.insertOrReplace,
      );

      b.insertAll(
        waznPatterns,
        SeedData.patterns.map(
          (p) => WaznPatternsCompanion.insert(
            id: p.id,
            patternNameArabic: p.patternNameArabic,
            transliteration: p.transliteration,
            patternType: p.patternType,
            slotTemplate: p.slotTemplate,
            semanticFunctionJson: p.semanticFunctionJson,
          ),
        ),
        mode: InsertMode.insertOrReplace,
      );

      b.insertAll(
        vocabularyItems,
        SeedData.vocabulary.map(
          (v) => VocabularyItemsCompanion.insert(
            id: v.id,
            rootId: v.rootId,
            patternId: v.patternId != null ? Value(v.patternId) : const Value.absent(),
            arabicVocalized: v.arabicVocalized,
            arabicUnvocalized: v.arabicUnvocalized,
            transliteration: v.transliteration,
            translationsJson: v.translationsJson,
            cognateFlagsJson: v.cognateFlagsJson,
            audioAssetPath: v.audioAssetPath,
          ),
        ),
        mode: InsertMode.insertOrReplace,
      );

      final now = DateTime.now().millisecondsSinceEpoch;
      final fsrsCards = SeedData.vocabulary.map((vocab) {
        return UserFsrsCardsCompanion.insert(
          cardId: 'fsrs_${vocab.id}',
          itemId: vocab.id,
          state: const Value(0),
          difficulty: const Value(5.0),
          stability: const Value(0.0),
          dueDate: now,
        );
      }).toList();

      b.insertAll(
        userFsrsCards,
        fsrsCards,
        mode: InsertMode.insertOrReplace,
      );

      b.insertAll(
        kalaamStories,
        SeedData.stories.map(
          (s) => KalaamStoriesCompanion.insert(
            id: s.id,
            titleJson: s.titleJson,
            difficultyLevel: s.difficultyLevel,
            contentTokensJson: s.contentTokensJson,
          ),
        ),
        mode: InsertMode.insertOrReplace,
      );

      b.insert(
        userProgress,
        UserProgressCompanion.insert(
          userId: SeedData.defaultUser.userId,
          selectedBridgeLanguage: SeedData.defaultUser.selectedBridgeLanguage,
          dailyStreak: Value(SeedData.defaultUser.dailyStreak),
          lastActiveDate: SeedData.defaultUser.lastActiveDate,
          streakFreezeCount: Value(SeedData.defaultUser.streakFreezeCount),
          totalXp: Value(SeedData.defaultUser.totalXp),
          scriptProficiencyLevel: Value(SeedData.defaultUser.scriptProficiencyLevel),
        ),
        mode: InsertMode.insertOrReplace,
      );
    });
  }

  /// Seeds v2 register-separated courses, bridge explanations, voice profiles,
  /// and starter quests for the local default user.
  Future<void> seedV2Data({String defaultUserId = 'local_default_user'}) async {
    final nowMs = DateTime.now().toUtc().millisecondsSinceEpoch;
    await batch((b) {
      b.insertAll(
        languages,
        SeedV2Data.languages.map(
          (l) => LanguagesCompanion.insert(
            code: l.code,
            nameNative: l.nameNative,
            direction: Value(l.direction),
            script: Value(l.script),
            isBridgeSupported: Value(l.isBridgeSupported),
          ),
        ),
        mode: InsertMode.insertOrReplace,
      );

      b.insertAll(
        registers,
        SeedV2Data.registers.map(
          (r) => RegistersCompanion.insert(
            id: r.id,
            languageCode: r.languageCode,
            slug: r.slug,
            label: r.label,
            isDailySpoken: Value(r.isDailySpoken),
            sortOrder: Value(r.sortOrder),
          ),
        ),
        mode: InsertMode.insertOrReplace,
      );

      b.insertAll(
        concepts,
        SeedV2Data.concepts.map(
          (c) => ConceptsCompanion.insert(
            id: c.id,
            canonicalMeaning: c.canonicalMeaning,
            domain: c.domain,
            cefrLevel: Value(c.cefrLevel),
          ),
        ),
        mode: InsertMode.insertOrReplace,
      );

      b.insertAll(
        lexemes,
        SeedV2Data.lexemes.map(
          (x) => LexemesCompanion.insert(
            id: x.id,
            conceptId: x.conceptId,
            registerId: x.registerId,
            writtenForm: x.writtenForm,
            vocalizedForm: x.vocalizedForm,
            transliteration: x.transliteration,
            bridgeGlossJson: x.bridgeGlossJson,
            rootId: x.rootId != null ? Value(x.rootId) : const Value.absent(),
            waznId: x.waznId != null ? Value(x.waznId) : const Value.absent(),
            audioAssetId: x.audioAssetId != null ? Value(x.audioAssetId) : const Value.absent(),
          ),
        ),
        mode: InsertMode.insertOrReplace,
      );

      b.insertAll(
        grammarExplanations,
        SeedV2Data.grammarExplanations.map(
          (g) => GrammarExplanationsCompanion.insert(
            id: g.id,
            targetRegisterId: g.targetRegisterId,
            bridgeLanguageCode: g.bridgeLanguageCode,
            ruleKey: g.ruleKey,
            title: g.title,
            bodyMarkdown: g.bodyMarkdown,
            examplesJson: Value(g.examplesJson),
          ),
        ),
        mode: InsertMode.insertOrReplace,
      );

      b.insertAll(
        courses,
        SeedV2Data.courses.map(
          (c) => CoursesCompanion.insert(
            id: c.id,
            targetRegisterId: c.targetRegisterId,
            bridgeLanguageCode: c.bridgeLanguageCode,
            title: c.title,
            version: Value(c.version),
            isPublished: Value(c.isPublished),
          ),
        ),
        mode: InsertMode.insertOrReplace,
      );

      b.insertAll(
        units,
        SeedV2Data.units.map(
          (u) => UnitsCompanion.insert(
            id: u.id,
            courseId: u.courseId,
            orderIndex: u.orderIndex,
            title: u.title,
            cefrTag: Value(u.cefrTag),
          ),
        ),
        mode: InsertMode.insertOrReplace,
      );

      b.insertAll(
        lessons,
        SeedV2Data.lessons.map(
          (ls) => LessonsCompanion.insert(
            id: ls.id,
            unitId: ls.unitId,
            orderIndex: ls.orderIndex,
            title: ls.title,
            lessonType: ls.lessonType,
            xpReward: Value(ls.xpReward),
          ),
        ),
        mode: InsertMode.insertOrReplace,
      );

      b.insertAll(
        lessonSteps,
        SeedV2Data.lessonSteps.map(
          (st) => LessonStepsCompanion.insert(
            id: st.id,
            lessonId: st.lessonId,
            orderIndex: st.orderIndex,
            stepType: st.stepType,
            payloadJson: st.payloadJson,
          ),
        ),
        mode: InsertMode.insertOrReplace,
      );

      b.insertAll(
        voiceProfiles,
        SeedV2Data.voiceProfiles.map(
          (vp) => VoiceProfilesCompanion.insert(
            id: vp.id,
            speakerName: vp.speakerName,
            languageCode: vp.languageCode,
            registerId: vp.registerId,
            modelVersion: vp.modelVersion,
            isLocalAdapter: Value(vp.isLocalAdapter),
          ),
        ),
        mode: InsertMode.insertOrReplace,
      );

      b.insertAll(
        userQuests,
        SeedV2Data.defaultQuests.map(
          (q) => UserQuestsCompanion.insert(
            id: '$defaultUserId:${q.questId}',
            userId: defaultUserId,
            questId: q.questId,
            title: q.title,
            badge: Value(q.badge),
            target: q.target,
            xpReward: Value(q.xpReward),
            updatedAtMs: Value(nowMs),
            deviceId: 'local_seed',
          ),
        ),
        mode: InsertMode.insertOrIgnore,
      );
    });
  }

  // --- Convenience v1 Database Queries ---

  Future<List<ArabicRoot>> getAllRoots() =>
      (select(arabicRoots)..orderBy([(r) => OrderingTerm.asc(r.frequencyRank)])).get();

  Future<List<VocabularyItem>> getVocabularyForRoot(String rootId) =>
      (select(vocabularyItems)..where((v) => v.rootId.equals(rootId))).get();

  Future<List<WaznPattern>> getAllPatterns() => select(waznPatterns).get();

  Future<UserProgressData?> getUserProgress(String userId) =>
      (select(userProgress)..where((u) => u.userId.equals(userId))).getSingleOrNull();

  Future<int> updateBridgeLanguage(String userId, String languageCode) async {
    final updated = await (update(userProgress)..where((u) => u.userId.equals(userId))).write(
      UserProgressCompanion(selectedBridgeLanguage: Value(languageCode)),
    );
    if (updated == 0) {
      await into(userProgress).insert(
        UserProgressCompanion.insert(
          userId: userId,
          selectedBridgeLanguage: languageCode,
          dailyStreak: const Value(1),
          lastActiveDate: DateTime.now().toIso8601String().substring(0, 10),
          totalXp: const Value(50),
        ),
      );
      return 1;
    }
    return updated;
  }

  Future<VocabularyItem?> getVocabularyById(String vocabId) =>
      (select(vocabularyItems)..where((v) => v.id.equals(vocabId))).getSingleOrNull();

  Future<ArabicRoot?> getRootById(String rootId) =>
      (select(arabicRoots)..where((r) => r.id.equals(rootId))).getSingleOrNull();

  Future<List<KalaamStory>> getAllStories() => select(kalaamStories).get();

  Future<KalaamStory?> getStoryById(String storyId) =>
      (select(kalaamStories)..where((s) => s.id.equals(storyId))).getSingleOrNull();

  Future<UserFsrsCard?> getFsrsCardForVocab(String vocabId) =>
      (select(userFsrsCards)..where((c) => c.itemId.equals(vocabId))).getSingleOrNull();

  Future<Map<String, UserFsrsCard>> getAllFsrsCardsMap() async {
    final cards = await select(userFsrsCards).get();
    return {for (final c in cards) c.itemId: c};
  }

  Future<VocabularyItem?> getVocabularyByRootAndPattern(String rootId, String patternId) =>
      (select(vocabularyItems)
            ..where((v) => v.rootId.equals(rootId) & v.patternId.equals(patternId)))
          .getSingleOrNull();

  Future<List<UserFsrsCard>> getDueFsrsCards(int currentEpochMs) =>
      (select(userFsrsCards)..where((c) => c.dueDate.isSmallerOrEqualValue(currentEpochMs))).get();

  // --- Convenience v2 Database Queries ---

  Future<List<Course>> getPublishedCourses({
    String? targetRegisterId,
    String? bridgeLanguageCode,
  }) {
    final query = select(courses)..where((c) => c.isPublished.equals(true));
    if (targetRegisterId != null) {
      query.where((c) => c.targetRegisterId.equals(targetRegisterId));
    }
    if (bridgeLanguageCode != null) {
      query.where((c) => c.bridgeLanguageCode.equals(bridgeLanguageCode));
    }
    return query.get();
  }

  Future<List<Register>> getRegistersForLanguage(String languageCode) =>
      (select(registers)
            ..where((r) => r.languageCode.equals(languageCode))
            ..orderBy([(r) => OrderingTerm.asc(r.sortOrder)]))
          .get();

  Future<List<Lexeme>> getLexemesForRegister(String registerId) =>
      (select(lexemes)..where((l) => l.registerId.equals(registerId))).get();

  Future<int> getTotalXpFromLedger(String userId) async {
    final rows = await (select(userXpLedger)..where((x) => x.userId.equals(userId))).get();
    return rows.fold<int>(0, (sum, row) => sum + row.xpAmount);
  }
}
