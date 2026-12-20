import 'package:flutter/material.dart';
import '../../../models/arabic_models.dart';
import '../../../core/localization/bidi_helper.dart';

class OnboardingDiagnosticScreen extends StatefulWidget {
  final NativeLanguage initialLanguage;
  final ValueChanged<NativeLanguage> onLanguageConfirmed;

  const OnboardingDiagnosticScreen({
    super.key,
    required this.initialLanguage,
    required this.onLanguageConfirmed,
  });

  @override
  State<OnboardingDiagnosticScreen> createState() => _OnboardingDiagnosticScreenState();
}

class _OnboardingDiagnosticScreenState extends State<OnboardingDiagnosticScreen> {
  late NativeLanguage _selectedLanguage = widget.initialLanguage;
  late bool _enableScriptBypass;
  int _dailyGoalMinutes = 3;

  @override
  void initState() {
    super.initState();
    _enableScriptBypass = _selectedLanguage.isRtl;
  }

  void _onLanguageChanged(NativeLanguage lang) {
    setState(() {
      _selectedLanguage = lang;
      _enableScriptBypass = lang.isRtl;
    });
  }

  static const Map<NativeLanguage, List<CognateItem>> _cognateDeck = {
    NativeLanguage.urdu: [
      CognateItem(
        arabicVocalized: 'كِتَاب',
        transliteration: 'Kitāb',
        rootLetters: ['ك', 'ت', 'ب'],
        meaning: 'Book',
        nativeEquivalent: 'Kitāb',
        nativeScript: 'کتاب',
        etymologyBridge: 'Direct cognate. Note grammatical trap: In Urdu کتاب is feminine, while in Arabic كِتَاب is masculine.',
      ),
      CognateItem(
        arabicVocalized: 'عِلْم',
        transliteration: 'ʿIlm',
        rootLetters: ['ع', 'ل', 'م'],
        meaning: 'Knowledge / Science',
        nativeEquivalent: 'Ilm',
        nativeScript: 'علم',
        etymologyBridge: 'Direct lexical match. Eye training: Transition Nastaliq to vocalized Naskh with deep pharyngeal ʿAyn.',
      ),
      CognateItem(
        arabicVocalized: 'مَحْكَمَة',
        transliteration: 'Maḥkamah',
        rootLetters: ['ح', 'ك', 'م'],
        meaning: 'Courthouse',
        nativeEquivalent: 'Mahkama',
        nativeScript: 'محکمہ',
        etymologyBridge: 'In Urdu shifted to government department; in Arabic strictly refers to court of law.',
      ),
    ],
    NativeLanguage.persian: [
      CognateItem(
        arabicVocalized: 'كِتَاب',
        transliteration: 'Kitāb',
        rootLetters: ['ك', 'ت', 'ب'],
        meaning: 'Book',
        nativeEquivalent: 'Ketāb',
        nativeScript: 'کتاب',
        etymologyBridge: 'Identical vocabulary. Note: Persian has zero gender, whereas Arabic enforces binary gender on all nouns.',
      ),
      CognateItem(
        arabicVocalized: 'عَالِم',
        transliteration: 'ʿĀlim',
        rootLetters: ['ع', 'ل', 'م'],
        meaning: 'Scholar',
        nativeEquivalent: 'Alem',
        nativeScript: 'عالم',
        etymologyBridge: 'Active participle Fāʿil. Persian broken plurals (Ulama) directly mirror Arabic Jamʿ Takseer.',
      ),
      CognateItem(
        arabicVocalized: 'مُعَامَلَة',
        transliteration: 'Muʿāmalah',
        rootLetters: ['ع', 'م', 'ل'],
        meaning: 'Transaction / Deal',
        nativeEquivalent: 'Mo\'ameleh',
        nativeScript: 'معامله',
        etymologyBridge: 'Universal Persian business and financial trade term from root ʿ-M-L.',
      ),
    ],
    NativeLanguage.pashto: [
      CognateItem(
        arabicVocalized: 'مَكْتَب',
        transliteration: 'Maktab',
        rootLetters: ['ك', 'ت', 'ب'],
        meaning: 'School / Office',
        nativeEquivalent: 'Maktab',
        nativeScript: 'مکتب',
        etymologyBridge: 'Standard Pashto word for school. Pharyngeal consonants retain precise Arabic vocalization.',
      ),
      CognateItem(
        arabicVocalized: 'حِكْمَة',
        transliteration: 'Ḥikmah',
        rootLetters: ['ح', 'ك', 'م'],
        meaning: 'Wisdom',
        nativeEquivalent: 'Hikmat',
        nativeScript: 'حکمت',
        etymologyBridge: 'Direct cognate. Script bypass eliminates Pashto retroflex consonants (ټ, ډ, ړ) during Arabic drills.',
      ),
      CognateItem(
        arabicVocalized: 'خَبَر',
        transliteration: 'Khabar',
        rootLetters: ['خ', 'ب', 'ر'],
        meaning: 'News / Speech',
        nativeEquivalent: 'Khabara',
        nativeScript: 'خبره',
        etymologyBridge: 'Universal Pashto term for news and conversation from root Kh-B-R.',
      ),
    ],
    NativeLanguage.turkish: [
      CognateItem(
        arabicVocalized: 'مَكْتَب',
        transliteration: 'Maktab',
        rootLetters: ['ك', 'ت', 'ب'],
        meaning: 'Study Desk / School',
        nativeEquivalent: 'Mektep',
        nativeScript: 'Mektep',
        etymologyBridge: 'Vowel harmony shift (a->e) + final consonant devoicing (b->p). Suffixes contrast with Arabic root molds.',
      ),
      CognateItem(
        arabicVocalized: 'مَحْكَمَة',
        transliteration: 'Maḥkamah',
        rootLetters: ['ح', 'ك', 'م'],
        meaning: 'Courthouse',
        nativeEquivalent: 'Mahkeme',
        nativeScript: 'Mahkeme',
        etymologyBridge: 'Noun of Place (Mafʿalah) from root Ḥ-K-M. Taught 100% via familiar daily Turkish cognate.',
      ),
      CognateItem(
        arabicVocalized: 'فِكْر',
        transliteration: 'Fikr',
        rootLetters: ['ف', 'ك', 'ر'],
        meaning: 'Thought / Idea',
        nativeEquivalent: 'Fikir',
        nativeScript: 'Fikir',
        etymologyBridge: 'Direct loanword with epenthetic vowel insertion to avoid syllable-final consonant clusters.',
      ),
    ],
    NativeLanguage.english: [
      CognateItem(
        arabicVocalized: 'الجَبْر',
        transliteration: 'Al-Jabr',
        rootLetters: ['ج', 'ب', 'ر'],
        meaning: 'Restoration / Algebra',
        nativeEquivalent: 'Algebra',
        nativeScript: 'Algebra',
        etymologyBridge: 'Retains Arabic definite article Al- and tri-literal root J-B-R.',
      ),
      CognateItem(
        arabicVocalized: 'مَكْتُوب',
        transliteration: 'Maktūb',
        rootLetters: ['ك', 'ت', 'ب'],
        meaning: 'Written / Destiny',
        nativeEquivalent: 'Maktub',
        nativeScript: 'Maktub',
        etymologyBridge: 'World literature borrowing signifying "it is written" from tri-literal root K-T-B.',
      ),
      CognateItem(
        arabicVocalized: 'سَلَام',
        transliteration: 'Salām',
        rootLetters: ['س', 'ل', 'م'],
        meaning: 'Peace / Greeting',
        nativeEquivalent: 'Salaam',
        nativeScript: 'Salaam',
        etymologyBridge: 'Global cultural loanword representing greeting and peace.',
      ),
    ],
  };

