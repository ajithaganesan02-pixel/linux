"""
cache/leaderboard_cache.py
──────────────────────────────────────────────────────────────────────────────
In-process leaderboard cache.

• Falls back gracefully when the DB is missing user_stats or xp columns —
  the leaderboard will still show data from quiz_attempts.
• Thread-safe (uses a lock so concurrent requests don't race).
• get_leaderboard(user_id)  → dict with top10 + user's own row
• invalidate_leaderboard()  → bust the cache so next call recomputes
• get_last_updated()        → unix timestamp of last successful computation
──────────────────────────────────────────────────────────────────────────────
"""

import threading
import time
import traceback
from psycopg2.extras import RealDictCursor

# ── Module-level cache state ──────────────────────────────────────────────────
_lock         = threading.Lock()
_cache        = {}           # cache_key → {'data': ..., 'expires': unix_ts}
_last_updated = 0.0          # unix timestamp of last successful DB hit
TTL_SECONDS   = 30           # cache lives 30 s before a fresh DB query


# ── Badge emoji map (keep in sync with leaderboard_data.py) ──────────────────
BADGE_EMOJI = {
    'legend':   '👑',
    'platinum': '💎',
    'gold':     '🥇',
    'silver':   '🥈',
    'bronze':   '🥉',
    'newcomer': '🌱',
}


# ── Internal helpers ──────────────────────────────────────────────────────────

def _cache_key(period: str, category: str, user_id) -> str:
    return f"{period}|{category}|{user_id}"


def _is_fresh(key: str) -> bool:
    entry = _cache.get(key)
    return entry is not None and entry['expires'] > time.time()


def _serialize(row: dict, current_user_id) -> dict:
    """Convert a psycopg2 RealDict row to a JSON-safe dict."""
    last_active = row.get('last_active')
    badge       = row.get('badge') or 'newcomer'
    return {
        'rank':              int(row.get('rank') or row.get('rank_position') or 0),
        'rank_position':     int(row.get('rank') or row.get('rank_position') or 0),
        'user_id':           row.get('user_id'),
        'username':          row.get('username', ''),
        'full_name':         row.get('full_name') or '',
        'badge':             badge,
        'badge_emoji':       BADGE_EMOJI.get(badge, '🌱'),
        'current_streak':    int(row.get('current_streak') or 0),
        'total_xp':          int(row.get('total_xp') or 0),
        'quizzes_completed': int(row.get('quizzes_completed') or 0),
        'total_score':       int(row.get('total_score') or 0),
        'total_questions':   int(row.get('total_questions') or 0),
        'accuracy':          float(row.get('accuracy') or 0),
        'avg_time_seconds':  int(row.get('avg_time_seconds') or 0),
        'last_active':       last_active.isoformat() if last_active else None,
        'is_current_user':   (row.get('user_id') == current_user_id),
    }


def _period_clause(period: str) -> str:
    if period == 'weekly':
        return "AND qa.attempted_at >= DATE_TRUNC('week', NOW())"
    if period == 'monthly':
        return "AND qa.attempted_at >= DATE_TRUNC('month', NOW())"
    return ''


