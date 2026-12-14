# # # # # """
# # # # # api/questions/get_questions.py
# # # # # _fetch_questions always returns a plain JSON array on success.
# # # # # On error, returns {"error": "...", "message": "..."} with appropriate status.
# # # # # """

# # # # # from flask import Blueprint, request, jsonify, session
# # # # # from psycopg2.extras import RealDictCursor
# # # # # import traceback
# # # # # from core.config import get_db_connection

# # # # # questions_bp = Blueprint('questions', __name__)


# # # # # def _fetch_questions(category, difficulty, limit):
# # # # #     """
# # # # #     Core question fetcher shared by get_questions and custom_questions.

# # # # #     Returns a Flask JSON response:
# # # # #       - 200  →  plain array of question objects
# # # # #       - 404  →  {"error": "no_questions", "message": "..."}
# # # # #       - 500  →  {"error": "..."}

# # # # #     correct_answer and explanation are intentionally EXCLUDED from quiz-play
# # # # #     responses so they can't be read in browser DevTools.
# # # # #     Study mode uses its own endpoint that includes those fields.
# # # # #     """
# # # # #     conn = get_db_connection()
# # # # #     cur  = conn.cursor(cursor_factory=RealDictCursor)

# # # # #     query  = """
# # # # #         SELECT question_id, question_text,
# # # # #                option_a, option_b, option_c, option_d,
# # # # #                difficulty, category, question_type, coding_data
# # # # #         FROM questions
# # # # #         WHERE 1=1
# # # # #     """
# # # # #     params = []

# # # # #     if category and category.lower() != 'all':
# # # # #         query += ' AND LOWER(category) = LOWER(%s)'
# # # # #         params.append(category)

# # # # #     if difficulty and difficulty.lower() != 'all':
# # # # #         query += ' AND LOWER(difficulty) = LOWER(%s)'
# # # # #         params.append(difficulty)

# # # # #     query += ' ORDER BY RANDOM() LIMIT %s'
# # # # #     params.append(limit)

# # # # #     cur.execute(query, params)
# # # # #     questions = [dict(q) for q in cur.fetchall()]   # explicit dict conversion
# # # # #     cur.close()
# # # # #     conn.close()

# # # # #     if not questions:
# # # # #         return jsonify({
# # # # #             'error':   'no_questions',
# # # # #             'message': (
# # # # #                 f'No questions found for category="{category}", '
# # # # #                 f'difficulty="{difficulty}". '
# # # # #                 'Run: python migrations/run_migration.py'
# # # # #             )
# # # # #         }), 404

# # # # #     return jsonify(questions)   # ← plain array


# # # # # @questions_bp.route('/api/questions')
# # # # # def get_questions():
# # # # #     """GET /api/questions?category=DSA&difficulty=medium&limit=10"""
# # # # #     if 'user_id' not in session:
# # # # #         return jsonify({'error': 'Unauthorized'}), 401

# # # # #     try:
# # # # #         limit      = request.args.get('limit',      10,    type=int)
# # # # #         category   = request.args.get('category',   'all')
# # # # #         difficulty = request.args.get('difficulty', 'all')

# # # # #         return _fetch_questions(category, difficulty, min(max(limit, 1), 50))

# # # # #     except Exception as e:
# # # # #         print(f"[get_questions] Error: {e}")
# # # # #         traceback.print_exc()
# # # # #         return jsonify({'error': str(e)}), 500

# # # # """
# # # # api/questions/get_questions.py
# # # # ──────────────────────────────
# # # # Fixed version — handles OOPS questions correctly.

# # # # ROOT CAUSE OF "0 questions / loading failed":
# # # #   The questions table stores difficulty as: easy | medium | hard
# # # #   But the frontend/API may request:         Basic | Intermediate | Advanced
# # # #   This mismatch causes 0 results.

# # # #   This fixed version normalizes ALL inputs so they always match.
# # # # """

