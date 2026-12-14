from core.config import MAX_LOGIN_ATTEMPTS, check_account_lock, get_db_connection
from flask import Blueprint, jsonify
from psycopg2.extras import RealDictCursor

check_login_status_bp = Blueprint("check_login_status", __name__)


@check_login_status_bp.route("/api/check-login-status/<username>")
def check_login_status(username):
    """Check user's login status and lockout info"""
    try:
        conn = get_db_connection()
        cur = conn.cursor(cursor_factory=RealDictCursor)

        cur.execute("SELECT * FROM users WHERE username = %s", (username,))
        user = cur.fetchone()
        cur.close()
        conn.close()

        if not user:
            return jsonify({"exists": False})

        is_locked, minutes_remaining = check_account_lock(user)

        if is_locked:
            return jsonify(
                {
                    "exists": True,
                    "is_locked": True,
                    "minutes_remaining": minutes_remaining,
                    "failed_attempts": user["failed_login_attempts"],
                }
            )

        attempts_remaining = MAX_LOGIN_ATTEMPTS - user["failed_login_attempts"]
        return jsonify(
            {
                "exists": True,
                "is_locked": False,
                "failed_attempts": user["failed_login_attempts"],
                "attempts_remaining": attempts_remaining,
            }
        )

    except Exception as e:
        print(f"Error in check_login_status: {str(e)}")
        return jsonify({"error": str(e)}), 500
