-- =====================================================================
-- oops_java_table.sql
-- Creates a dedicated table for OOPS Java coding questions.
-- Uses JSONB to store 'rules' (varies per question) and keeps
-- scalar fields as regular columns for fast filtering/indexing.
--
-- SAFE TO RUN: Uses IF NOT EXISTS — will NEVER touch existing tables.
-- =====================================================================

-- -------------------------------------------------------------------
-- STEP 1: Create the table
-- The 'rules' column is JSONB because its keys differ per question
-- (e.g., thread_safe_required, design_pattern_required, etc.).
-- All other fields are fixed scalars, stored as plain columns.
-- -------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS oops_java_questions (
    id                          SERIAL PRIMARY KEY,

    -- Original question number from the JSON file (1–400+)
    question_no                 INTEGER NOT NULL UNIQUE,

    -- Subject is always "OOPS" but stored for future expansion
    subject                     VARCHAR(50) NOT NULL DEFAULT 'OOPS',

    -- Easy | Medium | Hard | Expert
    difficulty                  VARCHAR(20) NOT NULL
                                    CHECK (difficulty IN ('Easy', 'Medium', 'Hard', 'Expert')),

    -- The full coding problem statement
    question_text               TEXT NOT NULL,

    -- Guidance shown after a student attempts the question
    hint                        TEXT,

    -- Varies per question: may contain class_required, thread_safe_required,
    -- design_pattern_required, inheritance_required, etc.
    -- Stored as JSONB so we can query individual keys if needed, e.g.:
    --   WHERE rules->>'return_required' = 'true'
    rules                       JSONB NOT NULL DEFAULT '{}',

    -- e.g. "public void displayDetails()" or multiple signatures
    expected_function_signature TEXT,

    -- Tracks when each row was added (useful for auditing/re-imports)
    created_at                  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- -------------------------------------------------------------------
-- STEP 2: Indexes for the most common query patterns
--
-- Quiz pages typically filter by difficulty OR pick random rows.
-- These indexes make those queries fast even with 400+ rows.
-- -------------------------------------------------------------------

-- Fast lookup by difficulty (Easy / Medium / Hard / Expert)
CREATE INDEX IF NOT EXISTS idx_oops_java_difficulty
    ON oops_java_questions (difficulty);

-- Fast lookup by subject (future-proofing)
CREATE INDEX IF NOT EXISTS idx_oops_java_subject
    ON oops_java_questions (subject);

-- GIN index lets PostgreSQL search INSIDE the JSONB rules column, e.g.:
--   WHERE rules @> '{"return_required": true}'
--   WHERE rules ? 'design_pattern_required'
CREATE INDEX IF NOT EXISTS idx_oops_java_rules_gin
    ON oops_java_questions USING GIN (rules);

-- -------------------------------------------------------------------
-- STEP 3: Confirm success
-- -------------------------------------------------------------------
DO $$
BEGIN
    IF EXISTS (
        SELECT 1 FROM information_schema.tables
        WHERE table_name = 'oops_java_questions'
    ) THEN
        RAISE NOTICE '✓ Table oops_java_questions is ready.';
    ELSE
        RAISE EXCEPTION '✗ Table creation failed!';
    END IF;
END $$;

SELECT 'oops_java_questions table created (or already exists). Safe to proceed.' AS status;

