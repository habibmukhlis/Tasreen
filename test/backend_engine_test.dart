import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import '../lib/core/domain/domain.dart';

class _FakeSyncTransport implements SyncTransport {
  final List<SyncBatch> pushedBatches = [];
  SyncDelta nextDelta;

  _FakeSyncTransport({required this.nextDelta});

  @override
  Future<void> pushBatch(SyncBatch batch) async {
    pushedBatches.add(batch);
  }

  @override
  Future<SyncDelta> pullDelta({
    required String userId,
    required int sinceMs,
    String? cursor,
  }) async {
    return nextDelta;
  }
}

Map<String, dynamic> _samplePack() {
  final file = File('assets/seeds/sample_ar_fa_pack.json');
  if (file.existsSync()) {
    return jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
  }
  throw StateError('assets/seeds/sample_ar_fa_pack.json not found from cwd');
}

void main() {
  group('sha256Hex', () {
    test('matches standard FIPS 180-4 test vectors', () {
      expect(
        sha256Hex(''),
        'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855',
      );
      expect(
        sha256Hex('abc'),
        'ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad',
      );
    });

    test('produces stable hash for vocalized Arabic audio key', () {
      final h1 = computeAudioTextHash(
        voiceProfileId: 'hafiz_ar_lev_v1',
        registerId: 'ar-levantine',
        vocalizedText: 'مَكْتَب ',
      );
      final h2 = computeAudioTextHash(
        voiceProfileId: 'hafiz_ar_lev_v1',
        registerId: 'ar-levantine',
        vocalizedText: 'مَكْتَب',
      );
      expect(h1, equals(h2));
      expect(h1.length, 64);
    });
  });

  group('FsrsEngine', () {
    const fsrs = FsrsEngine();

    test('retrievability equals 0.9 when elapsedDays equals stabilityDays', () {
      final r = fsrs.retrievability(stabilityDays: 5.0, elapsedDays: 5.0);
      expect(r, closeTo(0.9, 1e-6));
    });

    test('nextIntervalDays matches stability at desiredRetention = 0.9', () {
      expect(
        fsrs.nextIntervalDays(stabilityDays: 10.0, desiredRetention: 0.9),
        10,
      );
    });

    test('handles new -> good -> again lapse correctly', () {
      const now = 1_700_000_000_000;
      const card = FsrsCardState(
        cardId: 'c1',
        userId: 'u1',
        lexemeId: 'lex_ar_lev_maktab',
        registerId: 'ar-levantine',
        updatedAtMs: now,
        deviceId: 'dev_a',
      );

      final (afterGood, log1) = fsrs.review(
        card: card,
        rating: FsrsRating.good,
        nowMs: now,
        deviceId: 'dev_a',
        logId: 'log1',
      );
      expect(afterGood.phase, FsrsCardPhase.review);
      expect(afterGood.reps, 1);
      expect(afterGood.lapses, 0);
      expect(afterGood.scheduledDays, greaterThanOrEqualTo(3));
      expect(log1.rating, FsrsRating.good);

      final later = now + 4 * FsrsEngine.msPerDay;
      final (afterLapse, log2) = fsrs.review(
        card: afterGood,
        rating: FsrsRating.again,
        nowMs: later,
        deviceId: 'dev_a',
        logId: 'log2',
      );
      expect(afterLapse.phase, FsrsCardPhase.relearning);
      expect(afterLapse.lapses, 1);
      expect(afterLapse.stability, lessThan(afterGood.stability));
      expect(afterLapse.dueAtMs, later + 10 * FsrsEngine.msPerMinute);
      expect(log2.rating, FsrsRating.again);
    });

    test('suggestRating maps correctness and response latency', () {
      expect(fsrs.suggestRating(isCorrect: false, elapsedMs: 1000), FsrsRating.again);
      expect(fsrs.suggestRating(isCorrect: true, elapsedMs: 2000), FsrsRating.easy);
      expect(fsrs.suggestRating(isCorrect: true, elapsedMs: 6000), FsrsRating.good);
      expect(fsrs.suggestRating(isCorrect: true, elapsedMs: 15000), FsrsRating.hard);
    });
  });

  group('Curriculum, LessonAssembler, and AudioResolver', () {
    late InMemoryBackendStore store;
    late AudioResolver audioResolver;
    late LessonAssembler assembler;

    setUp(() {
      store = InMemoryBackendStore();
      store.loadFromJsonPack(_samplePack());
      audioResolver = AudioResolver(curriculum: store, audioRepo: store);
      assembler = LessonAssembler(
        curriculum: store,
        userState: store,
        audioResolver: audioResolver,
      );
    });

    test('isolates registers for the same concept', () {
      final qur = store.getLexemesForConcept('concept_book', registerId: 'ar-quranic');
      final lev = store.getLexemesForConcept('concept_book', registerId: 'ar-levantine');
      expect(qur.single.vocalizedForm, 'كِتَابٌ');
      expect(lev.single.vocalizedForm, 'كْتَاب');
      expect(qur.single.glossFor('fa'), 'کتاب');
    });

    test('resolves native Persian grammar explanation and injects due review', () {
      const now = 1_700_000_000_000;
      store.upsertCard(
        const FsrsCardState(
          cardId: 'due_kifak',
          userId: 'u1',
          lexemeId: 'lex_ar_lev_kifak',
          registerId: 'ar-levantine',
          stability: 2.0,
          reps: 1,
          phase: FsrsCardPhase.review,
          dueAtMs: now - 1000,
          updatedAtMs: now - 5000,
          deviceId: 'dev_a',
        ),
      );
      // Quranic due card must NOT bleed into a Levantine lesson.
      store.upsertCard(
        const FsrsCardState(
          cardId: 'due_quran_kitab',
          userId: 'u1',
          lexemeId: 'lex_ar_qur_kitab',
          registerId: 'ar-quranic',
          stability: 2.0,
          reps: 1,
          phase: FsrsCardPhase.review,
          dueAtMs: now - 1000,
          updatedAtMs: now - 5000,
          deviceId: 'dev_a',
        ),
      );

      final session = assembler.buildLessonSession(
        courseId: 'course_ar_lev_from_fa',
        lessonId: 'lesson_ar_lev_fa_1_1',
        userId: 'u1',
        nowMs: now,
      );

      expect(session.targetRegister.id, 'ar-levantine');
      expect(session.bridgeLanguage.code, 'fa');
      expect(session.steps.first.grammarExplanation?.title, contains('مَفعَل'));
      // 3 authored steps + 1 injected Levantine due card (Quranic skipped).
      expect(session.steps.length, 4);
      final injected = session.steps.last;
      expect(injected.isInjectedReview, isTrue);
      expect(injected.lexemes.single.id, 'lex_ar_lev_kifak');
      // Audio missing in pack -> synthesis job queued (never synthesized live).
      expect(store.getPendingSynthesisJobs(), isNotEmpty);
    });

    test('grades root_builder & word_bank and completes lesson with quest bonus', () {
      const now = 1_700_000_000_000;
      store.upsertQuest(
        const UserQuestProgress(
          id: 'u1:daily_1',
          userId: 'u1',
          questId: 'daily_1',
          title: 'Daily Lesson',
          progress: 0,
          target: 1,
          xpReward: 50,
          updatedAtMs: now - 1000,
          deviceId: 'dev_a',
        ),
      );

      final session = assembler.buildLessonSession(
        courseId: 'course_ar_lev_from_fa',
        lessonId: 'lesson_ar_lev_fa_1_1',
        userId: 'u1',
        nowMs: now,
        maxInjectedReviews: 0,
      );

      final (rootGrade, rootCards) = assembler.submitStepAnswer(
        userId: 'u1',
        deviceId: 'dev_a',
        resolvedStep: session.steps[1],
        userAnswer: ['ك', 'ت', 'ب'],
        nowMs: now,
        elapsedMs: 3000,
      );
      expect(rootGrade.isCorrect, isTrue);
      expect(rootGrade.suggestedRating, FsrsRating.easy);
      expect(rootCards.single.lexemeId, 'lex_ar_lev_maktab');

      final wrongWordBank = assembler.gradeStep(
        resolvedStep: session.steps[2],
        userAnswer: ['هَاد؟', 'شُو'],
      );
      expect(wrongWordBank.isCorrect, isFalse);
      expect(wrongWordBank.suggestedRating, FsrsRating.again);

      final (xpEntry, quests) = assembler.completeLesson(
        userId: 'u1',
        deviceId: 'dev_a',
        session: session,
        nowMs: now,
      );
      expect(xpEntry.xpAmount, 25);
      expect(quests.single.status, 'completed');
      // 25 lesson XP + 50 quest bonus XP
      expect(store.getTotalXp('u1'), 75);
    });

    test('AudioResolver resolves local, remote+enqueue, and retry exhaustion', () {
      const now = 1_700_000_000_000;
      final hash = computeAudioTextHash(
        voiceProfileId: 'hafiz_ar_lev_v1',
        registerId: 'ar-levantine',
        vocalizedText: 'مَكْتَب',
      );
      store.upsertAudioAsset(
        AudioAssetRecord(
          id: 'aud_maktab',
          voiceProfileId: 'hafiz_ar_lev_v1',
          lexemeId: 'lex_ar_lev_maktab',
          textHash: hash,
          remoteUrl: 'https://cdn.example.com/maktab.opus',
          updatedAtMs: now,
        ),
      );

      final remoteRes = audioResolver.resolveAudio(
        lexemeId: 'lex_ar_lev_maktab',
        voiceProfileId: 'hafiz_ar_lev_v1',
        nowMs: now,
      );
      expect(remoteRes.kind, AudioResolutionKind.remoteStreamAndQueued);
      expect(store.getDownloadQueue(status: AudioDownloadStatus.pending).length, 1);

      audioResolver.recordDownloadFailure(
        assetId: 'aud_maktab',
        errorMessage: 'timeout',
        nowMs: now + 1,
        maxRetries: 2,
      );
      final failed = audioResolver.recordDownloadFailure(
        assetId: 'aud_maktab',
        errorMessage: 'timeout',
        nowMs: now + 2,
        maxRetries: 2,
      );
      expect(failed.status, AudioDownloadStatus.failed);

      store.upsertAudioAsset(
        store.getAssetById('aud_maktab')!.copyWith(
              localPath: '/data/audio/maktab.opus',
            ),
      );
      final localRes = audioResolver.resolveAudio(
        lexemeId: 'lex_ar_lev_maktab',
        voiceProfileId: 'hafiz_ar_lev_v1',
        nowMs: now + 3,
      );
      expect(localRes.kind, AudioResolutionKind.localReady);
      expect(localRes.localPath, '/data/audio/maktab.opus');
    });
  });

  group('SyncEngine', () {
    test('pushes dirty state once, merges append-only union and LWW deterministically', () async {
      final store = InMemoryBackendStore();
      final sync = SyncEngine(userState: store, audioRepo: store);

      store.upsertCard(
        const FsrsCardState(
          cardId: 'card_1',
          userId: 'u1',
          lexemeId: 'lex_1',
          registerId: 'ar-levantine',
          stability: 4.0,
          updatedAtMs: 200,
          deviceId: 'dev_a',
          isSynced: false,
        ),
      );
      store.appendXpEntry(
        const XpLedgerEntry(
          id: 'xp_local_1',
          userId: 'u1',
          sourceType: 'lesson',
          sourceId: 'l1',
          xpAmount: 20,
          earnedAtMs: 200,
          deviceId: 'dev_a',
        ),
      );
      store.upsertAudioAsset(
        const AudioAssetRecord(
          id: 'aud_1',
          voiceProfileId: 'hafiz_ar_lev_v1',
          textHash: 'abc',
          localPath: '/local/aud_1.opus',
          updatedAtMs: 100,
        ),
      );

      final transport = _FakeSyncTransport(
        nextDelta: const SyncDelta(
          serverTimeMs: 500,
          cards: [
            // Older than local -> ignored
            FsrsCardState(
              cardId: 'card_1',
              userId: 'u1',
              lexemeId: 'lex_1',
              registerId: 'ar-levantine',
              stability: 1.0,
              updatedAtMs: 150,
              deviceId: 'dev_z',
            ),
          ],
          xpEntries: [
            // Duplicate local ID -> deduplicated
            XpLedgerEntry(
              id: 'xp_local_1',
              userId: 'u1',
              sourceType: 'lesson',
              sourceId: 'l1',
              xpAmount: 20,
              earnedAtMs: 200,
              deviceId: 'dev_a',
            ),
            // New remote XP -> merged
            XpLedgerEntry(
              id: 'xp_remote_1',
              userId: 'u1',
              sourceType: 'review',
              sourceId: 'c2',
              xpAmount: 10,
              earnedAtMs: 300,
              deviceId: 'dev_b',
            ),
          ],
          audioAssets: [
            AudioAssetRecord(
              id: 'aud_1',
              voiceProfileId: 'hafiz_ar_lev_v1',
              textHash: 'abc',
              remoteUrl: 'https://cdn.example.com/aud_1.opus',
              verifiedByHuman: true,
              updatedAtMs: 400,
            ),
          ],
        ),
      );

      final summary = await sync.syncOnce(
        userId: 'u1',
        deviceId: 'dev_a',
        transport: transport,
        nowMs: 250,
      );

      expect(summary.pushedCards, 1);
      expect(summary.pushedXp, 1);
      expect(store.getCardById('card_1')!.stability, 4.0);
      expect(store.getCardById('card_1')!.isSynced, isTrue);
      expect(store.getTotalXp('u1'), 30);
      // Remote verification merged while keeping device-local file path.
      final asset = store.getAssetById('aud_1')!;
      expect(asset.verifiedByHuman, isTrue);
      expect(asset.localPath, '/local/aud_1.opus');

      // Second sync has nothing dirty to push.
      final second = await sync.syncOnce(
        userId: 'u1',
        deviceId: 'dev_a',
        transport: transport,
        nowMs: 600,
      );
      expect(second.pushedCards, 0);
      expect(second.pushedXp, 0);
    });
  });
}
