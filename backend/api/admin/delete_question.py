import traceback

from core.config import get_db_connection
from flask import Blueprint, jsonify, session

delete_question_bp = Blueprint("delete_question", __name__)


@delete_question_bp.route("/api/admin/delete-question/<int:question_id>", methods=["DELETE"])
def delete_question(question_id):
    """Delete question (admin only)"""
    if "user_id" not in session or not session.get("is_admin"):
        return jsonify({"error": "Unauthorized"}), 401

    try:
        conn = get_db_connection()
        cur = conn.cursor()

        cur.execute("DELETE FROM questions WHERE question_id = %s", (question_id,))
        conn.commit()
        cur.close()
        conn.close()

        return jsonify({"success": True, "message": "Question deleted successfully"})

    except Exception as e:
        print(f"Error in delete_question: {str(e)}")
        traceback.print_exc()
        return jsonify({"error": str(e)}), 500
