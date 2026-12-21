import '../models/curriculum_models.dart';
import '../repositories/backend_repositories.dart';
import 'audio_resolver.dart';
import 'fsrs_engine.dart';

/// Assembles immutable LessonSessions, grades step responses deterministically,
/// updates FSRS cards, appends XP events, and advances matching active quests.
class LessonAssembler {
  final CurriculumRepository curriculum;
  final UserStateRepository userState;
  final AudioResolver? audioResolver;
  final FsrsEngine fsrs;

  const LessonAssembler({
    required this.curriculum,
    required this.userState,
    this.audioResolver,
    this.fsrs = const FsrsEngine(),
  });

  LessonSession buildLessonSession({
    required String courseId,
    required String lessonId,
    required String userId,
    required int nowMs,
    int maxInjectedReviews = 2,
    String? preferredVoiceProfileId,
  }) {
    final course = curriculum.getCourse(courseId);
    if (course == null) {
      throw StateError('Unknown courseId: $courseId');
    }
    final register = curriculum.getRegister(course.targetRegisterId);
    if (register == null) {
      throw StateError('Unknown targetRegisterId: ${course.targetRegisterId}');
    }
    final bridge = curriculum.getLanguage(course.bridgeLanguageCode);
    if (bridge == null) {
      throw StateError('Unknown bridgeLanguageCode: ${course.bridgeLanguageCode}');
    }
    final lesson = curriculum.getLesson(lessonId);
    if (lesson == null) {
      throw StateError('Unknown lessonId: $lessonId');
    }

    final rawSteps = curriculum.getStepsForLesson(lessonId);
    final resolvedSteps = <ResolvedLessonStep>[];
    final coveredLexemeIds = <String>{};

    final voiceProfileId = preferredVoiceProfileId ??
        _defaultVoiceProfileId(course.targetRegisterId);

    for (final step in rawSteps) {
      final lexemeIds = _extractLexemeIds(step.payload);
      final lexemes = <LexemeRecord>[];
      final glosses = <String, String>{};
      final audioMap = <String, AudioResolutionResult>{};

      for (final lexemeId in lexemeIds) {
        final lexeme = curriculum.getLexeme(lexemeId);
        if (lexeme == null) continue;
        // Enforce strict register isolation so classical/dialect items never silently mix.
        if (lexeme.registerId != course.targetRegisterId) {
          throw StateError(
            'Register mismatch in step ${step.id}: lexeme ${lexeme.id} '
            'belongs to ${lexeme.registerId}, expected ${course.targetRegisterId}.',
          );
        }
        coveredLexemeIds.add(lexeme.id);
        lexemes.add(lexeme);
        glosses[lexeme.id] = lexeme.glossFor(course.bridgeLanguageCode);
        if (audioResolver != null && voiceProfileId != null) {
          audioMap[lexeme.id] = audioResolver!.resolveAudio(
            lexemeId: lexeme.id,
            voiceProfileId: voiceProfileId,
            nowMs: nowMs,
            unitId: lesson.unitId,
          );
        }
      }

      GrammarExplanationRecord? grammar;
      final ruleKey = step.payload['rule_key'];
      if (ruleKey is String && ruleKey.isNotEmpty) {
        grammar = curriculum.getGrammarExplanation(
          targetRegisterId: course.targetRegisterId,
          bridgeLanguageCode: course.bridgeLanguageCode,
          ruleKey: ruleKey,
        );
      }

      resolvedSteps.add(
        ResolvedLessonStep(
          step: step,
          lexemes: lexemes,
          bridgeGlosses: glosses,
          grammarExplanation: grammar,
          audioResolutions: audioMap,
        ),
      );
    }

    if (maxInjectedReviews > 0) {
      final dueCards = fsrs.selectDueCards(
        userState.getCardsForUser(userId, registerId: course.targetRegisterId),
        nowMs: nowMs,
        registerId: course.targetRegisterId,
        limit: maxInjectedReviews + coveredLexemeIds.length,
      );

      var injected = 0;
      for (final card in dueCards) {
        if (injected >= maxInjectedReviews) break;
        if (coveredLexemeIds.contains(card.lexemeId)) continue;
        final lexeme = curriculum.getLexeme(card.lexemeId);
        if (lexeme == null) continue;

        final audioMap = <String, AudioResolutionResult>{};
        if (audioResolver != null && voiceProfileId != null) {
          audioMap[lexeme.id] = audioResolver!.resolveAudio(
            lexemeId: lexeme.id,
            voiceProfileId: voiceProfileId,
            nowMs: nowMs,
            unitId: lesson.unitId,
            priority: 15,
          );
        }

        final synthStep = LessonStepRecord(
          id: 'review_${card.cardId}_$nowMs',
          lessonId: lesson.id,
          orderIndex: resolvedSteps.length,
          stepType: LessonStepType.listening,
          payload: {
            'prompt': 'Quick recall',
            'lexeme_ids': [lexeme.id],
            'correct_answer': lexeme.glossFor(course.bridgeLanguageCode),
            'correct_lexeme_id': lexeme.id,
          },
        );

        resolvedSteps.add(
          ResolvedLessonStep(
            step: synthStep,
            lexemes: [lexeme],
            bridgeGlosses: {lexeme.id: lexeme.glossFor(course.bridgeLanguageCode)},
            audioResolutions: audioMap,
            isInjectedReview: true,
            sourceCardId: card.cardId,
          ),
        );
        coveredLexemeIds.add(lexeme.id);
        injected++;
      }
    }

    return LessonSession(
      course: course,
      targetRegister: register,
      bridgeLanguage: bridge,
      lesson: lesson,
      steps: resolvedSteps,
    );
  }