# # # # from flask import Blueprint, jsonify, request
# # # # import psycopg2
# # # # from psycopg2.extras import RealDictCursor
# # # # import traceback

# # # # questions_bp = Blueprint('questions', __name__)

# # # # DB_CONFIG = {
# # # #     "host":     "localhost",
# # # #     "dbname":   "quiz_db",
# # # #     "user":     "quiz_user",
# # # #     "password": "thinkpad",
# # # #     "port":     5432,
# # # # }

# # # # def get_db_connection():
# # # #     return psycopg2.connect(**DB_CONFIG)


# # # # # ── Normalize any difficulty label to DB value ────────────────────────────────
# # # # # DB stores: easy | medium | hard
# # # # # Frontend/API may send: Basic | Intermediate | Advanced | Easy | Medium | Hard
# # # # DIFFICULTY_MAP = {
# # # #     # Frontend/legacy labels
# # # #     'basic':        'easy',
# # # #     'beginner':     'easy',
# # # #     'easy':         'easy',
# # # #     'intermediate': 'medium',
# # # #     'medium':       'medium',
# # # #     'advanced':     'hard',
# # # #     'hard':         'hard',
# # # #     'expert':       'hard',
# # # # }

# # # # def normalize_difficulty(value: str) -> str | None:
# # # #     """Returns DB-valid difficulty or None if invalid."""
# # # #     if not value:
# # # #         return None
# # # #     return DIFFICULTY_MAP.get(value.lower())


# # # # # ─────────────────────────────────────────────────────────────────────────────
# # # # # GET /api/questions
# # # # # Query params:
# # # # #   category   → e.g. OOPS, DSA, Python  (case-insensitive)
# # # # #   difficulty → easy | medium | hard | Basic | Intermediate | Advanced
# # # # #   limit      → number of questions (default 10, max 100)
# # # # #   offset     → for pagination (default 0)
# # # # # ─────────────────────────────────────────────────────────────────────────────

# # # # @questions_bp.route('/api/questions', methods=['GET'])
# # # # def get_questions():
# # # #     category   = request.args.get('category', '').strip()
# # # #     difficulty = request.args.get('difficulty', '').strip()
# # # #     limit      = min(int(request.args.get('limit',  10)),  100)
# # # #     offset     = max(int(request.args.get('offset',  0)),    0)

# # # #     # Normalize difficulty → always lowercase easy/medium/hard
# # # #     norm_difficulty = normalize_difficulty(difficulty) if difficulty else None
# # # #     if difficulty and not norm_difficulty:
# # # #         return jsonify({
# # # #             'success': False,
# # # #             'error':   f"Invalid difficulty '{difficulty}'. Use: easy, medium, hard"
# # # #         }), 400

# # # #     try:
# # # #         conn = get_db_connection()
# # # #         cur  = conn.cursor(cursor_factory=RealDictCursor)

# # # #         # Build WHERE clause dynamically
# # # #         conditions = []
# # # #         params     = []

# # # #         if category:
# # # #             # Case-insensitive category match
# # # #             conditions.append("UPPER(category) = UPPER(%s)")
# # # #             params.append(category)

# # # #         if norm_difficulty:
# # # #             conditions.append("difficulty = %s")
# # # #             params.append(norm_difficulty)

# # # #         where = ("WHERE " + " AND ".join(conditions)) if conditions else ""

# # # #         # Get total count
# # # #         cur.execute(f"SELECT COUNT(*) AS total FROM questions {where}", params)
# # # #         total = cur.fetchone()['total']

# # # #         # Get questions
# # # #         cur.execute(f"""
# # # #             SELECT
# # # #                 question_id,
# # # #                 category,
# # # #                 difficulty,
# # # #                 question_text,
# # # #                 option_a,
# # # #                 option_b,
# # # #                 option_c,
# # # #                 option_d,
# # # #                 correct_answer,
# # # #                 explanation
# # # #             FROM questions
# # # #             {where}
# # # #             ORDER BY question_id
# # # #             LIMIT %s OFFSET %s
# # # #         """, params + [limit, offset])

