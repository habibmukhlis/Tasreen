import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers/league_provider.dart';
import '../../../core/providers/tarseen_providers.dart';
import '../../../core/theme/tarseen_theme.dart';
import '../../../models/arabic_models.dart';

/// Opens the Stitch-aligned "More" popup drawer containing:
/// Profile, Learning Journey (stats), and Settings.
Future<void> showMorePopupDrawer(
  BuildContext context, {
  required NativeLanguage bridgeLanguage,
  required int dailyStreak,
  required int totalXp,
  required VoidCallback onChangeBridgeLanguage,
  required VoidCallback onToggleDirection,
}) {
  final screenWidth = MediaQuery.of(context).size.width;
  final isCompact = screenWidth < 600;
  final isRtl = Directionality.of(context) == TextDirection.rtl;

  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Dismiss More menu',
    barrierColor: Colors.black.withValues(alpha: 0.28),
    transitionDuration: const Duration(milliseconds: 180),
    pageBuilder: (dialogCtx, _, __) {
      return SafeArea(
        child: Align(
          alignment: isCompact
              ? Alignment.bottomCenter
              : (isRtl ? Alignment.bottomRight : Alignment.bottomLeft),
          child: Padding(
            padding: isCompact
                // Anchors directly ABOVE the bottom NavigationBar (~80px height).
                ? const EdgeInsets.fromLTRB(12, 12, 12, 88)
                // Anchors right beside the tablet NavigationRail (~80px width).
                : EdgeInsets.fromLTRB(isRtl ? 16 : 88, 16, isRtl ? 88 : 16, 16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 380),
              child: Material(
                color: TarseenColors.surface,
                elevation: 16,
                shadowColor: Colors.black.withValues(alpha: 0.18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                  side: const BorderSide(color: TarseenColors.line),
                ),
                clipBehavior: Clip.antiAlias,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Row(
                        children: [
                          Text(
                            'More',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: TarseenColors.ink,
                            ),
                          ),
                          Spacer(),
                          TarseenBadge(
                            label: 'Tarseen · ترصين',
                            background: TarseenColors.primarySoft,
                            foreground: TarseenColors.onPrimarySoft,
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      // Account Profile Summary matching Stitch More Menu & Settings
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: TarseenColors.surface2,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: TarseenColors.line),
                        ),
                        child: Row(
                          children: [
                            const CircleAvatar(
                              radius: 22,
                              backgroundColor: TarseenColors.primarySoft,
                              child: Icon(
                                Icons.person_rounded,
                                color: TarseenColors.primary,
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const TarseenBadge(
                                    label: 'PRO ACTIVE',
                                    background: TarseenColors.primarySoft,
                                    foreground: TarseenColors.onPrimarySoft,
                                  ),
                                  const SizedBox(height: 4),
                                  const Text(
                                    'Arabic Learner',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w800,
                                      color: TarseenColors.ink,
                                    ),
                                  ),
                                  Text(
                                    'Streak Master · $dailyStreak days · $totalXp XP',
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: TarseenColors.ink2,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      _MoreDrawerTile(
                        icon: Icons.insights_rounded,
                        iconBg: TarseenColors.secondary,
                        iconColor: TarseenColors.onSecondary,
                        title: 'Learning Journey',
                        subtitle: 'XP milestones, mastery stats & review trends',
                        onTap: () {
                          Navigator.of(dialogCtx).pop();
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => LearningJourneyScreen(
                                bridgeLanguage: bridgeLanguage,
                                dailyStreak: dailyStreak,
                                totalXp: totalXp,
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 10),
                      _MoreDrawerTile(
                        icon: Icons.settings_rounded,
                        iconBg: TarseenColors.surface2,
                        iconColor: TarseenColors.ink,
                        title: 'Settings',
                        subtitle:
                            'Daily goal, reminders, voice speed & languages',
                        onTap: () {
                          Navigator.of(dialogCtx).pop();
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => StitchSettingsScreen(
                                bridgeLanguage: bridgeLanguage,
                                dailyStreak: dailyStreak,
                                totalXp: totalXp,
                                onChangeBridgeLanguage: () {
                                  Navigator.of(context).pop();
                                  onChangeBridgeLanguage();
                                },
                                onToggleDirection: onToggleDirection,
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    },
    transitionBuilder: (_, anim, __, child) {
      final curved = CurvedAnimation(parent: anim, curve: Curves.easeOutCubic);
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.08),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        ),
      );
    },
  );
}

class _MoreDrawerTile extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _MoreDrawerTile({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: TarseenColors.surface2,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: TarseenColors.line),
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: iconColor, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: TarseenColors.ink,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 12,
                        color: TarseenColors.ink2,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                color: TarseenColors.ink2,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Stats & progress screen titled "Learning Journey".
class LearningJourneyScreen extends ConsumerWidget {
  final NativeLanguage bridgeLanguage;
  final int dailyStreak;
  final int totalXp;

  const LearningJourneyScreen({
    super.key,
    required this.bridgeLanguage,
    required this.dailyStreak,
    required this.totalXp,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sessionState = ref.watch(tarseenSessionStateProvider);
    final completedLessons = sessionState.completedLessonIds.length;

    return Scaffold(
      backgroundColor: TarseenColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 840),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      if (Navigator.of(context).canPop())
                        IconButton(
                          tooltip: 'Back',
                          onPressed: () => Navigator.of(context).pop(),
                          icon: const Icon(
                            Icons.arrow_back_rounded,
                            color: TarseenColors.ink,
                          ),
                        ),
                      const Text(
                        'Learning Journey',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: TarseenColors.ink,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: TarseenColors.inverse,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Active Track · ${bridgeLanguage.code.toUpperCase()}',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Colors.white.withValues(alpha: 0.85),
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Your Learning Journey',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: TarseenColors.primary,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.insights_rounded,
                          color: Colors.white,
                          size: 26,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    _StatTile(
                      icon: Icons.local_fire_department_rounded,
                      iconColor: TarseenColors.warning,
                      value: '$dailyStreak days',
                      label: 'Daily Streak',
                    ),
                    _StatTile(
                      icon: Icons.bolt_rounded,
                      iconColor: TarseenColors.primary,
                      value: '$totalXp XP',
                      label: 'Total XP',
                    ),
                    _StatTile(
                      icon: Icons.check_circle_rounded,
                      iconColor: TarseenColors.success,
                      value: '$completedLessons',
                      label: 'Lessons Done',
                    ),
                    const _StatTile(
                      icon: Icons.hub_rounded,
                      iconColor: TarseenColors.secondary,
                      value: '10 roots',
                      label: 'Roots Tracked',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String value;
  final String label;

  const _StatTile({
    required this.icon,
    required this.iconColor,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: TarseenColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: TarseenColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor, size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: TarseenColors.ink,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: TarseenColors.ink2,
            ),
          ),
        ],
      ),
    );
  }
}

class ProfileScreen extends ConsumerWidget {
  final NativeLanguage bridgeLanguage;
  final int dailyStreak;
  final int totalXp;
  final VoidCallback onChangeBridgeLanguage;
  final VoidCallback onToggleDirection;

  const ProfileScreen({
    super.key,
    required this.bridgeLanguage,
    required this.dailyStreak,
    required this.totalXp,
    required this.onChangeBridgeLanguage,
    required this.onToggleDirection,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final league = ref.watch(leagueStandingsProvider);
    final me = league.currentUser;
    final topRivals = league.topRivals(count: 2);
    return Scaffold(
      backgroundColor: TarseenColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1024),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final wide = constraints.maxWidth >= 780;

                final leftColumn = Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: TarseenColors.surface,
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(color: TarseenColors.line),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.08),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: TarseenColors.primarySoft,
                              border: Border.all(
                                color: TarseenColors.primary,
                                width: 2,
                              ),
                            ),
                            child: const Icon(
                              Icons.person_rounded,
                              color: TarseenColors.primary,
                              size: 26,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Tariq Al-Masri',
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w800,
                                    color: TarseenColors.ink,
                                  ),
                                ),
                                Text(
                                  '${bridgeLanguage.displayName} Bridge · Level 4 Learner',
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: TarseenColors.ink2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            tooltip: 'Edit Profile',
                            onPressed: () {
                              showDialog<void>(
                                context: context,
                                builder: (dlgCtx) => AlertDialog(
                                  backgroundColor: TarseenColors.surface,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(24),
                                  ),
                                  title: const Text(
                                    'Edit Profile',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w800,
                                      color: TarseenColors.ink,
                                    ),
                                  ),
                                  content: const Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      TextField(
                                        decoration: InputDecoration(
                                          labelText: 'Display Name',
                                          hintText: 'Tariq Al-Masri',
                                          border: OutlineInputBorder(),
                                        ),
                                      ),
                                      SizedBox(height: 12),
                                      TextField(
                                        decoration: InputDecoration(
                                          labelText: 'Learning Bio',
                                          hintText: 'Building daily Arabic fluency',
                                          border: OutlineInputBorder(),
                                        ),
                                      ),
                                    ],
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.of(dlgCtx).pop(),
                                      child: const Text('Cancel'),
                                    ),
                                    FilledButton(
                                      onPressed: () =>
                                          Navigator.of(dlgCtx).pop(),
                                      child: const Text('Save'),
                                    ),
                                  ],
                                ),
                              );
                            },
                            icon: const Icon(
                              Icons.edit_outlined,
                              color: TarseenColors.ink,
                            ),
                          ),
                          IconButton(
                            tooltip: 'Settings',
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => StitchSettingsScreen(
                                    bridgeLanguage: bridgeLanguage,
                                    dailyStreak: dailyStreak,
                                    totalXp: totalXp,
                                    onChangeBridgeLanguage:
                                        onChangeBridgeLanguage,
                                    onToggleDirection: onToggleDirection,
                                  ),
                                ),
                              );
                            },
                            icon: const Icon(
                              Icons.settings_rounded,
                              color: TarseenColors.ink,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: TarseenColors.surface2,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.local_fire_department_rounded,
                                    size: 18,
                                    color: TarseenColors.warning,
                                  ),
                                  const SizedBox(width: 6),
                                  Flexible(
                                    child: Text(
                                      '$dailyStreak Day Streak',
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: TarseenColors.ink,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: TarseenColors.surface2,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.bolt_rounded,
                                    size: 18,
                                    color: TarseenColors.tertiary,
                                  ),
                                  const SizedBox(width: 6),
                                  Flexible(
                                    child: Text(
                                      '$totalXp Total XP',
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: TarseenColors.ink,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      // Dark Inverse Sapphire Division Card
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: TarseenColors.inverse,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'League Standings · ${league.timeRemaining}',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white.withValues(alpha: 0.85),
                                  ),
                                ),
                                TarseenBadge(
                                  label: league.isInPromotionZone
                                      ? 'Promotion Zone'
                                      : 'Safe Zone',
                                  background: TarseenColors.primarySoft,
                                  foreground: TarseenColors.onPrimarySoft,
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Text(
                              league.divisionName,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              league.promotionSubtitle,
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.white.withValues(alpha: 0.88),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Divider(
                              height: 1,
                              color: Colors.white.withValues(alpha: 0.2),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        me.ordinalRank,
                                        style: const TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.w800,
                                          color: Colors.white,
                                        ),
                                      ),
                                      Text(
                                        'Current Rank',
                                        style: TextStyle(
                                          fontSize: 11,
                                          color: Colors.white
                                              .withValues(alpha: 0.85),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${(league.participants.first.weeklyXp - me.weeklyXp).clamp(0, 999999)} XP',
                                        style: const TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.w800,
                                          color: Colors.white,
                                        ),
                                      ),
                                      Text(
                                        'XP Behind 1st',
                                        style: TextStyle(
                                          fontSize: 11,
                                          color: Colors.white
                                              .withValues(alpha: 0.85),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: TactileButton(
                              label: 'Language',
                              icon: Icons.translate_rounded,
                              onPressed: () {
                                if (Navigator.of(context).canPop()) {
                                  Navigator.of(context).pop();
                                }
                                onChangeBridgeLanguage();
                              },
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TactileButton(
                              label: 'RTL / LTR',
                              icon: Icons.swap_horiz_rounded,
                              variant: TactileButtonVariant.secondary,
                              onPressed: onToggleDirection,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );

                final rightColumn = Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // XP Earned This Week Bar Chart Card (tappable -> Learning Journey)
                    Material(
                      color: TarseenColors.surface,
                      borderRadius: BorderRadius.circular(24),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(24),
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => LearningJourneyScreen(
                                bridgeLanguage: bridgeLanguage,
                                dailyStreak: dailyStreak,
                                totalXp: totalXp,
                              ),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(color: TarseenColors.line),
                          ),
                          child: const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'XP Earned This Week',
                                        style: TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.w800,
                                          color: TarseenColors.ink,
                                        ),
                                      ),
                                      Text(
                                        'Dec 14 - Dec 20',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: TarseenColors.ink2,
                                        ),
                                      ),
                                    ],
                                  ),
                                  TarseenBadge(
                                    label: '480 XP',
                                    background: TarseenColors.primarySoft,
                                    foreground: TarseenColors.onPrimarySoft,
                                  ),
                                ],
                              ),
                              SizedBox(height: 18),
                              SizedBox(
                                height: 136,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    _WeeklyBar(
                                      day: 'M',
                                      height: 44,
                                      color: TarseenColors.primarySoft,
                                    ),
                                    _WeeklyBar(
                                      day: 'T',
                                      height: 62,
                                      color: TarseenColors.primarySoft,
                                    ),
                                    _WeeklyBar(
                                      day: 'W',
                                      height: 86,
                                      color: TarseenColors.primary,
                                      active: true,
                                    ),
                                    _WeeklyBar(
                                      day: 'T',
                                      height: 52,
                                      color: TarseenColors.primarySoft,
                                    ),
                                    _WeeklyBar(
                                      day: 'F',
                                      height: 70,
                                      color: TarseenColors.primarySoft,
                                    ),
                                    _WeeklyBar(
                                      day: 'S',
                                      height: 98,
                                      color: TarseenColors.tertiary,
                                      active: true,
                                    ),
                                    _WeeklyBar(
                                      day: 'S',
                                      height: 36,
                                      color: TarseenColors.surface2,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 12),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Flexible(
                                    child: Text(
                                      'Modern Standard Arabic Vocabulary Practice',
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: TarseenColors.ink2,
                                      ),
                                    ),
                                  ),
                                  Icon(
                                    Icons.chevron_right_rounded,
                                    size: 18,
                                    color: TarseenColors.ink2,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Top Rivals List
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Top Rivals',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: TarseenColors.ink,
                          ),
                        ),
                        Text(
                          'View all',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: TarseenColors.ink,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    for (var i = 0; i < topRivals.length; i++) ...[
                      if (i > 0) const SizedBox(height: 8),
                      _RivalRow(
                        rank: topRivals[i].rank,
                        name: topRivals[i].displayName,
                        xpLabel: '${topRivals[i].weeklyXp} XP',
                        subtitle: topRivals[i].progressSubtitle,
                      ),
                    ],
                  ],
                );

                if (!wide) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      leftColumn,
                      const SizedBox(height: 16),
                      rightColumn,
                    ],
                  );
                }

                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 5, child: leftColumn),
                    const SizedBox(width: 20),
                    Expanded(flex: 7, child: rightColumn),
                  ],
                );
              },
            ),
          ),
        ),
      ),
      ),
    );
  }
}

