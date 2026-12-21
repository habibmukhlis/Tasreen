import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers/tarseen_providers.dart';
import '../../../core/theme/tarseen_theme.dart';

/// Tarseen Adventure Quests & Weekly Leagues screen matching the Review UI spec.
class AdventureQuestsView extends ConsumerStatefulWidget {
  const AdventureQuestsView({super.key});

  @override
  ConsumerState<AdventureQuestsView> createState() => _AdventureQuestsViewState();
}

class _AdventureQuestsViewState extends ConsumerState<AdventureQuestsView> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final store = ref.watch(backendStoreProvider);
    final sessionState = ref.watch(tarseenSessionStateProvider);
    final liveQuests = store.getQuestsForUser(kTarseenDefaultUserId);
    final leagueXp = 1850 + sessionState.earnedSessionXp;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1024),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _RubyLeagueCard(
                leagueXp: leagueXp,
                onViewStandings: () => setState(() => _selectedTab = 1),
              ),
              const SizedBox(height: 16),
              Container(
                constraints: const BoxConstraints(maxWidth: 420),
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: TarseenColors.surface2,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: TarseenColors.line),
                ),
                child: Row(
                  children: [
                    _PillTab(
                      label: 'Quests ${liveQuests.length + 3}',
                      selected: _selectedTab == 0,
                      onTap: () => setState(() => _selectedTab = 0),
                    ),
                    _PillTab(
                      label: 'Leagues 30',
                      selected: _selectedTab == 1,
                      onTap: () => setState(() => _selectedTab = 1),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text(
                _selectedTab == 0 ? 'Active Quests' : 'Ruby League Standings',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 12),
              if (_selectedTab == 0)
                LayoutBuilder(
                  builder: (context, constraints) {
                    final twoCol = constraints.maxWidth >= 680;
                    final cards = <Widget>[
                      for (final q in liveQuests)
                        _QuestCard(
                          badge: q.status == 'completed' ? 'Completed' : q.badge,
                          title: q.title,
                          description:
                              'Progress: ${q.progress}/${q.target} · Syncs across all your devices',
                          meta: '+${q.xpReward} XP',
                          badgeBg: q.status == 'completed'
                              ? TarseenColors.primarySoft
                              : TarseenColors.secondary.withValues(alpha: 0.3),
                          badgeFg: TarseenColors.ink,
                          progress: q.progress / q.target,
                        ),
                      const _QuestCard(
                        badge: 'Active',
                        title: 'Cairo Souk & Kabuli Bazaar Sprint',
                        description:
                            'Practice 50 daily spoken market expressions without classical overlap',
                        meta: '12 hours left · 350 XP',
                        badgeBg: TarseenColors.primarySoft,
                        badgeFg: TarseenColors.onPrimarySoft,
                      ),
                      const _QuestCard(
                        badge: 'Ranked',
                        title: 'Cross-Bridge Weekend Clash',
                        description:
                            'Compete across Arabic, Persian, Dari, and Pashto tracks',
                        meta: 'Ends Monday · 500 XP',
                        badgeBg: TarseenColors.warning,
                        badgeFg: TarseenColors.onWarning,
                      ),
                      const _QuestCard(
                        badge: 'Daily',
                        title: 'Quranic Roots & Recitation Marathon',
                        description:
                            'Master 5 high-frequency Quranic roots with Tajweed-verified audio',
                        meta: 'Due today · 150 XP',
                        badgeBg: TarseenColors.secondary,
                        badgeFg: TarseenColors.onSecondary,
                      ),
                    ];
                    return Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        for (final card in cards)
                          SizedBox(
                            width: twoCol
                                ? (constraints.maxWidth - 12) / 2
                                : constraints.maxWidth,
                            child: card,
                          ),
                      ],
                    );
                  },
                )
              else
                _QuestCard(
                  badge: 'Ruby',
                  title: 'Weekly Promotion Standings',
                  description:
                      'You are currently #4 with $leagueXp XP. Top 10 advance to the Emerald League.',
                  meta: '30 learners in your bracket · Privacy-safe hashed IDs',
                  badgeBg: TarseenColors.primarySoft,
                  badgeFg: TarseenColors.onPrimarySoft,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RubyLeagueCard extends StatelessWidget {
  final int leagueXp;
  final VoidCallback onViewStandings;

  const _RubyLeagueCard({
    required this.leagueXp,
    required this.onViewStandings,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: TarseenColors.surface,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: TarseenColors.line),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TarseenBadge(label: 'Weekly Promotion Zone'),
                    SizedBox(height: 6),
                    Text(
                      'Ruby League',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: TarseenColors.ink,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Top 10 learners advance to the Emerald League',
                      style: TextStyle(fontSize: 14, color: TarseenColors.ink2),
                    ),
                  ],
                ),
              ),
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: TarseenColors.tertiary,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Icon(
                  Icons.emoji_events_rounded,
                  color: TarseenColors.onTertiary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Row(
            children: [
              Icon(Icons.schedule, size: 16, color: TarseenColors.ink2),
              SizedBox(width: 4),
              Text(
                '1 day 6 hours remaining',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: TarseenColors.ink2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: TarseenColors.surface2,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '#4',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: TarseenColors.ink,
                        ),
                      ),
                      Text(
                        'Your Rank',
                        style: TextStyle(fontSize: 12, color: TarseenColors.ink2),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '$leagueXp',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: TarseenColors.ink,
                        ),
                      ),
                      const Text(
                        'League XP',
                        style: TextStyle(fontSize: 12, color: TarseenColors.ink2),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerRight,
            child: TactileButton(
              label: 'View Standings',
              variant: TactileButtonVariant.secondary,
              onPressed: onViewStandings,
            ),
          ),
        ],
      ),
    );
  }
}

class _PillTab extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _PillTab({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: selected ? TarseenColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: selected ? Colors.white : TarseenColors.ink2,
            ),
          ),
        ),
      ),
    );
  }
}

class _QuestCard extends StatelessWidget {
  final String badge;
  final String title;
  final String description;
  final String meta;
  final Color badgeBg;
  final Color badgeFg;
  final double? progress;

  const _QuestCard({
    required this.badge,
    required this.title,
    required this.description,
    required this.meta,
    required this.badgeBg,
    required this.badgeFg,
    this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: TarseenColors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: TarseenColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TarseenBadge(label: badge, background: badgeBg, foreground: badgeFg),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: TarseenColors.ink,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            description,
            style: const TextStyle(fontSize: 14, color: TarseenColors.ink2),
          ),
          if (progress != null) ...[
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: progress!.clamp(0.0, 1.0),
                minHeight: 8,
                backgroundColor: TarseenColors.surface2,
                valueColor: const AlwaysStoppedAnimation(TarseenColors.primary),
              ),
            ),
          ],
          const SizedBox(height: 12),
          Text(
            meta,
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
