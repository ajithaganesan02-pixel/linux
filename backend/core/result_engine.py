from cache.leaderboard_cache import invalidate_leaderboard
from core.badge_engine import check_badges
from core.rank_engine import get_rank_change, update_rank
from core.xp_calculator import calculate_xp


def process_submission(conn, user_id, attempt_id, answers, time_taken):
    """
    Single authoritative function called by submit handlers.

    `answers` must be a list of dicts:
        [{'question_id': 1, 'selected_option': 'A'}, ...]

    Returns a result dict that callers can return as JSON or push over a socket.
    """
    cur = conn.cursor()

    # ── 1. Server-side score calculation (never trust client) ─────────────────
    question_ids = [a["question_id"] for a in answers]

    cur.execute(
        """
        SELECT question_id, correct_answer, difficulty
        FROM questions
        WHERE question_id = ANY(%s)
        """,
        (question_ids,),
    )
    question_map = {
        row[0]: {"correct_answer": row[1], "difficulty": row[2]} for row in cur.fetchall()
    }

    score = 0
    detailed_results = []

    for answer in answers:
        q = question_map.get(answer["question_id"])
        if not q:
            continue
        is_correct = (
            str(answer.get("selected_option", "")).strip().upper()
            == str(q["correct_answer"]).strip().upper()
        )
        if is_correct:
            score += 1
        detailed_results.append(
            {
                "question_id": answer["question_id"],
                "is_correct": is_correct,
                "difficulty": q["difficulty"],
            }
        )

    total = len(detailed_results)
    percentage = round((score / total) * 100, 1) if total else 0

    # ── 2. XP calculation ─────────────────────────────────────────────────────
    xp_earned = calculate_xp(score, total, time_taken, detailed_results)

    # ── 3. Snapshot old rank ──────────────────────────────────────────────────
    cur.execute(
        """
        SELECT current_streak, total_xp, rank_position
        FROM user_stats WHERE user_id = %s
        """,
        (user_id,),
    )
    old_row = cur.fetchone()
    old_rank = old_row[2] if old_row else None

    # ── 4. Atomic XP + streak upsert (preserves same-day streak) ──────────────
    cur.execute(
        """
        INSERT INTO user_stats (user_id, total_xp, current_streak, last_quiz_date)
        VALUES (
            %s,
            %s,
            CASE
                WHEN (SELECT last_quiz_date FROM user_stats WHERE user_id = %s) = CURRENT_DATE
                    THEN COALESCE((SELECT current_streak FROM user_stats WHERE user_id = %s), 1)
                WHEN (SELECT last_quiz_date FROM user_stats WHERE user_id = %s) = CURRENT_DATE - 1
                    THEN COALESCE((SELECT current_streak FROM user_stats WHERE user_id = %s), 0) + 1
                ELSE 1
            END,
            CURRENT_DATE
        )
        ON CONFLICT (user_id) DO UPDATE SET
            total_xp       = user_stats.total_xp + EXCLUDED.total_xp,
            current_streak = EXCLUDED.current_streak,
            last_quiz_date = EXCLUDED.last_quiz_date
        """,
        (user_id, xp_earned, user_id, user_id, user_id, user_id),
    )

    # ── 5. Recalculate ranks only when XP changed ─────────────────────────────
    if xp_earned > 0:
        update_rank(cur, user_id)

    # ── 6. Fetch new stats ────────────────────────────────────────────────────
    cur.execute(
        """
        SELECT current_streak, total_xp, rank_position,
               (SELECT COUNT(*) FROM quiz_attempts WHERE user_id = %s) AS total_attempts
        FROM user_stats WHERE user_id = %s
        """,
        (user_id, user_id),
    )
    new_row = cur.fetchone()
    new_rank = new_row[2] if new_row else None
    new_xp = new_row[1] if new_row else 0

    # ── 7. Update attempt record ──────────────────────────────────────────────
    cur.execute(
        """
        UPDATE quiz_attempts
        SET score = %s, total_questions = %s, percentage = %s,
            time_taken = %s, completed_at = NOW()
        WHERE attempt_id = %s
        """,
        (score, total, percentage, time_taken, attempt_id),
    )

    # ── 8. Badge check (including avg_time_per_q for Speed Demon) ─────────────
    avg_time_per_q = (time_taken / total) if (time_taken is not None and total > 0) else 999
    badge_stats = {
        "current_streak": new_row[0] if new_row else 0,
        "total_xp": new_xp,
        "rank_position": new_rank,
        "total_attempts": new_row[3] if (new_row and len(new_row) > 3) else 0,
        "avg_time_per_q": avg_time_per_q,
    }
    new_badges = check_badges(cur, user_id, score, percentage, badge_stats, total=total)

    conn.commit()

    # ── 9. Bust the leaderboard cache ─────────────────────────────────────────
    invalidate_leaderboard()

    rank_change = get_rank_change(old_rank, new_rank)

    return {
        "score": score,
        "total": total,
        "percentage": percentage,
        "xp_earned": xp_earned,
        "new_xp": new_xp,
        "new_rank": new_rank,
        "rank_change": rank_change,
        "new_badges": new_badges,
        "attempt_id": attempt_id,
    }
