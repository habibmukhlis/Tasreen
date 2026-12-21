import 'package:flutter/material.dart';
import '../../core/theme/review_theme.dart';

sealed class LessonStep {
  final String prompt;
  const LessonStep(this.prompt);
}

class ConceptStep extends LessonStep {
  final String arabicRoot;
  final String pattern;
  final String explanation;
  const ConceptStep(super.prompt, this.arabicRoot, this.pattern, this.explanation);
}

class WordBankStep extends LessonStep {
  final List<String> bank;
  final List<String> answer;
  const WordBankStep(super.prompt, this.bank, this.answer);
}

class LessonRunnerScreen extends StatefulWidget {
  final List<LessonStep> steps;
  final VoidCallback onComplete;

  const LessonRunnerScreen({
    super.key,
    required this.steps,
    required this.onComplete,
  });

  @override
  State<LessonRunnerScreen> createState() => _LessonRunnerScreenState();
}

class _LessonRunnerScreenState extends State<LessonRunnerScreen> {
  int _index = 0;
  final List<int> _pickedIndices = [];
  bool? _isCorrect;

  void _checkOrContinue() {
    if (widget.steps.isEmpty) {
      widget.onComplete();
      return;
    }

    final step = widget.steps[_index];
    if (_isCorrect != null) {
      if (_index + 1 >= widget.steps.length) {
        widget.onComplete();
        return;
      }
      setState(() {
        _index++;
        _pickedIndices.clear();
        _isCorrect = null;
      });
      return;
    }

    if (step is ConceptStep) {
      setState(() => _isCorrect = true);
    } else if (step is WordBankStep) {
      final ok = _pickedIndices.length == step.answer.length &&
          List.generate(
            _pickedIndices.length,
            (i) => step.bank[_pickedIndices[i]] == step.answer[i],
          ).every((e) => e);
      setState(() => _isCorrect = ok);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.steps.isEmpty) {
      return Scaffold(
        backgroundColor: ReviewColors.background,
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'No steps in this lesson yet.',
                    style: TextStyle(
                      fontFamily: 'Bricolage Grotesque',
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: ReviewColors.ink,
                    ),
                  ),
                  const SizedBox(height: 16),
                  TactileButton(
                    label: 'Done',
                    onPressed: widget.onComplete,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    final step = widget.steps[_index];
    final progress = (_index + 1) / widget.steps.length;

    return Scaffold(
      backgroundColor: ReviewColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 672),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.close, color: ReviewColors.ink2),
                      onPressed: () => Navigator.of(context).maybePop(),
                    ),
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(999),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 12,
                          backgroundColor: ReviewColors.surface2,
                          valueColor: const AlwaysStoppedAnimation(
                            ReviewColors.primary,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Icon(Icons.bolt, color: ReviewColors.tertiary, size: 20),
                    Text(
                      '${(_index + 1) * 15}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        color: ReviewColors.ink,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 672),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          step.prompt,
                          style: const TextStyle(
                            fontFamily: 'Bricolage Grotesque',
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: ReviewColors.ink,
                          ),
                        ),
                        const SizedBox(height: 20),
                        if (step is ConceptStep)
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: ReviewColors.surface,
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(color: ReviewColors.line),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  step.arabicRoot,
                                  textDirection: TextDirection.rtl,
                                  style: const TextStyle(
                                    fontSize: 40,
                                    fontWeight: FontWeight.w700,
                                    color: ReviewColors.primary,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  step.pattern,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: ReviewColors.ink,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  step.explanation,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    color: ReviewColors.ink2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        if (step is WordBankStep) ...[
                          Container(
                            width: double.infinity,
                            constraints: const BoxConstraints(minHeight: 72),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: ReviewColors.surface,
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(color: ReviewColors.line),
                            ),
                            child: Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                for (var pos = 0; pos < _pickedIndices.length; pos++)
                                  ActionChip(
                                    label: Text(step.bank[_pickedIndices[pos]]),
                                    backgroundColor: ReviewColors.primarySoft,
                                    onPressed: _isCorrect == null
                                        ? () => setState(() => _pickedIndices.removeAt(pos))
                                        : null,
                                  ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              for (var i = 0; i < step.bank.length; i++)
                                ActionChip(
                                  label: Text(step.bank[i]),
                                  backgroundColor: _pickedIndices.contains(i)
                                      ? ReviewColors.surface2
                                      : ReviewColors.surface,
                                  side: const BorderSide(color: ReviewColors.line),
                                  onPressed: _isCorrect == null && !_pickedIndices.contains(i)
                                      ? () => setState(() => _pickedIndices.add(i))
                                      : null,
                                ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _isCorrect == null
                    ? ReviewColors.surface
                    : (_isCorrect!
                        ? ReviewColors.primarySoft
                        : const Color(0xFFFBE6E5)),
                border: const Border(top: BorderSide(color: ReviewColors.line)),
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 672),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (_isCorrect != null) ...[
                        Text(
                          _isCorrect! ? 'Nice work!' : 'Not quite — try again next time.',
                          style: TextStyle(
                            fontFamily: 'Bricolage Grotesque',
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: _isCorrect!
                                ? ReviewColors.success
                                : ReviewColors.danger,
                          ),
                        ),
                        const SizedBox(height: 10),
                      ],
                      TactileButton(
                        label: _isCorrect != null
                            ? (_index + 1 >= widget.steps.length
                                ? 'Finish Lesson'
                                : 'Continue')
                            : (step is ConceptStep ? 'Got it' : 'Check'),
                        variant: _isCorrect == false
                            ? TactileButtonVariant.danger
                            : TactileButtonVariant.primary,
                        expand: true,
                        onPressed: (step is WordBankStep &&
                                _pickedIndices.isEmpty &&
                                _isCorrect == null)
                            ? null
                            : _checkOrContinue,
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
