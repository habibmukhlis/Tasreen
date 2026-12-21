# Backend Architecture v2 — Wiring & Verification Guide

This branch (`feat/backend-architecture-v2`) adds the register-separated, bridge-language, offline-first backend layer without breaking the existing `schemaVersion = 1` generated `app_database.g.dart`.

## What Was Added

1. **Drift Schema v2 table definitions** (`lib/core/database/tables/`):
   - Content: `languages.dart`, `registers.dart`, `concepts.dart`, `lexemes.dart`, `grammar_explanations.dart`, `courses.dart`, `units.dart`, `lessons.dart`, `lesson_steps.dart` (`@DataClassName('LessonStepRow')`)
   - Audio: `voice_profiles.dart`, `audio_assets.dart`, `audio_download_queue.dart` (separate from existing `OfflineAudioQueue` speaking-grading queue)
   - Synced learner state: `user_xp_ledger.dart`, `user_quests.dart`, `user_sync_state.dart`
   - Barrel export: `backend_v2_tables.dart`
2. **Pure-Dart Domain & Engine Layer** (`lib/core/domain/` — zero extra packages):
   - `models/curriculum_models.dart`
   - `repositories/backend_repositories.dart` (interfaces + `InMemoryBackendStore` with JSON pack hydration)
   - `engine/hash_utils.dart` (pure-Dart FIPS 180-4 SHA-256 matching Python `hashlib.sha256` on VM & Web)
   - `engine/fsrs_engine.dart` (power forgetting curve $R(S,S)=0.9$, lapse handling, latency-assisted ratings)
   - `engine/audio_resolver.dart` (3-tier local → CDN+download queue → batch TTS synthesis job enqueue)
   - `engine/lesson_assembler.dart` (strict register isolation, native-to-native grammar lookup, due FSRS injection, deterministic grading, XP/quest updates)
   - `engine/sync_engine.dart` (append-only union dedup + LWW on `updatedAtMs` with `deviceId` tie-break)
3. **Seed pack & Audio Manifest Pipeline**:
   - `assets/seeds/sample_ar_fa_pack.json`
   - `scripts/generate_audio_manifest.py` (stdlib-only Python 3)
4. **Supabase Migration & RLS**:
   - `supabase/migrations/001_backend_v2.sql`
5. **Unit Tests**:
   - `test/backend_engine_test.dart`

## 1. Run Pure-Dart Tests Immediately (No Codegen Needed)

```bash
git fetch origin
git checkout feat/backend-architecture-v2
flutter analyze
flutter test test/backend_engine_test.dart
```

## 2. Wire Drift Schema v2 into `AppDatabase`

In `lib/core/database/app_database.dart`:
1. Import `tables/backend_v2_tables.dart`.
2. Add the 15 new tables to `@DriftDatabase(tables: [...])`.
3. Bump `schemaVersion` from `1` to `2`.
4. Add `onUpgrade` creating the new tables with `m.createTable(...)`.
5. Regenerate `app_database.g.dart`:

```bash
dart run build_runner build --delete-conflicting-outputs
flutter test
```

## 3. Generate Audio Asset Manifest & Pending TTS Jobs

```bash
python3 scripts/generate_audio_manifest.py \
  --pack assets/seeds/sample_ar_fa_pack.json \
  --audio-dir build/audio_clips \
  --cdn-base https://cdn.example.com/audio \
  --out build/audio_manifest.json
```

Synthesize pending `.opus` files offline with your local voice adapter, verify pronunciation (`verified_by_human: true`), upload to Supabase Storage / CDN, and re-run to refresh `audio_assets`.

## 4. Apply Supabase Migration

Run `supabase/migrations/001_backend_v2.sql` in the Supabase SQL Editor or via `supabase db push`.
