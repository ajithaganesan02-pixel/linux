# # from flask import Blueprint, request, jsonify
# # from psycopg2.extras import RealDictCursor
# # import traceback
# # from werkzeug.security import generate_password_hash
# # from core.config import get_db_connection, validate_password_strength, log_password_reset

# # forgot_password_bp = Blueprint('forgot_password', __name__)


# # @forgot_password_bp.route('/api/forgot-password', methods=['POST'])
# # def forgot_password_submit():
# #     """Handle forgot password request"""
# #     try:
# #         data         = request.get_json()
# #         username     = data.get('username', '').strip()
# #         email        = data.get('email', '').strip()
# #         new_password = data.get('new_password', '')

# #         if not username or not email or not new_password:
# #             return jsonify({'error': 'All fields are required'}), 400

# #         is_valid, message = validate_password_strength(new_password)
# #         if not is_valid:
# #             return jsonify({'error': message}), 400

# #         conn = get_db_connection()
# #         cur  = conn.cursor(cursor_factory=RealDictCursor)

# #         cur.execute('''
# #             SELECT user_id, username, email
# #             FROM users
# #             WHERE username = %s AND email = %s
# #         ''', (username, email))
# #         user = cur.fetchone()

# #         if not user:
# #             cur.close(); conn.close()
# #             return jsonify({'error': 'Invalid username or email'}), 404

# #         password_hash = generate_password_hash(new_password)
# #         cur.execute('''
# #             UPDATE users
# #             SET password_hash = %s,
# #                 account_locked = FALSE,
# #                 locked_until = NULL,
# #                 failed_login_attempts = 0,
# #                 last_failed_login = NULL
# #             WHERE user_id = %s
# #         ''', (password_hash, user['user_id']))

# #         conn.commit()
# #         log_password_reset(conn, user['user_id'], success=True)
# #         cur.close(); conn.close()

# #         return jsonify({'success': True, 'message': 'Password reset successful'})

# #     except Exception as e:
# #         print(f"Error in forgot_password: {str(e)}")
# #         traceback.print_exc()
# #         return jsonify({'error': 'Password reset failed. Please try again.'}), 500


# # from flask import Blueprint, request, jsonify, session
# # import psycopg2
# # from psycopg2.extras import RealDictCursor
# # from werkzeug.security import generate_password_hash
# # import sys
# # import os

# # # Add backend to path so core.config is importable
# # sys.path.insert(0, os.path.join(os.path.dirname(__file__), '..', '..'))
# # from core.config import get_db_connection

# # forgot_password_bp = Blueprint('forgot_password', __name__)


# # @forgot_password_bp.route('/api/verify-reset-credentials', methods=['POST'])
# # def verify_reset_credentials():
# #     """
# #     Step 1 of password reset.
# #     Accepts: { username, email }
# #     Verifies that a user with that username AND email exists,
# #     then stores the username in the session so Step 2 knows who to update.
# #     """
# #     data = request.get_json()
# #     if not data:
# #         return jsonify({'success': False, 'error': 'No data provided'}), 400

# #     username = data.get('username', '').strip()
# #     email    = data.get('email', '').strip().lower()

# #     if not username or not email:
# #         return jsonify({'success': False, 'error': 'Username and email are required'}), 400

# #     try:
# #         conn = get_db_connection()
# #         cur  = conn.cursor(cursor_factory=RealDictCursor)

# #         cur.execute(
# #             "SELECT id, username, email FROM users WHERE username = %s AND LOWER(email) = %s",
# #             (username, email)
# #         )
# #         user = cur.fetchone()
# #         cur.close()
# #         conn.close()

# #         if not user:
# #             return jsonify({
# #                 'success': False,
# #                 'error': 'No account found with that username and email combination'
# #             }), 404

# #         # Store in session so the reset step can identify the user
# #         session['reset_user_id']  = user['id']
# #         session['reset_username'] = user['username']

# #         return jsonify({'success': True, 'message': 'Credentials verified successfully'})

# #     except Exception as e:
# #         return jsonify({'success': False, 'error': 'Database error: ' + str(e)}), 500


