import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/arabic_models.dart';
import '../localization/bidi_helper.dart';
import '../providers/inspector_provider.dart';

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
  bool _hasProviderScope(BuildContext context) {
    try {
      ProviderScope.containerOf(context, listen: false);
      return true;
    } catch (_) {
      return false;
    }
  }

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
      appBar: AppBar(
        title: const Text(
          'Juthoor · جذور',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        actions: [
          _buildStreakBadge(),
          _buildXpBadge(),
          IconButton(
            tooltip: 'Toggle RTL / LTR',
            icon: const Icon(Icons.swap_horiz_rounded),
            onPressed: widget.onToggleDirection,
          ),
          TextButton(
            onPressed: widget.onChangeLanguage,
            child: Text(
              widget.bridgeLanguage.code.toUpperCase(),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      body: widget.child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: widget.selectedIndex,
        onDestinationSelected: widget.onDestinationSelected,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.account_tree_outlined),
            selectedIcon: Icon(Icons.account_tree_rounded),
            label: 'Learn',
          ),
          NavigationDestination(
            icon: Icon(Icons.hub_outlined),
            selectedIcon: Icon(Icons.hub_rounded),
            label: 'Roots',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book_rounded),
            label: 'Stories',
          ),
          NavigationDestination(
            icon: Icon(Icons.record_voice_over_outlined),
            selectedIcon: Icon(Icons.record_voice_over_rounded),
            label: 'Speaking',
          ),
        ],
      ),
    );
  }

  /// Medium Layout (600px - 1024px: Tablets / Foldables)
  Widget _buildMediumLayout(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: widget.selectedIndex,
            onDestinationSelected: widget.onDestinationSelected,
            labelType: NavigationRailLabelType.selected,
            scrollable: true,
            trailingAtBottom: true,
            leading: Column(
              children: [
                const SizedBox(height: 12),
                _buildStreakBadge(),
                const SizedBox(height: 8),
                _buildXpBadge(),
                const SizedBox(height: 8),
                IconButton(
                  tooltip: 'Toggle RTL / LTR',
                  icon: const Icon(Icons.swap_horiz_rounded),
                  onPressed: widget.onToggleDirection,
                ),
                const SizedBox(height: 12),
              ],
            ),
            trailing: Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: IconButton(
                tooltip: 'Change Language (${widget.bridgeLanguage.code.toUpperCase()})',
                icon: const Icon(Icons.language_rounded),
                onPressed: widget.onChangeLanguage,
              ),
            ),
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.account_tree_outlined),
                selectedIcon: Icon(Icons.account_tree_rounded),
                label: Text('Learn'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.hub_outlined),
                selectedIcon: Icon(Icons.hub_rounded),
                label: Text('Roots'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.menu_book_outlined),
                selectedIcon: Icon(Icons.menu_book_rounded),
                label: Text('Stories'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.record_voice_over_outlined),
                selectedIcon: Icon(Icons.record_voice_over_rounded),
                label: Text('Speaking'),
              ),
            ],
          ),
          const VerticalDivider(thickness: 1, width: 1, color: Color(0xFFE2E8F0)),
          Expanded(child: widget.child),
        ],
      ),
    );
  }

  /// Expanded 3-Pane Layout (> 1024px: Desktops, Large Tablets, Wide Web)
  Widget _buildExpanded3PaneLayout(BuildContext context) {
    return Scaffold(
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Pane 1: Persistent Navigation (240px)
          SizedBox(
            width: 240,
            child: _buildPersistentNavPane(context),
          ),
          const VerticalDivider(thickness: 1, width: 1, color: Color(0xFFE2E8F0)),

          // Pane 2: Main Interactive Canvas (Flex)
          Expanded(child: widget.child),
          const VerticalDivider(thickness: 1, width: 1, color: Color(0xFFE2E8F0)),

          // Pane 3: Live Root & Wazn Inspector (340px)
          SizedBox(
            width: 340,
            child: _buildRootInspectorPane(context),
          ),
        ],
      ),
    );
  }

  Widget _buildPersistentNavPane(BuildContext context) {
    return Material(
      color: Colors.white,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: const Color(0xFF0284C7).withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.auto_stories_rounded,
                    color: Color(0xFF0284C7),
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'Juthoor (جذور)',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                _buildStreakBadge(),
                const SizedBox(width: 8),
                _buildXpBadge(),
              ],
            ),
            const SizedBox(height: 16),
            InkWell(
              onTap: widget.onChangeLanguage,
              borderRadius: BorderRadius.circular(8),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.translate_rounded, size: 18, color: Color(0xFF64748B)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Bridge: ${widget.bridgeLanguage.code.toUpperCase()} -> AR',
                        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                      ),
                    ),
                    const Icon(Icons.arrow_drop_down, color: Color(0xFF64748B)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'CURRICULUM',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Color(0xFF94A3B8),
                letterSpacing: 1.1,
              ),
            ),
            const SizedBox(height: 8),
            _buildNavItem(0, 'Learn Tree', Icons.account_tree_rounded),
            _buildNavItem(1, 'Root Lab', Icons.hub_rounded),
            _buildNavItem(2, 'Story Library', Icons.menu_book_rounded),
            _buildNavItem(3, 'Speaking Studio', Icons.record_voice_over_rounded),
            const SizedBox(height: 20),
            Material(
              color: Colors.transparent,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              child: ListTile(
                dense: true,
                leading: const Icon(Icons.swap_horiz_rounded),
                title: const Text('Toggle Mirroring'),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                onTap: widget.onToggleDirection,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, String title, IconData icon) {
    final isSelected = widget.selectedIndex == index;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Material(
        color: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: ListTile(
          dense: true,
          selected: isSelected,
          selectedTileColor: const Color(0xFF0284C7).withValues(alpha: 0.1),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          leading: Icon(
            icon,
            color: isSelected ? const Color(0xFF0284C7) : const Color(0xFF64748B),
          ),
          title: Text(
            title,
            style: TextStyle(
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              color: isSelected ? const Color(0xFF0284C7) : const Color(0xFF334155),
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

  Widget _buildRootInspectorContent(BuildContext context, InspectorSelectionState state) {
    final bridge = widget.bridgeLanguage;
    final langCode = bridge.code;

    // 1. Root data
    final rootLetters = state.root?.rootLetters ?? 'ك-ت-ب';
    final formattedRoot = rootLetters.split('-').join(' · ');
    String coreMeaning = 'Writing, Inscribing, Binding Books';
    if (state.root != null) {
      try {
        final meanings = jsonDecode(state.root!.coreMeaningJson) as Map<String, dynamic>;
        coreMeaning = meanings[langCode] as String? ?? meanings['en'] as String? ?? coreMeaning;
      } catch (_) {}
    }

    // 2. Wazn Pattern data
    final patternArabic = state.pattern?.patternNameArabic ?? 'مَفْعَل';
    final patternTranslit = state.pattern?.transliteration ?? 'Mafʿal';
    final slotTemplate = state.pattern?.slotTemplate ?? 'مَـ[R1]ْـ[R2]َـ[R3]';
    String semanticFunction = 'Noun of Place or Time';
    if (state.pattern != null) {
      try {
        final funcs = jsonDecode(state.pattern!.semanticFunctionJson) as Map<String, dynamic>;
        semanticFunction = funcs[langCode] as String? ?? funcs['en'] as String? ?? semanticFunction;
      } catch (_) {}
    }

    // 3. Cognate data
    bool isCognate = false;
    String cognateWord = '';
    String cognateNote = '';
    bool isWarning = false;
    if (state.vocabularyItem != null) {
      try {
        final cognates = jsonDecode(state.vocabularyItem!.cognateFlagsJson) as Map<String, dynamic>;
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

    // 4. Derivatives
    final derivatives = state.rootDerivatives;

    return Container(
      color: const Color(0xFFF8FAFC),
      padding: const EdgeInsets.all(20),
      child: ListView(
        children: [
          const Row(
            children: [
              Icon(Icons.insights_rounded, size: 20, color: Color(0xFF0284C7)),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Live Root & Wazn Inspector',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Active Root Core Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Text(
                    'Active Root Core',
                    style: TextStyle(fontSize: 12, color: Color(0xFF64748B), fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0F172A),
                      borderRadius: BorderRadius.circular(12),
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
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          // Active Wazn Pattern Card
          Card(
            color: const Color(0xFFF1F5F9),
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.architecture_rounded, size: 16, color: Color(0xFF0284C7)),
                      SizedBox(width: 6),
                      Text(
                        'Active Wazn Pattern',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Color(0xFF0284C7)),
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
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: const Color(0xFFCBD5E1)),
                        ),
                        child: Text(
                          patternTranslit,
                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF475569)),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Mold: $slotTemplate · $semanticFunction',
                    style: const TextStyle(fontSize: 11, color: Color(0xFF475569)),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Derivative Orbit
          const Text(
            'Morphological Orbit (Awzan)',
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF475569)),
          ),
          const SizedBox(height: 8),
          if (derivatives.isNotEmpty)
            ...derivatives.map((d) {
              String meaning = '';
              try {
                final transMap = jsonDecode(d.translationsJson) as Map<String, dynamic>;
                meaning = transMap[langCode] as String? ?? transMap['en'] as String? ?? '';
              } catch (_) {}
              final waznLabel = d.patternId ?? '';
              return _buildDerivativeRow(d.arabicVocalized, d.transliteration, waznLabel, meaning);
            })
          else ...[
            _buildDerivativeRow('مَكْتَب', 'Maktab', 'Mafʿal (Noun of Place)', 'Office / Desk'),
            _buildDerivativeRow('كِتَاب', 'Kitāb', 'Fiʿāl (Concrete Noun)', 'Book'),
            _buildDerivativeRow('كَاتِب', 'Kātib', 'Fāʿil (Active Participle)', 'Writer / Author'),
            _buildDerivativeRow('مَكْتُوب', 'Maktūb', 'Mafʿūl (Passive Participle)', 'Written / Letter'),
            _buildDerivativeRow('مَكْتَبَة', 'Maktabah', 'Mafʿalah (Place of Abundance)', 'Library / Bookstore'),
          ],
          const SizedBox(height: 16),
          // Bridge Language Cognate Card
          Card(
            color: isWarning ? const Color(0xFFFFFBEB) : const Color(0xFFEFF6FF),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(
                color: isWarning ? const Color(0xFFFDE68A) : const Color(0xFFBFDBFE),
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
                        isWarning ? Icons.warning_amber_rounded : Icons.share_location_rounded,
                        size: 18,
                        color: isWarning ? const Color(0xFFD97706) : const Color(0xFF0284C7),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Cognate Bridge (${bridge.code.toUpperCase()})',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                            color: isWarning ? const Color(0xFFB45309) : const Color(0xFF0284C7),
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: isWarning ? const Color(0xFFFEF3C7) : const Color(0xFFDBEAFE),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          isWarning ? 'Nuance Note' : 'Exact Cognate',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: isWarning ? const Color(0xFF92400E) : const Color(0xFF1E40AF),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    cognateWord,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  if (cognateNote.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      cognateNote,
                      style: const TextStyle(fontSize: 12, color: Color(0xFF334155)),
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

  Widget _buildDerivativeRow(String arabic, String translit, String wazn, String meaning) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          Directionality(
            textDirection: TextDirection.rtl,
            child: Text(
              arabic,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0284C7)),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$translit · $meaning',
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                ),
                Text(
                  wazn,
                  style: const TextStyle(fontSize: 11, color: Color(0xFF64748B)),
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
        color: const Color(0xFFFFF7ED),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFFDBA74)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.local_fire_department_rounded,
            size: 18,
            color: Color(0xFFEA580C),
          ),
          const SizedBox(width: 4),
          Text(
            '${widget.dailyStreak}d',
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: Color(0xFFEA580C),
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
        color: const Color(0xFFFEFCE8),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFFDE047)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.bolt_rounded,
            size: 18,
            color: Color(0xFFCA8A04),
          ),
          const SizedBox(width: 4),
          Text(
            '${widget.totalXp} XP',
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: Color(0xFFCA8A04),
            ),
          ),
        ],
      ),
    );
  }

  _CognateInfo _getCognateForBridge(NativeLanguage lang) {
    switch (lang) {
      case NativeLanguage.urdu:
        return const _CognateInfo('کتاب / مکتب', 'Direct 100% cognate. In Urdu, کتاب is feminine, while in Arabic كِتَاب is masculine.');
      case NativeLanguage.persian:
        return const _CognateInfo('کتاب / مکتوب', 'Shared Arabic loanword. Persian has no grammatical gender; Arabic enforces binary gender.');
      case NativeLanguage.pashto:
        return const _CognateInfo('کتاب / مکتب', 'Standard Pashto term for school and book. Pharyngeal consonants retain pure Arabic vocalization.');
      case NativeLanguage.turkish:
        return const _CognateInfo('Kitap / Mektep', 'Vowel harmony (a->e) and final devoicing (b->p). Derived from Arabic root K-T-B.');
      case NativeLanguage.english:
        return const _CognateInfo('Algebra / Maktub', 'Algebra originates from Al-Jabr; Maktub signifies fate/destiny in world literature.');
    }
  }
}

class _CognateInfo {
  final String word;
  final String note;
  const _CognateInfo(this.word, this.note);
}
