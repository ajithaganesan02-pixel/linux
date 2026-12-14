BASE_XP = {'easy': 10, 'medium': 20, 'hard': 35}
TIME_BONUS_THRESHOLD = 30  # seconds per question average


def calculate_xp(score, total, time_taken, detailed_results):
    """
    Calculate XP earned from a quiz attempt.
    - detailed_results: list of dicts with keys 'difficulty' and 'is_correct'
    """
    if total == 0:
        return 0

    # Base XP from correct answers weighted by difficulty
    raw_xp = sum(
        BASE_XP.get(r['difficulty'], 10)
        for r in detailed_results
        if r['is_correct']
    )

    if raw_xp == 0:
        return 0

    # Accuracy bonus: 100% correct = 1.5x multiplier
    accuracy = score / total
    accuracy_multiplier = 1.0 + (accuracy * 0.5)

    # Speed bonus: avg < 30s per question adds 20%
    avg_time_per_q = (time_taken or 9999) / total
    speed_multiplier = 1.2 if avg_time_per_q < TIME_BONUS_THRESHOLD else 1.0

    return round(raw_xp * accuracy_multiplier * speed_multiplier)