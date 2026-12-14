-- ============================================================
-- QuizMaster — Complete PostgreSQL Schema
-- Safe to run multiple times (fully idempotent)
-- ============================================================

-- ── 1. ENUM type for question_type ───────────────────────────
DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'question_type_enum') THEN
        CREATE TYPE question_type_enum AS ENUM ('mcq', 'coding');
    END IF;
END$$;

-- ── 2. categories table ───────────────────────────────────────
CREATE TABLE IF NOT EXISTS categories (
    category_id  SERIAL       PRIMARY KEY,
    name         VARCHAR(100) NOT NULL,
    description  TEXT,
    is_technical BOOLEAN      DEFAULT FALSE,
    created_at   TIMESTAMP    DEFAULT NOW(),
    CONSTRAINT uq_category_name UNIQUE (name)
);

-- ── 3. questions table ────────────────────────────────────────
CREATE TABLE IF NOT EXISTS questions (
    question_id   SERIAL             PRIMARY KEY,
    question_text TEXT               NOT NULL,
    category      VARCHAR(100)       NOT NULL,
    difficulty    VARCHAR(20)        DEFAULT 'medium'
                  CHECK (difficulty IN ('easy','medium','hard')),
    question_type question_type_enum DEFAULT 'mcq',

    -- MCQ fields (nullable for coding questions)
    option_a      TEXT,
    option_b      TEXT,
    option_c      TEXT,
    option_d      TEXT,
    correct_answer VARCHAR(1),  -- 'A','B','C', or 'D'
    explanation    TEXT,

    -- Coding / descriptive questions stored as JSONB
    -- Schema: { "prompt": "...", "examples": [...],
    --           "constraints": "...", "sample_input": "...",
    --           "sample_output": "...", "solution": "..." }
    coding_data   JSONB,

    created_at    TIMESTAMP DEFAULT NOW(),

    CONSTRAINT uq_question_text UNIQUE (question_text)
);

-- ── 4. Safe ALTER TABLE — add any missing columns ────────────
DO $$
BEGIN
    -- question_type
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns
        WHERE table_name='questions' AND column_name='question_type'
    ) THEN
        ALTER TABLE questions ADD COLUMN question_type question_type_enum DEFAULT 'mcq';
    END IF;

    -- coding_data
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns
        WHERE table_name='questions' AND column_name='coding_data'
    ) THEN
        ALTER TABLE questions ADD COLUMN coding_data JSONB;
    END IF;

    -- explanation
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns
        WHERE table_name='questions' AND column_name='explanation'
    ) THEN
        ALTER TABLE questions ADD COLUMN explanation TEXT;
    END IF;

    -- is_technical on categories
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns
        WHERE table_name='categories' AND column_name='is_technical'
    ) THEN
        ALTER TABLE categories ADD COLUMN is_technical BOOLEAN DEFAULT FALSE;
    END IF;
END$$;

-- ── 5. Indexes for fast lookups ───────────────────────────────
CREATE INDEX IF NOT EXISTS idx_questions_category   ON questions (category);
CREATE INDEX IF NOT EXISTS idx_questions_difficulty  ON questions (difficulty);
CREATE INDEX IF NOT EXISTS idx_questions_type        ON questions (question_type);
CREATE INDEX IF NOT EXISTS idx_questions_cat_diff    ON questions (category, difficulty);
CREATE INDEX IF NOT EXISTS idx_coding_data           ON questions USING GIN (coding_data)
    WHERE coding_data IS NOT NULL;

-- ── 6. quiz_attempts table ────────────────────────────────────
CREATE TABLE IF NOT EXISTS quiz_attempts (
    attempt_id      SERIAL       PRIMARY KEY,
    user_id         INTEGER      NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
    score           INTEGER      DEFAULT 0,
    total_questions INTEGER      DEFAULT 0,
    percentage      NUMERIC(5,2) DEFAULT 0,
    time_taken      INTEGER      DEFAULT 0,  -- seconds
    category        VARCHAR(100) DEFAULT 'General',
    quiz_mode       VARCHAR(50)  DEFAULT 'standard',
    submitted       BOOLEAN      DEFAULT FALSE,
    started_at      TIMESTAMP    DEFAULT NOW(),
    completed_at    TIMESTAMP,
    CONSTRAINT chk_score CHECK (score >= 0),
    CONSTRAINT chk_percentage CHECK (percentage >= 0 AND percentage <= 100)
);

-- ── 7. user_answers table ─────────────────────────────────────
CREATE TABLE IF NOT EXISTS user_answers (
    answer_id   SERIAL    PRIMARY KEY,
    attempt_id  INTEGER   NOT NULL REFERENCES quiz_attempts(attempt_id) ON DELETE CASCADE,
    question_id INTEGER   NOT NULL REFERENCES questions(question_id)    ON DELETE CASCADE,
    user_answer VARCHAR(1),
    is_correct  BOOLEAN   DEFAULT FALSE,
    answered_at TIMESTAMP DEFAULT NOW()
);

-- ── 8. user_stats table ───────────────────────────────────────
CREATE TABLE IF NOT EXISTS user_stats (
    user_id        INTEGER PRIMARY KEY REFERENCES users(user_id) ON DELETE CASCADE,
    total_xp       INTEGER DEFAULT 0,
    rank_position  INTEGER,
    current_streak INTEGER DEFAULT 0,
    last_quiz_date DATE,
    total_attempts INTEGER DEFAULT 0,
    CONSTRAINT chk_xp     CHECK (total_xp >= 0),
    CONSTRAINT chk_streak CHECK (current_streak >= 0)
);

-- ── 9. user_badges table ──────────────────────────────────────
CREATE TABLE IF NOT EXISTS user_badges (
    id         SERIAL      PRIMARY KEY,
    user_id    INTEGER     NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
    badge_name VARCHAR(50) NOT NULL,
    earned_at  TIMESTAMP   DEFAULT NOW(),
    CONSTRAINT uq_user_badge UNIQUE (user_id, badge_name)
);

-- ── 10. Seed default categories ───────────────────────────────
INSERT INTO categories (name, is_technical) VALUES
    ('Python',          TRUE),
    ('DSA',             TRUE),
    ('SQL',             TRUE),
    ('Networks',        TRUE),
    ('OOPS',            TRUE),
    ('Web',             TRUE),
    ('OS',              TRUE),
    ('General',         FALSE),
    ('Science',         FALSE),
    ('Mathematics',     FALSE),
    ('History',         FALSE)
ON CONFLICT (name) DO NOTHING;