def _fetch_from_db(period: str, category: str, user_id) -> dict:
    """
    Run the leaderboard query directly.  Works whether or not the users
    table has total_xp / badge / current_streak columns (uses COALESCE).
    """
    from core.config import get_db_connection

    conn = get_db_connection()
    cur  = conn.cursor(cursor_factory=RealDictCursor)

    period_sql   = _period_clause(period)
    cat_sql      = "AND qa.category = %(cat)s" if category != 'all' else ''
    params       = {'cat': category} if category != 'all' else {}

    # ── Main ranking query ────────────────────────────────────────────────────
    # Uses COALESCE so it works even if total_xp / badge / current_streak
    # columns were not yet added to the users table.
    sql = f"""
        WITH ranked AS (
            SELECT
                u.user_id,
                u.username,
                u.full_name,
                COALESCE(u.badge, 'newcomer')            AS badge,
                COALESCE(u.current_streak, 0)            AS current_streak,
                COALESCE(u.total_xp, 0)                  AS total_xp,
                COUNT(qa.attempt_id)                     AS quizzes_completed,
                SUM(qa.score)                            AS total_score,
                SUM(qa.total_questions)                  AS total_questions,
                ROUND(
                    SUM(qa.score)::DECIMAL
                    / NULLIF(SUM(qa.total_questions), 0) * 100, 2
                )                                        AS accuracy,
                ROUND(AVG(qa.time_taken), 0)             AS avg_time_seconds,
                MAX(qa.attempted_at)                     AS last_active,
                RANK() OVER (
                    ORDER BY
                        SUM(qa.score) DESC,
                        ROUND(SUM(qa.score)::DECIMAL
                              / NULLIF(SUM(qa.total_questions),0)*100,2) DESC,
                        COUNT(qa.attempt_id) DESC,
                        AVG(qa.time_taken)   ASC
                )                                        AS rank
            FROM users u
            JOIN quiz_attempts qa ON u.user_id = qa.user_id
            WHERE 1=1
              {period_sql}
              {cat_sql}
            GROUP BY
                u.user_id, u.username, u.full_name,
                u.badge, u.current_streak, u.total_xp
        )
        SELECT * FROM ranked ORDER BY rank ASC LIMIT 100
    """

    cur.execute(sql, params)
    rows = cur.fetchall()

    all_users   = [_serialize(r, user_id) for r in rows]
    top10       = all_users[:10]
    total_users = len(all_users)

    # ── Current user's own row ────────────────────────────────────────────────
    current_user_data = None
    if user_id:
        for u in all_users:
            if u['user_id'] == user_id:
                current_user_data = u
                break
        # If user has no attempts in the period, look them up with rank = None
        if current_user_data is None:
            cur.execute("""
                SELECT user_id, username, full_name,
                       COALESCE(badge, 'newcomer')       AS badge,
                       COALESCE(current_streak, 0)       AS current_streak,
                       COALESCE(total_xp, 0)             AS total_xp
                FROM users WHERE user_id = %(uid)s
            """, {'uid': user_id})
            urow = cur.fetchone()
            if urow:
                current_user_data = {
                    **_serialize(urow, user_id),
                    'rank': None, 'rank_position': None,
                    'quizzes_completed': 0, 'total_score': 0,
                    'total_questions': 0, 'accuracy': 0,
                }

    cur.close()
    conn.close()

    return {
        'top10':             top10,
        'all_users':         all_users,
        'top_users':         top10,          # legacy key for old frontends
        'total_users':       total_users,
        'current_user_data': current_user_data,
        # For leaderboard.js transport compatibility:
        'user_row':          current_user_data,
    }


# ── Public API ────────────────────────────────────────────────────────────────

def get_leaderboard(user_id, period: str = 'all', category: str = 'all') -> dict:
    """
    Returns leaderboard data.  Serves from in-process cache when fresh.
    Thread-safe.
    """
    global _last_updated

    key = _cache_key(period, category, user_id)

    with _lock:
        if _is_fresh(key):
            return _cache[key]['data']

    # Fetch outside the lock so we don't block other threads for too long
    try:
        data = _fetch_from_db(period, category, user_id)
    except Exception as e:
        print(f"[leaderboard_cache] DB error: {e}")
        traceback.print_exc()
        # Return stale data if we have it, rather than an empty response
        stale = _cache.get(key)
        if stale:
            return stale['data']
        return {
            'top10': [], 'all_users': [], 'top_users': [],
            'total_users': 0, 'current_user_data': None, 'user_row': None
        }

    with _lock:
        _cache[key] = {
            'data':    data,
            'expires': time.time() + TTL_SECONDS
        }
        _last_updated = time.time()

    return data


def invalidate_leaderboard():
    """
    Bust the entire cache so the next poll definitely hits the DB.
    Called by award_xp_after_quiz after every quiz submission.
    """
    global _cache, _last_updated
    with _lock:
        _cache.clear()
        # Keep _last_updated as-is so the `since` check in the API
        # correctly detects the change.
        _last_updated = time.time()


def get_last_updated() -> float:
    """Return the unix timestamp of when the cache was last refreshed."""
    return _last_updated