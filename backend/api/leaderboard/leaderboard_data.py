# # # from flask import Blueprint, request, jsonify
# # # from psycopg2.extras import RealDictCursor
# # # import traceback
# # # from core.config import get_db_connection

# # # leaderboard_bp = Blueprint('leaderboard', __name__)


# # # @leaderboard_bp.route('/api/leaderboard')
# # # def get_leaderboard():
# # #     """Get leaderboard data"""
# # #     try:
# # #         category = request.args.get('category', 'all')

# # #         conn = get_db_connection()
# # #         cur  = conn.cursor(cursor_factory=RealDictCursor)

# # #         if category == 'all':
# # #             cur.execute('''
# # #                 SELECT u.username, u.full_name, qa.score, qa.total_questions,
# # #                        qa.time_taken, qa.attempted_at, qa.category,
# # #                        ROUND((qa.score::DECIMAL / qa.total_questions) * 100, 2) as percentage
# # #                 FROM quiz_attempts qa
# # #                 JOIN users u ON qa.user_id = u.user_id
# # #                 ORDER BY percentage DESC, time_taken ASC
# # #                 LIMIT 100
# # #             ''')
# # #         else:
# # #             cur.execute('''
# # #                 SELECT u.username, u.full_name, qa.score, qa.total_questions,
# # #                        qa.time_taken, qa.attempted_at, qa.category,
# # #                        ROUND((qa.score::DECIMAL / qa.total_questions) * 100, 2) as percentage
# # #                 FROM quiz_attempts qa
# # #                 JOIN users u ON qa.user_id = u.user_id
# # #                 WHERE qa.category = %s
# # #                 ORDER BY percentage DESC, time_taken ASC
# # #                 LIMIT 100
# # #             ''', (category,))

# # #         entries = cur.fetchall()
# # #         cur.close(); conn.close()

# # #         return jsonify(entries)

# # #     except Exception as e:
# # #         print(f"Error in get_leaderboard: {str(e)}")
# # #         traceback.print_exc()
# # #         return jsonify({'error': str(e)}), 500

# # """
# # leaderboard_data.py  — Drop-in replacement for your existing file
# # Path: backend/api/leaderboard/leaderboard_data.py

# # Supports:
# #   GET /api/leaderboard                        → global all-time
# #   GET /api/leaderboard?period=weekly          → this week
# #   GET /api/leaderboard?period=monthly         → this month
# #   GET /api/leaderboard?category=python        → category filter
# #   GET /api/leaderboard?period=weekly&category=python
# #   GET /api/leaderboard/me                     → current user rank card
# # """

# # from flask import Blueprint, request, jsonify, session
# # from psycopg2.extras import RealDictCursor
# # import traceback
# # import json
# # from datetime import datetime
# # from core.config import get_db_connection

# # leaderboard_bp = Blueprint('leaderboard', __name__)

# # # ── Helpers ────────────────────────────────────────────────────────────────────

# # BADGE_EMOJI = {
# #     'legend':   '👑',
# #     'platinum': '💎',
# #     'gold':     '🥇',
# #     'silver':   '🥈',
# #     'bronze':   '🥉',
# #     'newcomer': '🌱',
# # }

# # def _period_filter(period: str) -> str:
# #     """Return SQL WHERE clause fragment for time period."""
# #     if period == 'weekly':
# #         return "AND qa.attempted_at >= DATE_TRUNC('week', NOW())"
# #     if period == 'monthly':
# #         return "AND qa.attempted_at >= DATE_TRUNC('month', NOW())"
# #     return ''   # all-time — no filter


# # def _build_leaderboard_query(period: str, category: str) -> tuple:
# #     """
# #     Build the main leaderboard SQL and params.
# #     Returns (sql_string, params_tuple).
# #     Uses RANK() window function for accurate tie-breaking.
# #     """
# #     period_clause    = _period_filter(period)
# #     category_clause  = "AND qa.category = %s" if category != 'all' else ''
# #     params           = (category,) if category != 'all' else ()

# #     sql = f"""
# #         WITH ranked AS (
# #             SELECT
# #                 u.user_id,
# #                 u.username,
# #                 u.full_name,
# #                 COALESCE(u.badge, 'newcomer')           AS badge,
# #                 COALESCE(u.current_streak, 0)           AS current_streak,
# #                 COALESCE(u.total_xp, 0)                 AS total_xp,
# #                 COUNT(qa.attempt_id)                    AS quizzes_completed,
# #                 SUM(qa.score)                           AS total_score,
# #                 SUM(qa.total_questions)                 AS total_questions,
# #                 ROUND(
# #                     SUM(qa.score)::DECIMAL
# #                     / NULLIF(SUM(qa.total_questions), 0) * 100, 2
# #                 )                                       AS accuracy,
# #                 ROUND(AVG(qa.time_taken), 0)            AS avg_time_seconds,
# #                 MAX(qa.attempted_at)                    AS last_active,
# #                 RANK() OVER (
# #                     ORDER BY
# #                         SUM(qa.score)  DESC,
# #                         ROUND(SUM(qa.score)::DECIMAL
# #                               / NULLIF(SUM(qa.total_questions),0)*100,2) DESC,
# #                         COUNT(qa.attempt_id) DESC,
# #                         AVG(qa.time_taken)   ASC
# #                 )                                       AS rank
# #             FROM users u
# #             JOIN quiz_attempts qa ON u.user_id = qa.user_id
# #             WHERE 1=1
# #               {period_clause}
# #               {category_clause}
# #             GROUP BY
# #                 u.user_id, u.username, u.full_name,
# #                 u.badge, u.current_streak, u.total_xp
# #         )
# #         SELECT * FROM ranked
# #         ORDER BY rank ASC
# #         LIMIT 100
# #     """
# #     return sql, params