# # @forgot_password_bp.route('/api/reset-password', methods=['POST'])
# # def reset_password():
# #     """
# #     Step 2 of password reset.
# #     Accepts: { password }
# #     Requires that /api/verify-reset-credentials was called first (session must hold reset_user_id).
# #     Updates the password, clears the failed-attempt counter, and unlocks the account.
# #     """
# #     # Must have completed Step 1 first
# #     if 'reset_user_id' not in session:
# #         return jsonify({
# #             'success': False,
# #             'error': 'Session expired or verification not completed. Please start over.'
# #         }), 401

# #     data = request.get_json()
# #     if not data:
# #         return jsonify({'success': False, 'error': 'No data provided'}), 400

# #     new_password = data.get('password', '')

# #     # Basic server-side validation
# #     if len(new_password) < 8:
# #         return jsonify({'success': False, 'error': 'Password must be at least 8 characters'}), 400

# #     import re
# #     if not re.search(r'[a-z]', new_password):
# #         return jsonify({'success': False, 'error': 'Password must contain a lowercase letter'}), 400
# #     if not re.search(r'[A-Z]', new_password):
# #         return jsonify({'success': False, 'error': 'Password must contain an uppercase letter'}), 400
# #     if not re.search(r'\d', new_password):
# #         return jsonify({'success': False, 'error': 'Password must contain a number'}), 400
# #     if not re.search(r'[!@#$%^&*(),.?":{}|<>]', new_password):
# #         return jsonify({'success': False, 'error': 'Password must contain a special character'}), 400

# #     hashed_password = generate_password_hash(new_password)
# #     user_id = session['reset_user_id']

# #     try:
# #         conn = get_db_connection()
# #         cur  = conn.cursor()

# #         # Update password and unlock/reset the failed-attempts counter
# #         cur.execute(
# #             """
# #             UPDATE users
# #             SET    password_hash    = %s,
# #                    failed_attempts  = 0,
# #                    is_locked        = FALSE,
# #                    locked_until     = NULL
# #             WHERE  id = %s
# #             """,
# #             (hashed_password, user_id)
# #         )
# #         conn.commit()
# #         cur.close()
# #         conn.close()

# #         # Clean up reset-related session data
# #         session.pop('reset_user_id',  None)
# #         session.pop('reset_username', None)

# #         return jsonify({'success': True, 'message': 'Password reset successfully'})

# #     except Exception as e:
# #         return jsonify({'success': False, 'error': 'Database error: ' + str(e)}), 500

#     from flask import Blueprint, request, jsonify, session
# from psycopg2.extras import RealDictCursor
# import traceback
# import re
# from werkzeug.security import generate_password_hash
# from core.config import get_db_connection, validate_password_strength, log_password_reset

# forgot_password_bp = Blueprint('forgot_password', __name__)


# @forgot_password_bp.route('/api/forgot-password', methods=['POST'])
# def forgot_password_submit():
#     """Original single-step forgot password (kept for backward compatibility)"""
#     try:
#         data         = request.get_json()
#         username     = data.get('username', '').strip()
#         email        = data.get('email', '').strip()
#         new_password = data.get('new_password', '')

#         if not username or not email or not new_password:
#             return jsonify({'error': 'All fields are required'}), 400

#         is_valid, message = validate_password_strength(new_password)
#         if not is_valid:
#             return jsonify({'error': message}), 400

#         conn = get_db_connection()
#         cur  = conn.cursor(cursor_factory=RealDictCursor)

#         cur.execute('''
#             SELECT user_id, username, email
#             FROM users
#             WHERE username = %s AND email = %s
#         ''', (username, email))
#         user = cur.fetchone()

#         if not user:
#             cur.close(); conn.close()
#             return jsonify({'error': 'Invalid username or email'}), 404

#         password_hash = generate_password_hash(new_password)
#         cur.execute('''
#             UPDATE users
#             SET password_hash         = %s,
#                 account_locked        = FALSE,
#                 locked_until          = NULL,
#                 failed_login_attempts = 0,
#                 last_failed_login     = NULL
#             WHERE user_id = %s
#         ''', (password_hash, user['user_id']))

#         conn.commit()
#         log_password_reset(conn, user['user_id'], success=True)
#         cur.close(); conn.close()

#         return jsonify({'success': True, 'message': 'Password reset successful'})

#     except Exception as e:
#         print(f"Error in forgot_password: {str(e)}")
#         traceback.print_exc()
#         return jsonify({'error': 'Password reset failed. Please try again.'}), 500


