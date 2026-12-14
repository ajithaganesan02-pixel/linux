#!/usr/bin/env python3
"""
migrations/run_migration.py
─────────────────────────────────────────────────────────────────────────────
Safe, idempotent migration script.

Features:
  - Applies schema.sql (CREATE TABLE IF NOT EXISTS — safe to re-run)
  - Scans every questions/<topic>/questions.py file automatically
  - INSERT ... ON CONFLICT DO NOTHING → zero duplicates
  - Auto-inserts missing categories
  - Full progress reporting
  - Dry-run mode: python run_migration.py --dry-run

Usage:
  cd backend/
  python migrations/run_migration.py              # full run
  python migrations/run_migration.py --dry-run    # preview only
  python migrations/run_migration.py --category dsa  # single category
─────────────────────────────────────────────────────────────────────────────
"""

import argparse
import importlib.util
import sys
import traceback
from pathlib import Path

# Make sure project root is on the path
PROJECT_ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(PROJECT_ROOT))

from core.config import get_db_connection  # noqa: E402

# ── Paths ─────────────────────────────────────────────────────────────────────
SCHEMA_FILE = PROJECT_ROOT / "schema.sql"
QUESTIONS_ROOT = Path(__file__).resolve().parent / "questions"


# ── Helpers ───────────────────────────────────────────────────────────────────


def log(msg, level="INFO"):
    prefix = {"INFO": "  ✓", "WARN": "  ⚠", "ERROR": "  ✗", "HEAD": "\n══"}
    print(f"{prefix.get(level, '  ')} {msg}")


def apply_schema(conn):
    """Run schema.sql — fully idempotent (CREATE IF NOT EXISTS everywhere)."""
    log("Applying schema.sql …", "HEAD")
    if not SCHEMA_FILE.exists():
        log(f"schema.sql not found at {SCHEMA_FILE}", "ERROR")
        sys.exit(1)
    schema_sql = SCHEMA_FILE.read_text()
    cur = conn.cursor()
    cur.execute(schema_sql)
    conn.commit()
    cur.close()
    log("Schema applied successfully")


def ensure_category(cur, name, is_technical=None):
    """
    Insert category if it doesn't exist.
    is_technical is inferred from the category name if not passed.
    """
    TECH_NAMES = {"Python", "DSA", "SQL", "Networks", "OOPS", "Web", "OS"}
    if is_technical is None:
        is_technical = name in TECH_NAMES

    cur.execute(
        """
        INSERT INTO categories (name, is_technical)
        VALUES (%s, %s)
        ON CONFLICT (name) DO UPDATE
            SET is_technical = EXCLUDED.is_technical
        RETURNING category_id, (xmax = 0) AS inserted
    """,
        (name, is_technical),
    )
    row = cur.fetchone()
    return row[1]  # True if newly inserted


def insert_mcq(cur, q, dry_run=False):
    """Insert a single MCQ question. Returns True if inserted, False if skipped."""
    if dry_run:
        return True

    cur.execute(
        """
        INSERT INTO questions (
            question_text, category, difficulty, question_type,
            option_a, option_b, option_c, option_d,
            correct_answer, explanation
        ) VALUES (
            %(question_text)s, %(category)s,
            %(difficulty)s,    %(question_type)s,
            %(option_a)s,      %(option_b)s,
            %(option_c)s,      %(option_d)s,
            %(correct_answer)s, %(explanation)s
        )
        ON CONFLICT (question_text) DO NOTHING
        RETURNING question_id
    """,
        q,
    )
    return cur.fetchone() is not None  # True = newly inserted


def insert_coding(cur, q, dry_run=False):
    """Insert a coding question (JSONB coding_data). Returns True if inserted."""
    if dry_run:
        return True

    coding_data = q.get("coding_data")
    if isinstance(coding_data, dict):
        import json as _json

        coding_data = _json.dumps(coding_data)

    cur.execute(
        """
        INSERT INTO questions (
            question_text, category, difficulty, question_type,
            explanation, coding_data
        ) VALUES (
            %(question_text)s, %(category)s,
            %(difficulty)s,    'coding',
            %(explanation)s,   %(coding_data)s::jsonb
        )
        ON CONFLICT (question_text) DO NOTHING
        RETURNING question_id
    """,
        {
            "question_text": q["question_text"],
            "category": q["category"],
            "difficulty": q.get("difficulty", "medium"),
            "explanation": q.get("explanation", ""),
            "coding_data": coding_data,
        },
    )
    return cur.fetchone() is not None


def validate_question(q, source_file):
    """Basic validation — returns list of error strings."""
    errors = []
    if not q.get("question_text", "").strip():
        errors.append("question_text is empty")
    if not q.get("category", "").strip():
        errors.append("category is empty")
    if q.get("difficulty") not in ("easy", "medium", "hard", None):
        errors.append(f"invalid difficulty: {q.get('difficulty')}")
    if q.get("question_type") == "mcq":
        for field in ("option_a", "option_b", "option_c", "option_d", "correct_answer"):
            if not q.get(field):
                errors.append(f"MCQ missing field: {field}")
        if q.get("correct_answer", "").upper() not in ("A", "B", "C", "D", ""):
            errors.append(f"correct_answer must be A/B/C/D, got: {q.get('correct_answer')}")
    if q.get("question_type") == "coding" and not q.get("coding_data"):
        errors.append("coding question missing coding_data")
    return errors


