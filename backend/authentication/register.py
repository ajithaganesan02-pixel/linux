import re
import traceback

from core.config import get_db_connection, validate_password_strength
from flask import Blueprint, jsonify, request
from psycopg2.extras import RealDictCursor

register_bp = Blueprint("register", __name__)


@register_bp.route("/register", methods=["POST"])
def register():
    """User registration"""
    try:
        data = request.get_json()

        username = data.get("username", "").strip()
        email = data.get("email", "").strip()
        password = data.get("password", "")
        full_name = data.get("full_name", "").strip() or None

        # Validation
        if not username or not email or not password:
            return jsonify({"error": "All fields are required"}), 400

        if len(username) < 3:
            return jsonify({"error": "Username must be at least 3 characters"}), 400

        is_valid, message = validate_password_strength(password)
        if not is_valid:
            return jsonify({"error": message}), 400

        email_regex = r"^[^\s@]+@[^\s@]+\.[^\s@]+$"
        if not re.match(email_regex, email):
            return jsonify({"error": "Invalid email format"}), 400

        conn = get_db_connection()
        cur = conn.cursor(cursor_factory=RealDictCursor)

        cur.execute("SELECT user_id FROM users WHERE username = %s", (username,))
        if cur.fetchone():
            cur.close()
            conn.close()
            return jsonify({"error": "Username already exists"}), 400

        cur.execute("SELECT user_id FROM users WHERE email = %s", (email,))
        if cur.fetchone():
            cur.close()
            conn.close()
            return jsonify({"error": "Email already registered"}), 400

        from werkzeug.security import generate_password_hash

        password_hash = generate_password_hash(password)

        cur.execute(
            """
            INSERT INTO users (username, email, password_hash, full_name)
            VALUES (%s, %s, %s, %s)
            RETURNING user_id
        """,
            (username, email, password_hash, full_name),
        )

        user_id = cur.fetchone()["user_id"]
        conn.commit()
        cur.close()
        conn.close()

        return jsonify({"success": True, "message": "Registration successful", "user_id": user_id})

    except Exception as e:
        print(f"Error in register: {str(e)}")
        traceback.print_exc()
        return jsonify({"error": "Registration failed. Please try again."}), 500
