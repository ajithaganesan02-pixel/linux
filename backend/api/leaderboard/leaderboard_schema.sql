-- ============================================================
-- LEADERBOARD SCHEMA IMPROVEMENTS
-- Run these on your existing PostgreSQL database
-- ============================================================

-- 1. Add XP, streak, and badge columns to users table
ALTER TABLE users
    ADD COLUMN IF NOT EXISTS total_xp          INTEGER   DEFAULT 0,
    ADD COLUMN IF NOT EXISTS current_streak    INTEGER   DEFAULT 0,
    ADD COLUMN IF NOT EXISTS longest_streak    INTEGER   DEFAULT 0,
    ADD COLUMN IF NOT EXISTS last_quiz_date    DATE,
    ADD COLUMN IF NOT EXISTS badge             VARCHAR(20) DEFAULT 'newcomer';
    -- badge values: newcomer | bronze | silver | gold | platinum | legend

-- 2. Add category column to quiz_attempts if not already present
ALTER TABLE quiz_attempts
    ADD COLUMN IF NOT EXISTS category VARCHAR(100) DEFAULT 'General';

-- 3. Leaderboard cache table (avoids heavy DB load on every request)
CREATE TABLE IF NOT EXISTS leaderboard_cache (
    id              SERIAL PRIMARY KEY,
    cache_key       VARCHAR(100) UNIQUE NOT NULL,  -- e.g. 'global', 'weekly', 'category_python'
    cache_data      JSONB NOT NULL,
    computed_at     TIMESTAMP DEFAULT NOW(),
    expires_at      TIMESTAMP DEFAULT NOW() + INTERVAL '30 seconds'
);

-- 4. XP log for anti-cheat and audit trail
CREATE TABLE IF NOT EXISTS xp_log (
    id          SERIAL PRIMARY KEY,
    user_id     INTEGER REFERENCES users(user_id),
    xp_gained   INTEGER NOT NULL,
    reason      VARCHAR(100),  -- 'quiz_complete', 'streak_bonus', 'perfect_score'
    attempt_id  INTEGER REFERENCES quiz_attempts(attempt_id),
    created_at  TIMESTAMP DEFAULT NOW()
);

-- ============================================================
-- INDEXES for leaderboard query performance
-- ============================================================
CREATE INDEX IF NOT EXISTS idx_quiz_attempts_user_id    ON quiz_attempts(user_id);
CREATE INDEX IF NOT EXISTS idx_quiz_attempts_category   ON quiz_attempts(category);
CREATE INDEX IF NOT EXISTS idx_quiz_attempts_attempted_at ON quiz_attempts(attempted_at DESC);
CREATE INDEX IF NOT EXISTS idx_quiz_attempts_score      ON quiz_attempts(score DESC);
CREATE INDEX IF NOT EXISTS idx_users_total_xp           ON users(total_xp DESC);
CREATE INDEX IF NOT EXISTS idx_leaderboard_cache_key    ON leaderboard_cache(cache_key);
CREATE INDEX IF NOT EXISTS idx_leaderboard_cache_expires ON leaderboard_cache(expires_at);

-- ============================================================
-- MASTER LEADERBOARD VIEW (global, all-time)
-- Uses RANK() window function — most accurate ranking
-- ============================================================
CREATE OR REPLACE VIEW vw_leaderboard_global AS
SELECT
    u.user_id,
    u.username,
    u.full_name,
    u.badge,
    u.current_streak,
    u.total_xp,
    COUNT(qa.attempt_id)                                          AS quizzes_completed,
    SUM(qa.score)                                                 AS total_score,
    SUM(qa.total_questions)                                       AS total_questions,
    ROUND(
        SUM(qa.score)::DECIMAL / NULLIF(SUM(qa.total_questions), 0) * 100,
        2
    )                                                             AS accuracy,
    ROUND(AVG(qa.time_taken), 0)                                  AS avg_time_seconds,
    MAX(qa.attempted_at)                                          AS last_active,
    RANK() OVER (
        ORDER BY
            SUM(qa.score)       DESC,
            ROUND(SUM(qa.score)::DECIMAL / NULLIF(SUM(qa.total_questions),0)*100,2) DESC,
            COUNT(qa.attempt_id) DESC,
            AVG(qa.time_taken)  ASC
    )                                                             AS rank
FROM users u
JOIN quiz_attempts qa ON u.user_id = qa.user_id
GROUP BY u.user_id, u.username, u.full_name, u.badge, u.current_streak, u.total_xp;

-- ============================================================
-- WEEKLY LEADERBOARD VIEW
-- ============================================================
CREATE OR REPLACE VIEW vw_leaderboard_weekly AS
SELECT
    u.user_id,
    u.username,
    u.full_name,
    u.badge,
    COUNT(qa.attempt_id)                                          AS quizzes_completed,
    SUM(qa.score)                                                 AS total_score,
    SUM(qa.total_questions)                                       AS total_questions,
    ROUND(
        SUM(qa.score)::DECIMAL / NULLIF(SUM(qa.total_questions), 0) * 100,
        2
    )                                                             AS accuracy,
    RANK() OVER (
        ORDER BY SUM(qa.score) DESC,
        ROUND(SUM(qa.score)::DECIMAL / NULLIF(SUM(qa.total_questions),0)*100,2) DESC
    )                                                             AS rank
