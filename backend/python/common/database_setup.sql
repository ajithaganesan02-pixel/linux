-- =====================================================
-- QuizMaster Complete Database Setup
-- This script ensures all tables and columns exist
-- SAFE TO RUN: Uses IF NOT EXISTS - won't delete data
-- =====================================================

-- Connect to your database first
-- \c quiz_db

-- =====================================================
-- 1. CREATE USERS TABLE WITH ALL SECURITY COLUMNS
-- =====================================================

CREATE TABLE IF NOT EXISTS users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    full_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    failed_login_attempts INTEGER DEFAULT 0,
    account_locked BOOLEAN DEFAULT FALSE,
    locked_until TIMESTAMP,
    last_failed_login TIMESTAMP
);

-- =====================================================
-- 2. ADD MISSING COLUMNS TO EXISTING USERS TABLE
-- =====================================================

DO $$ 
BEGIN
    -- Add failed_login_attempts if missing
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name='users' AND column_name='failed_login_attempts'
    ) THEN
        ALTER TABLE users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
        RAISE NOTICE '✓ Added column: failed_login_attempts';
    ELSE
        RAISE NOTICE '- Column already exists: failed_login_attempts';
    END IF;
    
    -- Add account_locked if missing
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name='users' AND column_name='account_locked'
    ) THEN
        ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
        RAISE NOTICE '✓ Added column: account_locked';
    ELSE
        RAISE NOTICE '- Column already exists: account_locked';
    END IF;
    
    -- Add locked_until if missing
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name='users' AND column_name='locked_until'
    ) THEN
        ALTER TABLE users ADD COLUMN locked_until TIMESTAMP;
        RAISE NOTICE '✓ Added column: locked_until';
    ELSE
        RAISE NOTICE '- Column already exists: locked_until';
    END IF;
    
    -- Add last_failed_login if missing
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name='users' AND column_name='last_failed_login'
    ) THEN
        ALTER TABLE users ADD COLUMN last_failed_login TIMESTAMP;
        RAISE NOTICE '✓ Added column: last_failed_login';
    ELSE
        RAISE NOTICE '- Column already exists: last_failed_login';
    END IF;
END $$;

-- =====================================================
-- 3. CREATE QUESTIONS TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS questions (
    question_id SERIAL PRIMARY KEY,
    question_text TEXT NOT NULL,
    option_a VARCHAR(255) NOT NULL,
    option_b VARCHAR(255) NOT NULL,
    option_c VARCHAR(255) NOT NULL,
    option_d VARCHAR(255) NOT NULL,
    correct_answer CHAR(1) NOT NULL CHECK (correct_answer IN ('A', 'B', 'C', 'D')),
    difficulty VARCHAR(20) DEFAULT 'medium',
    category VARCHAR(50),
    explanation TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- 4. CREATE QUIZ ATTEMPTS TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS quiz_attempts (
    attempt_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id) ON DELETE CASCADE,
    score INTEGER NOT NULL,
    total_questions INTEGER NOT NULL,
    time_taken INTEGER,
    category VARCHAR(50),
    quiz_mode VARCHAR(20) DEFAULT 'standard',
    attempted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- 5. CREATE USER ANSWERS TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS user_answers (
    answer_id SERIAL PRIMARY KEY,
    attempt_id INTEGER REFERENCES quiz_attempts(attempt_id) ON DELETE CASCADE,
    question_id INTEGER REFERENCES questions(question_id) ON DELETE CASCADE,
    user_answer CHAR(1),
    is_correct BOOLEAN
);

-- =====================================================
-- 6. CREATE PASSWORD RESET LOG TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS password_reset_log (
    log_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id) ON DELETE CASCADE,
    reset_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    success BOOLEAN DEFAULT TRUE,
    reset_method VARCHAR(20) DEFAULT 'self_reset'
);

-- =====================================================
-- 7. CREATE INDEXES FOR PERFORMANCE
-- =====================================================

CREATE INDEX IF NOT EXISTS idx_users_username ON users(username);
CREATE INDEX IF NOT EXISTS idx_users_email ON users(email);
CREATE INDEX IF NOT EXISTS idx_users_account_locked ON users(account_locked) WHERE account_locked = TRUE;
CREATE INDEX IF NOT EXISTS idx_users_locked_until ON users(locked_until) WHERE locked_until IS NOT NULL;
CREATE INDEX IF NOT EXISTS idx_questions_category ON questions(category);
CREATE INDEX IF NOT EXISTS idx_questions_difficulty ON questions(difficulty);
CREATE INDEX IF NOT EXISTS idx_quiz_attempts_user ON quiz_attempts(user_id);
CREATE INDEX IF NOT EXISTS idx_quiz_attempts_category ON quiz_attempts(category);
CREATE INDEX IF NOT EXISTS idx_password_reset_log_user_id ON password_reset_log(user_id);

-- =====================================================
-- 8. UPDATE EXISTING DATA (SAFE)
-- =====================================================

-- Update all existing users to have default values for security columns
UPDATE users SET 
    failed_login_attempts = COALESCE(failed_login_attempts, 0),
    account_locked = COALESCE(account_locked, FALSE)
WHERE failed_login_attempts IS NULL OR account_locked IS NULL;

-- =====================================================
-- 9. ADD HELPFUL COMMENTS
-- =====================================================

COMMENT ON COLUMN users.failed_login_attempts IS 'Number of consecutive failed login attempts';
COMMENT ON COLUMN users.account_locked IS 'Whether account is locked due to failed login attempts';
COMMENT ON COLUMN users.locked_until IS 'Timestamp when account will be automatically unlocked';
COMMENT ON COLUMN users.last_failed_login IS 'Timestamp of last failed login attempt';
COMMENT ON TABLE password_reset_log IS 'Audit trail for all password reset attempts';

-- =====================================================
-- 10. VERIFY INSTALLATION
-- =====================================================

DO $$
DECLARE
    column_count INTEGER;
    table_count INTEGER;
BEGIN
    -- Check required columns in users table
    SELECT COUNT(*) INTO column_count
    FROM information_schema.columns
    WHERE table_name = 'users'
    AND column_name IN (
        'failed_login_attempts',
        'account_locked',
        'locked_until',
        'last_failed_login'
    );
    
    -- Check required tables
    SELECT COUNT(*) INTO table_count
    FROM information_schema.tables
    WHERE table_schema = 'public'
    AND table_name IN (
        'users',
        'questions',
        'quiz_attempts',
        'user_answers',
        'password_reset_log'
    );
    
    RAISE NOTICE '';
    RAISE NOTICE '=====================================================';
    RAISE NOTICE 'DATABASE SETUP VERIFICATION';
    RAISE NOTICE '=====================================================';
    
    IF column_count = 4 THEN
        RAISE NOTICE '✓ All security columns present in users table';
    ELSE
        RAISE WARNING '⚠ Only % of 4 security columns found in users table', column_count;
    END IF;
    
    IF table_count = 5 THEN
        RAISE NOTICE '✓ All 5 required tables exist';
    ELSE
        RAISE WARNING '⚠ Only % of 5 required tables found', table_count;
    END IF;
    
    RAISE NOTICE '';
    RAISE NOTICE 'Database setup complete!';
    RAISE NOTICE 'You can now start your Flask application.';
    RAISE NOTICE '=====================================================';
END $$;

-- =====================================================
-- 11. DISPLAY TABLE STRUCTURE
-- =====================================================

SELECT 
    column_name,
    data_type,
    column_default,
    is_nullable
FROM information_schema.columns
WHERE table_name = 'users'
ORDER BY ordinal_position;


-- =====================================================
-- QuizMaster Complete Database Setup
-- This script ensures all tables and columns exist
-- SAFE TO RUN: Uses IF NOT EXISTS - won't delete data
-- =====================================================

-- Connect to your database first
-- \c quiz_db

-- =====================================================
-- 1. CREATE USERS TABLE WITH ALL SECURITY COLUMNS
-- =====================================================

CREATE TABLE IF NOT EXISTS users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    full_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    failed_login_attempts INTEGER DEFAULT 0,
    account_locked BOOLEAN DEFAULT FALSE,
    locked_until TIMESTAMP,
    last_failed_login TIMESTAMP
);

-- =====================================================
-- 2. ADD MISSING COLUMNS TO EXISTING USERS TABLE
-- =====================================================

DO $$ 
BEGIN
    -- Add failed_login_attempts if missing
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name='users' AND column_name='failed_login_attempts'
    ) THEN
        ALTER TABLE users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
        RAISE NOTICE '✓ Added column: failed_login_attempts';
    ELSE
        RAISE NOTICE '- Column already exists: failed_login_attempts';
    END IF;
    
    -- Add account_locked if missing
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name='users' AND column_name='account_locked'
    ) THEN
        ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
        RAISE NOTICE '✓ Added column: account_locked';
    ELSE
        RAISE NOTICE '- Column already exists: account_locked';
    END IF;
    
    -- Add locked_until if missing
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name='users' AND column_name='locked_until'
    ) THEN
        ALTER TABLE users ADD COLUMN locked_until TIMESTAMP;
        RAISE NOTICE '✓ Added column: locked_until';
    ELSE
        RAISE NOTICE '- Column already exists: locked_until';
    END IF;
    
    -- Add last_failed_login if missing
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name='users' AND column_name='last_failed_login'
    ) THEN
        ALTER TABLE users ADD COLUMN last_failed_login TIMESTAMP;
        RAISE NOTICE '✓ Added column: last_failed_login';
    ELSE
        RAISE NOTICE '- Column already exists: last_failed_login';
    END IF;
END $$;

-- =====================================================
-- 3. CREATE QUESTIONS TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS questions (
    question_id SERIAL PRIMARY KEY,
    question_text TEXT NOT NULL,
    option_a VARCHAR(255) NOT NULL,
    option_b VARCHAR(255) NOT NULL,
    option_c VARCHAR(255) NOT NULL,
    option_d VARCHAR(255) NOT NULL,
    correct_answer CHAR(1) NOT NULL CHECK (correct_answer IN ('A', 'B', 'C', 'D')),
    difficulty VARCHAR(20) DEFAULT 'medium',
    category VARCHAR(50),
    explanation TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- 4. CREATE QUIZ ATTEMPTS TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS quiz_attempts (
    attempt_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id) ON DELETE CASCADE,
    score INTEGER NOT NULL,
    total_questions INTEGER NOT NULL,
    time_taken INTEGER,
    category VARCHAR(50),
    quiz_mode VARCHAR(20) DEFAULT 'standard',
    attempted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- 5. CREATE USER ANSWERS TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS user_answers (
    answer_id SERIAL PRIMARY KEY,
    attempt_id INTEGER REFERENCES quiz_attempts(attempt_id) ON DELETE CASCADE,
    question_id INTEGER REFERENCES questions(question_id) ON DELETE CASCADE,
    user_answer CHAR(1),
    is_correct BOOLEAN
);

-- =====================================================
-- 6. CREATE PASSWORD RESET LOG TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS password_reset_log (
    log_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id) ON DELETE CASCADE,
    reset_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    success BOOLEAN DEFAULT TRUE,
    reset_method VARCHAR(20) DEFAULT 'self_reset'
);

-- =====================================================
-- 7. CREATE INDEXES FOR PERFORMANCE
-- =====================================================

CREATE INDEX IF NOT EXISTS idx_users_username ON users(username);
CREATE INDEX IF NOT EXISTS idx_users_email ON users(email);
CREATE INDEX IF NOT EXISTS idx_users_account_locked ON users(account_locked) WHERE account_locked = TRUE;
CREATE INDEX IF NOT EXISTS idx_users_locked_until ON users(locked_until) WHERE locked_until IS NOT NULL;
CREATE INDEX IF NOT EXISTS idx_questions_category ON questions(category);
CREATE INDEX IF NOT EXISTS idx_questions_difficulty ON questions(difficulty);
CREATE INDEX IF NOT EXISTS idx_quiz_attempts_user ON quiz_attempts(user_id);
CREATE INDEX IF NOT EXISTS idx_quiz_attempts_category ON quiz_attempts(category);
CREATE INDEX IF NOT EXISTS idx_password_reset_log_user_id ON password_reset_log(user_id);

-- =====================================================
-- 8. UPDATE EXISTING DATA (SAFE)
-- =====================================================

-- Update all existing users to have default values for security columns
UPDATE users SET 
    failed_login_attempts = COALESCE(failed_login_attempts, 0),
    account_locked = COALESCE(account_locked, FALSE)
WHERE failed_login_attempts IS NULL OR account_locked IS NULL;

-- =====================================================
-- 9. ADD HELPFUL COMMENTS
-- =====================================================

COMMENT ON COLUMN users.failed_login_attempts IS 'Number of consecutive failed login attempts';
COMMENT ON COLUMN users.account_locked IS 'Whether account is locked due to failed login attempts';
COMMENT ON COLUMN users.locked_until IS 'Timestamp when account will be automatically unlocked';
COMMENT ON COLUMN users.last_failed_login IS 'Timestamp of last failed login attempt';
COMMENT ON TABLE password_reset_log IS 'Audit trail for all password reset attempts';

-- =====================================================
-- 10. VERIFY INSTALLATION
-- =====================================================

DO $$
DECLARE
    column_count INTEGER;
    table_count INTEGER;
BEGIN
    -- Check required columns in users table
    SELECT COUNT(*) INTO column_count
    FROM information_schema.columns
    WHERE table_name = 'users'
    AND column_name IN (
        'failed_login_attempts',
        'account_locked',
        'locked_until',
        'last_failed_login'
    );
    
    -- Check required tables
    SELECT COUNT(*) INTO table_count
    FROM information_schema.tables
    WHERE table_schema = 'public'
    AND table_name IN (
        'users',
        'questions',
        'quiz_attempts',
        'user_answers',
        'password_reset_log'
    );
    
    RAISE NOTICE '';
    RAISE NOTICE '=====================================================';
    RAISE NOTICE 'DATABASE SETUP VERIFICATION';
    RAISE NOTICE '=====================================================';
    
    IF column_count = 4 THEN
        RAISE NOTICE '✓ All security columns present in users table';
    ELSE
        RAISE WARNING '⚠ Only % of 4 security columns found in users table', column_count;
    END IF;
    
    IF table_count = 5 THEN
        RAISE NOTICE '✓ All 5 required tables exist';
    ELSE
        RAISE WARNING '⚠ Only % of 5 required tables found', table_count;
    END IF;
    
    RAISE NOTICE '';
    RAISE NOTICE 'Database setup complete!';
    RAISE NOTICE 'You can now start your Flask application.';
    RAISE NOTICE '=====================================================';
END $$;

-- =====================================================
-- 11. DISPLAY TABLE STRUCTURE
-- =====================================================

SELECT 
    column_name,
    data_type,
    column_default,
    is_nullable
FROM information_schema.columns
WHERE table_name = 'users'
ORDER BY ordinal_position;

-- Add quiz_mode column to quiz_attempts table
ALTER TABLE quiz_attempts 
ADD COLUMN IF NOT EXISTS quiz_mode VARCHAR(20) DEFAULT 'standard';

-- Add explanation column to questions table
ALTER TABLE questions 
ADD COLUMN IF NOT EXISTS explanation TEXT;

-- Update existing technical questions with explanations
UPDATE questions SET explanation = 
CASE 
    WHEN question_text LIKE '%def%Python%' THEN 'The def keyword is used to define functions in Python. It is followed by the function name and parameters.'
    WHEN question_text LIKE '%type([])%' THEN 'In Python 3, type([]) returns <class ''list''> which is the class representation of a list object.'
    WHEN question_text LIKE '%immutable%' THEN 'Tuples are immutable in Python, meaning once created, their elements cannot be changed.'
    WHEN question_text LIKE '%__init__%' THEN 'The __init__() method is a constructor in Python that initializes object attributes when an object is created.'
    -- Add more explanations as needed
    ELSE 'Review the concept and practice more examples.'
END
WHERE category IN ('Python', 'DSA', 'SQL', 'Networks', 'OOPS', 'Web', 'OS');

-- Create view for technical categories
CREATE OR REPLACE VIEW technical_categories AS
SELECT DISTINCT category 
FROM questions 
WHERE category IN ('Python', 'DSA', 'SQL', 'Networks', 'OOPS', 'Web', 'OS')
ORDER BY category;

