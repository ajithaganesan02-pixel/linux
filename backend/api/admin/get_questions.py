import traceback

from core.config import get_db_connection
from flask import Blueprint, jsonify, session
from psycopg2.extras import RealDictCursor

get_questions_admin_bp = Blueprint("get_questions_admin", __name__)


@get_questions_admin_bp.route("/api/admin/questions")
def get_all_questions():
    """Get all questions (admin only)"""
    if "user_id" not in session or not session.get("is_admin"):
        return jsonify({"error": "Unauthorized"}), 401

    try:
        conn = get_db_connection()
        cur = conn.cursor(cursor_factory=RealDictCursor)

        cur.execute("SELECT * FROM questions ORDER BY created_at DESC")
        questions = cur.fetchall()
        cur.close()
        conn.close()

        return jsonify(questions)

    except Exception as e:
        print(f"Error in get_all_questions: {str(e)}")
        traceback.print_exc()
        return jsonify({"error": str(e)}), 500
