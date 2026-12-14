import traceback

from core.config import (
    LOCKOUT_DURATION_MINUTES,
    MAX_LOGIN_ATTEMPTS,
    check_account_lock,
    get_db_connection,
    increment_failed_login,
    reset_failed_login_attempts,
    unlock_account,
)
from flask import Blueprint, jsonify, request, session
from psycopg2.extras import RealDictCursor
from werkzeug.security import check_password_hash

login_bp = Blueprint("login", __name__)


@login_bp.route("/login", methods=["POST"])
def login():
    """User login with security features"""
    try:
        data = request.get_json()
        username = data.get("username", "").strip()
        password = data.get("password", "")
        category = data.get("category", "all")

        if not username or not password:
            return jsonify({"error": "Username and password required"}), 400

        conn = get_db_connection()
        cur = conn.cursor(cursor_factory=RealDictCursor)

        cur.execute("SELECT * FROM users WHERE username = %s", (username,))
        user = cur.fetchone()

        if not user:
            cur.close()
            conn.close()
            return jsonify({"error": "Invalid username or password"}), 401

        # Check account lock
        is_locked, minutes_remaining = check_account_lock(user)
        if is_locked:
            if minutes_remaining == 0:
                unlock_account(conn, user["user_id"])
            else:
                cur.close()
                conn.close()
                return jsonify(
                    {
                        "error": f"Account locked. Try again in {minutes_remaining} minutes.",
                        "locked": True,
                        "minutes_remaining": minutes_remaining,
                    }
                ), 403

        # Verify password
        if not check_password_hash(user["password_hash"], password):
            failed_attempts = increment_failed_login(conn, user["user_id"])
            attempts_remaining = MAX_LOGIN_ATTEMPTS - failed_attempts
            cur.close()
            conn.close()

            response_data = {
                "error": "Invalid username or password",
                "attempts_remaining": attempts_remaining,
            }
            if attempts_remaining <= 2:
                response_data["show_forgot_password"] = True
            if attempts_remaining == 0:
                response_data["locked"] = True
                response_data["error"] = (
                    f"Account locked for {LOCKOUT_DURATION_MINUTES} minutes due to too many failed attempts."
                )

            return jsonify(response_data), 401

        # Successful login
        reset_failed_login_attempts(conn, user["user_id"])
        cur.close()
        conn.close()

        session["user_id"] = user["user_id"]
        session["username"] = user["username"]
        session["is_admin"] = user.get("is_admin", False)
        session["category"] = category

        return jsonify(
            {
                "success": True,
                "message": "Login successful",
                "is_admin": user.get("is_admin", False),
            }
        )

    except Exception as e:
        print(f"Error in login: {str(e)}")
        traceback.print_exc()
        return jsonify({"error": "Login failed. Please try again."}), 500
