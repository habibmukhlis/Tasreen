import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:tarseen/core/database/seed/seed_v2_data.dart';
import 'package:tarseen/core/domain/domain.dart';

class _FakeSupabaseGateway implements SupabaseRestGateway {
  final Map<String, Map<String, Map<String, dynamic>>> tables = {};
  final List<({String table, bool ignoreDuplicates, int count})> pushCalls = [];
  int clockMs = 1700000000000;

  @override
  Future<void> upsertRows({
    required String table,
    required List<Map<String, dynamic>> rows,
    required String onConflict,
    bool ignoreDuplicates = false,
  }) async {
    pushCalls.add((
      table: table,
      ignoreDuplicates: ignoreDuplicates,
      count: rows.length,
    ));
    final bucket = tables.putIfAbsent(table, () => {});
    for (final row in rows) {
      final pk = row[onConflict] as String;
      if (ignoreDuplicates && bucket.containsKey(pk)) continue;
      bucket[pk] = Map<String, dynamic>.from(row);
    }
  }

  @override
  Future<List<Map<String, dynamic>>> fetchRowsSince({
    required String table,
    required String timestampColumn,
    required int sinceMs,
    String? userId,
    String? cursor,
  }) async {
    final bucket = tables[table];
    if (bucket == null) return const [];
    return bucket.values.where((row) {
      if (userId != null && row['user_id'] != userId) return false;
      final ts = (row[timestampColumn] as int?) ?? 0;
      return ts > sinceMs;
    }).toList();
  }

  @override
  Future<int> serverTimeMs() async => clockMs;
}

Map<String, dynamic> _loadSamplePack() {
  final raw = File('content/packs/sample_ar_lev_from_fa_pack.json')
      .readAsStringSync(encoding: utf8);
  return jsonDecode(raw) as Map<String, dynamic>;
}

