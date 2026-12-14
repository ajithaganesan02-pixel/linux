# # core/result_engine.py

# from core.xp_calculator import calculate_xp
# from core.rank_engine import update_rank, get_rank_change
# from core.badge_engine import check_badges
# from cache.leaderboard_cache import invalidate_leaderboard

# def process_submission(conn, user_id, attempt_id, answers, time_taken):
#     """
#     Single function called by both HTTP submit and WebSocket submit.
#     Returns a result dict the caller can push or return as JSON.
#     """
#     cur = conn.cursor()

#     # 1. Score calculation (server-side only — never trust client scores)
#     cur.execute("""
#         SELECT q.question_id, q.correct_answer, q.difficulty
#         FROM questions q
#         WHERE q.question_id = ANY(%s)
#     """, ([a['question_id'] for a in answers],))
#     questions = {row[0]: row for row in cur.fetchall()}

#     score = 0
#     detailed_results = []
#     for answer in answers:
#         q = questions.get(answer['question_id'])
#         if not q:
#             continue
#         is_correct = answer['selected_option'] == q[1]  # q[1] = correct_answer
#         if is_correct:
#             score += 1
#         detailed_results.append({
#             'question_id': answer['question_id'],
#             'is_correct': is_correct,
#             'difficulty': q[2]
#         })

#     total = len(answers)
#     percentage = round((score / total) * 100, 1) if total else 0

#     # 2. XP calculation (performance-weighted)
#     xp_earned = calculate_xp(score, total, time_taken, detailed_results)

#     # 3. Fetch old rank before update
#     cur.execute("""
#         SELECT rank_position, total_xp, current_streak
#         FROM user_stats WHERE user_id = %s
#     """, (user_id,))
#     old_stats = cur.fetchone() or (None, 0, 0)
#     old_rank = old_stats[0]

#     # 4. Atomic stats update
#     cur.execute("""
#         INSERT INTO user_stats (user_id, total_xp, current_streak, last_quiz_date)
#         VALUES (%s, %s,
#             CASE WHEN last_quiz_date = CURRENT_DATE - 1 THEN current_streak + 1 ELSE 1 END,
#             CURRENT_DATE)
#         ON CONFLICT (user_id) DO UPDATE SET
#             total_xp = user_stats.total_xp + EXCLUDED.total_xp,
#             current_streak = EXCLUDED.current_streak,
#             last_quiz_date = EXCLUDED.last_quiz_date
#     """, (user_id, xp_earned))

#     # 5. Recalculate rank (dense rank by total_xp)
#     cur.execute("""
#         UPDATE user_stats us
#         SET rank_position = sub.new_rank
#         FROM (
#             SELECT user_id,
#                    DENSE_RANK() OVER (ORDER BY total_xp DESC) AS new_rank
#             FROM user_stats
#         ) sub
#         WHERE us.user_id = sub.user_id
#     """)

#     # 6. Fetch new rank
#     cur.execute("SELECT rank_position, total_xp FROM user_stats WHERE user_id = %s", (user_id,))
#     new_stats = cur.fetchone()
#     new_rank = new_stats[0]
#     new_xp = new_stats[1]

#     # 7. Save attempt
#     cur.execute("""
#         UPDATE quiz_attempts
#         SET score = %s, total_questions = %s, percentage = %s,
#             time_taken = %s, completed_at = NOW()
#         WHERE attempt_id = %s
#     """, (score, total, percentage, time_taken, attempt_id))

#     # 8. Check badges
#     new_badges = check_badges(cur, user_id, score, percentage, new_stats)

#     conn.commit()

#     # 9. Invalidate leaderboard cache so next poll/push is fresh
#     invalidate_leaderboard()

#     rank_change = get_rank_change(old_rank, new_rank)  # returns +3, -1, 0, 'new'

#     return {
#         'score': score,
#         'total': total,
#         'percentage': percentage,
#         'xp_earned': xp_earned,
#         'new_xp': new_xp,
#         'new_rank': new_rank,
#         'rank_change': rank_change,
#         'new_badges': new_badges,
#         'attempt_id': attempt_id
#     }


from datetime import datetime
from core.xp_calculator import calculate_xp
from core.rank_engine import update_rank, get_rank_change
from core.badge_engine import check_badges
from cache.leaderboard_cache import invalidate_leaderboard


