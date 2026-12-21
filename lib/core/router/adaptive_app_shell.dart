import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/learning_path/presentation/learning_map_view.dart';
import '../../models/arabic_models.dart';
import '../localization/bidi_helper.dart';
import '../providers/tarseen_providers.dart';
import '../theme/tarseen_theme.dart';

class AdaptiveAppShell extends StatefulWidget {
  final Widget child;
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;
  final NativeLanguage bridgeLanguage;
  final int dailyStreak;
  final int totalXp;
  final VoidCallback onToggleDirection;
  final VoidCallback onChangeLanguage;
  final VoidCallback? onOpenLearningJourney;
  final VoidCallback? onOpenSettings;
  final TextDirection? textDirection;

  const AdaptiveAppShell({
    super.key,
    required this.child,
    required this.selectedIndex,
    required this.onDestinationSelected,
    required this.bridgeLanguage,
    required this.dailyStreak,
    required this.totalXp,
    required this.onToggleDirection,
    required this.onChangeLanguage,
    this.onOpenLearningJourney,
    this.onOpenSettings,
    this.textDirection,
  });

  @override
  State<AdaptiveAppShell> createState() => _AdaptiveAppShellState();
}

class _AdaptiveAppShellState extends State<AdaptiveAppShell> {
  static const _destinations = [
    ('Path', Icons.route_outlined, Icons.route_rounded),
    ('Practice', Icons.fitness_center_outlined, Icons.fitness_center_rounded),
    ('Adventures', Icons.explore_outlined, Icons.explore_rounded),
    ('Profile', Icons.person_outline_rounded, Icons.person_rounded),
    ('More', Icons.more_horiz_rounded, Icons.more_horiz_rounded),
  ];

  bool _hasProviderScope(BuildContext context) {
    try {
      ProviderScope.containerOf(context, listen: false);
      return true;
    } catch (_) {
      return false;
    }
  }

  int get _safeIndex => widget.selectedIndex.clamp(0, _destinations.length - 1);