# # # #         questions = [dict(row) for row in cur.fetchall()]

# # # #         cur.close()
# # # #         conn.close()

# # # #         return jsonify({
# # # #             'success':   True,
# # # #             'questions': questions,
# # # #             'total':     total,
# # # #             'limit':     limit,
# # # #             'offset':    offset,
# # # #         })

# # # #     except Exception as e:
# # # #         traceback.print_exc()
# # # #         return jsonify({'success': False, 'error': str(e)}), 500


# # # # # ─────────────────────────────────────────────────────────────────────────────
# # # # # GET /api/questions/random
# # # # # Returns N random questions for a quiz session
# # # # # Query params:
# # # # #   category   → OOPS | DSA | Python  (required)
# # # # #   difficulty → easy | medium | hard  (optional)
# # # # #   count      → number of questions   (default 10, max 50)
# # # # # ─────────────────────────────────────────────────────────────────────────────

# # # # @questions_bp.route('/api/questions/random', methods=['GET'])
# # # # def get_random_questions():
# # # #     category   = request.args.get('category', '').strip()
# # # #     difficulty = request.args.get('difficulty', '').strip()
# # # #     count      = min(int(request.args.get('count', 10)), 50)

# # # #     if not category:
# # # #         return jsonify({'success': False, 'error': 'category is required'}), 400

# # # #     norm_difficulty = normalize_difficulty(difficulty) if difficulty else None
# # # #     if difficulty and not norm_difficulty:
# # # #         return jsonify({
# # # #             'success': False,
# # # #             'error':   f"Invalid difficulty '{difficulty}'. Use: easy, medium, hard"
# # # #         }), 400

# # # #     try:
# # # #         conn = get_db_connection()
# # # #         cur  = conn.cursor(cursor_factory=RealDictCursor)

# # # #         conditions = ["UPPER(category) = UPPER(%s)"]
# # # #         params     = [category]

# # # #         if norm_difficulty:
# # # #             conditions.append("difficulty = %s")
# # # #             params.append(norm_difficulty)

# # # #         where = "WHERE " + " AND ".join(conditions)

# # # #         cur.execute(f"""
# # # #             SELECT
# # # #                 question_id,
# # # #                 category,
# # # #                 difficulty,
# # # #                 question_text,
# # # #                 option_a,
# # # #                 option_b,
# # # #                 option_c,
# # # #                 option_d,
# # # #                 correct_answer,
# # # #                 explanation
# # # #             FROM questions
# # # #             {where}
# # # #             ORDER BY RANDOM()
# # # #             LIMIT %s
# # # #         """, params + [count])

# # # #         questions = [dict(row) for row in cur.fetchall()]
# # # #         cur.close()
# # # #         conn.close()

# # # #         if not questions:
# # # #             return jsonify({
# # # #                 'success': False,
# # # #                 'error':   f'No questions found for category={category} difficulty={difficulty or "any"}'
# # # #             }), 404

# # # #         return jsonify({
# # # #             'success':    True,
# # # #             'questions':  questions,
# # # #             'count':      len(questions),
# # # #             'category':   category,
# # # #             'difficulty': norm_difficulty or 'all',
# # # #         })

# # # #     except Exception as e:
# # # #         traceback.print_exc()
# # # #         return jsonify({'success': False, 'error': str(e)}), 500


# # # """
# # # api/questions/get_questions.py
# # # ──────────────────────────────
# # # FIXED VERSION — keeps _fetch_questions (needed by custom_questions.py)
# # # AND adds difficulty normalization so OOPS questions load correctly.
# # # """

# # # from flask import Blueprint, request, jsonify, session
# # # from psycopg2.extras import RealDictCursor
# # # import traceback
# # # from core.config import get_db_connection