# # def _serialize_entry(row: dict, current_user_id: int | None) -> dict:
# #     """Convert a DB row to a JSON-serialisable dict."""
# #     last_active = row.get('last_active')
# #     return {
# #         'rank':              int(row['rank']),
# #         'user_id':           row['user_id'],
# #         'username':          row['username'],
# #         'full_name':         row.get('full_name') or '',
# #         'badge':             row.get('badge', 'newcomer'),
# #         'badge_emoji':       BADGE_EMOJI.get(row.get('badge', 'newcomer'), '🌱'),
# #         'current_streak':    int(row.get('current_streak') or 0),
# #         'total_xp':          int(row.get('total_xp') or 0),
# #         'quizzes_completed': int(row.get('quizzes_completed') or 0),
# #         'total_score':       int(row.get('total_score') or 0),
# #         'total_questions':   int(row.get('total_questions') or 0),
# #         'accuracy':          float(row.get('accuracy') or 0),
# #         'avg_time_seconds':  int(row.get('avg_time_seconds') or 0),
# #         'last_active':       last_active.isoformat() if last_active else None,
# #         'is_current_user':   (row['user_id'] == current_user_id),
# #     }


# # # ── Cache helpers ──────────────────────────────────────────────────────────────

# # def _get_cache(conn, cache_key: str):
# #     """Return cached JSON data if still fresh, else None."""
# #     try:
# #         cur = conn.cursor(cursor_factory=RealDictCursor)
# #         cur.execute(
# #             "SELECT cache_data FROM leaderboard_cache "
# #             "WHERE cache_key = %s AND expires_at > NOW()",
# #             (cache_key,)
# #         )
# #         row = cur.fetchone()
# #         cur.close()
# #         return row['cache_data'] if row else None
# #     except Exception:
# #         return None


# # def _set_cache(conn, cache_key: str, data: dict, ttl_seconds: int = 30):
# #     """Upsert leaderboard cache entry."""
# #     try:
# #         cur = conn.cursor()
# #         cur.execute(
# #             """
# #             INSERT INTO leaderboard_cache (cache_key, cache_data, computed_at, expires_at)
# #             VALUES (%s, %s, NOW(), NOW() + INTERVAL '%s seconds')
# #             ON CONFLICT (cache_key)
# #             DO UPDATE SET cache_data  = EXCLUDED.cache_data,
# #                           computed_at = EXCLUDED.computed_at,
# #                           expires_at  = EXCLUDED.expires_at
# #             """,
# #             (cache_key, json.dumps(data), ttl_seconds)
# #         )
# #         conn.commit()
# #         cur.close()
# #     except Exception:
# #         pass   # cache failure must never break the API


# # # ── API Routes ─────────────────────────────────────────────────────────────────

# # @leaderboard_bp.route('/api/leaderboard')
# # def get_leaderboard():
# #     """
# #     Main leaderboard endpoint.
# #     Query params:
# #       period   = all | weekly | monthly  (default: all)
# #       category = all | <category_name>   (default: all)
# #     Response:
# #       {
# #         "top_users": [...],          # top 10
# #         "current_user_rank": 17,     # null if not logged in / no attempts
# #         "current_user_data": {...},  # full stat row for current user
# #         "total_users": 243,
# #         "period": "weekly",
# #         "category": "python",
# #         "computed_at": "2026-03-01T..."
# #       }
# #     """
# #     try:
# #         period   = request.args.get('period',   'all').lower()
# #         category = request.args.get('category', 'all')
# #         current_user_id = session.get('user_id')

# #         # Cache key (don't cache per-user data — only shared leaderboard)
# #         cache_key = f"lb_{period}_{category}"

# #         conn = get_db_connection()

# #         # ── Try cache first ────────────────────────────────────────────────
# #         cached = _get_cache(conn, cache_key)
# #         if cached:
# #             # Still inject current_user info live (not cached)
# #             result = cached if isinstance(cached, dict) else json.loads(cached)
# #             result['current_user_rank'] = None
# #             result['current_user_data'] = None

# #             if current_user_id:
# #                 _inject_current_user(conn, result, current_user_id, period, category)

# #             conn.close()
# #             return jsonify(result)

# #         # ── Full query ─────────────────────────────────────────────────────
# #         cur = conn.cursor(cursor_factory=RealDictCursor)
# #         sql, params = _build_leaderboard_query(period, category)
# #         cur.execute(sql, params)
# #         all_rows = cur.fetchall()

# #         # Total unique users who have attempted
# #         cur.execute(
# #             "SELECT COUNT(DISTINCT user_id) AS cnt FROM quiz_attempts"
# #         )
# #         total_users = cur.fetchone()['cnt']
# #         cur.close()

# #         serialized = [_serialize_entry(r, current_user_id) for r in all_rows]
# #         top_10     = serialized[:10]

# #         result = {
# #             'top_users':          top_10,
# #             'all_users':          serialized,   # full list for extended table
# #             'current_user_rank':  None,
# #             'current_user_data':  None,
# #             'total_users':        int(total_users),
# #             'period':             period,
# #             'category':           category,
# #             'computed_at':        datetime.utcnow().isoformat(),
# #         }

