import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../database/seed/seed_v2_data.dart';
import '../domain/domain.dart';

const String kTarseenDefaultUserId = 'local_default_user';
const String kTarseenDefaultDeviceId = 'local_device';

/// In-memory v2 curriculum, audio, and learner state store hydrated offline from [SeedV2Data].
final backendStoreProvider = Provider<InMemoryBackendStore>((ref) {
  final store = InMemoryBackendStore();
  store.loadFromJsonPack(SeedV2Data.toJsonPack());
  final nowMs = DateTime.now().toUtc().millisecondsSinceEpoch;
  for (final q in SeedV2Data.defaultQuests) {
    store.upsertQuest(
      UserQuestProgress(
        id: '$kTarseenDefaultUserId:${q.questId}',
        userId: kTarseenDefaultUserId,
        questId: q.questId,
        title: q.title,
        badge: q.badge,
        target: q.target,
        xpReward: q.xpReward,
        updatedAtMs: nowMs,
        deviceId: kTarseenDefaultDeviceId,
      ),
    );
  }
  return store;
});

final audioResolverProvider = Provider<AudioResolver>((ref) {
  final store = ref.watch(backendStoreProvider);
  return AudioResolver(curriculum: store, audioRepo: store);
});

final lessonAssemblerProvider = Provider<LessonAssembler>((ref) {
  final store = ref.watch(backendStoreProvider);
  final audio = ref.watch(audioResolverProvider);
  return LessonAssembler(
    curriculum: store,
    userState: store,
    audioResolver: audio,
  );
});

class TarseenSessionState {
  final String activeCourseId;
  final Set<String> completedLessonIds;
  final int earnedSessionXp;
  final int revision;

  const TarseenSessionState({
    required this.activeCourseId,
    this.completedLessonIds = const {},
    this.earnedSessionXp = 0,
    this.revision = 0,
  });

  TarseenSessionState copyWith({
    String? activeCourseId,
    Set<String>? completedLessonIds,
    int? earnedSessionXp,
    int? revision,
  }) {
    return TarseenSessionState(
      activeCourseId: activeCourseId ?? this.activeCourseId,
      completedLessonIds: completedLessonIds ?? this.completedLessonIds,
      earnedSessionXp: earnedSessionXp ?? this.earnedSessionXp,
      revision: revision ?? this.revision,
    );
  }
}

class TarseenSessionNotifier extends Notifier<TarseenSessionState> {
  @override
  TarseenSessionState build() {
    final store = ref.watch(backendStoreProvider);
    final courses = store.getCourses();
    final initialId = courses.isNotEmpty
        ? courses.first.id
        : 'course_ar_lev_from_fa';
    return TarseenSessionState(activeCourseId: initialId);
  }

  void selectCourse(String courseId) {
    state = state.copyWith(
      activeCourseId: courseId,
      revision: state.revision + 1,
    );
  }

  /// Switches to the first published course authored in [bridgeLanguageCode], if one exists.
  void selectBestCourseForBridge(String bridgeLanguageCode) {
    final store = ref.read(backendStoreProvider);
    final matching = store.getCourses(bridgeLanguageCode: bridgeLanguageCode);
    if (matching.isNotEmpty) {
      selectCourse(matching.first.id);
    }
  }

  (XpLedgerEntry, List<UserQuestProgress>) completeLesson({
    required LessonSession session,
    int bonusXp = 0,
  }) {
    final assembler = ref.read(lessonAssemblerProvider);
    final nowMs = DateTime.now().toUtc().millisecondsSinceEpoch;
    final (xpEntry, updatedQuests) = assembler.completeLesson(
      userId: kTarseenDefaultUserId,
      deviceId: kTarseenDefaultDeviceId,
      session: session,
      nowMs: nowMs,
      bonusXp: bonusXp,
    );
    final store = ref.read(backendStoreProvider);
    state = state.copyWith(
      completedLessonIds: {...state.completedLessonIds, session.lesson.id},
      earnedSessionXp: store.getTotalXp(kTarseenDefaultUserId),
      revision: state.revision + 1,
    );
    return (xpEntry, updatedQuests);
  }
}

final tarseenSessionStateProvider =
    NotifierProvider<TarseenSessionNotifier, TarseenSessionState>(
  TarseenSessionNotifier.new,
);