-- Summary
SELECT 'Schema updates completed!' as status;


-- ============================================
-- QUIZMASTER DATABASE MIGRATION SCRIPT
-- This script adds necessary columns for technical quiz features
-- Run this BEFORE starting the Flask application
-- ============================================

-- Start transaction
BEGIN;

-- Add quiz_mode column to quiz_attempts table if it doesn't exist
DO $$ 
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name='quiz_attempts' AND column_name='quiz_mode'
    ) THEN
        ALTER TABLE quiz_attempts ADD COLUMN quiz_mode VARCHAR(20) DEFAULT 'standard';
        RAISE NOTICE 'Added quiz_mode column to quiz_attempts';
    ELSE
        RAISE NOTICE 'quiz_mode column already exists';
    END IF;
END $$;

-- Add explanation column to questions table if it doesn't exist
DO $$ 
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name='questions' AND column_name='explanation'
    ) THEN
        ALTER TABLE questions ADD COLUMN explanation TEXT;
        RAISE NOTICE 'Added explanation column to questions';
    ELSE
        RAISE NOTICE 'explanation column already exists';
    END IF;
END $$;

-- Update existing technical questions with explanations
UPDATE questions SET explanation = 
CASE 
    -- Python explanations
    WHEN question_text LIKE '%keyword%function%Python%' 
        THEN 'The def keyword is used to define functions in Python. It is followed by the function name and parameters.'
    WHEN question_text LIKE '%type([])%' 
        THEN 'In Python 3, type([]) returns <class ''list''> which represents a list object.'
    WHEN question_text LIKE '%immutable%' AND category = 'Python'
        THEN 'Tuples are immutable in Python, meaning their elements cannot be changed after creation.'
    WHEN question_text LIKE '%__init__%' 
        THEN 'The __init__() method is a constructor in Python that initializes object attributes when an object is created.'
    WHEN question_text LIKE '%generator%' AND category = 'Python'
        THEN 'Generators use the yield keyword to produce values lazily, saving memory compared to lists.'
    WHEN question_text LIKE '%PEP8%'
        THEN 'PEP 8 is the official Python style guide that provides coding conventions for Python code.'
    
    -- DSA explanations
    WHEN question_text LIKE '%FIFO%' 
        THEN 'FIFO (First In First Out) is the principle used by Queue data structure where first element added is first removed.'
    WHEN question_text LIKE '%LIFO%' 
        THEN 'LIFO (Last In First Out) is the principle used by Stack where last element added is first removed.'
    WHEN question_text LIKE '%Binary search%sorted%' 
        THEN 'Binary search requires a sorted array and has O(log n) time complexity by dividing search space in half each iteration.'
    WHEN question_text LIKE '%linear search%' AND category = 'DSA'
        THEN 'Linear search has O(n) time complexity as it checks each element sequentially until finding the target.'
    WHEN question_text LIKE '%BFS%' 
        THEN 'BFS (Breadth-First Search) uses a queue and explores nodes level by level, useful for finding shortest paths.'
    
    -- SQL explanations
    WHEN question_text LIKE '%SELECT%' AND category = 'SQL'
        THEN 'SELECT is the SQL command used to retrieve data from database tables.'
    WHEN question_text LIKE '%JOIN%matching%' 
        THEN 'INNER JOIN returns only rows that have matching values in both tables being joined.'
    WHEN question_text LIKE '%DELETE%TRUNCATE%' 
        THEN 'DELETE can be rolled back and logs each deletion, while TRUNCATE is faster but cannot be rolled back.'
    WHEN question_text LIKE '%normalization%' 
        THEN 'Normalization is the process of organizing data to reduce redundancy and improve data integrity.'
    WHEN question_text LIKE '%3NF%' OR question_text LIKE '%transitive%'
        THEN 'Third Normal Form (3NF) removes transitive dependencies where non-key attributes depend on other non-key attributes.'
    
    -- Networks explanations
    WHEN question_text LIKE '%TCP%' AND question_text LIKE '%connection%'
        THEN 'TCP (Transmission Control Protocol) is connection-oriented, ensuring reliable, ordered data delivery with error checking.'
    WHEN question_text LIKE '%UDP%faster%' 
        THEN 'UDP (User Datagram Protocol) is faster than TCP but connectionless with no delivery guarantee, used for streaming.'
    WHEN question_text LIKE '%OSI%layers%' 
        THEN 'The OSI model has 7 layers: Physical, Data Link, Network, Transport, Session, Presentation, and Application.'
    WHEN question_text LIKE '%three-way handshake%' 
        THEN 'TCP three-way handshake establishes connection: SYN, SYN-ACK, ACK. Ensures both sides are ready to communicate.'
    
    -- OS explanations
    WHEN question_text LIKE '%operating system%' AND category = 'OS'
        THEN 'An operating system manages hardware resources and provides services for application software.'
    WHEN question_text LIKE '%process%execution%' 
        THEN 'A process is a program in execution, consisting of program code, data, and resources.'
    WHEN question_text LIKE '%thread%lightweight%' 
        THEN 'Threads are lightweight processes that share the same memory space, enabling efficient multitasking.'
    WHEN question_text LIKE '%deadlock%' 
        THEN 'Deadlock occurs when processes wait for each other in a circular chain, preventing any from proceeding.'
    WHEN question_text LIKE '%SJF%waiting%' 
        THEN 'Shortest Job First (SJF) minimizes average waiting time by scheduling processes with shortest burst time first.'
    
    -- OOPS explanations
    WHEN question_text LIKE '%OOP%' AND question_text LIKE '%stand%'
        THEN 'OOP stands for Object-Oriented Programming, a paradigm based on objects containing data and methods.'
    WHEN question_text LIKE '%encapsulation%' 
        THEN 'Encapsulation binds data and methods together while hiding internal implementation details from outside access.'
    WHEN question_text LIKE '%inheritance%' AND category = 'OOPS'
        THEN 'Inheritance allows a class to acquire properties and methods from another class, promoting code reuse.'
    WHEN question_text LIKE '%polymorphism%' 
        THEN 'Polymorphism allows objects of different types to be treated uniformly through a common interface.'
    WHEN question_text LIKE '%abstraction%' 
        THEN 'Abstraction hides complex implementation details and shows only essential features to the user.'
    
    -- Web explanations
    WHEN question_text LIKE '%HTTP%stand%' 
        THEN 'HTTP (HyperText Transfer Protocol) is the foundation protocol for data communication on the World Wide Web.'
    WHEN question_text LIKE '%GET%method%' 
        THEN 'GET is an HTTP method used to retrieve data from a server without modifying it.'
    WHEN question_text LIKE '%POST%method%' 
        THEN 'POST is an HTTP method used to send data to a server, typically to create or update resources.'
    WHEN question_text LIKE '%200%status%' 
        THEN 'HTTP status code 200 means OK - the request was successful.'
    WHEN question_text LIKE '%REST%' 
        THEN 'REST (Representational State Transfer) is an architectural style for designing networked applications using stateless HTTP.'
    
    -- Default explanation for questions without specific ones
    ELSE 
        CASE 
            WHEN category = 'Python' THEN 'Review Python syntax and concepts. Practice with code examples.'
            WHEN category = 'DSA' THEN 'Study the algorithm/data structure complexity and use cases. Practice implementation.'
            WHEN category = 'SQL' THEN 'Review SQL syntax and practice with sample databases. Understand query optimization.'
            WHEN category = 'Networks' THEN 'Study network protocols, layers, and data transmission concepts.'
            WHEN category = 'OS' THEN 'Review operating system concepts like process management, memory management, and scheduling.'
            WHEN category = 'OOPS' THEN 'Study object-oriented principles and practice with class design examples.'
            WHEN category = 'Web' THEN 'Review HTTP methods, status codes, and RESTful API principles.'
            ELSE 'Review the concept thoroughly and practice related problems.'
        END
END
WHERE explanation IS NULL OR explanation = ''
  AND category IN ('Python', 'DSA', 'SQL', 'Networks', 'OOPS', 'Web', 'OS');

-- Create or replace view for technical categories
DROP VIEW IF EXISTS technical_categories CASCADE;

CREATE VIEW technical_categories AS
SELECT 
    category,
    COUNT(*) as total_questions,
    COUNT(CASE WHEN difficulty = 'easy' THEN 1 END) as easy_count,
    COUNT(CASE WHEN difficulty = 'medium' THEN 1 END) as medium_count,
    COUNT(CASE WHEN difficulty = 'hard' THEN 1 END) as hard_count
FROM questions 
WHERE category IN ('Python', 'DSA', 'SQL', 'Networks', 'OOPS', 'Web', 'OS')
GROUP BY category
ORDER BY category;

-- Commit transaction
COMMIT;

-- Verification queries
SELECT '✓ Migration completed successfully!' as status;

-- Display updated schema
SELECT 
    'quiz_attempts columns:' as info;
SELECT 
    column_name, 
    data_type, 
    is_nullable,
    column_default
FROM information_schema.columns 
WHERE table_name = 'quiz_attempts' 
ORDER BY ordinal_position;

SELECT 
    'questions columns:' as info;
SELECT 
    column_name, 
    data_type, 
    is_nullable
FROM information_schema.columns 
WHERE table_name = 'questions' 
ORDER BY ordinal_position;

-- Display technical questions summary
SELECT 
    'Technical questions summary:' as info;
SELECT 
    category,
    COUNT(*) as total_questions,
    COUNT(CASE WHEN explanation IS NOT NULL AND explanation != '' THEN 1 END) as with_explanations
FROM questions
WHERE category IN ('Python', 'DSA', 'SQL', 'Networks', 'OOPS', 'Web', 'OS')
GROUP BY category
ORDER BY category;


-- Add quiz_mode column to quiz_attempts table
ALTER TABLE quiz_attempts 
ADD COLUMN IF NOT EXISTS quiz_mode VARCHAR(20) DEFAULT 'standard';

-- Add explanation column to questions table
ALTER TABLE questions 
ADD COLUMN IF NOT EXISTS explanation TEXT;

-- Update existing technical questions with explanations
UPDATE questions SET explanation = 
CASE 
    WHEN question_text LIKE '%def%Python%' THEN 'The def keyword is used to define functions in Python. It is followed by the function name and parameters.'
    WHEN question_text LIKE '%type([])%' THEN 'In Python 3, type([]) returns <class ''list''> which is the class representation of a list object.'
    WHEN question_text LIKE '%immutable%' THEN 'Tuples are immutable in Python, meaning once created, their elements cannot be changed.'
    WHEN question_text LIKE '%__init__%' THEN 'The __init__() method is a constructor in Python that initializes object attributes when an object is created.'
    -- Add more explanations as needed
    ELSE 'Review the concept and practice more examples.'
END
WHERE category IN ('Python', 'DSA', 'SQL', 'Networks', 'OOPS', 'Web', 'OS');

-- Create view for technical categories
CREATE OR REPLACE VIEW technical_categories AS
SELECT DISTINCT category 
FROM questions 
WHERE category IN ('Python', 'DSA', 'SQL', 'Networks', 'OOPS', 'Web', 'OS')
ORDER BY category;

-- Summary
SELECT 'Schema updates completed!' as status;



INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, category) VALUES

-- EASY (Q1–Q15)
('Q1. Which keyword is used to define a function in Python?', 'func', 'def', 'function', 'define', 'B', 'easy', 'Python'),
('Q2. What is the output of type([])?', 'list', '<class list>', '<class ''list''>', '[]', 'C', 'easy', 'Python'),
('Q3. Which data type is immutable?', 'List', 'Set', 'Dict', 'Tuple', 'D', 'easy', 'Python'),
('Q4. What does __init__() do?', 'Delete object', 'Initialize object', 'Stop execution', 'Create module', 'B', 'easy', 'Python'),
('Q5. Which keyword is used for generators?', 'return', 'yield', 'gen', 'lambda', 'B', 'easy', 'Python'),
('Q6. What is the output of bool(0)?', 'True', 'False', '0', 'Error', 'B', 'easy', 'Python'),
('Q7. Which operator is used for exponentiation?', '*', '^', '**', '//', 'C', 'easy', 'Python'),
('Q8. Which function returns length?', 'count()', 'size()', 'len()', 'length()', 'C', 'easy', 'Python'),
('Q9. What is PEP8?', 'Compiler', 'Interpreter', 'Style guide', 'Library', 'C', 'easy', 'Python'),
('Q10. Which module handles regex?', 'regex', 're', 'match', 'pyre', 'B', 'easy', 'Python'),
('Q11. Which is a valid variable name?', '1var', '_var', 'var-1', 'var one', 'B', 'easy', 'Python'),
('Q12. Which keyword exits a loop?', 'stop', 'exit', 'break', 'end', 'C', 'easy', 'Python'),
('Q13. What does input() return?', 'int', 'float', 'string', 'boolean', 'C', 'easy', 'Python'),
('Q14. Which symbol is used for comments?', '//', '#', '/*', '--', 'B', 'easy', 'Python'),
('Q15. What is the output of print(2+3*2)?', '10', '7', '12', 'Error', 'B', 'easy', 'Python'),

-- MEDIUM (Q16–Q35)
('Q16. What is list comprehension?', 'Loop', 'Compact list creation', 'Sorting method', 'Function', 'B', 'medium', 'Python'),
('Q17. What is slicing?', 'Sorting list', 'Extracting part of sequence', 'Looping', 'Indexing only', 'B', 'medium', 'Python'),
('Q18. Which is mutable?', 'tuple', 'string', 'list', 'int', 'C', 'medium', 'Python'),
('Q19. What does global keyword do?', 'Creates variable', 'Deletes variable', 'Access global variable', 'Locks variable', 'C', 'medium', 'Python'),
('Q20. What is lambda?', 'Loop', 'Anonymous function', 'Class', 'Decorator', 'B', 'medium', 'Python'),
('Q21. Which statement handles exceptions?', 'try-except', 'catch', 'throw', 'error', 'A', 'medium', 'Python'),
('Q22. What is shallow copy?', 'Copy values', 'Copy reference', 'Deep copy', 'No copy', 'B', 'medium', 'Python'),
('Q23. What does *args represent?', 'Dictionary', 'Multiple arguments', 'Single argument', 'Keyword only', 'B', 'medium', 'Python'),
('Q24. What does **kwargs represent?', 'Tuple', 'List', 'Dictionary', 'Set', 'C', 'medium', 'Python'),
('Q25. Which library is used for arrays?', 'pandas', 'numpy', 'math', 'arraylib', 'B', 'medium', 'Python'),
('Q26. Which keyword creates class?', 'struct', 'define', 'class', 'object', 'C', 'medium', 'Python'),
('Q27. What is None?', '0', 'False', 'Null value', 'Empty string', 'C', 'medium', 'Python'),
('Q28. Which converts string to int?', 'str()', 'int()', 'float()', 'eval()', 'B', 'medium', 'Python'),
('Q29. What is default file mode?', 'read', 'write', 'append', 'binary', 'A', 'medium', 'Python'),
('Q30. Which loop is best when iterations unknown?', 'for', 'while', 'do-while', 'foreach', 'B', 'medium', 'Python'),
('Q31. Which collection has unique values?', 'list', 'tuple', 'set', 'dict', 'C', 'medium', 'Python'),
('Q32. What is dict key property?', 'Duplicate allowed', 'Immutable', 'Mutable', 'Ordered only', 'B', 'medium', 'Python'),
('Q33. What does pass do?', 'Skip iteration', 'Exit loop', 'Do nothing', 'Raise error', 'C', 'medium', 'Python'),
('Q34. Which function sorts list?', 'sort()', 'sorted()', 'both A & B', 'order()', 'C', 'medium', 'Python'),
('Q35. What is __name__ == \"__main__\"?', 'Loop', 'Entry check', 'Decorator', 'Import rule', 'B', 'medium', 'Python'),