# # # questions_bp = Blueprint('questions', __name__)

# # # # ── Normalize ANY difficulty label → DB value (easy/medium/hard) ─────────────
# # # DIFFICULTY_MAP = {
# # #     'basic':        'easy',
# # #     'beginner':     'easy',
# # #     'easy':         'easy',
# # #     'intermediate': 'medium',
# # #     'medium':       'medium',
# # #     'advanced':     'hard',
# # #     'hard':         'hard',
# # #     'expert':       'hard',
# # #     'all':          'all',
# # # }

# # # def normalize_difficulty(value: str) -> str:
# # #     if not value:
# # #         return 'all'
# # #     return DIFFICULTY_MAP.get(value.lower(), value.lower())


# # # def _fetch_questions(category, difficulty, limit):
# # #     """
# # #     Core question fetcher shared by get_questions AND custom_questions.
# # #     Returns plain JSON array on success, error dict on failure.
# # #     correct_answer/explanation excluded so they cant be seen in DevTools.
# # #     """
# # #     conn = get_db_connection()
# # #     cur  = conn.cursor(cursor_factory=RealDictCursor)

# # #     # Normalize difficulty before querying — fixes Basic/Intermediate/Advanced
# # #     difficulty = normalize_difficulty(difficulty)

# # #     query  = """
# # #         SELECT question_id, question_text,
# # #                option_a, option_b, option_c, option_d,
# # #                difficulty, category, question_type, coding_data
# # #         FROM questions
# # #         WHERE 1=1
# # #     """
# # #     params = []

# # #     if category and category.lower() != 'all':
# # #         query += ' AND LOWER(category) = LOWER(%s)'
# # #         params.append(category)

# # #     if difficulty and difficulty.lower() != 'all':
# # #         query += ' AND LOWER(difficulty) = LOWER(%s)'
# # #         params.append(difficulty)

# # #     query += ' ORDER BY RANDOM() LIMIT %s'
# # #     params.append(limit)

# # #     cur.execute(query, params)
# # #     questions = [dict(q) for q in cur.fetchall()]
# # #     cur.close()
# # #     conn.close()

# # #     if not questions:
# # #         return jsonify({
# # #             'error':   'no_questions',
# # #             'message': (
# # #                 f'No questions found for category="{category}", '
# # #                 f'difficulty="{difficulty}". '
# # #                 'Run: python migrations/run_migration.py'
# # #             )
# # #         }), 404

# # #     return jsonify(questions)


# # # @questions_bp.route('/api/questions')
# # # def get_questions():
# # #     """GET /api/questions?category=OOPS&difficulty=easy&limit=10"""
# # #     if 'user_id' not in session:
# # #         return jsonify({'error': 'Unauthorized'}), 401

# # #     try:
# # #         limit      = request.args.get('limit',      10,    type=int)
# # #         category   = request.args.get('category',   'all')
# # #         difficulty = request.args.get('difficulty', 'all')

# # #         return _fetch_questions(category, difficulty, min(max(limit, 1), 50))

# # #     except Exception as e:
# # #         print(f"[get_questions] Error: {e}")
# # #         traceback.print_exc()
# # #         return jsonify({'error': str(e)}), 500


# # """
# # api/questions/get_questions.py
# # ──────────────────────────────
# # FIXED — removed question_type and coding_data columns that don't exist.
# # """

# # from flask import Blueprint, request, jsonify, session
# # from psycopg2.extras import RealDictCursor
# # import traceback
# # from core.config import get_db_connection

# # questions_bp = Blueprint('questions', __name__)

# # DIFFICULTY_MAP = {
# #     'basic':        'easy',
# #     'beginner':     'easy',
# #     'easy':         'easy',
# #     'intermediate': 'medium',
# #     'medium':       'medium',
# #     'advanced':     'hard',
# #     'hard':         'hard',
# #     'expert':       'hard',
# #     'all':          'all',
# # }

