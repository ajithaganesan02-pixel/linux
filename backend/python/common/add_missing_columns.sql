-- ============================================================
-- add_missing_columns.sql
-- Adds question_type and coding_data columns that are missing
-- from your questions table.
--
-- HOW TO RUN:
--   psql -U quiz_user -d quiz_db -f backend/python/common/add_missing_columns.sql
--
-- SAFE: Uses IF NOT EXISTS — never breaks existing data.
-- ============================================================

-- Step 1: Create the ENUM type if it doesn't exist
DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'question_type_enum') THEN
        CREATE TYPE question_type_enum AS ENUM ('mcq', 'coding');
        RAISE NOTICE '✓ Created question_type_enum';
    ELSE
        RAISE NOTICE '✓ question_type_enum already exists';
    END IF;
END$$;

-- Step 2: Add question_type column if missing
DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns
        WHERE table_name='questions' AND column_name='question_type'
    ) THEN
        ALTER TABLE questions ADD COLUMN question_type question_type_enum DEFAULT 'mcq';
        -- Set all existing rows to 'mcq' (they are all MCQ questions)
        UPDATE questions SET question_type = 'mcq' WHERE question_type IS NULL;
        RAISE NOTICE '✓ Added question_type column — all rows set to mcq';
    ELSE
        RAISE NOTICE '✓ question_type column already exists';
    END IF;
END$$;

-- Step 3: Add coding_data column if missing
DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns
        WHERE table_name='questions' AND column_name='coding_data'
    ) THEN
        ALTER TABLE questions ADD COLUMN coding_data JSONB;
        RAISE NOTICE '✓ Added coding_data column';
    ELSE
        RAISE NOTICE '✓ coding_data column already exists';
    END IF;
END$$;

-- Step 4: Add explanation column if missing
DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns
        WHERE table_name='questions' AND column_name='explanation'
    ) THEN
        ALTER TABLE questions ADD COLUMN explanation TEXT;
        RAISE NOTICE '✓ Added explanation column';
    ELSE
        RAISE NOTICE '✓ explanation column already exists';
    END IF;
END$$;

-- Step 5: Confirm — show all columns in questions table
SELECT column_name, data_type, is_nullable
FROM information_schema.columns
WHERE table_name = 'questions'
ORDER BY ordinal_position;