-- HARD (Q36–Q50)
('Q36. What is GIL?', 'Garbage collector', 'Global Interpreter Lock', 'Global Index List', 'None', 'B', 'hard', 'Python'),
('Q37. What is MRO?', 'Memory order', 'Method Resolution Order', 'Module Run Order', 'None', 'B', 'hard', 'Python'),
('Q38. What is decorator?', 'Design pattern', 'Function wrapper', 'Class', 'Module', 'B', 'hard', 'Python'),
('Q39. What is deep copy?', 'Reference copy', 'Value copy', 'Shallow copy', 'None', 'B', 'hard', 'Python'),
('Q40. What is monkey patching?', 'Runtime modification', 'Debugging', 'Testing', 'Compilation', 'A', 'hard', 'Python'),
('Q41. Which supports multiple inheritance?', 'Java', 'C', 'Python', 'HTML', 'C', 'hard', 'Python'),
('Q42. Which module supports threading?', 'process', 'threading', 'async', 'thread', 'B', 'hard', 'Python'),
('Q43. What is async/await?', 'Multithreading', 'Asynchronous programming', 'Loop', 'Generator', 'B', 'hard', 'Python'),
('Q44. Which is thread-safe?', 'List', 'Set', 'Dict', 'Queue', 'D', 'hard', 'Python'),
('Q45. What is pickle used for?', 'Encryption', 'Serialization', 'Compression', 'Hashing', 'B', 'hard', 'Python'),
('Q46. What is context manager?', 'Loop', 'Resource handler', 'Decorator', 'Exception', 'B', 'hard', 'Python'),
('Q47. Which keyword creates iterator?', 'iter', 'next', '__iter__', 'yield', 'D', 'hard', 'Python'),
('Q48. What is __slots__?', 'Memory optimization', 'Loop control', 'Decorator', 'Compiler flag', 'A', 'hard', 'Python'),
('Q49. Which improves performance?', 'Recursion', 'Memoization', 'Iteration', 'None', 'B', 'hard', 'Python'),
('Q50. What is garbage collection?', 'Manual memory free', 'Automatic memory management', 'Memory leak', 'None', 'B', 'hard', 'Python');
INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, category) VALUES

-- EASY (Q1–Q15)
('Q1. Which data structure follows FIFO?', 'Stack', 'Queue', 'Tree', 'Graph', 'B', 'easy', 'DSA'),
('Q2. Which data structure follows LIFO?', 'Queue', 'Stack', 'Array', 'Tree', 'B', 'easy', 'DSA'),
('Q3. Binary search works on?', 'Any array', 'Sorted array', 'Linked list', 'Tree', 'B', 'easy', 'DSA'),
('Q4. Time complexity of linear search?', 'O(log n)', 'O(n)', 'O(1)', 'O(n log n)', 'B', 'easy', 'DSA'),
('Q5. Which DS uses nodes and pointers?', 'Array', 'Stack', 'Linked List', 'Queue', 'C', 'easy', 'DSA'),
('Q6. Which DS is used for recursion?', 'Queue', 'Stack', 'Array', 'Tree', 'B', 'easy', 'DSA'),
('Q7. Which DS allows duplicate values?', 'Set', 'Array', 'Map', 'None', 'B', 'easy', 'DSA'),
('Q8. Which traversal is DFS?', 'Queue based', 'Stack based', 'Level order', 'None', 'B', 'easy', 'DSA'),
('Q9. Which sorting is comparison based?', 'Radix', 'Counting', 'Quick sort', 'Bucket', 'C', 'easy', 'DSA'),
('Q10. Which data structure is linear?', 'Tree', 'Graph', 'Array', 'Heap', 'C', 'easy', 'DSA'),
('Q11. Which DS stores key-value pairs?', 'List', 'Stack', 'Hash table', 'Queue', 'C', 'easy', 'DSA'),
('Q12. Which traversal uses queue?', 'DFS', 'BFS', 'Inorder', 'Preorder', 'B', 'easy', 'DSA'),
('Q13. Which DS supports dynamic size?', 'Array', 'Linked List', 'Matrix', 'Tuple', 'B', 'easy', 'DSA'),
('Q14. Which operation removes top element?', 'push', 'insert', 'pop', 'enqueue', 'C', 'easy', 'DSA'),
('Q15. Which DS is best for undo operation?', 'Queue', 'Stack', 'Tree', 'Array', 'B', 'easy', 'DSA'),

-- MEDIUM (Q16–Q35)
('Q16. Worst case time of quick sort?', 'O(n log n)', 'O(n)', 'O(n²)', 'O(log n)', 'C', 'medium', 'DSA'),
('Q17. Average case of binary search?', 'O(n)', 'O(log n)', 'O(1)', 'O(n log n)', 'B', 'medium', 'DSA'),
('Q18. Which DS is used in BFS?', 'Stack', 'Queue', 'Set', 'Array', 'B', 'medium', 'DSA'),
('Q19. Which sorting algorithm is stable?', 'Quick', 'Heap', 'Merge', 'Selection', 'C', 'medium', 'DSA'),
('Q20. Which DS is best for priority scheduling?', 'Stack', 'Queue', 'Heap', 'Array', 'C', 'medium', 'DSA'),
('Q21. Height of balanced binary tree?', 'O(n)', 'O(log n)', 'O(1)', 'O(n²)', 'B', 'medium', 'DSA'),
('Q22. Which traversal gives sorted order in BST?', 'Preorder', 'Postorder', 'Inorder', 'Level order', 'C', 'medium', 'DSA'),
('Q23. Which collision resolution uses linked list?', 'Linear probing', 'Chaining', 'Quadratic probing', 'Double hashing', 'B', 'medium', 'DSA'),
('Q24. Which DS is non-linear?', 'Array', 'Stack', 'Graph', 'Queue', 'C', 'medium', 'DSA'),
('Q25. Which algorithm uses divide & conquer?', 'Bubble sort', 'Insertion sort', 'Merge sort', 'Selection sort', 'C', 'medium', 'DSA'),
('Q26. Which DS is used in expression evaluation?', 'Queue', 'Stack', 'Tree', 'Graph', 'B', 'medium', 'DSA'),
('Q27. Which traversal uses recursion naturally?', 'BFS', 'DFS', 'Level order', 'Heap', 'B', 'medium', 'DSA'),
('Q28. Which DS is best for LRU cache?', 'Stack', 'Queue', 'Hash + DLL', 'Tree', 'C', 'medium', 'DSA'),
('Q29. Which algorithm is greedy?', 'Merge sort', 'Quick sort', 'Dijkstra', 'DFS', 'C', 'medium', 'DSA'),
('Q30. Which DS allows fast search?', 'Array', 'Linked List', 'Hash table', 'Stack', 'C', 'medium', 'DSA'),
('Q31. Which sorting algorithm has best worst case?', 'Quick', 'Merge', 'Bubble', 'Selection', 'B', 'medium', 'DSA'),
('Q32. Which DS is used in compiler parsing?', 'Queue', 'Stack', 'Graph', 'Heap', 'B', 'medium', 'DSA'),
('Q33. Which tree is height balanced?', 'BST', 'AVL', 'Heap', 'Trie', 'B', 'medium', 'DSA'),
('Q34. Which DS supports FIFO + priority?', 'Stack', 'Queue', 'Priority Queue', 'Deque', 'C', 'medium', 'DSA'),
('Q35. Which graph traversal finds shortest path (unweighted)?', 'DFS', 'BFS', 'Dijkstra', 'Prim', 'B', 'medium', 'DSA'),

-- HARD (Q36–Q50)
('Q36. AVL tree balance factor values?', '0,1', '-1,0,1', '1,2', 'Any', 'B', 'hard', 'DSA'),
('Q37. Time complexity of heap sort?', 'O(n)', 'O(n log n)', 'O(log n)', 'O(n²)', 'B', 'hard', 'DSA'),
('Q38. Red-black tree height complexity?', 'O(n)', 'O(log n)', 'O(1)', 'O(n²)', 'B', 'hard', 'DSA'),
('Q39. Which algorithm finds MST?', 'Dijkstra', 'Kruskal', 'DFS', 'Binary search', 'B', 'hard', 'DSA'),
('Q40. Which DS is used in topological sorting?', 'Queue', 'Stack', 'Graph', 'Tree', 'C', 'hard', 'DSA'),
('Q41. Which algorithm detects cycle in graph?', 'DFS', 'BFS', 'Binary search', 'Merge sort', 'A', 'hard', 'DSA'),
('Q42. Which DS is best for adjacency list?', 'Matrix', 'Array', 'Linked List', 'Stack', 'C', 'hard', 'DSA'),
('Q43. Which algorithm uses backtracking?', 'Binary search', 'N-Queens', 'Merge sort', 'Heap sort', 'B', 'hard', 'DSA'),
('Q44. Which DS is used in union-find?', 'Stack', 'Queue', 'Disjoint set', 'Graph', 'C', 'hard', 'DSA'),
('Q45. Which traversal is used in heap?', 'Inorder', 'Preorder', 'Level order', 'Postorder', 'C', 'hard', 'DSA'),
('Q46. Which DS supports amortized O(1) insert?', 'ArrayList', 'Linked List', 'Stack', 'Queue', 'A', 'hard', 'DSA'),
('Q47. Which algorithm solves shortest path with negative weights?', 'Dijkstra', 'Bellman-Ford', 'Prim', 'Kruskal', 'B', 'hard', 'DSA'),
('Q48. Which DS is used in tries?', 'Array', 'Linked nodes', 'Stack', 'Heap', 'B', 'hard', 'DSA'),
('Q49. Which problem uses sliding window?', 'Binary search', 'Max subarray', 'Sorting', 'Traversal', 'B', 'hard', 'DSA'),
('Q50. Which DS is best for interval scheduling?', 'Queue', 'Heap', 'Stack', 'Array', 'B', 'hard', 'DSA');
INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, category) VALUES

-- EASY (Q1–Q15)
('Q1. What does SQL stand for?', 'Structured Query Language', 'Simple Query Language', 'System Query Language', 'Sequential Query Language', 'A', 'easy', 'SQL'),
('Q2. Which command retrieves data?', 'GET', 'FETCH', 'SELECT', 'READ', 'C', 'easy', 'SQL'),
('Q3. Which command removes a table?', 'DELETE', 'DROP', 'REMOVE', 'TRUNCATE', 'B', 'easy', 'SQL'),
('Q4. Which clause filters rows?', 'WHERE', 'GROUP BY', 'ORDER BY', 'HAVING', 'A', 'easy', 'SQL'),
('Q5. Which SQL keyword sorts result?', 'SORT', 'ORDER BY', 'GROUP BY', 'FILTER', 'B', 'easy', 'SQL'),
('Q6. Which function counts rows?', 'SUM()', 'TOTAL()', 'COUNT()', 'NUM()', 'C', 'easy', 'SQL'),
('Q7. Which operator checks equality?', '=', '==', '!=', '<>', 'A', 'easy', 'SQL'),
('Q8. Which constraint ensures uniqueness?', 'PRIMARY KEY', 'FOREIGN KEY', 'CHECK', 'DEFAULT', 'A', 'easy', 'SQL'),
('Q9. Which command adds data?', 'INSERT', 'ADD', 'PUT', 'UPDATE', 'A', 'easy', 'SQL'),
('Q10. Which clause groups rows?', 'WHERE', 'GROUP BY', 'ORDER BY', 'JOIN', 'B', 'easy', 'SQL'),
('Q11. Which SQL keyword updates rows?', 'MODIFY', 'CHANGE', 'UPDATE', 'SET', 'C', 'easy', 'SQL'),
('Q12. Which symbol represents wildcard?', '*', '%', '#', '_', 'B', 'easy', 'SQL'),
('Q13. Which command deletes rows?', 'DROP', 'TRUNCATE', 'DELETE', 'REMOVE', 'C', 'easy', 'SQL'),
('Q14. Which keyword limits result rows?', 'LIMIT', 'TOP', 'ROWNUM', 'FETCH', 'A', 'easy', 'SQL'),
('Q15. Which DB uses tables?', 'NoSQL', 'File system', 'Relational DB', 'Graph DB', 'C', 'easy', 'SQL'),

-- MEDIUM (Q16–Q35)
('Q16. Difference between DELETE and TRUNCATE?', 'Speed', 'Rollback support', 'Logging', 'All', 'D', 'medium', 'SQL'),
('Q17. Which join returns matching rows?', 'LEFT', 'RIGHT', 'INNER', 'FULL', 'C', 'medium', 'SQL'),
('Q18. Which join returns all left rows?', 'LEFT JOIN', 'RIGHT JOIN', 'INNER JOIN', 'CROSS JOIN', 'A', 'medium', 'SQL'),
('Q19. Which constraint enforces relation?', 'PRIMARY KEY', 'FOREIGN KEY', 'UNIQUE', 'NOT NULL', 'B', 'medium', 'SQL'),
('Q20. What is normalization?', 'Reduce redundancy', 'Increase speed', 'Duplicate data', 'Denormalize tables', 'A', 'medium', 'SQL'),
('Q21. Which normal form removes transitive dependency?', '1NF', '2NF', '3NF', 'BCNF', 'C', 'medium', 'SQL'),
('Q22. Which clause filters groups?', 'WHERE', 'HAVING', 'GROUP BY', 'ORDER BY', 'B', 'medium', 'SQL'),
('Q23. Which index improves read speed?', 'Clustered', 'Non-clustered', 'Both', 'None', 'C', 'medium', 'SQL'),
('Q24. Which SQL statement creates view?', 'MAKE VIEW', 'CREATE VIEW', 'ADD VIEW', 'NEW VIEW', 'B', 'medium', 'SQL'),
('Q25. What is ACID?', 'Transaction properties', 'Index type', 'Join method', 'Constraint', 'A', 'medium', 'SQL'),
('Q26. Which isolation level prevents dirty reads?', 'READ UNCOMMITTED', 'READ COMMITTED', 'REPEATABLE READ', 'SERIALIZABLE', 'B', 'medium', 'SQL'),
('Q27. Which function replaces NULL?', 'ISNULL()', 'COALESCE()', 'NVL()', 'All', 'D', 'medium', 'SQL'),
('Q28. Which command changes table structure?', 'ALTER', 'MODIFY', 'CHANGE', 'UPDATE', 'A', 'medium', 'SQL'),
('Q29. What is a view?', 'Virtual table', 'Physical table', 'Index', 'Trigger', 'A', 'medium', 'SQL'),
('Q30. Which SQL supports transactions?', 'DDL', 'DML', 'DCL', 'TCL', 'D', 'medium', 'SQL'),
('Q31. Which keyword prevents duplicates?', 'UNIQUE', 'DISTINCT', 'PRIMARY', 'FILTER', 'B', 'medium', 'SQL'),
('Q32. Which join produces Cartesian product?', 'INNER', 'LEFT', 'RIGHT', 'CROSS', 'D', 'medium', 'SQL'),
('Q33. Which command grants permission?', 'ALLOW', 'PERMIT', 'GRANT', 'ACCESS', 'C', 'medium', 'SQL'),
('Q34. Which keyword removes permission?', 'DENY', 'REVOKE', 'REMOVE', 'DROP', 'B', 'medium', 'SQL'),
('Q35. Which clause sorts groups?', 'WHERE', 'HAVING', 'GROUP BY', 'ORDER BY', 'D', 'medium', 'SQL'),

-- HARD (Q36–Q50)
('Q36. What is deadlock?', 'Infinite loop', 'Transaction waiting cycle', 'Crash', 'Timeout', 'B', 'hard', 'SQL'),
('Q37. Which index stores actual data order?', 'Non-clustered', 'Hash', 'Clustered', 'Bitmap', 'C', 'hard', 'SQL'),
('Q38. Which join is fastest generally?', 'LEFT', 'RIGHT', 'INNER', 'FULL', 'C', 'hard', 'SQL'),
('Q39. What is sharding?', 'Vertical split', 'Horizontal partition', 'Indexing', 'Replication', 'B', 'hard', 'SQL'),
('Q40. Which prevents phantom reads?', 'READ COMMITTED', 'REPEATABLE READ', 'SERIALIZABLE', 'NONE', 'C', 'hard', 'SQL'),
('Q41. Which improves write performance?', 'Indexing', 'Denormalization', 'Normalization', 'View', 'B', 'hard', 'SQL'),
('Q42. What is materialized view?', 'Cached view', 'Temporary table', 'Index', 'Trigger', 'A', 'hard', 'SQL'),
('Q43. Which key uniquely identifies row?', 'Candidate key', 'Foreign key', 'Composite key', 'Super key', 'A', 'hard', 'SQL'),
('Q44. Which command commits transaction?', 'SAVE', 'COMMIT', 'END', 'APPLY', 'B', 'hard', 'SQL'),
('Q45. Which command rolls back changes?', 'RESET', 'UNDO', 'ROLLBACK', 'REVERT', 'C', 'hard', 'SQL'),
('Q46. Which function ranks rows?', 'COUNT()', 'ROWNUM()', 'RANK()', 'INDEX()', 'C', 'hard', 'SQL'),
('Q47. What is window function?', 'Aggregate per row', 'Group function', 'Join function', 'Trigger', 'A', 'hard', 'SQL'),
('Q48. Which index is good for low-cardinality?', 'B-tree', 'Hash', 'Bitmap', 'Clustered', 'C', 'hard', 'SQL'),
('Q49. Which improves query plan reuse?', 'Stored procedure', 'View', 'Index', 'Trigger', 'A', 'hard', 'SQL'),
('Q50. What is replication?', 'Data backup', 'Data copy across servers', 'Indexing', 'Partitioning', 'B', 'hard', 'SQL');
INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, category) VALUES

