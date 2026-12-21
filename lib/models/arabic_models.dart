/// Supported bridge and target languages in Tarseen.
enum NativeLanguage {
  arabic,
  urdu,
  persian,
  dari,
  pashto,
  turkish,
  english;

  String get code {
    switch (this) {
      case NativeLanguage.arabic:
        return 'ar';
      case NativeLanguage.urdu:
        return 'ur';
      case NativeLanguage.persian:
        return 'fa';
      case NativeLanguage.dari:
        return 'prs';
      case NativeLanguage.pashto:
        return 'ps';
      case NativeLanguage.turkish:
        return 'tr';
      case NativeLanguage.english:
        return 'en';
    }
  }

  String get displayName {
    switch (this) {
      case NativeLanguage.arabic:
        return 'العربية (Arabic)';
      case NativeLanguage.urdu:
        return 'اُردُو (Urdu)';
      case NativeLanguage.persian:
        return 'فارسی / دری (Persian)';
      case NativeLanguage.dari:
        return 'دری (Dari)';
      case NativeLanguage.pashto:
        return 'پښتو (Pashto)';
      case NativeLanguage.turkish:
        return 'Türkçe (Turkish)';
      case NativeLanguage.english:
        return 'English';
    }
  }

  bool get isRtl =>
      this == arabic ||
      this == urdu ||
      this == persian ||
      this == dari ||
      this == pashto;

  static NativeLanguage fromCode(String code) {
    switch (code.toLowerCase().trim()) {
      case 'ar':
        return NativeLanguage.arabic;
      case 'ur':
        return NativeLanguage.urdu;
      case 'fa':
        return NativeLanguage.persian;
      case 'prs':
        return NativeLanguage.dari;
      case 'ps':
        return NativeLanguage.pashto;
      case 'tr':
        return NativeLanguage.turkish;
      case 'en':
      default:
        return NativeLanguage.english;
    }
  }
}

class CognateItem {
  final String arabicVocalized;
  final String transliteration;
  final List<String> rootLetters;
  final String meaning;
  final String nativeEquivalent;
  final String nativeScript;
  final String etymologyBridge;

  const CognateItem({
    required this.arabicVocalized,
    required this.transliteration,
    required this.rootLetters,
    required this.meaning,
    required this.nativeEquivalent,
    required this.nativeScript,
    required this.etymologyBridge,
  });
}

class RootDerivativeNode {
  final String arabic;
  final String transliteration;
  final String waznPattern;
  final String roleLabel;
  final String meaning;
  final String exampleSentence;
  final double angleRadians;

  const RootDerivativeNode({
    required this.arabic,
    required this.transliteration,
    required this.waznPattern,
    required this.roleLabel,
    required this.meaning,
    required this.exampleSentence,
    required this.angleRadians,
  });
}

class TriliteralRootModel {
  final String id;
  final List<String> letters;
  final String coreMeaning;
  final List<RootDerivativeNode> derivatives;

  const TriliteralRootModel({
    required this.id,
    required this.letters,
    required this.coreMeaning,
    required this.derivatives,
  });
}

class PronunciationEvaluation {
  final int overallScore;
  final int makharijScore;
  final int fluencyScore;
  final String feedbackSummary;
  final String replyArabic;
  final String replyTranslation;
  final List<Map<String, dynamic>> phonemeBreakdown;

  const PronunciationEvaluation({
    required this.overallScore,
    required this.makharijScore,
    required this.fluencyScore,
    required this.feedbackSummary,
    required this.replyArabic,
    required this.replyTranslation,
    required this.phonemeBreakdown,
  });

  factory PronunciationEvaluation.fromJson(Map<String, dynamic> json) {
    return PronunciationEvaluation(
      overallScore: (json['overallScore'] as num?)?.toInt() ?? 85,
      makharijScore: (json['makharijScore'] as num?)?.toInt() ?? 82,
      fluencyScore: (json['fluencyScore'] as num?)?.toInt() ?? 88,
      feedbackSummary: json['summaryFeedback'] as String? ?? '',
      replyArabic: json['roleplayReplyArabic'] as String? ?? '',
      replyTranslation: json['roleplayReplyTranslation'] as String? ?? '',
      phonemeBreakdown: List<Map<String, dynamic>>.from(
        (json['phonemeDiagnostics'] as List?) ?? const [],
      ),
    );
  }
}
