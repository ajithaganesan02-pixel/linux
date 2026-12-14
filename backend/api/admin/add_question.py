import traceback

from core.config import get_db_connection
from flask import Blueprint, jsonify, request, session

add_question_bp = Blueprint("add_question", __name__)


@add_question_bp.route("/api/admin/add-question", methods=["POST"])
def add_question():
    """Add new question (admin only)"""
    if "user_id" not in session or not session.get("is_admin"):
        return jsonify({"error": "Unauthorized"}), 401

    try:
        data = request.get_json()

        conn = get_db_connection()
        cur = conn.cursor()

        cur.execute(
            """
            INSERT INTO questions
            (question_text, option_a, option_b, option_c, option_d,
             correct_answer, difficulty, category)
            VALUES (%s, %s, %s, %s, %s, %s, %s, %s)
        """,
            (
                data["question_text"],
                data["option_a"],
                data["option_b"],
                data["option_c"],
                data["option_d"],
                data["correct_answer"],
                data.get("difficulty", "medium"),
                data.get("category", "General"),
            ),
        )

        conn.commit()
        cur.close()
        conn.close()

        return jsonify({"success": True, "message": "Question added successfully"})

    except Exception as e:
        print(f"Error in add_question: {str(e)}")
        traceback.print_exc()
        return jsonify({"error": str(e)}), 500