def load_question_module(module_path):
    """Dynamically import a questions.py file and return its QUESTIONS list."""
    spec = importlib.util.spec_from_file_location("questions_module", module_path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return getattr(module, "QUESTIONS", [])


def run_migration(dry_run=False, only_category=None):
    """Main migration entry point."""
    print("\n" + "═" * 60)
    print("  QuizMaster Migration Script")
    print(f"  Mode: {'DRY RUN (no DB writes)' if dry_run else 'LIVE'}")
    if only_category:
        print(f"  Category filter: {only_category}")
    print("═" * 60)

    conn = get_db_connection()

    if not dry_run:
        apply_schema(conn)

    cur = conn.cursor()

    # ── Discover all question modules ──────────────────────────────────────
    log("Scanning question folders …", "HEAD")

    question_dirs = sorted(QUESTIONS_ROOT.iterdir()) if QUESTIONS_ROOT.exists() else []
    if not question_dirs:
        log(f"No question folders found in {QUESTIONS_ROOT}", "ERROR")
        log("Create folders like: migrations/questions/dsa/questions.py", "WARN")
        sys.exit(1)

    total_inserted = 0
    total_skipped = 0
    total_errors = 0
    category_report = {}

    for topic_dir in question_dirs:
        if not topic_dir.is_dir():
            continue

        topic_name = topic_dir.name

        # Apply category filter if specified
        if only_category and topic_name.lower() != only_category.lower():
            continue

        qfile = topic_dir / "questions.py"
        if not qfile.exists():
            log(f"Skipping {topic_name}/ — no questions.py found", "WARN")
            continue

        log(f"Processing: {topic_name}/", "HEAD")

        try:
            questions = load_question_module(qfile)
        except Exception as e:
            log(f"Failed to load {qfile}: {e}", "ERROR")
            continue

        if not questions:
            log(f"No questions found in {qfile}", "WARN")
            continue

        inserted = skipped = errors = 0

        for i, q in enumerate(questions, 1):
            # Normalise
            q.setdefault("question_type", "mcq")
            q.setdefault("difficulty", "medium")
            if "correct_answer" in q and q["correct_answer"]:
                q["correct_answer"] = q["correct_answer"].upper()

            # Validate
            errs = validate_question(q, qfile)
            if errs:
                log(f"  Q{i} validation errors: {'; '.join(errs)}", "ERROR")
                errors += 1
                continue

            # Ensure category exists
            if not dry_run:
                ensure_category(cur, q["category"])

            # Insert
            try:
                qtype = q.get("question_type", "mcq")
                if qtype == "coding":
                    was_inserted = insert_coding(cur, q, dry_run)
                else:
                    was_inserted = insert_mcq(cur, q, dry_run)

                if was_inserted:
                    inserted += 1
                    if not dry_run:
                        log(
                            f"  [{inserted + skipped}/{len(questions)}] ✓ Inserted: {q['question_text'][:60]}…"
                        )
                else:
                    skipped += 1

            except Exception as e:
                log(f"  Q{i} insert failed: {e}", "ERROR")
                traceback.print_exc()
                errors += 1
                if not dry_run:
                    conn.rollback()

        if not dry_run:
            conn.commit()

        total_inserted += inserted
        total_skipped += skipped
        total_errors += errors
        category_report[topic_name] = {"inserted": inserted, "skipped": skipped, "errors": errors}

        log(f"  → inserted: {inserted}  skipped: {skipped}  errors: {errors}")

    # ── Summary ───────────────────────────────────────────────────────────
    print("\n" + "═" * 60)
    print("  MIGRATION SUMMARY")
    print("═" * 60)
    print(f"  Total inserted : {total_inserted}")
    print(f"  Total skipped  : {total_skipped}  (already in DB)")
    print(f"  Total errors   : {total_errors}")
    print()
    for cat, stats in category_report.items():
        status = "✓" if stats["errors"] == 0 else "✗"
        print(
            f"  {status} {cat:<15} inserted={stats['inserted']}  skipped={stats['skipped']}  errors={stats['errors']}"
        )

    if dry_run:
        print("\n  ⚠  DRY RUN — no changes were made to the database")
    else:
        print("\n  ✓ Migration complete. Visit /api/categories/debug to verify.")

    cur.close()
    conn.close()


# ── CLI ───────────────────────────────────────────────────────────────────────

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="QuizMaster question migration")
    parser.add_argument("--dry-run", action="store_true", help="Preview without writing to DB")
    parser.add_argument(
        "--category", type=str, default=None, help="Only migrate one category folder (e.g. dsa)"
    )
    args = parser.parse_args()

    run_migration(dry_run=args.dry_run, only_category=args.category)
