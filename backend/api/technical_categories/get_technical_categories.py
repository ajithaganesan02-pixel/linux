"""
api/technical_categories/get_technical_categories.py
Returns a PLAIN ARRAY so frontend can call categories.forEach() directly.
"""

from flask import Blueprint, jsonify
from psycopg2.extras import RealDictCursor
from core.config import get_db_connection

technical_categories_bp = Blueprint('technical_categories', __name__)


@technical_categories_bp.route('/api/technical/categories')
def get_technical_categories():
    """
    Returns a plain JSON array of technical categories with question counts.
    Example response:
        [
            {"category": "DSA",    "question_count": 12, "is_technical": true},
            {"category": "Python", "question_count": 8,  "is_technical": true},
            ...
        ]
    Only returns categories that are marked is_technical = TRUE in the
    categories table. Includes categories with 0 questions so admins can
    see what topics are configured but not yet populated.
    """
    try:
        conn = get_db_connection()
        cur  = conn.cursor(cursor_factory=RealDictCursor)

        cur.execute("""
            SELECT
                c.name                              AS category,
                c.is_technical,
                COALESCE(q.question_count, 0)       AS question_count
            FROM categories c
            LEFT JOIN (
                SELECT category, COUNT(*) AS question_count
                FROM questions
                GROUP BY category
            ) q ON q.category = c.name
            WHERE c.is_technical = TRUE
            ORDER BY c.name
        """)
        categories = [dict(r) for r in cur.fetchall()]
        cur.close()
        conn.close()

        if not categories:
            # Return empty array — frontend handles empty state
            return jsonify([]), 200

        return jsonify(categories)   # ← plain array, not a wrapper object

    except Exception as e:
        print(f"[get_technical_categories] Error: {e}")
        return jsonify([]), 500      # empty array on error, never crash the UI