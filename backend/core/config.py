"""
core/config.py
------------------------------------------------------------------------------
Central configuration module:
  - DB connection (env-driven, no hardcoded secrets)
  - TECHNICAL_CATEGORIES (loaded dynamically from DB)
  - Password validation
  - IP helper
  - Account lock / unlock helpers
  - Failed login tracking
  - Password reset logging
------------------------------------------------------------------------------
"""

import logging
import os
import re
from datetime import datetime, timedelta

import psycopg2
from flask import request
from psycopg2.extras import RealDictCursor

logger = logging.getLogger(__name__)

# ── Database config — strictly environment-driven ─────────────────────────────
DB_CONFIG = {
    "dbname": os.environ.get("DB_NAME", "quiz_db"),
    "user": os.environ.get("DB_USER", "postgres"),
    "password": os.environ.get("DB_PASSWORD", ""),
    "host": os.environ.get("DB_HOST", "localhost"),
    "port": int(os.environ.get("DB_PORT", 5432)),
}

# ── Security Configuration ────────────────────────────────────────────────────
MAX_LOGIN_ATTEMPTS = 5
LOCKOUT_DURATION_MINUTES = 30
FORGOT_PASSWORD_THRESHOLD = 2


# ── DB Connection ─────────────────────────────────────────────────────────────
def get_db_connection():
    """Return a new psycopg2 connection. Caller is responsible for closing it."""
    try:
        return psycopg2.connect(**DB_CONFIG)
    except Exception as exc:
        logger.error("[config] Database connection error: %s", exc)
        raise


# ── TECHNICAL_CATEGORIES — loaded dynamically from DB ────────────────────────
_TECHNICAL_FALLBACK = ["Python", "DSA", "SQL", "Networks", "OOPS", "Web", "OS"]


def get_technical_categories():
    """
    Fetch technical category names from the `categories` table.
    Falls back to _TECHNICAL_FALLBACK if the DB is unreachable.
    """
    conn = None
    try:
        conn = get_db_connection()
        cur = conn.cursor()
        cur.execute("SELECT name FROM categories WHERE is_technical = TRUE ORDER BY name")
        rows = [r[0] for r in cur.fetchall()]
        cur.close()
        return rows if rows else _TECHNICAL_FALLBACK
    except Exception as exc:
        logger.warning("[config] Could not load technical categories from DB: %s", exc)
        return _TECHNICAL_FALLBACK
    finally:
        if conn is not None:
            conn.close()


# Module-level list — safe to import anywhere.
# Call get_technical_categories() for a fresh DB read when needed.
TECHNICAL_CATEGORIES = get_technical_categories()


# ── Password Helpers ──────────────────────────────────────────────────────────
def validate_password_strength(password):
    """
    Validate password strength.
    Returns: (is_valid: bool, message: str)
    """
    if not password or len(password) < 8:
        return False, "Password must be at least 8 characters long"
    if not re.search(r"[a-z]", password):
        return False, "Password must contain at least one lowercase letter"
    if not re.search(r"[A-Z]", password):
        return False, "Password must contain at least one uppercase letter"
    if not re.search(r"\d", password):
        return False, "Password must contain at least one number"
    if not re.search(r'[!@#$%^&*(),.?":{}|<>]', password):
        return False, "Password must contain at least one special character"
    return True, "Password is strong"


# ── IP Helper ─────────────────────────────────────────────────────────────────
def get_client_ip():
    """Get the real client IP address, accounting for proxies."""
    forwarded = request.headers.get("X-Forwarded-For")
    if forwarded:
        return forwarded.split(",")[0].strip()
    return request.remote_addr or "unknown"


# ── Account Lock Helpers ──────────────────────────────────────────────────────
def check_account_lock(user):
    """
    Check if an account is locked and whether the lock has expired.
    Returns: (is_locked: bool, minutes_remaining: int)
    """
    if not user.get("account_locked"):
        return False, 0

    locked_until = user.get("locked_until")
    if locked_until:
        if isinstance(locked_until, str):
            locked_until = datetime.fromisoformat(locked_until)
        now = datetime.now()
        if now >= locked_until:
            return False, 0
        minutes_remaining = int((locked_until - now).total_seconds() / 60) + 1
        return True, minutes_remaining

    return True, 0


def unlock_account(conn, user_id):
    """Unlock an account and reset failed login attempts."""
    try:
        cur = conn.cursor()
        cur.execute(
            """
            UPDATE users
            SET account_locked        = FALSE,
                locked_until          = NULL,
                failed_login_attempts = 0
            WHERE user_id = %s
            """,
            (user_id,),
        )
        conn.commit()
        cur.close()
    except Exception as exc:
        logger.error("[config] Error unlocking account: %s", exc)
        conn.rollback()


def increment_failed_login(conn, user_id):
    """
    Increment failed login attempts.
    Locks the account automatically after MAX_LOGIN_ATTEMPTS failures.
    Returns the current failed-attempts count.
    """
    try:
        cur = conn.cursor(cursor_factory=RealDictCursor)
        cur.execute(
            """
            UPDATE users
            SET failed_login_attempts = failed_login_attempts + 1,
                last_failed_login     = CURRENT_TIMESTAMP
            WHERE user_id = %s
            RETURNING failed_login_attempts
            """,
            (user_id,),
        )
        result = cur.fetchone()
        failed_attempts = result["failed_login_attempts"] if result else 0

        if failed_attempts >= MAX_LOGIN_ATTEMPTS:
            locked_until = datetime.now() + timedelta(minutes=LOCKOUT_DURATION_MINUTES)
            cur.execute(
                """
                UPDATE users
                SET account_locked = TRUE,
                    locked_until   = %s
                WHERE user_id = %s
                """,
                (locked_until, user_id),
            )

        conn.commit()
        cur.close()
        return failed_attempts
    except Exception as exc:
        logger.error("[config] Error incrementing failed login: %s", exc)
        conn.rollback()
        return 0


def reset_failed_login_attempts(conn, user_id):
    """Reset failed login attempts on successful authentication."""
    try:
        cur = conn.cursor()
        cur.execute(
            """
            UPDATE users
            SET failed_login_attempts = 0,
                last_failed_login     = NULL
            WHERE user_id = %s
            """,
            (user_id,),
        )
        conn.commit()
        cur.close()
    except Exception as exc:
        logger.error("[config] Error resetting failed login attempts: %s", exc)
        conn.rollback()


def log_password_reset(conn, user_id, success=True):
    """Log a password reset event to the password_reset_log table."""
    try:
        cur = conn.cursor()
        ip_address = get_client_ip()
        cur.execute(
            """
            INSERT INTO password_reset_log
                (user_id, reset_at, ip_address, success, reset_method)
            VALUES (%s, CURRENT_TIMESTAMP, %s, %s, %s)
            """,
            (user_id, ip_address, success, "forgot_password"),
        )
        conn.commit()
        cur.close()
    except Exception as exc:
        logger.error("[config] Error logging password reset: %s", exc)