-- EASY (Q1–Q15)
('Q1. What is an operating system?', 'Hardware', 'Software', 'Firmware', 'Compiler', 'B', 'easy', 'OS'),
('Q2. Which OS manages hardware resources?', 'Application', 'Compiler', 'Operating System', 'BIOS', 'C', 'easy', 'OS'),
('Q3. What is a process?', 'Program in execution', 'Program file', 'Thread', 'CPU', 'A', 'easy', 'OS'),
('Q4. What is a thread?', 'Lightweight process', 'Heavy process', 'Program file', 'CPU core', 'A', 'easy', 'OS'),
('Q5. Which component schedules processes?', 'Memory manager', 'File system', 'CPU scheduler', 'Loader', 'C', 'easy', 'OS'),
('Q6. Which scheduling is non-preemptive?', 'Round Robin', 'FCFS', 'Priority', 'SJF preemptive', 'B', 'easy', 'OS'),
('Q7. Which OS is open source?', 'Windows', 'Linux', 'macOS', 'DOS', 'B', 'easy', 'OS'),
('Q8. What is kernel?', 'User program', 'Hardware', 'Core of OS', 'Application', 'C', 'easy', 'OS'),
('Q9. Which memory is volatile?', 'ROM', 'SSD', 'RAM', 'HDD', 'C', 'easy', 'OS'),
('Q10. What is context switch?', 'Process termination', 'Switch CPU between processes', 'Memory allocation', 'I/O operation', 'B', 'easy', 'OS'),
('Q11. Which system call creates process?', 'fork()', 'exec()', 'wait()', 'exit()', 'A', 'easy', 'OS'),
('Q12. Which OS supports multitasking?', 'Batch OS', 'Single-user OS', 'Modern OS', 'None', 'C', 'easy', 'OS'),
('Q13. What is deadlock?', 'Infinite loop', 'Processes waiting forever', 'Starvation', 'Crash', 'B', 'easy', 'OS'),
('Q14. Which is NOT OS?', 'Linux', 'Windows', 'Oracle', 'macOS', 'C', 'easy', 'OS'),
('Q15. Which device is I/O device?', 'CPU', 'RAM', 'Keyboard', 'Cache', 'C', 'easy', 'OS'),

-- MEDIUM (Q16–Q35)
('Q16. Which scheduling gives minimum avg waiting time?', 'FCFS', 'SJF', 'Round Robin', 'Priority', 'B', 'medium', 'OS'),
('Q17. Which algorithm is preemptive?', 'FCFS', 'SJF non-preemptive', 'Round Robin', 'FIFO', 'C', 'medium', 'OS'),
('Q18. What is starvation?', 'Deadlock', 'Indefinite waiting', 'Crash', 'Overflow', 'B', 'medium', 'OS'),
('Q19. Which prevents starvation?', 'Aging', 'Deadlock', 'Paging', 'Segmentation', 'A', 'medium', 'OS'),
('Q20. What is virtual memory?', 'Cache', 'Secondary memory', 'Logical memory using disk', 'RAM', 'C', 'medium', 'OS'),
('Q21. Which memory management uses pages?', 'Segmentation', 'Paging', 'Swapping', 'Fragmentation', 'B', 'medium', 'OS'),
('Q22. Which fragmentation is external?', 'Paging', 'Segmentation', 'Cache', 'Virtual memory', 'B', 'medium', 'OS'),
('Q23. Which is internal fragmentation?', 'Paging', 'Segmentation', 'Disk', 'Swap', 'A', 'medium', 'OS'),
('Q24. Which page replacement is optimal?', 'FIFO', 'LRU', 'Optimal', 'Clock', 'C', 'medium', 'OS'),
('Q25. Which algorithm may cause Belady’s anomaly?', 'FIFO', 'LRU', 'Optimal', 'Clock', 'A', 'medium', 'OS'),
('Q26. What is thrashing?', 'High CPU usage', 'Excessive paging', 'Deadlock', 'Crash', 'B', 'medium', 'OS'),
('Q27. Which system call replaces process image?', 'fork()', 'exec()', 'wait()', 'exit()', 'B', 'medium', 'OS'),
('Q28. What is semaphore?', 'Variable for sync', 'Process', 'Thread', 'Memory', 'A', 'medium', 'OS'),
('Q29. Which semaphore type allows multiple access?', 'Binary', 'Counting', 'Mutex', 'Spinlock', 'B', 'medium', 'OS'),
('Q30. Which prevents race condition?', 'Deadlock', 'Critical section', 'Thrashing', 'Paging', 'B', 'medium', 'OS'),
('Q31. What is critical section?', 'Memory area', 'Code accessing shared data', 'Process state', 'Thread type', 'B', 'medium', 'OS'),
('Q32. Which IPC uses message passing?', 'Shared memory', 'Semaphore', 'Message queue', 'Mutex', 'C', 'medium', 'OS'),
('Q33. Which OS structure has layers?', 'Monolithic', 'Microkernel', 'Layered', 'Hybrid', 'C', 'medium', 'OS'),
('Q34. Which OS uses minimal kernel?', 'Monolithic', 'Microkernel', 'Batch', 'Time-sharing', 'B', 'medium', 'OS'),
('Q35. Which scheduling uses time quantum?', 'FCFS', 'Priority', 'Round Robin', 'SJF', 'C', 'medium', 'OS'),

-- HARD (Q36–Q50)
('Q36. Necessary condition for deadlock?', 'Mutual exclusion', 'Hold and wait', 'No preemption', 'All of these', 'D', 'hard', 'OS'),
('Q37. Which avoids deadlock?', 'Banker’s algorithm', 'FIFO', 'Round Robin', 'Paging', 'A', 'hard', 'OS'),
('Q38. Which algorithm detects deadlock?', 'Banker’s', 'Wait-die', 'Wound-wait', 'Resource allocation graph', 'D', 'hard', 'OS'),
('Q39. Which is safe state?', 'Deadlock free', 'Deadlock', 'Starvation', 'Thrashing', 'A', 'hard', 'OS'),
('Q40. What is copy-on-write?', 'Shared memory optimization', 'Paging', 'Segmentation', 'Swapping', 'A', 'hard', 'OS'),
('Q41. Which scheduling is used in real-time OS?', 'FCFS', 'Round Robin', 'Priority', 'Lottery', 'C', 'hard', 'OS'),
('Q42. Which prevents priority inversion?', 'Aging', 'Priority inheritance', 'Paging', 'Mutex', 'B', 'hard', 'OS'),
('Q43. Which file allocation uses linked list?', 'Contiguous', 'Indexed', 'Linked', 'Tree', 'C', 'hard', 'OS'),
('Q44. Which allocation avoids external fragmentation?', 'Contiguous', 'Linked', 'Indexed', 'Paging', 'D', 'hard', 'OS'),
('Q45. Which disk scheduling minimizes seek time?', 'FCFS', 'SSTF', 'SCAN', 'C-SCAN', 'B', 'hard', 'OS'),
('Q46. Which disk algorithm moves both directions?', 'SCAN', 'C-SCAN', 'LOOK', 'FCFS', 'A', 'hard', 'OS'),
('Q47. What is inode?', 'File name', 'File metadata', 'Disk block', 'Process', 'B', 'hard', 'OS'),
('Q48. Which OS supports SMP?', 'Single-core OS', 'Distributed OS', 'Multiprocessor OS', 'Batch OS', 'C', 'hard', 'OS'),
('Q49. Which scheduling minimizes response time?', 'FCFS', 'SJF', 'Round Robin', 'Priority', 'B', 'hard', 'OS'),
('Q50. Which concept allows multiple threads in process?', 'Multitasking', 'Multithreading', 'Multiprogramming', 'Multiprocessing', 'B', 'hard', 'OS');

INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, category) VALUES

-- EASY (Q1–Q15)
('Q1. What does LAN stand for?', 'Large Area Network', 'Local Area Network', 'Logical Area Network', 'Long Area Network', 'B', 'easy', 'Networks'),
('Q2. Which device forwards packets?', 'Hub', 'Switch', 'Router', 'Repeater', 'C', 'easy', 'Networks'),
('Q3. Which layer is responsible for routing?', 'Data Link', 'Network', 'Transport', 'Session', 'B', 'easy', 'Networks'),
('Q4. What is IP?', 'Internet Protocol', 'Internal Process', 'Interface Program', 'Internet Packet', 'A', 'easy', 'Networks'),
('Q5. Which protocol is connection-oriented?', 'UDP', 'IP', 'TCP', 'HTTP', 'C', 'easy', 'Networks'),
('Q6. Which protocol is faster?', 'TCP', 'UDP', 'HTTP', 'FTP', 'B', 'easy', 'Networks'),
('Q7. What is bandwidth?', 'Speed of CPU', 'Data transfer rate', 'Delay', 'Packet size', 'B', 'easy', 'Networks'),
('Q8. Which device works at Layer 2?', 'Router', 'Switch', 'Gateway', 'Firewall', 'B', 'easy', 'Networks'),
('Q9. Which topology uses single cable?', 'Star', 'Ring', 'Bus', 'Mesh', 'C', 'easy', 'Networks'),
('Q10. Which address is physical?', 'IP', 'MAC', 'Port', 'URL', 'B', 'easy', 'Networks'),
('Q11. Which protocol resolves IP to MAC?', 'ARP', 'RARP', 'DNS', 'ICMP', 'A', 'easy', 'Networks'),
('Q12. Which network is largest?', 'LAN', 'MAN', 'WAN', 'PAN', 'C', 'easy', 'Networks'),
('Q13. Which layer provides encryption?', 'Transport', 'Session', 'Presentation', 'Network', 'C', 'easy', 'Networks'),
('Q14. Which protocol checks errors?', 'HTTP', 'FTP', 'TCP', 'SMTP', 'C', 'easy', 'Networks'),
('Q15. Which device amplifies signal?', 'Router', 'Switch', 'Repeater', 'Bridge', 'C', 'easy', 'Networks'),

-- MEDIUM (Q16–Q35)
('Q16. What is OSI model layers count?', '5', '6', '7', '8', 'C', 'medium', 'Networks'),
('Q17. Which layer handles segmentation?', 'Network', 'Transport', 'Session', 'Data Link', 'B', 'medium', 'Networks'),
('Q18. Which protocol sends email?', 'HTTP', 'FTP', 'SMTP', 'SNMP', 'C', 'medium', 'Networks'),
('Q19. Which protocol receives email?', 'SMTP', 'POP3', 'ARP', 'FTP', 'B', 'medium', 'Networks'),
('Q20. What is DNS?', 'Protocol', 'Server', 'Domain name resolver', 'Firewall', 'C', 'medium', 'Networks'),
('Q21. What is ping?', 'File transfer', 'Packet loss', 'Connectivity test', 'Routing', 'C', 'medium', 'Networks'),
('Q22. Which port does HTTP use?', '21', '23', '80', '443', 'C', 'medium', 'Networks'),
('Q23. Which port does HTTPS use?', '80', '21', '443', '25', 'C', 'medium', 'Networks'),
('Q24. What is latency?', 'Data size', 'Delay', 'Bandwidth', 'Jitter', 'B', 'medium', 'Networks'),
('Q25. Which protocol is stateless?', 'TCP', 'FTP', 'HTTP', 'SMTP', 'C', 'medium', 'Networks'),
('Q26. Which device breaks collision domain?', 'Hub', 'Switch', 'Repeater', 'Cable', 'B', 'medium', 'Networks'),
('Q27. What is subnetting?', 'Network merging', 'Network division', 'Routing', 'Switching', 'B', 'medium', 'Networks'),
('Q28. What is default subnet mask for Class C?', '255.0.0.0', '255.255.0.0', '255.255.255.0', '255.255.255.255', 'C', 'medium', 'Networks'),
('Q29. Which address is loopback?', '0.0.0.0', '127.0.0.1', '192.168.1.1', '255.255.255.0', 'B', 'medium', 'Networks'),
('Q30. What is NAT?', 'Network Access Table', 'Network Address Translation', 'Node Access Type', 'New Address Tech', 'B', 'medium', 'Networks'),
('Q31. Which protocol reports errors?', 'TCP', 'UDP', 'ICMP', 'ARP', 'C', 'medium', 'Networks'),
('Q32. Which routing algorithm uses distance?', 'Link state', 'Distance vector', 'Flooding', 'Static', 'B', 'medium', 'Networks'),
('Q33. Which protocol is used for secure shell?', 'FTP', 'HTTP', 'SSH', 'TELNET', 'C', 'medium', 'Networks'),
('Q34. Which protocol transfers files securely?', 'FTP', 'SFTP', 'TFTP', 'SMTP', 'B', 'medium', 'Networks'),
('Q35. Which device connects different networks?', 'Switch', 'Hub', 'Router', 'Bridge', 'C', 'medium', 'Networks'),

-- HARD (Q36–Q50)
('Q36. What is three-way handshake?', 'TCP connection setup', 'UDP transfer', 'HTTP request', 'ARP process', 'A', 'hard', 'Networks'),
('Q37. Which flag terminates TCP?', 'SYN', 'ACK', 'FIN', 'RST', 'C', 'hard', 'Networks'),
('Q38. What is congestion control?', 'Packet loss handling', 'Traffic management', 'Routing', 'Encryption', 'B', 'hard', 'Networks'),
('Q39. Which algorithm avoids congestion?', 'Slow start', 'AIMD', 'Both', 'None', 'C', 'hard', 'Networks'),
('Q40. What is socket?', 'IP only', 'Port only', 'IP + Port', 'MAC', 'C', 'hard', 'Networks'),
('Q41. What is CIDR?', 'Classless routing', 'Class based routing', 'Protocol', 'Firewall', 'A', 'hard', 'Networks'),
('Q42. Which protocol uses sliding window?', 'UDP', 'ICMP', 'TCP', 'ARP', 'C', 'hard', 'Networks'),
('Q43. Which attack floods traffic?', 'Phishing', 'Spoofing', 'DDoS', 'Sniffing', 'C', 'hard', 'Networks'),
('Q44. What is jitter?', 'Delay variation', 'Packet loss', 'Speed', 'Bandwidth', 'A', 'hard', 'Networks'),
('Q45. Which protocol uses port 53?', 'FTP', 'HTTP', 'DNS', 'SMTP', 'C', 'hard', 'Networks'),
('Q46. Which protocol handles IP to MAC?', 'RARP', 'ARP', 'ICMP', 'DNS', 'B', 'hard', 'Networks'),
('Q47. What is firewall?', 'Virus', 'Router', 'Security device', 'Protocol', 'C', 'hard', 'Networks'),
('Q48. Which layer ensures end-to-end delivery?', 'Network', 'Transport', 'Session', 'Application', 'B', 'hard', 'Networks'),
('Q49. What is packet switching?', 'Dedicated path', 'Shared path data transfer', 'Circuit', 'Broadcast', 'B', 'hard', 'Networks'),
('Q50. Which protocol supports real-time streaming?', 'TCP', 'UDP', 'FTP', 'SMTP', 'B', 'hard', 'Networks');


INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, category) VALUES

