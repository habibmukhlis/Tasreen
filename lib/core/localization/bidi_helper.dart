import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Positional slot in an Arabic / Perso-Arabic morphological template (Awzan)
enum SlotPosition {
  isolated,
  initial,
  medial,
  finalPosition,
}

/// Bidirectional (Bidi) text isolation and script differentiation utility for Tarseen.
///
/// Supports cross-language learning across:
/// - LTR languages: English (`en`), Turkish (`tr`)
/// - RTL languages: Arabic (`ar`), Urdu (`ur`), Persian (`fa`), Dari (`prs`), Pashto (`ps`)
class BidiHelper {
  /// Unicode Left-to-Right Isolate (LRI)
  static const String lri = '\u2066';

  /// Unicode Right-to-Left Isolate (RLI)
  static const String rli = '\u2067';

  /// Unicode Pop Directional Isolate (PDI)
  static const String pdi = '\u2069';

  /// Arabic Tatweel / Kashida (ـ) used for ligature extension and slot previews
  static const String tatweel = '\u0640';

  /// Regex matching Arabic diacritics / tashkeel marks (Fatha, Damma, Kasra, Sukun, Shadda, etc.)
  static final RegExp diacriticsRegex = RegExp(r'[\u064B-\u065F\u0670\u06D6-\u06ED]');

  /// Non-connecting Arabic and Perso-Arabic letters that do not join with subsequent letters:
  /// Alif (ا, أ, إ, آ, ٱ), Dal (د, ذ, ډ), Ra (ر, ز, ژ, ړ, ږ, ڑ), Waw (و, ؤ), Ta Marbuta (ة)
  static const Set<String> nonConnectingLetters = {
    'ا', 'أ', 'إ', 'آ', 'ٱ', 'د', 'ذ', 'ډ', 'ر', 'ز', 'ژ', 'ړ', 'ږ', 'ڑ', 'و', 'ؤ', 'ة',
  };

  /// Returns true if the language is written in Right-to-Left (RTL) script.
  static bool isRtlBridgeLanguage(String langCode) {
    final code = langCode.toLowerCase().trim();
    return code == 'ar' || code == 'ur' || code == 'fa' || code == 'prs' || code == 'ps';
  }

  /// Returns the paragraph text direction for a given language code.
  static TextDirection getTextDirection(String langCode) {
    return isRtlBridgeLanguage(langCode) ? TextDirection.rtl : TextDirection.ltr;
  }

  /// Isolates inline RTL target text (Arabic, Persian, Dari, Pashto, Urdu) inside
  /// LTR bridge sentences (`en`, `tr`) using Unicode RLI/PDI.
  /// For RTL bridge languages, returns text unmodified for natural RTL flow.
  static String isolateArabicSpan(String arabicText, {required String bridgeLanguage}) {
    if (arabicText.trim().isEmpty) {
      return arabicText;
    }
    if (isRtlBridgeLanguage(bridgeLanguage)) {
      return arabicText;
    }
    if (arabicText.startsWith(rli) && arabicText.endsWith(pdi)) {
      return arabicText;
    }
    return '$rli$arabicText$pdi';
  }

  /// Generalized bidi isolate helper for any `(targetLanguage, bridgeLanguage)` pair.
  /// Wraps opposite-direction inline tokens in RLI/PDI or LRI/PDI while leaving
  /// same-direction pairs (e.g., Persian <-> Arabic or Dari <-> Pashto) clean.
  static String isolateTargetSpan(
    String targetText, {
    required String targetLanguage,
    required String bridgeLanguage,
  }) {
    if (targetText.trim().isEmpty) return targetText;
    final targetRtl = isRtlBridgeLanguage(targetLanguage);
    final bridgeRtl = isRtlBridgeLanguage(bridgeLanguage);
    if (targetRtl == bridgeRtl) return targetText;
    final open = targetRtl ? rli : lri;
    if (targetText.startsWith(open) && targetText.endsWith(pdi)) {
      return targetText;
    }
    return '$open$targetText$pdi';
  }

  /// Tatweel (\u0640) glyph-shaping helper for Brilliant-style drag-and-drop sandboxes.
  static String formatSlotPreview(String letter, SlotPosition pos) {
    final clean = letter.trim();
    if (clean.isEmpty) return '';

    final baseChar = clean.replaceAll(diacriticsRegex, '');
    if (baseChar == 'ء') {
      return clean;
    }

    final isNonConnecting = nonConnectingLetters.contains(baseChar);

    switch (pos) {
      case SlotPosition.isolated:
        return clean;
      case SlotPosition.initial:
        return isNonConnecting ? clean : '$clean$tatweel';
      case SlotPosition.medial:
        return isNonConnecting ? '$tatweel$clean' : '$tatweel$clean$tatweel';
      case SlotPosition.finalPosition:
        return '$tatweel$clean';
    }
  }

  /// Builds a stylized [InlineSpan] for a swapped-in target token inside a Diglot Weave sentence.
  static InlineSpan buildDiglotTokenSpan({
    required BuildContext context,
    required String surfaceArabic,
    required String bridgeLanguage,
    String targetLanguage = 'ar',
    VoidCallback? onTap,
    Color? highlightColor,
  }) {
    final isRtl = isRtlBridgeLanguage(bridgeLanguage);
    final theme = Theme.of(context);
    final accent = highlightColor ?? theme.colorScheme.primary;

    final displayText = isolateTargetSpan(
      surfaceArabic,
      targetLanguage: targetLanguage,
      bridgeLanguage: bridgeLanguage,
    );

    final targetTextStyle = isRtlBridgeLanguage(targetLanguage)
        ? GoogleFonts.amiri(
            fontSize: 19,
            fontWeight: FontWeight.w700,
            color: accent,
            backgroundColor: isRtl ? accent.withValues(alpha: 0.08) : null,
            decoration: isRtl ? TextDecoration.underline : TextDecoration.none,
            decorationColor: accent.withValues(alpha: 0.6),
            decorationThickness: 2,
          )
        : GoogleFonts.plusJakartaSans(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: accent,
            backgroundColor: accent.withValues(alpha: 0.08),
          );

    if (onTap != null) {
      return TextSpan(
        text: displayText,
        style: targetTextStyle,
        recognizer: TapGestureRecognizer()..onTap = onTap,
      );
    }

    return TextSpan(
      text: displayText,
      style: targetTextStyle,
    );
  }

  /// Returns appropriate typography for bridge or target language text.
  static TextStyle getBridgeTextStyle({
    required BuildContext context,
    required String bridgeLanguage,
    double fontSize = 16,
    FontWeight fontWeight = FontWeight.normal,
    Color? color,
  }) {
    final lang = bridgeLanguage.toLowerCase().trim();
    if (lang == 'ur') {
      return GoogleFonts.notoNastaliqUrdu(
        fontSize: fontSize + 1,
        fontWeight: fontWeight,
        color: color,
        height: 1.8,
      );
    } else if (lang == 'ar' || lang == 'fa' || lang == 'prs' || lang == 'ps') {
      return GoogleFonts.amiri(
        fontSize: fontSize + 2,
        fontWeight: fontWeight,
        color: color,
        height: 1.6,
      );
    }
    return GoogleFonts.plusJakartaSans(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: 1.4,
    );
  }
}