  @override
  Widget build(BuildContext context) {
    final cognates = _cognateDeck[_selectedLanguage] ?? const [];
    final textDirection = BidiHelper.getTextDirection(_selectedLanguage.code);

    return Directionality(
      textDirection: textDirection,
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 840),
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0284C7).withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.travel_explore_rounded,
                          size: 32,
                          color: Color(0xFF0284C7),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Onboarding Diagnostic',
                              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            const Text(
                              'Tailor your journey via shared vocabulary and script knowledge.',
                              style: TextStyle(color: Color(0xFF64748B)),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),

                  // Step 1: Select Native Language
                  const Text(
                    '1. SELECT YOUR NATIVE BRIDGE LANGUAGE',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0284C7),
                      letterSpacing: 1.1,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: NativeLanguage.values.map((lang) {
                      final isSelected = lang == _selectedLanguage;
                      return ChoiceChip(
                        selected: isSelected,
                        onSelected: (_) => _onLanguageChanged(lang),
                        label: Text(lang.displayName),
                        avatar: isSelected
                            ? const Icon(Icons.check_circle_rounded, size: 18, color: Color(0xFF0284C7))
                            : null,
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 28),

                  // Step 2: Diagnostic Track & Script Bypass
                  const Text(
                    '2. CURRICULUM ACCELERATION & SCRIPT CALIBRATION',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0284C7),
                      letterSpacing: 1.1,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Card(
                    color: const Color(0xFFF1F5F9),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                _selectedLanguage.isRtl
                                    ? Icons.bolt_rounded
                                    : Icons.school_rounded,
                                color: const Color(0xFF0284C7),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  _getTrackTitle(_selectedLanguage),
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _getTrackDescription(_selectedLanguage),
                            style: const TextStyle(fontSize: 13, color: Color(0xFF475569), height: 1.5),
                          ),
                          if (_selectedLanguage.isRtl) ...[
                            const SizedBox(height: 12),
                            SwitchListTile(
                              contentPadding: EdgeInsets.zero,
                              title: const Text(
                                'Enable Script Bypass',
                                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                              ),
                              subtitle: const Text(
                                'Skip alphabet basics and immediately start reading vocalized Naskh with full Tashkeel.',
                                style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
                              ),
                              value: _enableScriptBypass,
                              onChanged: (val) => setState(() => _enableScriptBypass = val),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),

                  // Step 3: Shared Cognates Preview
                  Text(
                    '3. SHARED COGNATES UNLOCKED (${_selectedLanguage.code.toUpperCase()})',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0284C7),
                      letterSpacing: 1.1,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...cognates.map((c) => _buildCognateCard(context, c)),
                  const SizedBox(height: 28),

                  // Step 4: Daily Habit Goal
                  const Text(
                    '4. DAILY MICRO-HABIT TARGET',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0284C7),
                      letterSpacing: 1.1,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _buildGoalOption(3, '3 min / day', 'Micro-Drill'),
                      const SizedBox(width: 12),
                      _buildGoalOption(5, '5 min / day', 'Balanced'),
                      const SizedBox(width: 12),
                      _buildGoalOption(10, '10 min / day', 'Deep Immersion'),
                    ],
                  ),
                  const SizedBox(height: 36),

                  // Final Action
                  SizedBox(
                    height: 52,
                    child: FilledButton.icon(
                      onPressed: () => widget.onLanguageConfirmed(_selectedLanguage),
                      icon: const Icon(Icons.arrow_forward_rounded),
                      label: Text(
                        'Start Learning with ${_selectedLanguage.name.toUpperCase()}',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGoalOption(int minutes, String label, String subtitle) {
    final isSelected = _dailyGoalMinutes == minutes;
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _dailyGoalMinutes = minutes),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF0284C7).withValues(alpha: 0.1) : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? const Color(0xFF0284C7) : const Color(0xFFCBD5E1),
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Column(
            children: [
              Text(
                label,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                  color: isSelected ? const Color(0xFF0284C7) : const Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: const TextStyle(fontSize: 11, color: Color(0xFF64748B)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCognateCard(BuildContext context, CognateItem c) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: Text(
                  c.arabicVocalized,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0284C7),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        '${c.transliteration} = ${c.nativeScript}',
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFFECFDF5),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          'Meaning: ${c.meaning}',
                          style: const TextStyle(
                            fontSize: 11,
                            color: Color(0xFF059669),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    c.etymologyBridge,
                    style: const TextStyle(fontSize: 12, color: Color(0xFF475569)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getTrackTitle(NativeLanguage lang) {
    switch (lang) {
      case NativeLanguage.urdu:
        return 'Script Bypass: Perso-Arabic Eye-Training Track';
      case NativeLanguage.persian:
        return 'Script Bypass: Broken Plural & Gender Scaffolding Track';
      case NativeLanguage.pashto:
        return 'Script Bypass: Pharyngeal Consonants & Form I-X Track';
      case NativeLanguage.turkish:
        return 'Full Alphabet Track: 6,000+ Cognate Bridge Accelerator';
      case NativeLanguage.english:
        return 'Full Foundational Track: Algebraic Root Discovery Sandbox';
    }
  }

  String _getTrackDescription(NativeLanguage lang) {
    switch (lang) {
      case NativeLanguage.urdu:
        return 'Since you already read Nastaliq script (~35% shared vocabulary), the alphabet drills are bypassed. Focus on transition to vocalized Naskh, emphatic Makhārij (ص، ض، ط، ظ، ع، ح), and grammatical gender contrasts.';
      case NativeLanguage.persian:
        return 'Leverages 40-50% lexical overlap and existing mastery of Arabic broken plurals (Jamʿ Takseer). Training accelerates directly into binary gender assignment and dual declensions.';
      case NativeLanguage.pashto:
        return 'Leverages 30-35% lexical overlap. Filters out regional Pashto retroflex consonants and focuses on 28 core classical consonants, throat articulation, and triliteral root molds.';
      case NativeLanguage.turkish:
        return 'Taught 100% through familiar daily loanwords (Kitap, Kalem, Mahkeme, Devlet, Mektep) while contrasting Turkish agglutinative suffixes with non-concatenative root-and-pattern morphology.';
      case NativeLanguage.english:
        return 'First-principles journey: visual letter morphing (isolated, initial, medial, final) and drag-and-drop algebraic root sandboxes.';
    }
  }
}
