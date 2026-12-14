from flask import Blueprint, redirect, session, url_for

logout_bp = Blueprint("logout", __name__)


@logout_bp.route("/logout")
def logout():
    """
    Logout user:
      1. Clear the session entirely
      2. Redirect to '/'
      3. Flask's index() sees no session → serves index.html (guest mode, no sidebar)
    """
    session.clear()
    return redirect(url_for("index"))  # → '/' → index.html (guest)
