# """
# api/mock_interview/mock_interview_questions.py
# Uses get_technical_categories() for a fresh DB-driven category list
# instead of the module-level TECHNICAL_CATEGORIES constant (which is
# resolved once at startup and may be stale or empty).
# """

# from flask import Blueprint, request, jsonify, session
# from psycopg2.extras import RealDictCursor
# import traceback
# from core.config import get_db_connection, get_technical_categories

# mock_interview_bp = Blueprint('mock_interview', __name__)


# @mock_interview_bp.route('/api/technical/mock-interview/questions', methods=['POST'])
# def get_mock_interview_questions():
#     """
#     POST /api/technical/mock-interview/questions
#     Body: {"num_questions": 20}
#     Returns a plain array of questions from ALL technical categories.
#     Includes correct_answer and explanation (revealed at end of interview).
#     """
#     if 'user_id' not in session:
#         return jsonify({'error': 'Unauthorized'}), 401

#     try:
#         data          = request.get_json() or {}
#         num_questions = int(data.get('num_questions', 20))

#         # Get a fresh list of technical categories from the DB
#         tech_categories = get_technical_categories()

#         if not tech_categories:
#             return jsonify({
#                 'error':   'no_categories',
#                 'message': (
#                     'No technical categories are configured. '
#                     'Run: python migrations/run_migration.py'
#                 )
#             }), 404

#         conn = get_db_connection()
#         cur  = conn.cursor(cursor_factory=RealDictCursor)

#         cur.execute("""
#             SELECT question_id, question_text,
#                    option_a, option_b, option_c, option_d,
#                    correct_answer, explanation,
#                    difficulty, category, question_type
#             FROM questions
#             WHERE category = ANY(%s)
#             ORDER BY RANDOM()
#             LIMIT %s
#         """, (tech_categories, min(num_questions, 50)))

#         questions = [dict(q) for q in cur.fetchall()]   # explicit dict conversion
#         cur.close()
#         conn.close()

#         if not questions:
#             return jsonify({
#                 'error':   'no_questions',
#                 'message': (
#                     'No questions found for technical categories. '
#                     'Run: python migrations/run_migration.py'
#                 )
#             }), 404

#         return jsonify(questions)   # ← plain array

#     except Exception as e:
#         print(f"[get_mock_interview_questions] Error: {e}")
#         traceback.print_exc()
#         return jsonify({'error': str(e)}), 500

"""
api/mock_interview/mock_interview_questions.py — FIXED VERSION
"""
from flask import Blueprint, request, jsonify, session
from psycopg2.extras import RealDictCursor
import traceback
from core.config import get_db_connection, get_technical_categories

mock_interview_bp = Blueprint('mock_interview', __name__)


@mock_interview_bp.route('/api/technical/mock-interview/questions', methods=['POST'])
def get_mock_interview_questions():
    if 'user_id' not in session:
        return jsonify({'error': 'Unauthorized'}), 401
    try:
        data          = request.get_json() or {}
        # Frontend sends either 'num_questions' or 'limit'
        num_questions = int(data.get('num_questions', data.get('limit', 20)))

        tech_categories = get_technical_categories()
        if not tech_categories:
            return jsonify({
                'error': 'no_categories',
                'message': 'No technical categories configured.'
            }), 404

        conn = get_db_connection()
        cur  = conn.cursor(cursor_factory=RealDictCursor)

        cur.execute("""
            SELECT question_id, question_text,
                   option_a, option_b, option_c, option_d,
                   correct_answer, explanation,
                   difficulty, category
            FROM questions
            WHERE UPPER(category) = ANY(%s)
            ORDER BY RANDOM()
            LIMIT %s
        """, ([c.upper() for c in tech_categories], min(num_questions, 50)))

        questions = [dict(q) for q in cur.fetchall()]
        cur.close()
        conn.close()

        if not questions:
            return jsonify({
                'error': 'no_questions',
                'message': 'No questions found for technical categories.'
            }), 404

        return jsonify(questions)

    except Exception as e:
        print(f"[get_mock_interview_questions] Error: {e}")
        traceback.print_exc()
        return jsonify({'error': str(e)}), 500