import 'package:flutter/material.dart';
import '../../core/theme/review_theme.dart';

class AdventureQuestsView extends StatefulWidget {
  const AdventureQuestsView({super.key});

  @override
  State<AdventureQuestsView> createState() => _AdventureQuestsViewState();
}

class _AdventureQuestsViewState extends State<AdventureQuestsView> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1024),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _RubyLeagueCard(onViewStandings: () {}),
              const SizedBox(height: 16),
              Container(
                constraints: const BoxConstraints(maxWidth: 420),
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: ReviewColors.surface2,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: ReviewColors.line),
                ),
                child: Row(
                  children: [
                    _PillTab(
                      label: 'Quests 5',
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
              const Text(
                'Active Quests',
                style: TextStyle(
                  fontFamily: 'Bricolage Grotesque',
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: ReviewColors.ink,
                ),
              ),
              const SizedBox(height: 12),
              if (_selectedTab == 0)
                LayoutBuilder(
                  builder: (context, constraints) {
                    final twoCol = constraints.maxWidth >= 680;
                    const quests = [
                      ('Active', 'Cairo Souk Vocabulary Sprint',
                          'Translate 50 market terms correctly before time expires',
                          '12 hours left · 350 XP', ReviewColors.primarySoft,
                          ReviewColors.onPrimarySoft),
                      ('Ranked', 'Levantine Dialect Weekend Clash',
                          'Compete against 30 Level 4 learners in daily lessons',
                          'Ends Monday · 500 XP', ReviewColors.warning,
                          ReviewColors.onWarning),
                      ('Daily', 'Classical Poetry Verses Marathon',
                          'Master three couplets of Al-Mutanabbi',
                          'Due today · 150 XP', ReviewColors.secondary,
                          ReviewColors.onSecondary),
                      ('Practice', 'Levantine Café Ordering Simulation',
                          'Complete 5 voice roleplay dialogues at the coffee shop',
                          'Due Tuesday · 200 XP', ReviewColors.surface2,
                          ReviewColors.ink),
                    ];
                    return Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        for (final q in quests)
                          SizedBox(
                            width: twoCol
                                ? (constraints.maxWidth - 12) / 2
                                : constraints.maxWidth,
                            child: _QuestCard(
                              badge: q.$1,
                              title: q.$2,
                              description: q.$3,
                              meta: q.$4,
                              badgeBg: q.$5,
                              badgeFg: q.$6,
                              onReview: () {},
                            ),
                          ),
                      ],
                    );
                  },
                )
              else
                const _QuestCard(
                  badge: 'Ruby',
                  title: 'Weekly Promotion Standings',
                  description: 'Top 10 learners advance to the Emerald League.',
                  meta: '30 learners in your bracket',
                  badgeBg: ReviewColors.primarySoft,
                  badgeFg: ReviewColors.onPrimarySoft,
                  onReview: null,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RubyLeagueCard extends StatelessWidget {
  final VoidCallback onViewStandings;
  const _RubyLeagueCard({required this.onViewStandings});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: ReviewColors.surface,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: ReviewColors.line),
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
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: ReviewColors.primarySoft,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: const Text(
                        'Weekly Promotion Zone',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: ReviewColors.onPrimarySoft,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Ruby League',
                      style: TextStyle(
                        fontFamily: 'Bricolage Grotesque',
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: ReviewColors.ink,
                      ),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      'Top 10 learners advance to the Emerald League',
                      style: TextStyle(
                        fontSize: 14,
                        color: ReviewColors.ink2,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: ReviewColors.tertiary,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Icon(
                  Icons.emoji_events,
                  color: ReviewColors.onTertiary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Row(
            children: [
              Icon(Icons.schedule, size: 16, color: ReviewColors.ink2),
              SizedBox(width: 4),
              Text(
                '1 day 6 hours remaining',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: ReviewColors.ink2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: ReviewColors.surface2,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('#4',
                          style: TextStyle(
                            fontFamily: 'Bricolage Grotesque',
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: ReviewColors.ink,
                          )),
                      Text('Your Rank',
                          style: TextStyle(
                              fontSize: 12, color: ReviewColors.ink2)),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('1,850',
                          style: TextStyle(
                            fontFamily: 'Bricolage Grotesque',
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: ReviewColors.ink,
                          )),
                      Text('League XP',
                          style: TextStyle(
                              fontSize: 12, color: ReviewColors.ink2)),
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
            color: selected ? ReviewColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: selected ? ReviewColors.onPrimary : ReviewColors.ink2,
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
  final VoidCallback? onReview;

  const _QuestCard({
    required this.badge,
    required this.title,
    required this.description,
    required this.meta,
    required this.badgeBg,
    required this.badgeFg,
    this.onReview,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: ReviewColors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: ReviewColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: badgeBg,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              badge,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: badgeFg,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              fontFamily: 'Bricolage Grotesque',
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: ReviewColors.ink,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            description,
            style: const TextStyle(fontSize: 14, color: ReviewColors.ink2),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: Text(
                  meta,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: ReviewColors.ink2,
                  ),
                ),
              ),
              if (onReview != null)
                TactileButton(label: 'Review', onPressed: onReview),
            ],
          ),
        ],
      ),
    );
  }
}
