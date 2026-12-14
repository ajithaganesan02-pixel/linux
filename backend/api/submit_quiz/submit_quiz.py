# # from flask import Blueprint, request, jsonify, session
# # from psycopg2.extras import RealDictCursor
# # import psycopg2
# # import traceback
# # from core.config import get_db_connection

# # submit_quiz_bp = Blueprint('submit_quiz', __name__)


# # @submit_quiz_bp.route('/api/submit-quiz', methods=['POST'])
# # def submit_quiz():
# #     """Submit quiz answers and calculate score"""
# #     if 'user_id' not in session:
# #         return jsonify({'error': 'Unauthorized'}), 401

# #     try:
# #         data       = request.get_json()
# #         answers    = data.get('answers', {})
# #         time_taken = data.get('time_taken', 0)
# #         category   = data.get('category', session.get('category', 'General'))
# #         quiz_mode  = data.get('quiz_mode', 'standard')

# #         if not answers:
# #             return jsonify({'error': 'No answers provided'}), 400

# #         conn = get_db_connection()
# #         cur  = conn.cursor(cursor_factory=RealDictCursor)

# #         question_ids = [int(qid) for qid in answers.keys()]

# #         if not question_ids:
# #             return jsonify({'error': 'No questions answered'}), 400

# #         cur.execute('''
# #             SELECT question_id, correct_answer, question_text,
# #                    option_a, option_b, option_c, option_d,
# #                    difficulty, category, explanation
# #             FROM questions
# #             WHERE question_id = ANY(%s)
# #         ''', (question_ids,))
# #         questions = cur.fetchall()

# #         if not questions:
# #             cur.close(); conn.close()
# #             return jsonify({'error': 'Invalid questions'}), 400

# #         # Calculate score
# #         score           = 0
# #         total_questions = len(questions)
# #         for question in questions:
# #             qid            = str(question['question_id'])
# #             user_answer    = answers.get(qid, '').upper()
# #             correct_answer = question['correct_answer'].upper()
# #             if user_answer == correct_answer:
# #                 score += 1

# #         percentage = round((score / total_questions) * 100, 2) if total_questions > 0 else 0

# #         # Save quiz attempt
# #         try:
# #             cur.execute('''
# #                 INSERT INTO quiz_attempts
# #                 (user_id, score, total_questions, percentage, time_taken, category, quiz_mode)
# #                 VALUES (%s, %s, %s, %s, %s, %s, %s)
# #                 RETURNING attempt_id
# #             ''', (session['user_id'], score, total_questions, percentage, time_taken, category, quiz_mode))
# #             attempt_id = cur.fetchone()['attempt_id']
# #         except psycopg2.errors.UndefinedColumn:
# #             conn.rollback()
# #             cur.execute('''
# #                 INSERT INTO quiz_attempts
# #                 (user_id, score, total_questions, percentage, time_taken, category)
# #                 VALUES (%s, %s, %s, %s, %s, %s)
# #                 RETURNING attempt_id
# #             ''', (session['user_id'], score, total_questions, percentage, time_taken, category))
# #             attempt_id = cur.fetchone()['attempt_id']

# #         # Save individual answers
# #         for question in questions:
# #             qid        = str(question['question_id'])
# #             user_ans   = answers.get(qid, '').upper()
# #             is_correct = user_ans == question['correct_answer'].upper()
# #             cur.execute('''
# #                 INSERT INTO user_answers (attempt_id, question_id, user_answer, is_correct)
# #                 VALUES (%s, %s, %s, %s)
# #             ''', (attempt_id, int(qid), user_ans or None, is_correct))

# #         conn.commit()
# #         cur.close(); conn.close()

# #         return jsonify({
# #             'success': True,
# #             'score': score,
# #             'total': total_questions,
# #             'percentage': percentage,
# #             'attempt_id': attempt_id
# #         })

# #     except Exception as e:
# #         print(f"Error in submit_quiz: {str(e)}")
# #         traceback.print_exc()
# #         return jsonify({'error': str(e)}), 500

# from flask import Blueprint, request, jsonify, session
# from psycopg2.extras import RealDictCursor
# import psycopg2
# import traceback
# from core.config import get_db_connection
# from api.leaderboard.leaderboard_data import award_xp_after_quiz

# submit_quiz_bp = Blueprint('submit_quiz', __name__)


# @submit_quiz_bp.route('/api/submit-quiz', methods=['POST'])
# def submit_quiz():
#     """Submit quiz answers and calculate score"""
#     if 'user_id' not in session:
#         return jsonify({'error': 'Unauthorized'}), 401

#     try:
#         data       = request.get_json()
#         answers    = data.get('answers', {})
#         time_taken = data.get('time_taken', 0)
#         category   = data.get('category', session.get('category', 'General'))
#         quiz_mode  = data.get('quiz_mode', 'standard')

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

#         # ── Award XP, update streak & badge, invalidate leaderboard cache ──
#         award_xp_after_quiz(conn, session['user_id'], attempt_id, score, total_questions, time_taken)

