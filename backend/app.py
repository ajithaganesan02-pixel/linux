from flask import Flask, render_template, request, jsonify, session, redirect, url_for
from flask_socketio import SocketIO
import os

app = Flask(__name__, template_folder='../frontend', static_folder='../frontend/static')
app.secret_key = os.environ.get('SECRET_KEY', 'change-this-in-production-xyz123')

socketio = SocketIO(
    app,
    cors_allowed_origins="*",
    async_mode='eventlet',
    manage_session=False
)

from python.oops.oops_java_routes import oops_java_bp
app.register_blueprint(oops_java_bp)

from authentication.register import register_bp
from authentication.login import login_bp
from authentication.logout import logout_bp
from api.check_login_status.check_login_status import check_login_status_bp
from api.forgot_password.forgot_password import forgot_password_bp
from api.categories.get_categories import categories_bp
from api.technical_categories.get_technical_categories import technical_categories_bp
from api.questions.get_questions import questions_bp
from api.questions.custom_questions import custom_questions_bp
from api.submit_quiz.submit_quiz import submit_quiz_bp
from api.submit_quiz.submit_technical_quiz import submit_technical_quiz_bp
from api.results.get_results import results_bp
from api.leaderboard.leaderboard_data import leaderboard_bp
from api.user_stats.user_stats import user_stats_bp
from api.admin.add_question import add_question_bp
from api.admin.get_questions import get_questions_admin_bp
from api.admin.delete_question import delete_question_bp
from api.mock_interview.mock_interview_questions import mock_interview_bp
from api.study_mode.study_mode_questions import study_mode_bp

app.register_blueprint(register_bp)
app.register_blueprint(login_bp)
app.register_blueprint(logout_bp)
app.register_blueprint(check_login_status_bp)
app.register_blueprint(forgot_password_bp)
app.register_blueprint(categories_bp)
app.register_blueprint(technical_categories_bp)
app.register_blueprint(questions_bp)
app.register_blueprint(custom_questions_bp)
app.register_blueprint(submit_quiz_bp)
app.register_blueprint(submit_technical_quiz_bp)
app.register_blueprint(results_bp)
app.register_blueprint(leaderboard_bp)
app.register_blueprint(user_stats_bp)
app.register_blueprint(add_question_bp)
app.register_blueprint(get_questions_admin_bp)
app.register_blueprint(delete_question_bp)
app.register_blueprint(mock_interview_bp)
app.register_blueprint(study_mode_bp)

from api.leaderboard.leaderboard_ws import register_leaderboard_events
register_leaderboard_events(socketio)

# ── Page Routes ───────────────────────────────────────────────────────────────

@app.route('/')
def index():
    """
    Session check:
      - Logged in  → render dashboard shell (base.html) with sidebar
      - Guest      → render full-width landing page (index.html), no sidebar
    """
    if 'user_id' in session:
        return render_template('base.html')
    return render_template('index.html')

@app.route('/home')
def home_page():
    """Content page loaded inside the iframe in base.html."""
    if 'user_id' not in session:
        return redirect(url_for('index'))
    return render_template('home_content.html')

@app.route('/login')
def login_page():
    """Already logged in → redirect to dashboard."""
    if 'user_id' in session:
        return redirect(url_for('index'))
    return render_template('authentication/login/app.html')

@app.route('/register')
def register_page():
    """Already logged in → redirect to dashboard."""
    if 'user_id' in session:
        return redirect(url_for('index'))
    return render_template('authentication/register/register.html')

@app.route('/categories')
def categories():
    if 'user_id' not in session:
        return redirect(url_for('login_page'))
    return render_template('categories/categories.html')

@app.route('/quiz')
def quiz():
    if 'user_id' not in session:
        return redirect(url_for('login_page'))
    return render_template('quiz/quiz.html')

@app.route('/quiz/custom')
def custom_quiz():
    if 'user_id' not in session:
        return redirect(url_for('login_page'))
    return render_template('quiz/custom_quiz/custom_quiz.html')

@app.route('/leaderboard')
def leaderboard():
    if 'user_id' not in session:
        return redirect(url_for('login_page'))
    return render_template('leaderboard/leaderboard.html')

@app.route('/profile')
def profile():
    if 'user_id' not in session:
        return redirect(url_for('login_page'))
    return render_template('profile/profile.html')

@app.route('/admin')
def admin():
    if 'user_id' not in session or not session.get('is_admin'):
        return redirect(url_for('login_page'))
    return render_template('admin/admin.html')

@app.route('/technical')
def technical_hub():
    if 'user_id' not in session:
        return redirect(url_for('login_page'))
    return render_template('technical/technical_hub.html')

@app.route('/technical/study')
def study_mode():
    if 'user_id' not in session:
        return redirect(url_for('login_page'))
    return render_template('technical/study_mode.html')

@app.route('/technical/mock-interview')
def mock_interview():
    if 'user_id' not in session:
        return redirect(url_for('login_page'))
    return render_template('technical/mock_interview.html')

# ── Practice Session Route ────────────────────────────────────────────────────
# Supports optional URL params:  ?source=study&topic=<TopicName>
# study_mode.html  →  /practice?source=study&topic=Arrays   (topic-filtered)
# technical_hub    →  always shows default (all topics) inline
# mock_interview   →  panel shown/hidden per-question (no redirect)

@app.route('/practice')
def practice():
    if 'user_id' not in session:
        return redirect(url_for('login_page'))
    return render_template('practice/practice.html')

# ── Other Routes ──────────────────────────────────────────────────────────────

@app.route('/oops-java-quiz')
def oops_java_quiz():
    return render_template('technical/oops_java_quiz.html')

@app.route('/forgot-password')
def forgot_password_page():
    return render_template('authentication/forgot_password/forgot_password.html')

@app.route('/results/<int:attempt_id>')
def results(attempt_id):
    if 'user_id' not in session:
        return redirect(url_for('login_page'))
    return render_template('results/results.html')

# ── Error Handlers ────────────────────────────────────────────────────────────

@app.errorhandler(404)
def not_found(e):
    return jsonify({'error': 'Resource not found'}), 404

@app.errorhandler(500)
def internal_error(e):
    return jsonify({'error': 'Internal server error'}), 500

# ── Entry Point ───────────────────────────────────────────────────────────────

if __name__ == '__main__':
    print("=" * 60)
    print("Starting QuizMaster Application")
    print("Access at: http://localhost:5000")
    print("=" * 60)
    socketio.run(app, debug=True, port=5000, host='0.0.0.0')
