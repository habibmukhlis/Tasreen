import 'dart:convert';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tarseen/core/database/app_database.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  group('Drift SQLite Database & Seeding Tests', () {
    test('Initializes schema and seeds Top 10 Arabic Roots', () async {
      await db.seedInitialData();

      final roots = await db.getAllRoots();
      expect(roots.length, equals(10));

      final firstRoot = roots.first;
      expect(firstRoot.id, equals('root_ktb'));
      expect(firstRoot.rootLetters, equals('ك-ت-ب'));

      final meaningMap = jsonDecode(firstRoot.coreMeaningJson) as Map<String, dynamic>;
      expect(meaningMap.containsKey('en'), isTrue);
      expect(meaningMap.containsKey('ur'), isTrue);
      expect(meaningMap.containsKey('fa'), isTrue);
      expect(meaningMap.containsKey('ps'), isTrue);
      expect(meaningMap.containsKey('tr'), isTrue);
    });

    test('Seeds 50 derived vocabulary items (5 per root) with 5-language cognates', () async {
      await db.seedInitialData();

      final ktbVocab = await db.getVocabularyForRoot('root_ktb');
      expect(ktbVocab.length, equals(5));

      final allVocab = await db.select(db.vocabularyItems).get();
      expect(allVocab.length, equals(50));

      for (final item in allVocab) {
        expect(item.arabicVocalized.isNotEmpty, isTrue);
        expect(item.arabicUnvocalized.isNotEmpty, isTrue);

        final translations = jsonDecode(item.translationsJson) as Map<String, dynamic>;
        expect(translations.keys, containsAll(['en', 'ur', 'fa', 'ps', 'tr']));

        final cognates = jsonDecode(item.cognateFlagsJson) as Map<String, dynamic>;
        expect(cognates.keys, containsAll(['ur', 'fa', 'ps', 'tr']));
      }
    });

    test('Seeds 8 Awzan patterns with morphological slot templates', () async {
      await db.seedInitialData();

      final patterns = await db.getAllPatterns();
      expect(patterns.length, equals(8));

      final mafalPattern = patterns.firstWhere((p) => p.id == 'wazn_mafal');
      expect(mafalPattern.patternNameArabic, equals('مَفْعَل'));
      expect(mafalPattern.slotTemplate, equals('مَـ[R1]ْـ[R2]َـ[R3]'));
    });

    test('Creates initial FSRS v5 cards for all 50 vocabulary items', () async {
      await db.seedInitialData();

      final cards = await db.select(db.userFsrsCards).get();
      expect(cards.length, equals(50));

      for (final card in cards) {
        expect(card.state, equals(0));
        expect(card.difficulty, equals(5.0));
        expect(card.stability, equals(0.0));
        expect(card.dueDate, isPositive);
      }
    });

    test('Verifies Kalaam stories have structured tokens with 5 bridge forms', () async {
      await db.seedInitialData();

      final stories = await db.getAllStories();
      expect(stories.isNotEmpty, isTrue);

      final story = stories.first;
      final tokens = jsonDecode(story.contentTokensJson) as List;
      expect(tokens.isNotEmpty, isTrue);

      final vocabTokens = tokens.where((t) => t['vocab_id'] != null).toList();
      expect(vocabTokens.isNotEmpty, isTrue);

      for (final token in vocabTokens) {
        expect(token.containsKey('surface_ar'), isTrue);
        expect(token['surface_ar'].toString().isNotEmpty, isTrue);

        final surfaceBridge = token['surface_bridge'] as Map<String, dynamic>;
        expect(surfaceBridge.keys, containsAll(['en', 'ur', 'fa', 'ps', 'tr']));
      }
    });

    test('Verifies User Progress tracking and bridge language update', () async {
      await db.seedInitialData();

      final user = await db.getUserProgress('local_default_user');
      expect(user, isNotNull);
      expect(user!.selectedBridgeLanguage, equals('ur'));
      expect(user.dailyStreak, equals(14));
      expect(user.totalXp, equals(1240));

      await db.updateBridgeLanguage('local_default_user', 'tr');
      final updatedUser = await db.getUserProgress('local_default_user');
      expect(updatedUser!.selectedBridgeLanguage, equals('tr'));
    });

    test('Seeds v2 multilingual courses, registers, and voice profiles', () async {
      final courses = await db.getPublishedCourses();
      expect(courses.length, greaterThanOrEqualTo(6));

      final arRegisters = await db.getRegistersForLanguage('ar');
      expect(arRegisters.any((r) => r.id == 'ar-quranic' && !r.isDailySpoken), isTrue);
      expect(arRegisters.any((r) => r.id == 'ar-levantine' && r.isDailySpoken), isTrue);

      final dariCourses = await db.getPublishedCourses(targetRegisterId: 'prs-spoken');
      expect(dariCourses.single.bridgeLanguageCode, equals('ar'));
    });
  });
}