-- EASY (Q1–Q15)
('Q1. What does HTTP stand for?', 'HyperText Transfer Protocol', 'High Transfer Text Protocol', 'Hyper Transfer Text Process', 'None', 'A', 'easy', 'Web'),
('Q2. Which protocol is stateless?', 'TCP', 'FTP', 'HTTP', 'SMTP', 'C', 'easy', 'Web'),
('Q3. Which HTTP method retrieves data?', 'POST', 'PUT', 'GET', 'DELETE', 'C', 'easy', 'Web'),
('Q4. Which HTTP method sends data?', 'GET', 'POST', 'FETCH', 'HEAD', 'B', 'easy', 'Web'),
('Q5. Which status code means success?', '200', '301', '404', '500', 'A', 'easy', 'Web'),
('Q6. Which format is commonly used in REST?', 'XML', 'JSON', 'HTML', 'CSV', 'B', 'easy', 'Web'),
('Q7. What is REST?', 'Protocol', 'Architecture style', 'Framework', 'Library', 'B', 'easy', 'Web'),
('Q8. Which HTTP method is idempotent?', 'POST', 'GET', 'PATCH', 'CONNECT', 'B', 'easy', 'Web'),
('Q9. Which status code means not found?', '200', '201', '403', '404', 'D', 'easy', 'Web'),
('Q10. Which HTTP method deletes resource?', 'REMOVE', 'POST', 'DELETE', 'PUT', 'C', 'easy', 'Web'),
('Q11. What is URL?', 'Uniform Resource Locator', 'Universal Route Link', 'Unified Resource Link', 'None', 'A', 'easy', 'Web'),
('Q12. Which protocol secures HTTP?', 'SSL/TLS', 'FTP', 'TCP', 'UDP', 'A', 'easy', 'Web'),
('Q13. Which header defines content type?', 'Accept', 'Content-Type', 'Authorization', 'Host', 'B', 'easy', 'Web'),
('Q14. Which HTTP method updates entire resource?', 'POST', 'PUT', 'PATCH', 'GET', 'B', 'easy', 'Web'),
('Q15. Which client tool tests APIs?', 'Git', 'Postman', 'Docker', 'Jenkins', 'B', 'easy', 'Web'),

-- MEDIUM (Q16–Q35)
('Q16. Difference between PUT and PATCH?', 'Full vs partial update', 'Speed', 'Security', 'None', 'A', 'medium', 'Web'),
('Q17. Which status code means created?', '200', '201', '204', '301', 'B', 'medium', 'Web'),
('Q18. Which HTTP header carries token?', 'Cookie', 'Authorization', 'Accept', 'Host', 'B', 'medium', 'Web'),
('Q19. What is CORS?', 'Security policy', 'API format', 'Protocol', 'Framework', 'A', 'medium', 'Web'),
('Q20. Which status code means unauthorized?', '401', '403', '404', '500', 'A', 'medium', 'Web'),
('Q21. Which status code means forbidden?', '401', '403', '404', '409', 'B', 'medium', 'Web'),
('Q22. Which API style uses WSDL?', 'REST', 'SOAP', 'GraphQL', 'gRPC', 'B', 'medium', 'Web'),
('Q23. What is statelessness?', 'No server memory of client', 'Slow server', 'Token based', 'Session', 'A', 'medium', 'Web'),
('Q24. Which HTTP method is NOT idempotent?', 'GET', 'PUT', 'POST', 'DELETE', 'C', 'medium', 'Web'),
('Q25. Which code means no content?', '200', '201', '204', '304', 'C', 'medium', 'Web'),
('Q26. Which header handles caching?', 'Cache-Control', 'Accept', 'Origin', 'User-Agent', 'A', 'medium', 'Web'),
('Q27. Which tool documents APIs?', 'Swagger', 'Postman', 'Git', 'Nginx', 'A', 'medium', 'Web'),
('Q28. Which API supports query flexibility?', 'REST', 'SOAP', 'GraphQL', 'HTTP', 'C', 'medium', 'Web'),
('Q29. What is JWT?', 'Session ID', 'Token standard', 'Cookie', 'Protocol', 'B', 'medium', 'Web'),
('Q30. Which layer handles request routing?', 'Controller', 'Service', 'Repository', 'Model', 'A', 'medium', 'Web'),
('Q31. Which HTTP method checks resource existence?', 'GET', 'HEAD', 'OPTIONS', 'TRACE', 'B', 'medium', 'Web'),
('Q32. Which HTTP method lists allowed methods?', 'HEAD', 'OPTIONS', 'TRACE', 'PATCH', 'B', 'medium', 'Web'),
('Q33. Which code indicates server error?', '404', '401', '500', '301', 'C', 'medium', 'Web'),
('Q34. Which header handles cross origin?', 'CORS', 'Origin', 'Allow', 'Access-Control-Allow-Origin', 'D', 'medium', 'Web'),
('Q35. Which response is cacheable?', 'POST', 'PUT', 'GET', 'PATCH', 'C', 'medium', 'Web'),

-- HARD (Q36–Q50)
('Q36. What is HATEOAS?', 'REST constraint', 'Auth method', 'Caching', 'Protocol', 'A', 'hard', 'Web'),
('Q37. Which status code means conflict?', '400', '401', '409', '500', 'C', 'hard', 'Web'),
('Q38. What is rate limiting?', 'Traffic control', 'Auth', 'Caching', 'Compression', 'A', 'hard', 'Web'),
('Q39. Which improves API security?', 'HTTPS', 'JWT', 'OAuth', 'All', 'D', 'hard', 'Web'),
('Q40. Which OAuth version is widely used?', 'OAuth1', 'OAuth2', 'OAuth3', 'OAuthX', 'B', 'hard', 'Web'),
('Q41. What is API Gateway?', 'Reverse proxy', 'Single entry point', 'Firewall', 'Load balancer', 'B', 'hard', 'Web'),
('Q42. Which status code means too many requests?', '400', '401', '429', '500', 'C', 'hard', 'Web'),
('Q43. Which HTTP version supports multiplexing?', 'HTTP/1.1', 'HTTP/2', 'HTTP/3', 'All', 'B', 'hard', 'Web'),
('Q44. Which protocol uses QUIC?', 'HTTP/1', 'HTTP/2', 'HTTP/3', 'FTP', 'C', 'hard', 'Web'),
('Q45. Which improves performance?', 'Caching', 'Compression', 'CDN', 'All', 'D', 'hard', 'Web'),
('Q46. Which API style uses schema-first?', 'REST', 'SOAP', 'GraphQL', 'HTTP', 'C', 'hard', 'Web'),
('Q47. Which header prevents clickjacking?', 'X-Frame-Options', 'XSS-Protection', 'CSP', 'Authorization', 'A', 'hard', 'Web'),
('Q48. Which attack targets APIs?', 'SQL Injection', 'XSS', 'CSRF', 'All', 'D', 'hard', 'Web'),
('Q49. Which REST method is safe?', 'GET', 'POST', 'PUT', 'DELETE', 'A', 'hard', 'Web'),
('Q50. What is versioning best practice?', 'URL versioning', 'Header versioning', 'Both', 'None', 'C', 'hard', 'Web');

INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, category) VALUES

-- EASY (Q1–Q15)
('Q1. What does OOP stand for?', 'Object Oriented Programming', 'Open Object Program', 'Optional Object Process', 'None', 'A', 'easy', 'OOPS'),
('Q2. Which is NOT an OOP concept?', 'Encapsulation', 'Inheritance', 'Compilation', 'Polymorphism', 'C', 'easy', 'OOPS'),
('Q3. What is a class?', 'Object', 'Blueprint of object', 'Method', 'Variable', 'B', 'easy', 'OOPS'),
('Q4. What is an object?', 'Blueprint', 'Instance of class', 'Method', 'Package', 'B', 'easy', 'OOPS'),
('Q5. Which concept binds data and methods?', 'Inheritance', 'Abstraction', 'Encapsulation', 'Polymorphism', 'C', 'easy', 'OOPS'),
('Q6. Which concept allows reuse?', 'Encapsulation', 'Inheritance', 'Abstraction', 'Interface', 'B', 'easy', 'OOPS'),
('Q7. Which keyword creates object in Java?', 'class', 'new', 'create', 'object', 'B', 'easy', 'OOPS'),
('Q8. Which access modifier is most restrictive?', 'public', 'protected', 'default', 'private', 'D', 'easy', 'OOPS'),
('Q9. Which supports multiple inheritance in Java?', 'Class', 'Abstract class', 'Interface', 'Object', 'C', 'easy', 'OOPS'),
('Q10. Which method runs automatically?', 'start()', 'run()', 'main()', 'init()', 'C', 'easy', 'OOPS'),
('Q11. Which keyword prevents inheritance?', 'final', 'static', 'private', 'const', 'A', 'easy', 'OOPS'),
('Q12. Which keyword refers current object?', 'this', 'super', 'self', 'object', 'A', 'easy', 'OOPS'),
('Q13. Which method is called when object destroyed?', 'delete()', 'free()', 'finalize()', 'destroy()', 'C', 'easy', 'OOPS'),
('Q14. Which supports runtime polymorphism?', 'Overloading', 'Overriding', 'Compilation', 'Casting', 'B', 'easy', 'OOPS'),
('Q15. Which keyword accesses parent class?', 'this', 'super', 'parent', 'base', 'B', 'easy', 'OOPS'),

-- MEDIUM (Q16–Q35)
('Q16. What is abstraction?', 'Hiding implementation', 'Hiding data', 'Code reuse', 'Overriding', 'A', 'medium', 'OOPS'),
('Q17. Which achieves abstraction in Java?', 'Class', 'Object', 'Interface & abstract class', 'Method', 'C', 'medium', 'OOPS'),
('Q18. Difference between abstract class & interface?', 'Multiple inheritance', 'Constructor support', 'Method implementation', 'All', 'D', 'medium', 'OOPS'),
('Q19. Which binding occurs at compile time?', 'Dynamic', 'Static', 'Runtime', 'Late', 'B', 'medium', 'OOPS'),
('Q20. Which binding occurs at runtime?', 'Static', 'Early', 'Dynamic', 'Compile', 'C', 'medium', 'OOPS'),
('Q21. What is method overloading?', 'Same name diff params', 'Same params diff return', 'Same code', 'Override', 'A', 'medium', 'OOPS'),
('Q22. What is method overriding?', 'Same class method', 'Different name', 'Same signature subclass', 'Static method', 'C', 'medium', 'OOPS'),
('Q23. Can static methods be overridden?', 'Yes', 'No', 'Sometimes', 'Depends', 'B', 'medium', 'OOPS'),
('Q24. Which variable belongs to class?', 'Instance', 'Local', 'Static', 'Final', 'C', 'medium', 'OOPS'),
('Q25. Which block runs first?', 'Constructor', 'Static block', 'Method', 'Main', 'B', 'medium', 'OOPS'),
('Q26. What is constructor?', 'Method', 'Block', 'Class initializer', 'Object initializer', 'D', 'medium', 'OOPS'),
('Q27. Can constructor be inherited?', 'Yes', 'No', 'Sometimes', 'Depends', 'B', 'medium', 'OOPS'),
('Q28. Which keyword creates constant?', 'static', 'const', 'final', 'immutable', 'C', 'medium', 'OOPS'),
('Q29. What is IS-A relationship?', 'Association', 'Aggregation', 'Inheritance', 'Composition', 'C', 'medium', 'OOPS'),
('Q30. What is HAS-A relationship?', 'Inheritance', 'Encapsulation', 'Association', 'Polymorphism', 'C', 'medium', 'OOPS'),
('Q31. Which supports loose coupling?', 'Inheritance', 'Interface', 'Class', 'Object', 'B', 'medium', 'OOPS'),
('Q32. Which exception is unchecked?', 'IOException', 'SQLException', 'NullPointerException', 'FileNotFound', 'C', 'medium', 'OOPS'),
('Q33. Which keyword handles exception?', 'throw', 'throws', 'try-catch', 'final', 'C', 'medium', 'OOPS'),
('Q34. Which block always executes?', 'try', 'catch', 'throw', 'finally', 'D', 'medium', 'OOPS'),
('Q35. Which supports memory cleanup?', 'Constructor', 'Destructor', 'Garbage collector', 'Finalize only', 'C', 'medium', 'OOPS'),

-- HARD (Q36–Q50)
('Q36. What is diamond problem?', 'Multiple inheritance issue', 'Memory leak', 'Deadlock', 'Compilation error', 'A', 'hard', 'OOPS'),
('Q37. How Java solves diamond problem?', 'Multiple classes', 'Interfaces', 'Pointers', 'Overloading', 'B', 'hard', 'OOPS'),
('Q38. Which design principle favors composition?', 'DRY', 'KISS', 'Composition over inheritance', 'YAGNI', 'C', 'hard', 'OOPS'),
('Q39. What is immutable class?', 'Object can’t change', 'No constructor', 'Final method', 'Static class', 'A', 'hard', 'OOPS'),
('Q40. Which class is immutable?', 'ArrayList', 'String', 'StringBuilder', 'HashMap', 'B', 'hard', 'OOPS'),
('Q41. Difference between == and equals()?', 'Reference vs content', 'Same', 'Speed', 'Memory', 'A', 'hard', 'OOPS'),
('Q42. What is marker interface?', 'Empty interface', 'Abstract class', 'Final class', 'Static interface', 'A', 'hard', 'OOPS'),
('Q43. Which collection doesn’t allow duplicates?', 'List', 'Set', 'Map', 'Array', 'B', 'hard', 'OOPS'),
('Q44. Which map allows null key?', 'Hashtable', 'TreeMap', 'HashMap', 'ConcurrentMap', 'C', 'hard', 'OOPS'),
('Q45. Which collection is thread-safe?', 'ArrayList', 'HashSet', 'Vector', 'LinkedList', 'C', 'hard', 'OOPS'),
('Q46. What is fail-fast?', 'Throws exception on modification', 'Slow iterator', 'Thread-safe', 'Garbage', 'A', 'hard', 'OOPS'),
('Q47. What is JVM?', 'Java Compiler', 'Java Virtual Machine', 'Java Vendor Model', 'Java Variable Manager', 'B', 'hard', 'OOPS'),
('Q48. Which memory stores objects?', 'Stack', 'Heap', 'Register', 'Cache', 'B', 'hard', 'OOPS'),
('Q49. Which supports lambda?', 'Java 6', 'Java 7', 'Java 8', 'Java 9', 'C', 'hard', 'OOPS'),
('Q50. What is functional interface?', 'One abstract method', 'No method', 'Many methods', 'Static only', 'A', 'hard', 'OOPS');

INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, category) VALUES

-- EASY (Q1–Q15)
('Q1. What does LAN stand for?', 'Large Area Network', 'Local Area Network', 'Logical Area Network', 'Long Area Network', 'B', 'easy', 'Networks'),
('Q2. Which device forwards packets?', 'Hub', 'Switch', 'Router', 'Repeater', 'C', 'easy', 'Networks'),
('Q3. Which layer is responsible for routing?', 'Data Link', 'Network', 'Transport', 'Session', 'B', 'easy', 'Networks'),
('Q4. What is IP?', 'Internet Protocol', 'Internal Process', 'Interface Program', 'Internet Packet', 'A', 'easy', 'Networks'),
('Q5. Which protocol is connection-oriented?', 'UDP', 'IP', 'TCP', 'HTTP', 'C', 'easy', 'Networks'),
('Q6. Which protocol is faster?', 'TCP', 'UDP', 'HTTP', 'FTP', 'B', 'easy', 'Networks'),
('Q7. What is bandwidth?', 'Speed of CPU', 'Data transfer rate', 'Delay', 'Packet size', 'B', 'easy', 'Networks'),
('Q8. Which device works at Layer 2?', 'Router', 'Switch', 'Gateway', 'Firewall', 'B', 'easy', 'Networks'),
('Q9. Which topology uses single cable?', 'Star', 'Ring', 'Bus', 'Mesh', 'C', 'easy', 'Networks'),
('Q10. Which address is physical?', 'IP', 'MAC', 'Port', 'URL', 'B', 'easy', 'Networks'),
('Q11. Which protocol resolves IP to MAC?', 'ARP', 'RARP', 'DNS', 'ICMP', 'A', 'easy', 'Networks'),
('Q12. Which network is largest?', 'LAN', 'MAN', 'WAN', 'PAN', 'C', 'easy', 'Networks'),
('Q13. Which layer provides encryption?', 'Transport', 'Session', 'Presentation', 'Network', 'C', 'easy', 'Networks'),
('Q14. Which protocol checks errors?', 'HTTP', 'FTP', 'TCP', 'SMTP', 'C', 'easy', 'Networks'),
('Q15. Which device amplifies signal?', 'Router', 'Switch', 'Repeater', 'Bridge', 'C', 'easy', 'Networks'),

