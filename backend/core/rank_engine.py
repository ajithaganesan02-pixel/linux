def get_rank_change(old_rank, new_rank):
    """
    Returns a rank change descriptor.
    Positive number = moved UP (rank number decreased).
    Negative number = moved DOWN (rank number increased).
    """
    if old_rank is None:
        return 'new'
    if new_rank < old_rank:
        return old_rank - new_rank   # e.g. +3 means climbed 3 spots
    if new_rank > old_rank:
        return old_rank - new_rank   # e.g. -2 means dropped 2 spots
    return 0


def update_rank(cur, user_id):
    """
    Recalculate all users' ranks by total_xp using DENSE_RANK.
    Efficient on < 5000 users with the idx_user_stats_xp index.
    For larger scale, run this as a scheduled job instead.
    """
    cur.execute("""
        UPDATE user_stats us
        SET rank_position = sub.new_rank
        FROM (
            SELECT user_id,
                   DENSE_RANK() OVER (ORDER BY total_xp DESC) AS new_rank
            FROM user_stats
        ) sub
        WHERE us.user_id = sub.user_id
    """)