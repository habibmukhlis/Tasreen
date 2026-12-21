-- Backend Architecture v2 migration for Supabase (Postgres + RLS)
-- Mirrors immutable content packs and conflict-free synced learner state.

-- =============================================================================
-- 1. IMMUTABLE CONTENT TABLES (read-only for authenticated & anon learners)
-- =============================================================================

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

CREATE TABLE IF NOT EXISTS public.concepts (
  id TEXT PRIMARY KEY,
  canonical_meaning TEXT NOT NULL,
  domain TEXT NOT NULL,
  cefr_level TEXT NOT NULL DEFAULT 'A1'
);

CREATE TABLE IF NOT EXISTS public.voice_profiles (
  id TEXT PRIMARY KEY,
  speaker_name TEXT NOT NULL,
  language_code TEXT NOT NULL REFERENCES public.languages(code),
  register_id TEXT NOT NULL REFERENCES public.registers(id),
  model_version TEXT NOT NULL,
  is_local_adapter BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE IF NOT EXISTS public.audio_assets (
  id TEXT PRIMARY KEY,
  voice_profile_id TEXT NOT NULL REFERENCES public.voice_profiles(id),
  lexeme_id TEXT,
  text_hash TEXT NOT NULL UNIQUE,
  remote_url TEXT,
  duration_ms INTEGER NOT NULL DEFAULT 0,
  format TEXT NOT NULL DEFAULT 'opus',
  verified_by_human BOOLEAN NOT NULL DEFAULT FALSE,
  updated_at_ms BIGINT NOT NULL DEFAULT 0
);

CREATE INDEX IF NOT EXISTS idx_audio_assets_updated_at
  ON public.audio_assets (updated_at_ms);

CREATE TABLE IF NOT EXISTS public.lexemes (
  id TEXT PRIMARY KEY,
  concept_id TEXT NOT NULL REFERENCES public.concepts(id),
  register_id TEXT NOT NULL REFERENCES public.registers(id),
  written_form TEXT NOT NULL,
  vocalized_form TEXT NOT NULL,
  transliteration TEXT NOT NULL DEFAULT '',
  bridge_gloss_json JSONB NOT NULL DEFAULT '{}'::jsonb,
  root_id TEXT,
  wazn_id TEXT,
  audio_asset_id TEXT
);

CREATE INDEX IF NOT EXISTS idx_lexemes_register_concept
  ON public.lexemes (register_id, concept_id);

CREATE TABLE IF NOT EXISTS public.grammar_explanations (
  id TEXT PRIMARY KEY,
  target_register_id TEXT NOT NULL REFERENCES public.registers(id),
  bridge_language_code TEXT NOT NULL REFERENCES public.languages(code),
  rule_key TEXT NOT NULL,
  title TEXT NOT NULL,
  body_markdown TEXT NOT NULL,
  examples_json JSONB NOT NULL DEFAULT '[]'::jsonb,
  UNIQUE (target_register_id, bridge_language_code, rule_key)
);

CREATE TABLE IF NOT EXISTS public.courses (
  id TEXT PRIMARY KEY,
  target_register_id TEXT NOT NULL REFERENCES public.registers(id),
  bridge_language_code TEXT NOT NULL REFERENCES public.languages(code),
  title TEXT NOT NULL,
  version INTEGER NOT NULL DEFAULT 1,
  is_published BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE IF NOT EXISTS public.units (
  id TEXT PRIMARY KEY,
  course_id TEXT NOT NULL REFERENCES public.courses(id) ON DELETE CASCADE,
  order_index INTEGER NOT NULL,
  title TEXT NOT NULL,
  cefr_tag TEXT NOT NULL DEFAULT 'A1'
);

CREATE TABLE IF NOT EXISTS public.lessons (
  id TEXT PRIMARY KEY,
  unit_id TEXT NOT NULL REFERENCES public.units(id) ON DELETE CASCADE,
  order_index INTEGER NOT NULL,
  title TEXT NOT NULL,
  lesson_type TEXT NOT NULL CHECK (lesson_type IN ('concept', 'drill', 'story', 'roleplay', 'checkpoint')),
  xp_reward INTEGER NOT NULL DEFAULT 20
);

CREATE TABLE IF NOT EXISTS public.lesson_steps (
  id TEXT PRIMARY KEY,
  lesson_id TEXT NOT NULL REFERENCES public.lessons(id) ON DELETE CASCADE,
  order_index INTEGER NOT NULL,
  step_type TEXT NOT NULL CHECK (step_type IN ('concept_card', 'root_builder', 'word_bank', 'listening', 'kalaam_weave')),
  payload_json JSONB NOT NULL
);

-- =============================================================================
-- 2. SYNCED USER STATE TABLES (isolated per auth.uid() via RLS)
-- =============================================================================

CREATE TABLE IF NOT EXISTS public.user_fsrs_cards (
  card_id TEXT PRIMARY KEY,
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  lexeme_id TEXT NOT NULL,
  register_id TEXT NOT NULL,
  stability DOUBLE PRECISION NOT NULL DEFAULT 0.0,
  difficulty DOUBLE PRECISION NOT NULL DEFAULT 5.0,
  elapsed_days INTEGER NOT NULL DEFAULT 0,
  scheduled_days INTEGER NOT NULL DEFAULT 0,
  reps INTEGER NOT NULL DEFAULT 0,
  lapses INTEGER NOT NULL DEFAULT 0,
  phase TEXT NOT NULL DEFAULT 'new' CHECK (phase IN ('new', 'learning', 'review', 'relearning')),
  due_at_ms BIGINT NOT NULL DEFAULT 0,
  last_reviewed_at_ms BIGINT NOT NULL DEFAULT 0,
  updated_at_ms BIGINT NOT NULL,
  device_id TEXT NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_user_fsrs_cards_user_updated
  ON public.user_fsrs_cards (user_id, updated_at_ms);

CREATE TABLE IF NOT EXISTS public.fsrs_review_logs (
  log_id TEXT PRIMARY KEY,
  card_id TEXT NOT NULL REFERENCES public.user_fsrs_cards(card_id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  rating SMALLINT NOT NULL CHECK (rating BETWEEN 1 AND 4),
  reviewed_at_ms BIGINT NOT NULL,
  duration_ms INTEGER NOT NULL DEFAULT 0,
  device_id TEXT NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_fsrs_review_logs_user_time
  ON public.fsrs_review_logs (user_id, reviewed_at_ms);

CREATE TABLE IF NOT EXISTS public.user_xp_ledger (
  id TEXT PRIMARY KEY,
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  source_type TEXT NOT NULL CHECK (source_type IN ('lesson', 'quest', 'review', 'streak_bonus')),
  source_id TEXT NOT NULL,
  xp_amount INTEGER NOT NULL CHECK (xp_amount >= 0),
  earned_at_ms BIGINT NOT NULL,
  device_id TEXT NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_user_xp_ledger_user_time
  ON public.user_xp_ledger (user_id, earned_at_ms);

CREATE TABLE IF NOT EXISTS public.user_quests (
  id TEXT PRIMARY KEY,
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  quest_id TEXT NOT NULL,
  title TEXT NOT NULL,
  badge TEXT NOT NULL DEFAULT 'Active',
  progress INTEGER NOT NULL DEFAULT 0,
  target INTEGER NOT NULL CHECK (target > 0),
  xp_reward INTEGER NOT NULL DEFAULT 100,
  status TEXT NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'completed', 'expired', 'locked')),
  expires_at_ms BIGINT NOT NULL DEFAULT 0,
  updated_at_ms BIGINT NOT NULL,
  device_id TEXT NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_user_quests_user_updated
  ON public.user_quests (user_id, updated_at_ms);

CREATE TABLE IF NOT EXISTS public.user_sync_state (
  user_id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  device_id TEXT NOT NULL,
  last_pulled_at_ms BIGINT NOT NULL DEFAULT 0,
  last_pushed_at_ms BIGINT NOT NULL DEFAULT 0,
  cursor TEXT
);

-- =============================================================================
-- 3. ROW-LEVEL SECURITY (RLS)
-- =============================================================================

ALTER TABLE public.languages ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.registers ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.concepts ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.voice_profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.audio_assets ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.lexemes ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.grammar_explanations ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.courses ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.units ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.lessons ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.lesson_steps ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.user_fsrs_cards ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.fsrs_review_logs ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_xp_ledger ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_quests ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_sync_state ENABLE ROW LEVEL SECURITY;

-- Public read policies for published content packs
CREATE POLICY "read_languages" ON public.languages FOR SELECT USING (TRUE);
CREATE POLICY "read_registers" ON public.registers FOR SELECT USING (TRUE);
CREATE POLICY "read_concepts" ON public.concepts FOR SELECT USING (TRUE);
CREATE POLICY "read_voice_profiles" ON public.voice_profiles FOR SELECT USING (TRUE);
CREATE POLICY "read_audio_assets" ON public.audio_assets FOR SELECT USING (TRUE);
CREATE POLICY "read_lexemes" ON public.lexemes FOR SELECT USING (TRUE);
CREATE POLICY "read_grammar" ON public.grammar_explanations FOR SELECT USING (TRUE);
CREATE POLICY "read_published_courses" ON public.courses FOR SELECT USING (is_published = TRUE);
CREATE POLICY "read_units_of_published" ON public.units FOR SELECT USING (
  EXISTS (SELECT 1 FROM public.courses c WHERE c.id = units.course_id AND c.is_published = TRUE)
);
CREATE POLICY "read_lessons_of_published" ON public.lessons FOR SELECT USING (
  EXISTS (
    SELECT 1 FROM public.units u
    JOIN public.courses c ON c.id = u.course_id
    WHERE u.id = lessons.unit_id AND c.is_published = TRUE
  )
);
CREATE POLICY "read_steps_of_published" ON public.lesson_steps FOR SELECT USING (
  EXISTS (
    SELECT 1 FROM public.lessons l
    JOIN public.units u ON u.id = l.unit_id
    JOIN public.courses c ON c.id = u.course_id
    WHERE l.id = lesson_steps.lesson_id AND c.is_published = TRUE
  )
);

-- Strict per-user policies for synced learner state
CREATE POLICY "own_fsrs_cards" ON public.user_fsrs_cards
  FOR ALL USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id);

CREATE POLICY "own_fsrs_logs_select" ON public.fsrs_review_logs
  FOR SELECT USING (auth.uid() = user_id);
CREATE POLICY "own_fsrs_logs_insert" ON public.fsrs_review_logs
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "own_xp_ledger_select" ON public.user_xp_ledger
  FOR SELECT USING (auth.uid() = user_id);
CREATE POLICY "own_xp_ledger_insert" ON public.user_xp_ledger
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "own_quests" ON public.user_quests
  FOR ALL USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id);

CREATE POLICY "own_sync_state" ON public.user_sync_state
  FOR ALL USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id);

-- =============================================================================
-- 4. PRIVACY-SAFE WEEKLY LEADERBOARD RPC
-- =============================================================================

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