# #         # Inject current user rank
# #         if current_user_id:
# #             for entry in serialized:
# #                 if entry['user_id'] == current_user_id:
# #                     result['current_user_rank'] = entry['rank']
# #                     result['current_user_data'] = entry
# #                     break

# #         # Cache the shared parts (without current_user data)
# #         cacheable = {k: v for k, v in result.items()
# #                      if k not in ('current_user_rank', 'current_user_data')}
# #         _set_cache(conn, cache_key, cacheable, ttl_seconds=30)

# #         conn.close()
# #         return jsonify(result)

# #     except Exception as e:
# #         traceback.print_exc()
# #         return jsonify({'error': str(e)}), 500


# # def _inject_current_user(conn, result: dict, user_id: int, period: str, category: str):
# #     """Find current user rank from the full ranked list and add to result."""
# #     try:
# #         period_clause   = _period_filter(period)
# #         category_clause = "AND qa.category = %s" if category != 'all' else ''
# #         params          = (user_id,) + ((category,) if category != 'all' else ())

# #         sql = f"""
# #             WITH ranked AS (
# #                 SELECT
# #                     u.user_id,
# #                     u.username,
# #                     u.full_name,
# #                     COALESCE(u.badge,'newcomer')        AS badge,
# #                     COALESCE(u.current_streak,0)        AS current_streak,
# #                     COALESCE(u.total_xp,0)              AS total_xp,
# #                     COUNT(qa.attempt_id)                AS quizzes_completed,
# #                     SUM(qa.score)                       AS total_score,
# #                     SUM(qa.total_questions)             AS total_questions,
# #                     ROUND(SUM(qa.score)::DECIMAL
# #                           /NULLIF(SUM(qa.total_questions),0)*100,2) AS accuracy,
# #                     ROUND(AVG(qa.time_taken),0)         AS avg_time_seconds,
# #                     MAX(qa.attempted_at)                AS last_active,
# #                     RANK() OVER (
# #                         ORDER BY SUM(qa.score) DESC,
# #                             ROUND(SUM(qa.score)::DECIMAL
# #                                   /NULLIF(SUM(qa.total_questions),0)*100,2) DESC
# #                     ) AS rank
# #                 FROM users u
# #                 JOIN quiz_attempts qa ON u.user_id = qa.user_id
# #                 WHERE 1=1 {period_clause} {category_clause}
# #                 GROUP BY u.user_id,u.username,u.full_name,u.badge,
# #                          u.current_streak,u.total_xp
# #             )
# #             SELECT * FROM ranked WHERE user_id = %s
# #         """
# #         cur = conn.cursor(cursor_factory=RealDictCursor)
# #         cur.execute(sql, params)
# #         row = cur.fetchone()
# #         cur.close()

# #         if row:
# #             result['current_user_rank'] = int(row['rank'])
# #             result['current_user_data'] = _serialize_entry(row, user_id)
# #     except Exception:
# #         pass


# # @leaderboard_bp.route('/api/leaderboard/me')
# # def get_my_rank():
# #     """Quick endpoint — returns only the current user's rank card."""
# #     if 'user_id' not in session:
# #         return jsonify({'error': 'Not logged in'}), 401

# #     try:
# #         period   = request.args.get('period',   'all')
# #         category = request.args.get('category', 'all')

# #         conn   = get_db_connection()
# #         result = {}
# #         _inject_current_user(conn, result, session['user_id'], period, category)
# #         conn.close()

# #         return jsonify(result.get('current_user_data') or {'rank': None})

# #     except Exception as e:
# #         traceback.print_exc()
# #         return jsonify({'error': str(e)}), 500


# # # ── XP Update helper (call from submit_quiz route) ─────────────────────────────

# # def award_xp_after_quiz(conn, user_id: int, attempt_id: int,
# #                          score: int, total: int, time_taken: int):
# #     """
# #     Call this inside your submit_quiz route right after saving the attempt.
# #     Example:
# #         from api.leaderboard.leaderboard_data import award_xp_after_quiz
# #         award_xp_after_quiz(conn, user_id, attempt_id, score, total, time_taken)
# #     """
# #     try:
# #         cur = conn.cursor()
# #         cur.execute(
# #             "SELECT update_user_xp_and_badge(%s, %s, %s, %s, %s)",
# #             (user_id, attempt_id, score, total, time_taken)
# #         )
# #         conn.commit()
# #         cur.close()

# #         # Invalidate leaderboard cache so next poll gets fresh data
# #         cur = conn.cursor()
# #         cur.execute("DELETE FROM leaderboard_cache")
# #         conn.commit()
# #         cur.close()
# #     except Exception:
# #         pass  # XP failure must never break quiz submission


# # # ── WebSocket support (Option B) ──────────────────────────────────────────────
# # # To enable WebSockets:
# # # 1. pip install flask-socketio
# # # 2. In app.py replace `app.run(...)` with:
# # #       from flask_socketio import SocketIO
# # #       socketio = SocketIO(app, cors_allowed_origins="*")
# # #       socketio.run(app, debug=True, port=5000)
# # # 3. Import and call `emit_leaderboard_update(socketio)` from submit_quiz route.

# # def emit_leaderboard_update(socketio):
# #     """
# #     Push fresh leaderboard to all connected clients.
# #     Call this after a quiz is submitted.
# #     """
# #     try:
# #         conn = get_db_connection()
# #         cur  = conn.cursor(cursor_factory=RealDictCursor)
# #         sql, params = _build_leaderboard_query('all', 'all')
# #         cur.execute(sql, params)
# #         rows = cur.fetchall()
# #         cur.close()
# #         conn.close()

