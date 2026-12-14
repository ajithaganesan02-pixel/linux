"""
api/categories/get_categories.py
Returns a PLAIN ARRAY so frontend can call categories.forEach() directly.
"""

from core.config import get_db_connection
from flask import Blueprint, jsonify
from psycopg2.extras import RealDictCursor

categories_bp = Blueprint("categories", __name__)


@categories_bp.route("/api/categories")
def get_categories():
    """
    Return ALL categories with question counts as a plain JSON array.
    Example response:
        [
            {"category": "DSA",     "is_technical": true,  "question_count": 12},
            {"category": "General", "is_technical": false, "question_count": 5},
            ...
        ]
    """
    try:
        conn = get_db_connection()
        cur = conn.cursor(cursor_factory=RealDictCursor)

        cur.execute("""
            SELECT
                c.name                  AS category,
                c.is_technical,
                COALESCE(q.cnt, 0)      AS question_count
            FROM categories c
            LEFT JOIN (
                SELECT category, COUNT(*) AS cnt
                FROM questions
                GROUP BY category
            ) q ON q.category = c.name
            ORDER BY c.is_technical DESC, c.name
        """)
        categories = [dict(r) for r in cur.fetchall()]
        cur.close()
        conn.close()

        return jsonify(categories)  # ← plain array, always

    except Exception as e:
        print(f"[get_categories] Error: {e}")
        return jsonify([]), 500


@categories_bp.route("/api/categories/debug")
def debug_categories():
    """
    Debug endpoint — visit /api/categories/debug in your browser when
    you see 'No technical topics available' to diagnose the root cause.
    """
    try:
        conn = get_db_connection()
        cur = conn.cursor(cursor_factory=RealDictCursor)

        cur.execute("SELECT COUNT(*) AS total FROM questions")
        total_questions = cur.fetchone()["total"]

        cur.execute("SELECT COUNT(*) AS total FROM categories")
        total_categories = cur.fetchone()["total"]

        cur.execute("""
            SELECT category, COUNT(*) AS cnt
            FROM questions GROUP BY category ORDER BY cnt DESC
        """)
        question_dist = [dict(r) for r in cur.fetchall()]

        cur.execute("SELECT name, is_technical FROM categories ORDER BY name")
        all_categories = [dict(r) for r in cur.fetchall()]

        cur.close()
        conn.close()

        return jsonify(
            {
                "total_questions": total_questions,
                "total_categories": total_categories,
                "question_distribution": question_dist,
                "all_categories": all_categories,
                "diagnosis": (
                    "DB is empty — run: python migrations/run_migration.py"
                    if total_questions == 0
                    else "Data found — check is_technical flags on categories table"
                ),
            }
        )

    except Exception as e:
        return jsonify(
            {
                "error": str(e),
                "diagnosis": "DB connection failed — check core/config.py credentials",
            }
        ), 500
