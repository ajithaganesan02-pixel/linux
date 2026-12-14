# #!/usr/bin/env python3
# """
# import_oops_java.py
# -------------------
# Reads oops_java.json (or multiple JSON files) and safely inserts every
# question into the oops_java_questions table.

# Key behaviours
# - Idempotent: uses INSERT ... ON CONFLICT DO NOTHING, so running the
#   script twice will NOT create duplicates.
# - Atomic: all inserts happen inside one transaction; on any error the
#   entire batch is rolled back so the table stays consistent.
# - Validates every row before touching the database.
# - Works with your existing DB_CONFIG from app.py (same credentials).

# Usage
# -----
#     python import_oops_java.py                     # default: oops_java.json
#     python import_oops_java.py --file path/to/file.json
#     python import_oops_java.py --dry-run           # validate only, no writes
# """

# import json
# import sys
# import argparse
# import psycopg2
# import psycopg2.extras   # for execute_values (fast batch insert)
# from pathlib import Path

# # ── DB config (mirrors app.py — change only here if credentials change) ──────
# DB_CONFIG = {
#     'host':     'localhost',
#     'database': 'quiz_db',
#     'user':     'quiz_user',
#     'password': 'thinkpad',
# }

# # ── Valid values (must match the CHECK constraint in the SQL table) ───────────
# VALID_DIFFICULTIES = {'Easy', 'Medium', 'Hard', 'Expert'}


# # ─────────────────────────────────────────────────────────────────────────────
# # Helpers
# # ─────────────────────────────────────────────────────────────────────────────

# def load_json(filepath: str) -> list[dict]:
#     """
#     Load a JSON file that is either:
#       - A single JSON array   → returned directly.
#       - A JSON object         → wrapped in a list.
#       - Multiple JSON arrays  → concatenated (if your file has several
#         top-level arrays separated by whitespace, this handles that too).

#     Raises FileNotFoundError / json.JSONDecodeError on bad input.
#     """
#     path = Path(filepath)
#     if not path.exists():
#         raise FileNotFoundError(f"File not found: {filepath}")

#     raw = path.read_text(encoding='utf-8').strip()

#     # The provided oops_java.json has multiple top-level arrays separated by
#     # blank lines. We handle that by wrapping in a master array and parsing.
#     # If it is already a single array this still works.
#     try:
#         data = json.loads(raw)
#         if isinstance(data, list):
#             return data
#         if isinstance(data, dict):
#             return [data]
#     except json.JSONDecodeError:
#         pass

#     # Fallback: try to parse each top-level array individually
#     # (handles files that are multiple concatenated arrays)
#     import re
#     chunks = re.split(r'\]\s*\[', raw)
#     result = []
#     for i, chunk in enumerate(chunks):
#         chunk = chunk.strip()
#         if not chunk.startswith('['):
#             chunk = '[' + chunk
#         if not chunk.endswith(']'):
#             chunk = chunk + ']'
#         result.extend(json.loads(chunk))
#     return result


# def validate_row(row: dict, index: int) -> tuple[bool, str]:
#     """
#     Check that a question dict has all required fields with correct types.
#     Returns (is_valid, error_message).
#     """
#     required = {
#         'question_no': int,
#         'subject':     str,
#         'difficulty':  str,
#         'question':    str,
#     }
#     for field, expected_type in required.items():
#         if field not in row:
#             return False, f"Row {index}: missing field '{field}'"
#         if not isinstance(row[field], expected_type):
#             return False, (f"Row {index}: '{field}' should be "
#                            f"{expected_type.__name__}, got {type(row[field]).__name__}")

#     if row['difficulty'] not in VALID_DIFFICULTIES:
#         return False, (f"Row {index}: difficulty='{row['difficulty']}' is invalid. "
#                        f"Must be one of: {VALID_DIFFICULTIES}")

#     return True, ""


# def prepare_row(row: dict) -> tuple:
#     """
#     Convert a raw JSON dict into the tuple expected by the INSERT statement.
#     Handles optional fields gracefully.
#     """
#     return (
#         row['question_no'],                                 # question_no
#         row.get('subject', 'OOPS'),                         # subject
#         row['difficulty'],                                  # difficulty
#         row['question'],                                    # question_text
#         row.get('hint'),                                    # hint (nullable)
#         json.dumps(row.get('rules', {})),                   # rules  (JSONB)
#         row.get('expected_function_signature'),             # expected_function_signature
#     )