# #         top_10 = [_serialize_entry(r, None) for r in rows[:10]]
# #         socketio.emit('leaderboard_update', {'top_users': top_10}, broadcast=True)
# #     except Exception:
# #         pass


# #     # api/leaderboard/leaderboard_data.py

# # from cache.leaderboard_cache import get_leaderboard, get_last_updated

# # @leaderboard_bp.route('/api/leaderboard')
# # def get_leaderboard_data():
# #     user_id = session.get('user_id')
# #     since = request.args.get('since', 0, type=float)

# #     last_updated = get_last_updated()

# #     # Return 304-style response if nothing changed
# #     if since and last_updated <= since:
# #         return jsonify({'changed': False, 'timestamp': last_updated})

# #     data = get_leaderboard(user_id)  # top 10 + user's own row
# #     return jsonify({'changed': True, 'data': data, 'timestamp': last_updated})


# from flask import Blueprint, jsonify, request, session
# from psycopg2.extras import RealDictCursor
# import traceback
# import time

# from cache.leaderboard_cache import (
#     get_leaderboard,
#     invalidate_leaderboard,
#     get_last_updated
# )
# from core.xp_calculator import calculate_xp
# from core.rank_engine import update_rank, get_rank_change
# from core.badge_engine import check_badges
# from core.config import get_db_connection

# leaderboard_bp = Blueprint('leaderboard', __name__)


# # ── Polling endpoint ──────────────────────────────────────────────────────────

# @leaderboard_bp.route('/api/leaderboard')
# def get_leaderboard_data():
#     """
#     Polling-safe leaderboard endpoint.
#     Clients pass ?since=<unix_timestamp> so we only return a full payload
#     when data has actually changed — saves bandwidth and DB load.
#     """
#     user_id = session.get('user_id')
#     since   = request.args.get('since', 0, type=float)

#     last_updated = get_last_updated()

#     # Nothing changed since the client last checked
#     if since and last_updated > 0 and last_updated <= since:
#         return jsonify({'changed': False, 'timestamp': last_updated})

#     data = get_leaderboard(user_id)

#     return jsonify({
#         'changed':   True,
#         'data':      data,
#         'timestamp': get_last_updated()
#     })


# # ── Called from submit_quiz after saving answers ──────────────────────────────

# def award_xp_after_quiz(conn, user_id, attempt_id, score, total_questions, time_taken):
#     """
#     Lightweight XP/rank/badge update called by the existing submit_quiz route.
#     Uses the same logic as result_engine but works with the legacy submit flow
#     that already saved the attempt before calling this.
#     """
#     try:
#         cur = conn.cursor(cursor_factory=RealDictCursor)

#         # Build detailed_results for XP calculation from saved user_answers
#         cur.execute("""
#             SELECT ua.is_correct, q.difficulty
#             FROM user_answers ua
#             JOIN questions q ON ua.question_id = q.question_id
#             WHERE ua.attempt_id = %s
#         """, (attempt_id,))
#         rows = cur.fetchall()
#         detailed_results = [
#             {'is_correct': r['is_correct'], 'difficulty': r['difficulty']}
#             for r in rows
#         ]

#         xp_earned = calculate_xp(score, total_questions, time_taken, detailed_results)

#         # Snapshot old rank
#         cur.execute(
#             "SELECT rank_position, current_streak FROM user_stats WHERE user_id = %s",
#             (user_id,)
#         )
#         old_row  = cur.fetchone()
#         old_rank = old_row['rank_position'] if old_row else None

#         percentage = round((score / total_questions) * 100, 1) if total_questions else 0

#         # Upsert XP + streak
#         cur.execute("""
#             INSERT INTO user_stats (user_id, total_xp, current_streak, last_quiz_date)
#             VALUES (
#                 %s, %s,
#                 CASE WHEN (
#                     SELECT last_quiz_date FROM user_stats WHERE user_id = %s
#                 ) = CURRENT_DATE - 1 THEN
#                     COALESCE((SELECT current_streak FROM user_stats WHERE user_id = %s), 0) + 1
#                 ELSE 1 END,
#                 CURRENT_DATE
#             )
#             ON CONFLICT (user_id) DO UPDATE SET
#                 total_xp       = user_stats.total_xp + EXCLUDED.total_xp,
#                 current_streak = EXCLUDED.current_streak,
#                 last_quiz_date = EXCLUDED.last_quiz_date
#         """, (user_id, xp_earned, user_id, user_id))

#         # Recalculate ranks
#         update_rank(cur, user_id)

#         # New stats
#         cur.execute("""
#             SELECT rank_position, total_xp, current_streak
#             FROM user_stats WHERE user_id = %s
#         """, (user_id,))
#         new_row  = cur.fetchone()
#         new_rank = new_row['rank_position'] if new_row else None

#         # Badges
#         check_badges(cur, user_id, score, percentage, tuple(new_row.values()) if new_row else ())

#         conn.commit()
#         cur.close()

#         # Bust cache so next poll serves fresh data
#         invalidate_leaderboard()

#         return {
#             'xp_earned':   xp_earned,
#             'new_rank':    new_rank,
#             'rank_change': get_rank_change(old_rank, new_rank)
#         }

#     except Exception as e:
#         print(f"[award_xp_after_quiz] Error: {e}")
#         traceback.print_exc()
#         try:
#             conn.rollback()
#         except Exception:
#             pass
#         return {}


# # from flask import Blueprint, request, jsonify
# # from psycopg2.extras import RealDictCursor
# # import traceback
# # from core.config import get_db_connection