#         cur.close()
#         conn.close()

#         return jsonify({
#             'success':    True,
#             'score':      score,
#             'total':      total_questions,
#             'percentage': percentage,
#             'attempt_id': attempt_id
#         })

#     except Exception as e:
#         print(f"Error in submit_quiz: {str(e)}")
#         traceback.print_exc()
#         return jsonify({'error': str(e)}), 500


#     # In submit_quiz.py, after process_submission():
# from flask_socketio import emit as ws_emit
# from app import socketio

# result = process_submission(conn, user_id, attempt_id, answers, time_taken)

# # Push to the user's private room (instant result)
# socketio.emit('result_ready', result, room=f'user_{user_id}')

# # Push updated leaderboard to everyone watching
# fresh = get_leaderboard(None)  # top10 only for broadcast
# socketio.emit('leaderboard_update', {'top10': fresh['top10']}, room='leaderboard')

import traceback

import psycopg2
from api.leaderboard.leaderboard_data import award_xp_after_quiz
from cache.leaderboard_cache import get_leaderboard
from core.config import get_db_connection
from flask import Blueprint, jsonify, request, session
from psycopg2.extras import RealDictCursor

submit_quiz_bp = Blueprint("submit_quiz", __name__)


# socketio is imported lazily to avoid circular imports
def _get_socketio():
    try:
        from app import socketio

        return socketio
    except Exception:
        return None


@submit_quiz_bp.route("/api/submit-quiz", methods=["POST"])
def submit_quiz():
    """Submit quiz answers, calculate score, award XP, push real-time updates."""
    if "user_id" not in session:
        return jsonify({"error": "Unauthorized"}), 401

    try:
        data = request.get_json()
        answers = data.get("answers", {})  # {question_id: selected_option}
        time_taken = data.get("time_taken", 0)
        category = data.get("category", session.get("category", "General"))
        quiz_mode = data.get("quiz_mode", "standard")

        if not answers:
            return jsonify({"error": "No answers provided"}), 400

        user_id = session["user_id"]
        conn = get_db_connection()
        cur = conn.cursor(cursor_factory=RealDictCursor)

        question_ids = [int(qid) for qid in answers.keys()]

        if not question_ids:
            cur.close()
            conn.close()
            return jsonify({"error": "No questions answered"}), 400

        # ── Anti-cheat: minimum time check ───────────────────────────────────
        MIN_SECONDS_PER_QUESTION = 3
        if time_taken < len(question_ids) * MIN_SECONDS_PER_QUESTION:
            cur.close()
            conn.close()
            return jsonify({"error": "Submission rejected: suspicious timing"}), 400

        # ── Fetch questions from DB (server-side scoring) ─────────────────────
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

        # ── Score calculation ─────────────────────────────────────────────────
        score = 0
        total_questions = len(questions)

        for question in questions:
            qid = str(question["question_id"])
            user_answer = answers.get(qid, "").upper()
            correct_answer = question["correct_answer"].upper()
            if user_answer == correct_answer:
                score += 1

        percentage = round((score / total_questions) * 100, 2) if total_questions > 0 else 0

        # ── Save attempt ──────────────────────────────────────────────────────
        try:
            cur.execute(
                """
                INSERT INTO quiz_attempts
                    (user_id, score, total_questions, percentage, time_taken, category, quiz_mode)
                VALUES (%s, %s, %s, %s, %s, %s, %s)
                RETURNING attempt_id
            """,
                (user_id, score, total_questions, percentage, time_taken, category, quiz_mode),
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
                (user_id, score, total_questions, percentage, time_taken, category),
            )
            attempt_id = cur.fetchone()["attempt_id"]

        # ── Save individual answers ───────────────────────────────────────────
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

        # ── Award XP, update rank, check badges, bust cache ───────────────────
        xp_result = award_xp_after_quiz(
            conn, user_id, attempt_id, score, total_questions, time_taken
        )

        cur.close()
        conn.close()

        response_payload = {
            "success": True,
            "score": score,
            "total": total_questions,
            "percentage": percentage,
            "attempt_id": attempt_id,
            "xp_earned": xp_result.get("xp_earned", 0),
            "new_rank": xp_result.get("new_rank"),
            "rank_change": xp_result.get("rank_change", 0),
        }

        # ── Real-time push via WebSocket (no-op if socketio not initialised) ──
        sio = _get_socketio()
        if sio:
            # Push result to the submitting user's private room
            sio.emit("result_ready", response_payload, room=f"user_{user_id}")

            # Push fresh top-10 to everyone on the leaderboard page
            fresh = get_leaderboard(None)
            sio.emit("leaderboard_update", {"top10": fresh["top10"]}, room="leaderboard")

        return jsonify(response_payload)

    except Exception as e:
        print(f"[submit_quiz] Error: {e}")
        traceback.print_exc()
        return jsonify({"error": str(e)}), 500
