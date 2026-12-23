-- EGG NOVEL (TRỨNG GÀ NOVEL) — SUPABASE POSTGRESQL SCHEMA (MASTER V3.0)
-- 1. Hồ sơ người dùng: Cấp bậc Egg->Dragon God (Viewer & Author tách riêng), Tag Tu Tiên 7 cấp, Streak & VIP
CREATE TABLE IF NOT EXISTS users_profile (
  id UUID PRIMARY KEY REFERENCES auth.users(id),
  display_name TEXT NOT NULL,
  preferred_lang TEXT NOT NULL DEFAULT 'vi', -- vi | en | hi | zh
  global_mode_enabled BOOLEAN NOT NULL DEFAULT FALSE,
  viewer_exp BIGINT NOT NULL DEFAULT 0,
  viewer_tier SMALLINT NOT NULL DEFAULT 0, -- 0:Egg, 1:Chick, 2:Peacock, 3:Phoenix, 4:Dragon God
  author_exp BIGINT NOT NULL DEFAULT 0,    -- Khó hơn Viewer 100-1000x
  author_tier SMALLINT NOT NULL DEFAULT 0,
  cultivation_tag_enabled BOOLEAN NOT NULL DEFAULT FALSE,
  cultivation_stage SMALLINT NOT NULL DEFAULT 1 CHECK (cultivation_stage BETWEEN 1 AND 7),
  streak_days INT NOT NULL DEFAULT 0,
  streak_freeze_tokens SMALLINT NOT NULL DEFAULT 1,
  last_listen_date DATE,
  streak_broken_at TIMESTAMPTZ,
  previous_streak_days INT NOT NULL DEFAULT 0,
  is_vip BOOLEAN NOT NULL DEFAULT FALSE,
  vip_expires_at TIMESTAMPTZ,
  vip_nudge_quota_left SMALLINT NOT NULL DEFAULT 0,
  is_seed_author BOOLEAN NOT NULL DEFAULT FALSE,
  is_bot BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 2. Metadata bộ truyện (Tách theo language_code, KHÔNG lưu toàn văn trong Postgres)
CREATE TABLE IF NOT EXISTS novels (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  search_code INT GENERATED ALWAYS AS IDENTITY (START WITH 1000) UNIQUE,
  author_id UUID NOT NULL REFERENCES users_profile(id),
  language_code TEXT NOT NULL DEFAULT 'vi', -- vi | en | hi | zh
  title TEXT NOT NULL,
  hook_summary TEXT,
  category TEXT NOT NULL, -- novel | chat_story | study | podcast | rss_news | healing | classic
  genre_tags TEXT[] NOT NULL DEFAULT '{}',
  content_rating TEXT NOT NULL DEFAULT '12+', -- 12+ | 16+
  source_type TEXT NOT NULL DEFAULT 'bot', -- bot | classic | user_author | seed_ai
  status TEXT NOT NULL DEFAULT 'ongoing', -- ongoing | completed | frozen | classic_archive
  total_chapters INT NOT NULL DEFAULT 0,
  total_valid_words INT NOT NULL DEFAULT 0,
  r2_manifest_url TEXT NOT NULL,
  storycast_compatible BOOLEAN NOT NULL DEFAULT TRUE,
  valid_listens_7d INT NOT NULL DEFAULT 0,
  avg_completion_rate REAL NOT NULL DEFAULT 0.0,
  effective_votes_7d REAL NOT NULL DEFAULT 0.0,
  offline_downloads INT NOT NULL DEFAULT 0,
  ch1_to_ch2_retention REAL NOT NULL DEFAULT 1.0,
  traffic_pool_tier SMALLINT NOT NULL DEFAULT 1, -- 0:Frozen, 1:Cold..4:Viral
  ranking_score REAL NOT NULL DEFAULT 0.0,
  admin_top100_rank SMALLINT UNIQUE CHECK (admin_top100_rank BETWEEN 1 AND 100),
  last_chapter_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 3. Chống trùng lượt nghe theo thiết bị trong 24h
CREATE TABLE IF NOT EXISTS listen_dedup_24h (
  device_hash TEXT NOT NULL,
  novel_id UUID NOT NULL REFERENCES novels(id) ON DELETE CASCADE,
  chapter_num INT NOT NULL,
  listened_day DATE NOT NULL DEFAULT CURRENT_DATE,
  completion_ratio REAL NOT NULL,
  screen_off_minutes REAL NOT NULL DEFAULT 0.0,
  PRIMARY KEY (device_hash, novel_id, chapter_num, listened_day)
);

-- 4. Sổ cái Vote có lưu hệ số Streak
CREATE TABLE IF NOT EXISTS vote_ledger (
  id BIGSERIAL PRIMARY KEY,
  user_id UUID NOT NULL REFERENCES users_profile(id),
  device_hash TEXT NOT NULL,
  novel_id UUID NOT NULL REFERENCES novels(id) ON DELETE CASCADE,
  source TEXT NOT NULL, -- 'free_15m' | 'rewarded_ad'
  streak_multiplier REAL NOT NULL DEFAULT 1.0,
  effective_points REAL NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 5. Hàng đợi [Hối Ra Chương] của VIP (gom tối đa 1 email/ngày/tác giả theo 8 mẫu DistroKid)
CREATE TABLE IF NOT EXISTS nudge_chapter_queue (
  id BIGSERIAL PRIMARY KEY,
  novel_id UUID NOT NULL REFERENCES novels(id) ON DELETE CASCADE,
  author_id UUID NOT NULL REFERENCES users_profile(id),
  sender_user_id UUID NOT NULL REFERENCES users_profile(id),
  sender_display_name TEXT NOT NULL,
  pinned_comment_id BIGINT,
  sent_in_daily_email BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 6. Cờ cấu hình hệ thống
CREATE TABLE IF NOT EXISTS app_config (
  key TEXT PRIMARY KEY,
  value JSONB NOT NULL
);

INSERT INTO app_config (key, value) VALUES
  ('reward_payout_enabled', 'false'::jsonb),
  ('vip_enabled', 'false'::jsonb),
  ('trending_max_age_days', '7'::jsonb)
ON CONFLICT (key) DO NOTHING;

CREATE INDEX IF NOT EXISTS idx_novels_trending_lang ON novels (language_code, ranking_score DESC);
CREATE INDEX IF NOT EXISTS idx_novels_newbie ON novels (language_code, created_at DESC, ranking_score DESC);
CREATE INDEX IF NOT EXISTS idx_novels_admin_top100 ON novels (admin_top100_rank ASC) WHERE admin_top100_rank IS NOT NULL;
CREATE INDEX IF NOT EXISTS idx_novels_search_code ON novels (search_code);
CREATE INDEX IF NOT EXISTS idx_nudge_unsent ON nudge_chapter_queue (author_id, sent_in_daily_email) WHERE sent_in_daily_email = FALSE;
