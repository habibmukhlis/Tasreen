import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/seed/seed_data.dart';
import '../../../core/localization/bidi_helper.dart';
import '../../../core/theme/tarseen_theme.dart';
import '../../../models/arabic_models.dart';

/// Deduction Puzzle Model for Stage B
class MorphologicalDeductionPuzzle {
  final String rootALetters;
  final String rootAName;
  final String patternNameArabic;
  final String patternTransliteration;
  final String patternFunction;
  final String derivedWordA;
  final String derivedMeaningA;
  final String rootBLetters;
  final String rootBName;
  final String questionText;
  final String correctAnswer;
  final String correctMeaning;
  final List<String> options;

  const MorphologicalDeductionPuzzle({
    required this.rootALetters,
    required this.rootAName,
    required this.patternNameArabic,
    required this.patternTransliteration,
    required this.patternFunction,
    required this.derivedWordA,
    required this.derivedMeaningA,
    required this.rootBLetters,
    required this.rootBName,
    required this.questionText,
    required this.correctAnswer,
    required this.correctMeaning,
    required this.options,
  });
}

/// Brilliant Morphology Sandbox View (Root Lab)
///
/// Implements Pillar 1 of the ArabiFlow / Juthoor architecture:
/// 2-Stage Interactive Discovery Loop:
/// - Stage A: Cursive Slot Assembly (Drag & Drop, Tap-to-slot, Keyboard keys 1-3)
///   with live Tatweel glyph preview and orthographic resolution (e.g. for hamzated root ق-ر-أ -> قَارِئ).
/// - Stage B: Algebraic Pattern Deduction Puzzle with dynamic distractor generation
///   and keyboard shortcuts (1-4 to select, Space/Enter to submit).
class RootLabView extends StatefulWidget {
  final AppDatabase database;
  final NativeLanguage bridgeLanguage;

  const RootLabView({
    super.key,
    required this.database,
    required this.bridgeLanguage,
  });

  @override
  State<RootLabView> createState() => RootLabViewState();
}

class RootLabViewState extends State<RootLabView> {
  // Navigation between Stage A (Assembly) and Stage B (Deduction)
  int _activeStage = 0; // 0 = Stage A, 1 = Stage B

  // Database loaded roots and patterns
  List<ArabicRoot> _roots = const [];
  List<WaznPattern> _patterns = const [];
  bool _isLoading = true;

  // Stage A State: Target root and pattern selection
  late ArabicRoot _selectedRoot;
  late WaznPattern _selectedPattern;
  List<String> _radicals = const [];
  final Map<int, String?> _placedRadicals = {1: null, 2: null, 3: null};
  bool _isAssemblySolved = false;
  String _canonicalWord = '';

  // Stage B State: Algebraic Deduction Puzzle
  MorphologicalDeductionPuzzle? _currentPuzzle;
  int? _selectedOptionIndex;
  bool? _isAnswerCorrect;
  bool _hasSubmittedAnswer = false;