-- MEDIUM (Q16–Q35)
('Q16. What is OSI model layers count?', '5', '6', '7', '8', 'C', 'medium', 'Networks'),
('Q17. Which layer handles segmentation?', 'Network', 'Transport', 'Session', 'Data Link', 'B', 'medium', 'Networks'),
('Q18. Which protocol sends email?', 'HTTP', 'FTP', 'SMTP', 'SNMP', 'C', 'medium', 'Networks'),
('Q19. Which protocol receives email?', 'SMTP', 'POP3', 'ARP', 'FTP', 'B', 'medium', 'Networks'),
('Q20. What is DNS?', 'Protocol', 'Server', 'Domain name resolver', 'Firewall', 'C', 'medium', 'Networks'),
('Q21. What is ping?', 'File transfer', 'Packet loss', 'Connectivity test', 'Routing', 'C', 'medium', 'Networks'),
('Q22. Which port does HTTP use?', '21', '23', '80', '443', 'C', 'medium', 'Networks'),
('Q23. Which port does HTTPS use?', '80', '21', '443', '25', 'C', 'medium', 'Networks'),
('Q24. What is latency?', 'Data size', 'Delay', 'Bandwidth', 'Jitter', 'B', 'medium', 'Networks'),
('Q25. Which protocol is stateless?', 'TCP', 'FTP', 'HTTP', 'SMTP', 'C', 'medium', 'Networks'),
('Q26. Which device breaks collision domain?', 'Hub', 'Switch', 'Repeater', 'Cable', 'B', 'medium', 'Networks'),
('Q27. What is subnetting?', 'Network merging', 'Network division', 'Routing', 'Switching', 'B', 'medium', 'Networks'),
('Q28. What is default subnet mask for Class C?', '255.0.0.0', '255.255.0.0', '255.255.255.0', '255.255.255.255', 'C', 'medium', 'Networks'),
('Q29. Which address is loopback?', '0.0.0.0', '127.0.0.1', '192.168.1.1', '255.255.255.0', 'B', 'medium', 'Networks'),
('Q30. What is NAT?', 'Network Access Table', 'Network Address Translation', 'Node Access Type', 'New Address Tech', 'B', 'medium', 'Networks'),
('Q31. Which protocol reports errors?', 'TCP', 'UDP', 'ICMP', 'ARP', 'C', 'medium', 'Networks'),
('Q32. Which routing algorithm uses distance?', 'Link state', 'Distance vector', 'Flooding', 'Static', 'B', 'medium', 'Networks'),
('Q33. Which protocol is used for secure shell?', 'FTP', 'HTTP', 'SSH', 'TELNET', 'C', 'medium', 'Networks'),
('Q34. Which protocol transfers files securely?', 'FTP', 'SFTP', 'TFTP', 'SMTP', 'B', 'medium', 'Networks'),
('Q35. Which device connects different networks?', 'Switch', 'Hub', 'Router', 'Bridge', 'C', 'medium', 'Networks'),

-- HARD (Q36–Q50)
('Q36. What is three-way handshake?', 'TCP connection setup', 'UDP transfer', 'HTTP request', 'ARP process', 'A', 'hard', 'Networks'),
('Q37. Which flag terminates TCP?', 'SYN', 'ACK', 'FIN', 'RST', 'C', 'hard', 'Networks'),
('Q38. What is congestion control?', 'Packet loss handling', 'Traffic management', 'Routing', 'Encryption', 'B', 'hard', 'Networks'),
('Q39. Which algorithm avoids congestion?', 'Slow start', 'AIMD', 'Both', 'None', 'C', 'hard', 'Networks'),
('Q40. What is socket?', 'IP only', 'Port only', 'IP + Port', 'MAC', 'C', 'hard', 'Networks'),
('Q41. What is CIDR?', 'Classless routing', 'Class based routing', 'Protocol', 'Firewall', 'A', 'hard', 'Networks'),
('Q42. Which protocol uses sliding window?', 'UDP', 'ICMP', 'TCP', 'ARP', 'C', 'hard', 'Networks'),
('Q43. Which attack floods traffic?', 'Phishing', 'Spoofing', 'DDoS', 'Sniffing', 'C', 'hard', 'Networks'),
('Q44. What is jitter?', 'Delay variation', 'Packet loss', 'Speed', 'Bandwidth', 'A', 'hard', 'Networks'),
('Q45. Which protocol uses port 53?', 'FTP', 'HTTP', 'DNS', 'SMTP', 'C', 'hard', 'Networks'),
('Q46. Which protocol handles IP to MAC?', 'RARP', 'ARP', 'ICMP', 'DNS', 'B', 'hard', 'Networks'),
('Q47. What is firewall?', 'Virus', 'Router', 'Security device', 'Protocol', 'C', 'hard', 'Networks'),
('Q48. Which layer ensures end-to-end delivery?', 'Network', 'Transport', 'Session', 'Application', 'B', 'hard', 'Networks'),
('Q49. What is packet switching?', 'Dedicated path', 'Shared path data transfer', 'Circuit', 'Broadcast', 'B', 'hard', 'Networks'),
('Q50. Which protocol supports real-time streaming?', 'TCP', 'UDP', 'FTP', 'SMTP', 'B', 'hard', 'Networks');

INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, category) VALUES

-- EASY (Q1–Q15)
('Q1. What is an operating system?', 'Hardware', 'Software', 'Firmware', 'Compiler', 'B', 'easy', 'OS'),
('Q2. Which OS manages hardware resources?', 'Application', 'Compiler', 'Operating System', 'BIOS', 'C', 'easy', 'OS'),
('Q3. What is a process?', 'Program in execution', 'Program file', 'Thread', 'CPU', 'A', 'easy', 'OS'),
('Q4. What is a thread?', 'Lightweight process', 'Heavy process', 'Program file', 'CPU core', 'A', 'easy', 'OS'),
('Q5. Which component schedules processes?', 'Memory manager', 'File system', 'CPU scheduler', 'Loader', 'C', 'easy', 'OS'),
('Q6. Which scheduling is non-preemptive?', 'Round Robin', 'FCFS', 'Priority', 'SJF preemptive', 'B', 'easy', 'OS'),
('Q7. Which OS is open source?', 'Windows', 'Linux', 'macOS', 'DOS', 'B', 'easy', 'OS'),
('Q8. What is kernel?', 'User program', 'Hardware', 'Core of OS', 'Application', 'C', 'easy', 'OS'),
('Q9. Which memory is volatile?', 'ROM', 'SSD', 'RAM', 'HDD', 'C', 'easy', 'OS'),
('Q10. What is context switch?', 'Process termination', 'Switch CPU between processes', 'Memory allocation', 'I/O operation', 'B', 'easy', 'OS'),
('Q11. Which system call creates process?', 'fork()', 'exec()', 'wait()', 'exit()', 'A', 'easy', 'OS'),
('Q12. Which OS supports multitasking?', 'Batch OS', 'Single-user OS', 'Modern OS', 'None', 'C', 'easy', 'OS'),
('Q13. What is deadlock?', 'Infinite loop', 'Processes waiting forever', 'Starvation', 'Crash', 'B', 'easy', 'OS'),
('Q14. Which is NOT OS?', 'Linux', 'Windows', 'Oracle', 'macOS', 'C', 'easy', 'OS'),
('Q15. Which device is I/O device?', 'CPU', 'RAM', 'Keyboard', 'Cache', 'C', 'easy', 'OS'),

-- MEDIUM (Q16–Q35)
('Q16. Which scheduling gives minimum avg waiting time?', 'FCFS', 'SJF', 'Round Robin', 'Priority', 'B', 'medium', 'OS'),
('Q17. Which algorithm is preemptive?', 'FCFS', 'SJF non-preemptive', 'Round Robin', 'FIFO', 'C', 'medium', 'OS'),
('Q18. What is starvation?', 'Deadlock', 'Indefinite waiting', 'Crash', 'Overflow', 'B', 'medium', 'OS'),
('Q19. Which prevents starvation?', 'Aging', 'Deadlock', 'Paging', 'Segmentation', 'A', 'medium', 'OS'),
('Q20. What is virtual memory?', 'Cache', 'Secondary memory', 'Logical memory using disk', 'RAM', 'C', 'medium', 'OS'),
('Q21. Which memory management uses pages?', 'Segmentation', 'Paging', 'Swapping', 'Fragmentation', 'B', 'medium', 'OS'),
('Q22. Which fragmentation is external?', 'Paging', 'Segmentation', 'Cache', 'Virtual memory', 'B', 'medium', 'OS'),
('Q23. Which is internal fragmentation?', 'Paging', 'Segmentation', 'Disk', 'Swap', 'A', 'medium', 'OS'),
('Q24. Which page replacement is optimal?', 'FIFO', 'LRU', 'Optimal', 'Clock', 'C', 'medium', 'OS'),
('Q25. Which algorithm may cause Belady’s anomaly?', 'FIFO', 'LRU', 'Optimal', 'Clock', 'A', 'medium', 'OS'),
('Q26. What is thrashing?', 'High CPU usage', 'Excessive paging', 'Deadlock', 'Crash', 'B', 'medium', 'OS'),
('Q27. Which system call replaces process image?', 'fork()', 'exec()', 'wait()', 'exit()', 'B', 'medium', 'OS'),
('Q28. What is semaphore?', 'Variable for sync', 'Process', 'Thread', 'Memory', 'A', 'medium', 'OS'),
('Q29. Which semaphore type allows multiple access?', 'Binary', 'Counting', 'Mutex', 'Spinlock', 'B', 'medium', 'OS'),
('Q30. Which prevents race condition?', 'Deadlock', 'Critical section', 'Thrashing', 'Paging', 'B', 'medium', 'OS'),
('Q31. What is critical section?', 'Memory area', 'Code accessing shared data', 'Process state', 'Thread type', 'B', 'medium', 'OS'),
('Q32. Which IPC uses message passing?', 'Shared memory', 'Semaphore', 'Message queue', 'Mutex', 'C', 'medium', 'OS'),
('Q33. Which OS structure has layers?', 'Monolithic', 'Microkernel', 'Layered', 'Hybrid', 'C', 'medium', 'OS'),
('Q34. Which OS uses minimal kernel?', 'Monolithic', 'Microkernel', 'Batch', 'Time-sharing', 'B', 'medium', 'OS'),
('Q35. Which scheduling uses time quantum?', 'FCFS', 'Priority', 'Round Robin', 'SJF', 'C', 'medium', 'OS'),

-- HARD (Q36–Q50)
('Q36. Necessary condition for deadlock?', 'Mutual exclusion', 'Hold and wait', 'No preemption', 'All of these', 'D', 'hard', 'OS'),
('Q37. Which avoids deadlock?', 'Banker’s algorithm', 'FIFO', 'Round Robin', 'Paging', 'A', 'hard', 'OS'),
('Q38. Which algorithm detects deadlock?', 'Banker’s', 'Wait-die', 'Wound-wait', 'Resource allocation graph', 'D', 'hard', 'OS'),
('Q39. Which is safe state?', 'Deadlock free', 'Deadlock', 'Starvation', 'Thrashing', 'A', 'hard', 'OS'),
('Q40. What is copy-on-write?', 'Shared memory optimization', 'Paging', 'Segmentation', 'Swapping', 'A', 'hard', 'OS'),
('Q41. Which scheduling is used in real-time OS?', 'FCFS', 'Round Robin', 'Priority', 'Lottery', 'C', 'hard', 'OS'),
('Q42. Which prevents priority inversion?', 'Aging', 'Priority inheritance', 'Paging', 'Mutex', 'B', 'hard', 'OS'),
('Q43. Which file allocation uses linked list?', 'Contiguous', 'Indexed', 'Linked', 'Tree', 'C', 'hard', 'OS'),
('Q44. Which allocation avoids external fragmentation?', 'Contiguous', 'Linked', 'Indexed', 'Paging', 'D', 'hard', 'OS'),
('Q45. Which disk scheduling minimizes seek time?', 'FCFS', 'SSTF', 'SCAN', 'C-SCAN', 'B', 'hard', 'OS'),
('Q46. Which disk algorithm moves both directions?', 'SCAN', 'C-SCAN', 'LOOK', 'FCFS', 'A', 'hard', 'OS'),
('Q47. What is inode?', 'File name', 'File metadata', 'Disk block', 'Process', 'B', 'hard', 'OS'),
('Q48. Which OS supports SMP?', 'Single-core OS', 'Distributed OS', 'Multiprocessor OS', 'Batch OS', 'C', 'hard', 'OS'),
('Q49. Which scheduling minimizes response time?', 'FCFS', 'SJF', 'Round Robin', 'Priority', 'B', 'hard', 'OS'),
('Q50. Which concept allows multiple threads in process?', 'Multitasking', 'Multithreading', 'Multiprogramming', 'Multiprocessing', 'B', 'hard', 'OS');

INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, category) VALUES

-- EASY (Q1–Q15)
('Q1. What does SQL stand for?', 'Structured Query Language', 'Simple Query Language', 'System Query Language', 'Sequential Query Language', 'A', 'easy', 'SQL'),
('Q2. Which command retrieves data?', 'GET', 'FETCH', 'SELECT', 'READ', 'C', 'easy', 'SQL'),
('Q3. Which command removes a table?', 'DELETE', 'DROP', 'REMOVE', 'TRUNCATE', 'B', 'easy', 'SQL'),
('Q4. Which clause filters rows?', 'WHERE', 'GROUP BY', 'ORDER BY', 'HAVING', 'A', 'easy', 'SQL'),
('Q5. Which SQL keyword sorts result?', 'SORT', 'ORDER BY', 'GROUP BY', 'FILTER', 'B', 'easy', 'SQL'),
('Q6. Which function counts rows?', 'SUM()', 'TOTAL()', 'COUNT()', 'NUM()', 'C', 'easy', 'SQL'),
('Q7. Which operator checks equality?', '=', '==', '!=', '<>', 'A', 'easy', 'SQL'),
('Q8. Which constraint ensures uniqueness?', 'PRIMARY KEY', 'FOREIGN KEY', 'CHECK', 'DEFAULT', 'A', 'easy', 'SQL'),
('Q9. Which command adds data?', 'INSERT', 'ADD', 'PUT', 'UPDATE', 'A', 'easy', 'SQL'),
('Q10. Which clause groups rows?', 'WHERE', 'GROUP BY', 'ORDER BY', 'JOIN', 'B', 'easy', 'SQL'),
('Q11. Which SQL keyword updates rows?', 'MODIFY', 'CHANGE', 'UPDATE', 'SET', 'C', 'easy', 'SQL'),
('Q12. Which symbol represents wildcard?', '*', '%', '#', '_', 'B', 'easy', 'SQL'),
('Q13. Which command deletes rows?', 'DROP', 'TRUNCATE', 'DELETE', 'REMOVE', 'C', 'easy', 'SQL'),
('Q14. Which keyword limits result rows?', 'LIMIT', 'TOP', 'ROWNUM', 'FETCH', 'A', 'easy', 'SQL'),
('Q15. Which DB uses tables?', 'NoSQL', 'File system', 'Relational DB', 'Graph DB', 'C', 'easy', 'SQL'),

