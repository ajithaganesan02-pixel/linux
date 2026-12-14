BADGE_RULES = [
    {
        'name': 'Perfect Score',
        'condition': lambda score, total, percentage, stats: percentage == 100,
        'description': 'Scored 100% on a quiz'
    },
    {
        'name': 'Speed Demon',
        'condition': lambda score, total, percentage, stats: (
            stats.get('avg_time_per_q', 999) < 15 and percentage >= 70
        ),
        'description': 'Finished fast with 70%+ accuracy'
    },
    {
        'name': 'On Fire',
        'condition': lambda score, total, percentage, stats: (
            stats.get('current_streak', 0) >= 3
        ),
        'description': '3-day quiz streak'
    },
    {
        'name': 'Scholar',
        'condition': lambda score, total, percentage, stats: (
            stats.get('total_attempts', 0) >= 10
        ),
        'description': 'Completed 10 quizzes'
    },
    {
        'name': 'Top 10',
        'condition': lambda score, total, percentage, stats: (
            stats.get('rank_position') is not None and stats.get('rank_position', 999) <= 10
        ),
        'description': 'Reached top 10 on leaderboard'
    },
]


def check_badges(cur, user_id, score, percentage, user_stats_row):
    """
    Check which badges the user has newly earned.
    user_stats_row: dict-like row from user_stats table.
    Returns list of newly awarded badge names.
    """
    # Fetch already-earned badges
    cur.execute(
        "SELECT badge_name FROM user_badges WHERE user_id = %s",
        (user_id,)
    )
    existing = {row[0] for row in cur.fetchall()}

    # Build a simple stats dict from the DB row
    stats = {
        'current_streak':  user_stats_row[0] if user_stats_row else 0,
        'total_xp':        user_stats_row[1] if user_stats_row else 0,
        'rank_position':   user_stats_row[2] if len(user_stats_row) > 2 else None,
        'total_attempts':  user_stats_row[3] if len(user_stats_row) > 3 else 0,
        'avg_time_per_q':  user_stats_row[4] if len(user_stats_row) > 4 else 999,
    }

    total = score  # total passed from caller is already the question count
    newly_earned = []

    for badge in BADGE_RULES:
        if badge['name'] in existing:
            continue
        try:
            if badge['condition'](score, total, percentage, stats):
                cur.execute(
                    "INSERT INTO user_badges (user_id, badge_name) VALUES (%s, %s)",
                    (user_id, badge['name'])
                )
                newly_earned.append(badge['name'])
        except Exception:
            pass  # never let badge logic crash the submission

    return newly_earned