import 'package:flutter/material.dart';
import '../theme/review_theme.dart';

class NavItem {
  final String label;
  final IconData icon;
  final IconData activeIcon;
  const NavItem(this.label, this.icon, this.activeIcon);
}

const kReviewNavItems = [
  NavItem('Path', Icons.route_outlined, Icons.route),
  NavItem('Practice', Icons.fitness_center_outlined, Icons.fitness_center),
  NavItem('Adventures', Icons.explore_outlined, Icons.explore),
  NavItem('Leaderboard', Icons.leaderboard_outlined, Icons.leaderboard),
  NavItem('More', Icons.more_horiz, Icons.more_horiz),
];

class AdaptiveAppShell extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onDestinationSelected;
  final String title;
  final Widget body;

  const AdaptiveAppShell({
    super.key,
    required this.currentIndex,
    required this.onDestinationSelected,
    required this.title,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final isDesktop = width >= 1024;
        final isTablet = width >= 768 && width < 1024;
        final isMobile = width < 768;

        return Scaffold(
          backgroundColor: ReviewColors.background,
          body: Row(
            children: [
              if (isTablet)
                _TabletNavRail(
                  currentIndex: currentIndex,
                  onSelect: onDestinationSelected,
                ),
              if (isDesktop)
                _DesktopNavDrawer(
                  currentIndex: currentIndex,
                  onSelect: onDestinationSelected,
                ),
              Expanded(
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        horizontal: isMobile ? 16 : 24,
                        vertical: 14,
                      ),
                      decoration: const BoxDecoration(
                        color: ReviewColors.surface,
                        border: Border(
                          bottom: BorderSide(color: ReviewColors.line),
                        ),
                      ),
                      child: SafeArea(
                        bottom: false,
                        child: Text(
                          title,
                          style: TextStyle(
                            fontFamily: 'Bricolage Grotesque',
                            fontSize: isDesktop ? 34 : 22,
                            fontWeight: FontWeight.w700,
                            color: ReviewColors.ink,
                            letterSpacing: -0.25,
                          ),
                        ),
                      ),
                    ),
                    Expanded(child: body),
                  ],
                ),
              ),
            ],
          ),
          bottomNavigationBar: isMobile
              ? _MobileBottomBar(
                  currentIndex: currentIndex,
                  onSelect: onDestinationSelected,
                )
              : null,
        );
      },
    );
  }
}

class _BrandMark extends StatelessWidget {
  final double size;
  const _BrandMark({this.size = 44});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: ReviewColors.primary,
        borderRadius: BorderRadius.circular(18),
      ),
      alignment: Alignment.center,
      child: const Text(
        'R',
        style: TextStyle(
          fontFamily: 'Bricolage Grotesque',
          fontSize: 20,
          fontWeight: FontWeight.w800,
          color: ReviewColors.onPrimary,
        ),
      ),
    );
  }
}

class _TabletNavRail extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onSelect;
  const _TabletNavRail({required this.currentIndex, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: const BoxDecoration(
        color: ReviewColors.surface,
        border: Border(right: BorderSide(color: ReviewColors.line)),
      ),
      child: SafeArea(
        child: Column(
          children: [
            const _BrandMark(size: 44),
            const SizedBox(height: 16),
            for (var i = 0; i < kReviewNavItems.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () => onSelect(i),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: currentIndex == i
                          ? ReviewColors.primarySoft
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Icon(
                      currentIndex == i
                          ? kReviewNavItems[i].activeIcon
                          : kReviewNavItems[i].icon,
                      size: 22,
                      color: currentIndex == i
                          ? ReviewColors.onPrimarySoft
                          : ReviewColors.ink2,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _DesktopNavDrawer extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onSelect;
  const _DesktopNavDrawer({required this.currentIndex, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 256,
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: ReviewColors.surface,
        border: Border(right: BorderSide(color: ReviewColors.line)),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                children: [
                  _BrandMark(size: 40),
                  SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Review',
                        style: TextStyle(
                          fontFamily: 'Bricolage Grotesque',
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: ReviewColors.ink,
                        ),
                      ),
                      Text(
                        'Arabic Learning',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: ReviewColors.ink2,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            for (var i = 0; i < kReviewNavItems.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () => onSelect(i),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: currentIndex == i
                          ? ReviewColors.primarySoft
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          currentIndex == i
                              ? kReviewNavItems[i].activeIcon
                              : kReviewNavItems[i].icon,
                          size: 22,
                          color: currentIndex == i
                              ? ReviewColors.onPrimarySoft
                              : ReviewColors.ink2,
                        ),
                        const SizedBox(width: 12),
                        Text(
                          kReviewNavItems[i].label,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: currentIndex == i
                                ? ReviewColors.onPrimarySoft
                                : ReviewColors.ink2,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _MobileBottomBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onSelect;
  const _MobileBottomBar({required this.currentIndex, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: ReviewColors.surface,
        border: Border(top: BorderSide(color: ReviewColors.line)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [
              for (var i = 0; i < kReviewNavItems.length; i++)
                Expanded(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => onSelect(i),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        color: currentIndex == i
                            ? ReviewColors.primarySoft
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        currentIndex == i
                            ? kReviewNavItems[i].activeIcon
                            : kReviewNavItems[i].icon,
                        size: 24,
                        color: currentIndex == i
                            ? ReviewColors.onPrimarySoft
                            : ReviewColors.ink2,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
