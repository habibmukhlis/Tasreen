import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/native.dart';
import 'package:arabic/core/database/app_database.dart';
import 'package:arabic/core/providers/inspector_provider.dart';
import 'package:arabic/core/router/adaptive_app_shell.dart';
import 'package:arabic/core/theme/app_theme.dart';
import 'package:arabic/features/kalaam_reader/presentation/kalaam_reader_view.dart';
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

  group('Shared Inspector State & Live FSRS Engine Tests', () {
    testWidgets('Expanded screen (> 1024px): Token tap updates Pane 3 directly without modal', (tester) async {
      tester.view.physicalSize = const Size(1280, 1024);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final container = ProviderContainer();
      addTearDown(container.dispose);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            theme: AppTheme.lightTheme(),
            home: AdaptiveAppShell(
              selectedIndex: 2,
              onDestinationSelected: (_) {},
              bridgeLanguage: NativeLanguage.english,
              dailyStreak: 7,
              totalXp: 500,
              onToggleDirection: () {},
              onChangeLanguage: () {},
              child: KalaamDiglotReaderView(
                database: db,
                bridgeLanguage: NativeLanguage.english,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Initial Pane 3 shows default root (ك · ت · ب) and default wazn (مَفْعَل)
      expect(find.text('Live Root & Wazn Inspector'), findsOneWidget);
      expect(find.text('Active Root Core'), findsOneWidget);
      expect(find.text('ك · ت · ب'), findsOneWidget);
      expect(find.text('مَفْعَل'), findsOneWidget);

      // Find token span for 'العَالِمُ' (root: ع-ل-م, pattern: فَاعِل)
      TextSpan? alimSpan;
      for (final element in tester.elementList(find.byType(RichText))) {
        final richText = element.widget as RichText;
        richText.text.visitChildren((span) {
          if (span is TextSpan && (span.text?.contains('العَالِمُ') ?? false)) {
            alimSpan = span;
            return false;
          }
          return true;
        });
        if (alimSpan != null) break;
      }

      expect(alimSpan, isNotNull);
      expect(alimSpan!.recognizer, isA<TapGestureRecognizer>());
      (alimSpan!.recognizer as TapGestureRecognizer).onTap!();
      await tester.pumpAndSettle();

      // Verify inspectorSelectionProvider updated
      final updatedState = container.read(inspectorSelectionProvider);
      expect(updatedState.root?.rootLetters, equals('ع-ل-م'));
      expect(updatedState.pattern?.patternNameArabic, equals('فَاعِل'));
      expect(updatedState.rootDerivatives.isNotEmpty, isTrue);

      // Verify Pane 3 in AdaptiveAppShell updated dynamically
      expect(find.text('ع · ل · م'), findsOneWidget);
      expect(find.text('فَاعِل'), findsOneWidget);

      // Verify NO modal bottom sheet was shown on Expanded view
      expect(find.text('Got it'), findsNothing);
    });

    testWidgets('Compact screen (<= 1024px): Token tap opens modal bottom sheet inspector', (tester) async {
      tester.view.physicalSize = const Size(500, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final container = ProviderContainer();
      addTearDown(container.dispose);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            theme: AppTheme.lightTheme(),
            home: AdaptiveAppShell(
              selectedIndex: 2,
              onDestinationSelected: (_) {},
              bridgeLanguage: NativeLanguage.urdu,
              dailyStreak: 3,
              totalXp: 150,
              onToggleDirection: () {},
              onChangeLanguage: () {},
              child: KalaamDiglotReaderView(
                database: db,
                bridgeLanguage: NativeLanguage.urdu,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Find token span for 'كِتَابًا'
      TextSpan? kitabSpan;
      for (final element in tester.elementList(find.byType(RichText))) {
        final richText = element.widget as RichText;
        richText.text.visitChildren((span) {
          if (span is TextSpan && (span.text?.contains('كِتَابًا') ?? false)) {
            kitabSpan = span;
            return false;
          }
          return true;
        });
        if (kitabSpan != null) break;
      }

      expect(kitabSpan, isNotNull);
      expect(kitabSpan!.recognizer, isA<TapGestureRecognizer>());
      (kitabSpan!.recognizer as TapGestureRecognizer).onTap!();
      await tester.pumpAndSettle();

      // Verify bottom sheet modal opened
      expect(find.textContaining('Tri-Literal Root: [ ك-ت-ب ]'), findsOneWidget);
      expect(find.textContaining('Shared Cognate (UR):'), findsOneWidget);
      expect(find.text('Got it'), findsOneWidget);

      // Dismiss modal
      await tester.tap(find.text('Got it'));
      await tester.pumpAndSettle();
      expect(find.text('Got it'), findsNothing);
    });

    testWidgets('Live FSRS mode toggles active memory engine retrievability', (tester) async {
      tester.view.physicalSize = const Size(1000, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            theme: AppTheme.lightTheme(),
            home: Scaffold(
              body: KalaamDiglotReaderView(
                database: db,
                bridgeLanguage: NativeLanguage.english,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Initially in Simulation Mode
      expect(find.text('Simulation Mode'), findsOneWidget);
      expect(find.text('Live FSRS Mode'), findsOneWidget);
      expect(find.text('R(t) = 75%'), findsOneWidget);
      expect(find.byType(Slider), findsOneWidget);

      // Toggle to Live FSRS mode
      await tester.tap(find.text('Live FSRS Mode'));
      await tester.pumpAndSettle();

      // In Live FSRS mode, simulation slider is hidden and live engine card is shown
      expect(find.byType(Slider), findsNothing);
      expect(find.text('Live FSRS v5 Memory Engine Active'), findsOneWidget);
      expect(find.textContaining('Tokens are dynamically evaluated'), findsOneWidget);

      // Toggle back to Simulation mode
      await tester.tap(find.text('Simulation Mode'));
      await tester.pumpAndSettle();
      expect(find.byType(Slider), findsOneWidget);
      expect(find.text('R(t) = 75%'), findsOneWidget);
    });

    testWidgets('Graded story switching loads all 3 stories across bridge languages', (tester) async {
      tester.view.physicalSize = const Size(1280, 1024);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            theme: AppTheme.lightTheme(),
            home: Scaffold(
              body: KalaamDiglotReaderView(
                database: db,
                bridgeLanguage: NativeLanguage.english,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Level 1: The Scholar in Baghdad
      expect(find.text('The Scholar in Baghdad'), findsOneWidget);
      expect(find.text('Level 1: The Scholar in Baghdad'), findsOneWidget);
      expect(find.text('Level 2: Wisdom & Knowledge'), findsOneWidget);
      expect(find.text('Level 3: The Reading Circle'), findsOneWidget);

      // Switch to Level 2
      await tester.ensureVisible(find.text('Level 2: Wisdom & Knowledge'));
      await tester.tap(find.text('Level 2: Wisdom & Knowledge'));
      await tester.pumpAndSettle();

      // Headline and chip now match Level 2
      expect(find.text('Wisdom & Knowledge'), findsOneWidget);

      // Check Level 2 specific tokens appear in RichText
      bool foundLevel2Tokens = false;
      for (final element in tester.elementList(find.byType(RichText))) {
        final richText = element.widget as RichText;
        final text = richText.text.toPlainText();
        if (text.contains('حِكْمَة') || text.contains('عِلْم')) {
          foundLevel2Tokens = true;
          break;
        }
      }
      expect(foundLevel2Tokens, isTrue);

      // Switch to Level 3
      await tester.ensureVisible(find.text('Level 3: The Reading Circle'));
      await tester.tap(find.text('Level 3: The Reading Circle'));
      await tester.pumpAndSettle();

      // Headline now matches Level 3
      expect(find.text('The Reading Circle'), findsOneWidget);

      // Check Level 3 specific tokens appear in RichText
      bool foundLevel3Tokens = false;
      for (final element in tester.elementList(find.byType(RichText))) {
        final richText = element.widget as RichText;
        final text = richText.text.toPlainText();
        if (text.contains('القَارِئُ') || text.contains('الصَّحِيفَةَ') || text.contains('مَقْرُوءًا')) {
          foundLevel3Tokens = true;
          break;
        }
      }
      expect(foundLevel3Tokens, isTrue);
    });
  });
}
