# from flask import Blueprint, request, jsonify, session
# from psycopg2.extras import RealDictCursor
# import psycopg2
# import traceback
# from core.config import get_db_connection

# submit_technical_quiz_bp = Blueprint('submit_technical_quiz', __name__)


# @submit_technical_quiz_bp.route('/api/submit-technical-quiz', methods=['POST'])
# def submit_technical_quiz():
#     """Submit technical quiz (study mode or mock interview)"""
#     if 'user_id' not in session:
#         return jsonify({'error': 'Unauthorized'}), 401

#     try:
#         data       = request.get_json()
#         answers    = data.get('answers', {})
#         time_taken = data.get('time_taken', 0)
#         quiz_mode  = data.get('quiz_mode', 'technical')
#         category   = data.get('category', 'Technical')

#         if not answers:
#             return jsonify({'error': 'No answers provided'}), 400

#         conn = get_db_connection()
#         cur  = conn.cursor(cursor_factory=RealDictCursor)

#         question_ids = [int(qid) for qid in answers.keys()]

#         if not question_ids:
#             return jsonify({'error': 'No questions answered'}), 400

#         cur.execute('''
#             SELECT question_id, correct_answer, question_text,
#                    option_a, option_b, option_c, option_d,
#                    difficulty, category, explanation
#             FROM questions
#             WHERE question_id = ANY(%s)
#         ''', (question_ids,))
#         questions = cur.fetchall()

#         if not questions:
#             cur.close(); conn.close()
#             return jsonify({'error': 'Invalid questions'}), 400

#         # Calculate score
#         score           = 0
#         total_questions = len(questions)
#         for question in questions:
#             qid            = str(question['question_id'])
#             user_answer    = answers.get(qid, '').upper()
#             correct_answer = question['correct_answer'].upper()
#             if user_answer == correct_answer:
#                 score += 1

#         percentage = round((score / total_questions) * 100, 2) if total_questions > 0 else 0

#         # Save quiz attempt
#         try:
#             cur.execute('''
#                 INSERT INTO quiz_attempts
#                 (user_id, score, total_questions, percentage, time_taken, category, quiz_mode)
#                 VALUES (%s, %s, %s, %s, %s, %s, %s)
#                 RETURNING attempt_id
#             ''', (session['user_id'], score, total_questions, percentage, time_taken, category, quiz_mode))
#             attempt_id = cur.fetchone()['attempt_id']
#         except psycopg2.errors.UndefinedColumn:
#             conn.rollback()
#             cur.execute('''
#                 INSERT INTO quiz_attempts
#                 (user_id, score, total_questions, percentage, time_taken, category)
#                 VALUES (%s, %s, %s, %s, %s, %s)
#                 RETURNING attempt_id
#             ''', (session['user_id'], score, total_questions, percentage, time_taken, category))
#             attempt_id = cur.fetchone()['attempt_id']

#         # Save individual answers
#         for question in questions:
#             qid        = str(question['question_id'])
#             user_ans   = answers.get(qid, '').upper()
#             is_correct = user_ans == question['correct_answer'].upper()
#             cur.execute('''
#                 INSERT INTO user_answers (attempt_id, question_id, user_answer, is_correct)
#                 VALUES (%s, %s, %s, %s)
#             ''', (attempt_id, int(qid), user_ans or None, is_correct))

#         conn.commit()
#         cur.close(); conn.close()

#         return jsonify({
#             'success': True,
#             'score': score,
#             'total': total_questions,
#             'percentage': percentage,
#             'attempt_id': attempt_id
#         })

#     except Exception as e:
#         print(f"Error in submit_technical_quiz: {str(e)}")
#         traceback.print_exc()
#         return jsonify({'error': str(e)}), 500

import traceback

import psycopg2
from api.leaderboard.leaderboard_data import award_xp_after_quiz
from core.config import get_db_connection
from flask import Blueprint, jsonify, request, session
from psycopg2.extras import RealDictCursor

submit_technical_quiz_bp = Blueprint("submit_technical_quiz", __name__)


@submit_technical_quiz_bp.route("/api/submit-technical-quiz", methods=["POST"])
def submit_technical_quiz():
    """Submit technical quiz (study mode or mock interview)"""
    if "user_id" not in session:
        return jsonify({"error": "Unauthorized"}), 401

    try:
        data = request.get_json()
        answers = data.get("answers", {})
        time_taken = data.get("time_taken", 0)
        quiz_mode = data.get("quiz_mode", "technical")
        category = data.get("category", "Technical")

        if not answers:
            return jsonify({"error": "No answers provided"}), 400

        conn = get_db_connection()
        cur = conn.cursor(cursor_factory=RealDictCursor)

        question_ids = [int(qid) for qid in answers.keys()]

        if not question_ids:
            return jsonify({"error": "No questions answered"}), 400

        cur.execute(
            """
            SELECT question_id, correct_answer, question_text,
                   option_a, option_b, option_c, option_d,
                   difficulty, category, explanation
            FROM questions
            WHERE question_id = ANY(%s)
        """,
            (question_ids,),
        )
        questions = cur.fetchall()

        if not questions:
            cur.close()
            conn.close()
            return jsonify({"error": "Invalid questions"}), 400

        # Calculate score
        score = 0
        total_questions = len(questions)
        for question in questions:
            qid = str(question["question_id"])
            user_answer = answers.get(qid, "").upper()
            correct_answer = question["correct_answer"].upper()
            if user_answer == correct_answer:
                score += 1

        percentage = round((score / total_questions) * 100, 2) if total_questions > 0 else 0

        # Save quiz attempt
        try:
            cur.execute(
                """
                INSERT INTO quiz_attempts
                (user_id, score, total_questions, percentage, time_taken, category, quiz_mode)
                VALUES (%s, %s, %s, %s, %s, %s, %s)
                RETURNING attempt_id
            """,
                (
                    session["user_id"],
                    score,
                    total_questions,
                    percentage,
                    time_taken,
                    category,
                    quiz_mode,
                ),
            )
            attempt_id = cur.fetchone()["attempt_id"]
        except psycopg2.errors.UndefinedColumn:
            conn.rollback()
            cur.execute(
                """
                INSERT INTO quiz_attempts
                (user_id, score, total_questions, percentage, time_taken, category)
                VALUES (%s, %s, %s, %s, %s, %s)
                RETURNING attempt_id
            """,
                (session["user_id"], score, total_questions, percentage, time_taken, category),
            )
            attempt_id = cur.fetchone()["attempt_id"]

        # Save individual answers
        for question in questions:
            qid = str(question["question_id"])
            user_ans = answers.get(qid, "").upper()
            is_correct = user_ans == question["correct_answer"].upper()
            cur.execute(
                """
                INSERT INTO user_answers (attempt_id, question_id, user_answer, is_correct)
                VALUES (%s, %s, %s, %s)
            """,
                (attempt_id, int(qid), user_ans or None, is_correct),
            )

        conn.commit()

        # ── Award XP, update streak & badge, invalidate leaderboard cache ──
        award_xp_after_quiz(
            conn, session["user_id"], attempt_id, score, total_questions, time_taken
        )

        cur.close()
        conn.close()

        return jsonify(
            {
                "success": True,
                "score": score,
                "total": total_questions,
                "percentage": percentage,
                "attempt_id": attempt_id,
            }
        )

    except Exception as e:
        print(f"Error in submit_technical_quiz: {str(e)}")
        traceback.print_exc()
        return jsonify({"error": str(e)}), 500
