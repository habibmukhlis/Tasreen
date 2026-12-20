import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:drift/native.dart';
import 'package:arabic/core/database/app_database.dart';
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

  group('Kalaam Diglot Reader Widget Tests', () {
    testWidgets('Renders story with bridge tokens and FSRS retrievability slider', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme(),
          home: Scaffold(
            body: KalaamDiglotReaderView(
              database: db,
              bridgeLanguage: NativeLanguage.urdu,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Urdu title should be visible
      expect(find.text('بغداد میں عالم'), findsOneWidget);

      // FSRS retrievability slider and badges should be present
      expect(find.textContaining('Stage 2: Diglot Weave'), findsOneWidget);
      expect(find.text('R(t) = 75%'), findsOneWidget);

      // Swapped Arabic words in context within RichText
      bool foundArabicSpans = false;
      for (final element in tester.elementList(find.byType(RichText))) {
        final richText = element.widget as RichText;
        final text = richText.text.toPlainText();
        if (text.contains('العَالِمُ') && text.contains('كِتَابًا')) {
          foundArabicSpans = true;
          break;
        }
      }
      expect(foundArabicSpans, isTrue);
    });

    testWidgets('Tapping Arabic token opens bottom sheet inspector', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme(),
          home: Scaffold(
            body: KalaamDiglotReaderView(
              database: db,
              bridgeLanguage: NativeLanguage.urdu,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Find TextSpan for the Arabic token and trigger its onTap
      TextSpan? targetSpan;
      for (final element in tester.elementList(find.byType(RichText))) {
        final richText = element.widget as RichText;
        richText.text.visitChildren((span) {
          if (span is TextSpan && (span.text?.contains('كِتَابًا') ?? false)) {
            targetSpan = span;
            return false;
          }
          return true;
        });
        if (targetSpan != null) break;
      }

      expect(targetSpan, isNotNull);
      expect(targetSpan!.recognizer, isA<TapGestureRecognizer>());
      (targetSpan!.recognizer as TapGestureRecognizer).onTap!();
      await tester.pumpAndSettle();

      // Verify inspector modal displays root and shared cognate details
      expect(find.textContaining('Tri-Literal Root: [ ك-ت-ب ]'), findsOneWidget);
      expect(find.textContaining('Shared Cognate (UR):'), findsOneWidget);
      expect(find.text('Got it'), findsOneWidget);

      // Dismiss modal
      await tester.tap(find.text('Got it'));
      await tester.pumpAndSettle();

      expect(find.text('Got it'), findsNothing);
    });

    testWidgets('Adapts content dynamically across all 5 bridge languages', (tester) async {
      // English
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme(),
          home: Scaffold(
            body: KalaamDiglotReaderView(
              database: db,
              bridgeLanguage: NativeLanguage.english,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('The Scholar in Baghdad'), findsOneWidget);

      // Turkish
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme(),
          home: Scaffold(
            body: KalaamDiglotReaderView(
              database: db,
              bridgeLanguage: NativeLanguage.turkish,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text("Bağdat'taki Âlim"), findsOneWidget);

      // Persian
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme(),
          home: Scaffold(
            body: KalaamDiglotReaderView(
              database: db,
              bridgeLanguage: NativeLanguage.persian,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('دانشمند در بغداد'), findsOneWidget);

      // Pashto
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme(),
          home: Scaffold(
            body: KalaamDiglotReaderView(
              database: db,
              bridgeLanguage: NativeLanguage.pashto,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('په بغداد کې عالم'), findsOneWidget);
    });
  });
}
