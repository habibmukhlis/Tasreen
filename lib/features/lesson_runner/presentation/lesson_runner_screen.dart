import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/domain/domain.dart';
import '../../../core/localization/bidi_helper.dart';
import '../../../core/providers/tarseen_providers.dart';
import '../../../core/theme/tarseen_theme.dart';

/// Duolingo × Brilliant interactive Lesson Runner powered directly by [LessonAssembler].
///
/// Supports all 5 declarative step types (`concept_card`, `root_builder`,
/// `word_bank`, `listening`, `kalaam_weave`), wrong-answer retry loops,
/// register-isolated FSRS updates, and multi-script Bidi rendering.
class LessonRunnerScreen extends ConsumerStatefulWidget {
  final LessonSession session;

  const LessonRunnerScreen({
    super.key,
    required this.session,
  });

  @override
  ConsumerState<LessonRunnerScreen> createState() => _LessonRunnerScreenState();
}

class _LessonRunnerScreenState extends ConsumerState<LessonRunnerScreen> {
  late final List<ResolvedLessonStep> _queue;
  final Set<String> _retriedStepIds = {};

  int _index = 0;
  DateTime _stepStartedAt = DateTime.now();

  // Interactive per-step answer buffers
  final List<String> _pickedTokens = [];
  String? _selectedOption;
  StepGradeResult? _grade;
  bool _lessonFinished = false;
  int _earnedXp = 0;

  @override
  void initState() {
    super.initState();
    _queue = List<ResolvedLessonStep>.from(widget.session.steps);
    _stepStartedAt = DateTime.now();
  }

  ResolvedLessonStep get _currentStep => _queue[_index];

  bool get _canSubmit {
    if (_grade != null) return true;
    return switch (_currentStep.step.stepType) {
      LessonStepType.conceptCard => true,
      LessonStepType.rootBuilder => _pickedTokens.isNotEmpty,
      LessonStepType.wordBank => _pickedTokens.isNotEmpty,
      LessonStepType.listening => _selectedOption != null,
      LessonStepType.kalaamWeave => _selectedOption != null,
    };
  }

  Object? _collectUserAnswer() {
    return switch (_currentStep.step.stepType) {
      LessonStepType.conceptCard => null,
      LessonStepType.rootBuilder => List<String>.from(_pickedTokens),
      LessonStepType.wordBank => List<String>.from(_pickedTokens),
      LessonStepType.listening => _selectedOption,
      LessonStepType.kalaamWeave => _selectedOption,
    };
  }