# # ─────────────────────────────────────────────────────────────────────────────
# # Main import logic
# # ─────────────────────────────────────────────────────────────────────────────

# def import_questions(filepath: str, dry_run: bool = False) -> None:
#     """
#     Full pipeline: load → validate → (optionally) insert.
#     """
#     print("=" * 62)
#     print("  OOPS Java Question Importer")
#     print("=" * 62)

#     # ── 1. Load ───────────────────────────────────────────────────────────
#     print(f"\n[1/4] Loading: {filepath}")
#     rows = load_json(filepath)
#     print(f"      Found {len(rows)} question(s)")

#     # ── 2. Validate ───────────────────────────────────────────────────────
#     print(f"\n[2/4] Validating all rows …")
#     errors = []
#     for i, row in enumerate(rows):
#         ok, msg = validate_row(row, i + 1)
#         if not ok:
#             errors.append(msg)

#     if errors:
#         print(f"\n✗ Validation FAILED — {len(errors)} error(s):")
#         for e in errors:
#             print(f"  • {e}")
#         sys.exit(1)

#     print(f"      ✓ All {len(rows)} rows passed validation")

#     if dry_run:
#         print("\n[DRY-RUN] Skipping database writes. No data was inserted.")
#         print("=" * 62)
#         return

#     # ── 3. Prepare tuples for batch insert ───────────────────────────────
#     print(f"\n[3/4] Preparing data …")
#     prepared = [prepare_row(r) for r in rows]

#     # ── 4. Insert into PostgreSQL (one transaction) ───────────────────────
#     print(f"\n[4/4] Inserting into oops_java_questions …")

#     INSERT_SQL = """
#         INSERT INTO oops_java_questions
#             (question_no, subject, difficulty, question_text,
#              hint, rules, expected_function_signature)
#         VALUES %s
#         ON CONFLICT (question_no) DO NOTHING
#     """
#     # ON CONFLICT DO NOTHING = idempotent: safe to re-run at any time.
#     # If you ever want to UPDATE existing rows instead, replace with:
#     #   ON CONFLICT (question_no) DO UPDATE SET
#     #       question_text = EXCLUDED.question_text, ...

#     conn = None
#     try:
#         conn = psycopg2.connect(**DB_CONFIG)
#         conn.autocommit = False          # explicit transaction
#         cur = conn.cursor()

#         # execute_values sends all rows in a single round-trip — much faster
#         # than looping over individual inserts, and critical for 400+ rows.
#         psycopg2.extras.execute_values(cur, INSERT_SQL, prepared, page_size=100)

#         inserted = cur.rowcount          # rows actually written (≥0)
#         skipped  = len(prepared) - max(inserted, 0)

#         conn.commit()
#         cur.close()

#         print(f"\n  ✓ Inserted : {inserted} new question(s)")
#         if skipped:
#             print(f"  ↩ Skipped  : {skipped} already-existing question(s)")

#     except psycopg2.Error as db_err:
#         if conn:
#             conn.rollback()
#         print(f"\n✗ Database error — transaction rolled back:\n  {db_err}")
#         sys.exit(1)
#     finally:
#         if conn:
#             conn.close()

#     # ── Summary ───────────────────────────────────────────────────────────
#     diff_counts = {}
#     for r in rows:
#         diff_counts[r['difficulty']] = diff_counts.get(r['difficulty'], 0) + 1

#     print("\n  Breakdown by difficulty:")
#     for diff in ('Easy', 'Medium', 'Hard', 'Expert'):
#         count = diff_counts.get(diff, 0)
#         if count:
#             print(f"    {diff:<8}: {count}")

#     print("\n" + "=" * 62)
#     print("  Import complete! Table is ready for quiz usage.")
#     print("=" * 62)


# # ─────────────────────────────────────────────────────────────────────────────
# # CLI entry point
# # ─────────────────────────────────────────────────────────────────────────────

# if __name__ == '__main__':
#     parser = argparse.ArgumentParser(
#         description='Import oops_java.json into PostgreSQL oops_java_questions table'
#     )
#     parser.add_argument(
#         '--file', default='oops_java.json',
#         help='Path to the JSON file (default: oops_java.json)'
#     )
#     parser.add_argument(
#         '--dry-run', action='store_true',
#         help='Validate the JSON without writing to the database'
#     )
#     args = parser.parse_args()

#     import_questions(args.file, dry_run=args.dry_run)
    