# # leaderboard_bp = Blueprint('leaderboard', __name__)


# # @leaderboard_bp.route('/api/leaderboard')
# # def get_leaderboard():
# #     """Get leaderboard data"""
# #     try:
# #         category = request.args.get('category', 'all')

# #         conn = get_db_connection()
# #         cur  = conn.cursor(cursor_factory=RealDictCursor)

# #         if category == 'all':
# #             cur.execute('''
# #                 SELECT u.username, u.full_name, qa.score, qa.total_questions,
# #                        qa.time_taken, qa.attempted_at, qa.category,
# #                        ROUND((qa.score::DECIMAL / qa.total_questions) * 100, 2) as percentage
# #                 FROM quiz_attempts qa
# #                 JOIN users u ON qa.user_id = u.user_id
# #                 ORDER BY percentage DESC, time_taken ASC
# #                 LIMIT 100
# #             ''')
# #         else:
# #             cur.execute('''
# #                 SELECT u.username, u.full_name, qa.score, qa.total_questions,
# #                        qa.time_taken, qa.attempted_at, qa.category,
# #                        ROUND((qa.score::DECIMAL / qa.total_questions) * 100, 2) as percentage
# #                 FROM quiz_attempts qa
# #                 JOIN users u ON qa.user_id = u.user_id
# #                 WHERE qa.category = %s
# #                 ORDER BY percentage DESC, time_taken ASC
# #                 LIMIT 100
# #             ''', (category,))

# #         entries = cur.fetchall()
# #         cur.close(); conn.close()

# #         return jsonify(entries)

# #     except Exception as e:
# #         print(f"Error in get_leaderboard: {str(e)}")
# #         traceback.print_exc()
# #         return jsonify({'error': str(e)}), 500

# """
# leaderboard_data.py  — Drop-in replacement for your existing file
# Path: backend/api/leaderboard/leaderboard_data.py

# Supports:
#   GET /api/leaderboard                        → global all-time
#   GET /api/leaderboard?period=weekly          → this week
#   GET /api/leaderboard?period=monthly         → this month
#   GET /api/leaderboard?category=python        → category filter
#   GET /api/leaderboard?period=weekly&category=python
#   GET /api/leaderboard/me                     → current user rank card
# """

# from flask import Blueprint, request, jsonify, session
# from psycopg2.extras import RealDictCursor
# import traceback
# import json
# from datetime import datetime
# from core.config import get_db_connection

# leaderboard_bp = Blueprint('leaderboard', __name__)

# # ── Helpers ────────────────────────────────────────────────────────────────────

# BADGE_EMOJI = {
#     'legend':   '👑',
#     'platinum': '💎',
#     'gold':     '🥇',
#     'silver':   '🥈',
#     'bronze':   '🥉',
#     'newcomer': '🌱',
# }

# def _period_filter(period: str) -> str:
#     """Return SQL WHERE clause fragment for time period."""
#     if period == 'weekly':
#         return "AND qa.attempted_at >= DATE_TRUNC('week', NOW())"
#     if period == 'monthly':
#         return "AND qa.attempted_at >= DATE_TRUNC('month', NOW())"
#     return ''   # all-time — no filter


# def _build_leaderboard_query(period: str, category: str) -> tuple:
#     """
#     Build the main leaderboard SQL and params.
#     Returns (sql_string, params_tuple).
#     Uses RANK() window function for accurate tie-breaking.
#     """
#     period_clause    = _period_filter(period)
#     category_clause  = "AND qa.category = %s" if category != 'all' else ''
#     params           = (category,) if category != 'all' else ()

#     sql = f"""
#         WITH ranked AS (
#             SELECT
#                 u.user_id,
#                 u.username,
#                 u.full_name,
#                 COALESCE(u.badge, 'newcomer')           AS badge,
#                 COALESCE(u.current_streak, 0)           AS current_streak,
#                 COALESCE(u.total_xp, 0)                 AS total_xp,
#                 COUNT(qa.attempt_id)                    AS quizzes_completed,
#                 SUM(qa.score)                           AS total_score,
#                 SUM(qa.total_questions)                 AS total_questions,
#                 ROUND(
#                     SUM(qa.score)::DECIMAL
#                     / NULLIF(SUM(qa.total_questions), 0) * 100, 2
#                 )                                       AS accuracy,
#                 ROUND(AVG(qa.time_taken), 0)            AS avg_time_seconds,
#                 MAX(qa.attempted_at)                    AS last_active,
#                 RANK() OVER (
#                     ORDER BY
#                         SUM(qa.score)  DESC,
#                         ROUND(SUM(qa.score)::DECIMAL
#                               / NULLIF(SUM(qa.total_questions),0)*100,2) DESC,
#                         COUNT(qa.attempt_id) DESC,
#                         AVG(qa.time_taken)   ASC
#                 )                                       AS rank
#             FROM users u
#             JOIN quiz_attempts qa ON u.user_id = qa.user_id
#             WHERE 1=1
#               {period_clause}
#               {category_clause}
#             GROUP BY
#                 u.user_id, u.username, u.full_name,
#                 u.badge, u.current_streak, u.total_xp
#         )
#         SELECT * FROM ranked
#         ORDER BY rank ASC
#         LIMIT 100
#     """
#     return sql, params


