#!/usr/bin/env python3
"""
migrations/diagnose.py
─────────────────────────────────────────────────────────────────────────────
Run this script whenever you see:
  "⚠️ Error: No technical topics available. Please contact administrator."

It checks every layer of the stack and tells you exactly what to fix.

Usage:
  cd backend/
  python migrations/diagnose.py
─────────────────────────────────────────────────────────────────────────────
"""

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))

CHECKS_PASSED = 0
CHECKS_FAILED = 0


def ok(msg):
    global CHECKS_PASSED
    CHECKS_PASSED += 1
    print(f"  ✓  {msg}")


def fail(msg, fix=None):
    global CHECKS_FAILED
    CHECKS_FAILED += 1
    print(f"  ✗  {msg}")
    if fix:
        print(f"     → FIX: {fix}")


def warn(msg):
    print(f"  ⚠  {msg}")


def section(title):
    print(f"\n{'═' * 55}")
    print(f"  {title}")
    print(f"{'═' * 55}")


# ── 1. Config import ──────────────────────────────────────────────────────────
section("1. Config & DB Connection")
try:
    from core.config import DB_CONFIG, TECHNICAL_CATEGORIES, get_db_connection

    ok(
        f"core.config imported — DB host: {DB_CONFIG['host']}:{DB_CONFIG['port']}/{DB_CONFIG['dbname']}"
    )
except Exception as e:
    fail(f"Cannot import core.config: {e}", "Check core/config.py exists and DB_CONFIG is correct")
    sys.exit(1)

# ── 2. DB connection ──────────────────────────────────────────────────────────
try:
    conn = get_db_connection()
    conn.cursor().execute("SELECT 1")
    ok("PostgreSQL connection successful")
except Exception as e:
    fail(
        f"Cannot connect to PostgreSQL: {e}",
        f"Ensure PostgreSQL is running: psql -h {DB_CONFIG['host']} -U {DB_CONFIG['user']} -d {DB_CONFIG['dbname']}",
    )
    sys.exit(1)

cur = conn.cursor()

# ── 3. Tables exist ───────────────────────────────────────────────────────────
section("2. Table Existence")
for table in ("questions", "categories", "users", "quiz_attempts", "user_answers"):
    cur.execute(
        """
        SELECT EXISTS (
            SELECT 1 FROM information_schema.tables
            WHERE table_name = %s AND table_schema = 'public'
        )
    """,
        (table,),
    )
    exists = cur.fetchone()[0]
    if exists:
        ok(f"Table '{table}' exists")
    else:
        fail(
            f"Table '{table}' does NOT exist",
            "Run: python migrations/run_migration.py  (it will create it)",
        )

# ── 4. Required columns ───────────────────────────────────────────────────────
section("3. Required Columns on 'questions'")
required_columns = [
    "question_id",
    "question_text",
    "category",
    "difficulty",
    "question_type",
    "option_a",
    "option_b",
    "option_c",
    "option_d",
    "correct_answer",
    "explanation",
    "coding_data",
]
cur.execute("""
    SELECT column_name FROM information_schema.columns
    WHERE table_name = 'questions' AND table_schema = 'public'
""")
existing_cols = {r[0] for r in cur.fetchall()}
for col in required_columns:
    if col in existing_cols:
        ok(f"Column 'questions.{col}' exists")
    else:
        fail(
            f"Column 'questions.{col}' MISSING",
            "Run: python migrations/run_migration.py (schema.sql adds it)",
        )

# ── 5. Row counts ─────────────────────────────────────────────────────────────
section("4. Data Counts")
for table in ("questions", "categories"):
    cur.execute(f"SELECT COUNT(*) FROM {table}")
    count = cur.fetchone()[0]
    if count > 0:
        ok(f"{table}: {count} rows")
    else:
        fail(f"{table}: 0 rows — table is EMPTY", "Run: python migrations/run_migration.py")

# ── 6. Category distribution ──────────────────────────────────────────────────
section("5. Question Distribution by Category")
cur.execute("""
    SELECT category, COUNT(*) AS cnt
    FROM questions GROUP BY category ORDER BY cnt DESC
""")
rows = cur.fetchall()
if rows:
    for cat, cnt in rows:
        ok(f"{cat}: {cnt} questions")
else:
    fail("No questions in DB at all", "Run: python migrations/run_migration.py")

# ── 7. Technical categories flag ──────────────────────────────────────────────
section("6. categories.is_technical flags")
cur.execute("SELECT name, is_technical FROM categories ORDER BY name")
cats = cur.fetchall()
if cats:
    has_technical = False
    for name, is_tech in cats:
        if is_tech:
            has_technical = True
            ok(f"'{name}' is_technical=TRUE")
        else:
            warn(f"'{name}' is_technical=FALSE (won't show in Technical Hub)")
    if not has_technical:
        fail(
            "No categories have is_technical=TRUE",
            "Run: UPDATE categories SET is_technical=TRUE WHERE name IN ('Python','DSA','SQL','OOPS','Networks','Web','OS');",
        )
else:
    fail("categories table is empty", "Run: python migrations/run_migration.py")

# ── 8. TECHNICAL_CATEGORIES list ─────────────────────────────────────────────
section("7. TECHNICAL_CATEGORIES config vs DB")
cur.execute("SELECT name FROM categories WHERE is_technical=TRUE")
db_tech = {r[0] for r in cur.fetchall()}
config_tech = set(TECHNICAL_CATEGORIES)

only_in_config = config_tech - db_tech
only_in_db = db_tech - config_tech

if not only_in_config and not only_in_db:
    ok(f"Config and DB match: {sorted(config_tech)}")
if only_in_config:
    warn(f"In config but NOT in DB (is_technical=TRUE): {only_in_config}")
if only_in_db:
    warn(f"In DB but NOT in config list: {only_in_db}")

# ── Final verdict ─────────────────────────────────────────────────────────────
cur.close()
conn.close()
print(f"\n{'═' * 55}")
print(f"  RESULT: {CHECKS_PASSED} passed, {CHECKS_FAILED} failed")
print(f"{'═' * 55}")

if CHECKS_FAILED == 0:
    print("\n  🎉 Everything looks good!")
    print("  If the frontend still shows the error, clear your browser cache")
    print("  and check the browser console for the exact API response.")
else:
    print(f"\n  ⚠  {CHECKS_FAILED} issue(s) found. Fix them in order and re-run this script.")
    print("  Quick fix for most issues: python migrations/run_migration.py")
