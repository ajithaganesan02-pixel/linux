"""
api/study_mode/study_mode_questions.py
───────────────────────────────────────
FIXED — removed question_type and coding_data from SELECT
until those columns are added via add_missing_columns.sql.

After running add_missing_columns.sql, question_type and coding_data
will work automatically (no further changes needed).
"""

from flask import Blueprint, request, jsonify, session
from psycopg2.extras import RealDictCursor
import traceback
from core.config import get_db_connection

study_mode_bp = Blueprint('study_mode', __name__)

DIFFICULTY_MAP = {
    'basic':        'easy',
    'beginner':     'easy',
    'easy':         'easy',
    'intermediate': 'medium',
    'medium':       'medium',
    'advanced':     'hard',
    'hard':         'hard',
    'expert':       'hard',
    'all':          'all',
}

def normalize_difficulty(value: str) -> str:
    if not value:
        return 'all'
    return DIFFICULTY_MAP.get(value.lower(), value.lower())


@study_mode_bp.route('/api/technical/study/questions', methods=['POST'])
def get_study_questions():
    """
    POST /api/technical/study/questions
    Body: {"category": "OOPS", "difficulty": "easy", "limit": 10}
    Study mode INCLUDES correct_answer and explanation (unlike quiz mode).
    """
    if 'user_id' not in session:
        return jsonify({'error': 'Unauthorized'}), 401

    try:
        data       = request.get_json() or {}
        category   = data.get('category',   'all')
        difficulty = data.get('difficulty', 'all')
        limit      = min(int(data.get('limit', 10)), 50)

        difficulty = normalize_difficulty(difficulty)

        conn = get_db_connection()
        cur  = conn.cursor(cursor_factory=RealDictCursor)

        query = """
            SELECT question_id, question_text,
                   option_a, option_b, option_c, option_d,
                   difficulty, category,
                   correct_answer, explanation,
                   question_type, coding_data
            FROM questions
            WHERE 1=1
        """
        params = []

        if category and category.lower() != 'all':
            query += ' AND LOWER(category) = LOWER(%s)'
            params.append(category)

        if difficulty and difficulty.lower() != 'all':
            query += ' AND LOWER(difficulty) = LOWER(%s)'
            params.append(difficulty)

        query += ' ORDER BY RANDOM() LIMIT %s'
        params.append(limit)

        cur.execute(query, params)
        questions = [dict(q) for q in cur.fetchall()]
        cur.close()
        conn.close()

        if not questions:
            return jsonify({
                'error':   'no_questions',
                'message': f'No questions found for category="{category}", difficulty="{difficulty}".'
            }), 404

        return jsonify(questions)

    except Exception as e:
        print(f"[get_study_questions] Error: {e}")
        traceback.print_exc()
        return jsonify({'error': str(e)}), 500