# def _serialize_entry(row: dict, current_user_id: int | None) -> dict:
#     """Convert a DB row to a JSON-serialisable dict."""
#     last_active = row.get('last_active')
#     return {
#         'rank':              int(row['rank']),
#         'user_id':           row['user_id'],
#         'username':          row['username'],
#         'full_name':         row.get('full_name') or '',
#         'badge':             row.get('badge', 'newcomer'),
#         'badge_emoji':       BADGE_EMOJI.get(row.get('badge', 'newcomer'), '🌱'),
#         'current_streak':    int(row.get('current_streak') or 0),
#         'total_xp':          int(row.get('total_xp') or 0),
#         'quizzes_completed': int(row.get('quizzes_completed') or 0),
#         'total_score':       int(row.get('total_score') or 0),
#         'total_questions':   int(row.get('total_questions') or 0),
#         'accuracy':          float(row.get('accuracy') or 0),
#         'avg_time_seconds':  int(row.get('avg_time_seconds') or 0),
#         'last_active':       last_active.isoformat() if last_active else None,
#         'is_current_user':   (row['user_id'] == current_user_id),
#     }


# # ── Cache helpers ──────────────────────────────────────────────────────────────

# def _get_cache(conn, cache_key: str):
#     """Return cached JSON data if still fresh, else None."""
#     try:
#         cur = conn.cursor(cursor_factory=RealDictCursor)
#         cur.execute(
#             "SELECT cache_data FROM leaderboard_cache "
#             "WHERE cache_key = %s AND expires_at > NOW()",
#             (cache_key,)
#         )
#         row = cur.fetchone()
#         cur.close()
#         return row['cache_data'] if row else None
#     except Exception:
#         return None


# def _set_cache(conn, cache_key: str, data: dict, ttl_seconds: int = 30):
#     """Upsert leaderboard cache entry."""
#     try:
#         cur = conn.cursor()
#         cur.execute(
#             """
#             INSERT INTO leaderboard_cache (cache_key, cache_data, computed_at, expires_at)
#             VALUES (%s, %s, NOW(), NOW() + INTERVAL '%s seconds')
#             ON CONFLICT (cache_key)
#             DO UPDATE SET cache_data  = EXCLUDED.cache_data,
#                           computed_at = EXCLUDED.computed_at,
#                           expires_at  = EXCLUDED.expires_at
#             """,
#             (cache_key, json.dumps(data), ttl_seconds)
#         )
#         conn.commit()
#         cur.close()
#     except Exception:
#         pass   # cache failure must never break the API


# # ── API Routes ─────────────────────────────────────────────────────────────────

# @leaderboard_bp.route('/api/leaderboard')
# def get_leaderboard():
#     """
#     Main leaderboard endpoint.
#     Query params:
#       period   = all | weekly | monthly  (default: all)
#       category = all | <category_name>   (default: all)
#     Response:
#       {
#         "top_users": [...],          # top 10
#         "current_user_rank": 17,     # null if not logged in / no attempts
#         "current_user_data": {...},  # full stat row for current user
#         "total_users": 243,
#         "period": "weekly",
#         "category": "python",
#         "computed_at": "2026-03-01T..."
#       }
#     """
#     try:
#         period   = request.args.get('period',   'all').lower()
#         category = request.args.get('category', 'all')
#         current_user_id = session.get('user_id')

#         # Cache key (don't cache per-user data — only shared leaderboard)
#         cache_key = f"lb_{period}_{category}"

#         conn = get_db_connection()

#         # ── Try cache first ────────────────────────────────────────────────
#         cached = _get_cache(conn, cache_key)
#         if cached:
#             # Still inject current_user info live (not cached)
#             result = cached if isinstance(cached, dict) else json.loads(cached)
#             result['current_user_rank'] = None
#             result['current_user_data'] = None

#             if current_user_id:
#                 _inject_current_user(conn, result, current_user_id, period, category)

#             conn.close()
#             return jsonify(result)

#         # ── Full query ─────────────────────────────────────────────────────
#         cur = conn.cursor(cursor_factory=RealDictCursor)
#         sql, params = _build_leaderboard_query(period, category)
#         cur.execute(sql, params)
#         all_rows = cur.fetchall()

#         # Total unique users who have attempted
#         cur.execute(
#             "SELECT COUNT(DISTINCT user_id) AS cnt FROM quiz_attempts"
#         )
#         total_users = cur.fetchone()['cnt']
#         cur.close()

#         serialized = [_serialize_entry(r, current_user_id) for r in all_rows]
#         top_10     = serialized[:10]

#         result = {
#             'top_users':          top_10,
#             'all_users':          serialized,   # full list for extended table
#             'current_user_rank':  None,
#             'current_user_data':  None,
#             'total_users':        int(total_users),
#             'period':             period,
#             'category':           category,
#             'computed_at':        datetime.utcnow().isoformat(),
#         }

#         # Inject current user rank
#         if current_user_id:
#             for entry in serialized:
#                 if entry['user_id'] == current_user_id:
#                     result['current_user_rank'] = entry['rank']
#                     result['current_user_data'] = entry
#                     break

#         # Cache the shared parts (without current_user data)
#         cacheable = {k: v for k, v in result.items()
#                      if k not in ('current_user_rank', 'current_user_data')}
#         _set_cache(conn, cache_key, cacheable, ttl_seconds=30)

#         conn.close()
#         return jsonify(result)

#     except Exception as e:
#         traceback.print_exc()
#         return jsonify({'error': str(e)}), 500


# def _inject_current_user(conn, result: dict, user_id: int, period: str, category: str):
#     """Find current user rank from the full ranked list and add to result."""
#     try:
#         period_clause   = _period_filter(period)
#         category_clause = "AND qa.category = %s" if category != 'all' else ''
#         params          = (user_id,) + ((category,) if category != 'all' else ())

