# Tarseen (`com.alhaq.tarseen`) — Backend v2 & Multilingual Blueprint Integration

This branch (`feat/tarseen-v2`) unifies the Tarseen rebrand, the cleaned-up Backend v2 engine, and the multilingual Duolingo × Brilliant UI architecture.

## What Is Included

1. **Tarseen Rebrand (`com.alhaq.tarseen`)**
   - Dart package renamed from `arabic` to `tarseen` across `pubspec.yaml` and all tests.
   - All 6 platforms updated: Android (`com.alhaq.tarseen`), iOS, macOS, Linux, Windows, and Web (`#538900` / `#F2F9ED`).
2. **Drift Schema v2 (`lib/core/database/app_database.dart` & `tables/backend_v2_tables.dart`)**
   - `schemaVersion => 2` with `onUpgrade` migration for all 17 v2 tables (`Languages`, `Registers`, `Concepts`, `Lexemes`, `GrammarExplanations`, `Courses`, `Units`, `Lessons`, `LessonSteps`, `VoiceProfiles`, `AudioAssets`, `AudioDownloadQueue`, `UserLexemeCards` with `registerId`, `LexemeReviewLogs`, `UserXpLedger`, `UserQuests`, `UserSyncState`).
   - Canonical multilingual seed data in `lib/core/database/seed/seed_v2_data.dart` covering 7 languages (`ar`, `fa`, `prs`, `ps`, `ur`, `tr`, `en`), 9 registers, and bidirectional Muslim-world courses (`fa -> ar-levantine`, `fa -> ar-quranic`, `ur -> ar-msa`, `en -> ar-quranic`, `ar -> prs-spoken`, `ar -> ps-spoken`).
3. **Pure-Dart Domain & Engine Layer (`lib/core/domain/domain.dart`)**
   - `FsrsEngine` (`R(S, S) == 0.9`), `LessonAssembler` (strict register isolation + FSRS due injection + 5 step graders + XP/quest progression), `AudioResolver` (3-tier offline resolver), `SyncEngine` (marks cards, logs, XP, and quests synced), and `SupabaseSyncTransport`.
4. **Consolidated Supabase Migration (`supabase/migrations/20261221000001_tarseen_v2_schema.sql`)**
   - Single canonical migration with RLS, `user_weekly_xp_summary` view, and privacy-safe `get_weekly_leaderboard` RPC.
5. **Multilingual Duolingo × Brilliant UI**
   - `TarseenTheme` (`#538900` primary, `#F2F9ED` background, `#FDFFFB` surfaces, `TactileButton`).
   - `LearningMapView` (winding lesson map + Course/Register switcher separating Daily Spoken vs. Formal/Quranic).
   - `LessonRunnerScreen` (wired to `LessonAssembler` with all 5 step types + wrong-answer retry queue).
   - `AdventureQuestsView`, `MoreSettingsView`, and upgraded responsive `AdaptiveAppShell`.

## Required Local Verification Steps

Because `app_database.dart` bumped `schemaVersion` to `2` with the new Drift v2 tables, regenerate `app_database.g.dart` locally before running analysis and tests:

```bash
git fetch origin
git checkout feat/tarseen-v2
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
```

### Generate Offline Audio Manifest (Python 3 stdlib)

```bash
python3 scripts/generate_audio_manifest.py \
  --packs content/packs/sample_ar_lev_from_fa_pack.json \
  --manifest-out build/audio_manifest.json \
  --assets-out build/audio_assets.json \
  --verify-tashkeel
```

### Apply Supabase Migration

Run `supabase/migrations/20261221000001_tarseen_v2_schema.sql` via `supabase db push` or the Supabase SQL Editor.