  StepGradeResult gradeStep({
    required ResolvedLessonStep resolvedStep,
    required Object? userAnswer,
    int elapsedMs = 4000,
  }) {
    final step = resolvedStep.step;
    final payload = step.payload;

    switch (step.stepType) {
      case LessonStepType.conceptCard:
        return StepGradeResult(
          isCorrect: true,
          feedbackKey: 'concept_acknowledged',
          expectedAnswer: null,
          suggestedRating: FsrsRating.good,
          elapsedMs: elapsedMs,
        );

      case LessonStepType.wordBank:
        final expected = _toStringList(payload['correct_order']);
        final actual = _toStringList(userAnswer);
        final ok = expected.isNotEmpty && _listEquals(expected, actual);
        return StepGradeResult(
          isCorrect: ok,
          feedbackKey: ok ? 'correct_order' : 'incorrect_order',
          expectedAnswer: expected,
          suggestedRating: fsrs.suggestRating(isCorrect: ok, elapsedMs: elapsedMs),
          elapsedMs: elapsedMs,
        );

      case LessonStepType.rootBuilder:
        final expected = _toStringList(payload['expected_slots']);
        final actual = _toStringList(userAnswer);
        final ok = expected.isNotEmpty && _listEquals(expected, actual);
        return StepGradeResult(
          isCorrect: ok,
          feedbackKey: ok ? 'root_matched' : 'root_mismatch',
          expectedAnswer: expected,
          suggestedRating: fsrs.suggestRating(isCorrect: ok, elapsedMs: elapsedMs),
          elapsedMs: elapsedMs,
        );

      case LessonStepType.listening:
        final expectedId = payload['correct_lexeme_id'] as String?;
        final expectedText = payload['correct_answer'] as String?;
        final actualStr = userAnswer is String ? userAnswer.trim() : '';
        final matchesId = expectedId != null && actualStr == expectedId;
        final matchesText = expectedText != null &&
            actualStr.toLowerCase() == expectedText.trim().toLowerCase();
        final ok = matchesId || matchesText;
        return StepGradeResult(
          isCorrect: ok,
          feedbackKey: ok ? 'listening_correct' : 'listening_incorrect',
          expectedAnswer: expectedText ?? expectedId,
          suggestedRating: fsrs.suggestRating(isCorrect: ok, elapsedMs: elapsedMs),
          elapsedMs: elapsedMs,
        );

      case LessonStepType.kalaamWeave:
        final expected = payload['correct_option'];
        final actualStr = userAnswer is String ? userAnswer.trim() : '';
        final ok = expected is String &&
            actualStr.toLowerCase() == expected.trim().toLowerCase();
        return StepGradeResult(
          isCorrect: ok,
          feedbackKey: ok ? 'weave_correct' : 'weave_incorrect',
          expectedAnswer: expected,
          suggestedRating: fsrs.suggestRating(isCorrect: ok, elapsedMs: elapsedMs),
          elapsedMs: elapsedMs,
        );
    }
  }

