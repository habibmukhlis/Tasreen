import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tarseen/core/localization/bidi_helper.dart';

void main() {
  group('BidiHelper Directionality Tests', () {
    test('Identifies RTL bridge languages accurately including Arabic and Dari', () {
      expect(BidiHelper.isRtlBridgeLanguage('ar'), isTrue);
      expect(BidiHelper.isRtlBridgeLanguage('ur'), isTrue);
      expect(BidiHelper.isRtlBridgeLanguage('fa'), isTrue);
      expect(BidiHelper.isRtlBridgeLanguage('prs'), isTrue);
      expect(BidiHelper.isRtlBridgeLanguage('ps'), isTrue);

      expect(BidiHelper.isRtlBridgeLanguage('en'), isFalse);
      expect(BidiHelper.isRtlBridgeLanguage('tr'), isFalse);
      expect(BidiHelper.isRtlBridgeLanguage('fr'), isFalse);
    });

    test('Assigns correct TextDirection based on bridge language', () {
      expect(BidiHelper.getTextDirection('ar'), equals(TextDirection.rtl));
      expect(BidiHelper.getTextDirection('ur'), equals(TextDirection.rtl));
      expect(BidiHelper.getTextDirection('fa'), equals(TextDirection.rtl));
      expect(BidiHelper.getTextDirection('prs'), equals(TextDirection.rtl));
      expect(BidiHelper.getTextDirection('ps'), equals(TextDirection.rtl));

      expect(BidiHelper.getTextDirection('en'), equals(TextDirection.ltr));
      expect(BidiHelper.getTextDirection('tr'), equals(TextDirection.ltr));
    });

    test('Isolates inline Arabic with RLI and PDI for LTR bridge languages', () {
      const arabicWord = 'كِتَاب';

      final isolatedEn = BidiHelper.isolateArabicSpan(arabicWord, bridgeLanguage: 'en');
      expect(isolatedEn, equals('\u2067كِتَاب\u2069'));

      final isolatedTr = BidiHelper.isolateArabicSpan(arabicWord, bridgeLanguage: 'tr');
      expect(isolatedTr, equals('\u2067كِتَاب\u2069'));
    });

    test('Does not wrap RLI/PDI in RTL bridge languages to prevent redundant isolation', () {
      const arabicWord = 'كِتَاب';

      expect(BidiHelper.isolateArabicSpan(arabicWord, bridgeLanguage: 'ur'), equals('كِتَاب'));
      expect(BidiHelper.isolateArabicSpan(arabicWord, bridgeLanguage: 'fa'), equals('كِتَاب'));
      expect(BidiHelper.isolateArabicSpan(arabicWord, bridgeLanguage: 'prs'), equals('كِتَاب'));
      expect(BidiHelper.isolateArabicSpan(arabicWord, bridgeLanguage: 'ps'), equals('كِتَاب'));
      expect(BidiHelper.isolateArabicSpan(arabicWord, bridgeLanguage: 'ar'), equals('كِتَاب'));
    });

    test('Generalized isolateTargetSpan handles RTL<->RTL and RTL->LTR pairs', () {
      // Dari inside Arabic stays natural RTL without extra isolate markers
      expect(
        BidiHelper.isolateTargetSpan('مِی‌خَایُم', targetLanguage: 'prs', bridgeLanguage: 'ar'),
        equals('مِی‌خَایُم'),
      );
      // Turkish inside Arabic wraps in LRI..PDI
      expect(
        BidiHelper.isolateTargetSpan('kitap', targetLanguage: 'tr', bridgeLanguage: 'ar'),
        equals('\u2066kitap\u2069'),
      );
      // Pashto inside English wraps in RLI..PDI
      expect(
        BidiHelper.isolateTargetSpan('غْوَاړَم', targetLanguage: 'ps', bridgeLanguage: 'en'),
        equals('\u2067غْوَاړَم\u2069'),
      );
    });

    test('Handles empty, whitespace, and already-isolated spans gracefully', () {
      expect(BidiHelper.isolateArabicSpan('', bridgeLanguage: 'en'), equals(''));
      expect(BidiHelper.isolateArabicSpan('   ', bridgeLanguage: 'tr'), equals('   '));

      const alreadyIsolated = '\u2067كِتَاب\u2069';
      expect(
        BidiHelper.isolateArabicSpan(alreadyIsolated, bridgeLanguage: 'en'),
        equals(alreadyIsolated),
      );
    });
  });

  group('Tatweel Glyph-Shaping Helper Tests', () {
    test('Handles connecting letters in all 4 slot positions', () {
      const letter = 'ك';

      expect(BidiHelper.formatSlotPreview(letter, SlotPosition.isolated), equals('ك'));
      expect(BidiHelper.formatSlotPreview(letter, SlotPosition.initial), equals('ك\u0640'));
      expect(BidiHelper.formatSlotPreview(letter, SlotPosition.medial), equals('\u0640ك\u0640'));
      expect(BidiHelper.formatSlotPreview(letter, SlotPosition.finalPosition), equals('\u0640ك'));
    });

    test('Handles non-connecting letters properly without trailing tatweel', () {
      const alif = 'ا';
      const dal = 'د';
      const ra = 'ر';

      expect(BidiHelper.formatSlotPreview(alif, SlotPosition.isolated), equals('ا'));
      expect(BidiHelper.formatSlotPreview(alif, SlotPosition.initial), equals('ا'));
      expect(BidiHelper.formatSlotPreview(alif, SlotPosition.medial), equals('\u0640ا'));
      expect(BidiHelper.formatSlotPreview(alif, SlotPosition.finalPosition), equals('\u0640ا'));

      expect(BidiHelper.formatSlotPreview(dal, SlotPosition.initial), equals('د'));
      expect(BidiHelper.formatSlotPreview(dal, SlotPosition.medial), equals('\u0640د'));

      expect(BidiHelper.formatSlotPreview(ra, SlotPosition.initial), equals('ر'));
      expect(BidiHelper.formatSlotPreview(ra, SlotPosition.finalPosition), equals('\u0640ر'));
    });

    test('Handles non-connecting letters with tashkeel without trailing tatweel', () {
      expect(BidiHelper.formatSlotPreview('دَ', SlotPosition.initial), equals('دَ'));
      expect(BidiHelper.formatSlotPreview('رْ', SlotPosition.initial), equals('رْ'));
      expect(BidiHelper.formatSlotPreview('أُ', SlotPosition.initial), equals('أُ'));
    });

    test('Handles isolated Hamza (ء) without any connecting tatweel in any position', () {
      expect(BidiHelper.formatSlotPreview('ء', SlotPosition.isolated), equals('ء'));
      expect(BidiHelper.formatSlotPreview('ء', SlotPosition.initial), equals('ء'));
      expect(BidiHelper.formatSlotPreview('ء', SlotPosition.medial), equals('ء'));
      expect(BidiHelper.formatSlotPreview('ء', SlotPosition.finalPosition), equals('ء'));
    });

    test('Handles empty and whitespace inputs gracefully', () {
      expect(BidiHelper.formatSlotPreview('', SlotPosition.initial), equals(''));
      expect(BidiHelper.formatSlotPreview('   ', SlotPosition.medial), equals(''));
    });
  });
}