-- MEDIUM (Q16–Q35)
('Q16. Difference between DELETE and TRUNCATE?', 'Speed', 'Rollback support', 'Logging', 'All', 'D', 'medium', 'SQL'),
('Q17. Which join returns matching rows?', 'LEFT', 'RIGHT', 'INNER', 'FULL', 'C', 'medium', 'SQL'),
('Q18. Which join returns all left rows?', 'LEFT JOIN', 'RIGHT JOIN', 'INNER JOIN', 'CROSS JOIN', 'A', 'medium', 'SQL'),
('Q19. Which constraint enforces relation?', 'PRIMARY KEY', 'FOREIGN KEY', 'UNIQUE', 'NOT NULL', 'B', 'medium', 'SQL'),
('Q20. What is normalization?', 'Reduce redundancy', 'Increase speed', 'Duplicate data', 'Denormalize tables', 'A', 'medium', 'SQL'),
('Q21. Which normal form removes transitive dependency?', '1NF', '2NF', '3NF', 'BCNF', 'C', 'medium', 'SQL'),
('Q22. Which clause filters groups?', 'WHERE', 'HAVING', 'GROUP BY', 'ORDER BY', 'B', 'medium', 'SQL'),
('Q23. Which index improves read speed?', 'Clustered', 'Non-clustered', 'Both', 'None', 'C', 'medium', 'SQL'),
('Q24. Which SQL statement creates view?', 'MAKE VIEW', 'CREATE VIEW', 'ADD VIEW', 'NEW VIEW', 'B', 'medium', 'SQL'),
('Q25. What is ACID?', 'Transaction properties', 'Index type', 'Join method', 'Constraint', 'A', 'medium', 'SQL'),
('Q26. Which isolation level prevents dirty reads?', 'READ UNCOMMITTED', 'READ COMMITTED', 'REPEATABLE READ', 'SERIALIZABLE', 'B', 'medium', 'SQL'),
('Q27. Which function replaces NULL?', 'ISNULL()', 'COALESCE()', 'NVL()', 'All', 'D', 'medium', 'SQL'),
('Q28. Which command changes table structure?', 'ALTER', 'MODIFY', 'CHANGE', 'UPDATE', 'A', 'medium', 'SQL'),
('Q29. What is a view?', 'Virtual table', 'Physical table', 'Index', 'Trigger', 'A', 'medium', 'SQL'),
('Q30. Which SQL supports transactions?', 'DDL', 'DML', 'DCL', 'TCL', 'D', 'medium', 'SQL'),
('Q31. Which keyword prevents duplicates?', 'UNIQUE', 'DISTINCT', 'PRIMARY', 'FILTER', 'B', 'medium', 'SQL'),
('Q32. Which join produces Cartesian product?', 'INNER', 'LEFT', 'RIGHT', 'CROSS', 'D', 'medium', 'SQL'),
('Q33. Which command grants permission?', 'ALLOW', 'PERMIT', 'GRANT', 'ACCESS', 'C', 'medium', 'SQL'),
('Q34. Which keyword removes permission?', 'DENY', 'REVOKE', 'REMOVE', 'DROP', 'B', 'medium', 'SQL'),
('Q35. Which clause sorts groups?', 'WHERE', 'HAVING', 'GROUP BY', 'ORDER BY', 'D', 'medium', 'SQL'),

-- HARD (Q36–Q50)
('Q36. What is deadlock?', 'Infinite loop', 'Transaction waiting cycle', 'Crash', 'Timeout', 'B', 'hard', 'SQL'),
('Q37. Which index stores actual data order?', 'Non-clustered', 'Hash', 'Clustered', 'Bitmap', 'C', 'hard', 'SQL'),
('Q38. Which join is fastest generally?', 'LEFT', 'RIGHT', 'INNER', 'FULL', 'C', 'hard', 'SQL'),
('Q39. What is sharding?', 'Vertical split', 'Horizontal partition', 'Indexing', 'Replication', 'B', 'hard', 'SQL'),
('Q40. Which prevents phantom reads?', 'READ COMMITTED', 'REPEATABLE READ', 'SERIALIZABLE', 'NONE', 'C', 'hard', 'SQL'),
('Q41. Which improves write performance?', 'Indexing', 'Denormalization', 'Normalization', 'View', 'B', 'hard', 'SQL'),
('Q42. What is materialized view?', 'Cached view', 'Temporary table', 'Index', 'Trigger', 'A', 'hard', 'SQL'),
('Q43. Which key uniquely identifies row?', 'Candidate key', 'Foreign key', 'Composite key', 'Super key', 'A', 'hard', 'SQL'),
('Q44. Which command commits transaction?', 'SAVE', 'COMMIT', 'END', 'APPLY', 'B', 'hard', 'SQL'),
('Q45. Which command rolls back changes?', 'RESET', 'UNDO', 'ROLLBACK', 'REVERT', 'C', 'hard', 'SQL'),
('Q46. Which function ranks rows?', 'COUNT()', 'ROWNUM()', 'RANK()', 'INDEX()', 'C', 'hard', 'SQL'),
('Q47. What is window function?', 'Aggregate per row', 'Group function', 'Join function', 'Trigger', 'A', 'hard', 'SQL'),
('Q48. Which index is good for low-cardinality?', 'B-tree', 'Hash', 'Bitmap', 'Clustered', 'C', 'hard', 'SQL'),
('Q49. Which improves query plan reuse?', 'Stored procedure', 'View', 'Index', 'Trigger', 'A', 'hard', 'SQL'),
('Q50. What is replication?', 'Data backup', 'Data copy across servers', 'Indexing', 'Partitioning', 'B', 'hard', 'SQL');

INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, category) VALUES

-- EASY (Q1–Q15)
('Q1. Which data structure follows FIFO?', 'Stack', 'Queue', 'Tree', 'Graph', 'B', 'easy', 'DSA'),
('Q2. Which data structure follows LIFO?', 'Queue', 'Stack', 'Array', 'Tree', 'B', 'easy', 'DSA'),
('Q3. Binary search works on?', 'Any array', 'Sorted array', 'Linked list', 'Tree', 'B', 'easy', 'DSA'),
('Q4. Time complexity of linear search?', 'O(log n)', 'O(n)', 'O(1)', 'O(n log n)', 'B', 'easy', 'DSA'),
('Q5. Which DS uses nodes and pointers?', 'Array', 'Stack', 'Linked List', 'Queue', 'C', 'easy', 'DSA'),
('Q6. Which DS is used for recursion?', 'Queue', 'Stack', 'Array', 'Tree', 'B', 'easy', 'DSA'),
('Q7. Which DS allows duplicate values?', 'Set', 'Array', 'Map', 'None', 'B', 'easy', 'DSA'),
('Q8. Which traversal is DFS?', 'Queue based', 'Stack based', 'Level order', 'None', 'B', 'easy', 'DSA'),
('Q9. Which sorting is comparison based?', 'Radix', 'Counting', 'Quick sort', 'Bucket', 'C', 'easy', 'DSA'),
('Q10. Which data structure is linear?', 'Tree', 'Graph', 'Array', 'Heap', 'C', 'easy', 'DSA'),
('Q11. Which DS stores key-value pairs?', 'List', 'Stack', 'Hash table', 'Queue', 'C', 'easy', 'DSA'),
('Q12. Which traversal uses queue?', 'DFS', 'BFS', 'Inorder', 'Preorder', 'B', 'easy', 'DSA'),
('Q13. Which DS supports dynamic size?', 'Array', 'Linked List', 'Matrix', 'Tuple', 'B', 'easy', 'DSA'),
('Q14. Which operation removes top element?', 'push', 'insert', 'pop', 'enqueue', 'C', 'easy', 'DSA'),
('Q15. Which DS is best for undo operation?', 'Queue', 'Stack', 'Tree', 'Array', 'B', 'easy', 'DSA'),

-- MEDIUM (Q16–Q35)
('Q16. Worst case time of quick sort?', 'O(n log n)', 'O(n)', 'O(n²)', 'O(log n)', 'C', 'medium', 'DSA'),
('Q17. Average case of binary search?', 'O(n)', 'O(log n)', 'O(1)', 'O(n log n)', 'B', 'medium', 'DSA'),
('Q18. Which DS is used in BFS?', 'Stack', 'Queue', 'Set', 'Array', 'B', 'medium', 'DSA'),
('Q19. Which sorting algorithm is stable?', 'Quick', 'Heap', 'Merge', 'Selection', 'C', 'medium', 'DSA'),
('Q20. Which DS is best for priority scheduling?', 'Stack', 'Queue', 'Heap', 'Array', 'C', 'medium', 'DSA'),
('Q21. Height of balanced binary tree?', 'O(n)', 'O(log n)', 'O(1)', 'O(n²)', 'B', 'medium', 'DSA'),
('Q22. Which traversal gives sorted order in BST?', 'Preorder', 'Postorder', 'Inorder', 'Level order', 'C', 'medium', 'DSA'),
('Q23. Which collision resolution uses linked list?', 'Linear probing', 'Chaining', 'Quadratic probing', 'Double hashing', 'B', 'medium', 'DSA'),
('Q24. Which DS is non-linear?', 'Array', 'Stack', 'Graph', 'Queue', 'C', 'medium', 'DSA'),
('Q25. Which algorithm uses divide & conquer?', 'Bubble sort', 'Insertion sort', 'Merge sort', 'Selection sort', 'C', 'medium', 'DSA'),
('Q26. Which DS is used in expression evaluation?', 'Queue', 'Stack', 'Tree', 'Graph', 'B', 'medium', 'DSA'),
('Q27. Which traversal uses recursion naturally?', 'BFS', 'DFS', 'Level order', 'Heap', 'B', 'medium', 'DSA'),
('Q28. Which DS is best for LRU cache?', 'Stack', 'Queue', 'Hash + DLL', 'Tree', 'C', 'medium', 'DSA'),
('Q29. Which algorithm is greedy?', 'Merge sort', 'Quick sort', 'Dijkstra', 'DFS', 'C', 'medium', 'DSA'),
('Q30. Which DS allows fast search?', 'Array', 'Linked List', 'Hash table', 'Stack', 'C', 'medium', 'DSA'),
('Q31. Which sorting algorithm has best worst case?', 'Quick', 'Merge', 'Bubble', 'Selection', 'B', 'medium', 'DSA'),
('Q32. Which DS is used in compiler parsing?', 'Queue', 'Stack', 'Graph', 'Heap', 'B', 'medium', 'DSA'),
('Q33. Which tree is height balanced?', 'BST', 'AVL', 'Heap', 'Trie', 'B', 'medium', 'DSA'),
('Q34. Which DS supports FIFO + priority?', 'Stack', 'Queue', 'Priority Queue', 'Deque', 'C', 'medium', 'DSA'),
('Q35. Which graph traversal finds shortest path (unweighted)?', 'DFS', 'BFS', 'Dijkstra', 'Prim', 'B', 'medium', 'DSA'),

-- HARD (Q36–Q50)
('Q36. AVL tree balance factor values?', '0,1', '-1,0,1', '1,2', 'Any', 'B', 'hard', 'DSA'),
('Q37. Time complexity of heap sort?', 'O(n)', 'O(n log n)', 'O(log n)', 'O(n²)', 'B', 'hard', 'DSA'),
('Q38. Red-black tree height complexity?', 'O(n)', 'O(log n)', 'O(1)', 'O(n²)', 'B', 'hard', 'DSA'),
('Q39. Which algorithm finds MST?', 'Dijkstra', 'Kruskal', 'DFS', 'Binary search', 'B', 'hard', 'DSA'),
('Q40. Which DS is used in topological sorting?', 'Queue', 'Stack', 'Graph', 'Tree', 'C', 'hard', 'DSA'),
('Q41. Which algorithm detects cycle in graph?', 'DFS', 'BFS', 'Binary search', 'Merge sort', 'A', 'hard', 'DSA'),
('Q42. Which DS is best for adjacency list?', 'Matrix', 'Array', 'Linked List', 'Stack', 'C', 'hard', 'DSA'),
('Q43. Which algorithm uses backtracking?', 'Binary search', 'N-Queens', 'Merge sort', 'Heap sort', 'B', 'hard', 'DSA'),
('Q44. Which DS is used in union-find?', 'Stack', 'Queue', 'Disjoint set', 'Graph', 'C', 'hard', 'DSA'),
('Q45. Which traversal is used in heap?', 'Inorder', 'Preorder', 'Level order', 'Postorder', 'C', 'hard', 'DSA'),
('Q46. Which DS supports amortized O(1) insert?', 'ArrayList', 'Linked List', 'Stack', 'Queue', 'A', 'hard', 'DSA'),
('Q47. Which algorithm solves shortest path with negative weights?', 'Dijkstra', 'Bellman-Ford', 'Prim', 'Kruskal', 'B', 'hard', 'DSA'),
('Q48. Which DS is used in tries?', 'Array', 'Linked nodes', 'Stack', 'Heap', 'B', 'hard', 'DSA'),
('Q49. Which problem uses sliding window?', 'Binary search', 'Max subarray', 'Sorting', 'Traversal', 'B', 'hard', 'DSA'),
('Q50. Which DS is best for interval scheduling?', 'Queue', 'Heap', 'Stack', 'Array', 'B', 'hard', 'DSA');

INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, category) VALUES

-- EASY (Q1–Q15)
('Q1. Which keyword is used to define a function in Python?', 'func', 'def', 'function', 'define', 'B', 'easy', 'Python'),
('Q2. What is the output of type([])?', 'list', '<class list>', '<class ''list''>', '[]', 'C', 'easy', 'Python'),
('Q3. Which data type is immutable?', 'List', 'Set', 'Dict', 'Tuple', 'D', 'easy', 'Python'),
('Q4. What does __init__() do?', 'Delete object', 'Initialize object', 'Stop execution', 'Create module', 'B', 'easy', 'Python'),
('Q5. Which keyword is used for generators?', 'return', 'yield', 'gen', 'lambda', 'B', 'easy', 'Python'),
('Q6. What is the output of bool(0)?', 'True', 'False', '0', 'Error', 'B', 'easy', 'Python'),
('Q7. Which operator is used for exponentiation?', '*', '^', '**', '//', 'C', 'easy', 'Python'),
('Q8. Which function returns length?', 'count()', 'size()', 'len()', 'length()', 'C', 'easy', 'Python'),
('Q9. What is PEP8?', 'Compiler', 'Interpreter', 'Style guide', 'Library', 'C', 'easy', 'Python'),
('Q10. Which module handles regex?', 'regex', 're', 'match', 'pyre', 'B', 'easy', 'Python'),
('Q11. Which is a valid variable name?', '1var', '_var', 'var-1', 'var one', 'B', 'easy', 'Python'),
('Q12. Which keyword exits a loop?', 'stop', 'exit', 'break', 'end', 'C', 'easy', 'Python'),
('Q13. What does input() return?', 'int', 'float', 'string', 'boolean', 'C', 'easy', 'Python'),
('Q14. Which symbol is used for comments?', '//', '#', '/*', '--', 'B', 'easy', 'Python'),
('Q15. What is the output of print(2+3*2)?', '10', '7', '12', 'Error', 'B', 'easy', 'Python'),

-- MEDIUM (Q16–Q35)
('Q16. What is list comprehension?', 'Loop', 'Compact list creation', 'Sorting method', 'Function', 'B', 'medium', 'Python'),
('Q17. What is slicing?', 'Sorting list', 'Extracting part of sequence', 'Looping', 'Indexing only', 'B', 'medium', 'Python'),
('Q18. Which is mutable?', 'tuple', 'string', 'list', 'int', 'C', 'medium', 'Python'),
('Q19. What does global keyword do?', 'Creates variable', 'Deletes variable', 'Access global variable', 'Locks variable', 'C', 'medium', 'Python'),
('Q20. What is lambda?', 'Loop', 'Anonymous function', 'Class', 'Decorator', 'B', 'medium', 'Python'),
('Q21. Which statement handles exceptions?', 'try-except', 'catch', 'throw', 'error', 'A', 'medium', 'Python'),
('Q22. What is shallow copy?', 'Copy values', 'Copy reference', 'Deep copy', 'No copy', 'B', 'medium', 'Python'),
('Q23. What does *args represent?', 'Dictionary', 'Multiple arguments', 'Single argument', 'Keyword only', 'B', 'medium', 'Python'),
('Q24. What does **kwargs represent?', 'Tuple', 'List', 'Dictionary', 'Set', 'C', 'medium', 'Python'),
('Q25. Which library is used for arrays?', 'pandas', 'numpy', 'math', 'arraylib', 'B', 'medium', 'Python'),
('Q26. Which keyword creates class?', 'struct', 'define', 'class', 'object', 'C', 'medium', 'Python'),
('Q27. What is None?', '0', 'False', 'Null value', 'Empty string', 'C', 'medium', 'Python'),
('Q28. Which converts string to int?', 'str()', 'int()', 'float()', 'eval()', 'B', 'medium', 'Python'),
('Q29. What is default file mode?', 'read', 'write', 'append', 'binary', 'A', 'medium', 'Python'),
('Q30. Which loop is best when iterations unknown?', 'for', 'while', 'do-while', 'foreach', 'B', 'medium', 'Python'),
('Q31. Which collection has unique values?', 'list', 'tuple', 'set', 'dict', 'C', 'medium', 'Python'),
('Q32. What is dict key property?', 'Duplicate allowed', 'Immutable', 'Mutable', 'Ordered only', 'B', 'medium', 'Python'),
('Q33. What does pass do?', 'Skip iteration', 'Exit loop', 'Do nothing', 'Raise error', 'C', 'medium', 'Python'),
('Q34. Which function sorts list?', 'sort()', 'sorted()', 'both A & B', 'order()', 'C', 'medium', 'Python'),
('Q35. What is __name__ == \"__main__\"?', 'Loop', 'Entry check', 'Decorator', 'Import rule', 'B', 'medium', 'Python'),

