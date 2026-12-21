import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/domain/domain.dart';
import '../../../core/localization/bidi_helper.dart';
import '../../../core/providers/tarseen_providers.dart';
import '../../../core/theme/tarseen_theme.dart';
import '../../../core/widgets/language_picker_sheet.dart';
import '../../../models/arabic_models.dart';
import 'mastery_chest_screen.dart';
import '../../lesson_runner/presentation/lesson_runner_screen.dart';

/// Multilingual Duolingo × Brilliant Winding Learning Map.
///
/// Renders any `(targetRegister, bridgeLanguage)` course from [CurriculumRepository],
/// enforcing strict separation between Daily Spoken and Quranic/Formal registers.
class LearningMapView extends ConsumerWidget {
  final ValueChanged<int>? onXpEarned;
  final NativeLanguage? bridgeLanguage;
  final VoidCallback? onOpenLanguagePicker;

  const LearningMapView({
    super.key,
    this.onXpEarned,
    this.bridgeLanguage,
    this.onOpenLanguagePicker,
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
    final units = store.getUnitsForCourse(activeCourse.id);
    // On desktop (> 1024px), the 3 selectors live in the left sidebar of AdaptiveAppShell.
    final showTopSelectors = MediaQuery.sizeOf(context).width <= 1024;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 40),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (showTopSelectors) ...[
                // 3-Button Top Selector Bar: Course · Language · Unit (small/medium displays)
                _PathSelectorBar(
                  courses: courses,
                  activeCourse: activeCourse,
                  register: register,
                  units: units,
                  bridgeLanguage: bridgeLanguage ??
                      NativeLanguage.fromCode(activeCourse.bridgeLanguageCode),
                  store: store,
                  onSelectCourse: (id) {
                    ref.read(tarseenSessionStateProvider.notifier).selectCourse(id);
                  },
                  onTapLanguage: () {
                    if (onOpenLanguagePicker != null) {
                      onOpenLanguagePicker!();
                    } else {
                      showLanguagePickerSheet(
                        context,
                        currentLanguage: bridgeLanguage ??
                            NativeLanguage.fromCode(activeCourse.bridgeLanguageCode),
                        onSelected: (lang) {
                          ref
                              .read(tarseenSessionStateProvider.notifier)
                              .selectBestCourseForBridge(lang.code);
                        },
                      );
                    }
                  },
                ),
                const SizedBox(height: 20),
              ],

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

/// Opens the Course switcher sheet (shared between small-screen top bar & desktop sidebar).
Future<void> showCoursePickerSheet(
  BuildContext context, {
  required List<CourseRecord> courses,
  required CourseRecord activeCourse,
  required InMemoryBackendStore store,
  required ValueChanged<String> onSelectCourse,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: TarseenColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (sheetCtx) {
      return SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: TarseenColors.line,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Row(
                children: [
                  Icon(Icons.menu_book_rounded, color: TarseenColors.primary),
                  SizedBox(width: 8),
                  Text(
                    'Select Course',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      color: TarseenColors.ink,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              for (final course in courses) ...[
                Builder(
                  builder: (_) {
                    final selected = course.id == activeCourse.id;
                    final reg = store.getRegister(course.targetRegisterId);
                    final isDaily = reg?.isDailySpoken ?? false;
                    final bridgeCode = course.bridgeLanguageCode.toUpperCase();
                    final targetSlug = reg?.id ?? course.targetRegisterId;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Material(
                        color: selected
                            ? TarseenColors.primarySoft
                            : TarseenColors.surface2,
                        borderRadius: BorderRadius.circular(16),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(16),
                          onTap: () {
                            Navigator.of(sheetCtx).pop();
                            onSelectCourse(course.id);
                          },
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: selected
                                    ? TarseenColors.primary
                                    : TarseenColors.line,
                              ),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        course.title,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w800,
                                          color: TarseenColors.ink,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Wrap(
                                        spacing: 6,
                                        runSpacing: 4,
                                        children: [
                                          TarseenBadge(
                                            label: isDaily
                                                ? 'Daily Spoken'
                                                : 'Quranic / Formal',
                                            background: TarseenColors.surface,
                                            foreground: TarseenColors.ink2,
                                          ),
                                          TarseenBadge(
                                            label: '$bridgeCode → $targetSlug',
                                            background: TarseenColors.surface,
                                            foreground: TarseenColors.ink,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                if (selected)
                                  const Icon(
                                    Icons.check_circle_rounded,
                                    color: TarseenColors.primary,
                                    size: 22,
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ],
          ),
        ),
      );
    },
  );
}

/// Opens the Unit switcher sheet (shared between small-screen top bar & desktop sidebar).
Future<void> showUnitPickerSheet(
  BuildContext context, {
  required List<UnitRecord> units,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: TarseenColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (sheetCtx) {
      return SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: TarseenColors.line,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Row(
                children: [
                  Icon(Icons.layers_rounded, color: TarseenColors.primary),
                  SizedBox(width: 8),
                  Text(
                    'Course Units',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      color: TarseenColors.ink,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              for (final unit in units)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Material(
                    color: TarseenColors.surface2,
                    borderRadius: BorderRadius.circular(16),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () => Navigator.of(sheetCtx).pop(),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: TarseenColors.line),
                        ),
                        child: Row(
                          children: [
                            TarseenBadge(
                              label: 'UNIT ${unit.orderIndex + 1}',
                              background: TarseenColors.primarySoft,
                              foreground: TarseenColors.onPrimarySoft,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                unit.title,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: TarseenColors.ink,
                                ),
                              ),
                            ),
                            TarseenBadge(
                              label: unit.cefrTag,
                              background: TarseenColors.surface,
                              foreground: TarseenColors.ink2,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      );
    },
  );
}

class _PathSelectorBar extends StatelessWidget {
  final List<CourseRecord> courses;
  final CourseRecord activeCourse;
  final RegisterRecord? register;
  final List<UnitRecord> units;
  final NativeLanguage bridgeLanguage;
  final InMemoryBackendStore store;
  final ValueChanged<String> onSelectCourse;
  final VoidCallback onTapLanguage;

  const _PathSelectorBar({
    required this.courses,
    required this.activeCourse,
    required this.register,
    required this.units,
    required this.bridgeLanguage,
    required this.store,
    required this.onSelectCourse,
    required this.onTapLanguage,
  });

  @override
  Widget build(BuildContext context) {
    final currentUnit = units.isNotEmpty ? units.first : null;
    final unitLabel = currentUnit != null
        ? 'Unit ${currentUnit.orderIndex + 1} · ${currentUnit.cefrTag}'
        : 'Units';

    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: _SelectorPillButton(
        key: const Key('path_unit_selector'),
        icon: Icons.layers_rounded,
        label: unitLabel,
        onTap: () => showUnitPickerSheet(context, units: units),
      ),
    );
  }
}

class _SelectorPillButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _SelectorPillButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: TarseenColors.surface,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: TarseenColors.line),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 17, color: TarseenColors.primary),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: TarseenColors.ink,
                  ),
                ),
              ),
              const SizedBox(width: 2),
              const Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 18,
                color: TarseenColors.ink2,
              ),
            ],
          ),
        ),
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
    final nextLesson = lessons.isEmpty
        ? null
        : lessons.firstWhere(
            (l) => !completedLessonIds.contains(l.id),
            orElse: () => lessons.first,
          );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Unit Header Banner (Stitch Path.html Hero Style)
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: TarseenColors.primary,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              const BoxShadow(
                color: TarseenColors.inverse,
                offset: Offset(0, 4),
                blurRadius: 0,
              ),
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.12),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: TarseenColors.inverse,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            'UNIT ${unit.orderIndex + 1} · ${unit.cefrTag}',
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                              letterSpacing: 0.3,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Directionality(
                          textDirection: BidiHelper.getTextDirection(
                            course.bridgeLanguageCode,
                          ),
                          child: Text(
                            unit.title,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          register?.label ?? 'Master trilateral roots, patterns & daily usage.',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: Colors.white.withValues(alpha: 0.9),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (nextLesson != null) ...[
                    const SizedBox(width: 14),
                    Container(
                      decoration: BoxDecoration(
                        color: TarseenColors.surface,
                        borderRadius: BorderRadius.circular(999),
                        boxShadow: const [
                          BoxShadow(
                            color: TarseenColors.inverse,
                            offset: Offset(0, 3),
                            blurRadius: 0,
                          ),
                        ],
                      ),
                      child: Material(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(999),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(999),
                          onTap: () => onStartLesson(nextLesson),
                          child: const Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 12,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.play_arrow_rounded,
                                  size: 20,
                                  color: TarseenColors.ink,
                                ),
                                SizedBox(width: 4),
                                Text(
                                  'START',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w800,
                                    color: TarseenColors.ink,
                                    letterSpacing: 0.4,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Unit Progress',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    '$completedCount / ${lessons.length} nodes · ${(progress * 100).round()}%',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 9,
                  backgroundColor: TarseenColors.inverse.withValues(alpha: 0.3),
                  valueColor: const AlwaysStoppedAnimation(
                    TarseenColors.surface,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),

        // Section Header (Stitch Path.html lines 193-196)
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Unit ${unit.orderIndex + 1} Winding Path',
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                color: TarseenColors.ink,
              ),
            ),
            Text(
              '${lessons.length + (lessons.isNotEmpty ? 1 : 0)} nodes',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: TarseenColors.ink2,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),

        // True Circular S-Curve Duolingo × Brilliant Winding Path with Bezier Painter
        _WindingSCurvePath(
          unitNumber: unit.orderIndex + 1,
          courseTitle: register?.label ?? course.title,
          bridgeLangCode: course.bridgeLanguageCode,
          lessons: lessons,
          completedLessonIds: completedLessonIds,
          onStartLesson: onStartLesson,
          onOpenChest: () => Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => MasteryChestScreen(
                unitNumber: unit.orderIndex + 1,
                courseTitle: register?.label ?? course.title,
                completedCount: completedCount,
                totalCount: lessons.length,
                onContinue: nextLesson != null
                    ? () => onStartLesson(nextLesson)
                    : null,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _WindingSCurvePath extends StatelessWidget {
  final int unitNumber;
  final String courseTitle;
  final String bridgeLangCode;
  final List<LessonRecord> lessons;
  final Set<String> completedLessonIds;
  final ValueChanged<LessonRecord> onStartLesson;
  final VoidCallback onOpenChest;

  const _WindingSCurvePath({
    required this.unitNumber,
    required this.courseTitle,
    required this.bridgeLangCode,
    required this.lessons,
    required this.completedLessonIds,
    required this.onStartLesson,
    required this.onOpenChest,
  });

  @override
  Widget build(BuildContext context) {
    final totalNodes = lessons.length + (lessons.isNotEmpty ? 1 : 0);
    if (totalNodes == 0) return const SizedBox.shrink();

    const rowHeight = 138.0;
    const chestHeight = 148.0;
    final totalHeight = (lessons.length * rowHeight) + chestHeight;
    final activeIndex = lessons.indexWhere((l) => !completedLessonIds.contains(l.id));

    double offsetFor(int index) {
      if (index == lessons.length) return 0.0; // Chest centered
      return index.isEven ? -52.0 : 52.0;
    }

    double centerYFor(int index) {
      if (index == lessons.length) {
        return (lessons.length * rowHeight) + 64.0;
      }
      return (index * rowHeight) + 56.0;
    }

    return Center(
      child: SizedBox(
        width: 340,
        height: totalHeight,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Smooth cubic Bezier S-curve connector painted behind nodes
            Positioned.fill(
              child: CustomPaint(
                painter: _SCurveConnectorPainter(
                  nodeCount: totalNodes,
                  activeIndex: activeIndex,
                  centerX: 170.0,
                  offsetFor: offsetFor,
                  centerYFor: centerYFor,
                ),
              ),
            ),

            // Stepping-stone Lesson Nodes (Duolingo × Brilliant style)
            for (int i = 0; i < lessons.length; i++)
              Positioned(
                top: i * rowHeight,
                left: 0,
                right: 0,
                child: Transform.translate(
                  offset: Offset(offsetFor(i), 0),
                  child: Center(
                    child: _SteppingStoneNode(
                      lesson: lessons[i],
                      bridgeLangCode: bridgeLangCode,
                      isCompleted: completedLessonIds.contains(lessons[i].id),
                      isActive: i == activeIndex,
                      isUnlocked: completedLessonIds.contains(lessons[i].id) ||
                          i == 0 ||
                          completedLessonIds.contains(lessons[i - 1].id),
                      onTap: () => onStartLesson(lessons[i]),
                    ),
                  ),
                ),
              ),

            // Final Golden Mastery Chest Pedestal
            Positioned(
              top: lessons.length * rowHeight,
              left: 0,
              right: 0,
              child: Center(
                child: _ChestPedestalNode(
                  unitNumber: unitNumber,
                  unlocked: activeIndex == -1 && lessons.isNotEmpty,
                  onTap: onOpenChest,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SCurveConnectorPainter extends CustomPainter {
  final int nodeCount;
  final int activeIndex;
  final double centerX;
  final double Function(int) offsetFor;
  final double Function(int) centerYFor;

  const _SCurveConnectorPainter({
    required this.nodeCount,
    required this.activeIndex,
    required this.centerX,
    required this.offsetFor,
    required this.centerYFor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (nodeCount < 2) return;

    final solidPaint = Paint()
      ..color = TarseenColors.primary
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final dashedPaint = Paint()
      ..color = TarseenColors.line
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    for (int i = 0; i < nodeCount - 1; i++) {
      final p0 = Offset(centerX + offsetFor(i), centerYFor(i));
      final p3 = Offset(centerX + offsetFor(i + 1), centerYFor(i + 1));
      final midY = (p0.dy + p3.dy) / 2;

      final path = Path()
        ..moveTo(p0.dx, p0.dy)
        ..cubicTo(p0.dx, midY, p3.dx, midY, p3.dx, p3.dy);

      final isCompletedSegment = activeIndex == -1 || i < activeIndex;
      if (isCompletedSegment) {
        canvas.drawPath(path, solidPaint);
      } else {
        for (final metric in path.computeMetrics()) {
          double dist = 0;
          const dashLen = 10.0;
          const gapLen = 10.0;
          while (dist < metric.length) {
            final end = (dist + dashLen).clamp(0.0, metric.length);
            canvas.drawPath(metric.extractPath(dist, end), dashedPaint);
            dist += dashLen + gapLen;
          }
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _SCurveConnectorPainter old) {
    return old.nodeCount != nodeCount || old.activeIndex != activeIndex;
  }
}

class _SteppingStoneNode extends StatelessWidget {
  final LessonRecord lesson;
  final String bridgeLangCode;
  final bool isCompleted;
  final bool isActive;
  final bool isUnlocked;
  final VoidCallback onTap;

  const _SteppingStoneNode({
    required this.lesson,
    required this.bridgeLangCode,
    required this.isCompleted,
    required this.isActive,
    required this.isUnlocked,
    required this.onTap,
  });

  bool get _isDiscovery => lesson.lessonType == 'concept';
  bool get _isStory => lesson.lessonType == 'story';

  IconData get _icon {
    if (isCompleted) return Icons.check_rounded;
    if (!isUnlocked) return Icons.lock_rounded;
    return switch (lesson.lessonType) {
      'concept' => Icons.hub_rounded,
      'story' => Icons.menu_book_rounded,
      'drill' => Icons.fitness_center_rounded,
      'roleplay' => Icons.record_voice_over_rounded,
      _ => Icons.star_rounded,
    };
  }

  @override
  Widget build(BuildContext context) {
    final badgeText = isActive
        ? 'ACTIVE'
        : _isDiscovery
            ? 'DISCOVERY'
            : _isStory
                ? 'STORY'
                : lesson.lessonType.toUpperCase();

    final badgeBg = isActive
        ? TarseenColors.inverse
        : _isDiscovery
            ? TarseenColors.secondary
            : TarseenColors.primarySoft;
    final badgeFg = isActive
        ? Colors.white
        : TarseenColors.ink;

    final nodeBg = isCompleted
        ? TarseenColors.primary
        : _isDiscovery && isUnlocked
            ? TarseenColors.secondary
            : isActive
                ? TarseenColors.primary
                : _isStory && isUnlocked
                    ? TarseenColors.surface
                    : TarseenColors.surface2;

    final nodeLip = isCompleted || isActive
        ? TarseenColors.inverse
        : _isDiscovery && isUnlocked
            ? TarseenColors.ink
            : _isStory && isUnlocked
                ? TarseenColors.primary
                : TarseenColors.line;

    final iconColor = (isCompleted || isActive)
        ? Colors.white
        : isUnlocked
            ? TarseenColors.ink
            : TarseenColors.ink2;

    final isRoundedSquare = _isDiscovery;
    final nodeSize = isActive ? 72.0 : 64.0;

    return GestureDetector(
      onTap: isUnlocked ? onTap : null,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(
              color: badgeBg,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(
                color: _isStory && !isActive
                    ? TarseenColors.primary
                    : Colors.transparent,
              ),
            ),
            child: Text(
              badgeText,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w800,
                color: badgeFg,
                letterSpacing: 0.4,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Container(
            width: nodeSize + (isActive ? 14 : 8),
            height: nodeSize + (isActive ? 14 : 8),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: isRoundedSquare ? BoxShape.rectangle : BoxShape.circle,
              borderRadius:
                  isRoundedSquare ? BorderRadius.circular(20) : null,
              color: isActive
                  ? TarseenColors.primarySoft
                  : (isCompleted
                      ? TarseenColors.primarySoft
                      : Colors.transparent),
            ),
            child: Container(
              width: nodeSize,
              height: nodeSize,
              decoration: BoxDecoration(
                color: nodeBg,
                shape: isRoundedSquare ? BoxShape.rectangle : BoxShape.circle,
                borderRadius:
                    isRoundedSquare ? BorderRadius.circular(16) : null,
                border: Border.all(
                  color: _isStory && isUnlocked && !isActive
                      ? TarseenColors.primary
                      : (isUnlocked ? nodeLip : TarseenColors.line),
                  width: _isStory && isUnlocked && !isActive ? 2 : 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: nodeLip,
                    offset: const Offset(0, 4),
                    blurRadius: 0,
                  ),
                ],
              ),
              child: Icon(_icon, size: isActive ? 32 : 28, color: iconColor),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            constraints: const BoxConstraints(maxWidth: 210),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: TarseenColors.surface,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(
                color: isActive ? TarseenColors.primary : TarseenColors.line,
                width: isActive ? 2 : 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Directionality(
              textDirection: BidiHelper.getTextDirection(bridgeLangCode),
              child: Text(
                lesson.title,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: isUnlocked ? TarseenColors.ink : TarseenColors.ink2,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChestPedestalNode extends StatelessWidget {
  final int unitNumber;
  final bool unlocked;
  final VoidCallback onTap;

  const _ChestPedestalNode({
    required this.unitNumber,
    required this.unlocked,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(
              color: TarseenColors.tertiary,
              borderRadius: BorderRadius.circular(999),
            ),
            child: const Text(
              'MASTERY CHEST',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w800,
                color: Colors.white,
                letterSpacing: 0.4,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: TarseenColors.tertiary,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: unlocked ? TarseenColors.inverse : TarseenColors.surface,
                width: 3,
              ),
              boxShadow: const [
                BoxShadow(
                  color: TarseenColors.inverse,
                  offset: Offset(0, 4),
                  blurRadius: 0,
                ),
              ],
            ),
            child: const Icon(
              Icons.workspace_premium_rounded,
              color: Colors.white,
              size: 36,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
            decoration: BoxDecoration(
              color: TarseenColors.surface,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: TarseenColors.line),
            ),
            child: Text(
              'Unit $unitNumber Mastery Chest',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: TarseenColors.ink,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

