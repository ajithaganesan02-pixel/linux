import logging

logger = logging.getLogger(__name__)

BADGE_RULES = [
    {
        "name": "Perfect Score",
        "condition": lambda score, total, percentage, stats: percentage == 100,
        "description": "Scored 100% on a quiz",
    },
    {
        "name": "Speed Demon",
        "condition": lambda score, total, percentage, stats: (
            stats.get("avg_time_per_q", 999) < 15 and percentage >= 70
        ),
        "description": "Finished fast with 70%+ accuracy",
    },
    {
        "name": "On Fire",
        "condition": lambda score, total, percentage, stats: stats.get("current_streak", 0) >= 3,
        "description": "3-day quiz streak",
    },
    {
        "name": "Scholar",
        "condition": lambda score, total, percentage, stats: stats.get("total_attempts", 0) >= 10,
        "description": "Completed 10 quizzes",
    },
    {
        "name": "Top 10",
        "condition": lambda score, total, percentage, stats: (
            stats.get("rank_position") is not None and stats.get("rank_position", 999) <= 10
        ),
        "description": "Reached top 10 on leaderboard",
    },
]


def _extract_stats(user_stats_row) -> dict:
    """Safely normalize either a dict-like row or sequence into a stats dict."""
    if not user_stats_row:
        return {
            "current_streak": 0,
            "total_xp": 0,
            "rank_position": None,
            "total_attempts": 0,
            "avg_time_per_q": 999,
        }

    if isinstance(user_stats_row, dict):
        return {
            "current_streak": user_stats_row.get("current_streak") or 0,
            "total_xp": user_stats_row.get("total_xp") or 0,
            "rank_position": user_stats_row.get("rank_position"),
            "total_attempts": user_stats_row.get("total_attempts") or 0,
            "avg_time_per_q": (
                user_stats_row["avg_time_per_q"]
                if user_stats_row.get("avg_time_per_q") is not None
                else 999
            ),
        }

    return {
        "current_streak": user_stats_row[0] if len(user_stats_row) > 0 else 0,
        "total_xp": user_stats_row[1] if len(user_stats_row) > 1 else 0,
        "rank_position": user_stats_row[2] if len(user_stats_row) > 2 else None,
        "total_attempts": user_stats_row[3] if len(user_stats_row) > 3 else 0,
        "avg_time_per_q": user_stats_row[4] if len(user_stats_row) > 4 else 999,
    }


def check_badges(cur, user_id, score, percentage, user_stats_row, total=None):
    """
    Check which badges the user has newly earned.
    user_stats_row: dict or sequence from user_stats.
    Returns list of newly awarded badge names.
    """
    cur.execute(
        "SELECT badge_name FROM user_badges WHERE user_id = %s",
        (user_id,),
    )
    existing = {row[0] for row in cur.fetchall()}

    stats = _extract_stats(user_stats_row)
    question_total = total if total is not None else score
    newly_earned = []

    for badge in BADGE_RULES:
        if badge["name"] in existing:
            continue
        try:
            if badge["condition"](score, question_total, percentage, stats):
                cur.execute(
                    "INSERT INTO user_badges (user_id, badge_name) VALUES (%s, %s)",
                    (user_id, badge["name"]),
                )
                newly_earned.append(badge["name"])
        except Exception as exc:
            logger.warning(
                "Badge evaluation error for badge=%s user_id=%s: %s",
                badge["name"],
                user_id,
                exc,
            )

    return newly_earned