-- HARD (Q36–Q50)
('Q36. What is GIL?', 'Garbage collector', 'Global Interpreter Lock', 'Global Index List', 'None', 'B', 'hard', 'Python'),
('Q37. What is MRO?', 'Memory order', 'Method Resolution Order', 'Module Run Order', 'None', 'B', 'hard', 'Python'),
('Q38. What is decorator?', 'Design pattern', 'Function wrapper', 'Class', 'Module', 'B', 'hard', 'Python'),
('Q39. What is deep copy?', 'Reference copy', 'Value copy', 'Shallow copy', 'None', 'B', 'hard', 'Python'),
('Q40. What is monkey patching?', 'Runtime modification', 'Debugging', 'Testing', 'Compilation', 'A', 'hard', 'Python'),
('Q41. Which supports multiple inheritance?', 'Java', 'C', 'Python', 'HTML', 'C', 'hard', 'Python'),
('Q42. Which module supports threading?', 'process', 'threading', 'async', 'thread', 'B', 'hard', 'Python'),
('Q43. What is async/await?', 'Multithreading', 'Asynchronous programming', 'Loop', 'Generator', 'B', 'hard', 'Python'),
('Q44. Which is thread-safe?', 'List', 'Set', 'Dict', 'Queue', 'D', 'hard', 'Python'),
('Q45. What is pickle used for?', 'Encryption', 'Serialization', 'Compression', 'Hashing', 'B', 'hard', 'Python'),
('Q46. What is context manager?', 'Loop', 'Resource handler', 'Decorator', 'Exception', 'B', 'hard', 'Python'),
('Q47. Which keyword creates iterator?', 'iter', 'next', '__iter__', 'yield', 'D', 'hard', 'Python'),
('Q48. What is __slots__?', 'Memory optimization', 'Loop control', 'Decorator', 'Compiler flag', 'A', 'hard', 'Python'),
('Q49. Which improves performance?', 'Recursion', 'Memoization', 'Iteration', 'None', 'B', 'hard', 'Python'),
('Q50. What is garbage collection?', 'Manual memory free', 'Automatic memory management', 'Memory leak', 'None', 'B', 'hard', 'Python');

-- =====================================================
-- QuizMaster Complete Database Setup Script
-- This script creates all required tables and sample data
-- SAFE TO RUN: Uses IF NOT EXISTS - won't delete existing data
-- =====================================================

-- =====================================================
-- 1. CREATE USERS TABLE WITH ALL SECURITY COLUMNS
-- =====================================================

CREATE TABLE IF NOT EXISTS users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    full_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    failed_login_attempts INTEGER DEFAULT 0,
    account_locked BOOLEAN DEFAULT FALSE,
    locked_until TIMESTAMP,
    last_failed_login TIMESTAMP
);

-- =====================================================
-- 2. ADD MISSING COLUMNS TO EXISTING USERS TABLE
-- =====================================================

DO $$ 
BEGIN
    -- Add failed_login_attempts if missing
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name='users' AND column_name='failed_login_attempts'
    ) THEN
        ALTER TABLE users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
        RAISE NOTICE '✓ Added column: failed_login_attempts';
    ELSE
        RAISE NOTICE '- Column already exists: failed_login_attempts';
    END IF;
    
    -- Add account_locked if missing
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name='users' AND column_name='account_locked'
    ) THEN
        ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
        RAISE NOTICE '✓ Added column: account_locked';
    ELSE
        RAISE NOTICE '- Column already exists: account_locked';
    END IF;
    
    -- Add locked_until if missing
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name='users' AND column_name='locked_until'
    ) THEN
        ALTER TABLE users ADD COLUMN locked_until TIMESTAMP;
        RAISE NOTICE '✓ Added column: locked_until';
    ELSE
        RAISE NOTICE '- Column already exists: locked_until';
    END IF;
    
    -- Add last_failed_login if missing
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name='users' AND column_name='last_failed_login'
    ) THEN
        ALTER TABLE users ADD COLUMN last_failed_login TIMESTAMP;
        RAISE NOTICE '✓ Added column: last_failed_login';
    ELSE
        RAISE NOTICE '- Column already exists: last_failed_login';
    END IF;
END $$;

-- =====================================================
-- 3. CREATE QUESTIONS TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS questions (
    question_id SERIAL PRIMARY KEY,
    question_text TEXT NOT NULL,
    option_a VARCHAR(500) NOT NULL,
    option_b VARCHAR(500) NOT NULL,
    option_c VARCHAR(500) NOT NULL,
    option_d VARCHAR(500) NOT NULL,
    correct_answer CHAR(1) NOT NULL CHECK (correct_answer IN ('A', 'B', 'C', 'D')),
    difficulty VARCHAR(20) DEFAULT 'medium',
    category VARCHAR(50),
    explanation TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- 4. CREATE QUIZ ATTEMPTS TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS quiz_attempts (
    attempt_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id) ON DELETE CASCADE,
    score INTEGER NOT NULL,
    total_questions INTEGER NOT NULL,
    time_taken INTEGER,
    category VARCHAR(50),
    quiz_mode VARCHAR(20) DEFAULT 'standard',
    attempted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- 5. CREATE USER ANSWERS TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS user_answers (
    answer_id SERIAL PRIMARY KEY,
    attempt_id INTEGER REFERENCES quiz_attempts(attempt_id) ON DELETE CASCADE,
    question_id INTEGER REFERENCES questions(question_id) ON DELETE CASCADE,
    user_answer CHAR(1),
    is_correct BOOLEAN
);

-- =====================================================
-- 6. CREATE PASSWORD RESET LOG TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS password_reset_log (
    log_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id) ON DELETE CASCADE,
    reset_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    success BOOLEAN DEFAULT TRUE,
    reset_method VARCHAR(20) DEFAULT 'self_reset'
);

-- =====================================================
-- 7. CREATE INDEXES FOR PERFORMANCE
-- =====================================================

CREATE INDEX IF NOT EXISTS idx_users_username ON users(username);
CREATE INDEX IF NOT EXISTS idx_users_email ON users(email);
CREATE INDEX IF NOT EXISTS idx_users_account_locked ON users(account_locked) WHERE account_locked = TRUE;
CREATE INDEX IF NOT EXISTS idx_questions_category ON questions(category);
CREATE INDEX IF NOT EXISTS idx_questions_difficulty ON questions(difficulty);
CREATE INDEX IF NOT EXISTS idx_quiz_attempts_user ON quiz_attempts(user_id);
CREATE INDEX IF NOT EXISTS idx_quiz_attempts_category ON quiz_attempts(category);

-- =====================================================
-- 8. INSERT SAMPLE ADMIN USER (if not exists)
-- Password: Admin@123
-- =====================================================

INSERT INTO users (username, email, password_hash, full_name, is_admin)
SELECT 'admin', 'admin@quizmaster.com', 
       'scrypt:32768:8:1$6UKlh8TGm0QO25U2$c1d4e8f5a8e7c3b2e1f9d8c7b6a5e4d3c2b1a0f9e8d7c6b5a4e3d2c1b0a9f8e7d6c5b4a3e2d1c0b9a8f7e6d5c4b3a2e1d0c9b8a7e6d5c4b3a2e1',
       'System Administrator', TRUE
WHERE NOT EXISTS (
    SELECT 1 FROM users WHERE username = 'admin'
);

-- =====================================================
-- 9. INSERT SAMPLE QUESTIONS (if table is empty)
-- =====================================================

-- Only insert if questions table is empty
DO $$
BEGIN
    IF (SELECT COUNT(*) FROM questions) = 0 THEN
        -- Python Questions (Easy)
        INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, category) VALUES
        ('Which keyword is used to define a function in Python?', 'func', 'def', 'function', 'define', 'B', 'easy', 'Python'),
        ('What is the output of type([])?', 'list', '<class list>', '<class ''list''>', '[]', 'C', 'easy', 'Python'),
        ('Which data type is immutable?', 'List', 'Set', 'Dict', 'Tuple', 'D', 'easy', 'Python'),
        ('What does __init__() do?', 'Delete object', 'Initialize object', 'Stop execution', 'Create module', 'B', 'easy', 'Python'),
        ('Which keyword is used for generators?', 'return', 'yield', 'gen', 'lambda', 'B', 'easy', 'Python');

        -- Python Questions (Medium)
        INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, category) VALUES
        ('What is list comprehension?', 'Loop', 'Compact list creation', 'Sorting method', 'Function', 'B', 'medium', 'Python'),
        ('Which is mutable?', 'tuple', 'string', 'list', 'int', 'C', 'medium', 'Python'),
        ('What does global keyword do?', 'Creates variable', 'Deletes variable', 'Access global variable', 'Locks variable', 'C', 'medium', 'Python'),
        ('What is lambda?', 'Loop', 'Anonymous function', 'Class', 'Decorator', 'B', 'medium', 'Python'),
        ('Which statement handles exceptions?', 'try-except', 'catch', 'throw', 'error', 'A', 'medium', 'Python');

        -- DSA Questions (Easy)
        INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, category) VALUES
        ('Which data structure follows FIFO?', 'Stack', 'Queue', 'Tree', 'Graph', 'B', 'easy', 'DSA'),
        ('Which data structure follows LIFO?', 'Queue', 'Stack', 'Array', 'Tree', 'B', 'easy', 'DSA'),
        ('Binary search works on?', 'Any array', 'Sorted array', 'Linked list', 'Tree', 'B', 'easy', 'DSA'),
        ('Time complexity of linear search?', 'O(log n)', 'O(n)', 'O(1)', 'O(n log n)', 'B', 'easy', 'DSA'),
        ('Which DS uses nodes and pointers?', 'Array', 'Stack', 'Linked List', 'Queue', 'C', 'easy', 'DSA');

        -- DSA Questions (Medium)
        INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, category) VALUES
        ('Worst case time of quick sort?', 'O(n log n)', 'O(n)', 'O(n²)', 'O(log n)', 'C', 'medium', 'DSA'),
        ('Which DS is used in BFS?', 'Stack', 'Queue', 'Set', 'Array', 'B', 'medium', 'DSA'),
        ('Which sorting algorithm is stable?', 'Quick', 'Heap', 'Merge', 'Selection', 'C', 'medium', 'DSA'),
        ('Which DS is best for priority scheduling?', 'Stack', 'Queue', 'Heap', 'Array', 'C', 'medium', 'DSA'),
        ('Height of balanced binary tree?', 'O(n)', 'O(log n)', 'O(1)', 'O(n²)', 'B', 'medium', 'DSA');

        -- SQL Questions (Easy)
        INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, category) VALUES
        ('Which keyword retrieves data?', 'GET', 'SELECT', 'FETCH', 'RETRIEVE', 'B', 'easy', 'SQL'),
        ('Which clause filters rows?', 'FILTER', 'WHERE', 'HAVING', 'LIMIT', 'B', 'easy', 'SQL'),
        ('Which command adds data?', 'ADD', 'INSERT', 'PUT', 'APPEND', 'B', 'easy', 'SQL'),
        ('Which keyword removes duplicates?', 'UNIQUE', 'DISTINCT', 'DIFFERENT', 'REMOVE', 'B', 'easy', 'SQL'),
        ('Which join returns all matching rows?', 'LEFT', 'INNER', 'OUTER', 'FULL', 'B', 'easy', 'SQL');

        -- SQL Questions (Medium)
        INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, category) VALUES
        ('Which clause groups data?', 'GROUP BY', 'ORDER BY', 'SORT BY', 'AGGREGATE', 'A', 'medium', 'SQL'),
        ('Which function counts rows?', 'SUM()', 'COUNT()', 'TOTAL()', 'NUM()', 'B', 'medium', 'SQL'),
        ('Which constraint ensures uniqueness?', 'PRIMARY', 'UNIQUE', 'CHECK', 'FOREIGN', 'B', 'medium', 'SQL'),
        ('Which keyword sorts results?', 'SORT', 'ORDER BY', 'ARRANGE', 'ORGANIZE', 'B', 'medium', 'SQL'),
        ('Which join includes unmatched rows?', 'INNER', 'LEFT', 'CROSS', 'NATURAL', 'B', 'medium', 'SQL');

        -- General Knowledge Questions
        INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, category) VALUES
        ('What is the capital of France?', 'London', 'Berlin', 'Paris', 'Madrid', 'C', 'easy', 'Geography'),
        ('Which planet is known as the Red Planet?', 'Venus', 'Mars', 'Jupiter', 'Saturn', 'B', 'easy', 'Science'),
        ('Who painted the Mona Lisa?', 'Van Gogh', 'Picasso', 'Leonardo da Vinci', 'Michelangelo', 'C', 'medium', 'Art'),
        ('What is the largest ocean on Earth?', 'Atlantic', 'Indian', 'Arctic', 'Pacific', 'D', 'easy', 'Geography'),
        ('In which year did World War II end?', '1943', '1944', '1945', '1946', 'C', 'medium', 'History');

        RAISE NOTICE '✓ Sample questions inserted successfully';
    ELSE
        RAISE NOTICE '- Questions table already contains data, skipping sample insert';
    END IF;
END $$;

-- =====================================================
-- 10. VERIFICATION AND SUMMARY
-- =====================================================

DO $$
DECLARE
    user_count INTEGER;
    question_count INTEGER;
    table_count INTEGER;
BEGIN
    -- Count users
    SELECT COUNT(*) INTO user_count FROM users;
    
    -- Count questions
    SELECT COUNT(*) INTO question_count FROM questions;
    
    -- Count tables
    SELECT COUNT(*) INTO table_count
    FROM information_schema.tables
    WHERE table_schema = 'public'
    AND table_name IN ('users', 'questions', 'quiz_attempts', 'user_answers', 'password_reset_log');
    
    RAISE NOTICE '';
    RAISE NOTICE '═══════════════════════════════════════════════════════';
    RAISE NOTICE '        DATABASE SETUP COMPLETED SUCCESSFULLY!';
    RAISE NOTICE '═══════════════════════════════════════════════════════';
    RAISE NOTICE 'Tables created: % / 5', table_count;
    RAISE NOTICE 'Users in database: %', user_count;
    RAISE NOTICE 'Questions in database: %', question_count;
    RAISE NOTICE '';
    RAISE NOTICE 'Default Admin Account:';
    RAISE NOTICE '  Username: admin';
    RAISE NOTICE '  Password: Admin@123';
    RAISE NOTICE '';
    RAISE NOTICE 'You can now start the Flask application!';
    RAISE NOTICE '═══════════════════════════════════════════════════════';
END $$;

-- =====================================================
-- FIX: Add missing explanation column to questions table
-- =====================================================

-- Add explanation column if it doesn't exist
DO $$ 
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name='questions' AND column_name='explanation'
    ) THEN
        ALTER TABLE questions ADD COLUMN explanation TEXT;
        RAISE NOTICE '✓ Added column: explanation';
    ELSE
        RAISE NOTICE '- Column already exists: explanation';
    END IF;
END $$;

-- Update existing questions with sample explanations where missing
UPDATE questions 
SET explanation = CASE 
    WHEN explanation IS NULL OR explanation = '' THEN 
        'This is the correct answer based on the fundamental concepts of ' || category || '.'
    ELSE explanation
END
WHERE category IS NOT NULL;

-- Verify the fix
SELECT 
    column_name, 
    data_type, 
    is_nullable
FROM information_schema.columns
WHERE table_name = 'questions'
ORDER BY ordinal_position;

RAISE NOTICE '✓ Database migration completed successfully!';