  @override
  Widget build(BuildContext context) {
    final activeDirection = widget.textDirection ??
        BidiHelper.getTextDirection(widget.bridgeLanguage.code);

    Widget content = Directionality(
      textDirection: activeDirection,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          if (width < 600) {
            return _buildCompactLayout(context);
          } else if (width <= 1024) {
            return _buildMediumLayout(context);
          } else {
            return _buildExpanded3PaneLayout(context);
          }
        },
      ),
    );

    if (!_hasProviderScope(context)) {
      content = ProviderScope(child: content);
    }
    return content;
  }

  /// Compact Layout (< 600px: Mobile Phones)
  Widget _buildCompactLayout(BuildContext context) {
    return Scaffold(
      backgroundColor: TarseenColors.background,
      appBar: AppBar(
        backgroundColor: TarseenColors.surface,
        surfaceTintColor: Colors.transparent,
        titleSpacing: 12,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildBrandMark(size: 26),
            const SizedBox(width: 6),
            const Flexible(
              child: Text(
                'Tarseen · ترصين',
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 16,
                  color: TarseenColors.ink,
                ),
              ),
            ),
          ],
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, thickness: 1, color: TarseenColors.line),
        ),
        actions: [
          _buildStreakBadge(),
          const SizedBox(width: 4),
          _buildXpBadge(),
          const SizedBox(width: 8),
        ],
      ),
      body: widget.child,
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: TarseenColors.line)),
        ),
        child: NavigationBar(
          selectedIndex: _safeIndex,
          onDestinationSelected: widget.onDestinationSelected,
          destinations: [
            for (final (label, icon, activeIcon) in _destinations)
              NavigationDestination(
                icon: Icon(icon),
                selectedIcon: Icon(activeIcon),
                label: label,
              ),
          ],
        ),
      ),
    );
  }

  /// Medium Layout (600px - 1024px: Tablets / Foldables)
  Widget _buildMediumLayout(BuildContext context) {
    return Scaffold(
      backgroundColor: TarseenColors.background,
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: _safeIndex,
            onDestinationSelected: widget.onDestinationSelected,
            labelType: NavigationRailLabelType.selected,
            scrollable: true,
            trailingAtBottom: true,
            leading: Column(
              children: [
                const SizedBox(height: 12),
                _buildBrandMark(size: 40),
                const SizedBox(height: 12),
                _buildStreakBadge(),
                const SizedBox(height: 8),
                _buildXpBadge(),
                const SizedBox(height: 8),
              ],
            ),
            destinations: [
              for (final (label, icon, activeIcon) in _destinations)
                NavigationRailDestination(
                  icon: Icon(icon),
                  selectedIcon: Icon(activeIcon),
                  label: Text(label),
                ),
            ],
          ),
          const VerticalDivider(thickness: 1, width: 1, color: TarseenColors.line),
          Expanded(child: widget.child),
        ],
      ),
    );
  }

  /// Expanded 3-Pane Layout (> 1024px: Desktops, Large Tablets, Wide Web)
  Widget _buildExpanded3PaneLayout(BuildContext context) {
    return Scaffold(
      backgroundColor: TarseenColors.background,
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 256,
            child: _buildPersistentNavPane(context),
          ),
          const VerticalDivider(thickness: 1, width: 1, color: TarseenColors.line),
          Expanded(child: widget.child),

        ],
      ),
    );
  }

  Widget _buildBrandMark({double size = 38}) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: TarseenColors.primary,
        borderRadius: BorderRadius.circular(12),
      ),
      alignment: Alignment.center,
      child: Text(
        'T',
        style: TextStyle(
          fontSize: size * 0.52,
          fontWeight: FontWeight.w800,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildPersistentNavPane(BuildContext context) {
    return Consumer(
      builder: (context, ref, _) {
        final store = ref.watch(backendStoreProvider);
        final session = ref.watch(tarseenSessionStateProvider);
        final courses = store.getCourses();
        final activeCourse =
            store.getCourse(session.activeCourseId) ??
            (courses.isNotEmpty ? courses.first : null);
        final units = activeCourse != null
            ? store.getUnitsForCourse(activeCourse.id)
            : const [];
        final currentUnit = units.isNotEmpty ? units.first : null;
        final unitLabel = currentUnit != null
            ? 'Unit ${currentUnit.orderIndex + 1} · ${currentUnit.cefrTag}'
            : 'Units';

        return Material(
          color: TarseenColors.surface,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _buildBrandMark(size: 40),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Tarseen · ترصين',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                              color: TarseenColors.ink,
                            ),
                          ),
                          Text(
                            'Multilingual Learning',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: TarseenColors.ink2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _buildStreakBadge(),
                    _buildXpBadge(),
                  ],
                ),
                const SizedBox(height: 14),
                _buildSidebarSelectorTile(
                  icon: Icons.layers_rounded,
                  label: unitLabel,
                  onTap: () => showUnitPickerSheet(
                    context,
                    units: units.cast(),
                  ),
                ),
                const SizedBox(height: 22),
                const Text(
                  'CURRICULUM',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: TarseenColors.ink2,
                    letterSpacing: 1.1,
                  ),
                ),
                const SizedBox(height: 8),
                // Expanded desktop sidebar shows the 4 primary tabs directly (no "More" popup needed).
                for (var i = 0; i < 4; i++)
                  _buildNavItem(
                    i,
                    _destinations[i].$1,
                    _safeIndex == i ? _destinations[i].$3 : _destinations[i].$2,
                  ),
                const SizedBox(height: 16),
                const Divider(height: 1, color: TarseenColors.line),
                const SizedBox(height: 14),
                const Text(
                  'ACCOUNT',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: TarseenColors.ink2,
                    letterSpacing: 1.1,
                  ),
                ),
                const SizedBox(height: 8),
                if (widget.onOpenLearningJourney != null)
                  _buildUtilityNavItem(
                    'Learning Journey',
                    Icons.insights_rounded,
                    widget.onOpenLearningJourney!,
                  ),
                if (widget.onOpenSettings != null)
                  _buildUtilityNavItem(
                    'Settings',
                    Icons.settings_rounded,
                    widget.onOpenSettings!,
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSidebarSelectorTile({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: TarseenColors.surface2,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: TarseenColors.line),
        ),
        child: Row(
          children: [
            Icon(icon, size: 17, color: TarseenColors.primary),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: TarseenColors.ink,
                ),
              ),
            ),
            const Icon(Icons.keyboard_arrow_down_rounded,
                size: 18, color: TarseenColors.ink2),
          ],
        ),
      ),
    );
  }

  Widget _buildUtilityNavItem(String title, IconData icon, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Material(
        color: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: ListTile(
          dense: true,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          leading: Icon(icon, color: TarseenColors.ink2),
          title: Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: TarseenColors.ink2,
            ),
          ),
          onTap: onTap,
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, String title, IconData icon) {
    final isSelected = _safeIndex == index;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Material(
        color: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: ListTile(
          dense: true,
          selected: isSelected,
          selectedTileColor: TarseenColors.primarySoft,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          leading: Icon(
            icon,
            color: isSelected ? TarseenColors.onPrimarySoft : TarseenColors.ink2,
          ),
          title: Text(
            title,
            style: TextStyle(
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
              color: isSelected ? TarseenColors.onPrimarySoft : TarseenColors.ink2,
            ),
          ),
          onTap: () => widget.onDestinationSelected(index),
        ),
      ),
    );
  }

  Widget _buildStreakBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: TarseenColors.surface2,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: TarseenColors.line),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.local_fire_department_rounded,
            size: 17,
            color: TarseenColors.tertiary,
          ),
          const SizedBox(width: 4),
          Text(
            '${widget.dailyStreak}d',
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: TarseenColors.ink,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildXpBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: TarseenColors.primarySoft,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: TarseenColors.line),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.bolt_rounded,
            size: 17,
            color: TarseenColors.primary,
          ),
          const SizedBox(width: 4),
          Text(
            '${widget.totalXp} XP',
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: TarseenColors.onPrimarySoft,
            ),
          ),
        ],
      ),
    );
  }

}
