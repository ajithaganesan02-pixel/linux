import logging
import os
import secrets

from api.admin.add_question import add_question_bp
from api.admin.delete_question import delete_question_bp
from api.admin.get_questions import get_questions_admin_bp
from api.categories.get_categories import categories_bp
from api.check_login_status.check_login_status import check_login_status_bp
from api.forgot_password.forgot_password import forgot_password_bp
from api.leaderboard.leaderboard_data import leaderboard_bp
from api.leaderboard.leaderboard_ws import register_leaderboard_events
from api.mock_interview.mock_interview_questions import mock_interview_bp
from api.questions.custom_questions import custom_questions_bp
from api.questions.get_questions import questions_bp
from api.results.get_results import results_bp
from api.study_mode.study_mode_questions import study_mode_bp
from api.submit_quiz.submit_quiz import submit_quiz_bp
from api.submit_quiz.submit_technical_quiz import submit_technical_quiz_bp
from api.technical_categories.get_technical_categories import (
    technical_categories_bp,
)
from api.user_stats.user_stats import user_stats_bp
from authentication.login import login_bp
from authentication.logout import logout_bp
from authentication.register import register_bp
from core.config import get_db_connection
from flask import Flask, jsonify, redirect, render_template, session, url_for
from flask_socketio import SocketIO
from python.oops.oops_java_routes import oops_java_bp

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s %(levelname)s %(name)s %(message)s",
)
logger = logging.getLogger(__name__)

app = Flask(
    __name__,
    template_folder="../frontend",
    static_folder="../frontend/static",
)

_secret_key = os.environ.get("SECRET_KEY")
if not _secret_key:
    logger.warning("SECRET_KEY env var is not set; generating ephemeral dev secret key.")
    _secret_key = secrets.token_hex(32)
app.secret_key = _secret_key

_raw_origins = os.environ.get(
    "CORS_ORIGINS",
    "http://localhost:5000,http://127.0.0.1:5000",
)
_allowed_origins = [o.strip() for o in _raw_origins.split(",") if o.strip()]

socketio = SocketIO(
    app,
    cors_allowed_origins=_allowed_origins,
    async_mode="eventlet",
    manage_session=False,
)

for _bp in (
    oops_java_bp,
    register_bp,
    login_bp,
    logout_bp,
    check_login_status_bp,
    forgot_password_bp,
    categories_bp,
    technical_categories_bp,
    questions_bp,
    custom_questions_bp,
    submit_quiz_bp,
    submit_technical_quiz_bp,
    results_bp,
    leaderboard_bp,
    user_stats_bp,
    add_question_bp,
    get_questions_admin_bp,
    delete_question_bp,
    mock_interview_bp,
    study_mode_bp,
):
    app.register_blueprint(_bp)

register_leaderboard_events(socketio)


# ── Health & Page Routes ──────────────────────────────────────────────────────


@app.route("/health")
def health_check():
    """Verify application and PostgreSQL database connectivity."""
    try:
        conn = get_db_connection()
        try:
            cur = conn.cursor()
            cur.execute("SELECT 1")
            cur.close()
        finally:
            conn.close()
        return jsonify({"status": "ok", "db": True}), 200
    except Exception as exc:
        logger.warning("Health check DB probe failed: %s", exc)
        return jsonify({"status": "degraded", "db": False}), 503


@app.route("/")
def index():
    """
    Session check:
      - Logged in  -> render dashboard shell (base.html) with sidebar
      - Guest      -> render full-width landing page (index.html), no sidebar
    """
    if "user_id" in session:
        return render_template("base.html")
    return render_template("index.html")


@app.route("/home")
def home_page():
    """Content page loaded inside the iframe in base.html."""
    if "user_id" not in session:
        return redirect(url_for("index"))
    return render_template("home_content.html")


@app.route("/login")
def login_page():
    """Already logged in -> redirect to dashboard."""
    if "user_id" in session:
        return redirect(url_for("index"))
    return render_template("authentication/login/app.html")


@app.route("/register")
def register_page():
    """Already logged in -> redirect to dashboard."""
    if "user_id" not in session:
        return render_template("authentication/register/register.html")
    return redirect(url_for("index"))


@app.route("/categories")
def categories():
    if "user_id" not in session:
        return redirect(url_for("login_page"))
    return render_template("categories/categories.html")


@app.route("/quiz")
def quiz():
    if "user_id" not in session:
        return redirect(url_for("login_page"))
    return render_template("quiz/quiz.html")


@app.route("/quiz/custom")
def custom_quiz():
    if "user_id" not in session:
        return redirect(url_for("login_page"))
    return render_template("quiz/custom_quiz/custom_quiz.html")


@app.route("/leaderboard")
def leaderboard():
    if "user_id" not in session:
        return redirect(url_for("login_page"))
    return render_template("leaderboard/leaderboard.html")


@app.route("/profile")
def profile():
    if "user_id" not in session:
        return redirect(url_for("login_page"))
    return render_template("profile/profile.html")


@app.route("/admin")
def admin():
    if "user_id" not in session or not session.get("is_admin"):
        return redirect(url_for("login_page"))
    return render_template("admin/admin.html")


@app.route("/technical")
def technical_hub():
    if "user_id" not in session:
        return redirect(url_for("login_page"))
    return render_template("technical/technical_hub.html")


@app.route("/technical/study")
def study_mode():
    if "user_id" not in session:
        return redirect(url_for("login_page"))
    return render_template("technical/study_mode.html")


@app.route("/technical/mock-interview")
def mock_interview():
    if "user_id" not in session:
        return redirect(url_for("login_page"))
    return render_template("technical/mock_interview.html")


@app.route("/practice")
def practice():
    if "user_id" not in session:
        return redirect(url_for("login_page"))
    return render_template("practice/practice.html")


@app.route("/oops-java-quiz")
def oops_java_quiz():
    return render_template("technical/oops_java_quiz.html")


@app.route("/forgot-password")
def forgot_password_page():
    return render_template("authentication/forgot_password/forgot_password.html")


@app.route("/results/<int:attempt_id>")
def results(attempt_id):
    if "user_id" not in session:
        return redirect(url_for("login_page"))
    return render_template("results/results.html")


# ── Error Handlers ────────────────────────────────────────────────────────────


@app.errorhandler(404)
def not_found(_err):
    return jsonify({"error": "Resource not found"}), 404


@app.errorhandler(500)
def internal_error(_err):
    return jsonify({"error": "Internal server error"}), 500


# ── Entry Point ───────────────────────────────────────────────────────────────

if __name__ == "__main__":
    port = int(os.environ.get("PORT", "5000"))
    debug_mode = os.environ.get("FLASK_DEBUG", "").lower() in ("1", "true")
    logger.info("Starting QuizMaster Application on http://0.0.0.0:%s", port)
    socketio.run(app, debug=debug_mode, port=port, host="0.0.0.0")
