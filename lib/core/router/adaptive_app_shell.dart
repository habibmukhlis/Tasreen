import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/arabic_models.dart';
import '../localization/bidi_helper.dart';
import '../providers/inspector_provider.dart';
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
    this.textDirection,
  });

  @override
  State<AdaptiveAppShell> createState() => _AdaptiveAppShellState();
}

class _AdaptiveAppShellState extends State<AdaptiveAppShell> {
  static const _destinations = [
    ('Path', Icons.route_outlined, Icons.route_rounded),
    ('Root Lab', Icons.hub_outlined, Icons.hub_rounded),
    ('Stories', Icons.menu_book_outlined, Icons.menu_book_rounded),
    ('Adventures', Icons.explore_outlined, Icons.explore_rounded),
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
          IconButton(
            tooltip: 'Toggle RTL / LTR',
            padding: const EdgeInsets.symmetric(horizontal: 6),
            constraints: const BoxConstraints(minWidth: 34, minHeight: 34),
            visualDensity: VisualDensity.compact,
            icon: const Icon(Icons.swap_horiz_rounded, color: TarseenColors.ink2),
            onPressed: widget.onToggleDirection,
          ),
          TextButton(
            style: TextButton.styleFrom(
              minimumSize: const Size(36, 34),
              padding: const EdgeInsets.symmetric(horizontal: 8),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            onPressed: widget.onChangeLanguage,
            child: Text(
              widget.bridgeLanguage.code.toUpperCase(),
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                color: TarseenColors.primary,
              ),
            ),
          ),
          const SizedBox(width: 4),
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
                IconButton(
                  tooltip: 'Toggle RTL / LTR',
                  icon: const Icon(Icons.swap_horiz_rounded, color: TarseenColors.ink2),
                  onPressed: widget.onToggleDirection,
                ),
                const SizedBox(height: 8),
              ],
            ),
            trailing: Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: IconButton(
                tooltip: 'Change Language (${widget.bridgeLanguage.code.toUpperCase()})',
                icon: const Icon(Icons.language_rounded, color: TarseenColors.primary),
                onPressed: widget.onChangeLanguage,
              ),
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
          const VerticalDivider(thickness: 1, width: 1, color: TarseenColors.line),
          SizedBox(
            width: 340,
            child: _buildRootInspectorPane(context),
          ),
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
        final activeCourse = store.getCourse(session.activeCourseId);
        final targetLabel = activeCourse != null
            ? activeCourse.targetRegisterId.toUpperCase()
            : 'MULTILINGUAL';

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
                InkWell(
                  onTap: widget.onChangeLanguage,
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                    decoration: BoxDecoration(
                      color: TarseenColors.surface2,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: TarseenColors.line),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.translate_rounded,
                            size: 18, color: TarseenColors.primary),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            '${widget.bridgeLanguage.code.toUpperCase()} → $targetLabel',
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: TarseenColors.ink,
                            ),
                          ),
                        ),
                        const Icon(Icons.arrow_drop_down, color: TarseenColors.ink2),
                      ],
                    ),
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
                for (var i = 0; i < _destinations.length; i++)
                  _buildNavItem(
                    i,
                    _destinations[i].$1,
                    _safeIndex == i ? _destinations[i].$3 : _destinations[i].$2,
                  ),
                const SizedBox(height: 16),
                Material(
                  color: Colors.transparent,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    dense: true,
                    leading: const Icon(Icons.swap_horiz_rounded,
                        color: TarseenColors.ink2),
                    title: const Text(
                      'Toggle Mirroring',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: TarseenColors.ink2,
                      ),
                    ),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    onTap: widget.onToggleDirection,
                  ),
                ),
              ],
            ),
          ),
        );
      },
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

  Widget _buildRootInspectorPane(BuildContext context) {
    return Consumer(
      builder: (context, ref, _) {
        final state = ref.watch(inspectorSelectionProvider);
        return _buildRootInspectorContent(context, state);
      },
    );
  }

  Widget _buildRootInspectorContent(
      BuildContext context, InspectorSelectionState state) {
    final bridge = widget.bridgeLanguage;
    final langCode = bridge.code;

    final rootLetters = state.root?.rootLetters ?? 'ك-ت-ب';
    final formattedRoot = rootLetters.split('-').join(' · ');
    String coreMeaning = 'Writing, Inscribing, Binding Books';
    if (state.root != null) {
      try {
        final meanings =
            jsonDecode(state.root!.coreMeaningJson) as Map<String, dynamic>;
        coreMeaning =
            meanings[langCode] as String? ?? meanings['en'] as String? ?? coreMeaning;
      } catch (_) {}
    }

    final patternArabic = state.pattern?.patternNameArabic ?? 'مَفْعَل';
    final patternTranslit = state.pattern?.transliteration ?? 'Mafʿal';
    final slotTemplate = state.pattern?.slotTemplate ?? 'مَـ[R1]ْـ[R2]َـ[R3]';
    String semanticFunction = 'Noun of Place or Time';
    if (state.pattern != null) {
      try {
        final funcs =
            jsonDecode(state.pattern!.semanticFunctionJson) as Map<String, dynamic>;
        semanticFunction =
            funcs[langCode] as String? ?? funcs['en'] as String? ?? semanticFunction;
      } catch (_) {}
    }

    bool isCognate = false;
    String cognateWord = '';
    String cognateNote = '';
    bool isWarning = false;
    if (state.vocabularyItem != null) {
      try {
        final cognates = jsonDecode(state.vocabularyItem!.cognateFlagsJson)
            as Map<String, dynamic>;
        final langCognate = cognates[langCode] as Map<String, dynamic>?;
        if (langCognate != null) {
          isCognate = langCognate['is_cognate'] as bool? ?? false;
          cognateWord = langCognate['word'] as String? ?? '';
          cognateNote = langCognate['note'] as String? ?? '';
          final noteLower = cognateNote.toLowerCase();
          isWarning = !isCognate ||
              noteLower.contains('false') ||
              noteLower.contains('warning') ||
              noteLower.contains('shift');
        }
      } catch (_) {}
    }
    if (cognateWord.isEmpty) {
      final fallback = _getCognateForBridge(bridge);
      cognateWord = fallback.word;
      cognateNote = fallback.note;
      isCognate = true;
    }

    final derivatives = state.rootDerivatives;

    return Container(
      color: TarseenColors.background,
      padding: const EdgeInsets.all(20),
      child: ListView(
        children: [
          const Row(
            children: [
              Icon(Icons.insights_rounded, size: 20, color: TarseenColors.primary),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Live Root & Wazn Inspector',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                    color: TarseenColors.ink,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Text(
                    'Active Root Core',
                    style: TextStyle(
                      fontSize: 12,
                      color: TarseenColors.ink2,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      color: TarseenColors.inverse,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Directionality(
                      textDirection: TextDirection.rtl,
                      child: Text(
                        formattedRoot,
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 4,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Core Meaning: $coreMeaning',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: TarseenColors.ink,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Card(
            color: TarseenColors.surface2,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(color: TarseenColors.line),
            ),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.architecture_rounded,
                          size: 16, color: TarseenColors.primary),
                      SizedBox(width: 6),
                      Text(
                        'Active Wazn Pattern',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                          color: TarseenColors.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Directionality(
                        textDirection: TextDirection.rtl,
                        child: Text(
                          patternArabic,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: TarseenColors.ink,
                          ),
                        ),
                      ),
                      Container(
                        padding:
                            const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: TarseenColors.surface,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: TarseenColors.line),
                        ),
                        child: Text(
                          patternTranslit,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: TarseenColors.ink2,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Mold: $slotTemplate · $semanticFunction',
                    style: const TextStyle(fontSize: 11, color: TarseenColors.ink2),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Morphological Orbit (Awzan)',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: TarseenColors.ink2,
            ),
          ),
          const SizedBox(height: 8),
          if (derivatives.isNotEmpty)
            ...derivatives.map((d) {
              String meaning = '';
              try {
                final transMap =
                    jsonDecode(d.translationsJson) as Map<String, dynamic>;
                meaning =
                    transMap[langCode] as String? ?? transMap['en'] as String? ?? '';
              } catch (_) {}
              final waznLabel = d.patternId ?? '';
              return _buildDerivativeRow(
                  d.arabicVocalized, d.transliteration, waznLabel, meaning);
            })
          else ...[
            _buildDerivativeRow(
                'مَكْتَب', 'Maktab', 'Mafʿal (Noun of Place)', 'Office / Desk'),
            _buildDerivativeRow('كِتَاب', 'Kitāb', 'Fiʿāl (Concrete Noun)', 'Book'),
            _buildDerivativeRow(
                'كَاتِب', 'Kātib', 'Fāʿil (Active Participle)', 'Writer / Author'),
          ],
          const SizedBox(height: 16),
          Card(
            color: isWarning
                ? const Color(0xFFFFFBEB)
                : TarseenColors.primarySoft.withValues(alpha: 0.65),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(
                color: isWarning ? const Color(0xFFFDE68A) : TarseenColors.line,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        isWarning
                            ? Icons.warning_amber_rounded
                            : Icons.share_location_rounded,
                        size: 18,
                        color: isWarning
                            ? TarseenColors.warning
                            : TarseenColors.primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Cognate Bridge (${bridge.code.toUpperCase()})',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                            color: isWarning
                                ? TarseenColors.warning
                                : TarseenColors.ink,
                          ),
                        ),
                      ),
                      TarseenBadge(
                        label: isWarning ? 'Nuance Note' : 'Exact Cognate',
                        background: isWarning
                            ? const Color(0xFFFEF3C7)
                            : TarseenColors.surface,
                        foreground: TarseenColors.ink,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    cognateWord,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: TarseenColors.ink,
                    ),
                  ),
                  if (cognateNote.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      cognateNote,
                      style: const TextStyle(fontSize: 12, color: TarseenColors.ink2),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDerivativeRow(
      String arabic, String translit, String wazn, String meaning) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: TarseenColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: TarseenColors.line),
      ),
      child: Row(
        children: [
          Directionality(
            textDirection: TextDirection.rtl,
            child: Text(
              arabic,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: TarseenColors.primary,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$translit · $meaning',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: TarseenColors.ink,
                  ),
                ),
                Text(
                  wazn,
                  style: const TextStyle(fontSize: 11, color: TarseenColors.ink2),
                ),
              ],
            ),
          ),
        ],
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

  _CognateInfo _getCognateForBridge(NativeLanguage lang) {
    switch (lang) {
      case NativeLanguage.arabic:
        return const _CognateInfo(
          'سَلَام / كِتَاب / مَكْتَب',
          'Shared Arabic-origin lexicon unlocks rapid comprehension across Persian, Dari, Pashto, Urdu, and Turkish.',
        );
      case NativeLanguage.urdu:
        return const _CognateInfo(
          'کتاب / مکتب',
          'Direct 100% cognate. In Urdu, کتاب is feminine, while in Arabic كِتَاب is masculine.',
        );
      case NativeLanguage.persian:
        return const _CognateInfo(
          'کتاب / مکتوب',
          'Shared Arabic loanword. Persian has no grammatical gender; Arabic enforces binary gender.',
        );
      case NativeLanguage.dari:
        return const _CognateInfo(
          'کتاب / مکتب',
          'Everyday Kabuli Dari shares deep root overlap with Arabic while preserving classical majhūl vowels.',
        );
      case NativeLanguage.pashto:
        return const _CognateInfo(
          'کتاب / مکتب',
          'Standard Pashto term for school and book. Pharyngeal consonants retain pure Arabic vocalization.',
        );
      case NativeLanguage.turkish:
        return const _CognateInfo(
          'Kitap / Mektep',
          'Vowel harmony (a->e) and final devoicing (b->p). Derived from Arabic root K-T-B.',
        );
      case NativeLanguage.english:
        return const _CognateInfo(
          'Algebra / Maktub',
          'Algebra originates from Al-Jabr; Maktub signifies fate/destiny in world literature.',
        );
    }
  }
}

class _CognateInfo {
  final String word;
  final String note;
  const _CognateInfo(this.word, this.note);
}