  /// Grades a step and persists FSRS updates + review log entries for targeted lexemes.
  (StepGradeResult, List<FsrsCardState>) submitStepAnswer({
    required String userId,
    required String deviceId,
    required ResolvedLessonStep resolvedStep,
    required Object? userAnswer,
    required int nowMs,
    int elapsedMs = 4000,
    FsrsRating? overrideRating,
    String Function()? idGenerator,
  }) {
    final grade = gradeStep(
      resolvedStep: resolvedStep,
      userAnswer: userAnswer,
      elapsedMs: elapsedMs,
    );
    final rating = overrideRating ?? grade.suggestedRating;
    final updatedCards = <FsrsCardState>[];
    final nextId = idGenerator ?? () => '${resolvedStep.step.id}_${nowMs}_${updatedCards.length}';

    for (final lexeme in resolvedStep.lexemes) {
      final existing = userState.getCardByLexeme(userId, lexeme.id) ??
          FsrsCardState(
            cardId: 'card_${userId}_${lexeme.id}',
            userId: userId,
            lexemeId: lexeme.id,
            registerId: lexeme.registerId,
            updatedAtMs: nowMs,
            deviceId: deviceId,
          );

      final (updated, log) = fsrs.review(
        card: existing,
        rating: rating,
        nowMs: nowMs,
        deviceId: deviceId,
        logId: 'log_${nextId()}',
        durationMs: elapsedMs,
      );
      userState.upsertCard(updated);
      userState.appendReviewLog(log);
      updatedCards.add(updated);
    }

    return (grade, updatedCards);
  }

  /// Awards lesson XP and increments all active quests for the user.
  (XpLedgerEntry, List<UserQuestProgress>) completeLesson({
    required String userId,
    required String deviceId,
    required LessonSession session,
    required int nowMs,
    int bonusXp = 0,
    String? xpEventId,
  }) {
    final entry = XpLedgerEntry(
      id: xpEventId ?? 'xp_${userId}_${session.lesson.id}_$nowMs',
      userId: userId,
      sourceType: 'lesson',
      sourceId: session.lesson.id,
      xpAmount: session.lesson.xpReward + bonusXp,
      earnedAtMs: nowMs,
      deviceId: deviceId,
      isSynced: false,
    );
    userState.appendXpEntry(entry);

    final updatedQuests = <UserQuestProgress>[];
    for (final quest in userState.getQuestsForUser(userId)) {
      if (quest.status != 'active') continue;
      if (quest.expiresAtMs > 0 && nowMs > quest.expiresAtMs) continue;

      final nextProgress = (quest.progress + 1).clamp(0, quest.target);
      final completed = nextProgress >= quest.target;
      final nextQuest = quest.copyWith(
        progress: nextProgress,
        status: completed ? 'completed' : 'active',
        updatedAtMs: nowMs,
        deviceId: deviceId,
        isSynced: false,
      );
      userState.upsertQuest(nextQuest);
      updatedQuests.add(nextQuest);

      if (completed) {
        userState.appendXpEntry(
          XpLedgerEntry(
            id: 'xp_quest_${quest.id}_$nowMs',
            userId: userId,
            sourceType: 'quest',
            sourceId: quest.questId,
            xpAmount: quest.xpReward,
            earnedAtMs: nowMs,
            deviceId: deviceId,
            isSynced: false,
          ),
        );
      }
    }

    return (entry, updatedQuests);
  }

  String? _defaultVoiceProfileId(String registerId) {
    final resolver = audioResolver;
    if (resolver == null) return null;
    final profiles = resolver.audioRepo.getVoiceProfilesForRegister(registerId);
    return profiles.isNotEmpty ? profiles.first.id : null;
  }

  List<String> _extractLexemeIds(Map<String, dynamic> payload) {
    final raw = payload['lexeme_ids'];
    if (raw is List) {
      return raw.whereType<String>().toList();
    }
    final single = payload['lexeme_id'];
    if (single is String) return [single];
    return const [];
  }

  List<String> _toStringList(Object? value) {
    if (value is List) {
      return value.map((e) => e.toString().trim()).toList();
    }
    return const [];
  }

  bool _listEquals(List<String> a, List<String> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}
