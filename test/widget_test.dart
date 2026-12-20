import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:arabic/core/router/adaptive_app_shell.dart';
import 'package:arabic/core/theme/app_theme.dart';
import 'package:arabic/features/onboarding/presentation/onboarding_screen.dart';
import 'package:arabic/models/arabic_models.dart';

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

      // Verify Bottom NavigationBar is present
      expect(find.byType(NavigationBar), findsOneWidget);
      expect(find.text('Canvas Content'), findsOneWidget);
      expect(find.text('14d'), findsOneWidget);
      expect(find.text('1240 XP'), findsOneWidget);

      // Verify RTL directionality for Urdu
      final directionality = tester.widget<Directionality>(
        find.descendant(
          of: find.byType(AdaptiveAppShell),
          matching: find.byType(Directionality),
        ).first,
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

      // Verify initially RTL
      var directionality = tester.widget<Directionality>(
        find.descendant(
          of: find.byType(AdaptiveAppShell),
          matching: find.byType(Directionality),
        ).first,
      );
      expect(directionality.textDirection, equals(TextDirection.rtl));

      // Tap the toggle button in AppBar
      await tester.tap(find.byIcon(Icons.swap_horiz_rounded));
      await tester.pumpAndSettle();

      // Verify it became LTR
      directionality = tester.widget<Directionality>(
        find.descendant(
          of: find.byType(AdaptiveAppShell),
          matching: find.byType(Directionality),
        ).first,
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

    testWidgets('Renders Expanded 3-Pane layout on screens > 1024px', (tester) async {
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

      // In Expanded view, Bottom NavigationBar is NOT used
      expect(find.byType(NavigationBar), findsNothing);

      // Persistent Nav items are present
      expect(find.text('Juthoor (جذور)'), findsOneWidget);
      expect(find.text('Learn Tree'), findsOneWidget);
      expect(find.text('Root Lab'), findsOneWidget);

      // Live Root & Wazn Inspector is present
      expect(find.text('Live Root & Wazn Inspector'), findsOneWidget);
      expect(find.text('Active Root Core'), findsOneWidget);
      expect(find.text('ك · ت · ب'), findsOneWidget);

      // Verify LTR directionality for English
      final directionality = tester.widget<Directionality>(
        find.descendant(
          of: find.byType(AdaptiveAppShell),
          matching: find.byType(Directionality),
        ).first,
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

      final err = tester.takeException();
      expect(err, isNull);
    });
  });

  group('Onboarding Diagnostic Screen Tests', () {
    testWidgets('Displays all 5 languages and allows language switching', (tester) async {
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
      expect(find.text('اُردُو (Urdu)'), findsOneWidget);
      expect(find.text('فارسی / دری (Persian)'), findsOneWidget);
      expect(find.text('پښتو (Pashto)'), findsOneWidget);
      expect(find.text('Türkçe (Turkish)'), findsOneWidget);
      expect(find.text('English'), findsOneWidget);

      // Switch to Turkish
      await tester.tap(find.text('Türkçe (Turkish)'));
      await tester.pump();

      // Verify Turkish cognates and track are visible
      expect(find.textContaining('6,000+ Cognate Bridge Accelerator'), findsOneWidget);
      expect(find.text('3. SHARED COGNATES UNLOCKED (TR)'), findsOneWidget);

      // Tap confirm button
      await tester.tap(find.text('Start Learning with TURKISH'));
      await tester.pump();

      expect(confirmedLanguage, equals(NativeLanguage.turkish));
    });
  });
}
