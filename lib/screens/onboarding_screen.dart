import 'package:flutter/material.dart';
import '../models/arabic_models.dart';
import '../features/onboarding/presentation/onboarding_screen.dart';

class OnboardingCognateScreen extends StatelessWidget {
  final NativeLanguage initialLanguage;
  final ValueChanged<NativeLanguage> onLanguageConfirmed;

  const OnboardingCognateScreen({
    super.key,
    required this.initialLanguage,
    required this.onLanguageConfirmed,
  });

  @override
  Widget build(BuildContext context) {
    return OnboardingDiagnosticScreen(
      initialLanguage: initialLanguage,
      onLanguageConfirmed: onLanguageConfirmed,
    );
  }
}