  void _onCheckOrContinue() {
    if (_grade == null) {
      final assembler = ref.read(lessonAssemblerProvider);
      final elapsedMs = DateTime.now().difference(_stepStartedAt).inMilliseconds;
      final nowMs = DateTime.now().toUtc().millisecondsSinceEpoch;
      final (grade, _) = assembler.submitStepAnswer(
        userId: kTarseenDefaultUserId,
        deviceId: kTarseenDefaultDeviceId,
        resolvedStep: _currentStep,
        userAnswer: _collectUserAnswer(),
        nowMs: nowMs,
        elapsedMs: elapsedMs,
      );

      // Re-queue wrong answers once so the learner finishes with mastery.
      if (!grade.isCorrect && !_retriedStepIds.contains(_currentStep.step.id)) {
        _retriedStepIds.add(_currentStep.step.id);
        _queue.add(_currentStep);
      }

      setState(() => _grade = grade);
      return;
    }

    // Advance to next step or complete lesson.
    if (_index + 1 >= _queue.length) {
      final (xpEntry, _) = ref
          .read(tarseenSessionStateProvider.notifier)
          .completeLesson(session: widget.session);
      setState(() {
        _lessonFinished = true;
        _earnedXp = xpEntry.xpAmount;
      });
      return;
    }

    setState(() {
      _index++;
      _pickedTokens.clear();
      _selectedOption = null;
      _grade = null;
      _stepStartedAt = DateTime.now();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_lessonFinished) {
      return _buildCompletionScreen(context);
    }

    final step = _currentStep;
    final bridgeDir = BidiHelper.getTextDirection(widget.session.bridgeLanguage.code);
    final targetDir =
        BidiHelper.getTextDirection(widget.session.targetRegister.languageCode);
    final progress = (_index + 1) / _queue.length;
    final isRetry = _retriedStepIds.contains(step.step.id) &&
        _index >= widget.session.steps.length;

    return Directionality(
      textDirection: bridgeDir,
      child: Scaffold(
        backgroundColor: TarseenColors.background,
        body: SafeArea(
          child: Column(
            children: [
              // Progress Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 672),
                  child: Row(
                    children: [
                      IconButton(
                        tooltip: 'Close lesson',
                        icon: const Icon(Icons.close_rounded, color: TarseenColors.ink2),
                        onPressed: () => Navigator.of(context).maybePop(),
                      ),
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(999),
                          child: LinearProgressIndicator(
                            value: progress,
                            minHeight: 12,
                            backgroundColor: TarseenColors.surface2,
                            valueColor: const AlwaysStoppedAnimation(
                              TarseenColors.primary,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      TarseenBadge(
                        label: widget.session.targetRegister.slug.toUpperCase(),
                        background: widget.session.targetRegister.isDailySpoken
                            ? TarseenColors.primarySoft
                            : TarseenColors.secondary.withValues(alpha: 0.25),
                        foreground: TarseenColors.ink,
                      ),
                    ],
                  ),
                ),
              ),

              // Step Body
              Expanded(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 672),
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (isRetry || step.isInjectedReview) ...[
                            TarseenBadge(
                              label: isRetry
                                  ? 'Retry Mistake'
                                  : 'FSRS Due Recall',
                              background: TarseenColors.warning.withValues(alpha: 0.2),
                              foreground: TarseenColors.ink,
                              icon: Icons.replay_rounded,
                            ),
                            const SizedBox(height: 10),
                          ],
                          Text(
                            (step.step.payload['prompt'] as String?) ??
                                widget.session.lesson.title,
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                          const SizedBox(height: 20),
                          _buildStepContent(step, targetDir),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // Sticky Check / Continue Footer
              _buildFooter(step),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepContent(ResolvedLessonStep resolved, TextDirection targetDir) {
    final payload = resolved.step.payload;

    switch (resolved.step.stepType) {
      case LessonStepType.conceptCard:
        final grammar = resolved.grammarExplanation;
        final contrastNote = payload['contrast_note'] as String?;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (grammar != null)
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: TarseenColors.surface,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: TarseenColors.line),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.lightbulb_rounded,
                          color: TarseenColors.tertiary,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            grammar.title,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                              color: TarseenColors.ink,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      grammar.bodyMarkdown,
                      style: const TextStyle(
                        fontSize: 15,
                        height: 1.6,
                        color: TarseenColors.ink,
                      ),
                    ),
                    if (grammar.examples.isNotEmpty) ...[
                      const SizedBox(height: 14),
                      for (final ex in grammar.examples)
                        Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: TarseenColors.surface2,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Directionality(
                                textDirection: targetDir,
                                child: Text(
                                  (ex['target'] as String?) ?? '',
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                    color: TarseenColors.primary,
                                  ),
                                ),
                              ),
                              if (ex['bridge'] != null) ...[
                                const SizedBox(height: 4),
                                Text(
                                  ex['bridge'].toString(),
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: TarseenColors.ink2,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                    ],
                  ],
                ),
              ),
            if (resolved.lexemes.isNotEmpty) ...[
              const SizedBox(height: 14),
              for (final lex in resolved.lexemes)
                Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: TarseenColors.surface,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: TarseenColors.line),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Directionality(
                              textDirection: targetDir,
                              child: Text(
                                lex.vocalizedForm,
                                style: const TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w700,
                                  color: TarseenColors.primary,
                                ),
                              ),
                            ),
                            Text(
                              '${lex.transliteration} · ${resolved.bridgeGlosses[lex.id] ?? ''}',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: TarseenColors.ink2,
                              ),
                            ),
                          ],
                        ),
                      ),
                      _AudioStatusChip(
                        resolution: resolved.audioResolutions[lex.id],
                      ),
                    ],
                  ),
                ),
            ],
            if (contrastNote != null) ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: TarseenColors.surface2,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: TarseenColors.line),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.compare_arrows_rounded,
                        size: 18, color: TarseenColors.ink2),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        contrastNote,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: TarseenColors.ink2,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        );

      case LessonStepType.rootBuilder:
        final tiles = ((payload['tiles'] as List?) ??
                (payload['expected_slots'] as List?) ??
                const [])
            .map((e) => e.toString())
            .toList();
        final pattern = (payload['pattern'] as String?) ?? 'مَفْعَل';
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: TarseenColors.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: TarseenColors.line),
              ),
              child: Column(
                children: [
                  Text(
                    'Pattern: $pattern',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: TarseenColors.ink2,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Directionality(
                    textDirection: TextDirection.rtl,
                    child: Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      alignment: WrapAlignment.center,
                      children: [
                        if (_pickedTokens.isEmpty)
                          const Text(
                            'Tap tiles below in order...',
                            style: TextStyle(color: TarseenColors.ink2),
                          )
                        else
                          for (var i = 0; i < _pickedTokens.length; i++)
                            ActionChip(
                              label: Text(
                                _pickedTokens[i],
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              backgroundColor: TarseenColors.primarySoft,
                              onPressed: _grade == null
                                  ? () => setState(() => _pickedTokens.removeAt(i))
                                  : null,
                            ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Directionality(
              textDirection: TextDirection.rtl,
              child: Wrap(
                spacing: 10,
                runSpacing: 10,
                alignment: WrapAlignment.center,
                children: [
                  for (final tile in tiles)
                    ActionChip(
                      label: Text(
                        tile,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      backgroundColor: _pickedTokens.contains(tile)
                          ? TarseenColors.surface2
                          : TarseenColors.surface,
                      side: const BorderSide(color: TarseenColors.line),
                      onPressed: _grade == null && !_pickedTokens.contains(tile)
                          ? () => setState(() => _pickedTokens.add(tile))
                          : null,
                    ),
                ],
              ),
            ),
          ],
        );

      case LessonStepType.wordBank:
        final bank = ((payload['bank'] as List?) ?? const [])
            .map((e) => e.toString())
            .toList();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              constraints: const BoxConstraints(minHeight: 84),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: TarseenColors.surface,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: TarseenColors.line),
              ),
              child: Directionality(
                textDirection: targetDir,
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (var i = 0; i < _pickedTokens.length; i++)
                      ActionChip(
                        label: Text(
                          _pickedTokens[i],
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        backgroundColor: TarseenColors.primarySoft,
                        onPressed: _grade == null
                            ? () => setState(() => _pickedTokens.removeAt(i))
                            : null,
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Directionality(
              textDirection: targetDir,
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final token in bank)
                    ActionChip(
                      label: Text(
                        token,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      backgroundColor: _pickedTokens.contains(token)
                          ? TarseenColors.surface2
                          : TarseenColors.surface,
                      side: const BorderSide(color: TarseenColors.line),
                      onPressed: _grade == null && !_pickedTokens.contains(token)
                          ? () => setState(() => _pickedTokens.add(token))
                          : null,
                    ),
                ],
              ),
            ),
          ],
        );

      case LessonStepType.listening:
        final lex = resolved.lexemes.isNotEmpty ? resolved.lexemes.first : null;
        final options = ((payload['options'] as List?) ??
                [
                  if (lex != null) resolved.bridgeGlosses[lex.id] ?? lex.vocalizedForm,
                ])
            .map((e) => e.toString())
            .toList();
        final audioRes = lex != null ? resolved.audioResolutions[lex.id] : null;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: TarseenColors.surface,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: TarseenColors.line),
              ),
              child: Column(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: const BoxDecoration(
                      color: TarseenColors.primarySoft,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.volume_up_rounded,
                      size: 32,
                      color: TarseenColors.primary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (lex != null)
                    Directionality(
                      textDirection: targetDir,
                      child: Text(
                        lex.vocalizedForm,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          color: TarseenColors.ink,
                        ),
                      ),
                    ),
                  const SizedBox(height: 8),
                  _AudioStatusChip(resolution: audioRes),
                ],
              ),
            ),
            const SizedBox(height: 18),
            for (final opt in options) _buildOptionTile(opt),
          ],
        );

      case LessonStepType.kalaamWeave:
        final snippet = (payload['snippet'] as String?) ?? '';
        final options = ((payload['options'] as List?) ?? const [])
            .map((e) => e.toString())
            .toList();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: TarseenColors.surface,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: TarseenColors.line),
              ),
              child: Text(
                snippet,
                style: const TextStyle(
                  fontSize: 18,
                  height: 1.7,
                  fontWeight: FontWeight.w600,
                  color: TarseenColors.ink,
                ),
              ),
            ),
            const SizedBox(height: 18),
            for (final opt in options) _buildOptionTile(opt, dir: targetDir),
          ],
        );
    }
  }

  Widget _buildOptionTile(String option, {TextDirection? dir}) {
    final selected = _selectedOption == option;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: _grade == null ? () => setState(() => _selectedOption = option) : null,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          decoration: BoxDecoration(
            color: selected ? TarseenColors.primarySoft : TarseenColors.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: selected ? TarseenColors.primary : TarseenColors.line,
              width: selected ? 2 : 1,
            ),
          ),
          child: dir != null
              ? Directionality(
                  textDirection: dir,
                  child: Text(
                    option,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: TarseenColors.ink,
                    ),
                  ),
                )
              : Text(
                  option,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: TarseenColors.ink,
                  ),
                ),
        ),
      ),
    );
  }

  Widget _buildFooter(ResolvedLessonStep step) {
    final isGraded = _grade != null;
    final isCorrect = _grade?.isCorrect ?? false;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: !isGraded
            ? TarseenColors.surface
            : (isCorrect ? TarseenColors.primarySoft : TarseenColors.dangerSoft),
        border: const Border(top: BorderSide(color: TarseenColors.line)),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 672),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (isGraded) ...[
                Text(
                  isCorrect
                      ? 'Excellent!'
                      : 'Not quite — we queued this for a quick retry.',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: isCorrect ? TarseenColors.success : TarseenColors.danger,
                  ),
                ),
                if (!isCorrect && _grade!.expectedAnswer != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    'Expected: ${_grade!.expectedAnswer}',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: TarseenColors.ink,
                    ),
                  ),
                ],
                const SizedBox(height: 12),
              ],
              TactileButton(
                label: isGraded
                    ? (_index + 1 >= _queue.length ? 'Finish Lesson' : 'Continue')
                    : (step.step.stepType == LessonStepType.conceptCard
                        ? 'Got it'
                        : 'Check'),
                variant: (isGraded && !isCorrect)
                    ? TactileButtonVariant.danger
                    : TactileButtonVariant.primary,
                expand: true,
                onPressed: _canSubmit ? _onCheckOrContinue : null,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCompletionScreen(BuildContext context) {
    return Scaffold(
      backgroundColor: TarseenColors.background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Container(
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: TarseenColors.surface,
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: TarseenColors.line),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 72,
                      height: 72,
                      decoration: const BoxDecoration(
                        color: TarseenColors.primarySoft,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.emoji_events_rounded,
                        size: 38,
                        color: TarseenColors.primary,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      'Lesson Complete!',
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '+$_earnedXp XP earned · FSRS cards updated',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: TarseenColors.ink2,
                      ),
                    ),
                    const SizedBox(height: 24),
                    TactileButton(
                      label: 'Back to Learning Path',
                      expand: true,
                      onPressed: () => Navigator.of(context).pop(_earnedXp),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AudioStatusChip extends StatelessWidget {
  final AudioResolutionResult? resolution;

  const _AudioStatusChip({required this.resolution});

  @override
  Widget build(BuildContext context) {
    if (resolution == null) return const SizedBox.shrink();
    final (label, icon, bg) = switch (resolution!.kind) {
      AudioResolutionKind.localReady => (
          'Local Opus Ready',
          Icons.offline_pin_rounded,
          TarseenColors.primarySoft,
        ),
      AudioResolutionKind.remoteStreamAndQueued => (
          'Streaming + Caching',
          Icons.cloud_download_rounded,
          TarseenColors.secondary.withValues(alpha: 0.25),
        ),
      AudioResolutionKind.missingNeedsSynthesis => (
          'Hafiz TTS Queued',
          Icons.graphic_eq_rounded,
          TarseenColors.surface2,
        ),
    };
    return TarseenBadge(
      label: label,
      icon: icon,
      background: bg,
      foreground: TarseenColors.ink,
    );
  }
}
