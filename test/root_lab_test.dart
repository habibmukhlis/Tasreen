import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:drift/native.dart';
import 'package:tarseen/core/database/app_database.dart';
import 'package:tarseen/core/theme/app_theme.dart';
import 'package:tarseen/features/root_lab/presentation/root_lab_view.dart';
import 'package:tarseen/models/arabic_models.dart';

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

      expect(find.text('Root Lab · Brilliant Morphology Sandbox'), findsOneWidget);
      expect(find.text('Stage A: Cursive Slot Assembly'), findsOneWidget);
      expect(find.text('Stage B: Algebraic Deduction'), findsOneWidget);

      expect(find.text('[R1]'), findsOneWidget);
      expect(find.text('[R2]'), findsOneWidget);
      expect(find.text('[R3]'), findsOneWidget);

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

      final state = tester.state<RootLabViewState>(find.byType(RootLabView));

      state.placeRadical(1, 'ك');
      await tester.pumpAndSettle();
      expect(find.text('كـ'), findsOneWidget);

      state.placeRadical(2, 'ت');
      await tester.pumpAndSettle();
      expect(find.text('ـتـ'), findsOneWidget);

      state.placeRadical(3, 'ب');
      await tester.pumpAndSettle();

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

      final roots = await db.getAllRoots();
      final qraRoot = roots.firstWhere((r) => r.id == 'root_qra');
      final patterns = await db.getAllPatterns();
      final failPattern = patterns.firstWhere((p) => p.id == 'wazn_fail');

      state.selectRoot(qraRoot);
      state.selectPattern(failPattern);
      await tester.pumpAndSettle();

      expect(find.text('ق'), findsWidgets);
      expect(find.text('ر'), findsWidgets);
      expect(find.text('أ'), findsWidgets);

      state.placeRadical(1, 'ق');
      await tester.pumpAndSettle();
      expect(find.text('قـ'), findsOneWidget);

      state.placeRadical(2, 'ر');
      await tester.pumpAndSettle();
      expect(find.text('ـر'), findsOneWidget);

      state.placeRadical(3, 'أ');
      await tester.pumpAndSettle();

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

      await tester.tap(find.text('Stage B: Algebraic Deduction'));
      await tester.pumpAndSettle();

      expect(find.text('Solved Morphological Equation'), findsOneWidget);
      expect(find.text('[ ك - ت - ب ]'), findsOneWidget);
      expect(find.text('مَكْتَب (Office / Desk)'), findsOneWidget);

      expect(find.text('مَدْرَسَة'), findsOneWidget);
      expect(find.text('دَرَسَ'), findsOneWidget);
      expect(find.text('مُدَرِّس'), findsOneWidget);
      expect(find.text('تَدْرِيس'), findsOneWidget);

      await tester.tap(find.text('دَرَسَ'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Check Answer'));
      await tester.pumpAndSettle();

      expect(find.text('Not quite right'), findsOneWidget);
      expect(find.textContaining('The correct answer is مَدْرَسَة'), findsOneWidget);

      await tester.tap(find.text('Next Puzzle'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('مَدْرَسَة'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Check Answer'));
      await tester.pumpAndSettle();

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

      await tester.sendKeyEvent(LogicalKeyboardKey.digit1);
      await tester.pumpAndSettle();

      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();

      expect(find.text('Splendid Deduction! (+25 XP)'), findsOneWidget);
    });
  });
}
