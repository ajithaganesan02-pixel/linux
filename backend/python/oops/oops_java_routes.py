"""
oops_java_routes.py
-------------------
Ready-to-paste Flask routes for the OOPS Java coding-question module.

HOW TO INTEGRATE INTO app.py
─────────────────────────────
Option A (recommended — keeps app.py clean):
    1. Place this file alongside app.py.
    2. In app.py, add these two lines right after `app = Flask(__name__)`:

           from oops_java_routes import oops_java_bp
           app.register_blueprint(oops_java_bp)

Option B (inline):
    Copy the functions below directly into app.py.
    They already use your existing get_db_connection() helper.

ENDPOINTS
─────────
    GET  /api/oops-java/questions            → paginated question list
    GET  /api/oops-java/questions/random     → random subset for a quiz
    GET  /api/oops-java/questions/<id>       → single question by id
    GET  /api/oops-java/difficulties         → available difficulty levels
    POST /api/oops-java/quiz/submit          → grade a submitted quiz
"""

from flask import Blueprint, jsonify, request, session
import psycopg2
from psycopg2.extras import RealDictCursor
import json
import traceback

# ── Blueprint (remove this block if pasting directly into app.py and use
#    your existing `app` object + `get_db_connection()` directly) ──────────
oops_java_bp = Blueprint('oops_java', __name__)

# Re-use the same DB config and helper already in app.py.
# If pasting inline, delete the next block entirely.
DB_CONFIG = {
    'host':     'localhost',
    'database': 'quiz_db',
    'user':     'quiz_user',
    'password': 'thinkpad',
}

def get_db_connection():
    """Mirrors the function already in app.py."""
    conn = psycopg2.connect(**DB_CONFIG)
    return conn


# ─────────────────────────────────────────────────────────────────────────────
# Helper: serialise a RealDictRow so JSONB fields are returned as dicts,
# not raw strings.
# ─────────────────────────────────────────────────────────────────────────────

def serialise_question(row: dict) -> dict:
    """
    Convert a database row into a clean JSON-safe dict.
    • rules: already a dict when fetched via RealDictCursor + JSONB column.
    • created_at: convert datetime → ISO string.
    """
    q = dict(row)
    # JSONB comes back as a dict from psycopg2 automatically
    if isinstance(q.get('rules'), str):
        q['rules'] = json.loads(q['rules'])
    if q.get('created_at'):
        q['created_at'] = q['created_at'].isoformat()
    return q


# ─────────────────────────────────────────────────────────────────────────────
# ROUTE 1 — GET /api/oops-java/questions
# Returns a paginated list of questions, optionally filtered by difficulty.
#
# Query params:
#   difficulty  Easy | Medium | Hard | Expert   (default: all)
#   page        page number, 1-based             (default: 1)
#   per_page    rows per page, max 100           (default: 20)
# ─────────────────────────────────────────────────────────────────────────────

@oops_java_bp.route('/api/oops-java/questions', methods=['GET'])
def get_oops_java_questions():
    """
    Paginated question list.
    Example: GET /api/oops-java/questions?difficulty=Easy&page=1&per_page=10
    """
    difficulty = request.args.get('difficulty')      # optional filter
    page       = max(int(request.args.get('page', 1)), 1)
    per_page   = min(int(request.args.get('per_page', 20)), 100)
    offset     = (page - 1) * per_page

    valid_difficulties = ('Easy', 'Medium', 'Hard', 'Expert')
    if difficulty and difficulty not in valid_difficulties:
        return jsonify({'error': f"Invalid difficulty. Choose from: {valid_difficulties}"}), 400

    try:
        conn = get_db_connection()
        cur  = conn.cursor(cursor_factory=RealDictCursor)

        # Build query conditionally to avoid SQL injection via string formatting
        if difficulty:
            # Count total rows for pagination metadata
            cur.execute(
                'SELECT COUNT(*) AS total FROM oops_java_questions WHERE difficulty = %s',
                (difficulty,)
            )
            total = cur.fetchone()['total']

            cur.execute(
                '''SELECT id, question_no, subject, difficulty,
                          question_text, hint, rules, expected_function_signature
                   FROM   oops_java_questions
                   WHERE  difficulty = %s
                   ORDER  BY question_no
                   LIMIT  %s OFFSET %s''',
                (difficulty, per_page, offset)
            )
        else:
            cur.execute('SELECT COUNT(*) AS total FROM oops_java_questions')
            total = cur.fetchone()['total']

            cur.execute(
                '''SELECT id, question_no, subject, difficulty,
                          question_text, hint, rules, expected_function_signature
                   FROM   oops_java_questions
                   ORDER  BY question_no
                   LIMIT  %s OFFSET %s''',
                (per_page, offset)
            )

        questions = [serialise_question(r) for r in cur.fetchall()]
        cur.close()
        conn.close()

        return jsonify({
            'success':    True,
            'questions':  questions,
            'total':      total,
            'page':       page,
            'per_page':   per_page,
            'total_pages': (total + per_page - 1) // per_page,
        })

    except Exception as e:
        traceback.print_exc()
        return jsonify({'success': False, 'error': str(e)}), 500


