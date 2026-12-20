import 'package:drift/drift.dart';
import 'connection/connection.dart';
import 'tables/arabic_roots.dart';
import 'tables/wazn_patterns.dart';
import 'tables/vocabulary_items.dart';
import 'tables/user_fsrs_cards.dart';
import 'tables/fsrs_review_logs.dart';
import 'tables/kalaam_stories.dart';
import 'tables/offline_audio_queue.dart';
import 'tables/user_progress.dart';
import 'seed/seed_data.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [
  ArabicRoots,
  WaznPatterns,
  VocabularyItems,
  UserFsrsCards,
  FsrsReviewLogs,
  KalaamStories,
  OfflineAudioQueue,
  UserProgress,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? constructDb());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
      await seedInitialData();
    },
  );

  /// Seeds the database with Top 10 Arabic Roots, 50 derived words,
  /// Awzan templates, verified cognates, FSRS cards, and sample Kalaam story.
  Future<void> seedInitialData() async {
    await batch((b) {
      b.insertAll(
        arabicRoots,
        SeedData.roots.map((r) => ArabicRootsCompanion.insert(
          id: r.id,
          rootLetters: r.rootLetters,
          coreMeaningJson: r.coreMeaningJson,
          frequencyRank: r.frequencyRank,
        )),
        mode: InsertMode.insertOrReplace,
      );

      b.insertAll(
        waznPatterns,
        SeedData.patterns.map((p) => WaznPatternsCompanion.insert(
          id: p.id,
          patternNameArabic: p.patternNameArabic,
          transliteration: p.transliteration,
          patternType: p.patternType,
          slotTemplate: p.slotTemplate,
          semanticFunctionJson: p.semanticFunctionJson,
        )),
        mode: InsertMode.insertOrReplace,
      );

      b.insertAll(
        vocabularyItems,
        SeedData.vocabulary.map((v) => VocabularyItemsCompanion.insert(
          id: v.id,
          rootId: v.rootId,
          patternId: v.patternId != null ? Value(v.patternId) : const Value.absent(),
          arabicVocalized: v.arabicVocalized,
          arabicUnvocalized: v.arabicUnvocalized,
          transliteration: v.transliteration,
          translationsJson: v.translationsJson,
          cognateFlagsJson: v.cognateFlagsJson,
          audioAssetPath: v.audioAssetPath,
        )),
        mode: InsertMode.insertOrReplace,
      );

      // Initialize FSRS cards for each seeded vocabulary item
      final now = DateTime.now().millisecondsSinceEpoch;
      final fsrsCards = SeedData.vocabulary.map((vocab) {
        return UserFsrsCardsCompanion.insert(
          cardId: 'fsrs_${vocab.id}',
          itemId: vocab.id,
          state: const Value(0), // New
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
        SeedData.stories.map((s) => KalaamStoriesCompanion.insert(
          id: s.id,
          titleJson: s.titleJson,
          difficultyLevel: s.difficultyLevel,
          contentTokensJson: s.contentTokensJson,
        )),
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

  // --- Convenience Database Queries ---

  /// Retrieves all roots ordered by frequency rank
  Future<List<ArabicRoot>> getAllRoots() =>
      (select(arabicRoots)..orderBy([(r) => OrderingTerm.asc(r.frequencyRank)])).get();

  /// Retrieves vocabulary items for a given root
  Future<List<VocabularyItem>> getVocabularyForRoot(String rootId) =>
      (select(vocabularyItems)..where((v) => v.rootId.equals(rootId))).get();

  /// Retrieves all wazn patterns
  Future<List<WaznPattern>> getAllPatterns() => select(waznPatterns).get();

  /// Retrieves active user progression state
  Future<UserProgressData?> getUserProgress(String userId) =>
      (select(userProgress)..where((u) => u.userId.equals(userId))).getSingleOrNull();

  /// Updates selected bridge language (inserts default record if user not found)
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

  /// Retrieves a specific vocabulary item by its UUID
  Future<VocabularyItem?> getVocabularyById(String vocabId) =>
      (select(vocabularyItems)..where((v) => v.id.equals(vocabId))).getSingleOrNull();

  /// Retrieves an Arabic root by its UUID
  Future<ArabicRoot?> getRootById(String rootId) =>
      (select(arabicRoots)..where((r) => r.id.equals(rootId))).getSingleOrNull();

  /// Retrieves all Kalaam stories
  Future<List<KalaamStory>> getAllStories() => select(kalaamStories).get();

  /// Retrieves a specific story by its UUID
  Future<KalaamStory?> getStoryById(String storyId) =>
      (select(kalaamStories)..where((s) => s.id.equals(storyId))).getSingleOrNull();

  /// Retrieves an FSRS card for a specific vocabulary item
  Future<UserFsrsCard?> getFsrsCardForVocab(String vocabId) =>
      (select(userFsrsCards)..where((c) => c.itemId.equals(vocabId))).getSingleOrNull();

  /// Retrieves all FSRS cards mapped by vocabulary item id
  Future<Map<String, UserFsrsCard>> getAllFsrsCardsMap() async {
    final cards = await select(userFsrsCards).get();
    return {for (final c in cards) c.itemId: c};
  }

  /// Retrieves vocabulary item by root ID and pattern ID
  Future<VocabularyItem?> getVocabularyByRootAndPattern(String rootId, String patternId) =>
      (select(vocabularyItems)
            ..where((v) => v.rootId.equals(rootId) & v.patternId.equals(patternId)))
          .getSingleOrNull();

  /// Retrieves FSRS cards due for review
  Future<List<UserFsrsCard>> getDueFsrsCards(int currentEpochMs) =>
      (select(userFsrsCards)..where((c) => c.dueDate.isSmallerOrEqualValue(currentEpochMs))).get();
}
