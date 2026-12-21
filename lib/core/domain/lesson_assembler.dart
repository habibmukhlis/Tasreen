/// Pure-Dart domain models and assembler for polymorphic Duolingo x Brilliant lessons.
/// Decoupled from Flutter widgets so it can be unit-tested independently.
library lesson_assembler;

enum StepType { conceptCard, rootBuilder, wordBank, listening, kalaamWeave }

class ResolvedStep {
  final String id;
  final int orderIndex;
  final StepType stepType;
  final Map<String, dynamic> payload;
  final bool isFsrsReview;

  const ResolvedStep({
    required this.id,
    required this.orderIndex,
    required this.stepType,
    required this.payload,
    this.isFsrsReview = false,
  });
}

class LessonSession {
  final String lessonId;
  final String targetRegisterId;
  final String bridgeLanguageCode;
  final int xpReward;
  final List<ResolvedStep> steps;

  const LessonSession({
    required this.lessonId,
    required this.targetRegisterId,
    required this.bridgeLanguageCode,
    required this.xpReward,
    required this.steps,
  });
}

class LessonAssembler {
  /// Assembles a lesson session by sorting raw steps and injecting up to
  /// [maxReviewInjection] due FSRS review steps for retention.
  LessonSession assemble({
    required String lessonId,
    required String targetRegisterId,
    required String bridgeLanguageCode,
    required int xpReward,
    required List<ResolvedStep> lessonSteps,
    List<ResolvedStep> dueFsrsSteps = const [],
    int maxReviewInjection = 2,
  }) {
    final sorted = [...lessonSteps]
      ..sort((a, b) => a.orderIndex.compareTo(b.orderIndex));

    final seenIds = <String>{for (final s in sorted) s.id};
    final limit = maxReviewInjection < 0 ? 0 : maxReviewInjection;
    final injected = <ResolvedStep>[];
    for (final step in dueFsrsSteps) {
      if (injected.length >= limit) break;
      if (seenIds.add(step.id)) {
        injected.add(step);
      }
    }

    final nextOrderBase = sorted.isEmpty ? 0 : sorted.last.orderIndex + 1;
    final combined = <ResolvedStep>[
      ...sorted,
      for (var i = 0; i < injected.length; i++)
        ResolvedStep(
          id: injected[i].id,
          orderIndex: nextOrderBase + i,
          stepType: injected[i].stepType,
          payload: injected[i].payload,
          isFsrsReview: true,
        ),
    ];

    return LessonSession(
      lessonId: lessonId,
      targetRegisterId: targetRegisterId,
      bridgeLanguageCode: bridgeLanguageCode,
      xpReward: xpReward,
      steps: combined,
    );
  }
}
