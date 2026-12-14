"""Unit tests verifying core logic and security fixes in linux-quizmaster."""

from __future__ import annotations

import os
import sys
import types
from datetime import datetime, timedelta
from pathlib import Path
from unittest.mock import MagicMock

BACKEND_DIR = Path(__file__).resolve().parents[1]
if str(BACKEND_DIR) not in sys.path:
    sys.path.insert(0, str(BACKEND_DIR))

# Stub optional external runtime packages when testing offline without PostgreSQL
if "psycopg2" not in sys.modules:
    psycopg2_mod = types.ModuleType("psycopg2")
    psycopg2_mod.connect = MagicMock(side_effect=RuntimeError("No DB in unit test"))
    extras_mod = types.ModuleType("psycopg2.extras")
    extras_mod.RealDictCursor = object
    sys.modules["psycopg2"] = psycopg2_mod
    sys.modules["psycopg2.extras"] = extras_mod

if "flask" not in sys.modules:
    flask_mod = types.ModuleType("flask")
    flask_mod.request = types.SimpleNamespace(headers={}, remote_addr="127.0.0.1")
    sys.modules["flask"] = flask_mod

from core import badge_engine, config, rank_engine, result_engine, xp_calculator  # noqa: E402


def test_xp_calculator_branches() -> None:
    assert xp_calculator.calculate_xp(0, 0, 10, []) == 0
    assert xp_calculator.calculate_xp(0, 2, 10, [{"difficulty": "easy", "is_correct": False}]) == 0
    # 1 medium (20 XP) * 1.5 accuracy * 1.2 speed = 36
    xp = xp_calculator.calculate_xp(1, 1, 10, [{"difficulty": "medium", "is_correct": True}])
    assert xp == 36
    # Unknown difficulty falls back to 10 XP, slow time -> 10 * 1.5 * 1.0 = 15
    xp_slow = xp_calculator.calculate_xp(1, 1, None, [{"difficulty": "mythic", "is_correct": True}])
    assert xp_slow == 15


def test_badge_engine_handles_dict_empty_and_speed_demon() -> None:
    cur = MagicMock()
    cur.fetchall.return_value = [("Perfect Score",)]

    stats_dict = {
        "current_streak": 4,
        "total_xp": 250,
        "rank_position": 3,
        "total_attempts": 12,
        "avg_time_per_q": 10.0,
    }
    earned = badge_engine.check_badges(cur, 1, 5, 100.0, stats_dict, total=5)
    assert "Perfect Score" not in earned
    assert set(earned) == {"Speed Demon", "On Fire", "Scholar", "Top 10"}

    # Empty row must not raise IndexError
    cur2 = MagicMock()
    cur2.fetchall.return_value = []
    earned_empty = badge_engine.check_badges(cur2, 1, 1, 50.0, [], total=2)
    assert earned_empty == []


def test_rank_change_descriptors() -> None:
    assert rank_engine.get_rank_change(None, 5) == "new"
    assert rank_engine.get_rank_change(8, 3) == 5
    assert rank_engine.get_rank_change(2, 6) == -4
    assert rank_engine.get_rank_change(4, 4) == 0


def test_result_engine_preserves_same_day_streak_and_awards_speed_demon(
    monkeypatch,
) -> None:
    executed_sql: list[str] = []
    cur = MagicMock()

    def fake_execute(sql: str, params=None):
        executed_sql.append(sql)

    cur.execute.side_effect = fake_execute
    cur.fetchall.side_effect = [
        [(101, "A", "medium"), (102, "B", "easy")],  # questions query
        [],  # existing user_badges query
    ]
    cur.fetchone.side_effect = [
        (3, 100, 5),  # old_row
        (3, 154, 4, 10),  # new_row
    ]

    conn = MagicMock()
    conn.cursor.return_value = cur

    busted = {"called": False}
    monkeypatch.setattr(
        result_engine,
        "invalidate_leaderboard",
        lambda: busted.__setitem__("called", True),
    )

    out = result_engine.process_submission(
        conn,
        user_id=7,
        attempt_id=99,
        answers=[
            {"question_id": 101, "selected_option": "a"},
            {"question_id": 102, "selected_option": " b "},
        ],
        time_taken=20,  # 10s per question -> Speed Demon eligible
    )

    assert out["score"] == 2
    assert out["total"] == 2
    assert out["percentage"] == 100.0
    assert out["xp_earned"] == 54  # (20 + 10) * 1.5 * 1.2 = 54
    assert out["rank_change"] == 1
    assert "Perfect Score" in out["new_badges"]
    assert "Speed Demon" in out["new_badges"]
    assert busted["called"] is True
    assert conn.commit.called

    # Verify same-day streak SQL clause is present
    upsert_sql = next(s for s in executed_sql if "INSERT INTO user_stats" in s)
    assert "last_quiz_date" in upsert_sql and "= CURRENT_DATE" in upsert_sql


def test_config_security_defaults_and_account_lock() -> None:
    if "DB_PASSWORD" not in os.environ:
        assert config.DB_CONFIG["password"] == ""

    ok_weak, _ = config.validate_password_strength("password123")
    assert ok_weak is False

    ok_strong, _ = config.validate_password_strength("Strong@123")
    assert ok_strong is True

    expired = {
        "account_locked": True,
        "locked_until": (datetime.now() - timedelta(minutes=5)).isoformat(),
    }
    assert config.check_account_lock(expired) == (False, 0)

    active = {
        "account_locked": True,
        "locked_until": (datetime.now() + timedelta(minutes=10)).isoformat(),
    }
    locked, mins = config.check_account_lock(active)
    assert locked is True and mins >= 9