#     """
# import_oops_java.py
# ──────────────────
# Reads oops_java.json and safely inserts every question into the
# `oops_java_questions` table.

# GUARANTEES
# - Idempotent   : Uses ON CONFLICT (question_no) DO NOTHING — run it
#                  100 times, the table stays consistent. Zero duplicates.
# - Atomic       : All inserts happen in ONE transaction. Any failure
#                  rolls back the entire batch — no partial writes.
# - Non-destructive: Never touches or modifies existing rows.
# - Validates    : Every row is checked before touching the database.

# USAGE
# ─────
#     python import_oops_java.py                     # default: oops_java.json
#     python import_oops_java.py --file path/to/file.json
#     python import_oops_java.py --dry-run           # validate only, no writes

# HOW IT FITS INTO YOUR PROJECT
# ──────────────────────────────
#     python/
#     └── dsa/
#         └── import_oops_java.py   ← THIS FILE
# """

import json
import sys
import argparse
import re
import psycopg2
import psycopg2.extras
from pathlib import Path

# ── DB CONFIG — must match your app.py ────────────────────────────────────────
DB_CONFIG = {
    "host":     "localhost",
    "database": "quiz_db",
    "user":     "quiz_user",
    "password": "thinkpad",
}

# ── Valid values (must match the CHECK constraint in oops_java_questions) ──────
VALID_DIFFICULTIES = {"Easy", "Medium", "Hard", "Expert"}


# ─────────────────────────────────────────────────────────────────────────────
# JSON loader — handles multiple formats
# ─────────────────────────────────────────────────────────────────────────────

def load_json(filepath: str) -> list[dict]:
    """
    Load a JSON file that is either:
      - A single JSON array     → returned directly.
      - A JSON object           → wrapped in a list.
      - Multiple concatenated   → arrays separated by whitespace are
        top-level arrays          joined into one list.

    Raises FileNotFoundError / json.JSONDecodeError on bad input.
    """
    path = Path(filepath)
    if not path.exists():
        raise FileNotFoundError(f"File not found: {filepath}")

    raw = path.read_text(encoding="utf-8").strip()

    # Try parsing as-is first (handles single array or single object)
    try:
        data = json.loads(raw)
        if isinstance(data, list):
            return data
        if isinstance(data, dict):
            return [data]
    except json.JSONDecodeError:
        pass

    # Fallback: file contains multiple top-level arrays separated by whitespace
    # e.g.  [...] \n\n [...]
    chunks = re.split(r"\]\s*\[", raw)
    result = []
    for chunk in chunks:
        chunk = chunk.strip()
        if not chunk.startswith("["):
            chunk = "[" + chunk
        if not chunk.endswith("]"):
            chunk = chunk + "]"
        result.extend(json.loads(chunk))
    return result


# ─────────────────────────────────────────────────────────────────────────────
# Validation & preparation
# ─────────────────────────────────────────────────────────────────────────────

def validate_row(row: dict, index: int) -> tuple[bool, str]:
    """
    Check a question dict has all required fields with correct types.
    Returns (is_valid, error_message).
    """
    required = {
        "question_no": int,
        "subject":     str,
        "difficulty":  str,
        "question":    str,
    }
    for field, expected_type in required.items():
        if field not in row:
            return False, f"Row {index}: missing required field '{field}'"
        if not isinstance(row[field], expected_type):
            return False, (
                f"Row {index}: '{field}' should be {expected_type.__name__}, "
                f"got {type(row[field]).__name__}"
            )

    if row["difficulty"] not in VALID_DIFFICULTIES:
        return False, (
            f"Row {index}: difficulty='{row['difficulty']}' is invalid. "
            f"Must be one of: {VALID_DIFFICULTIES}"
        )

    return True, ""


def prepare_row(row: dict) -> tuple:
    """
    Convert a raw JSON dict into the tuple expected by the INSERT statement.
    Handles optional fields gracefully (returns None for missing nullable cols).
    """
    return (
        row["question_no"],                            # question_no   (UNIQUE)
        row.get("subject", "OOPS"),                    # subject
        row["difficulty"],                             # difficulty
        row["question"],                               # question_text
        row.get("hint"),                               # hint          (nullable)
        json.dumps(row.get("rules", {})),              # rules         (JSONB)
        row.get("expected_function_signature"),        # expected_function_signature (nullable)
    )


# ─────────────────────────────────────────────────────────────────────────────
# Main import function
# ─────────────────────────────────────────────────────────────────────────────

