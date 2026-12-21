import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/domain/domain.dart';
import '../../../core/localization/bidi_helper.dart';
import '../../../core/providers/tarseen_providers.dart';
import '../../../core/theme/tarseen_theme.dart';
import '../../lesson_runner/presentation/lesson_runner_screen.dart';

/// Multilingual Duolingo × Brilliant Winding Learning Map.
///
/// Renders any `(targetRegister, bridgeLanguage)` course from [CurriculumRepository],
/// enforcing strict separation between Daily Spoken and Quranic/Formal registers.
class LearningMapView extends ConsumerWidget {
  final ValueChanged<int>? onXpEarned;

  const LearningMapView({
    super.key,
    this.onXpEarned,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final store = ref.watch(backendStoreProvider);
    final assembler = ref.watch(lessonAssemblerProvider);
    final sessionState = ref.watch(tarseenSessionStateProvider);

    final courses = store.getCourses();
    if (courses.isEmpty) {
      return const Center(child: Text('No published courses available yet.'));
    }

    final activeCourse = store.getCourse(sessionState.activeCourseId) ?? courses.first;
    final register = store.getRegister(activeCourse.targetRegisterId);
    final targetLang = register != null ? store.getLanguage(register.languageCode) : null;
    final bridgeLang = store.getLanguage(activeCourse.bridgeLanguageCode);
    final units = store.getUnitsForCourse(activeCourse.id);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 40),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Multilingual Course & Register Switcher Card
              _CourseSwitcherCard(
                courses: courses,
                activeCourse: activeCourse,
                register: register,
                targetLang: targetLang,
                bridgeLang: bridgeLang,
                store: store,
                onSelectCourse: (id) {
                  ref.read(tarseenSessionStateProvider.notifier).selectCourse(id);
                },
              ),
              const SizedBox(height: 20),

              // Units + Winding Lesson Path
              for (final unit in units) ...[
                _UnitSection(
                  course: activeCourse,
                  register: register,
                  unit: unit,
                  lessons: store.getLessonsForUnit(unit.id),
                  completedLessonIds: sessionState.completedLessonIds,
                  onStartLesson: (lesson) async {
                    final nowMs = DateTime.now().toUtc().millisecondsSinceEpoch;
                    final lessonSession = assembler.buildLessonSession(
                      courseId: activeCourse.id,
                      lessonId: lesson.id,
                      userId: kTarseenDefaultUserId,
                      nowMs: nowMs,
                    );
                    if (!context.mounted) return;
                    final earnedXp = await Navigator.of(context).push<int>(
                      MaterialPageRoute(
                        builder: (_) => LessonRunnerScreen(
                          session: lessonSession,
                        ),
                      ),
                    );
                    if (earnedXp != null && earnedXp > 0) {
                      onXpEarned?.call(earnedXp);
                    }
                  },
                ),
                const SizedBox(height: 24),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _CourseSwitcherCard extends StatelessWidget {
  final List<CourseRecord> courses;
  final CourseRecord activeCourse;
  final RegisterRecord? register;
  final LanguageRecord? targetLang;
  final LanguageRecord? bridgeLang;
  final InMemoryBackendStore store;
  final ValueChanged<String> onSelectCourse;

  const _CourseSwitcherCard({
    required this.courses,
    required this.activeCourse,
    required this.register,
    required this.targetLang,
    required this.bridgeLang,
    required this.store,
    required this.onSelectCourse,
  });

  @override
  Widget build(BuildContext context) {
    final isDaily = register?.isDailySpoken ?? false;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: TarseenColors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: TarseenColors.line),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              TarseenBadge(
                label: isDaily ? 'Daily Spoken Track' : 'Quranic / Formal Track',
                background: isDaily
                    ? TarseenColors.primarySoft
                    : TarseenColors.secondary.withValues(alpha: 0.25),
                foreground: TarseenColors.ink,
                icon: isDaily ? Icons.forum_rounded : Icons.menu_book_rounded,
              ),
              if (bridgeLang != null && targetLang != null)
                TarseenBadge(
                  label: '${bridgeLang!.nameNative} → ${targetLang!.nameNative}',
                  background: TarseenColors.surface2,
                  foreground: TarseenColors.ink,
                  icon: Icons.translate_rounded,
                ),
            ],
          ),
          const SizedBox(height: 10),
          Directionality(
            textDirection: BidiHelper.getTextDirection(activeCourse.bridgeLanguageCode),
            child: Text(
              activeCourse.title,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ),
          if (register != null) ...[
            const SizedBox(height: 4),
            Text(
              'Register isolated: ${register!.label}',
              style: const TextStyle(fontSize: 13, color: TarseenColors.ink2),
            ),
          ],
          const SizedBox(height: 14),
          const Text(
            'SWITCH COURSE & REGISTER',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: TarseenColors.ink2,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: courses.map((course) {
                final selected = course.id == activeCourse.id;
                final reg = store.getRegister(course.targetRegisterId);
                final bridgeCode = course.bridgeLanguageCode.toUpperCase();
                final targetSlug = reg?.id ?? course.targetRegisterId;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    selected: selected,
                    selectedColor: TarseenColors.primarySoft,
                    backgroundColor: TarseenColors.surface2,
                    side: BorderSide(
                      color: selected ? TarseenColors.primary : TarseenColors.line,
                    ),
                    label: Text(
                      '$bridgeCode → $targetSlug',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: selected ? TarseenColors.onPrimarySoft : TarseenColors.ink2,
                      ),
                    ),
                    onSelected: (_) => onSelectCourse(course.id),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _UnitSection extends StatelessWidget {
  final CourseRecord course;
  final RegisterRecord? register;
  final UnitRecord unit;
  final List<LessonRecord> lessons;
  final Set<String> completedLessonIds;
  final ValueChanged<LessonRecord> onStartLesson;

  const _UnitSection({
    required this.course,
    required this.register,
    required this.unit,
    required this.lessons,
    required this.completedLessonIds,
    required this.onStartLesson,
  });

  @override
  Widget build(BuildContext context) {
    final completedCount =
        lessons.where((l) => completedLessonIds.contains(l.id)).length;
    final progress = lessons.isEmpty ? 0.0 : completedCount / lessons.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Unit Header Banner
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: TarseenColors.primary,
            borderRadius: BorderRadius.circular(22),
            border: const Border(
              bottom: BorderSide(color: TarseenColors.inverse, width: 4),
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            'UNIT ${unit.orderIndex + 1} · ${unit.cefrTag}',
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Directionality(
                      textDirection:
                          BidiHelper.getTextDirection(course.bridgeLanguageCode),
                      child: Text(
                        unit.title,
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '$completedCount/${lessons.length}',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 6),
                  SizedBox(
                    width: 68,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 7,
                        backgroundColor: Colors.white.withValues(alpha: 0.28),
                        valueColor: const AlwaysStoppedAnimation(
                          TarseenColors.primarySoft,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Winding Lesson Nodes
        Column(
          children: List.generate(lessons.length, (i) {
            final lesson = lessons[i];
            final isCompleted = completedLessonIds.contains(lesson.id);
            final previousCompleted =
                i == 0 || completedLessonIds.contains(lessons[i - 1].id);
            final isUnlocked = isCompleted || previousCompleted;
            final xShift = math.sin(i * 1.15) * 44.0;

            return Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: Transform.translate(
                offset: Offset(xShift, 0),
                child: _LessonNodeCard(
                  lesson: lesson,
                  bridgeLangCode: course.bridgeLanguageCode,
                  isCompleted: isCompleted,
                  isUnlocked: isUnlocked,
                  onTap: isUnlocked ? () => onStartLesson(lesson) : null,
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}

class _LessonNodeCard extends StatelessWidget {
  final LessonRecord lesson;
  final String bridgeLangCode;
  final bool isCompleted;
  final bool isUnlocked;
  final VoidCallback? onTap;

  const _LessonNodeCard({
    required this.lesson,
    required this.bridgeLangCode,
    required this.isCompleted,
    required this.isUnlocked,
    required this.onTap,
  });

  IconData get _icon => switch (lesson.lessonType) {
        'concept' => Icons.lightbulb_rounded,
        'drill' => Icons.fitness_center_rounded,
        'story' => Icons.menu_book_rounded,
        'roleplay' => Icons.record_voice_over_rounded,
        'checkpoint' => Icons.emoji_events_rounded,
        _ => Icons.star_rounded,
      };

  @override
  Widget build(BuildContext context) {
    final bg = isCompleted
        ? TarseenColors.success
        : (isUnlocked ? TarseenColors.primary : TarseenColors.surface2);
    final bottomBorder = isCompleted
        ? const Color(0xFF14532D)
        : (isUnlocked ? TarseenColors.inverse : TarseenColors.line);
    final iconColor = (isCompleted || isUnlocked)
        ? Colors.white
        : TarseenColors.ink2;

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 420),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: TarseenColors.surface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: isUnlocked ? TarseenColors.primary : TarseenColors.line,
              width: isUnlocked && !isCompleted ? 2 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: bg,
                  shape: BoxShape.circle,
                  border: Border(
                    bottom: BorderSide(color: bottomBorder, width: 4),
                  ),
                ),
                child: Icon(
                  isCompleted ? Icons.check_rounded : _icon,
                  color: iconColor,
                  size: 26,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        TarseenBadge(
                          label: lesson.lessonType.toUpperCase(),
                          background: TarseenColors.surface2,
                          foreground: TarseenColors.ink2,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '+${lesson.xpReward} XP',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: TarseenColors.tertiary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Directionality(
                      textDirection: BidiHelper.getTextDirection(bridgeLangCode),
                      child: Text(
                        lesson.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: TarseenColors.ink,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                isUnlocked ? Icons.play_arrow_rounded : Icons.lock_outline_rounded,
                color: isUnlocked ? TarseenColors.primary : TarseenColors.ink2,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
