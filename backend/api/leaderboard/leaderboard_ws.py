from cache.leaderboard_cache import get_leaderboard
from flask import session
from flask_socketio import emit, join_room

# NOTE: `socketio` is passed in and event handlers are registered via
# register_leaderboard_events(socketio) called from app.py.
# This avoids circular imports entirely.


def register_leaderboard_events(socketio):
    """Call this once from app.py: register_leaderboard_events(socketio)"""

    @socketio.on("join_leaderboard")
    def on_join_leaderboard():
        """Client joins the shared leaderboard broadcast room."""
        join_room("leaderboard")
        user_id = session.get("user_id")
        # Send current state immediately so the page isn't blank on connect
        data = get_leaderboard(user_id)
        emit("leaderboard_update", data)

    @socketio.on("join_user_room")
    def on_join_user_room():
        """Client joins their own private room for personal result pushes."""
        user_id = session.get("user_id")
        if user_id:
            join_room(f"user_{user_id}")
            emit("joined", {"room": f"user_{user_id}"})

    @socketio.on("leave_leaderboard")
    def on_leave_leaderboard():
        from flask_socketio import leave_room

        leave_room("leaderboard")

    @socketio.on("connect")
    def on_connect():
        """Log connections; reject unauthenticated socket connections."""
        if not session.get("user_id"):
            return False  # refuse the connection
        print(f"[WS] User {session['user_id']} connected")

    @socketio.on("disconnect")
    def on_disconnect():
        print(f"[WS] User {session.get('user_id', '?')} disconnected")