# ─────────────────────────────────────────────────────────────────────────────
# ROUTE 2 — GET /api/oops-java/questions/random
# Returns N random questions, safe for concurrent multi-user quizzes.
# PostgreSQL's TABLESAMPLE BERNOULLI or ORDER BY RANDOM() is used here;
# for tables up to ~10 000 rows ORDER BY RANDOM() is fast enough.
#
# Query params:
#   difficulty  Easy | Medium | Hard | Expert   (default: all)
#   count       number of questions to return   (default: 10, max: 50)
# ─────────────────────────────────────────────────────────────────────────────

@oops_java_bp.route('/api/oops-java/questions/random', methods=['GET'])
def get_random_oops_java_questions():
    """
    Returns `count` random questions, optionally filtered by difficulty.
    Each call produces a fresh random set — no shared state between users.

    Example: GET /api/oops-java/questions/random?difficulty=Medium&count=5
    """
    difficulty = request.args.get('difficulty')
    count      = min(int(request.args.get('count', 10)), 50)   # cap at 50

    valid_difficulties = ('Easy', 'Medium', 'Hard', 'Expert')
    if difficulty and difficulty not in valid_difficulties:
        return jsonify({'error': f"Invalid difficulty. Choose from: {valid_difficulties}"}), 400

    try:
        conn = get_db_connection()
        # Use a fresh connection per request → multi-user safe.
        # PostgreSQL handles concurrency; no application-level locking needed.
        cur  = conn.cursor(cursor_factory=RealDictCursor)

        if difficulty:
            cur.execute(
                '''SELECT id, question_no, subject, difficulty,
                          question_text, hint, rules, expected_function_signature
                   FROM   oops_java_questions
                   WHERE  difficulty = %s
                   ORDER  BY RANDOM()
                   LIMIT  %s''',
                (difficulty, count)
            )
        else:
            cur.execute(
                '''SELECT id, question_no, subject, difficulty,
                          question_text, hint, rules, expected_function_signature
                   FROM   oops_java_questions
                   ORDER  BY RANDOM()
                   LIMIT  %s''',
                (count,)
            )

        questions = [serialise_question(r) for r in cur.fetchall()]
        cur.close()
        conn.close()

        if not questions:
            return jsonify({'success': False, 'error': 'No questions found'}), 404

        return jsonify({
            'success':   True,
            'questions': questions,
            'count':     len(questions),
            'difficulty': difficulty or 'all',
        })

    except Exception as e:
        traceback.print_exc()
        return jsonify({'success': False, 'error': str(e)}), 500


# ─────────────────────────────────────────────────────────────────────────────
# ROUTE 3 — GET /api/oops-java/questions/<int:question_id>
# Fetch a single question by its database id.
# Useful when the frontend needs to show a specific question.
# ─────────────────────────────────────────────────────────────────────────────

@oops_java_bp.route('/api/oops-java/questions/<int:question_id>', methods=['GET'])
def get_single_oops_java_question(question_id: int):
    """
    Returns a single question by its primary-key id.
    Example: GET /api/oops-java/questions/42
    """
    try:
        conn = get_db_connection()
        cur  = conn.cursor(cursor_factory=RealDictCursor)

        cur.execute(
            '''SELECT id, question_no, subject, difficulty,
                      question_text, hint, rules, expected_function_signature
               FROM   oops_java_questions
               WHERE  id = %s''',
            (question_id,)
        )
        row = cur.fetchone()
        cur.close()
        conn.close()

        if not row:
            return jsonify({'success': False, 'error': 'Question not found'}), 404

        return jsonify({'success': True, 'question': serialise_question(row)})

    except Exception as e:
        traceback.print_exc()
        return jsonify({'success': False, 'error': str(e)}), 500


# ─────────────────────────────────────────────────────────────────────────────
# ROUTE 4 — GET /api/oops-java/difficulties
# Returns the distinct difficulty levels actually present in the table,
# along with a count per level — useful to populate a filter dropdown.
# ─────────────────────────────────────────────────────────────────────────────

