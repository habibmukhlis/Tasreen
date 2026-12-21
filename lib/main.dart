import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio_media_kit/just_audio_media_kit.dart';
import 'core/database/app_database.dart';
import 'core/localization/bidi_helper.dart';
import 'core/providers/tarseen_providers.dart';
import 'core/router/adaptive_app_shell.dart';
import 'core/theme/app_theme.dart';
import 'features/adventures/presentation/adventure_quests_view.dart';
import 'features/kalaam_reader/presentation/kalaam_reader_view.dart';
import 'features/learning_path/presentation/learning_map_view.dart';
import 'features/onboarding/presentation/onboarding_screen.dart';
import 'features/root_lab/presentation/root_lab_view.dart';
import 'features/settings/presentation/more_settings_view.dart';
import 'models/arabic_models.dart';

/// Backward-compatible alias for legacy references.
typedef JuthoorApp = TarseenApp;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Linux and Windows audio playback pipeline out of the box
  JustAudioMediaKit.ensureInitialized();

  final database = AppDatabase();
  // Ensure v1 and v2 seed datasets are initialized on startup
  final roots = await database.getAllRoots();
  if (roots.isEmpty) {
    await database.seedInitialData();
  }
  await database.seedV2Data();

  runApp(ProviderScope(child: TarseenApp(database: database)));
}

class TarseenApp extends ConsumerStatefulWidget {
  final AppDatabase database;

  const TarseenApp({super.key, required this.database});

  @override
  ConsumerState<TarseenApp> createState() => _TarseenAppState();
}

class _TarseenAppState extends ConsumerState<TarseenApp> {
  NativeLanguage _nativeLanguage = NativeLanguage.persian;
  bool _onboardingCompleted = false;
  int _dailyStreak = 14;
  int _totalXp = 1240;
  int _selectedNavIndex = 0;
  bool _forceOverrideDirection = false;
  TextDirection? _overriddenDirection;

  @override
  void initState() {
    super.initState();
    _loadUserProgress();
  }

  Future<void> _loadUserProgress() async {
    final progress = await widget.database.getUserProgress('local_default_user');
    if (progress != null && mounted) {
      final lang = NativeLanguage.fromCode(progress.selectedBridgeLanguage);
      setState(() {
        _nativeLanguage = lang;
        _dailyStreak = progress.dailyStreak;
        _totalXp = progress.totalXp;
        _onboardingCompleted = true;
      });
      ref
          .read(tarseenSessionStateProvider.notifier)
          .selectBestCourseForBridge(lang.code);
    }
  }

  void _toggleDirection() {
    setState(() {
      _forceOverrideDirection = true;
      final current = _currentDirection();
      _overriddenDirection =
          current == TextDirection.rtl ? TextDirection.ltr : TextDirection.rtl;
    });
  }

  TextDirection _currentDirection() {
    if (_forceOverrideDirection && _overriddenDirection != null) {
      return _overriddenDirection!;
    }
    return BidiHelper.getTextDirection(_nativeLanguage.code);
  }

  void _completeOnboarding(NativeLanguage selected) async {
    setState(() {
      _nativeLanguage = selected;
      _onboardingCompleted = true;
      _forceOverrideDirection = false;
      _overriddenDirection = null;
    });
    ref
        .read(tarseenSessionStateProvider.notifier)
        .selectBestCourseForBridge(selected.code);
    await widget.database
        .updateBridgeLanguage('local_default_user', selected.code);
  }

  Widget _buildActiveTabContent() {
    switch (_selectedNavIndex) {
      case 0:
        return LearningMapView(
          onXpEarned: (xp) => setState(() => _totalXp += xp),
        );
      case 1:
        return RootLabView(
          database: widget.database,
          bridgeLanguage: _nativeLanguage,
        );
      case 2:
        return KalaamDiglotReaderView(
          database: widget.database,
          bridgeLanguage: _nativeLanguage,
        );
      case 3:
        return const AdventureQuestsView();
      case 4:
      default:
        return MoreSettingsView(
          bridgeLanguage: _nativeLanguage,
          onChangeBridgeLanguage: () =>
              setState(() => _onboardingCompleted = false),
          onToggleDirection: _toggleDirection,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final activeDirection = _currentDirection();

    return MaterialApp(
      title: 'Tarseen · ترصين',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme(),
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('ar', 'SA'),
        Locale('ur', 'PK'),
        Locale('fa', 'IR'),
        Locale('fa', 'AF'),
        Locale('ps', 'AF'),
        Locale('tr', 'TR'),
        Locale('en', 'US'),
      ],
      builder: (context, child) {
        return Directionality(
          textDirection: activeDirection,
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: _onboardingCompleted
          ? AdaptiveAppShell(
              selectedIndex: _selectedNavIndex,
              onDestinationSelected: (idx) =>
                  setState(() => _selectedNavIndex = idx),
              bridgeLanguage: _nativeLanguage,
              dailyStreak: _dailyStreak,
              totalXp: _totalXp,
              textDirection: activeDirection,
              onToggleDirection: _toggleDirection,
              onChangeLanguage: () =>
                  setState(() => _onboardingCompleted = false),
              child: _buildActiveTabContent(),
            )
          : OnboardingDiagnosticScreen(
              initialLanguage: _nativeLanguage,
              onLanguageConfirmed: _completeOnboarding,
            ),
    );
  }
}