def process_submission(conn, user_id, attempt_id, answers, time_taken):
    """
    Single authoritative function called by BOTH submit_quiz (HTTP) and
    any future WebSocket submit handler.

    `answers` must be a list of dicts:
        [{'question_id': 1, 'selected_option': 'A'}, ...]

    Returns a result dict that callers can return as JSON or push over a socket.
    """
    cur = conn.cursor()

    # ── 1. Server-side score calculation (never trust client) ─────────────────
    question_ids = [a['question_id'] for a in answers]

    cur.execute("""
        SELECT question_id, correct_answer, difficulty
        FROM questions
        WHERE question_id = ANY(%s)
    """, (question_ids,))
    question_map = {row[0]: {'correct_answer': row[1], 'difficulty': row[2]}
                    for row in cur.fetchall()}

    score            = 0
    detailed_results = []

    for answer in answers:
        q = question_map.get(answer['question_id'])
        if not q:
            continue
        is_correct = (answer.get('selected_option', '').upper() ==
                      q['correct_answer'].upper())
        if is_correct:
            score += 1
        detailed_results.append({
            'question_id': answer['question_id'],
            'is_correct':  is_correct,
            'difficulty':  q['difficulty']
        })

    total      = len(detailed_results)
    percentage = round((score / total) * 100, 1) if total else 0

    # ── 2. XP calculation ─────────────────────────────────────────────────────
    xp_earned = calculate_xp(score, total, time_taken, detailed_results)

    # ── 3. Snapshot old rank ──────────────────────────────────────────────────
    cur.execute("""
        SELECT current_streak, total_xp, rank_position
        FROM user_stats WHERE user_id = %s
    """, (user_id,))
    old_row  = cur.fetchone()
    old_rank = old_row[2] if old_row else None

    # ── 4. Atomic XP + streak upsert ─────────────────────────────────────────
    cur.execute("""
        INSERT INTO user_stats (user_id, total_xp, current_streak, last_quiz_date)
        VALUES (
            %s,
            %s,
            CASE WHEN (
                SELECT last_quiz_date FROM user_stats WHERE user_id = %s
            ) = CURRENT_DATE - 1 THEN
                COALESCE((SELECT current_streak FROM user_stats WHERE user_id = %s), 0) + 1
            ELSE 1 END,
            CURRENT_DATE
        )
        ON CONFLICT (user_id) DO UPDATE SET
            total_xp       = user_stats.total_xp + EXCLUDED.total_xp,
            current_streak = EXCLUDED.current_streak,
            last_quiz_date = EXCLUDED.last_quiz_date
    """, (user_id, xp_earned, user_id, user_id))

    # ── 5. Recalculate all ranks ──────────────────────────────────────────────
    update_rank(cur, user_id)

    # ── 6. Fetch new stats ────────────────────────────────────────────────────
    cur.execute("""
        SELECT current_streak, total_xp, rank_position,
               (SELECT COUNT(*) FROM quiz_attempts WHERE user_id = %s) AS total_attempts
        FROM user_stats WHERE user_id = %s
    """, (user_id, user_id))
    new_row  = cur.fetchone()
    new_rank = new_row[2] if new_row else None
    new_xp   = new_row[1] if new_row else 0

    # ── 7. Update attempt record ──────────────────────────────────────────────
    cur.execute("""
        UPDATE quiz_attempts
        SET score = %s, total_questions = %s, percentage = %s,
            time_taken = %s, completed_at = NOW()
        WHERE attempt_id = %s
    """, (score, total, percentage, time_taken, attempt_id))

    # ── 8. Badge check ────────────────────────────────────────────────────────
    new_badges = check_badges(cur, user_id, score, percentage, new_row or [])

    conn.commit()

    # ── 9. Bust the leaderboard cache ─────────────────────────────────────────
    invalidate_leaderboard()

    rank_change = get_rank_change(old_rank, new_rank)

    return {
        'score':       score,
        'total':       total,
        'percentage':  percentage,
        'xp_earned':   xp_earned,
        'new_xp':      new_xp,
        'new_rank':    new_rank,
        'rank_change': rank_change,
        'new_badges':  new_badges,
        'attempt_id':  attempt_id
    }