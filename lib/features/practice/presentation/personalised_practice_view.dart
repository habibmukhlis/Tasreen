import 'package:flutter/material.dart';
import '../../../core/database/app_database.dart';
import '../../../core/theme/tarseen_theme.dart';
import '../../../models/arabic_models.dart';
import '../../root_lab/presentation/root_lab_view.dart';
import 'stitch_drill_session_screen.dart';

/// Pure-Dart implementation matching the Stitch "Personalized Practice" screen.
///
/// Uses the exact Zest / Tarseen palette (`#538900`, `#D7F3C2`, `#1C3400`,
/// `#F2F9ED`, `#FDFFFB`, `#E7F2DF`, `#1A260E`, `#586251`, `#D8E0D1`) with
/// responsive 1-column mobile / 2-column tablet+desktop grids.
class PersonalisedPracticeView extends StatelessWidget {
  final AppDatabase database;
  final NativeLanguage bridgeLanguage;
  final int totalXp;
  final VoidCallback? onOpenStories;

  const PersonalisedPracticeView({
    super.key,
    required this.database,
    required this.bridgeLanguage,
    required this.totalXp,
    this.onOpenStories,
  });

  void _openSandbox(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => Scaffold(
          backgroundColor: TarseenColors.background,
          appBar: AppBar(
            backgroundColor: TarseenColors.surface,
            surfaceTintColor: Colors.transparent,
            title: const Text(
              'Practice Hub',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                color: TarseenColors.ink,
              ),
            ),
            bottom: const PreferredSize(
              preferredSize: Size.fromHeight(1),
              child: Divider(height: 1, thickness: 1, color: TarseenColors.line),
            ),
          ),
          body: RootLabView(
            database: database,
            bridgeLanguage: bridgeLanguage,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
      child: Center(
        child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1024),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Dark Inverse Stat Tile Summary
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: TarseenColors.inverse,
                        borderRadius: BorderRadius.circular(28),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.08),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Vocabulary Mastery Goal',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white.withValues(alpha: 0.9),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Wrap(
                                  crossAxisAlignment: WrapCrossAlignment.end,
                                  spacing: 8,
                                  children: [
                                    Text(
                                      _formatNumber(totalXp > 0 ? totalXp : 1250),
                                      style: const TextStyle(
                                        fontSize: 34,
                                        fontWeight: FontWeight.w800,
                                        color: Colors.white,
                                        height: 1.05,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(bottom: 4),
                                      child: Text(
                                        'of 500 goal',
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white.withValues(alpha: 0.85),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: TarseenColors.primary,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Icon(
                              Icons.auto_awesome_rounded,
                              color: Colors.white,
                              size: 26,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Section Title
                    const Text(
                      'Recommendations & Skills',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: TarseenColors.ink,
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Responsive 1-col / 2-col Cards Grid
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final twoCol = constraints.maxWidth >= 680;
                        final cardWidth = twoCol
                            ? (constraints.maxWidth - 16) / 2
                            : constraints.maxWidth;

                        final cards = [
                          _SkillCardData(
                            icon: Icons.translate_rounded,
                            iconBg: TarseenColors.primarySoft,
                            iconColor: TarseenColors.onPrimarySoft,
                            title: 'Vocabulary Review',
                            subtitle: 'Match pairs, flashcards & root drills',
                            progressLabel: '22 / 25 words reviewed',
                            progressValue: 22 / 25,
                            buttonLabel: 'Review',
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => const StitchDrillSessionScreen(
                                  initialDrill: StitchDrillKind.matchPairs,
                                ),
                              ),
                            ),
                          ),
                          _SkillCardData(
                            icon: Icons.menu_book_rounded,
                            iconBg: TarseenColors.secondary,
                            iconColor: TarseenColors.onSecondary,
                            title: 'Grammar Tracker',
                            subtitle: 'Sentence builder & fill in the blanks',
                            progressLabel: '22 / 25 words reviewed',
                            progressValue: 22 / 25,
                            buttonLabel: 'Review',
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => const StitchDrillSessionScreen(
                                  initialDrill: StitchDrillKind.sentenceBuilder,
                                ),
                              ),
                            ),
                          ),
                          _SkillCardData(
                            icon: Icons.headphones_rounded,
                            iconBg: TarseenColors.tertiary,
                            iconColor: Colors.white,
                            title: 'Reading & Listening',
                            subtitle: 'Stories, dialogues & audio drills',
                            progressLabel: '22 / 25 words reviewed',
                            progressValue: 22 / 25,
                            buttonLabel: 'Explore',
                            onPressed: onOpenStories ?? () => _openSandbox(context),
                          ),
                          _SkillCardData(
                            icon: Icons.style_rounded,
                            iconBg: TarseenColors.primarySoft,
                            iconColor: TarseenColors.onPrimarySoft,
                            title: 'Flashcards & Root Lab',
                            subtitle: 'Flip cards, timed match & morphology',
                            progressLabel: '22 / 25 words reviewed',
                            progressValue: 22 / 25,
                            buttonLabel: 'Explore',
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => const StitchDrillSessionScreen(
                                  initialDrill: StitchDrillKind.flashcards,
                                ),
                              ),
                            ),
                          ),
                        ];

                        return Wrap(
                          spacing: 16,
                          runSpacing: 16,
                          children: [
                            for (final data in cards)
                              SizedBox(
                                width: cardWidth,
                                child: _SkillActionCard(data: data),
                              ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
  }

  static String _formatNumber(int value) {
    final s = value.toString();
    final buf = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write(',');
      buf.write(s[i]);
    }
    return buf.toString();
  }
}

class _SkillCardData {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String subtitle;
  final String progressLabel;
  final double progressValue;
  final String buttonLabel;
  final VoidCallback onPressed;

  const _SkillCardData({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.progressLabel,
    required this.progressValue,
    required this.buttonLabel,
    required this.onPressed,
  });
}

class _SkillActionCard extends StatelessWidget {
  final _SkillCardData data;

  const _SkillActionCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: TarseenColors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: TarseenColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: data.iconBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(data.icon, size: 22, color: data.iconColor),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data.title,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: TarseenColors.ink,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      data.subtitle,
                      style: const TextStyle(
                        fontSize: 13,
                        color: TarseenColors.ink2,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Daily Progress',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: TarseenColors.ink2,
                ),
              ),
              Text(
                data.progressLabel,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: TarseenColors.ink,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: data.progressValue,
              minHeight: 10,
              backgroundColor: TarseenColors.surface2,
              valueColor: const AlwaysStoppedAnimation(TarseenColors.primary),
            ),
          ),
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerRight,
            child: TactileButton(
              label: data.buttonLabel,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              onPressed: data.onPressed,
            ),
          ),
        ],
      ),
    );
  }
}
