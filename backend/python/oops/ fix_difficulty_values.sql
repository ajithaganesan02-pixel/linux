-- ============================================================
-- fix_difficulty_values.sql
-- ============================================================
-- Fixes wrong difficulty values in the questions table.
--
-- PROBLEM:
--   Data was inserted with: Basic | Intermediate | Advanced
--   But DB CHECK constraint requires: easy | medium | hard
--   This causes 0 results when frontend queries by difficulty.
--
-- HOW TO RUN:
--   psql -U quiz_user -d quiz_db -f fix_difficulty_values.sql
--
-- SAFE TO RUN: Uses UPDATE only — never deletes any data.
-- ============================================================

BEGIN;

-- Step 1: Temporarily drop the CHECK constraint so we can fix values
ALTER TABLE questions
    DROP CONSTRAINT IF EXISTS questions_difficulty_check;

-- Step 2: Normalize all difficulty values to lowercase
UPDATE questions SET difficulty = 'easy'
WHERE LOWER(difficulty) IN ('basic', 'beginner', 'easy');

UPDATE questions SET difficulty = 'medium'
WHERE LOWER(difficulty) IN ('intermediate', 'medium');

UPDATE questions SET difficulty = 'hard'
WHERE LOWER(difficulty) IN ('advanced', 'hard', 'expert');

-- Step 3: Re-add the CHECK constraint with correct values
ALTER TABLE questions
    ADD CONSTRAINT questions_difficulty_check
    CHECK (difficulty IN ('easy', 'medium', 'hard'));

-- Step 4: Confirm results
SELECT difficulty, COUNT(*) AS count
FROM questions
GROUP BY difficulty
ORDER BY difficulty;

COMMIT;

-- Expected output after fix:
--  difficulty | count
-- ────────────┼───────
--  easy       |  xxx
--  hard       |  xxx
--  medium     |  xxx