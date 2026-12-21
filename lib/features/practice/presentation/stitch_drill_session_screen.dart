import 'dart:async';
import 'package:flutter/material.dart';
import '../../../core/theme/tarseen_theme.dart';

enum StitchDrillKind {
  matchPairs,
  sentenceBuilder,
  timedMatch,
  fillInBlanks,
  flashcards,
  practiceRootMatch,
  conversation,
}

/// Unified pure-Dart focus-step session screen implementing the 6 Stitch drill specs:
/// Lesson Session (Match Pairs), Sentence Builder, Timed Match Pairs,
/// Fill In Blanks, Flashcards, and Practice Hub (Triliteral Root Match).
class StitchDrillSessionScreen extends StatefulWidget {
  final StitchDrillKind initialDrill;

  const StitchDrillSessionScreen({
    super.key,
    this.initialDrill = StitchDrillKind.matchPairs,
  });

  @override
  State<StitchDrillSessionScreen> createState() =>
      _StitchDrillSessionScreenState();
}

class _StitchDrillSessionScreenState extends State<StitchDrillSessionScreen> {
  static const _sequence = [
    StitchDrillKind.matchPairs,
    StitchDrillKind.sentenceBuilder,
    StitchDrillKind.timedMatch,
    StitchDrillKind.fillInBlanks,
    StitchDrillKind.flashcards,
    StitchDrillKind.practiceRootMatch,
    StitchDrillKind.conversation,
  ];

  late int _stepIndex;

  // Match Pairs / Timed Match state
  String? _selectedAr;
  final Set<String> _matchedPairs = {};
  Timer? _timer;
  int _secondsLeft = 45;

  // Sentence Builder state
  final List<String> _bank = ['في', 'المكتبة', 'المدرسة', 'القلم'];
  final List<String> _tray = ['يقرأ', 'المعلم', 'الكتاب'];

  // Fill in Blanks state
  String _selectedLetter = 'ب';

  // Flashcard state
  bool _cardFlipped = false;

  // Practice Hub root match state
  int _selectedRootOption = 0;

  // Conversation drill state
  int? _selectedReplyIndex;
  bool _showConvTranslation = true;

  @override
  void initState() {
    super.initState();
    _stepIndex = _sequence.indexOf(widget.initialDrill).clamp(0, _sequence.length - 1);
    _syncTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  StitchDrillKind get _current => _sequence[_stepIndex];

  void _syncTimer() {
    _timer?.cancel();
    if (_current == StitchDrillKind.timedMatch) {
      _secondsLeft = 45;
      _timer = Timer.periodic(const Duration(seconds: 1), (t) {
        if (!mounted) {
          t.cancel();
          return;
        }
        if (_secondsLeft > 0) {
          setState(() => _secondsLeft--);
        } else {
          t.cancel();
        }
      });
    }
  }

  void _goTo(int next) {
    setState(() {
      _stepIndex = next.clamp(0, _sequence.length - 1);
      _selectedAr = null;
      _matchedPairs.clear();
      _cardFlipped = false;
    });
    _syncTimer();
  }

  String _titleFor(StitchDrillKind kind) {
    switch (kind) {
      case StitchDrillKind.matchPairs:
        return 'Lesson Session';
      case StitchDrillKind.sentenceBuilder:
        return 'Sentence Builder';
      case StitchDrillKind.timedMatch:
        return 'Match Pairs';
      case StitchDrillKind.fillInBlanks:
        return 'Fill In Blanks';
      case StitchDrillKind.flashcards:
        return 'Flashcards';
      case StitchDrillKind.practiceRootMatch:
        return 'Practice Hub';
      case StitchDrillKind.conversation:
        return 'Conversation';
    }
  }

  String _formatTimer(int seconds) {
    final m = (seconds ~/ 60).toString().padLeft(2, '0');
    final s = (seconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final progress = (_stepIndex + 1) / _sequence.length;
    final isLast = _stepIndex == _sequence.length - 1;

    return Scaffold(
      backgroundColor: TarseenColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Sticky App Bar
            Container(
              decoration: const BoxDecoration(
                color: TarseenColors.surface,
                border: Border(bottom: BorderSide(color: TarseenColors.line)),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 672),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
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
                            Icons.close_rounded,
                            size: 20,
                            color: TarseenColors.ink,
                          ),
                        ),
                      ),
                      Text(
                        _titleFor(_current),
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: TarseenColors.ink,
                        ),
                      ),
                      TarseenBadge(
                        label: 'Step ${_stepIndex + 1} of ${_sequence.length}',
                        background: TarseenColors.primarySoft,
                        foreground: TarseenColors.onPrimarySoft,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Progress Bar
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 672),
                  child: Container(
                    height: 12,
                    decoration: BoxDecoration(
                      color: TarseenColors.surface2,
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
                ),
              ),
            ),

