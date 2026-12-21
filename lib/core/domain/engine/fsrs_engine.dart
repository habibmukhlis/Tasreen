import 'dart:math' as math;
import '../models/curriculum_models.dart';

/// Deterministic FSRS-style spaced-repetition scheduler.
///
/// Uses the FSRS power forgetting curve:
///   R(t, S) = (1 + F * t / S)^C, with F = 19/81 and C = -0.5
/// so that R(S, S) == 0.9 exactly.
class FsrsEngine {
  static const int msPerMinute = 60 * 1000;
  static const int msPerDay = 24 * 60 * 60 * 1000;

  static const double _factor = 19.0 / 81.0;
  static const double _decay = -0.5;
  static const double _minStability = 0.4;
  static const double _minDifficulty = 1.0;
  static const double _maxDifficulty = 10.0;

  const FsrsEngine();

  double initialStability(FsrsRating rating) => switch (rating) {
        FsrsRating.again => 0.4,
        FsrsRating.hard => 1.2,
        FsrsRating.good => 3.1,
        FsrsRating.easy => 15.6,
      };

  double initialDifficulty(FsrsRating rating) => switch (rating) {
        FsrsRating.again => 7.2,
        FsrsRating.hard => 6.4,
        FsrsRating.good => 5.0,
        FsrsRating.easy => 3.2,
      };

  double retrievability({
    required double stabilityDays,
    required double elapsedDays,
  }) {
    if (stabilityDays <= 0) return 0.0;
    final t = math.max(0.0, elapsedDays);
    return math.pow(1.0 + (_factor * t / stabilityDays), _decay).toDouble();
  }

  int nextIntervalDays({
    required double stabilityDays,
    double desiredRetention = 0.9,
  }) {
    final s = math.max(_minStability, stabilityDays);
    final r = desiredRetention.clamp(0.7, 0.98);
    final raw = (s / _factor) * (math.pow(r, 1.0 / _decay).toDouble() - 1.0);
    return raw.round().clamp(1, 36500);
  }

  FsrsRating suggestRating({
    required bool isCorrect,
    required int elapsedMs,
    int fastThresholdMs = 3500,
    int slowThresholdMs = 12000,
  }) {
    if (!isCorrect) return FsrsRating.again;
    if (elapsedMs <= fastThresholdMs) return FsrsRating.easy;
    if (elapsedMs >= slowThresholdMs) return FsrsRating.hard;
    return FsrsRating.good;
  }

  (FsrsCardState, FsrsReviewLogEntry) review({
    required FsrsCardState card,
    required FsrsRating rating,
    required int nowMs,
    required String deviceId,
    required String logId,
    int durationMs = 0,
    double desiredRetention = 0.9,
  }) {
    final log = FsrsReviewLogEntry(
      logId: logId,
      cardId: card.cardId,
      userId: card.userId,
      rating: rating,
      reviewedAtMs: nowMs,
      durationMs: durationMs,
      deviceId: deviceId,
      isSynced: false,
    );

    if (card.phase == FsrsCardPhase.isNew || card.reps == 0) {
      final s = initialStability(rating);
      final d = initialDifficulty(rating);
      final isAgain = rating == FsrsRating.again;
      final isHard = rating == FsrsRating.hard;
      final scheduledDays = isAgain ? 0 : (isHard ? 1 : nextIntervalDays(stabilityDays: s, desiredRetention: desiredRetention));
      final dueAtMs = isAgain ? nowMs + 10 * msPerMinute : nowMs + scheduledDays * msPerDay;

      final updated = card.copyWith(
        stability: s,
        difficulty: d,
        elapsedDays: 0,
        scheduledDays: scheduledDays,
        reps: card.reps + 1,
        lapses: card.lapses,
        phase: (isAgain || isHard) ? FsrsCardPhase.learning : FsrsCardPhase.review,
        dueAtMs: dueAtMs,
        lastReviewedAtMs: nowMs,
        updatedAtMs: nowMs,
        deviceId: deviceId,
        isSynced: false,
      );
      return (updated, log);
    }

    final elapsedDaysFloat = card.lastReviewedAtMs > 0
        ? math.max(0.0, (nowMs - card.lastReviewedAtMs) / msPerDay)
        : 0.0;
    final elapsedDays = elapsedDaysFloat.floor();
    final safeStability = math.max(_minStability, card.stability);
    final r = retrievability(
      stabilityDays: safeStability,
      elapsedDays: elapsedDaysFloat,
    );

    if (rating == FsrsRating.again) {
      final newDifficulty =
          (card.difficulty + 1.0).clamp(_minDifficulty, _maxDifficulty);
      final newStability = math.max(_minStability, safeStability * 0.25);
      final updated = card.copyWith(
        stability: newStability,
        difficulty: newDifficulty,
        elapsedDays: elapsedDays,
        scheduledDays: 0,
        reps: card.reps + 1,
        lapses: card.lapses + 1,
        phase: FsrsCardPhase.relearning,
        dueAtMs: nowMs + 10 * msPerMinute,
        lastReviewedAtMs: nowMs,
        updatedAtMs: nowMs,
        deviceId: deviceId,
        isSynced: false,
      );
      return (updated, log);
    }

    final deltaD = -0.6 * (rating.value - 3);
    final newDifficulty = (0.9 * (card.difficulty + deltaD) + 0.1 * 5.0)
        .clamp(_minDifficulty, _maxDifficulty);

    final mult = switch (rating) {
      FsrsRating.hard => 1.2,
      FsrsRating.good => 1.0,
      FsrsRating.easy => 1.3,
      FsrsRating.again => 1.0,
    };

    final gain = 1.0 +
        math.exp(0.8) *
            (11.0 - newDifficulty) *
            math.pow(safeStability, -0.2).toDouble() *
            (math.exp(0.9 * (1.0 - r)) - 1.0) *
            mult;

    final newStability = math.max(_minStability, safeStability * gain);
    final scheduledDays = nextIntervalDays(
      stabilityDays: newStability,
      desiredRetention: desiredRetention,
    );

    final updated = card.copyWith(
      stability: newStability,
      difficulty: newDifficulty,
      elapsedDays: elapsedDays,
      scheduledDays: scheduledDays,
      reps: card.reps + 1,
      phase: FsrsCardPhase.review,
      dueAtMs: nowMs + scheduledDays * msPerDay,
      lastReviewedAtMs: nowMs,
      updatedAtMs: nowMs,
      deviceId: deviceId,
      isSynced: false,
    );
    return (updated, log);
  }

  List<FsrsCardState> selectDueCards(
    Iterable<FsrsCardState> cards, {
    required int nowMs,
    String? registerId,
    int limit = 10,
  }) {
    final due = cards
        .where((c) => c.dueAtMs <= nowMs)
        .where((c) => registerId == null || c.registerId == registerId)
        .toList()
      ..sort((a, b) => a.dueAtMs.compareTo(b.dueAtMs));
    if (due.length <= limit) return due;
    return due.sublist(0, limit);
  }
}
