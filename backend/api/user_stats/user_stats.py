import traceback

from core.config import get_db_connection
from flask import Blueprint, jsonify, session
from psycopg2.extras import RealDictCursor

user_stats_bp = Blueprint("user_stats", __name__)


@user_stats_bp.route("/api/user/stats")
def get_user_stats():
    """Get user statistics"""
    if "user_id" not in session:
        return jsonify({"error": "Unauthorized"}), 401

    try:
        conn = get_db_connection()
        cur = conn.cursor(cursor_factory=RealDictCursor)

        # User info
        cur.execute(
            """
            SELECT username, email, full_name, created_at
            FROM users WHERE user_id = %s
        """,
            (session["user_id"],),
        )
        user_info = cur.fetchone()

        # Overall stats
        cur.execute(
            """
            SELECT COUNT(*) as total_attempts,
                   COALESCE(AVG(score), 0) as avg_score,
                   COALESCE(MAX(score), 0) as best_score,
                   COALESCE(ROUND(AVG((score::DECIMAL / total_questions) * 100), 2), 0) as avg_percentage
            FROM quiz_attempts
            WHERE user_id = %s
        """,
            (session["user_id"],),
        )
        stats = cur.fetchone()

        # Recent attempts
        cur.execute(
            """
            SELECT attempt_id, score, total_questions, time_taken,
                   attempted_at, category,
                   ROUND((score::DECIMAL / total_questions) * 100, 2) as percentage
            FROM quiz_attempts
            WHERE user_id = %s
            ORDER BY attempted_at DESC
            LIMIT 10
        """,
            (session["user_id"],),
        )
        recent_attempts = cur.fetchall()

        # Category stats
        cur.execute(
            """
            SELECT category,
                   COUNT(*) as attempted,
                   SUM(CASE WHEN ua.is_correct THEN 1 ELSE 0 END) as correct,
                   ROUND((SUM(CASE WHEN ua.is_correct THEN 1 ELSE 0 END)::DECIMAL / COUNT(*)) * 100, 2) as accuracy
            FROM user_answers ua
            JOIN quiz_attempts qa ON ua.attempt_id = qa.attempt_id
            WHERE qa.user_id = %s
            GROUP BY category
            ORDER BY category
        """,
            (session["user_id"],),
        )
        category_stats = cur.fetchall()

        cur.close()
        conn.close()

        return jsonify(
            {
                "user_info": user_info,
                "stats": stats,
                "recent_attempts": recent_attempts,
                "category_stats": category_stats,
            }
        )

    except Exception as e:
        print(f"Error in get_user_stats: {str(e)}")
        traceback.print_exc()
        return jsonify({"error": str(e)}), 500
