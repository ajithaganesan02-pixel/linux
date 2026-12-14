"""
api/questions/custom_questions.py
Delegates to _fetch_questions which now always returns a plain array.
"""

from flask import Blueprint, request, jsonify, session
import traceback
from api.questions.get_questions import _fetch_questions

custom_questions_bp = Blueprint('custom_questions', __name__)


@custom_questions_bp.route('/api/questions/custom', methods=['POST'])
def get_custom_questions():
    """
    POST /api/questions/custom
    Body: {"category": "DSA", "difficulty": "medium", "limit": 10}
    Returns a plain array of question objects (no correct_answer exposed).
    """
    if 'user_id' not in session:
        return jsonify({'error': 'Unauthorized'}), 401

    try:
        data       = request.get_json() or {}
        category   = data.get('category',   'all')
        difficulty = data.get('difficulty', 'all')
        limit      = int(data.get('limit',  10))

        return _fetch_questions(category, difficulty, min(max(limit, 1), 50))

    except Exception as e:
        print(f"[get_custom_questions] Error: {e}")
        traceback.print_exc()
        return jsonify({'error': str(e)}), 500