def import_questions(filepath: str, dry_run: bool = False) -> None:
    print("=" * 64)
    print("  OOPS Java Coding Question Importer")
    print("=" * 64)
    print(f"\nMode      : {'DRY RUN (no writes)' if dry_run else 'LIVE INSERT'}")
    print(f"Source    : {filepath}")
    print(f"Table     : oops_java_questions")
    print(f"Strategy  : ON CONFLICT (question_no) DO NOTHING")

    # ── Step 1: Load ─────────────────────────────────────────────────────────
    print(f"\n[1/4] Loading {filepath} …")
    rows = load_json(filepath)
    print(f"      Found {len(rows)} question(s) in file")

    # ── Step 2: Validate all rows ────────────────────────────────────────────
    print(f"\n[2/4] Validating all rows …")
    errors = []
    for i, row in enumerate(rows):
        ok, msg = validate_row(row, i + 1)
        if not ok:
            errors.append(msg)

    if errors:
        print(f"\n  ✗ Validation FAILED — {len(errors)} error(s) found:")
        for e in errors:
            print(f"    • {e}")
        sys.exit(1)

    print(f"      ✓ All {len(rows)} rows passed validation")

    if dry_run:
        print("\n[DRY RUN] Skipping database writes. Validation passed successfully.")
        _print_summary(rows)
        return

    # ── Step 3: Prepare tuples ───────────────────────────────────────────────
    print(f"\n[3/4] Preparing data for batch insert …")
    prepared = [prepare_row(r) for r in rows]
    print(f"      ✓ {len(prepared)} rows prepared")

    # ── Step 4: Batch insert in one transaction ──────────────────────────────
    print(f"\n[4/4] Inserting into oops_java_questions …")

    INSERT_SQL = """
        INSERT INTO oops_java_questions
            (question_no, subject, difficulty, question_text,
             hint, rules, expected_function_signature)
        VALUES %s
        ON CONFLICT (question_no) DO NOTHING
    """
    # ON CONFLICT (question_no) DO NOTHING means:
    #   • If a row with the same question_no already exists → skip it silently.
    #   • Existing rows are NEVER modified.
    #   • Only truly new question numbers are written.

    conn = None
    try:
        conn = psycopg2.connect(**DB_CONFIG)
        conn.autocommit = False          # explicit transaction — all or nothing
        cur = conn.cursor()

        # execute_values sends all rows in a single round-trip (fast, atomic)
        psycopg2.extras.execute_values(cur, INSERT_SQL, prepared, page_size=100)

        inserted = cur.rowcount          # rows actually written
        skipped  = len(prepared) - max(inserted, 0)

        conn.commit()
        cur.close()

        print(f"\n  ✓ Inserted  : {inserted}  (new questions added)")
        if skipped:
            print(f"  ↩ Skipped   : {skipped}  (already exist — untouched)")
        print(f"  Total       : {len(prepared)}")
        print(f"\n  Existing oops_java_questions data was NOT modified.")

    except psycopg2.Error as db_err:
        if conn:
            conn.rollback()
        print(f"\n  ✗ Database error — transaction rolled back:\n    {db_err}")
        sys.exit(1)
    finally:
        if conn:
            conn.close()

    _print_summary(rows)


def _print_summary(rows: list[dict]) -> None:
    """Print a breakdown of questions by difficulty."""
    diff_counts: dict[str, int] = {}
    for r in rows:
        diff_counts[r["difficulty"]] = diff_counts.get(r["difficulty"], 0) + 1

    print("\n  Breakdown by difficulty:")
    for diff in ("Easy", "Medium", "Hard", "Expert"):
        count = diff_counts.get(diff, 0)
        if count:
            print(f"    {diff:<8}: {count}")

    print("\n" + "=" * 64)
    print("  Import complete! Table is ready for quiz usage.")
    print("=" * 64)


# ─────────────────────────────────────────────────────────────────────────────
# Entry point
# ─────────────────────────────────────────────────────────────────────────────

if __name__ == "__main__":
    parser = argparse.ArgumentParser(
        description="Import oops_java.json into PostgreSQL oops_java_questions table"
    )
    parser.add_argument(
        "--file", default="oops_java.json",
        help="Path to the JSON file (default: oops_java.json)"
    )
    parser.add_argument(
        "--dry-run", action="store_true",
        help="Validate the JSON without writing to the database"
    )
    args = parser.parse_args()

    import_questions(args.file, dry_run=args.dry_run)