#         sql = f"""
#             WITH ranked AS (
#                 SELECT
#                     u.user_id,
#                     u.username,
#                     u.full_name,
#                     COALESCE(u.badge,'newcomer')        AS badge,
#                     COALESCE(u.current_streak,0)        AS current_streak,
#                     COALESCE(u.total_xp,0)              AS total_xp,
#                     COUNT(qa.attempt_id)                AS quizzes_completed,
#                     SUM(qa.score)                       AS total_score,
#                     SUM(qa.total_questions)             AS total_questions,
#                     ROUND(SUM(qa.score)::DECIMAL
#                           /NULLIF(SUM(qa.total_questions),0)*100,2) AS accuracy,
#                     ROUND(AVG(qa.time_taken),0)         AS avg_time_seconds,
#                     MAX(qa.attempted_at)                AS last_active,
#                     RANK() OVER (
#                         ORDER BY SUM(qa.score) DESC,
#                             ROUND(SUM(qa.score)::DECIMAL
#                                   /NULLIF(SUM(qa.total_questions),0)*100,2) DESC
#                     ) AS rank
#                 FROM users u
#                 JOIN quiz_attempts qa ON u.user_id = qa.user_id
#                 WHERE 1=1 {period_clause} {category_clause}
#                 GROUP BY u.user_id,u.username,u.full_name,u.badge,
#                          u.current_streak,u.total_xp
#             )
#             SELECT * FROM ranked WHERE user_id = %s
#         """
#         cur = conn.cursor(cursor_factory=RealDictCursor)
#         cur.execute(sql, params)
#         row = cur.fetchone()
#         cur.close()

#         if row:
#             result['current_user_rank'] = int(row['rank'])
#             result['current_user_data'] = _serialize_entry(row, user_id)
#     except Exception:
#         pass


# @leaderboard_bp.route('/api/leaderboard/me')
# def get_my_rank():
#     """Quick endpoint — returns only the current user's rank card."""
#     if 'user_id' not in session:
#         return jsonify({'error': 'Not logged in'}), 401

#     try:
#         period   = request.args.get('period',   'all')
#         category = request.args.get('category', 'all')

#         conn   = get_db_connection()
#         result = {}
#         _inject_current_user(conn, result, session['user_id'], period, category)
#         conn.close()

#         return jsonify(result.get('current_user_data') or {'rank': None})

#     except Exception as e:
#         traceback.print_exc()
#         return jsonify({'error': str(e)}), 500


# # ── XP Update helper (call from submit_quiz route) ─────────────────────────────

# def award_xp_after_quiz(conn, user_id: int, attempt_id: int,
#                          score: int, total: int, time_taken: int):
#     """
#     Call this inside your submit_quiz route right after saving the attempt.
#     Example:
#         from api.leaderboard.leaderboard_data import award_xp_after_quiz
#         award_xp_after_quiz(conn, user_id, attempt_id, score, total, time_taken)
#     """
#     try:
#         cur = conn.cursor()
#         cur.execute(
#             "SELECT update_user_xp_and_badge(%s, %s, %s, %s, %s)",
#             (user_id, attempt_id, score, total, time_taken)
#         )
#         conn.commit()
#         cur.close()

#         # Invalidate leaderboard cache so next poll gets fresh data
#         cur = conn.cursor()
#         cur.execute("DELETE FROM leaderboard_cache")
#         conn.commit()
#         cur.close()
#     except Exception:
#         pass  # XP failure must never break quiz submission


# # ── WebSocket support (Option B) ──────────────────────────────────────────────
# # To enable WebSockets:
# # 1. pip install flask-socketio
# # 2. In app.py replace `app.run(...)` with:
# #       from flask_socketio import SocketIO
# #       socketio = SocketIO(app, cors_allowed_origins="*")
# #       socketio.run(app, debug=True, port=5000)
# # 3. Import and call `emit_leaderboard_update(socketio)` from submit_quiz route.

# def emit_leaderboard_update(socketio):
#     """
#     Push fresh leaderboard to all connected clients.
#     Call this after a quiz is submitted.
#     """
#     try:
#         conn = get_db_connection()
#         cur  = conn.cursor(cursor_factory=RealDictCursor)
#         sql, params = _build_leaderboard_query('all', 'all')
#         cur.execute(sql, params)
#         rows = cur.fetchall()
#         cur.close()
#         conn.close()

#         top_10 = [_serialize_entry(r, None) for r in rows[:10]]
#         socketio.emit('leaderboard_update', {'top_users': top_10}, broadcast=True)
#     except Exception:
#         pass


#     # api/leaderboard/leaderboard_data.py

# from cache.leaderboard_cache import get_leaderboard, get_last_updated

# @leaderboard_bp.route('/api/leaderboard')
# def get_leaderboard_data():
#     user_id = session.get('user_id')
#     since = request.args.get('since', 0, type=float)

#     last_updated = get_last_updated()

#     # Return 304-style response if nothing changed
#     if since and last_updated <= since:
#         return jsonify({'changed': False, 'timestamp': last_updated})

#     data = get_leaderboard(user_id)  # top 10 + user's own row
#     return jsonify({'changed': True, 'data': data, 'timestamp': last_updated})


import traceback

from cache.leaderboard_cache import get_last_updated, get_leaderboard, invalidate_leaderboard
from core.badge_engine import check_badges
from core.rank_engine import get_rank_change, update_rank
from core.xp_calculator import calculate_xp
from flask import Blueprint, jsonify, request, session
from psycopg2.extras import RealDictCursor