# # def normalize_difficulty(value: str) -> str:
# #     if not value:
# #         return 'all'
# #     return DIFFICULTY_MAP.get(value.lower(), value.lower())


# # def _fetch_questions(category, difficulty, limit):
# #     """
# #     Core question fetcher shared by get_questions AND custom_questions.
# #     Returns plain JSON array on success, error dict on failure.
# #     """
# #     conn = get_db_connection()
# #     cur  = conn.cursor(cursor_factory=RealDictCursor)

# #     difficulty = normalize_difficulty(difficulty)

# #     query = """
# #         SELECT question_id, question_text,
# #                option_a, option_b, option_c, option_d,
# #                difficulty, category
# #         FROM questions
# #         WHERE 1=1
# #     """
# #     params = []

# #     if category and category.lower() != 'all':
# #         query += ' AND LOWER(category) = LOWER(%s)'
# #         params.append(category)

# #     if difficulty and difficulty.lower() != 'all':
# #         query += ' AND LOWER(difficulty) = LOWER(%s)'
# #         params.append(difficulty)

# #     query += ' ORDER BY RANDOM() LIMIT %s'
# #     params.append(limit)

# #     cur.execute(query, params)
# #     questions = [dict(q) for q in cur.fetchall()]
# #     cur.close()
# #     conn.close()

# #     if not questions:
# #         return jsonify({
# #             'error':   'no_questions',
# #             'message': (
# #                 f'No questions found for category="{category}", '
# #                 f'difficulty="{difficulty}".'
# #             )
# #         }), 404

# #     return jsonify(questions)


# # @questions_bp.route('/api/questions')
# # def get_questions():
# #     """GET /api/questions?category=OOPS&difficulty=easy&limit=10"""
# #     if 'user_id' not in session:
# #         return jsonify({'error': 'Unauthorized'}), 401

# #     try:
# #         limit      = request.args.get('limit',      10,    type=int)
# #         category   = request.args.get('category',   'all')
# #         difficulty = request.args.get('difficulty', 'all')

# #         return _fetch_questions(category, difficulty, min(max(limit, 1), 50))

# #     except Exception as e:
# #         print(f"[get_questions] Error: {e}")
# #         traceback.print_exc()
# #         return jsonify({'error': str(e)}), 500
# """
# api/questions/get_questions.py
# ──────────────────────────────
# FINAL FIXED VERSION
#   ✓ _fetch_questions restored (needed by custom_questions.py)
#   ✓ difficulty normalization (Basic/Intermediate/Advanced → easy/medium/hard)
#   ✓ uses correct columns that exist in your DB
#   ✓ uses core.config.get_db_connection (not hardcoded credentials)
# """

# from flask import Blueprint, request, jsonify, session
# from psycopg2.extras import RealDictCursor
# import traceback
# from core.config import get_db_connection

# questions_bp = Blueprint('questions', __name__)

# DIFFICULTY_MAP = {
#     'basic':        'easy',
#     'beginner':     'easy',
#     'easy':         'easy',
#     'intermediate': 'medium',
#     'medium':       'medium',
#     'advanced':     'hard',
#     'hard':         'hard',
#     'expert':       'hard',
#     'all':          'all',
# }

# def normalize_difficulty(value: str) -> str:
#     if not value:
#         return 'all'
#     return DIFFICULTY_MAP.get(value.lower(), value.lower())


# def _fetch_questions(category, difficulty, limit):
#     """
#     Core fetcher shared by get_questions AND custom_questions.
#     Returns plain JSON array on 200, error dict on 404/500.
#     correct_answer/explanation excluded so answers are hidden in DevTools.
#     """
#     conn = get_db_connection()
#     cur  = conn.cursor(cursor_factory=RealDictCursor)

#     # Normalize difficulty — converts Basic/Intermediate/Advanced to easy/medium/hard
#     difficulty = normalize_difficulty(difficulty)

