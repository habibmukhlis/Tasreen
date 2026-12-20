import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fsrs/fsrs.dart' as fsrs;
import 'package:google_fonts/google_fonts.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/seed/seed_data.dart';
import '../../../core/localization/bidi_helper.dart';
import '../../../core/providers/inspector_provider.dart';
import '../../../models/arabic_models.dart';

/// Kalaam Diglot Weave Fading-Reader View.
///
/// Implements Pillar 2 of the Juthoor / ArabiFlow architecture:
/// Contextual reading immersion driven by structured tokens ([kalaam_stories.content_tokens_json])
/// and real-time Spaced Repetition Retrievability R(t).
///
/// Progression stages:
/// - R(t) < 0.60: Bridge language sentence ("Yesterday, the scholar went to the office...")
/// - 0.60 <= R(t) < 0.85: Diglot Weave fading ("Yesterday, the العَالِمُ went to the المَكْتَبِ...")
/// - R(t) >= 0.85: Full vocalized Arabic ("أَمْسِ، ذَهَبَ العَالِمُ إِلَى المَكْتَبِ...")
class KalaamDiglotReaderView extends StatefulWidget {
  final AppDatabase database;
  final NativeLanguage bridgeLanguage;

  const KalaamDiglotReaderView({
    super.key,
    required this.database,
    required this.bridgeLanguage,
  });

  @override
  State<KalaamDiglotReaderView> createState() => _KalaamDiglotReaderViewState();
}

class _KalaamDiglotReaderViewState extends State<KalaamDiglotReaderView> {
  // Retrievability simulation: 0.0 (Bridge Native), 0.75 (Diglot Weave), 1.0 (Full Arabic)
  double _retrievability = 0.75;
  bool _isLiveFsrsMode = false;
  List<KalaamStory> _stories = const [];
  int _selectedStoryIndex = 0;
  List<Map<String, dynamic>> _tokens = const [];
  Map<String, String> _titles = const {};
  Map<String, UserFsrsCard> _fsrsCards = const {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadStoryData();
  }

