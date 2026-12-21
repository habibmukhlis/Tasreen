-- Tarseen (com.alhaq.tarseen) Backend v2 Schema (Supabase / Postgres)
-- Consolidated canonical migration mirroring Drift schema v2 tables in
-- lib/core/database/tables/backend_v2_tables.dart.
-- Apply with: supabase db push (or run in Supabase SQL Editor)

-- ============================================================================
-- 1. IMMUTABLE CONTENT TABLES (Shipped via versioned language packs)
-- ============================================================================

CREATE TABLE IF NOT EXISTS public.languages (
  code TEXT PRIMARY KEY,
  name_native TEXT NOT NULL,
  direction TEXT NOT NULL DEFAULT 'rtl' CHECK (direction IN ('rtl', 'ltr')),
  script TEXT NOT NULL DEFAULT 'Arab',
  is_bridge_supported BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE IF NOT EXISTS public.registers (
  id TEXT PRIMARY KEY,
  language_code TEXT NOT NULL REFERENCES public.languages(code) ON DELETE RESTRICT,
  slug TEXT NOT NULL,
  label TEXT NOT NULL,
  is_daily_spoken BOOLEAN NOT NULL DEFAULT FALSE,
  sort_order INTEGER NOT NULL DEFAULT 0,
  UNIQUE (language_code, slug)
);

CREATE TABLE IF NOT EXISTS public.arabic_roots (
  id TEXT PRIMARY KEY,
  root_letters TEXT NOT NULL,
  core_meaning TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS public.wazn_patterns (
  id TEXT PRIMARY KEY,
  pattern_arabic TEXT NOT NULL,
  pattern_label TEXT NOT NULL,
  semantic_function TEXT NOT NULL DEFAULT ''
);

CREATE TABLE IF NOT EXISTS public.concepts (
  id TEXT PRIMARY KEY,
  canonical_meaning TEXT NOT NULL,
  domain TEXT NOT NULL,
  cefr_level TEXT NOT NULL DEFAULT 'A1'
);

CREATE TABLE IF NOT EXISTS public.lexemes (
  id TEXT PRIMARY KEY,
  concept_id TEXT NOT NULL REFERENCES public.concepts(id) ON DELETE RESTRICT,
  register_id TEXT NOT NULL REFERENCES public.registers(id) ON DELETE RESTRICT,
  written_form TEXT NOT NULL,
  vocalized_form TEXT NOT NULL,
  transliteration TEXT NOT NULL DEFAULT '',
  bridge_gloss_json JSONB NOT NULL DEFAULT '{}'::jsonb,
  root_id TEXT REFERENCES public.arabic_roots(id) ON DELETE SET NULL,
  wazn_id TEXT REFERENCES public.wazn_patterns(id) ON DELETE SET NULL,
  audio_asset_id TEXT
);

CREATE INDEX IF NOT EXISTS idx_lexemes_concept_register
  ON public.lexemes (concept_id, register_id);

CREATE TABLE IF NOT EXISTS public.grammar_explanations (
  id TEXT PRIMARY KEY,
  target_register_id TEXT NOT NULL REFERENCES public.registers(id) ON DELETE RESTRICT,
  bridge_language_code TEXT NOT NULL REFERENCES public.languages(code) ON DELETE RESTRICT,
  rule_key TEXT NOT NULL,
  title TEXT NOT NULL,
  body_markdown TEXT NOT NULL,
  examples_json JSONB NOT NULL DEFAULT '[]'::jsonb,
  UNIQUE (target_register_id, bridge_language_code, rule_key)
);

CREATE TABLE IF NOT EXISTS public.courses (
  id TEXT PRIMARY KEY,
  target_register_id TEXT NOT NULL REFERENCES public.registers(id) ON DELETE RESTRICT,
  bridge_language_code TEXT NOT NULL REFERENCES public.languages(code) ON DELETE RESTRICT,
  title TEXT NOT NULL,
  version INTEGER NOT NULL DEFAULT 1,
  is_published BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE IF NOT EXISTS public.units (
  id TEXT PRIMARY KEY,
  course_id TEXT NOT NULL REFERENCES public.courses(id) ON DELETE CASCADE,
  order_index INTEGER NOT NULL,
  title TEXT NOT NULL,
  cefr_tag TEXT NOT NULL DEFAULT 'A1',
  UNIQUE (course_id, order_index)
);

CREATE TABLE IF NOT EXISTS public.lessons (
  id TEXT PRIMARY KEY,
  unit_id TEXT NOT NULL REFERENCES public.units(id) ON DELETE CASCADE,
  order_index INTEGER NOT NULL,
  title TEXT NOT NULL,
  lesson_type TEXT NOT NULL CHECK (lesson_type IN ('concept', 'drill', 'story', 'roleplay', 'checkpoint')),
  xp_reward INTEGER NOT NULL DEFAULT 20 CHECK (xp_reward >= 0),
  UNIQUE (unit_id, order_index)
);

CREATE TABLE IF NOT EXISTS public.lesson_steps (
  id TEXT PRIMARY KEY,
  lesson_id TEXT NOT NULL REFERENCES public.lessons(id) ON DELETE CASCADE,
  order_index INTEGER NOT NULL,
  step_type TEXT NOT NULL CHECK (
    step_type IN ('concept_card', 'root_builder', 'word_bank', 'listening', 'kalaam_weave')
  ),
  payload_json JSONB NOT NULL,
  UNIQUE (lesson_id, order_index)
);

CREATE TABLE IF NOT EXISTS public.voice_profiles (
  id TEXT PRIMARY KEY,
  speaker_name TEXT NOT NULL,
  language_code TEXT NOT NULL REFERENCES public.languages(code) ON DELETE RESTRICT,
  register_id TEXT NOT NULL REFERENCES public.registers(id) ON DELETE RESTRICT,
  model_version TEXT NOT NULL,
  is_local_adapter BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE IF NOT EXISTS public.audio_assets (
  id TEXT PRIMARY KEY,
  voice_profile_id TEXT NOT NULL REFERENCES public.voice_profiles(id) ON DELETE RESTRICT,
  lexeme_id TEXT,
  text_hash TEXT NOT NULL UNIQUE,
  remote_url TEXT,
  duration_ms INTEGER NOT NULL DEFAULT 0 CHECK (duration_ms >= 0),
  format TEXT NOT NULL DEFAULT 'opus' CHECK (format IN ('opus', 'ogg', 'mp3', 'wav')),
  verified_by_human BOOLEAN NOT NULL DEFAULT FALSE,
  updated_at_ms BIGINT NOT NULL DEFAULT 0
);

CREATE INDEX IF NOT EXISTS idx_audio_assets_updated
  ON public.audio_assets (updated_at_ms);

-- ============================================================================
-- 2. SYNCED USER STATE TABLES (RLS-isolated per auth.uid())
-- ============================================================================

-- Last-Write-Wins on updated_at_ms (tie-broken by device_id).
CREATE TABLE IF NOT EXISTS public.user_fsrs_cards (
  card_id TEXT PRIMARY KEY,
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  lexeme_id TEXT NOT NULL REFERENCES public.lexemes(id) ON DELETE RESTRICT,
  register_id TEXT NOT NULL REFERENCES public.registers(id) ON DELETE RESTRICT,
  stability DOUBLE PRECISION NOT NULL DEFAULT 0.0,
  difficulty DOUBLE PRECISION NOT NULL DEFAULT 5.0,
  elapsed_days INTEGER NOT NULL DEFAULT 0,
  scheduled_days INTEGER NOT NULL DEFAULT 0,
  reps INTEGER NOT NULL DEFAULT 0,
  lapses INTEGER NOT NULL DEFAULT 0,
  phase TEXT NOT NULL DEFAULT 'new' CHECK (phase IN ('new', 'learning', 'review', 'relearning')),
  due_at_ms BIGINT NOT NULL DEFAULT 0,
  last_reviewed_at_ms BIGINT NOT NULL DEFAULT 0,
  updated_at_ms BIGINT NOT NULL DEFAULT 0,
  device_id TEXT NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_user_fsrs_cards_due
  ON public.user_fsrs_cards (user_id, register_id, due_at_ms);
CREATE INDEX IF NOT EXISTS idx_user_fsrs_cards_sync
  ON public.user_fsrs_cards (user_id, updated_at_ms);

-- Append-only immutable review log (union merge by log_id).
CREATE TABLE IF NOT EXISTS public.fsrs_review_logs (
  log_id TEXT PRIMARY KEY,
  card_id TEXT NOT NULL,
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  rating SMALLINT NOT NULL CHECK (rating BETWEEN 1 AND 4),
  reviewed_at_ms BIGINT NOT NULL,
  duration_ms INTEGER NOT NULL DEFAULT 0 CHECK (duration_ms >= 0),
  device_id TEXT NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_fsrs_review_logs_sync
  ON public.fsrs_review_logs (user_id, reviewed_at_ms);

-- Append-only immutable XP ledger (union merge by id).
CREATE TABLE IF NOT EXISTS public.user_xp_ledger (
  id TEXT PRIMARY KEY,
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  source_type TEXT NOT NULL CHECK (source_type IN ('lesson', 'quest', 'review', 'streak_bonus')),
  source_id TEXT NOT NULL,
  xp_amount INTEGER NOT NULL CHECK (xp_amount >= 0),
  earned_at_ms BIGINT NOT NULL,
  device_id TEXT NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_user_xp_ledger_sync
  ON public.user_xp_ledger (user_id, earned_at_ms);

-- Last-Write-Wins on updated_at_ms (tie-broken by device_id).
CREATE TABLE IF NOT EXISTS public.user_quests (
  id TEXT PRIMARY KEY,
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  quest_id TEXT NOT NULL,
  title TEXT NOT NULL,
  badge TEXT NOT NULL DEFAULT 'Active',
  progress INTEGER NOT NULL DEFAULT 0 CHECK (progress >= 0),
  target INTEGER NOT NULL CHECK (target > 0),
  xp_reward INTEGER NOT NULL DEFAULT 100 CHECK (xp_reward >= 0),
  status TEXT NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'completed', 'expired', 'locked')),
  expires_at_ms BIGINT NOT NULL DEFAULT 0,
  updated_at_ms BIGINT NOT NULL DEFAULT 0,
  device_id TEXT NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_user_quests_sync
  ON public.user_quests (user_id, updated_at_ms);

CREATE TABLE IF NOT EXISTS public.user_sync_state (
  user_id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  device_id TEXT NOT NULL,
  last_pulled_at_ms BIGINT NOT NULL DEFAULT 0,
  last_pushed_at_ms BIGINT NOT NULL DEFAULT 0,
  cursor TEXT
);

-- Security-invoker view for a learner's own rolling 7-day XP total.
CREATE OR REPLACE VIEW public.user_weekly_xp_summary
WITH (security_invoker = true) AS
SELECT
  user_id,
  COALESCE(SUM(xp_amount), 0) AS weekly_xp
FROM public.user_xp_ledger
WHERE earned_at_ms >= (EXTRACT(EPOCH FROM (NOW() - INTERVAL '7 days')) * 1000)::BIGINT
GROUP BY user_id;

-- Privacy-safe weekly leaderboard RPC (exposes hashed learner IDs only).
CREATE OR REPLACE FUNCTION public.get_weekly_leaderboard(
  since_epoch_ms BIGINT,
  max_rows INTEGER DEFAULT 30
)
RETURNS TABLE (
  rank_position BIGINT,
  learner_hash TEXT,
  weekly_xp BIGINT
)
LANGUAGE sql
SECURITY DEFINER
SET search_path = public
AS $$
  SELECT
    ROW_NUMBER() OVER (ORDER BY SUM(l.xp_amount) DESC) AS rank_position,
    LEFT(encode(sha256(convert_to(l.user_id::text, 'UTF8')), 'hex'), 10) AS learner_hash,
    SUM(l.xp_amount)::BIGINT AS weekly_xp
  FROM public.user_xp_ledger l
  WHERE l.earned_at_ms >= since_epoch_ms
  GROUP BY l.user_id
  ORDER BY weekly_xp DESC
  LIMIT LEAST(GREATEST(max_rows, 1), 100);
$$;

REVOKE ALL ON FUNCTION public.get_weekly_leaderboard(BIGINT, INTEGER) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.get_weekly_leaderboard(BIGINT, INTEGER) TO authenticated;

-- ============================================================================
-- 3. ROW-LEVEL SECURITY (RLS)
-- ============================================================================

ALTER TABLE public.languages ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.registers ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.arabic_roots ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.wazn_patterns ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.concepts ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.lexemes ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.grammar_explanations ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.courses ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.units ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.lessons ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.lesson_steps ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.voice_profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.audio_assets ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.user_fsrs_cards ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.fsrs_review_logs ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_xp_ledger ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_quests ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_sync_state ENABLE ROW LEVEL SECURITY;

-- Public read access for shared reference tables and published curriculum.
CREATE POLICY languages_read ON public.languages FOR SELECT USING (true);
CREATE POLICY registers_read ON public.registers FOR SELECT USING (true);
CREATE POLICY arabic_roots_read ON public.arabic_roots FOR SELECT USING (true);
CREATE POLICY wazn_patterns_read ON public.wazn_patterns FOR SELECT USING (true);
CREATE POLICY concepts_read ON public.concepts FOR SELECT USING (true);
CREATE POLICY lexemes_read ON public.lexemes FOR SELECT USING (true);
CREATE POLICY grammar_explanations_read ON public.grammar_explanations FOR SELECT USING (true);
CREATE POLICY voice_profiles_read ON public.voice_profiles FOR SELECT USING (true);
CREATE POLICY audio_assets_read ON public.audio_assets FOR SELECT USING (true);

CREATE POLICY courses_read_published ON public.courses
  FOR SELECT USING (is_published = TRUE);

CREATE POLICY units_read_published ON public.units
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM public.courses c
      WHERE c.id = units.course_id AND c.is_published = TRUE
    )
  );

CREATE POLICY lessons_read_published ON public.lessons
  FOR SELECT USING (
    EXISTS (
      SELECT 1
      FROM public.units u
      JOIN public.courses c ON c.id = u.course_id
      WHERE u.id = lessons.unit_id AND c.is_published = TRUE
    )
  );

CREATE POLICY lesson_steps_read_published ON public.lesson_steps
  FOR SELECT USING (
    EXISTS (
      SELECT 1
      FROM public.lessons l
      JOIN public.units u ON u.id = l.unit_id
      JOIN public.courses c ON c.id = u.course_id
      WHERE l.id = lesson_steps.lesson_id AND c.is_published = TRUE
    )
  );

-- Per-user LWW tables: SELECT / INSERT / UPDATE scoped to auth.uid().
CREATE POLICY fsrs_cards_select ON public.user_fsrs_cards
  FOR SELECT USING (auth.uid() = user_id);
CREATE POLICY fsrs_cards_insert ON public.user_fsrs_cards
  FOR INSERT WITH CHECK (auth.uid() = user_id);
CREATE POLICY fsrs_cards_update ON public.user_fsrs_cards
  FOR UPDATE USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id);

CREATE POLICY user_quests_select ON public.user_quests
  FOR SELECT USING (auth.uid() = user_id);
CREATE POLICY user_quests_insert ON public.user_quests
  FOR INSERT WITH CHECK (auth.uid() = user_id);
CREATE POLICY user_quests_update ON public.user_quests
  FOR UPDATE USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id);

CREATE POLICY user_sync_state_select ON public.user_sync_state
  FOR SELECT USING (auth.uid() = user_id);
CREATE POLICY user_sync_state_insert ON public.user_sync_state
  FOR INSERT WITH CHECK (auth.uid() = user_id);
CREATE POLICY user_sync_state_update ON public.user_sync_state
  FOR UPDATE USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id);

-- Append-only ledger tables: no UPDATE or DELETE policies permitted.
CREATE POLICY fsrs_logs_select ON public.fsrs_review_logs
  FOR SELECT USING (auth.uid() = user_id);
CREATE POLICY fsrs_logs_insert ON public.fsrs_review_logs
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY xp_ledger_select ON public.user_xp_ledger
  FOR SELECT USING (auth.uid() = user_id);
CREATE POLICY xp_ledger_insert ON public.user_xp_ledger
  FOR INSERT WITH CHECK (auth.uid() = user_id);
