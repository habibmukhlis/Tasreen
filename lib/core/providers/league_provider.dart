import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'tarseen_providers.dart';

class LeagueParticipant {
  final String id;
  final String displayName;
  final int weeklyXp;
  final int rank;
  final String progressSubtitle;
  final bool isCurrentUser;

  const LeagueParticipant({
    required this.id,
    required this.displayName,
    required this.weeklyXp,
    required this.rank,
    required this.progressSubtitle,
    this.isCurrentUser = false,
  });

  String get ordinalRank {
    if (rank % 100 >= 11 && rank % 100 <= 13) return '${rank}th';
    switch (rank % 10) {
      case 1:
        return '${rank}st';
      case 2:
        return '${rank}nd';
      case 3:
        return '${rank}rd';
      default:
        return '${rank}th';
    }
  }
}

class LeagueStandingsState {
  final String divisionName;
  final String promotionSubtitle;
  final String timeRemaining;
  final int promotionCutoff;
  final List<LeagueParticipant> participants;

  const LeagueStandingsState({
    required this.divisionName,
    required this.promotionSubtitle,
    required this.timeRemaining,
    required this.promotionCutoff,
    required this.participants,
  });

  LeagueParticipant get currentUser => participants.firstWhere(
        (p) => p.isCurrentUser,
        orElse: () => participants.first,
      );

  bool get isInPromotionZone => currentUser.rank <= promotionCutoff;

  List<LeagueParticipant> topRivals({int count = 2}) {
    return participants
        .where((p) => !p.isCurrentUser)
        .take(count)
        .toList(growable: false);
  }
}

/// Single source of truth for weekly league standings, synced across
/// **Adventures -> Leagues** and **Profile -> Top Rivals & Current Rank**.
final leagueStandingsProvider = Provider<LeagueStandingsState>((ref) {
  final session = ref.watch(tarseenSessionStateProvider);
  final userWeeklyXp = 1240 + session.earnedSessionXp;

  final raw = <_RawMember>[
    const _RawMember('u_fatima', 'Fatima Z.', 1420, 'Daily Progress 22 / 25 words reviewed', false),
    const _RawMember('u_alex', 'Alex C.', 1350, 'Daily Progress 20 / 25 words reviewed', false),
    const _RawMember('u_yusuf', 'Yusuf K.', 1280, 'Daily Progress 18 / 25 words reviewed', false),
    _RawMember(kTarseenDefaultUserId, 'Tariq Al-Masri', userWeeklyXp, 'You · Active streak learner', true),
    const _RawMember('u_maryam', 'Maryam S.', 1190, 'Daily Progress 16 / 25 words reviewed', false),
    const _RawMember('u_bilal', 'Bilal H.', 1065, 'Daily Progress 14 / 25 words reviewed', false),
    const _RawMember('u_nadia', 'Nadia R.', 980, 'Daily Progress 12 / 25 words reviewed', false),
    const _RawMember('u_omar', 'Omar A.', 890, 'Daily Progress 10 / 25 words reviewed', false),
  ]..sort((a, b) => b.xp.compareTo(a.xp));

  final ranked = <LeagueParticipant>[
    for (var i = 0; i < raw.length; i++)
      LeagueParticipant(
        id: raw[i].id,
        displayName: raw[i].name,
        weeklyXp: raw[i].xp,
        rank: i + 1,
        progressSubtitle: raw[i].subtitle,
        isCurrentUser: raw[i].isCurrentUser,
      ),
  ];

  return LeagueStandingsState(
    divisionName: 'Sapphire Division',
    promotionSubtitle: 'Top 3 promote to Ruby League',
    timeRemaining: '2 days left',
    promotionCutoff: 3,
    participants: ranked,
  );
});

class _RawMember {
  final String id;
  final String name;
  final int xp;
  final String subtitle;
  final bool isCurrentUser;
  const _RawMember(this.id, this.name, this.xp, this.subtitle, this.isCurrentUser);
}
