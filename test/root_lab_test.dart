import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:drift/native.dart';
import 'package:arabic/core/database/app_database.dart';
import 'package:arabic/core/theme/app_theme.dart';
import 'package:arabic/features/root_lab/presentation/root_lab_view.dart';
import 'package:arabic/models/arabic_models.dart';

void main() {
  late AppDatabase db;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    await db.seedInitialData();
  });

  tearDown(() async {
    await db.close();
  });

  group('Brilliant Sandbox Morphology Tests (Root Lab)', () {
    testWidgets('Renders initial root letters and slot drop zones in RTL order', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme(),
          home: Scaffold(
            body: RootLabView(
              database: db,
              bridgeLanguage: NativeLanguage.urdu,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Header and stage selector
      expect(find.text('Root Lab · Brilliant Morphology Sandbox'), findsOneWidget);
      expect(find.text('Stage A: Cursive Slot Assembly'), findsOneWidget);
      expect(find.text('Stage B: Algebraic Deduction'), findsOneWidget);

      // Disaggregated drop zones in RTL order
      expect(find.text('[R1]'), findsOneWidget);
      expect(find.text('[R2]'), findsOneWidget);
      expect(find.text('[R3]'), findsOneWidget);

      // Radical letter chips
      expect(find.text('ك'), findsWidgets);
      expect(find.text('ت'), findsWidgets);
      expect(find.text('ب'), findsWidgets);
    });

    testWidgets('Slot filling via tap-to-slot and orthographic resolution', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme(),
          home: Scaffold(
            body: RootLabView(
              database: db,
              bridgeLanguage: NativeLanguage.urdu,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Find state and tap radicals in order: ك (R1), ت (R2), ب (R3)
      final state = tester.state<RootLabViewState>(find.byType(RootLabView));

      state.placeRadical(1, 'ك');
      await tester.pumpAndSettle();
      expect(find.text('كـ'), findsOneWidget); // Initial slot preview with tatweel

      state.placeRadical(2, 'ت');
      await tester.pumpAndSettle();
      expect(find.text('ـتـ'), findsOneWidget); // Medial slot preview

      state.placeRadical(3, 'ب');
      await tester.pumpAndSettle();

      // Once all 3 slots are filled, orthographic resolution merges into canonical word
      expect(find.text('مَكْتَب'), findsOneWidget);
      expect(find.text('Orthographic Resolution Complete!'), findsOneWidget);
    });

    testWidgets('Orthographic resolution for hamzated root ق-ر-أ resolves to قَارِئ', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme(),
          home: Scaffold(
            body: RootLabView(
              database: db,
              bridgeLanguage: NativeLanguage.english,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final state = tester.state<RootLabViewState>(find.byType(RootLabView));

      // Switch to root ق-ر-أ and pattern فَاعِل (wazn_fail)
      final roots = await db.getAllRoots();
      final qraRoot = roots.firstWhere((r) => r.id == 'root_qra');
      final patterns = await db.getAllPatterns();
      final failPattern = patterns.firstWhere((p) => p.id == 'wazn_fail');

      state.selectRoot(qraRoot);
      state.selectPattern(failPattern);
      await tester.pumpAndSettle();

      // Radicals are now [ق, ر, أ]
      expect(find.text('ق'), findsWidgets);
      expect(find.text('ر'), findsWidgets);
      expect(find.text('أ'), findsWidgets);

      // Place radical 1 (ق)
      state.placeRadical(1, 'ق');
      await tester.pumpAndSettle();
      expect(find.text('قـ'), findsOneWidget); // Initial preview

      // Place radical 2 (ر - non connecting letter)
      state.placeRadical(2, 'ر');
      await tester.pumpAndSettle();
      expect(find.text('ـر'), findsOneWidget); // Medial non-connecting preview (no trailing tatweel)

      // Place radical 3 (أ)
      state.placeRadical(3, 'أ');
      await tester.pumpAndSettle();

      // Verify canonical orthographic resolution produces قَارِئ with Hamza seated on Ya (ئ)
      expect(find.text('قَارِئ'), findsOneWidget);
      expect(find.text('Orthographic Resolution Complete!'), findsOneWidget);
    });

    testWidgets('Stage A keyboard shortcuts (keys 1, 2, 3)', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme(),
          home: Scaffold(
            body: RootLabView(
              database: db,
              bridgeLanguage: NativeLanguage.english,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Press key 1, 2, 3
      await tester.sendKeyEvent(LogicalKeyboardKey.digit1);
      await tester.pumpAndSettle();
      expect(find.text('كـ'), findsOneWidget);

      await tester.sendKeyEvent(LogicalKeyboardKey.digit2);
      await tester.pumpAndSettle();
      expect(find.text('ـتـ'), findsOneWidget);

      await tester.sendKeyEvent(LogicalKeyboardKey.digit3);
      await tester.pumpAndSettle();
      expect(find.text('مَكْتَب'), findsOneWidget);
    });

    testWidgets('Stage B Algebraic Deduction Puzzle distractor generation and answer validation', (tester) async {
      tester.view.physicalSize = const Size(1280, 1024);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme(),
          home: Scaffold(
            body: RootLabView(
              database: db,
              bridgeLanguage: NativeLanguage.english,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Switch to Stage B
      await tester.tap(find.text('Stage B: Algebraic Deduction'));
      await tester.pumpAndSettle();

      // Verify equation display
      expect(find.text('Solved Morphological Equation'), findsOneWidget);
      expect(find.text('[ ك - ت - ب ]'), findsOneWidget);
      expect(find.text('مَكْتَب (Office / Desk)'), findsOneWidget);

      // Verify deduction challenge question
      expect(
        find.textContaining('If [ ك - ت - ب ] in مَفْعَل (Noun of Place) yields مَكْتَب (Office / Desk), what does [ د - ر - س ] yield in this same mold?'),
        findsOneWidget,
      );

      // Verify 4 dynamically generated choices
      expect(find.text('مَدْرَسَة'), findsOneWidget); // Correct
      expect(find.text('دَرَسَ'), findsOneWidget); // Distractor 1
      expect(find.text('مُدَرِّس'), findsOneWidget); // Distractor 2
      expect(find.text('تَدْرِيس'), findsOneWidget); // Distractor 3

      // Select wrong option (دَرَسَ)
      await tester.tap(find.text('دَرَسَ'));
      await tester.pumpAndSettle();

      // Tap Check Answer
      await tester.tap(find.text('Check Answer'));
      await tester.pumpAndSettle();

      // Verifies incorrect feedback
      expect(find.text('Not quite right'), findsOneWidget);
      expect(find.textContaining('The correct answer is مَدْرَسَة'), findsOneWidget);

      // Tap Next Puzzle to reset
      await tester.tap(find.text('Next Puzzle'));
      await tester.pumpAndSettle();

      // Now select correct option (مَدْرَسَة)
      await tester.tap(find.text('مَدْرَسَة'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Check Answer'));
      await tester.pumpAndSettle();

      // Verifies correct deduction feedback
      expect(find.text('Splendid Deduction! (+25 XP)'), findsOneWidget);
      expect(find.textContaining('forms مَدْرَسَة (School / Academy)'), findsOneWidget);
    });

    testWidgets('Stage B keyboard shortcuts (keys 1-4 and Enter)', (tester) async {
      tester.view.physicalSize = const Size(1280, 1024);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme(),
          home: Scaffold(
            body: RootLabView(
              database: db,
              bridgeLanguage: NativeLanguage.english,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Stage B: Algebraic Deduction'));
      await tester.pumpAndSettle();

      // Press key 1 to select option 1 (مَدْرَسَة)
      await tester.sendKeyEvent(LogicalKeyboardKey.digit1);
      await tester.pumpAndSettle();

      // Press Enter to submit answer
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();

      expect(find.text('Splendid Deduction! (+25 XP)'), findsOneWidget);
    });
  });
}