leaderboard_bp = Blueprint("leaderboard", __name__)


# ── Polling endpoint ──────────────────────────────────────────────────────────


@leaderboard_bp.route("/api/leaderboard")
def get_leaderboard_data():
    """
    Leaderboard endpoint — supports period/category filters AND polling.
    Query params:
      period   = all | weekly | monthly  (default: all)
      category = all | <name>            (default: all)
      since    = <unix timestamp float>  (skip payload if unchanged)
    """
    user_id = session.get("user_id")
    since = request.args.get("since", 0, type=float)
    period = request.args.get("period", "all")
    category = request.args.get("category", "all")

    if period not in ("all", "weekly", "monthly"):
        period = "all"

    last_updated = get_last_updated()

    if since and last_updated > 0 and last_updated <= since:
        return jsonify({"changed": False, "timestamp": last_updated})

    data = get_leaderboard(user_id, period=period, category=category)

    return jsonify({"changed": True, "timestamp": get_last_updated(), **data})


# ── Called from submit_quiz after saving answers ──────────────────────────────


def award_xp_after_quiz(conn, user_id, attempt_id, score, total_questions, time_taken):
    """
    Award XP, update streak, check badges, bust leaderboard cache.
    Robust: works whether user_stats table exists or not (falls back to
    updating users.total_xp directly, which is what the leaderboard
    query reads via COALESCE).
    """
    try:
        cur = conn.cursor(cursor_factory=RealDictCursor)

        # ── 1. Build detailed_results from saved user_answers ─────────────────
        cur.execute(
            """
            SELECT ua.is_correct, COALESCE(q.difficulty, 'medium') AS difficulty
            FROM user_answers ua
            JOIN questions q ON ua.question_id = q.question_id
            WHERE ua.attempt_id = %s
        """,
            (attempt_id,),
        )
        rows = cur.fetchall()
        detailed_results = [
            {"is_correct": r["is_correct"], "difficulty": r["difficulty"]} for r in rows
        ]

        xp_earned = calculate_xp(score, total_questions, time_taken, detailed_results)
        percentage = round((score / total_questions) * 100, 1) if total_questions else 0
        old_rank = None

        # ── 2. Try user_stats table first (new schema) ────────────────────────
        use_user_stats = False
        try:
            cur.execute(
                "SELECT rank_position, current_streak FROM user_stats WHERE user_id = %s",
                (user_id,),
            )
            old_row = cur.fetchone()
            old_rank = old_row["rank_position"] if old_row else None
            use_user_stats = True
        except Exception:
            conn.rollback()  # psycopg2 aborts txn on error — must rollback

        if use_user_stats:
            try:
                cur.execute(
                    """
                    INSERT INTO user_stats (user_id, total_xp, current_streak, last_quiz_date)
                    VALUES (
                        %s, %s,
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
                """,
                    (user_id, xp_earned, user_id, user_id),
                )

                update_rank(cur, user_id)

                cur.execute(
                    "SELECT rank_position, total_xp, current_streak FROM user_stats WHERE user_id = %s",
                    (user_id,),
                )
                new_row = cur.fetchone()
                new_rank = new_row["rank_position"] if new_row else None

                check_badges(
                    cur, user_id, score, percentage, tuple(new_row.values()) if new_row else ()
                )
            except Exception:
                conn.rollback()
                use_user_stats = False  # fall through to users table

        if not use_user_stats:
            # ── 3. Fallback: update users table directly ──────────────────────
            # leaderboard_cache.py already reads total_xp / current_streak /
            # badge from the users table via COALESCE, so this is sufficient.
            try:
                cur.execute(
                    """
                    UPDATE users
                    SET total_xp = COALESCE(total_xp, 0) + %s,
                        current_streak = CASE
                            WHEN last_quiz_date = CURRENT_DATE - 1
                                THEN COALESCE(current_streak, 0) + 1
                            ELSE 1
                        END,
                        last_quiz_date = CURRENT_DATE
                    WHERE user_id = %s
                """,
                    (xp_earned, user_id),
                )

                # Derive badge from new total_xp
                cur.execute("SELECT total_xp FROM users WHERE user_id = %s", (user_id,))
                row = cur.fetchone()
                total_xp = row["total_xp"] if row else 0
                if total_xp >= 10000:
                    badge = "legend"
                elif total_xp >= 5000:
                    badge = "platinum"
                elif total_xp >= 2000:
                    badge = "gold"
                elif total_xp >= 500:
                    badge = "silver"
                elif total_xp >= 100:
                    badge = "bronze"
                else:
                    badge = "newcomer"

                cur.execute("UPDATE users SET badge = %s WHERE user_id = %s", (badge, user_id))
            except Exception as inner_e:
                print(f"[award_xp_after_quiz] users fallback also failed: {inner_e}")
                conn.rollback()

            new_rank = None

        conn.commit()
        cur.close()

        # ── 4. Bust the leaderboard cache ─────────────────────────────────────
        # This is the critical step: without it, the leaderboard stays stale.
        invalidate_leaderboard()

        return {
            "xp_earned": xp_earned,
            "new_rank": new_rank,
            "rank_change": get_rank_change(old_rank, new_rank),
        }

    except Exception as e:
        print(f"[award_xp_after_quiz] Error: {e}")
        traceback.print_exc()
        try:
            conn.rollback()
        except Exception:
            pass
        # ALWAYS invalidate cache even on error — data may have partially changed
        try:
            invalidate_leaderboard()
        except Exception:
            pass
        return {}