#     query = """
#         SELECT question_id, question_text,
#                option_a, option_b, option_c, option_d,
#                difficulty, category,
#                question_type, coding_data
#         FROM questions
#         WHERE 1=1
#     """
#     params = []

#     if category and category.lower() != 'all':
#         query += ' AND LOWER(category) = LOWER(%s)'
#         params.append(category)

#     if difficulty and difficulty.lower() != 'all':
#         query += ' AND LOWER(difficulty) = LOWER(%s)'
#         params.append(difficulty)

#     query += ' ORDER BY RANDOM() LIMIT %s'
#     params.append(limit)

#     cur.execute(query, params)
#     questions = [dict(q) for q in cur.fetchall()]
#     cur.close()
#     conn.close()

#     if not questions:
#         return jsonify({
#             'error':   'no_questions',
#             'message': (
#                 f'No questions found for category="{category}", '
#                 f'difficulty="{difficulty}".'
#             )
#         }), 404

#     return jsonify(questions)


# @questions_bp.route('/api/questions')
# def get_questions():
#     """GET /api/questions?category=OOPS&difficulty=easy&limit=10"""
#     if 'user_id' not in session:
#         return jsonify({'error': 'Unauthorized'}), 401

#     try:
#         limit      = request.args.get('limit',      10,    type=int)
#         category   = request.args.get('category',   'all')
#         difficulty = request.args.get('difficulty', 'all')

#         return _fetch_questions(category, difficulty, min(max(limit, 1), 50))

#     except Exception as e:
#         print(f"[get_questions] Error: {e}")
# #         traceback.print_exc()
# #         return jsonify({'error': str(e)}), 500

#     """
# api/questions/get_questions.py — FINAL CLEAN VERSION
# """
import traceback

from core.config import get_db_connection
from flask import Blueprint, jsonify, request, session
from psycopg2.extras import RealDictCursor

questions_bp = Blueprint("questions", __name__)

DIFFICULTY_MAP = {
    "basic": "easy",
    "beginner": "easy",
    "easy": "easy",
    "intermediate": "medium",
    "medium": "medium",
    "advanced": "hard",
    "hard": "hard",
    "expert": "hard",
    "all": "all",
}


def normalize_difficulty(value: str) -> str:
    if not value:
        return "all"
    return DIFFICULTY_MAP.get(value.lower(), value.lower())


def _fetch_questions(category, difficulty, limit):
    """Shared by get_questions AND custom_questions. Returns plain array."""
    conn = get_db_connection()
    cur = conn.cursor(cursor_factory=RealDictCursor)
    difficulty = normalize_difficulty(difficulty)

    query = """
        SELECT question_id, question_text,
               option_a, option_b, option_c, option_d,
               difficulty, category
        FROM questions WHERE 1=1
    """
    params = []
    if category and category.lower() != "all":
        query += " AND LOWER(category) = LOWER(%s)"
        params.append(category)
    if difficulty and difficulty.lower() != "all":
        query += " AND LOWER(difficulty) = LOWER(%s)"
        params.append(difficulty)
    query += " ORDER BY RANDOM() LIMIT %s"
    params.append(limit)

    cur.execute(query, params)
    questions = [dict(q) for q in cur.fetchall()]
    cur.close()
    conn.close()

    if not questions:
        return jsonify(
            {
                "error": "no_questions",
                "message": f'No questions found for category="{category}", difficulty="{difficulty}".',
            }
        ), 404
    return jsonify(questions)


@questions_bp.route("/api/questions")
def get_questions():
    if "user_id" not in session:
        return jsonify({"error": "Unauthorized"}), 401
    try:
        limit = request.args.get("limit", 10, type=int)
        category = request.args.get("category", "all")
        difficulty = request.args.get("difficulty", "all")
        return _fetch_questions(category, difficulty, min(max(limit, 1), 50))
    except Exception as e:
        traceback.print_exc()
        return jsonify({"error": str(e)}), 500