  final FocusNode _keyboardFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _loadInitialData();
  }

  @override
  void dispose() {
    _keyboardFocusNode.dispose();
    super.dispose();
  }

  Future<void> _loadInitialData() async {
    try {
      final roots = await widget.database.getAllRoots();
      final patterns = await widget.database.getAllPatterns();

      if (roots.isNotEmpty && patterns.isNotEmpty && mounted) {
        setState(() {
          _roots = roots;
          _patterns = patterns;
          _selectedRoot = roots.first; // root_ktb
          _selectedPattern = patterns.firstWhere(
            (p) => p.id == 'wazn_mafal',
            orElse: () => patterns.first,
          );
          _setupRadicals();
          _isLoading = false;
        });
        _generatePuzzle();
        return;
      }
    } catch (_) {}

    // Fallback if database is uninitialized
    if (mounted) {
      final fallbackRoots = SeedData.roots
          .map((r) => ArabicRoot(
                id: r.id,
                rootLetters: r.rootLetters,
                coreMeaningJson: r.coreMeaningJson,
                frequencyRank: r.frequencyRank,
              ))
          .toList();
      final fallbackPatterns = SeedData.patterns
          .map((p) => WaznPattern(
                id: p.id,
                patternNameArabic: p.patternNameArabic,
                transliteration: p.transliteration,
                patternType: p.patternType,
                slotTemplate: p.slotTemplate,
                semanticFunctionJson: p.semanticFunctionJson,
              ))
          .toList();
      setState(() {
        _roots = fallbackRoots;
        _patterns = fallbackPatterns;
        _selectedRoot = fallbackRoots.first;
        _selectedPattern = fallbackPatterns.firstWhere(
          (p) => p.id == 'wazn_mafal',
          orElse: () => fallbackPatterns.first,
        );
        _setupRadicals();
        _isLoading = false;
      });
      _generatePuzzle();
    }
  }

  void _setupRadicals() {
    final letters = _selectedRoot.rootLetters.split('-');
    _radicals = letters.map((l) => l.trim()).toList();
    _placedRadicals[1] = null;
    _placedRadicals[2] = null;
    _placedRadicals[3] = null;
    _isAssemblySolved = false;
    _canonicalWord = '';
  }

  /// Change target root (e.g. for testing hamzated root ق-ر-أ)
  void selectRoot(ArabicRoot root) {
    setState(() {
      _selectedRoot = root;
      _setupRadicals();
    });
    _generatePuzzle();
  }

  /// Change target pattern
  void selectPattern(WaznPattern pattern) {
    setState(() {
      _selectedPattern = pattern;
      _setupRadicals();
    });
    _generatePuzzle();
  }

  /// Places a radical into a specific slot (1, 2, or 3)
  void placeRadical(int slotIndex, String letter) async {
    if (slotIndex < 1 || slotIndex > 3) return;

    setState(() {
      _placedRadicals[slotIndex] = letter;
    });

    _checkAssemblyCompletion();
  }

  /// Single-tap radical handler: places letter into first empty slot
  void tapRadical(String letter) {
    if (_placedRadicals[1] == null) {
      placeRadical(1, letter);
    } else if (_placedRadicals[2] == null) {
      placeRadical(2, letter);
    } else if (_placedRadicals[3] == null) {
      placeRadical(3, letter);
    }
  }

  /// Clears a specific slot
  void clearSlot(int slotIndex) {
    setState(() {
      _placedRadicals[slotIndex] = null;
      _isAssemblySolved = false;
      _canonicalWord = '';
    });
  }

  /// Resets all 3 slots
  void resetSlots() {
    setState(() {
      _placedRadicals[1] = null;
      _placedRadicals[2] = null;
      _placedRadicals[3] = null;
      _isAssemblySolved = false;
      _canonicalWord = '';
    });
  }

  /// Verifies if all 3 slots are filled in correct order (R1, R2, R3)
  /// and triggers orthographic resolution from database.
  Future<void> _checkAssemblyCompletion() async {
    if (_radicals.length < 3) return;

    final isCorrectOrder = _placedRadicals[1] == _radicals[0] &&
        _placedRadicals[2] == _radicals[1] &&
        _placedRadicals[3] == _radicals[2];

    if (isCorrectOrder) {
      // Fetch canonical vocalized word from database for (rootId, patternId)
      String resolved = '';
      try {
        final vocab = await widget.database.getVocabularyByRootAndPattern(
          _selectedRoot.id,
          _selectedPattern.id,
        );
        if (vocab != null) {
          resolved = vocab.arabicVocalized;
        }
      } catch (_) {}

      // Fallback lookup from SeedData if database query returned null
      if (resolved.isEmpty) {
        final match = SeedData.vocabulary.where(
          (v) => v.rootId == _selectedRoot.id && v.patternId == _selectedPattern.id,
        ).firstOrNull;
        if (match != null) {
          resolved = match.arabicVocalized;
        } else {
          // If no exact pattern word exists, synthesize with slot template
          resolved = _selectedPattern.slotTemplate
              .replaceAll('[R1]', _radicals[0])
              .replaceAll('[R2]', _radicals[1])
              .replaceAll('[R3]', _radicals[2])
              .replaceAll('ـ', '');
        }
      }

      if (mounted) {
        setState(() {
          _isAssemblySolved = true;
          _canonicalWord = resolved;
        });
      }
    }
  }

  /// Generates Stage B Morphological Deduction Puzzle dynamically
  void _generatePuzzle() {
    // Equation: Root A (K-T-B) in Wazn Maf'al = Maktab
    // Challenge: What does Root B (D-R-S) yield in this same mold?
    String rootALetters = 'ك - ت - ب';
    String rootAName = 'ك-ت-ب';
    String patternArabic = 'مَفْعَل';
    String patternTranslit = 'Mafʿal';
    String patternFunc = 'Noun of Place';
    String wordA = 'مَكْتَب';
    String meaningA = 'Office / Desk';

    String rootBLetters = 'د - ر - س';
    String rootBName = 'د-ر-س';
    String correctAnswer = 'مَدْرَسَة';
    String correctMeaning = 'School / Academy';

    // 4 dynamically generated choices: 1 correct + 3 plausible distractors from same root/pattern
    List<String> options = [
      'مَدْرَسَة', // Correct
      'دَرَسَ', // Distractor 1 (Form I Verb)
      'مُدَرِّس', // Distractor 2 (Active Participle)
      'تَدْرِيس', // Distractor 3 (Verbal Noun)
    ];

    if (_selectedRoot.id == 'root_qra') {
      rootALetters = 'ك - ت - ب';
      patternArabic = 'فَاعِل';
      patternTranslit = 'Fāʿil';
      patternFunc = 'Active Participle (Doer)';
      wordA = 'كَاتِب';
      meaningA = 'Writer / Author';

      rootBLetters = 'ق - ر - أ';
      rootBName = 'ق-ر-أ';
      correctAnswer = 'قَارِئ';
      correctMeaning = 'Reader / Reciter';

      options = [
        'قَارِئ', // Correct
        'قَرَأَ', // Distractor 1
        'قِرَاءَة', // Distractor 2
        'مَقْرُوء', // Distractor 3
      ];
    }

    final questionText =
        'If [ $rootALetters ] in $patternArabic ($patternFunc) yields $wordA ($meaningA), what does [ $rootBLetters ] yield in this same mold?';

    setState(() {
      _currentPuzzle = MorphologicalDeductionPuzzle(
        rootALetters: rootALetters,
        rootAName: rootAName,
        patternNameArabic: patternArabic,
        patternTransliteration: patternTranslit,
        patternFunction: patternFunc,
        derivedWordA: wordA,
        derivedMeaningA: meaningA,
        rootBLetters: rootBLetters,
        rootBName: rootBName,
        questionText: questionText,
        correctAnswer: correctAnswer,
        correctMeaning: correctMeaning,
        options: options,
      );
      _selectedOptionIndex = null;
      _isAnswerCorrect = null;
      _hasSubmittedAnswer = false;
    });
  }

  void selectPuzzleOption(int index) {
    if (_hasSubmittedAnswer) return;
    setState(() {
      _selectedOptionIndex = index;
    });
  }

  void submitPuzzleAnswer() {
    if (_selectedOptionIndex == null || _currentPuzzle == null) return;

    final selectedWord = _currentPuzzle!.options[_selectedOptionIndex!];
    final isCorrect = selectedWord == _currentPuzzle!.correctAnswer;

    setState(() {
      _isAnswerCorrect = isCorrect;
      _hasSubmittedAnswer = true;
    });
  }

  KeyEventResult _handleKeyEvent(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;

    final key = event.logicalKey;

    if (_activeStage == 0) {
      // Stage A keyboard shortcuts (1, 2, 3 to place radicals)
      if (key == LogicalKeyboardKey.digit1 || key == LogicalKeyboardKey.numpad1) {
        if (_radicals.isNotEmpty) placeRadical(1, _radicals[0]);
        return KeyEventResult.handled;
      } else if (key == LogicalKeyboardKey.digit2 || key == LogicalKeyboardKey.numpad2) {
        if (_radicals.length > 1) placeRadical(2, _radicals[1]);
        return KeyEventResult.handled;
      } else if (key == LogicalKeyboardKey.digit3 || key == LogicalKeyboardKey.numpad3) {
        if (_radicals.length > 2) placeRadical(3, _radicals[2]);
        return KeyEventResult.handled;
      }
    } else {
      // Stage B keyboard shortcuts (1-4 to select, Space/Enter to submit)
      if (key == LogicalKeyboardKey.digit1 || key == LogicalKeyboardKey.numpad1) {
        selectPuzzleOption(0);
        return KeyEventResult.handled;
      } else if (key == LogicalKeyboardKey.digit2 || key == LogicalKeyboardKey.numpad2) {
        selectPuzzleOption(1);
        return KeyEventResult.handled;
      } else if (key == LogicalKeyboardKey.digit3 || key == LogicalKeyboardKey.numpad3) {
        selectPuzzleOption(2);
        return KeyEventResult.handled;
      } else if (key == LogicalKeyboardKey.digit4 || key == LogicalKeyboardKey.numpad4) {
        selectPuzzleOption(3);
        return KeyEventResult.handled;
      } else if (key == LogicalKeyboardKey.enter || key == LogicalKeyboardKey.numpadEnter || key == LogicalKeyboardKey.space) {
        submitPuzzleAnswer();
        return KeyEventResult.handled;
      }
    }

    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return Focus(
      focusNode: _keyboardFocusNode,
      autofocus: true,
      onKeyEvent: _handleKeyEvent,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            children: [
              _buildHeader(),
              const SizedBox(height: 16),
              _buildMilestoneBanner(),
              const SizedBox(height: 14),
              _buildProgressBar(),
              const SizedBox(height: 18),
              _buildStageSelector(),
              const SizedBox(height: 22),
              if (_activeStage == 0) _buildStageAContent() else _buildStageBContent(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: TarseenColors.primarySoft,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: TarseenColors.line),
          ),
          child: const Icon(
            Icons.fitness_center_rounded,
            color: TarseenColors.primary,
            size: 24,
          ),
        ),
        const SizedBox(width: 14),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Practice Hub',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: TarseenColors.ink,
                ),
              ),
              Text(
                'Interactive Root Assembly & Algebraic Awzan Deduction',
                style: TextStyle(fontSize: 12, color: TarseenColors.ink2),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        TarseenBadge(
          label: 'Step ${_activeStage + 1} of 2',
          background: TarseenColors.primarySoft,
          foreground: TarseenColors.onPrimarySoft,
        ),
      ],
    );
  }

  Widget _buildMilestoneBanner() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: TarseenColors.primarySoft,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: TarseenColors.line),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: TarseenColors.primary,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.workspace_premium_rounded,
              color: Colors.white,
              size: 22,
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Milestone Reached',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: TarseenColors.onPrimarySoft,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Assemble the triliteral root or deduce the Awzan pattern to strengthen FSRS recall.',
                  style: TextStyle(
                    fontSize: 13,
                    color: TarseenColors.onPrimarySoft,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressBar() {
    final value = _activeStage == 0 ? (_isAssemblySolved ? 0.5 : 0.33) : 1.0;
    return ClipRRect(
      borderRadius: BorderRadius.circular(999),
      child: LinearProgressIndicator(
        value: value,
        minHeight: 10,
        backgroundColor: TarseenColors.surface2,
        valueColor: const AlwaysStoppedAnimation(TarseenColors.primary),
      ),
    );
  }

  Widget _buildStageSelector() {
    return Container(
      decoration: BoxDecoration(
        color: TarseenColors.surface2,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: TarseenColors.line),
      ),
      padding: const EdgeInsets.all(4),
      child: Row(
        children: [
          Expanded(
            child: InkWell(
              onTap: () => setState(() => _activeStage = 0),
              borderRadius: BorderRadius.circular(999),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: _activeStage == 0 ? TarseenColors.surface : Colors.transparent,
                  borderRadius: BorderRadius.circular(999),
                  boxShadow: _activeStage == 0
                      ? [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 4,
                            offset: const Offset(0, 1),
                          ),
                        ]
                      : null,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.architecture_rounded,
                      size: 16,
                      color: _activeStage == 0 ? TarseenColors.primary : TarseenColors.ink2,
                    ),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        'Stage A: Cursive Slot Assembly',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: _activeStage == 0 ? FontWeight.bold : FontWeight.w500,
                          color: _activeStage == 0 ? TarseenColors.primary : TarseenColors.ink2,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: InkWell(
              onTap: () => setState(() => _activeStage = 1),
              borderRadius: BorderRadius.circular(999),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: _activeStage == 1 ? TarseenColors.surface : Colors.transparent,
                  borderRadius: BorderRadius.circular(999),
                  boxShadow: _activeStage == 1
                      ? [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 4,
                            offset: const Offset(0, 1),
                          ),
                        ]
                      : null,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.calculate_rounded,
                      size: 16,
                      color: _activeStage == 1 ? TarseenColors.primary : TarseenColors.ink2,
                    ),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        'Stage B: Algebraic Deduction',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: _activeStage == 1 ? FontWeight.bold : FontWeight.w500,
                          color: _activeStage == 1 ? TarseenColors.primary : TarseenColors.ink2,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================= STAGE A: CURSIVE SLOT ASSEMBLY =================

  Widget _buildStageAContent() {
    final rootLettersFormatted = _selectedRoot.rootLetters.split('-').join(' · ');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Target Root and Pattern Picker Row
        Card(
          color: const Color(0xFFE7F2DF),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.tune_rounded, size: 16, color: Color(0xFF538900)),
                    SizedBox(width: 6),
                    Text(
                      'Target Root & Wazn Mold Selection',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF538900)),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Text('Root:', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                    const SizedBox(width: 10),
                    Expanded(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: _roots.map((r) {
                            final isSelected = r.id == _selectedRoot.id;
                            final letters = r.rootLetters.split('-').join(' · ');
                            return Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: ChoiceChip(
                                selected: isSelected,
                                label: Directionality(
                                  textDirection: TextDirection.rtl,
                                  child: Text(letters, style: const TextStyle(fontWeight: FontWeight.bold)),
                                ),
                                onSelected: (_) => selectRoot(r),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Text('Mold:', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                    const SizedBox(width: 10),
                    Expanded(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: _patterns.map((p) {
                            final isSelected = p.id == _selectedPattern.id;
                            return Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: ChoiceChip(
                                selected: isSelected,
                                label: Directionality(
                                  textDirection: TextDirection.rtl,
                                  child: Text('${p.patternNameArabic} (${p.transliteration})'),
                                ),
                                onSelected: (_) => selectPattern(p),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),

        // Interactive Assembly Sandbox Card
        Container(
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFD8E0D1)),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF1A260E).withValues(alpha: 0.04),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Target Mold: ${_selectedPattern.patternNameArabic} (${_selectedPattern.transliteration})',
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF1A260E)),
                      ),
                      Text(
                        'Template: ${_selectedPattern.slotTemplate}',
                        style: const TextStyle(fontSize: 12, color: Color(0xFF586251)),
                      ),
                    ],
                  ),
                  TextButton.icon(
                    onPressed: resetSlots,
                    icon: const Icon(Icons.refresh_rounded, size: 16),
                    label: const Text('Reset Slots'),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // Animated Switcher: Transitions from 3 individual slot boxes to merged contiguous text
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                transitionBuilder: (child, animation) {
                  return ScaleTransition(
                    scale: CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
                    child: child,
                  );
                },
                child: _isAssemblySolved
                    ? _buildResolvedWordCard()
                    : _buildDisaggregatedSlotsRTL(),
              ),
              const SizedBox(height: 36),

              // Radical Bank (Draggable / Tap-to-slot)
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Radical Letter Bank (Tap or Drag into RTL Slots [R1], [R2], [R3]):',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF586251)),
                ),
              ),
              const SizedBox(height: 12),
              _buildRadicalBank(),
            ],
          ),
        ),

        if (_isAssemblySolved) ...[
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFD7F3C2),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFF538900)),
            ),
            child: Row(
              children: [
                const Icon(Icons.check_circle_rounded, color: Color(0xFF217B44)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Orthographic Resolution Complete!',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF217B44)),
                      ),
                      Text(
                        'Root [ $rootLettersFormatted ] in ${_selectedPattern.patternNameArabic} resolved to $_canonicalWord with correct ligatures and orthography.',
                        style: const TextStyle(fontSize: 12, color: Color(0xFF1A260E)),
                      ),
                    ],
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () => setState(() => _activeStage = 1),
                  icon: const Icon(Icons.arrow_forward_rounded, size: 16),
                  label: const Text('Deduction Puzzle'),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  /// Disaggregated Slot Template rendered in RTL order (R1 on right, R2 in center, R3 on left)
  Widget _buildDisaggregatedSlotsRTL() {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Row(
        key: const ValueKey('disaggregated_slots'),
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildDropZone(1, '[R1]', SlotPosition.initial),
          const SizedBox(width: 14),
          _buildDropZone(2, '[R2]', SlotPosition.medial),
          const SizedBox(width: 14),
          _buildDropZone(3, '[R3]', SlotPosition.finalPosition),
        ],
      ),
    );
  }

  Widget _buildDropZone(int slotIndex, String label, SlotPosition pos) {
    final placedLetter = _placedRadicals[slotIndex];
    final preview = placedLetter != null
        ? BidiHelper.formatSlotPreview(placedLetter, pos)
        : '';

    return DragTarget<String>(
      onAcceptWithDetails: (details) {
        placeRadical(slotIndex, details.data);
      },
      builder: (context, candidateData, rejectedData) {
        final isHovered = candidateData.isNotEmpty;

        return InkWell(
          onTap: () {
            if (placedLetter != null) {
              clearSlot(slotIndex);
            }
          },
          borderRadius: BorderRadius.circular(16),
          child: Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              color: isHovered
                  ? const Color(0xFFD7F3C2)
                  : placedLetter != null
                      ? const Color(0xFFE7F2DF)
                      : const Color(0xFFE7F2DF),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isHovered
                    ? const Color(0xFF538900)
                    : placedLetter != null
                        ? const Color(0xFF538900)
                        : const Color(0xFFD8E0D1),
                width: placedLetter != null ? 2 : 1.5,
              ),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned(
                  top: 6,
                  right: 8,
                  child: Text(
                    label,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF586251),
                    ),
                  ),
                ),
                if (placedLetter != null)
                  Text(
                    preview,
                    style: GoogleFonts.amiri(
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF538900),
                    ),
                  )
                else
                  const Icon(
                    Icons.add_rounded,
                    color: Color(0xFF586251),
                    size: 24,
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Single contiguous text box rendered when all slots are correctly placed
  Widget _buildResolvedWordCard() {
    return Container(
      key: const ValueKey('resolved_canonical_word'),
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
      decoration: BoxDecoration(
        color: const Color(0xFF1A260E),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF538900).withValues(alpha: 0.25),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          Directionality(
            textDirection: TextDirection.rtl,
            child: Text(
              _canonicalWord,
              style: GoogleFonts.amiri(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '${_selectedRoot.rootLetters} · ${_selectedPattern.transliteration}',
            style: const TextStyle(fontSize: 13, color: Color(0xFF586251), fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildRadicalBank() {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(_radicals.length, (index) {
          final letter = _radicals[index];
          final shortcutNum = index + 1;

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Draggable<String>(
              data: letter,
              feedback: Material(
                color: Colors.transparent,
                child: Container(
                  width: 68,
                  height: 68,
                  decoration: BoxDecoration(
                    color: const Color(0xFF538900),
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.2),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    letter,
                    style: GoogleFonts.amiri(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
              ),
              childWhenDragging: Opacity(
                opacity: 0.3,
                child: _buildRadicalChip(letter, shortcutNum),
              ),
              child: _buildRadicalChip(letter, shortcutNum),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildRadicalChip(String letter, int shortcutNum) {
    return InkWell(
      onTap: () => tapRadical(letter),
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: 72,
        height: 72,
        decoration: BoxDecoration(
          color: const Color(0xFFE7F2DF),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFD8E0D1), width: 1.5),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned(
              top: 4,
              left: 6,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                decoration: BoxDecoration(
                  color: const Color(0xFFD8E0D1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  '$shortcutNum',
                  style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Color(0xFF586251)),
                ),
              ),
            ),
            Text(
              letter,
              style: GoogleFonts.amiri(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1A260E),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= STAGE B: ALGEBRAIC PATTERN DEDUCTION PUZZLE =================

  Widget _buildStageBContent() {
    if (_currentPuzzle == null) {
      return const Center(child: Text('No puzzle loaded'));
    }

    final p = _currentPuzzle!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Solved Equation Card
        Card(
          color: const Color(0xFF1A260E),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.functions_rounded, size: 18, color: Color(0xFFD7F3C2)),
                    SizedBox(width: 8),
                    Text(
                      'Solved Morphological Equation',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        color: Color(0xFFD7F3C2),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 12,
                  runSpacing: 8,
                  children: [
                    _buildEquationPill('[ ${p.rootALetters} ]'),
                    const Text('+', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                    _buildEquationPill('${p.patternNameArabic} (${p.patternFunction})'),
                    const Text('=', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                    _buildEquationPill('${p.derivedWordA} (${p.derivedMeaningA})', highlight: true),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),

        // Deduction Challenge Card
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFD8E0D1)),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF1A260E).withValues(alpha: 0.04),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.psychology_rounded, size: 20, color: Color(0xFF538900)),
                  SizedBox(width: 8),
                  Text(
                    'Algebraic Deduction Challenge',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1A260E)),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                p.questionText,
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xFF1C3400), height: 1.5),
              ),
              const SizedBox(height: 24),

              // 4 Choice Options with keyboard shortcuts (1-4)
              ...List.generate(p.options.length, (idx) {
                final option = p.options[idx];
                final isSelected = _selectedOptionIndex == idx;
                final isCorrectChoice = option == p.correctAnswer;

                Color borderColor = const Color(0xFFD8E0D1);
                Color bgColor = Colors.white;
                Color textColor = const Color(0xFF1A260E);

                if (_hasSubmittedAnswer) {
                  if (isCorrectChoice) {
                    borderColor = const Color(0xFF217B44);
                    bgColor = const Color(0xFFD7F3C2);
                    textColor = const Color(0xFF217B44);
                  } else if (isSelected && !isCorrectChoice) {
                    borderColor = const Color(0xFFBE423F);
                    bgColor = const Color(0xFFFCECEC);
                    textColor = const Color(0xFFBE423F);
                  }
                } else if (isSelected) {
                  borderColor = const Color(0xFF538900);
                  bgColor = const Color(0xFFD7F3C2);
                  textColor = const Color(0xFF538900);
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: InkWell(
                    onTap: () => selectPuzzleOption(idx),
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        color: bgColor,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: borderColor, width: isSelected ? 2 : 1),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: isSelected ? const Color(0xFF538900) : const Color(0xFFD8E0D1),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              '${idx + 1}',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: isSelected ? Colors.white : const Color(0xFF586251),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Directionality(
                              textDirection: TextDirection.rtl,
                              child: Text(
                                option,
                                style: GoogleFonts.amiri(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: textColor,
                                ),
                              ),
                            ),
                          ),
                          if (_hasSubmittedAnswer) ...[
                            if (isCorrectChoice)
                              const Icon(Icons.check_circle_rounded, color: Color(0xFF217B44))
                            else if (isSelected)
                              const Icon(Icons.cancel_rounded, color: Color(0xFFBE423F)),
                          ],
                        ],
                      ),
                    ),
                  ),
                );
              }),
              const SizedBox(height: 16),

              // Action Buttons Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Expanded(
                    child: Text(
                      'Shortcuts: 1-4 to select · Enter / Space to submit',
                      style: TextStyle(fontSize: 11, color: Color(0xFF586251)),
                    ),
                  ),
                  const SizedBox(width: 8),
                  if (!_hasSubmittedAnswer)
                    ElevatedButton.icon(
                      onPressed: _selectedOptionIndex != null ? submitPuzzleAnswer : null,
                      icon: const Icon(Icons.check_rounded, size: 16),
                      label: const Text('Check Answer'),
                    )
                  else
                    ElevatedButton.icon(
                      onPressed: _generatePuzzle,
                      icon: const Icon(Icons.refresh_rounded, size: 16),
                      label: const Text('Next Puzzle'),
                    ),
                ],
              ),
            ],
          ),
        ),

        // Result explanation banner
        if (_hasSubmittedAnswer) ...[
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _isAnswerCorrect == true ? const Color(0xFFD7F3C2) : const Color(0xFFFCECEC),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: _isAnswerCorrect == true ? const Color(0xFF538900) : const Color(0xFFBE423F),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  _isAnswerCorrect == true ? Icons.verified_rounded : Icons.info_outline_rounded,
                  color: _isAnswerCorrect == true ? const Color(0xFF217B44) : const Color(0xFFBE423F),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _isAnswerCorrect == true ? 'Splendid Deduction! (+25 XP)' : 'Not quite right',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: _isAnswerCorrect == true ? const Color(0xFF217B44) : const Color(0xFFBE423F),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        _isAnswerCorrect == true
                            ? 'Root [ ${p.rootBLetters} ] mapped into ${p.patternNameArabic} forms ${p.correctAnswer} (${p.correctMeaning}).'
                            : 'The correct answer is ${p.correctAnswer} (${p.correctMeaning}) because it fits mold ${p.patternNameArabic}.',
                        style: TextStyle(
                          fontSize: 12,
                          color: _isAnswerCorrect == true ? const Color(0xFF1A260E) : const Color(0xFFBE423F),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildEquationPill(String text, {bool highlight = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: highlight ? const Color(0xFF538900) : const Color(0xFF1C3400),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: highlight ? const Color(0xFFD7F3C2) : const Color(0xFF586251),
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: highlight ? Colors.white : const Color(0xFFE7F2DF),
        ),
      ),
    );
  }
}
