import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio_media_kit/just_audio_media_kit.dart';
import 'core/database/app_database.dart';
import 'core/localization/bidi_helper.dart';
import 'core/providers/tarseen_providers.dart';
import 'core/router/adaptive_app_shell.dart';
import 'core/theme/app_theme.dart';
import 'core/widgets/language_picker_sheet.dart';
import 'features/adventures/presentation/adventure_quests_view.dart';
import 'features/kalaam_reader/presentation/kalaam_reader_view.dart';
import 'features/learning_path/presentation/learning_map_view.dart';
import 'features/onboarding/presentation/onboarding_screen.dart';
import 'features/practice/presentation/personalised_practice_view.dart';
import 'features/settings/presentation/more_popup_menu.dart';
import 'features/settings/presentation/more_settings_view.dart';
import 'models/arabic_models.dart';

/// Backward-compatible alias for legacy references.
typedef JuthoorApp = TarseenApp;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Linux and Windows audio playback pipeline when native libmpv is present.
  try {
    JustAudioMediaKit.ensureInitialized();
  } catch (e) {
    debugPrint('[WARNING] Audio backend unavailable (install libmpv-dev on Linux): $e');
  }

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

  void _openLanguagePicker(BuildContext navContext) {
    // App Language is strictly isolated from the active course pack:
    // changing it updates app localization/direction only and NEVER alters or overwrites the course.
    showLanguagePickerSheet(
      navContext,
      currentLanguage: _nativeLanguage,
      onSelected: (selected) async {
        setState(() {
          _nativeLanguage = selected;
          _forceOverrideDirection = false;
          _overriddenDirection = null;
        });
        await widget.database
            .updateBridgeLanguage('local_default_user', selected.code);
      },
    );
  }

  Widget _buildActiveTabContent(BuildContext navContext) {
    switch (_selectedNavIndex) {
      case 0:
        return LearningMapView(
          bridgeLanguage: _nativeLanguage,
          onOpenLanguagePicker: () => _openLanguagePicker(navContext),
          onXpEarned: (xp) => setState(() => _totalXp += xp),
        );
      case 1:
        return PersonalisedPracticeView(
          database: widget.database,
          bridgeLanguage: _nativeLanguage,
          totalXp: _totalXp,
          onOpenStories: () {
            Navigator.of(navContext).push(
              MaterialPageRoute(
                builder: (_) => Scaffold(
                  backgroundColor: const Color(0xFFF2F9ED),
                  appBar: AppBar(
                    title: const Text('Kalaam Stories'),
                  ),
                  body: KalaamDiglotReaderView(
                    database: widget.database,
                    bridgeLanguage: _nativeLanguage,
                  ),
                ),
              ),
            );
          },
        );
      case 2:
        return const AdventureQuestsView(initialTab: 0);
      case 3:
        return ProfileScreen(
          bridgeLanguage: _nativeLanguage,
          dailyStreak: _dailyStreak,
          totalXp: _totalXp,
          onChangeBridgeLanguage: () => _openLanguagePicker(navContext),
          onToggleDirection: _toggleDirection,
        );
      case 4:
      default:
        return MoreSettingsView(
          bridgeLanguage: _nativeLanguage,
          onChangeBridgeLanguage: () => _openLanguagePicker(navContext),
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
          ? Builder(
              builder: (navContext) => AdaptiveAppShell(
                selectedIndex: _selectedNavIndex,
                onDestinationSelected: (idx) {
                  if (idx == 4) {
                    showMorePopupDrawer(
                      navContext,
                      bridgeLanguage: _nativeLanguage,
                      dailyStreak: _dailyStreak,
                      totalXp: _totalXp,
                      onChangeBridgeLanguage: () =>
                          _openLanguagePicker(navContext),
                      onToggleDirection: _toggleDirection,
                    );
                    return;
                  }
                  setState(() => _selectedNavIndex = idx);
                },
                bridgeLanguage: _nativeLanguage,
                dailyStreak: _dailyStreak,
                totalXp: _totalXp,
                textDirection: activeDirection,
                onToggleDirection: _toggleDirection,
                onChangeLanguage: () => _openLanguagePicker(navContext),
                onOpenLearningJourney: () {
                  Navigator.of(navContext).push(
                    MaterialPageRoute(
                      builder: (_) => LearningJourneyScreen(
                        bridgeLanguage: _nativeLanguage,
                        dailyStreak: _dailyStreak,
                        totalXp: _totalXp,
                      ),
                    ),
                  );
                },
                onOpenSettings: () {
                  Navigator.of(navContext).push(
                    MaterialPageRoute(
                      builder: (_) => StitchSettingsScreen(
                        bridgeLanguage: _nativeLanguage,
                        dailyStreak: _dailyStreak,
                        totalXp: _totalXp,
                        onChangeBridgeLanguage: () =>
                            _openLanguagePicker(navContext),
                        onToggleDirection: _toggleDirection,
                      ),
                    ),
                  );
                },
                child: _buildActiveTabContent(navContext),
              ),
            )
          : OnboardingDiagnosticScreen(
              initialLanguage: _nativeLanguage,
              onLanguageConfirmed: _completeOnboarding,
            ),
    );
  }
}