  @override
  void didUpdateWidget(covariant KalaamDiglotReaderView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.bridgeLanguage != widget.bridgeLanguage) {
      _loadStoryData();
    }
  }

  Future<void> _loadStoryData() async {
    try {
      final stories = await widget.database.getAllStories();
      final cardsMap = await widget.database.getAllFsrsCardsMap();

      if (stories.isNotEmpty) {
        final activeStory = stories[_selectedStoryIndex.clamp(0, stories.length - 1)];
        final decodedTokens = List<Map<String, dynamic>>.from(
          jsonDecode(activeStory.contentTokensJson) as List,
        );
        final decodedTitles = Map<String, String>.from(
          jsonDecode(activeStory.titleJson) as Map,
        );
        if (mounted) {
          setState(() {
            _stories = stories;
            _fsrsCards = cardsMap;
            _tokens = decodedTokens;
            _titles = decodedTitles;
            _isLoading = false;
          });
        }
        return;
      }
    } catch (_) {
      // Fallback to static seed data if database is empty/uninitialized
    }

    if (mounted) {
      setState(() {
        _tokens = SeedData.sampleStory.tokens.map((t) => t.toJson()).toList();
        _titles = SeedData.sampleStory.titles;
        _isLoading = false;
      });
    }
  }

  void _selectStory(int index) {
    if (index < 0 || index >= _stories.length) return;
    final story = _stories[index];
    final decodedTokens = List<Map<String, dynamic>>.from(
      jsonDecode(story.contentTokensJson) as List,
    );
    final decodedTitles = Map<String, String>.from(
      jsonDecode(story.titleJson) as Map,
    );
    setState(() {
      _selectedStoryIndex = index;
      _tokens = decodedTokens;
      _titles = decodedTitles;
    });
  }

  double _computeCardRetrievability(UserFsrsCard? card) {
    if (card == null) return 0.50;
    if (card.lastReview == null) {
      if (card.stability > 0) return 0.70;
      return 0.50;
    }
    fsrs.State fsrsState;
    switch (card.state) {
      case 1:
        fsrsState = fsrs.State.learning;
        break;
      case 2:
        fsrsState = fsrs.State.review;
        break;
      case 3:
        fsrsState = fsrs.State.relearning;
        break;
      case 0:
      default:
        fsrsState = fsrs.State.learning;
        break;
    }
    final fsrsCard = fsrs.Card(
      cardId: card.cardId.hashCode,
      state: fsrsState,
      step: 0,
      stability: card.stability > 0 ? card.stability : 0.1,
      difficulty: card.difficulty,
      due: DateTime.fromMillisecondsSinceEpoch(card.dueDate),
      lastReview: DateTime.fromMillisecondsSinceEpoch(card.lastReview!),
    );
    return fsrs.Scheduler().getCardRetrievability(fsrsCard);
  }

  void _inspectVocabulary(String vocabId, String surfaceArabic) async {
    final vocab = await widget.database.getVocabularyById(vocabId);
    if (!mounted) return;

    final langCode = widget.bridgeLanguage.code;
    String meaning = 'Meaning unavailable';
    String transliteration = '';
    String cognateWord = '';
    String cognateNote = '';
    String rootLetters = '';
    ArabicRoot? root;
    WaznPattern? pattern;
    List<VocabularyItem> derivatives = [];

    if (vocab != null) {
      transliteration = vocab.transliteration;
      final transMap = jsonDecode(vocab.translationsJson) as Map<String, dynamic>;
      meaning = transMap[langCode] as String? ?? transMap['en'] as String? ?? '';

      final cognateMap = jsonDecode(vocab.cognateFlagsJson) as Map<String, dynamic>;
      final langCognate = cognateMap[langCode] as Map<String, dynamic>?;
      if (langCognate != null && (langCognate['is_cognate'] as bool? ?? false)) {
        cognateWord = langCognate['word'] as String? ?? '';
        cognateNote = langCognate['note'] as String? ?? '';
      }

      root = await widget.database.getRootById(vocab.rootId);
      if (root != null) {
        rootLetters = root.rootLetters;
        derivatives = await widget.database.getVocabularyForRoot(root.id);
      }
      final patterns = await widget.database.getAllPatterns();
      if (vocab.patternId != null) {
        pattern = patterns.where((p) => p.id == vocab.patternId).firstOrNull;
      }
    }

    if (!mounted) return;

    // Update shared inspector provider state across the app
    try {
      final container = ProviderScope.containerOf(context, listen: false);
      container.read(inspectorSelectionProvider.notifier).state = InspectorSelectionState(
        vocabularyItem: vocab,
        root: root,
        pattern: pattern,
        rootDerivatives: derivatives,
      );
    } catch (_) {}

    if (!mounted) return;

    // Responsive behavior:
    // On Expanded screens (> 1024px), update Pane 3 directly without a modal popup.
    // On Compact/Medium screens (<= 1024px), open the modal bottom sheet.
    final isExpanded = MediaQuery.sizeOf(context).width > 1024;
    if (isExpanded) {
      return;
    }

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return Directionality(
          textDirection: BidiHelper.getTextDirection(widget.bridgeLanguage.code),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0F172A),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        surfaceArabic,
                        style: GoogleFonts.amiri(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            transliteration.isNotEmpty ? transliteration : surfaceArabic,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                          Text(
                            meaning,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF64748B),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                if (rootLetters.isNotEmpty) ...[
                  Row(
                    children: [
                      const Icon(Icons.hub_rounded, size: 18, color: Color(0xFF0284C7)),
                      const SizedBox(width: 8),
                      Text(
                        'Tri-Literal Root: [ $rootLetters ]',
                        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                ],
                if (cognateWord.isNotEmpty) ...[
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEFF6FF),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFFBFDBFE)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.share_location_rounded, size: 16, color: Color(0xFF0284C7)),
                            const SizedBox(width: 6),
                            Text(
                              'Shared Cognate (${widget.bridgeLanguage.code.toUpperCase()}): $cognateWord',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                                color: Color(0xFF0284C7),
                              ),
                            ),
                          ],
                        ),
                        if (cognateNote.isNotEmpty) ...[
                          const SizedBox(height: 4),
                          Text(
                            cognateNote,
                            style: const TextStyle(fontSize: 11, color: Color(0xFF334155)),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    onPressed: () => Navigator.pop(ctx),
                    icon: const Icon(Icons.check_rounded),
                    label: const Text('Got it'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  List<InlineSpan> _buildTokenSpans(BuildContext context) {
    final langCode = widget.bridgeLanguage.code;
    final bridgeStyle = BidiHelper.getBridgeTextStyle(
      context: context,
      bridgeLanguage: langCode,
      fontSize: 18,
      color: const Color(0xFF0F172A),
    );

    final spans = <InlineSpan>[];

    if (_isLiveFsrsMode) {
      // Live FSRS Mode: Each vocabulary token independently resolved against user's FSRS retrievability
      for (final token in _tokens) {
        final vocabId = token['vocab_id'] as String?;
        final surfaceAr = token['surface_ar'] as String? ?? '';
        final surfaceBridge = (token['surface_bridge'] as Map<String, dynamic>?) ?? const {};
        final bridgeText = surfaceBridge[langCode] as String? ?? surfaceBridge['en'] as String? ?? '';

        if (vocabId != null && surfaceAr.isNotEmpty) {
          final card = _fsrsCards[vocabId];
          final r = _computeCardRetrievability(card);

          if (r >= 0.85) {
            // Stage 3: Full vocalized Arabic
            spans.add(
              TextSpan(
                text: surfaceAr,
                style: GoogleFonts.amiri(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF0F172A),
                  height: 1.8,
                ),
              ),
            );
          } else if (r >= 0.60) {
            // Stage 2: Diglot Weave
            spans.add(
              BidiHelper.buildDiglotTokenSpan(
                context: context,
                surfaceArabic: surfaceAr,
                bridgeLanguage: langCode,
                onTap: () => _inspectVocabulary(vocabId, surfaceAr),
              ),
            );
          } else {
            // Stage 1: Bridge Native
            spans.add(
              TextSpan(
                text: bridgeText,
                style: bridgeStyle,
              ),
            );
          }
        } else {
          spans.add(
            TextSpan(
              text: bridgeText,
              style: bridgeStyle,
            ),
          );
        }
      }
      return spans;
    }

    // Simulation Mode: Uses interactive global _retrievability slider
    final isFullArabic = _retrievability >= 0.85;
    final isDiglotWeave = _retrievability >= 0.60 && _retrievability < 0.85;

    for (final token in _tokens) {
      final vocabId = token['vocab_id'] as String?;
      final surfaceAr = token['surface_ar'] as String? ?? '';
      final surfaceBridge = (token['surface_bridge'] as Map<String, dynamic>?) ?? const {};
      final bridgeText = surfaceBridge[langCode] as String? ?? surfaceBridge['en'] as String? ?? '';

      if (isFullArabic) {
        // Full Arabic stage
        spans.add(
          TextSpan(
            text: surfaceAr,
            style: GoogleFonts.amiri(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF0F172A),
              height: 1.8,
            ),
          ),
        );
      } else if (isDiglotWeave) {
        // Diglot Weave stage: master vocab words are swapped to Arabic
        if (vocabId != null && surfaceAr.isNotEmpty) {
          spans.add(
            BidiHelper.buildDiglotTokenSpan(
              context: context,
              surfaceArabic: surfaceAr,
              bridgeLanguage: langCode,
              onTap: () => _inspectVocabulary(vocabId, surfaceAr),
            ),
          );
        } else {
          spans.add(
            TextSpan(
              text: bridgeText,
              style: bridgeStyle,
            ),
          );
        }
      } else {
        // Bridge Native stage: everything rendered in the learner's bridge language
        spans.add(
          TextSpan(
            text: bridgeText,
            style: bridgeStyle,
          ),
        );
      }
    }

    return spans;
  }

  String _getFadingTierLabel() {
    if (_retrievability >= 0.85) {
      return 'Stage 3: Full Arabic (R ≥ 85%)';
    } else if (_retrievability >= 0.60) {
      return 'Stage 2: Diglot Weave (60% ≤ R < 85%)';
    } else {
      return 'Stage 1: Bridge Native (R < 60%)';
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    final langCode = widget.bridgeLanguage.code;
    final storyTitle = _titles[langCode] ?? _titles['en'] ?? 'Kalaam Diglot Reader';
    final textDirection = (!_isLiveFsrsMode && _retrievability >= 0.85)
        ? TextDirection.rtl
        : BidiHelper.getTextDirection(langCode);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
          children: [
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: const Color(0xFF0284C7).withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.menu_book_rounded,
                    color: Color(0xFF0284C7),
                    size: 24,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        storyTitle,
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      Text(
                        'Dynamic Diglot Weave Reader · Bridge: ${langCode.toUpperCase()}',
                        style: const TextStyle(fontSize: 12, color: Color(0xFF64748B)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Graded Stories Selector Tabs
            if (_stories.length > 1) ...[
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(_stories.length, (idx) {
                    final isSelected = idx == _selectedStoryIndex;
                    final s = _stories[idx];
                    Map<String, dynamic> tMap = {};
                    try {
                      tMap = Map<String, dynamic>.from(jsonDecode(s.titleJson) as Map);
                    } catch (_) {}
                    final t = tMap[langCode] as String? ?? tMap['en'] as String? ?? 'Story ${idx + 1}';
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        selected: isSelected,
                        label: Text('Level ${s.difficultyLevel}: $t'),
                        selectedColor: const Color(0xFF0284C7).withValues(alpha: 0.15),
                        checkmarkColor: const Color(0xFF0284C7),
                        labelStyle: TextStyle(
                          fontSize: 12,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                          color: isSelected ? const Color(0xFF0284C7) : const Color(0xFF475569),
                        ),
                        onSelected: (_) => _selectStory(idx),
                      ),
                    );
                  }),
                ),
              ),
              const SizedBox(height: 16),
            ],

            // Mode Switcher: Simulation vs Live FSRS
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.all(4),
              child: Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () => setState(() => _isLiveFsrsMode = false),
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          color: !_isLiveFsrsMode ? Colors.white : Colors.transparent,
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: !_isLiveFsrsMode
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
                              Icons.tune_rounded,
                              size: 16,
                              color: !_isLiveFsrsMode ? const Color(0xFF0284C7) : const Color(0xFF64748B),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              'Simulation Mode',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: !_isLiveFsrsMode ? FontWeight.bold : FontWeight.w500,
                                color: !_isLiveFsrsMode ? const Color(0xFF0284C7) : const Color(0xFF64748B),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: InkWell(
                      onTap: () => setState(() => _isLiveFsrsMode = true),
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          color: _isLiveFsrsMode ? Colors.white : Colors.transparent,
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: _isLiveFsrsMode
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
                              Icons.psychology_rounded,
                              size: 16,
                              color: _isLiveFsrsMode ? const Color(0xFF0284C7) : const Color(0xFF64748B),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              'Live FSRS Mode',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: _isLiveFsrsMode ? FontWeight.bold : FontWeight.w500,
                                color: _isLiveFsrsMode ? const Color(0xFF0284C7) : const Color(0xFF64748B),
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
            const SizedBox(height: 16),

            // Mode Content Card
            if (!_isLiveFsrsMode) ...[
              // FSRS Retrievability Simulator Card
              Card(
                color: const Color(0xFFF8FAFC),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                const Icon(Icons.bolt_rounded, size: 18, color: Color(0xFF0284C7)),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    _getFadingTierLabel(),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                      color: Color(0xFF0284C7),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'R(t) = ${(_retrievability * 100).toInt()}%',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF475569),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          activeTrackColor: const Color(0xFF0284C7),
                          thumbColor: const Color(0xFF0284C7),
                          overlayColor: const Color(0xFF0284C7).withValues(alpha: 0.15),
                        ),
                        child: Slider(
                          value: _retrievability,
                          min: 0.0,
                          max: 1.0,
                          divisions: 4,
                          onChanged: (val) => setState(() => _retrievability = val),
                        ),
                      ),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              'Bridge (0%)',
                              style: TextStyle(fontSize: 10, color: Color(0xFF94A3B8)),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              'Diglot (75%)',
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 10, color: Color(0xFF0284C7), fontWeight: FontWeight.w600),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              'Arabic (100%)',
                              textAlign: TextAlign.end,
                              style: TextStyle(fontSize: 10, color: Color(0xFF94A3B8)),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ] else ...[
              // Live FSRS Active Engine Card
              Card(
                color: const Color(0xFFF0FDF4),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: const BorderSide(color: Color(0xFFBBF7D0)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.memory_rounded, size: 18, color: Color(0xFF16A34A)),
                          const SizedBox(width: 8),
                          const Expanded(
                            child: Text(
                              'Live FSRS v5 Memory Engine Active',
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF16A34A)),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: const Color(0xFFDCFCE7),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Text(
                              'Active',
                              style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF15803D)),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Tokens are dynamically evaluated against your real SQLite flashcard retrievability R(t) using package:fsrs.',
                        style: TextStyle(fontSize: 12, color: Color(0xFF334155)),
                      ),
                    ],
                  ),
                ),
              ),
            ],
            const SizedBox(height: 20),

            // Story Text Area Container
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE2E8F0)),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF0F172A).withValues(alpha: 0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Directionality(
                textDirection: textDirection,
                child: Text.rich(
                  TextSpan(children: _buildTokenSpans(context)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