void main() {
  group('SHA-256 hash parity', () {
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

    test('trims vocalized text in canonical audio hash', () {
      final h1 = computeAudioTextHash(
        voiceProfileId: 'hafiz_ar_lev_v1',
        registerId: 'ar-levantine',
        vocalizedText: 'مَكْتَب',
      );
      final h2 = computeAudioTextHash(
        voiceProfileId: 'hafiz_ar_lev_v1',
        registerId: 'ar-levantine',
        vocalizedText: '  مَكْتَب  ',
      );
      expect(h1, h2);
      expect(h1.length, 64);
    });
  });

  group('SeedV2Data multilingual integrity', () {
    test('every seeded course and lesson builds cleanly with strict register isolation', () {
      final store = InMemoryBackendStore()..loadFromJsonPack(SeedV2Data.toJsonPack());
      final resolver = AudioResolver(curriculum: store, audioRepo: store);
      final assembler = LessonAssembler(
        curriculum: store,
        userState: store,
        audioResolver: resolver,
      );

      final courses = store.getCourses();
      expect(courses.length, 6);

      for (final course in courses) {
        final units = store.getUnitsForCourse(course.id);
        expect(units, isNotEmpty, reason: 'Course ${course.id} must have units');
        for (final unit in units) {
          final lessons = store.getLessonsForUnit(unit.id);
          expect(lessons, isNotEmpty, reason: 'Unit ${unit.id} must have lessons');
          for (final lesson in lessons) {
            final session = assembler.buildLessonSession(
              courseId: course.id,
              lessonId: lesson.id,
              userId: 'u_seed_check',
              nowMs: 1000,
              maxInjectedReviews: 0,
            );
            expect(session.steps, isNotEmpty);
            for (final step in session.steps) {
              for (final lex in step.lexemes) {
                expect(lex.registerId, equals(course.targetRegisterId));
              }
            }
          }
        }
      }
    });
  });

  group('Sample pack + LessonAssembler', () {
    late InMemoryBackendStore store;
    late AudioResolver audioResolver;
    late LessonAssembler assembler;

    setUp(() {
      store = InMemoryBackendStore()..loadFromJsonPack(_loadSamplePack());
      audioResolver = AudioResolver(curriculum: store, audioRepo: store);
      assembler = LessonAssembler(
        curriculum: store,
        userState: store,
        audioResolver: audioResolver,
      );
    });

    test('loads register-isolated courses and Persian-native grammar notes', () {
      final session = assembler.buildLessonSession(
        courseId: 'course_ar_lev_from_fa',
        lessonId: 'lesson_lev_fa_1',
        userId: 'u1',
        nowMs: 1000,
      );

      expect(session.targetRegister.id, 'ar-levantine');
      expect(session.targetRegister.isDailySpoken, isTrue);
      expect(session.bridgeLanguage.code, 'fa');
      expect(session.steps.length, 5);
      expect(
        session.steps.first.grammarExplanation?.ruleKey,
        'wazn_mafal_place',
      );
      expect(
        session.steps.first.bridgeGlosses['lex_ar_lev_maktab'],
        'دفتر / میز کار',
      );
      final qurSession = assembler.buildLessonSession(
        courseId: 'course_ar_qur_from_fa',
        lessonId: 'lesson_qur_fa_1',
        userId: 'u1',
        nowMs: 1000,
      );
      expect(qurSession.targetRegister.isDailySpoken, isFalse);
      expect(
        qurSession.steps.first.grammarExplanation?.ruleKey,
        'quranic_tanwin_raf',
      );
    });

    test('injects due FSRS reviews only from the active register', () {
      store.upsertCard(
        const FsrsCardState(
          cardId: 'card_qur',
          userId: 'u1',
          lexemeId: 'lex_ar_qur_kitab',
          registerId: 'ar-quranic',
          dueAtMs: 500,
          updatedAtMs: 500,
          deviceId: 'dev_a',
        ),
      );
      store.upsertCard(
        const FsrsCardState(
          cardId: 'card_lev_due',
          userId: 'u1',
          lexemeId: 'lex_ar_lev_ktab',
          registerId: 'ar-levantine',
          dueAtMs: 500,
          updatedAtMs: 500,
          deviceId: 'dev_a',
        ),
      );

      final session = assembler.buildLessonSession(
        courseId: 'course_ar_lev_from_fa',
        lessonId: 'lesson_lev_fa_1',
        userId: 'u1',
        nowMs: 1000,
      );

      final injected = session.steps.where((s) => s.isInjectedReview).toList();
      expect(
        injected.every((s) => s.lexemes.every((l) => l.registerId == 'ar-levantine')),
        isTrue,
      );
      expect(
        session.steps.any((s) => s.lexemes.any((l) => l.id == 'lex_ar_qur_kitab')),
        isFalse,
      );
    });

    test('grades all 5 polymorphic step types deterministically', () {
      final session = assembler.buildLessonSession(
        courseId: 'course_ar_lev_from_fa',
        lessonId: 'lesson_lev_fa_1',
        userId: 'u1',
        nowMs: 1000,
      );

      expect(
        assembler.gradeStep(resolvedStep: session.steps[0], userAnswer: null).isCorrect,
        isTrue,
      );
      expect(
        assembler
            .gradeStep(
              resolvedStep: session.steps[1],
              userAnswer: ['مَ', 'كْ', 'تَ', 'ب'],
            )
            .isCorrect,
        isTrue,
      );
      expect(
        assembler
            .gradeStep(
              resolvedStep: session.steps[2],
              userAnswer: ['سَلَام', 'كِيفَك'],
            )
            .isCorrect,
        isTrue,
      );
      expect(
        assembler
            .gradeStep(
              resolvedStep: session.steps[3],
              userAnswer: 'lex_ar_lev_ahwe',
            )
            .isCorrect,
        isTrue,
      );
      expect(
        assembler
            .gradeStep(
              resolvedStep: session.steps[4],
              userAnswer: 'مَكْتَب',
            )
            .isCorrect,
        isFalse,
      );
    });

    test('submits FSRS reviews, records XP ledger, and completes active quests', () {
      store.upsertQuest(
        const UserQuestProgress(
          id: 'u1:quest_daily_1',
          userId: 'u1',
          questId: 'quest_daily_1',
          title: 'Daily Arabic Lesson',
          progress: 0,
          target: 1,
          xpReward: 50,
          updatedAtMs: 100,
          deviceId: 'dev_a',
        ),
      );

      final session = assembler.buildLessonSession(
        courseId: 'course_ar_lev_from_fa',
        lessonId: 'lesson_lev_fa_1',
        userId: 'u1',
        nowMs: 2000,
      );

      final (grade, cards) = assembler.submitStepAnswer(
        userId: 'u1',
        deviceId: 'dev_a',
        resolvedStep: session.steps[1],
        userAnswer: ['مَ', 'كْ', 'تَ', 'ب'],
        nowMs: 2000,
        elapsedMs: 2500,
      );
      expect(grade.isCorrect, isTrue);
      expect(grade.suggestedRating, FsrsRating.easy);
      expect(cards.single.reps, 1);
      expect(store.getReviewLogsForUser('u1').length, 1);

      final (xpEntry, quests) = assembler.completeLesson(
        userId: 'u1',
        deviceId: 'dev_a',
        session: session,
        nowMs: 5000,
        bonusXp: 10,
      );
      expect(xpEntry.xpAmount, 30);
      expect(quests.single.status, 'completed');
      expect(store.getTotalXp('u1'), 80);
    });
  });

  group('FsrsEngine math', () {
    const engine = FsrsEngine();

    test('power forgetting curve evaluates to 0.9 when t == S', () {
      expect(
        engine.retrievability(stabilityDays: 10.0, elapsedDays: 10.0),
        closeTo(0.9, 1e-6),
      );
    });

    test('lapse increments lapses and reduces stability', () {
      const card = FsrsCardState(
        cardId: 'c1',
        userId: 'u1',
        lexemeId: 'lex1',
        registerId: 'ar-levantine',
        stability: 12.0,
        difficulty: 5.0,
        reps: 3,
        phase: FsrsCardPhase.review,
        dueAtMs: 1000,
        lastReviewedAtMs: 1000,
        updatedAtMs: 1000,
        deviceId: 'dev_a',
      );
      final (next, _) = engine.review(
        card: card,
        rating: FsrsRating.again,
        nowMs: 1000 + 5 * FsrsEngine.msPerDay,
        deviceId: 'dev_a',
        logId: 'log1',
      );
      expect(next.lapses, 1);
      expect(next.stability, lessThan(card.stability));
      expect(next.phase, FsrsCardPhase.relearning);
    });
  });

  group('AudioResolver & SyncEngine with SupabaseSyncTransport', () {
    test('handles missing -> remote queued -> local ready tiers and retries', () {
      final store = InMemoryBackendStore()..loadFromJsonPack(_loadSamplePack());
      final resolver = AudioResolver(curriculum: store, audioRepo: store);

      final missing = resolver.resolveAudio(
        lexemeId: 'lex_ar_lev_ahwe',
        voiceProfileId: 'hafiz_ar_lev_v1',
        nowMs: 100,
      );
      expect(missing.kind, AudioResolutionKind.missingNeedsSynthesis);
      expect(store.getPendingSynthesisJobs().length, 1);

      store.upsertAudioAsset(
        AudioAssetRecord(
          id: 'aud_1',
          voiceProfileId: 'hafiz_ar_lev_v1',
          lexemeId: 'lex_ar_lev_ahwe',
          textHash: missing.textHash,
          remoteUrl: 'https://cdn.example.com/audio-packs/aud_1.opus',
          updatedAtMs: 200,
        ),
      );

      final remote = resolver.resolveAudio(
        lexemeId: 'lex_ar_lev_ahwe',
        voiceProfileId: 'hafiz_ar_lev_v1',
        nowMs: 250,
        unitId: 'unit_lev_fa_1',
      );
      expect(remote.kind, AudioResolutionKind.remoteStreamAndQueued);
      expect(store.getDownloadQueue(status: AudioDownloadStatus.pending).length, 1);

      final failed = resolver.recordDownloadFailure(
        assetId: 'aud_1',
        errorMessage: 'timeout',
        nowMs: 300,
        maxRetries: 1,
      );
      expect(failed.status, AudioDownloadStatus.failed);

      store.upsertAudioAsset(
        AudioAssetRecord(
          id: 'aud_1',
          voiceProfileId: 'hafiz_ar_lev_v1',
          lexemeId: 'lex_ar_lev_ahwe',
          textHash: missing.textHash,
          remoteUrl: 'https://cdn.example.com/audio-packs/aud_1.opus',
          localPath: '/cache/aud_1.opus',
          updatedAtMs: 400,
        ),
      );

      final local = resolver.resolveAudio(
        lexemeId: 'lex_ar_lev_ahwe',
        voiceProfileId: 'hafiz_ar_lev_v1',
        nowMs: 500,
      );
      expect(local.kind, AudioResolutionKind.localReady);
      expect(local.localPath, '/cache/aud_1.opus');
    });

    test('pushes dirty batches once, resolves LWW conflicts, and preserves localPath', () async {
      final store = InMemoryBackendStore()..loadFromJsonPack(_loadSamplePack());
      final gateway = _FakeSupabaseGateway();
      final transport = SupabaseSyncTransport(gateway: gateway);
      final sync = SyncEngine(userState: store, audioRepo: store);

      store.upsertCard(
        const FsrsCardState(
          cardId: 'card_1',
          userId: 'u1',
          lexemeId: 'lex_ar_lev_maktab',
          registerId: 'ar-levantine',
          stability: 4.0,
          updatedAtMs: 1000,
          deviceId: 'dev_a',
        ),
      );
      store.appendXpEntry(
        const XpLedgerEntry(
          id: 'xp_local_1',
          userId: 'u1',
          sourceType: 'lesson',
          sourceId: 'lesson_lev_fa_1',
          xpAmount: 20,
          earnedAtMs: 1000,
          deviceId: 'dev_a',
        ),
      );
      store.upsertAudioAsset(
        const AudioAssetRecord(
          id: 'aud_local',
          voiceProfileId: 'hafiz_ar_lev_v1',
          lexemeId: 'lex_ar_lev_maktab',
          textHash: 'hash_maktab',
          localPath: '/local/maktab.opus',
          remoteUrl: 'https://cdn.example.com/maktab.opus',
          verifiedByHuman: false,
          updatedAtMs: 900,
        ),
      );

      gateway.tables['audio_assets'] = {
        'aud_local': {
          'id': 'aud_local',
          'voice_profile_id': 'hafiz_ar_lev_v1',
          'lexeme_id': 'lex_ar_lev_maktab',
          'text_hash': 'hash_maktab',
          'remote_url': 'https://cdn.example.com/maktab_v2.opus',
          'duration_ms': 1420,
          'format': 'opus',
          'verified_by_human': true,
          'updated_at_ms': 1500,
        },
      };
      gateway.clockMs = 2000;

      final summary = await sync.syncOnce(
        userId: 'u1',
        deviceId: 'dev_a',
        transport: transport,
        nowMs: 2000,
      );

      expect(summary.pushedCards, 1);
      expect(summary.pushedXp, 1);
      expect(summary.mergedAudioAssets, 1);
      expect(store.getLastPushedAtMs('u1'), 2000);
      expect(store.getLastPulledAtMs('u1'), 2000);

      final asset = store.getAssetById('aud_local');
      expect(asset?.verifiedByHuman, isTrue);
      expect(asset?.localPath, '/local/maktab.opus');
      expect(asset?.durationMs, 1420);

      // Second sync has nothing dirty because cards and XP ledger were marked synced.
      final second = await sync.syncOnce(
        userId: 'u1',
        deviceId: 'dev_a',
        transport: transport,
        nowMs: 2500,
      );
      expect(second.pushedCards, 0);
      expect(second.pushedXp, 0);

      sync.mergeRemoteDelta(
        const SyncDelta(
          serverTimeMs: 3000,
          cards: [
            FsrsCardState(
              cardId: 'card_1',
              userId: 'u1',
              lexemeId: 'lex_ar_lev_maktab',
              registerId: 'ar-levantine',
              stability: 9.0,
              updatedAtMs: 2800,
              deviceId: 'dev_b',
            ),
          ],
        ),
      );
      expect(store.getCardById('card_1')?.stability, 9.0);
    });
  });
}
