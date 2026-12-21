import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tarseen/core/router/adaptive_app_shell.dart';
import 'package:tarseen/core/theme/app_theme.dart';
import 'package:tarseen/features/learning_path/presentation/learning_map_view.dart';
import 'package:tarseen/features/onboarding/presentation/onboarding_screen.dart';
import 'package:tarseen/models/arabic_models.dart';

void main() {
  group('AdaptiveAppShell Responsive Breakpoints & Mirroring Tests', () {
    testWidgets('Renders Compact layout with BottomNav on screens < 600px', (tester) async {
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme(),
          home: AdaptiveAppShell(
            selectedIndex: 0,
            onDestinationSelected: (_) {},
            bridgeLanguage: NativeLanguage.urdu,
            dailyStreak: 14,
            totalXp: 1240,
            onToggleDirection: () {},
            onChangeLanguage: () {},
            child: const Center(child: Text('Canvas Content')),
          ),
        ),
      );

      expect(find.byType(NavigationBar), findsOneWidget);
      expect(find.text('Canvas Content'), findsOneWidget);
      expect(find.text('14d'), findsOneWidget);
      expect(find.text('1240 XP'), findsOneWidget);

      final directionality = tester.widget<Directionality>(
        find
            .descendant(
              of: find.byType(AdaptiveAppShell),
              matching: find.byType(Directionality),
            )
            .first,
      );
      expect(directionality.textDirection, equals(TextDirection.rtl));
    });

    testWidgets('Toggling direction flips Directionality in AdaptiveAppShell', (tester) async {
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      TextDirection currentDirection = TextDirection.rtl;

      await tester.pumpWidget(
        StatefulBuilder(
          builder: (context, setState) {
            return MaterialApp(
              theme: AppTheme.lightTheme(),
              builder: (context, child) => Directionality(
                textDirection: currentDirection,
                child: child!,
              ),
              home: AdaptiveAppShell(
                selectedIndex: 0,
                onDestinationSelected: (_) {},
                bridgeLanguage: NativeLanguage.urdu,
                dailyStreak: 14,
                totalXp: 1240,
                textDirection: currentDirection,
                onToggleDirection: () {
                  setState(() {
                    currentDirection = currentDirection == TextDirection.rtl
                        ? TextDirection.ltr
                        : TextDirection.rtl;
                  });
                },
                onChangeLanguage: () {},
                child: const Center(child: Text('Toggle Test Content')),
              ),
            );
          },
        ),
      );

      var directionality = tester.widget<Directionality>(
        find
            .descendant(
              of: find.byType(AdaptiveAppShell),
              matching: find.byType(Directionality),
            )
            .first,
      );
      expect(directionality.textDirection, equals(TextDirection.rtl));

      await tester.tap(find.byIcon(Icons.swap_horiz_rounded));
      await tester.pumpAndSettle();

      directionality = tester.widget<Directionality>(
        find
            .descendant(
              of: find.byType(AdaptiveAppShell),
              matching: find.byType(Directionality),
            )
            .first,
      );
      expect(directionality.textDirection, equals(TextDirection.ltr));
    });

    testWidgets('Renders Medium layout with NavigationRail on screens 600px - 1024px', (tester) async {
      tester.view.physicalSize = const Size(800, 700);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme(),
          home: AdaptiveAppShell(
            selectedIndex: 0,
            onDestinationSelected: (_) {},
            bridgeLanguage: NativeLanguage.persian,
            dailyStreak: 7,
            totalXp: 800,
            onToggleDirection: () {},
            onChangeLanguage: () {},
            child: const Center(child: Text('Medium Canvas Content')),
          ),
        ),
      );

      expect(find.byType(NavigationRail), findsOneWidget);
      expect(find.text('Medium Canvas Content'), findsOneWidget);
      expect(find.byType(NavigationBar), findsNothing);
    });

    testWidgets('Renders Expanded 3-Pane layout with Tarseen branding on screens > 1024px', (tester) async {
      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme(),
          home: AdaptiveAppShell(
            selectedIndex: 0,
            onDestinationSelected: (_) {},
            bridgeLanguage: NativeLanguage.english,
            dailyStreak: 5,
            totalXp: 450,
            onToggleDirection: () {},
            onChangeLanguage: () {},
            child: const Center(child: Text('Main Workspace Canvas')),
          ),
        ),
      );

      expect(find.byType(NavigationBar), findsNothing);
      expect(find.text('Tarseen · ترصين'), findsOneWidget);
      expect(find.text('Path'), findsOneWidget);
      expect(find.text('Root Lab'), findsOneWidget);

      expect(find.text('Live Root & Wazn Inspector'), findsOneWidget);
      expect(find.text('Active Root Core'), findsOneWidget);
      expect(find.text('ك · ت · ب'), findsOneWidget);

      final directionality = tester.widget<Directionality>(
        find
            .descendant(
              of: find.byType(AdaptiveAppShell),
              matching: find.byType(Directionality),
            )
            .first,
      );
      expect(directionality.textDirection, equals(TextDirection.ltr));
    });

    testWidgets('Expanded 3-Pane layout does not overflow vertically on constrained heights', (tester) async {
      tester.view.physicalSize = const Size(1200, 450);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme(),
          home: AdaptiveAppShell(
            selectedIndex: 0,
            onDestinationSelected: (_) {},
            bridgeLanguage: NativeLanguage.english,
            dailyStreak: 5,
            totalXp: 450,
            onToggleDirection: () {},
            onChangeLanguage: () {},
            child: const Center(child: Text('Main Workspace Canvas')),
          ),
        ),
      );

      expect(tester.takeException(), isNull);
    });
  });

  group('Onboarding Diagnostic Screen Tests', () {
    testWidgets('Displays all 7 Muslim-world + English bridge languages and switches cleanly', (tester) async {
      tester.view.physicalSize = const Size(1000, 1600);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      NativeLanguage? confirmedLanguage;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme(),
          home: OnboardingDiagnosticScreen(
            initialLanguage: NativeLanguage.urdu,
            onLanguageConfirmed: (lang) => confirmedLanguage = lang,
          ),
        ),
      );

      expect(find.text('Onboarding Diagnostic'), findsOneWidget);
      expect(find.text('العربية (Arabic)'), findsOneWidget);
      expect(find.text('اُردُو (Urdu)'), findsOneWidget);
      expect(find.text('فارسی / دری (Persian)'), findsOneWidget);
      expect(find.text('دری (Dari)'), findsOneWidget);
      expect(find.text('پښتو (Pashto)'), findsOneWidget);
      expect(find.text('Türkçe (Turkish)'), findsOneWidget);
      expect(find.text('English'), findsOneWidget);

      await tester.tap(find.text('Türkçe (Turkish)'));
      await tester.pump();

      expect(find.textContaining('6,000+ Cognate Bridge Accelerator'), findsOneWidget);
      expect(find.text('3. SHARED COGNATES UNLOCKED (TR)'), findsOneWidget);

      await tester.tap(find.text('Start Learning with TURKISH'));
      await tester.pump();

      expect(confirmedLanguage, equals(NativeLanguage.turkish));
    });
  });

  group('Tarseen Multilingual LearningMapView & LessonRunner Tests', () {
    testWidgets('Switches between Persian->Levantine and Arabic->Kabuli Dari courses and launches a lesson', (tester) async {
      tester.view.physicalSize = const Size(900, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            theme: AppTheme.lightTheme(),
            home: const Scaffold(body: LearningMapView()),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Default course is Persian -> Levantine Daily Spoken Arabic
      expect(find.text('عربی شامی روزمره (از فارسی)'), findsOneWidget);
      expect(find.text('Daily Spoken Track'), findsOneWidget);

      // Switch to Arabic -> Kabuli Dari spoken course
      await tester.tap(find.text('AR → prs-spoken'));
      await tester.pumpAndSettle();

      expect(find.text('الدرية الكابلية اليومية (من العربية)'), findsOneWidget);
      expect(find.text('قول «أريد شاياً» بالدرية الكابلية'), findsOneWidget);

      // Launch the lesson
      await tester.tap(find.text('قول «أريد شاياً» بالدرية الكابلية'));
      await tester.pumpAndSettle();

      // First step is a Brilliant concept_card in native Arabic (no English intermediation)
      expect(find.text('تعرّف على التعبير اليومي في درية كابل:'), findsOneWidget);
      expect(find.text('Got it'), findsOneWidget);

      await tester.tap(find.text('Got it'));
      await tester.pumpAndSettle();
      expect(find.text('Continue'), findsOneWidget);
    });
  });
}
