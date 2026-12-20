import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Positional slot in an Arabic morphological template (Awzan)
enum SlotPosition {
  isolated,
  initial,
  medial,
  finalPosition,
}

/// Bidirectional (Bidi) text isolation and script differentiation utility.
///
/// Designed specifically for cross-language Arabic learning across:
/// - LTR bridge languages: English (`en`), Turkish (`tr`)
/// - RTL bridge languages: Urdu (`ur`), Persian/Dari (`fa`), Pashto (`ps`)
class BidiHelper {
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

  /// Returns true if the bridge language is written in Right-to-Left (RTL) script.
  static bool isRtlBridgeLanguage(String langCode) {
    final code = langCode.toLowerCase().trim();
    return code == 'ur' || code == 'fa' || code == 'ps';
  }

  /// Returns the paragraph text direction for a given bridge language.
  static TextDirection getTextDirection(String langCode) {
    return isRtlBridgeLanguage(langCode) ? TextDirection.rtl : TextDirection.ltr;
  }

  /// Isolates inline Arabic text within LTR bridge sentences (`en`, `tr`)
  /// using Unicode directional isolate characters \u2067 (RLI) and \u2069 (PDI).
  ///
  /// For RTL bridge languages (`ur`, `fa`, `ps`), returns the text unmodified
  /// without redundant isolate markers to preserve natural Perso-Arabic text flow.
  ///
  /// Handles empty, whitespace-only, and already-isolated inputs gracefully.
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

  /// Tatweel (\u0640) glyph-shaping helper for Brilliant-style drag-and-drop sandboxes.
  ///
  /// Previews how an isolated root letter connects when positioned in:
  /// - [SlotPosition.isolated]: Plain letter (e.g., 'ك')
  /// - [SlotPosition.initial]: Letter with trailing tatweel (e.g., 'كـ')
  /// - [SlotPosition.medial]: Letter surrounded by tatweels (e.g., 'ـكـ')
  /// - [SlotPosition.finalPosition]: Letter with leading tatweel (e.g., 'ـك')
  ///
  /// Robustly strips Tashkeel diacritics when evaluating connectivity, respects
  /// non-connecting letters (Alif, Dal, Dhal, Ra, Zay, Waw), and correctly treats
  /// isolated Hamza (ء) which never takes Tatweel ligatures in any position.
  static String formatSlotPreview(String letter, SlotPosition pos) {
    final clean = letter.trim();
    if (clean.isEmpty) return '';

    // Strip diacritics to find base character for connectivity classification
    final baseChar = clean.replaceAll(diacriticsRegex, '');

    // Isolated Hamza on the line (ء) never joins to preceding or succeeding letters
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

  /// Builds a stylized [InlineSpan] for a swapped-in Arabic target token inside
  /// a Diglot Weave fading sentence:
  ///
  /// - In LTR bridge languages (`en`, `tr`), wraps the text with RLI/PDI
  ///   and applies the vocalized Amiri Naskh font with primary theme color.
  /// - In RTL bridge languages (`ur`, `fa`, `ps`), styles the word with the `Amiri`
  ///   font alongside a subtle background pill and underline to visually differentiate
  ///   it from NotoNastaliqUrdu / Persian / Pashto bridge text.
  static InlineSpan buildDiglotTokenSpan({
    required BuildContext context,
    required String surfaceArabic,
    required String bridgeLanguage,
    VoidCallback? onTap,
    Color? highlightColor,
  }) {
    final isRtl = isRtlBridgeLanguage(bridgeLanguage);
    final theme = Theme.of(context);
    final accent = highlightColor ?? theme.colorScheme.primary;

    final displayText = isRtl ? surfaceArabic : isolateArabicSpan(surfaceArabic, bridgeLanguage: bridgeLanguage);

    final arabicTextStyle = GoogleFonts.amiri(
      fontSize: 19,
      fontWeight: FontWeight.w700,
      color: accent,
      backgroundColor: isRtl ? accent.withValues(alpha: 0.08) : null,
      decoration: isRtl ? TextDecoration.underline : TextDecoration.none,
      decorationColor: accent.withValues(alpha: 0.6),
      decorationThickness: 2,
    );

    if (onTap != null) {
      return TextSpan(
        text: displayText,
        style: arabicTextStyle,
        recognizer: TapGestureRecognizer()..onTap = onTap,
      );
    }

    return TextSpan(
      text: displayText,
      style: arabicTextStyle,
    );
  }

  /// Returns the appropriate typography for bridge language text.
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
    } else if (lang == 'fa' || lang == 'ps') {
      return GoogleFonts.amiri(
        fontSize: fontSize + 2,
        fontWeight: fontWeight,
        color: color,
        height: 1.6,
      );
    }
    return GoogleFonts.notoSans(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: 1.4,
    );
  }
}