# @forgot_password_bp.route('/api/verify-reset-credentials', methods=['POST'])
# def verify_reset_credentials():
#     """
#     Step 1 of the 2-step password reset flow.
#     Accepts: { username, email }
#     """
#     try:
#         data = request.get_json()
#         if not data:
#             return jsonify({'success': False, 'error': 'No data provided'}), 400

#         username = data.get('username', '').strip()
#         email    = data.get('email', '').strip().lower()

#         if not username or not email:
#             return jsonify({'success': False, 'error': 'Username and email are required'}), 400

#         conn = get_db_connection()
#         cur  = conn.cursor(cursor_factory=RealDictCursor)

#         # ✅ Correct column name: user_id (not id)
#         cur.execute(
#             "SELECT user_id, username, email FROM users WHERE username = %s AND LOWER(email) = %s",
#             (username, email)
#         )
#         user = cur.fetchone()
#         cur.close()
#         conn.close()

#         if not user:
#             return jsonify({
#                 'success': False,
#                 'error': 'No account found with that username and email combination'
#             }), 404

#         # Store in session so Step 2 knows who to update
#         session['reset_user_id']  = user['user_id']
#         session['reset_username'] = user['username']

#         return jsonify({'success': True, 'message': 'Credentials verified successfully'})

#     except Exception as e:
#         traceback.print_exc()
#         return jsonify({'success': False, 'error': 'Database error: ' + str(e)}), 500


# @forgot_password_bp.route('/api/reset-password', methods=['POST'])
# def reset_password():
#     """
#     Step 2 of the 2-step password reset flow.
#     Accepts: { password }
#     Requires Step 1 to have been completed first (session must hold reset_user_id).
#     """
#     if 'reset_user_id' not in session:
#         return jsonify({
#             'success': False,
#             'error': 'Session expired or verification not completed. Please start over.'
#         }), 401

#     try:
#         data = request.get_json()
#         if not data:
#             return jsonify({'success': False, 'error': 'No data provided'}), 400

#         new_password = data.get('password', '')

#         # Server-side password validation
#         if len(new_password) < 8:
#             return jsonify({'success': False, 'error': 'Password must be at least 8 characters'}), 400
#         if not re.search(r'[a-z]', new_password):
#             return jsonify({'success': False, 'error': 'Password must contain a lowercase letter'}), 400
#         if not re.search(r'[A-Z]', new_password):
#             return jsonify({'success': False, 'error': 'Password must contain an uppercase letter'}), 400
#         if not re.search(r'\d', new_password):
#             return jsonify({'success': False, 'error': 'Password must contain a number'}), 400
#         if not re.search(r'[!@#$%^&*(),.?":{}|<>]', new_password):
#             return jsonify({'success': False, 'error': 'Password must contain a special character'}), 400

#         hashed_password = generate_password_hash(new_password)
#         user_id = session['reset_user_id']

#         conn = get_db_connection()
#         cur  = conn.cursor()

#         # ✅ Correct column names matching your existing DB schema
#         cur.execute('''
#             UPDATE users
#             SET password_hash         = %s,
#                 account_locked        = FALSE,
#                 locked_until          = NULL,
#                 failed_login_attempts = 0,
#                 last_failed_login     = NULL
#             WHERE user_id = %s
#         ''', (hashed_password, user_id))

#         conn.commit()

#         # Log the reset using your existing helper
#         try:
#             log_password_reset(conn, user_id, success=True)
#         except Exception:
#             pass  # Don't fail the whole reset if logging errors

#         cur.close()
#         conn.close()

#         # Clean up session
#         session.pop('reset_user_id',  None)
#         session.pop('reset_username', None)

#         return jsonify({'success': True, 'message': 'Password reset successfully'})

#     except Exception as e:
#         traceback.print_exc()
#         return jsonify({'success': False, 'error': 'Database error: ' + str(e)}), 500

import re
import traceback

from core.config import get_db_connection, log_password_reset, validate_password_strength
from flask import Blueprint, jsonify, request, session
from psycopg2.extras import RealDictCursor
from werkzeug.security import generate_password_hash

forgot_password_bp = Blueprint("forgot_password", __name__)


