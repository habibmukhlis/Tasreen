import 'package:flutter/material.dart';
import '../../models/arabic_models.dart';
import '../domain/domain.dart';
import '../theme/tarseen_theme.dart';

enum CourseLevel {
  foundation(
    'Foundation',
    'Start from the Alif alphabet, script & Sarf basics',
    Icons.abc_rounded,
  ),
  intermediate(
    'Intermediate',
    'Everyday expressions, core roots & guided reading',
    Icons.eco_rounded,
  ),
  advanced(
    'Advanced',
    'Contextual stories, complex patterns & fluency',
    Icons.auto_stories_rounded,
  );

  final String title;
  final String subtitle;
  final IconData icon;
  const CourseLevel(this.title, this.subtitle, this.icon);
}

/// Interactive Course + Native Language + Starting Level setup sheet.
///
/// Progress is isolated per `(courseId, bridgeLanguage)` key so switching
/// languages or courses never overwrites existing learner progress.
Future<void> showCourseSetupSheet(
  BuildContext context, {
  required List<CourseRecord> courses,
  required CourseRecord activeCourse,
  required NativeLanguage currentLanguage,
  required InMemoryBackendStore store,
  required void Function(
    CourseRecord selectedCourse,
    NativeLanguage selectedLanguage,
    CourseLevel selectedLevel,
  ) onConfirmed,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: TarseenColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (sheetCtx) => _CourseSetupContent(
      courses: courses,
      activeCourse: activeCourse,
      currentLanguage: currentLanguage,
      store: store,
      onConfirmed: (course, lang, level) {
        Navigator.of(sheetCtx).pop();
        onConfirmed(course, lang, level);
      },
    ),
  );
}

class _CourseSetupContent extends StatefulWidget {
  final List<CourseRecord> courses;
  final CourseRecord activeCourse;
  final NativeLanguage currentLanguage;
  final InMemoryBackendStore store;
  final void Function(
    CourseRecord selectedCourse,
    NativeLanguage selectedLanguage,
    CourseLevel selectedLevel,
  ) onConfirmed;

  const _CourseSetupContent({
    required this.courses,
    required this.activeCourse,
    required this.currentLanguage,
    required this.store,
    required this.onConfirmed,
  });

  @override
  State<_CourseSetupContent> createState() => _CourseSetupContentState();
}

class _CourseSetupContentState extends State<_CourseSetupContent> {
  late String _selectedRegisterId = widget.activeCourse.targetRegisterId;
  late NativeLanguage _selectedLanguage = widget.currentLanguage;
  CourseLevel _selectedLevel = CourseLevel.foundation;

  List<RegisterRecord> get _uniqueRegisters {
    final seen = <String>{};
    final out = <RegisterRecord>[];
    for (final c in widget.courses) {
      if (seen.add(c.targetRegisterId)) {
        final r = widget.store.getRegister(c.targetRegisterId);
        if (r != null) out.add(r);
      }
    }
    return out;
  }

  CourseRecord _resolveCourse() {
    // Prefer exact (targetRegisterId, bridgeLanguage) pair so progress never collides.
    for (final c in widget.courses) {
      if (c.targetRegisterId == _selectedRegisterId &&
          c.bridgeLanguageCode == _selectedLanguage.code) {
        return c;
      }
    }
    // Otherwise fall back to the first course for the selected target register.
    for (final c in widget.courses) {
      if (c.targetRegisterId == _selectedRegisterId) return c;
    }
    return widget.activeCourse;
  }

  @override
  Widget build(BuildContext context) {
    final registers = _uniqueRegisters;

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
                Icon(Icons.school_rounded, color: TarseenColors.primary),
                SizedBox(width: 8),
                Text(
                  'Course, Language & Level',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: TarseenColors.ink,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            const Text(
              'Each course keeps its own separate progress so switching never overwrites your work.',
              style: TextStyle(fontSize: 12, color: TarseenColors.ink2),
            ),
            const SizedBox(height: 16),

            // 1. Target Course (no native language mixed in)
            const Text(
              '1. COURSE',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                color: TarseenColors.ink2,
                letterSpacing: 0.8,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final reg in registers)
                  ChoiceChip(
                    selected: _selectedRegisterId == reg.id,
                    selectedColor: TarseenColors.primarySoft,
                    backgroundColor: TarseenColors.surface2,
                    side: BorderSide(
                      color: _selectedRegisterId == reg.id
                          ? TarseenColors.primary
                          : TarseenColors.line,
                    ),
                    label: Text(
                      reg.label,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: _selectedRegisterId == reg.id
                            ? TarseenColors.onPrimarySoft
                            : TarseenColors.ink,
                      ),
                    ),
                    onSelected: (_) =>
                        setState(() => _selectedRegisterId = reg.id),
                  ),
              ],
            ),
            const SizedBox(height: 16),

            // 2. Native / Bridge Language
            const Text(
              '2. LEARN USING (NATIVE LANGUAGE)',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                color: TarseenColors.ink2,
                letterSpacing: 0.8,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final lang in NativeLanguage.values)
                  ChoiceChip(
                    selected: _selectedLanguage == lang,
                    selectedColor: TarseenColors.primarySoft,
                    backgroundColor: TarseenColors.surface2,
                    side: BorderSide(
                      color: _selectedLanguage == lang
                          ? TarseenColors.primary
                          : TarseenColors.line,
                    ),
                    label: Text(
                      lang.displayName,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: _selectedLanguage == lang
                            ? TarseenColors.onPrimarySoft
                            : TarseenColors.ink,
                      ),
                    ),
                    onSelected: (_) => setState(() => _selectedLanguage = lang),
                  ),
              ],
            ),
            const SizedBox(height: 16),

            // 3. Starting Level (including Foundation: Alif + Sarf)
            const Text(
              '3. STARTING LEVEL',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                color: TarseenColors.ink2,
                letterSpacing: 0.8,
              ),
            ),
            const SizedBox(height: 8),
            for (final level in CourseLevel.values)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Material(
                  color: _selectedLevel == level
                      ? TarseenColors.primarySoft
                      : TarseenColors.surface2,
                  borderRadius: BorderRadius.circular(16),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () => setState(() => _selectedLevel = level),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 11,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: _selectedLevel == level
                              ? TarseenColors.primary
                              : TarseenColors.line,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            level.icon,
                            size: 20,
                            color: _selectedLevel == level
                                ? TarseenColors.primary
                                : TarseenColors.ink2,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  level.title,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w800,
                                    color: TarseenColors.ink,
                                  ),
                                ),
                                Text(
                                  level.subtitle,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: TarseenColors.ink2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (_selectedLevel == level)
                            const Icon(
                              Icons.check_circle_rounded,
                              color: TarseenColors.primary,
                              size: 20,
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 10),
            TactileButton(
              label: 'Continue',
              icon: Icons.arrow_forward_rounded,
              expand: true,
              onPressed: () {
                final resolved = _resolveCourse();
                widget.onConfirmed(resolved, _selectedLanguage, _selectedLevel);
              },
            ),
          ],
        ),
      ),
    );
  }
}