class _WeeklyBar extends StatelessWidget {
  final String day;
  final double height;
  final Color color;
  final bool active;

  const _WeeklyBar({
    required this.day,
    required this.height,
    required this.color,
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Container(
              height: height,
              decoration: BoxDecoration(
                color: color,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              day,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: active ? TarseenColors.ink : TarseenColors.ink2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RivalRow extends StatelessWidget {
  final int rank;
  final String name;
  final String xpLabel;
  final String subtitle;

  const _RivalRow({
    required this.rank,
    required this.name,
    required this.xpLabel,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: TarseenColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: TarseenColors.line),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 24,
            child: Text(
              '$rank',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: TarseenColors.ink,
              ),
            ),
          ),
          const SizedBox(width: 6),
          CircleAvatar(
            radius: 20,
            backgroundColor: TarseenColors.surface2,
            child: Text(
              name.substring(0, 1),
              style: const TextStyle(
                fontWeight: FontWeight.w800,
                color: TarseenColors.ink,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: TarseenColors.ink,
                      ),
                    ),
                    TarseenBadge(
                      label: xpLabel,
                      background: TarseenColors.primarySoft,
                      foreground: TarseenColors.onPrimarySoft,
                    ),
                  ],
                ),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 12,
                    color: TarseenColors.ink2,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          TactileButton(
            label: 'Review',
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}

/// Unified Settings screen:
/// - Wide (`>= 780px`): Left pane = Daily Goal & General Settings,
///   Right pane = Audio, Pronunciation Voice & Offline Voice Adapters.
/// - Compact (`< 780px`): Both sections stacked in one scrollable screen.
class StitchSettingsScreen extends ConsumerStatefulWidget {
  final NativeLanguage bridgeLanguage;
  final int dailyStreak;
  final int totalXp;
  final VoidCallback onChangeBridgeLanguage;
  final VoidCallback onToggleDirection;

  const StitchSettingsScreen({
    super.key,
    required this.bridgeLanguage,
    required this.dailyStreak,
    required this.totalXp,
    required this.onChangeBridgeLanguage,
    required this.onToggleDirection,
  });

  @override
  ConsumerState<StitchSettingsScreen> createState() =>
      _StitchSettingsScreenState();
}

class _StitchSettingsScreenState extends ConsumerState<StitchSettingsScreen> {
  double _dailyGoalXp = 50;
  bool _dailyReminder = true;
  int _voiceSpeedIdx = 2; // 0: Slow, 1: Normal, 2: Fast
  static const _speeds = ['Slow', 'Normal', 'Fast'];

  @override
  Widget build(BuildContext context) {
    final store = ref.watch(backendStoreProvider);
    final sessionState = ref.watch(tarseenSessionStateProvider);
    final downloadQueue = store.getDownloadQueue();
    final pendingSynthesis = store.getPendingSynthesisJobs();
    final voiceProfiles = [
      for (final reg in [
        'ar-quranic',
        'ar-msa',
        'ar-levantine',
        'fa-spoken',
        'prs-spoken',
        'ps-spoken',
      ])
        ...store.getVoiceProfilesForRegister(reg),
    ];

    return Scaffold(
      backgroundColor: TarseenColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1024),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      if (Navigator.of(context).canPop())
                        IconButton(
                          tooltip: 'Back',
                          onPressed: () => Navigator.of(context).pop(),
                          icon: const Icon(
                            Icons.arrow_back_rounded,
                            color: TarseenColors.ink,
                          ),
                        ),
                      const Text(
                        'Settings',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: TarseenColors.ink,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  LayoutBuilder(
              builder: (context, constraints) {
                final wide = constraints.maxWidth >= 780;
                final leftColumn = Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(left: 4, bottom: 10),
                      child: Row(
                        children: [
                          Icon(
                            Icons.tune_rounded,
                            size: 18,
                            color: TarseenColors.primary,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'General Settings',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: TarseenColors.ink,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Daily Goal Slider Card
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: TarseenColors.surface,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: TarseenColors.line),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Daily Goal',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: TarseenColors.ink,
                                ),
                              ),
                              TarseenBadge(
                                label: '${_dailyGoalXp.round()} XP',
                                background: TarseenColors.primarySoft,
                                foreground: TarseenColors.onPrimarySoft,
                              ),
                            ],
                          ),
                          Slider(
                            value: _dailyGoalXp,
                            min: 10,
                            max: 100,
                            divisions: 9,
                            activeColor: TarseenColors.primary,
                            inactiveColor: TarseenColors.surface2,
                            onChanged: (v) => setState(() => _dailyGoalXp = v),
                          ),
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '10 XP',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: TarseenColors.ink2,
                                ),
                              ),
                              Text(
                                '100 XP',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: TarseenColors.ink2,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    // General Settings Card (Left pane on wide displays)
                    Container(
                      decoration: BoxDecoration(
                        color: TarseenColors.surface,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: TarseenColors.line),
                      ),
                      child: Column(
                        children: [
                          ListTile(
                            title: const Text(
                              'Learning Journey',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: TarseenColors.ink,
                              ),
                            ),
                            subtitle: const Text(
                              'Check your badges, mastery stats & review trends',
                              style: TextStyle(color: TarseenColors.ink2),
                            ),
                            trailing: const Icon(
                              Icons.chevron_right_rounded,
                              color: TarseenColors.ink2,
                            ),
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => LearningJourneyScreen(
                                    bridgeLanguage: widget.bridgeLanguage,
                                    dailyStreak: widget.dailyStreak,
                                    totalXp: widget.totalXp,
                                  ),
                                ),
                              );
                            },
                          ),
                          const Divider(height: 1, color: TarseenColors.line),
                          SwitchListTile(
                            title: const Text(
                              'Daily Reminder',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: TarseenColors.ink,
                              ),
                            ),
                            subtitle: const Text(
                              'Get a notification before your streak breaks',
                              style: TextStyle(color: TarseenColors.ink2),
                            ),
                            activeThumbColor: TarseenColors.surface,
                            activeTrackColor: TarseenColors.primary,
                            value: _dailyReminder,
                            onChanged: (v) =>
                                setState(() => _dailyReminder = v),
                          ),
                          const Divider(height: 1, color: TarseenColors.line),
                          ListTile(
                            title: const Text(
                              'App Language',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: TarseenColors.ink,
                              ),
                            ),
                            subtitle: const Text(
                              'Changes app menus & layout only (never alters your course)',
                              style: TextStyle(color: TarseenColors.ink2),
                            ),
                            trailing: TarseenBadge(
                              label: widget.bridgeLanguage.displayName,
                              background: TarseenColors.surface2,
                              foreground: TarseenColors.ink,
                            ),
                            onTap: widget.onChangeBridgeLanguage,
                          ),
                          const Divider(height: 1, color: TarseenColors.line),
                          ListTile(
                            title: const Text(
                              'Layout Direction',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: TarseenColors.ink,
                              ),
                            ),
                            subtitle: const Text(
                              'Flip RTL / LTR chrome direction manually',
                              style: TextStyle(color: TarseenColors.ink2),
                            ),
                            trailing: const Icon(
                              Icons.swap_horiz_rounded,
                              color: TarseenColors.ink2,
                            ),
                            onTap: widget.onToggleDirection,
                          ),
                          const Divider(height: 1, color: TarseenColors.line),
                          const ListTile(
                            title: Text(
                              'Manage Subscription',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: TarseenColors.ink,
                              ),
                            ),
                            subtitle: Text(
                              'Tarseen Plus active',
                              style: TextStyle(color: TarseenColors.ink2),
                            ),
                            trailing: TarseenBadge(
                              label: 'Active',
                              background: TarseenColors.primarySoft,
                              foreground: TarseenColors.onPrimarySoft,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );

                // Audio & Advanced Pane (Right pane on wide displays, stacked below on narrow)
                final rightColumn = Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(left: 4, bottom: 10),
                      child: Row(
                        children: [
                          Icon(
                            Icons.graphic_eq_rounded,
                            size: 18,
                            color: TarseenColors.primary,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Audio & Advanced',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: TarseenColors.ink,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: TarseenColors.surface,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: TarseenColors.line),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            children: [
                              const Expanded(
                                child: Text(
                                  'Voice & Offline Packs',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w800,
                                    color: TarseenColors.ink,
                                  ),
                                ),
                              ),
                              TarseenBadge(
                                label: '${downloadQueue.length} queued',
                                background: TarseenColors.surface2,
                                foreground: TarseenColors.ink,
                              ),
                            ],
                          ),
                      const SizedBox(height: 12),
                      // Pronunciation Voice speed control (moved here into Audio & Voices)
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: TarseenColors.surface2,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Pronunciation Voice Speed',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: TarseenColors.ink,
                              ),
                            ),
                            const SizedBox(height: 2),
                            const Text(
                              'Adjust audio playback speed in listening exercises',
                              style: TextStyle(
                                fontSize: 12,
                                color: TarseenColors.ink2,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                for (var i = 0; i < _speeds.length; i++)
                                  ChoiceChip(
                                    label: Text(_speeds[i]),
                                    selected: _voiceSpeedIdx == i,
                                    selectedColor: TarseenColors.primarySoft,
                                    backgroundColor: TarseenColors.surface,
                                    side: BorderSide(
                                      color: _voiceSpeedIdx == i
                                          ? TarseenColors.primary
                                          : TarseenColors.line,
                                    ),
                                    labelStyle: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      color: _voiceSpeedIdx == i
                                          ? TarseenColors.onPrimarySoft
                                          : TarseenColors.ink2,
                                    ),
                                    onSelected: (_) =>
                                        setState(() => _voiceSpeedIdx = i),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Local Voice Adapters & Offline Packs',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: TarseenColors.ink,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Active Course: ${sessionState.activeCourseId} · Pending batch TTS jobs: ${pendingSynthesis.length}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: TarseenColors.ink2,
                        ),
                      ),
                      const SizedBox(height: 12),
                      for (final vp in voiceProfiles)
                        Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: TarseenColors.surface2,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${vp.registerId} · ${vp.speakerName}',
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                        color: TarseenColors.ink,
                                      ),
                                    ),
                                    Text(
                                      vp.modelVersion,
                                      style: const TextStyle(
                                        fontSize: 11,
                                        color: TarseenColors.ink2,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              TarseenBadge(
                                label: vp.isLocalAdapter
                                    ? 'Local Adapter'
                                    : 'Cloud',
                                background: TarseenColors.primarySoft,
                                foreground: TarseenColors.onPrimarySoft,
                              ),
                            ],
                          ),
                        ),
                        ],
                      ),
                    ),
                  ],
                );

                if (!wide) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      leftColumn,
                      const SizedBox(height: 16),
                      rightColumn,
                    ],
                  );
                }

                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 6, child: leftColumn),
                    const SizedBox(width: 20),
                    Expanded(flex: 6, child: rightColumn),
                  ],
                );
              },
            ),
          ],
        ),
          ),
        ),
      ),
      ),
    );
  }
}
