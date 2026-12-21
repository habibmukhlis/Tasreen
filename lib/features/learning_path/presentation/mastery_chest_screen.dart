import 'package:flutter/material.dart';
import '../../../core/theme/tarseen_theme.dart';

/// Pure-Dart implementation matching the Stitch "Mastery Chest" HTML spec.
class MasteryChestScreen extends StatelessWidget {
  final int unitNumber;
  final String courseTitle;
  final int completedCount;
  final int totalCount;
  final VoidCallback? onContinue;

  const MasteryChestScreen({
    super.key,
    required this.unitNumber,
    required this.courseTitle,
    required this.completedCount,
    required this.totalCount,
    this.onContinue,
  });

  @override
  Widget build(BuildContext context) {
    final safeTotal = totalCount <= 0 ? 1 : totalCount;
    final progress = (completedCount / safeTotal).clamp(0.0, 1.0);
    final isUnlocked = totalCount > 0 && completedCount >= totalCount;

    return Scaffold(
      backgroundColor: TarseenColors.background,
      appBar: AppBar(
        backgroundColor: TarseenColors.surface,
        surfaceTintColor: Colors.transparent,
        leadingWidth: 56,
        leading: Center(
          child: InkWell(
            borderRadius: BorderRadius.circular(999),
            onTap: () => Navigator.of(context).pop(),
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: TarseenColors.surface2,
                shape: BoxShape.circle,
                border: Border.all(color: TarseenColors.line),
              ),
              child: const Icon(
                Icons.arrow_back_rounded,
                size: 20,
                color: TarseenColors.ink,
              ),
            ),
          ),
        ),
        title: const Text(
          'Rewards',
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 36),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 896),
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: TarseenColors.surface,
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: TarseenColors.line),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.12),
                    blurRadius: 32,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final wide = constraints.maxWidth >= 640;

                  final artwork = _ChestArtworkBanner(
                    unitNumber: unitNumber,
                    isUnlocked: isUnlocked,
                    height: wide ? 288 : 200,
                  );

                  final details = Column(
                    crossAxisAlignment: wide
                        ? CrossAxisAlignment.start
                        : CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TarseenBadge(
                        label: courseTitle,
                        background: TarseenColors.primarySoft,
                        foreground: TarseenColors.onPrimarySoft,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Unit $unitNumber Mastery Chest',
                        textAlign: wide ? TextAlign.start : TextAlign.center,
                        style: const TextStyle(
                          fontSize: 30,
                          height: 1.15,
                          fontWeight: FontWeight.w800,
                          color: TarseenColors.ink,
                          letterSpacing: -0.4,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        isUnlocked
                            ? 'Congratulations! You completed Unit $unitNumber. Claim your bonus gems, XP boost, and streak freeze.'
                            : 'Complete your Unit $unitNumber Review Test to unlock bonus gems and a double XP boost.',
                        textAlign: wide ? TextAlign.start : TextAlign.center,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.45,
                          fontWeight: FontWeight.w500,
                          color: TarseenColors.ink2,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Completion Progress Box
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: TarseenColors.surface2,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Unit $unitNumber Completion',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: TarseenColors.ink,
                                  ),
                                ),
                                Text(
                                  '$completedCount / $totalCount lessons',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: TarseenColors.ink,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Container(
                              height: 12,
                              decoration: BoxDecoration(
                                color: TarseenColors.surface,
                                borderRadius: BorderRadius.circular(999),
                                border: Border.all(color: TarseenColors.line),
                              ),
                              clipBehavior: Clip.antiAlias,
                              child: FractionallySizedBox(
                                alignment: Alignment.centerLeft,
                                widthFactor: progress,
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: TarseenColors.primary,
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      // 3-Column Chest Rewards Grid
                      const Row(
                        children: [
                          Expanded(
                            child: _RewardTile(
                              icon: Icons.diamond_rounded,
                              iconColor: TarseenColors.secondary,
                              value: '+150',
                              label: 'Gems',
                            ),
                          ),
                          SizedBox(width: 8),
                          Expanded(
                            child: _RewardTile(
                              icon: Icons.bolt_rounded,
                              iconColor: TarseenColors.tertiary,
                              value: '2x XP',
                              label: '15 mins',
                            ),
                          ),
                          SizedBox(width: 8),
                          Expanded(
                            child: _RewardTile(
                              icon: Icons.ac_unit_rounded,
                              iconColor: TarseenColors.success,
                              value: '1x',
                              label: 'Freeze',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),

                      // Primary Tactile CTA
                      TactileButton(
                        label: isUnlocked
                            ? 'Claim Rewards'
                            : 'Continue Unit $unitNumber',
                        icon: isUnlocked
                            ? Icons.card_giftcard_rounded
                            : Icons.lock_open_rounded,
                        expand: true,
                        onPressed: () {
                          Navigator.of(context).pop();
                          if (onContinue != null) {
                            onContinue!();
                          }
                        },
                      ),
                    ],
                  );

                  if (!wide) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        artwork,
                        const SizedBox(height: 20),
                        details,
                      ],
                    );
                  }

                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(child: artwork),
                      const SizedBox(width: 24),
                      Expanded(child: details),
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

class _ChestArtworkBanner extends StatelessWidget {
  final int unitNumber;
  final bool isUnlocked;
  final double height;

  const _ChestArtworkBanner({
    required this.unitNumber,
    required this.isUnlocked,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isUnlocked
              ? const [Color(0xFF1C3400), Color(0xFF538900)]
              : const [Color(0xFF284700), Color(0xFF1C3400)],
        ),
        border: Border.all(
          color: isUnlocked ? TarseenColors.tertiary : TarseenColors.line,
          width: isUnlocked ? 2 : 1,
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Decorative radial rings
          Container(
            width: height * 0.78,
            height: height * 0.78,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: 0.06),
            ),
          ),
          Container(
            width: height * 0.54,
            height: height * 0.54,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: TarseenColors.tertiary.withValues(alpha: 0.16),
              border: Border.all(
                color: TarseenColors.tertiary.withValues(alpha: 0.45),
              ),
            ),
          ),
          // Chest icon pedestal
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 88,
                height: 88,
                decoration: BoxDecoration(
                  color: TarseenColors.tertiary,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0xFF8C5B00),
                      offset: Offset(0, 6),
                      blurRadius: 0,
                    ),
                  ],
                ),
                child: Icon(
                  isUnlocked
                      ? Icons.workspace_premium_rounded
                      : Icons.inventory_2_rounded,
                  size: 46,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.25),
                  ),
                ),
                child: Text(
                  isUnlocked
                      ? 'UNIT $unitNumber UNLOCKED'
                      : 'UNIT $unitNumber REWARD CHEST',
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    letterSpacing: 0.6,
                  ),
                ),
              ),
            ],
          ),
          // Corner floating icons (pure Material Symbols, zero emojis)
          const Positioned(
            top: 18,
            left: 20,
            child: Icon(
              Icons.diamond_rounded,
              size: 22,
              color: TarseenColors.secondary,
            ),
          ),
          const Positioned(
            top: 22,
            right: 22,
            child: Icon(
              Icons.auto_awesome_rounded,
              size: 20,
              color: Color(0xFFFFD57A),
            ),
          ),
          const Positioned(
            bottom: 18,
            left: 24,
            child: Icon(
              Icons.menu_book_rounded,
              size: 20,
              color: TarseenColors.primarySoft,
            ),
          ),
          const Positioned(
            bottom: 20,
            right: 24,
            child: Icon(
              Icons.bolt_rounded,
              size: 22,
              color: Color(0xFFFFD57A),
            ),
          ),
        ],
      ),
    );
  }
}

class _RewardTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String value;
  final String label;

  const _RewardTile({
    required this.icon,
    required this.iconColor,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
      decoration: BoxDecoration(
        color: TarseenColors.surface2,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Icon(icon, size: 24, color: iconColor),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: TarseenColors.ink,
            ),
          ),
          const SizedBox(height: 2),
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