@oops_java_bp.route('/api/oops-java/difficulties', methods=['GET'])
def get_difficulties():
    """
    Returns counts per difficulty level.
    Response: { "Easy": 100, "Medium": 100, "Hard": 80, "Expert": 120 }
    """
    try:
        conn = get_db_connection()
        cur  = conn.cursor(cursor_factory=RealDictCursor)

        cur.execute(
            '''SELECT difficulty, COUNT(*) AS count
               FROM   oops_java_questions
               GROUP  BY difficulty
               ORDER  BY CASE difficulty
                           WHEN 'Easy'   THEN 1
                           WHEN 'Medium' THEN 2
                           WHEN 'Hard'   THEN 3
                           WHEN 'Expert' THEN 4
                         END'''
        )
        rows = cur.fetchall()
        cur.close()
        conn.close()

        result = {r['difficulty']: r['count'] for r in rows}
        return jsonify({'success': True, 'difficulties': result})

    except Exception as e:
        traceback.print_exc()
        return jsonify({'success': False, 'error': str(e)}), 500


# ─────────────────────────────────────────────────────────────────────────────
# ROUTE 5 — POST /api/oops-java/quiz/submit
# Grades a quiz submission for OOPS Java questions.
# These are coding/theory questions without a fixed MCQ answer,
# so grading is based on the student's self-assessment (mark_correct).
#
# Request body (JSON):
#   {
#     "answers": [
#       { "question_id": 5, "mark_correct": true  },
#       { "question_id": 9, "mark_correct": false }
#     ],
#     "difficulty": "Easy",
#     "time_taken": 180
#   }
# ─────────────────────────────────────────────────────────────────────────────

@oops_java_bp.route('/api/oops-java/quiz/submit', methods=['POST'])
def submit_oops_java_quiz():
    """
    Records a quiz attempt and returns score + per-question feedback.

    Unlike MCQ quizzes, OOPS Java questions are open-ended coding tasks.
    The student marks each answer correct/incorrect themselves
    (or you extend this to a code-execution grader later).
    Results are stored in quiz_attempts using category='OOPS_Java'
    so they show up correctly in your existing leaderboard/history.
    """
    if 'user_id' not in session:
        return jsonify({'error': 'Not logged in'}), 401

    try:
        data       = request.get_json(force=True)
        answers    = data.get('answers', [])      # list of {question_id, mark_correct}
        difficulty = data.get('difficulty', 'Mixed')
        time_taken = int(data.get('time_taken', 0))

        if not answers:
            return jsonify({'error': 'No answers submitted'}), 400

        # ── Fetch the questions that were answered ──────────────────────
        q_ids = [int(a['question_id']) for a in answers]

        conn = get_db_connection()
        cur  = conn.cursor(cursor_factory=RealDictCursor)

        cur.execute(
            '''SELECT id, question_no, question_text,
                      hint, expected_function_signature, difficulty
               FROM   oops_java_questions
               WHERE  id = ANY(%s)''',
            (q_ids,)
        )
        questions_map = {row['id']: dict(row) for row in cur.fetchall()}

        # ── Grade ────────────────────────────────────────────────────────
        score   = 0
        total   = len(answers)
        details = []

        for answer in answers:
            qid          = int(answer['question_id'])
            mark_correct = bool(answer.get('mark_correct', False))
            question     = questions_map.get(qid)

            if not question:
                continue                      # skip unknown ids gracefully

            if mark_correct:
                score += 1

            details.append({
                'question_id':               qid,
                'question_no':               question['question_no'],
                'question_text':             question['question_text'],
                'expected_function_signature': question['expected_function_signature'],
                'hint':                      question['hint'],
                'difficulty':                question['difficulty'],
                'marked_correct':            mark_correct,
            })

        percentage = round((score / total) * 100, 2) if total else 0.0

        # ── Persist attempt in existing quiz_attempts table ──────────────
        # Category 'OOPS_Java' distinguishes these from MCQ attempts.
        cur.execute(
            '''INSERT INTO quiz_attempts
                   (user_id, score, total_questions, time_taken,
                    category, quiz_mode)
               VALUES (%s, %s, %s, %s, %s, %s)
               RETURNING attempt_id''',
            (session['user_id'], score, total, time_taken,
             f'OOPS_Java_{difficulty}', 'oops_java')
        )
        attempt_id = cur.fetchone()['attempt_id']
        conn.commit()

        cur.close()
        conn.close()

        return jsonify({
            'success':    True,
            'attempt_id': attempt_id,
            'score':      score,
            'total':      total,
            'percentage': percentage,
            'details':    details,
        })

    except Exception as e:
        traceback.print_exc()
        return jsonify({'success': False, 'error': str(e)}), 500


        