FROM users u
JOIN quiz_attempts qa ON u.user_id = qa.user_id
WHERE qa.attempted_at >= DATE_TRUNC('week', NOW())
GROUP BY u.user_id, u.username, u.full_name, u.badge;

-- ============================================================
-- MONTHLY LEADERBOARD VIEW
-- ============================================================
CREATE OR REPLACE VIEW vw_leaderboard_monthly AS
SELECT
    u.user_id,
    u.username,
    u.full_name,
    u.badge,
    COUNT(qa.attempt_id)                                          AS quizzes_completed,
    SUM(qa.score)                                                 AS total_score,
    SUM(qa.total_questions)                                       AS total_questions,
    ROUND(
        SUM(qa.score)::DECIMAL / NULLIF(SUM(qa.total_questions), 0) * 100,
        2
    )                                                             AS accuracy,
    RANK() OVER (
        ORDER BY SUM(qa.score) DESC,
        ROUND(SUM(qa.score)::DECIMAL / NULLIF(SUM(qa.total_questions),0)*100,2) DESC
    )                                                             AS rank
FROM users u
JOIN quiz_attempts qa ON u.user_id = qa.user_id
WHERE qa.attempted_at >= DATE_TRUNC('month', NOW())
GROUP BY u.user_id, u.username, u.full_name, u.badge;

-- ============================================================
-- FUNCTION: Update XP and badge after each quiz attempt
-- Call this from your submit_quiz route after saving attempt
-- ============================================================
CREATE OR REPLACE FUNCTION update_user_xp_and_badge(
    p_user_id    INTEGER,
    p_attempt_id INTEGER,
    p_score      INTEGER,
    p_total      INTEGER,
    p_time_taken INTEGER
) RETURNS VOID AS $$
DECLARE
    v_xp_gained    INTEGER := 0;
    v_accuracy     DECIMAL;
    v_last_date    DATE;
    v_new_streak   INTEGER;
    v_new_badge    VARCHAR(20);
    v_total_xp     INTEGER;
BEGIN
    v_accuracy := (p_score::DECIMAL / NULLIF(p_total, 0)) * 100;

    -- Base XP: 10 per correct answer
    v_xp_gained := p_score * 10;

    -- Accuracy bonus
    IF v_accuracy = 100 THEN v_xp_gained := v_xp_gained + 50;   -- Perfect score
    ELSIF v_accuracy >= 80 THEN v_xp_gained := v_xp_gained + 20;
    ELSIF v_accuracy >= 60 THEN v_xp_gained := v_xp_gained + 10;
    END IF;

    -- Speed bonus (under 60 seconds for full quiz)
    IF p_time_taken < 60 THEN v_xp_gained := v_xp_gained + 15; END IF;

    -- Streak logic
    SELECT last_quiz_date, current_streak
    INTO   v_last_date, v_new_streak
    FROM   users WHERE user_id = p_user_id;

    IF v_last_date = CURRENT_DATE - 1 THEN
        v_new_streak := v_new_streak + 1;               -- Consecutive day
        v_xp_gained  := v_xp_gained + (v_new_streak * 5); -- Streak bonus
    ELSIF v_last_date = CURRENT_DATE THEN
        NULL;                                            -- Same day, keep streak
    ELSE
        v_new_streak := 1;                               -- Streak broken
    END IF;

    -- Update user record
    UPDATE users
    SET total_xp       = total_xp + v_xp_gained,
        current_streak = v_new_streak,
        longest_streak = GREATEST(longest_streak, v_new_streak),
        last_quiz_date = CURRENT_DATE
    WHERE user_id = p_user_id
    RETURNING total_xp INTO v_total_xp;

    -- Badge assignment based on total XP
    IF    v_total_xp >= 10000 THEN v_new_badge := 'legend';
    ELSIF v_total_xp >= 5000  THEN v_new_badge := 'platinum';
    ELSIF v_total_xp >= 2000  THEN v_new_badge := 'gold';
    ELSIF v_total_xp >= 500   THEN v_new_badge := 'silver';
    ELSIF v_total_xp >= 100   THEN v_new_badge := 'bronze';
    ELSE                           v_new_badge := 'newcomer';
    END IF;

    UPDATE users SET badge = v_new_badge WHERE user_id = p_user_id;

    -- Log XP
    INSERT INTO xp_log(user_id, xp_gained, reason, attempt_id)
    VALUES (p_user_id, v_xp_gained, 'quiz_complete', p_attempt_id);
END;
$$ LANGUAGE plpgsql;