            // Main Focus Step Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 672),
                    child: _buildStepBody(_current),
                  ),
                ),
              ),
            ),

            // Sticky Focus Footer Actions
            Container(
              decoration: const BoxDecoration(
                color: TarseenColors.surface,
                border: Border(top: BorderSide(color: TarseenColors.line)),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 672),
                  child: Row(
                    children: [
                      Expanded(
                        child: TactileButton(
                          label: 'Previous',
                          variant: TactileButtonVariant.secondary,
                          expand: true,
                          onPressed: _stepIndex > 0
                              ? () => _goTo(_stepIndex - 1)
                              : null,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TactileButton(
                          label: isLast ? 'Finish' : 'Next step',
                          expand: true,
                          onPressed: () {
                            if (isLast) {
                              Navigator.of(context).pop();
                            } else {
                              _goTo(_stepIndex + 1);
                            }
                          },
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

  Widget _buildStepBody(StitchDrillKind kind) {
    switch (kind) {
      case StitchDrillKind.matchPairs:
        return _buildMatchPairs(
          heading: 'Match the Arabic Pairs',
          subtitle:
              'Tap the matching pairs of Modern Standard Arabic vocabulary words and their English translations.',
          pairs: const [
            ('كتاب', 'Book'),
            ('قلم', 'Pen'),
            ('مدرسة', 'School'),
            ('ماء', 'Water'),
            ('بيت', 'House'),
          ],
          rightOrder: const ['School', 'Book', 'House', 'Water', 'Pen'],
          timed: false,
        );
      case StitchDrillKind.timedMatch:
        return _buildMatchPairs(
          heading: 'Connect the Pairs',
          subtitle:
              'Tap an Arabic term and its English match to connect them before time runs out.',
          pairs: const [
            ('شمس', 'Sun'),
            ('قمر', 'Moon'),
            ('بحر', 'Sea'),
            ('جبل', 'Mountain'),
          ],
          rightOrder: const ['Mountain', 'Sun', 'Moon', 'Sea'],
          timed: true,
        );
      case StitchDrillKind.sentenceBuilder:
        return _buildSentenceBuilder();
      case StitchDrillKind.fillInBlanks:
        return _buildFillInBlanks();
      case StitchDrillKind.flashcards:
        return _buildFlashcard();
      case StitchDrillKind.practiceRootMatch:
        return _buildPracticeRootMatch();
      case StitchDrillKind.conversation:
        return _buildConversationDrill();
    }
  }

  Widget _buildMatchPairs({
    required String heading,
    required String subtitle,
    required List<(String, String)> pairs,
    required List<String> rightOrder,
    required bool timed,
  }) {
    final mapArToEn = {for (final p in pairs) p.$1: p.$2};
    final mapEnToAr = {for (final p in pairs) p.$2: p.$1};

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          heading,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w800,
            color: TarseenColors.ink,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          subtitle,
          style: const TextStyle(
            fontSize: 14,
            color: TarseenColors.ink2,
          ),
        ),
        const SizedBox(height: 16),
        if (timed) ...[
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: TarseenColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: TarseenColors.line),
            ),
            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Vocabulary Review',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: TarseenColors.ink,
                        ),
                      ),
                      Text(
                        '1,250 words mastered · Modern Standard Arabic',
                        style: TextStyle(
                          fontSize: 13,
                          color: TarseenColors.ink2,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    TarseenBadge(
                      label: _formatTimer(_secondsLeft),
                      icon: Icons.timer_rounded,
                      background: TarseenColors.warning,
                      foreground: TarseenColors.onWarning,
                    ),
                    const SizedBox(height: 6),
                    InkWell(
                      borderRadius: BorderRadius.circular(999),
                      onTap: () {
                        setState(() {
                          _selectedAr = null;
                          _matchedPairs.clear();
                        });
                        _syncTimer();
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: TarseenColors.primary,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: const Text(
                          'Reset',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
        ],
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final pair in pairs)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _PairTileButton(
                        label: pair.$1,
                        selected: _selectedAr == pair.$1,
                        matched: _matchedPairs.contains(pair.$1),
                        onTap: () {
                          if (_matchedPairs.contains(pair.$1)) return;
                          setState(() => _selectedAr = pair.$1);
                        },
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final en in rightOrder)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _PairTileButton(
                        label: en,
                        selected: _selectedAr != null &&
                            mapArToEn[_selectedAr] == en &&
                            _matchedPairs.contains(_selectedAr),
                        matched: _matchedPairs.contains(mapEnToAr[en]),
                        onTap: () {
                          final ar = _selectedAr;
                          if (ar == null) return;
                          if (mapArToEn[ar] == en) {
                            setState(() {
                              _matchedPairs.add(ar);
                              _selectedAr = null;
                            });
                          } else {
                            setState(() => _selectedAr = null);
                          }
                        },
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSentenceBuilder() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'Build the Sentence',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w800,
            color: TarseenColors.ink,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Arrange the word tiles below to form the Modern Standard Arabic sentence meaning: The teacher reads the book in the library.',
          style: TextStyle(fontSize: 14, color: TarseenColors.ink2),
        ),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: TarseenColors.surface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: TarseenColors.line, width: 2),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Your Arabic sentence',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: TarseenColors.ink2,
                    ),
                  ),
                  Icon(
                    Icons.volume_up_rounded,
                    size: 20,
                    color: TarseenColors.ink2,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Container(
                constraints: const BoxConstraints(minHeight: 96),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: TarseenColors.surface2,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: TarseenColors.line),
                ),
                child: Directionality(
                  textDirection: TextDirection.rtl,
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final word in _tray)
                        InkWell(
                          borderRadius: BorderRadius.circular(10),
                          onTap: () {
                            setState(() {
                              _tray.remove(word);
                              _bank.add(word);
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: TarseenColors.primarySoft,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: TarseenColors.primary,
                                width: 2,
                              ),
                            ),
                            child: Text(
                              word,
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                                color: TarseenColors.onPrimarySoft,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Directionality(
          textDirection: TextDirection.rtl,
          child: Wrap(
            alignment: WrapAlignment.center,
            spacing: 10,
            runSpacing: 10,
            children: [
              for (final word in _bank)
                _PairTileButton(
                  label: word,
                  compact: true,
                  selected: false,
                  matched: false,
                  onTap: () {
                    setState(() {
                      _bank.remove(word);
                      _tray.add(word);
                    });
                  },
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFillInBlanks() {
    const letters = ['ب', 'ت', 'م', 'ن'];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'Fill In The Blanks',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w800,
            color: TarseenColors.ink,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Select the missing Arabic letter to complete the greeting correctly.',
          style: TextStyle(fontSize: 14, color: TarseenColors.ink2),
        ),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: TarseenColors.surface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: TarseenColors.line, width: 2),
          ),
          child: Column(
            children: [
              const TarseenBadge(
                label: 'Marhaban · Hello',
                icon: Icons.volume_up_rounded,
                background: TarseenColors.surface2,
                foreground: TarseenColors.ink2,
              ),
              const SizedBox(height: 18),
              Directionality(
                textDirection: TextDirection.rtl,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'مَرْحَـ',
                      style: TextStyle(
                        fontSize: 38,
                        fontWeight: FontWeight.w800,
                        color: TarseenColors.ink,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 4,
                      ),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        color: TarseenColors.primarySoft,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: TarseenColors.primary,
                          width: 2,
                        ),
                      ),
                      child: Text(
                        _selectedLetter,
                        style: const TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.w800,
                          color: TarseenColors.onPrimarySoft,
                        ),
                      ),
                    ),
                    const Text(
                      'ـاً',
                      style: TextStyle(
                        fontSize: 38,
                        fontWeight: FontWeight.w800,
                        color: TarseenColors.ink,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Directionality(
          textDirection: TextDirection.rtl,
          child: LayoutBuilder(
            builder: (context, c) {
              final cols = c.maxWidth >= 480 ? 4 : 2;
              final w = (c.maxWidth - (cols - 1) * 12) / cols;
              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  for (final letter in letters)
                    SizedBox(
                      width: w,
                      child: _PairTileButton(
                        label: letter,
                        fontSize: 28,
                        selected: _selectedLetter == letter,
                        matched: false,
                        onTap: () => setState(() => _selectedLetter = letter),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildFlashcard() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'Tap to Flip',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w800,
            color: TarseenColors.ink,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Read the Modern Standard Arabic phrase aloud, then flip the card to check your English translation memory.',
          style: TextStyle(fontSize: 14, color: TarseenColors.ink2),
        ),
        const SizedBox(height: 24),
        Material(
          color: TarseenColors.surface,
          borderRadius: BorderRadius.circular(28),
          child: InkWell(
            borderRadius: BorderRadius.circular(28),
            onTap: () => setState(() => _cardFlipped = !_cardFlipped),
            child: Container(
              constraints: const BoxConstraints(minHeight: 288),
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                border: Border.all(
                  color: _cardFlipped
                      ? TarseenColors.primary
                      : TarseenColors.line,
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 28,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const TarseenBadge(
                    label: 'Listen',
                    icon: Icons.volume_up_rounded,
                    background: TarseenColors.surface2,
                    foreground: TarseenColors.ink2,
                  ),
                  const SizedBox(height: 22),
                  Text(
                    _cardFlipped ? 'Welcome!' : 'أَهْلاً وَسَهْلاً',
                    textDirection:
                        _cardFlipped ? TextDirection.ltr : TextDirection.rtl,
                    style: const TextStyle(
                      fontSize: 38,
                      fontWeight: FontWeight.w800,
                      color: TarseenColors.ink,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _cardFlipped
                        ? 'Literal: Family and ease'
                        : 'Ahlan wa sahlan',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: TarseenColors.ink2,
                    ),
                  ),
                  const SizedBox(height: 22),
                  const TarseenBadge(
                    label: 'Tap to Flip',
                    icon: Icons.flip_rounded,
                    background: TarseenColors.primarySoft,
                    foreground: TarseenColors.onPrimarySoft,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPracticeRootMatch() {
    const options = [
      ('مَكْتَبَة', 'Library'),
      ('كَاتِب', 'Writer'),
      ('كِتَاب', 'Book'),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Milestone Reached Banner
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: TarseenColors.primarySoft,
            borderRadius: BorderRadius.circular(16),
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
                  size: 20,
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
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: TarseenColors.onPrimarySoft,
                      ),
                    ),
                    Text(
                      'You have completed 80% of your weekly Arabic vocabulary goals!',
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
        ),
        const SizedBox(height: 18),
        const Text(
          'Vocabulary Review',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w800,
            color: TarseenColors.ink,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Match the Modern Standard Arabic root letters to their correct English derived forms from Unit 3.',
          style: TextStyle(fontSize: 14, color: TarseenColors.ink2),
        ),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: TarseenColors.surface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: TarseenColors.line),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Triliteral Root',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: TarseenColors.ink2,
                    ),
                  ),
                  TarseenBadge(
                    label: 'ك - ت - ب',
                    background: TarseenColors.surface2,
                    foreground: TarseenColors.ink,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              for (var i = 0; i < options.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Material(
                    color: _selectedRootOption == i
                        ? TarseenColors.primarySoft
                        : TarseenColors.surface2,
                    borderRadius: BorderRadius.circular(14),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () => setState(() => _selectedRootOption = i),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: _selectedRootOption == i
                                ? TarseenColors.primary
                                : TarseenColors.line,
                            width: _selectedRootOption == i ? 2 : 1,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              options[i].$1,
                              textDirection: TextDirection.rtl,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color: TarseenColors.ink,
                              ),
                            ),
                            Text(
                              options[i].$2,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: _selectedRootOption == i
                                    ? TarseenColors.onPrimarySoft
                                    : TarseenColors.ink2,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
  Widget _buildConversationDrill() {
    const replies = [
      (
        'وَعَلَيْكُمُ السَّلَامُ، أَنَا بِخَيْرٍ وَالْحَمْدُ لِلَّهِ',
        'Wa alaykum as-salam, ana bi-khayr wal-hamdulillah.',
        'And peace be upon you, I am well, praise be to God.',
        true,
      ),
      (
        'مَسَاءُ الْخَيْرِ، أَيْنَ الْمَكْتَبَةُ؟',
        'Masa al-khayr, ayna al-maktabah?',
        'Good evening, where is the library?',
        false,
      ),
      (
        'شُكْراً جَزِيلاً، إِلَى اللِّقَاءِ',
        'Shukran jazilan, ila al-liqa.',
        'Thank you very much, see you later.',
        false,
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'Conversation Practice',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w800,
            color: TarseenColors.ink,
          ),
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Expanded(
              child: Text(
                'Choose the most natural reply to continue the dialogue.',
                style: TextStyle(fontSize: 14, color: TarseenColors.ink2),
              ),
            ),
            TextButton.icon(
              onPressed: () =>
                  setState(() => _showConvTranslation = !_showConvTranslation),
              icon: Icon(
                _showConvTranslation
                    ? Icons.visibility_rounded
                    : Icons.visibility_off_rounded,
                size: 16,
              ),
              label: const Text('Hints'),
            ),
          ],
        ),
        const SizedBox(height: 14),
        // Speaker Bubble
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: TarseenColors.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: TarseenColors.line),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CircleAvatar(
                radius: 20,
                backgroundColor: TarseenColors.primarySoft,
                child: Icon(
                  Icons.record_voice_over_rounded,
                  color: TarseenColors.primary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Yusuf · Cafe Host',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: TarseenColors.ink2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'السَّلَامُ عَلَيْكُمْ! كَيْفَ حَالُكَ الْيَوْمَ؟',
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: TarseenColors.ink,
                      ),
                    ),
                    if (_showConvTranslation) ...[
                      const SizedBox(height: 4),
                      const Text(
                        'As-salamu alaykum! Kayfa haluka al-yawm? · Peace be upon you! How are you today?',
                        style: TextStyle(
                          fontSize: 12,
                          color: TarseenColors.ink2,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'Your Reply',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w800,
            color: TarseenColors.ink2,
          ),
        ),
        const SizedBox(height: 8),
        for (var i = 0; i < replies.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Material(
              color: _selectedReplyIndex == i
                  ? (replies[i].$4
                      ? TarseenColors.primarySoft
                      : const Color(0xFFFFECEB))
                  : TarseenColors.surface,
              borderRadius: BorderRadius.circular(16),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => setState(() => _selectedReplyIndex = i),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: _selectedReplyIndex == i
                          ? (replies[i].$4
                              ? TarseenColors.primary
                              : TarseenColors.danger)
                          : TarseenColors.line,
                      width: _selectedReplyIndex == i ? 2 : 1,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        replies[i].$1,
                        textDirection: TextDirection.rtl,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: TarseenColors.ink,
                        ),
                      ),
                      if (_showConvTranslation) ...[
                        const SizedBox(height: 4),
                        Text(
                          '${replies[i].$2} · ${replies[i].$3}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: TarseenColors.ink2,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _PairTileButton extends StatelessWidget {
  final String label;
  final bool selected;
  final bool matched;
  final bool compact;
  final double fontSize;
  final VoidCallback onTap;

  const _PairTileButton({
    required this.label,
    required this.selected,
    required this.matched,
    this.compact = false,
    this.fontSize = 17,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bg = matched
        ? TarseenColors.surface2
        : (selected ? TarseenColors.primarySoft : TarseenColors.surface);
    final borderColor =
        selected ? TarseenColors.primary : TarseenColors.line;
    final fg = matched
        ? TarseenColors.ink2
        : (selected ? TarseenColors.onPrimarySoft : TarseenColors.ink);

    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: compact ? 18 : 14,
            vertical: compact ? 10 : 16,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: borderColor,
              width: selected ? 2 : 1.5,
            ),
            boxShadow: matched || selected
                ? null
                : const [
                    BoxShadow(
                      color: TarseenColors.line,
                      offset: Offset(0, 3),
                      blurRadius: 0,
                    ),
                  ],
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.w800,
              color: fg,
            ),
          ),
        ),
      ),
    );
  }
}
