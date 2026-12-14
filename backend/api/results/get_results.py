import traceback

from core.config import get_db_connection
from flask import Blueprint, jsonify, session
from psycopg2.extras import RealDictCursor

results_bp = Blueprint("results", __name__)


@results_bp.route("/api/results/<int:attempt_id>")
def get_results(attempt_id):
    """Get detailed results for a quiz attempt"""
    if "user_id" not in session:
        return jsonify({"error": "Unauthorized"}), 401

    try:
        conn = get_db_connection()
        cur = conn.cursor(cursor_factory=RealDictCursor)

        # Get attempt details
        cur.execute(
            """
            SELECT qa.*, u.username
            FROM quiz_attempts qa
            JOIN users u ON qa.user_id = u.user_id
            WHERE qa.attempt_id = %s AND qa.user_id = %s
        """,
            (attempt_id, session["user_id"]),
        )
        attempt = cur.fetchone()

        if not attempt:
            cur.close()
            conn.close()
            return jsonify({"error": "Results not found"}), 404

        # Get detailed answers
        cur.execute(
            """
            SELECT ua.*, q.question_text, q.option_a, q.option_b,
                   q.option_c, q.option_d, q.correct_answer,
                   q.difficulty, q.category, q.explanation
            FROM user_answers ua
            JOIN questions q ON ua.question_id = q.question_id
            WHERE ua.attempt_id = %s
            ORDER BY ua.answer_id
        """,
            (attempt_id,),
        )
        answers = cur.fetchall()

        cur.close()
        conn.close()

        return jsonify({"attempt": attempt, "answers": answers})

    except Exception as e:
        print(f"Error in get_results: {str(e)}")
        traceback.print_exc()
        return jsonify({"error": str(e)}), 500
