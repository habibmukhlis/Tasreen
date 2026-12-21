# Backend v2 Integration Guide

This branch (`feat/backend-architecture-v2`) builds the local-first, register-isolated backend architecture without breaking existing `app_database.g.dart` or UI screens.

## What Is Included

1. **Drift Schema v2 Tables** (`lib/core/database/tables/backend_v2_tables.dart`)
   - Content: `languages`, `registers`, `concepts`, `lexemes`, `grammar_explanations`, `courses`, `units`, `lessons`, `lesson_steps`, `voice_profiles`, `audio_assets`
   - Downloads & Sync: `audio_download_queue`, `user_xp_ledger`, `user_quests`, `user_sync_state`
2. **Pure-Dart Domain & Engine Layer** (`lib/core/domain/domain.dart`)
   - `CurriculumRepository`, `AudioAssetRepository`, `UserStateRepository`, `SyncTransport`, `InMemoryBackendStore`
   - `FsrsEngine` (power forgetting curve, `R(S, S) == 0.9`)
   - `LessonAssembler` (register isolation guard, FSRS review injection, deterministic step grading, XP/quest progression)
   - `AudioResolver` (3-tier offline resolver + retry handling)
   - `SyncEngine` + `SupabaseSyncTransport` (LWW + append-only union sync)
   - `sha256Hex` / `computeAudioTextHash` (cross-platform SHA-256 matching Python)
3. **Sample Content Pack** (`content/packs/sample_ar_lev_from_fa_pack.json`)
   - Demonstrates strict register separation (`ar-quranic` vs `ar-msa` vs `ar-levantine`) and native Persian-to-Arabic grammar guides.
4. **Offline Audio Manifest & Batch TTS Driver** (`scripts/generate_audio_manifest.py`)
   - Deduplicates vocalized lexemes across packs, checks Arabic tashkeel presence, computes canonical SHA-256 hashes, and optionally invokes a local TTS adapter + `ffmpeg` Opus encoding.
5. **Supabase Postgres Migration + RLS** (`supabase/migrations/20261221000001_backend_v2_schema.sql`)
   - Mirrors Drift v2 tables, enforces append-only immutability on `fsrs_review_logs` and `user_xp_ledger`, and includes a security-invoker `user_weekly_xp_summary` view.
6. **Pure-Dart Unit Tests** (`test/backend_v2_domain_test.dart`)

## Remaining Local Steps

### 1. Register Drift v2 Tables in `lib/core/database/app_database.dart`
Because `app_database.g.dart` must be regenerated locally via `build_runner`, `app_database.dart` was intentionally left untouched on this branch.

Add the barrel import and tables to `@DriftDatabase`:

```dart
import 'tables/backend_v2_tables.dart';

@DriftDatabase(tables: [
  // ...existing tables...
  Languages,
  Registers,
  Concepts,
  Lexemes,
  GrammarExplanations,
  Courses,
  Units,
  Lessons,
  LessonSteps,
  VoiceProfiles,
  AudioAssets,
  AudioDownloadQueue,
  UserXpLedger,
  UserQuests,
  UserSyncState,
])
```

Bump `schemaVersion` (e.g. `1 -> 2`) and add an `onUpgrade` migration calling `migrator.createTable(...)` for each new table, then run:

```bash
dart run build_runner build --delete-conflicting-outputs
```

### 2. Verify Locally

```bash
git fetch origin
git checkout feat/backend-architecture-v2
flutter analyze
flutter test test/backend_v2_domain_test.dart
python3 scripts/generate_audio_manifest.py \
  --packs content/packs/sample_ar_lev_from_fa_pack.json \
  --manifest-out build/audio_manifest.json \
  --assets-out build/audio_assets.json \
  --verify-tashkeel
```

### 3. Apply Supabase Migration
Run `supabase/migrations/20261221000001_backend_v2_schema.sql` via `supabase db push` or the Supabase SQL Editor, then implement `SupabaseRestGateway` using `supabase_flutter` (or `http`) and pass it to `SupabaseSyncTransport`.

### 4. Note on Branch Reconciliation (`PR #1`)
`feat/duolingo-brilliant-ui` contains earlier duplicate table scaffolds (`cc54ca8`, `290eebd`). When merging the UI branch with this backend branch, keep the single-table-per-file schema under `feat/backend-architecture-v2` and remove duplicate table files from the UI branch.