@forgot_password_bp.route("/api/forgot-password", methods=["POST"])
def forgot_password_submit():
    try:
        data = request.get_json()
        username = data.get("username", "").strip()
        email = data.get("email", "").strip()
        new_password = data.get("new_password", "")

        if not username or not email or not new_password:
            return jsonify({"error": "All fields are required"}), 400

        is_valid, message = validate_password_strength(new_password)
        if not is_valid:
            return jsonify({"error": message}), 400

        conn = get_db_connection()
        cur = conn.cursor(cursor_factory=RealDictCursor)

        cur.execute(
            """
            SELECT user_id, username, email
            FROM users
            WHERE username = %s AND email = %s
        """,
            (username, email),
        )
        user = cur.fetchone()

        if not user:
            cur.close()
            conn.close()
            return jsonify({"error": "Invalid username or email"}), 404

        password_hash = generate_password_hash(new_password)
        cur.execute(
            """
            UPDATE users
            SET password_hash         = %s,
                account_locked        = FALSE,
                locked_until          = NULL,
                failed_login_attempts = 0,
                last_failed_login     = NULL
            WHERE user_id = %s
        """,
            (password_hash, user["user_id"]),
        )

        conn.commit()
        log_password_reset(conn, user["user_id"], success=True)
        cur.close()
        conn.close()

        return jsonify({"success": True, "message": "Password reset successful"})

    except Exception:
        traceback.print_exc()
        return jsonify({"error": "Password reset failed. Please try again."}), 500


@forgot_password_bp.route("/api/verify-reset-credentials", methods=["POST"])
def verify_reset_credentials():
    try:
        data = request.get_json()
        if not data:
            return jsonify({"success": False, "error": "No data provided"}), 400

        username = data.get("username", "").strip()
        email = data.get("email", "").strip().lower()

        if not username or not email:
            return jsonify({"success": False, "error": "Username and email are required"}), 400

        conn = get_db_connection()
        cur = conn.cursor(cursor_factory=RealDictCursor)

        cur.execute(
            "SELECT user_id, username, email FROM users WHERE username = %s AND LOWER(email) = %s",
            (username, email),
        )
        user = cur.fetchone()
        cur.close()
        conn.close()

        if not user:
            return jsonify(
                {
                    "success": False,
                    "error": "No account found with that username and email combination",
                }
            ), 404

        session["reset_user_id"] = user["user_id"]
        session["reset_username"] = user["username"]

        return jsonify({"success": True, "message": "Credentials verified successfully"})

    except Exception as e:
        traceback.print_exc()
        return jsonify({"success": False, "error": "Database error: " + str(e)}), 500


@forgot_password_bp.route("/api/reset-password", methods=["POST"])
def reset_password():
    if "reset_user_id" not in session:
        return jsonify(
            {
                "success": False,
                "error": "Session expired or verification not completed. Please start over.",
            }
        ), 401

    try:
        data = request.get_json()
        if not data:
            return jsonify({"success": False, "error": "No data provided"}), 400

        new_password = data.get("password", "")

        if len(new_password) < 8:
            return jsonify(
                {"success": False, "error": "Password must be at least 8 characters"}
            ), 400
        if not re.search(r"[a-z]", new_password):
            return jsonify(
                {"success": False, "error": "Password must contain a lowercase letter"}
            ), 400
        if not re.search(r"[A-Z]", new_password):
            return jsonify(
                {"success": False, "error": "Password must contain an uppercase letter"}
            ), 400
        if not re.search(r"\d", new_password):
            return jsonify({"success": False, "error": "Password must contain a number"}), 400
        if not re.search(r'[!@#$%^&*(),.?":{}|<>]', new_password):
            return jsonify(
                {"success": False, "error": "Password must contain a special character"}
            ), 400

        hashed_password = generate_password_hash(new_password)
        user_id = session["reset_user_id"]

        conn = get_db_connection()
        cur = conn.cursor()

        cur.execute(
            """
            UPDATE users
            SET password_hash         = %s,
                account_locked        = FALSE,
                locked_until          = NULL,
                failed_login_attempts = 0,
                last_failed_login     = NULL
            WHERE user_id = %s
        """,
            (hashed_password, user_id),
        )

        conn.commit()

        try:
            log_password_reset(conn, user_id, success=True)
        except Exception:
            pass

        cur.close()
        conn.close()

        session.pop("reset_user_id", None)
        session.pop("reset_username", None)

        return jsonify({"success": True, "message": "Password reset successfully"})

    except Exception as e:
        traceback.print_exc()
        return jsonify({"success": False, "error": "Database error: " + str(e)}), 500
