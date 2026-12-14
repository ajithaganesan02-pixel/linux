"""
verify_questions.py
───────────────────
Verifies that questions were inserted correctly into both tables:
  1. questions          (OOPS MCQ questions)
  2. oops_java_questions (OOPS Java coding questions)

USAGE
─────
    python verify_questions.py          # full verification
    python verify_questions.py --table mcq       # only MCQ table
    python verify_questions.py --table java      # only Java table
    python verify_questions.py --sample 5        # show 5 sample rows per table

CHECKS PERFORMED
────────────────
  ✓ Table exists
  ✓ Total row count
  ✓ Count by difficulty
  ✓ No duplicate question_text / question_no
  ✓ No NULL in required fields
  ✓ All difficulty values are valid
  ✓ Sample rows preview
"""

import argparse
import sys

import psycopg2
import psycopg2.extras

# ── DB CONFIG — must match your app.py ────────────────────────────────────────
DB_CONFIG = {
    "host": "localhost",
    "dbname": "quiz_db",
    "user": "quiz_user",
    "password": "thinkpad",
    "port": 5432,
}

# ── Colour helpers (works on Linux/Mac terminal) ──────────────────────────────
GREEN = "\033[92m"
RED = "\033[91m"
YELLOW = "\033[93m"
CYAN = "\033[96m"
BOLD = "\033[1m"
RESET = "\033[0m"


def ok(msg):
    print(f"  {GREEN}✓ PASS{RESET}  {msg}")


def fail(msg):
    print(f"  {RED}✗ FAIL{RESET}  {msg}")


def info(msg):
    print(f"  {CYAN}ℹ INFO{RESET}  {msg}")


def warn(msg):
    print(f"  {YELLOW}⚠ WARN{RESET}  {msg}")


def header(msg):
    print(f"\n{BOLD}{CYAN}{msg}{RESET}")


def divider():
    print("─" * 60)


def get_connection():
    try:
        conn = psycopg2.connect(**DB_CONFIG)
        return conn
    except psycopg2.OperationalError as e:
        print(f"\n{RED}✗ Cannot connect to database:{RESET}\n  {e}")
        print("\n  Check your DB_CONFIG settings in this script.")
        sys.exit(1)


# ─────────────────────────────────────────────────────────────────────────────
# CHECK 1 — MCQ questions table
# ─────────────────────────────────────────────────────────────────────────────


def verify_mcq_table(cur, sample_count: int):
    header("═" * 60)
    header("  VERIFICATION: questions table (OOPS MCQ)")
    header("═" * 60)

    passed = 0
    failed = 0

    # ── 1. Table exists ───────────────────────────────────────────────────────
    divider()
    print(f"{BOLD}[1] Table existence{RESET}")
    cur.execute("""
        SELECT EXISTS (
            SELECT 1 FROM information_schema.tables
            WHERE table_name = 'questions'
        )
    """)
    exists = cur.fetchone()[0]
    if exists:
        ok("Table 'questions' exists")
        passed += 1
    else:
        fail("Table 'questions' does NOT exist — run quiz_db.sql first!")
        failed += 1
        return passed, failed  # no point continuing if table missing

    # ── 2. Total row count ────────────────────────────────────────────────────
    divider()
    print(f"{BOLD}[2] Total row count{RESET}")
    cur.execute("SELECT COUNT(*) FROM questions WHERE category = 'OOPS'")
    total = cur.fetchone()[0]
    if total > 0:
        ok(f"Total OOPS questions in table: {total}")
        passed += 1
    else:
        fail("No OOPS questions found — run insert_oops_mcq.py first!")
        failed += 1

    # ── 3. Count by difficulty ────────────────────────────────────────────────
    divider()
    print(f"{BOLD}[3] Count by difficulty{RESET}")
    cur.execute("""
        SELECT difficulty, COUNT(*) as cnt
        FROM questions
        WHERE category = 'OOPS'
        GROUP BY difficulty
        ORDER BY difficulty
    """)
    rows = cur.fetchall()
    if rows:
        for difficulty, count in rows:
            info(f"  {difficulty:<10} : {count} questions")
        ok("Difficulty breakdown retrieved")
        passed += 1
    else:
        fail("Could not retrieve difficulty breakdown")
        failed += 1

    # ── 4. Duplicate check ────────────────────────────────────────────────────
    divider()
    print(f"{BOLD}[4] Duplicate question_text check{RESET}")
    cur.execute("""
        SELECT question_text, COUNT(*) as cnt
        FROM questions
        WHERE category = 'OOPS'
        GROUP BY question_text
        HAVING COUNT(*) > 1
    """)
    dupes = cur.fetchall()
    if not dupes:
        ok("No duplicate question_text found — data is clean")
        passed += 1
    else:
        fail(f"Found {len(dupes)} duplicate question(s)!")
        for text, count in dupes[:5]:
            warn(f"  '{text[:60]}...' appears {count} times")
        failed += 1

    # ── 5. NULL check on required fields ─────────────────────────────────────
    divider()
    print(f"{BOLD}[5] NULL values in required fields{RESET}")
    required_fields = [
        "category",
        "difficulty",
        "question_text",
        "option_a",
        "option_b",
        "option_c",
        "option_d",
        "correct_answer",
        "explanation",
    ]
    null_issues = []
    for field in required_fields:
        cur.execute(f"""
            SELECT COUNT(*) FROM questions
            WHERE category = 'OOPS' AND {field} IS NULL
        """)
        null_count = cur.fetchone()[0]
        if null_count > 0:
            null_issues.append((field, null_count))

    if not null_issues:
        ok("No NULL values in any required field")
        passed += 1
    else:
        for field, count in null_issues:
            fail(f"Field '{field}' has {count} NULL value(s)")
        failed += 1

    # ── 6. Valid difficulty values ────────────────────────────────────────────
    divider()
    print(f"{BOLD}[6] Difficulty value validity{RESET}")
    valid_difficulties = ("easy", "medium", "hard")
    cur.execute("""
        SELECT DISTINCT difficulty FROM questions
        WHERE category = 'OOPS'
    """)
    found_diffs = [row[0] for row in cur.fetchall()]
    invalid = [d for d in found_diffs if d not in valid_difficulties]
    if not invalid:
        ok(f"All difficulty values are valid: {found_diffs}")
        passed += 1
    else:
        fail(f"Invalid difficulty values found: {invalid}")
        warn(f"  Valid values are: {list(valid_difficulties)}")
        failed += 1

    # ── 7. Correct answer validity ────────────────────────────────────────────
    divider()
    print(f"{BOLD}[7] Correct answer values (should be A/B/C/D){RESET}")
    cur.execute("""
        SELECT DISTINCT correct_answer FROM questions
        WHERE category = 'OOPS'
    """)
    answers = [row[0] for row in cur.fetchall()]
    invalid_ans = [a for a in answers if a not in ("A", "B", "C", "D")]
    if not invalid_ans:
        ok(f"All correct_answer values are valid: {sorted(answers)}")
        passed += 1
    else:
        fail(f"Invalid correct_answer values: {invalid_ans}")
        failed += 1

    # ── 8. Sample rows preview ────────────────────────────────────────────────
    divider()
    print(f"{BOLD}[8] Sample rows preview ({sample_count} rows){RESET}")
    cur.execute(f"""
        SELECT question_id, category, difficulty,
               LEFT(question_text, 60) AS question_preview,
               correct_answer
        FROM questions
        WHERE category = 'OOPS'
        ORDER BY RANDOM()
        LIMIT {sample_count}
    """)
    samples = cur.fetchall()
    if samples:
        print(
            f"\n  {'ID':<6} {'Category':<8} {'Difficulty':<10} {'Question (preview)':<62} {'Ans'}"
        )
        print(f"  {'─' * 6} {'─' * 8} {'─' * 10} {'─' * 62} {'─' * 3}")
        for row in samples:
            qid, cat, diff, preview, ans = row
            print(f"  {str(qid):<6} {str(cat):<8} {str(diff):<10} {str(preview) + '...':<62} {ans}")
        ok("Sample rows retrieved successfully")
        passed += 1
    else:
        fail("Could not retrieve sample rows")
        failed += 1

    return passed, failed


# ─────────────────────────────────────────────────────────────────────────────
# CHECK 2 — oops_java_questions table
# ─────────────────────────────────────────────────────────────────────────────


def verify_java_table(cur, sample_count: int):
    header("═" * 60)
    header("  VERIFICATION: oops_java_questions table (Java Coding)")
    header("═" * 60)

    passed = 0
    failed = 0

    # ── 1. Table exists ───────────────────────────────────────────────────────
    divider()
    print(f"{BOLD}[1] Table existence{RESET}")
    cur.execute("""
        SELECT EXISTS (
            SELECT 1 FROM information_schema.tables
            WHERE table_name = 'oops_java_questions'
        )
    """)
    exists = cur.fetchone()[0]
    if exists:
        ok("Table 'oops_java_questions' exists")
        passed += 1
    else:
        fail("Table 'oops_java_questions' does NOT exist — run oops_java_table.sql first!")
        failed += 1
        return passed, failed

    # ── 2. Total row count ────────────────────────────────────────────────────
    divider()
    print(f"{BOLD}[2] Total row count{RESET}")
    cur.execute("SELECT COUNT(*) FROM oops_java_questions")
    total = cur.fetchone()[0]
    if total > 0:
        ok(f"Total Java coding questions in table: {total}")
        passed += 1
    else:
        fail("No questions found — run import_oops_java.py first!")
        failed += 1

    # ── 3. Count by difficulty ────────────────────────────────────────────────
    divider()
    print(f"{BOLD}[3] Count by difficulty{RESET}")
    cur.execute("""
        SELECT difficulty, COUNT(*) as cnt
        FROM oops_java_questions
        GROUP BY difficulty
        ORDER BY difficulty
    """)
    rows = cur.fetchall()
    if rows:
        for difficulty, count in rows:
            info(f"  {difficulty:<10} : {count} questions")
        ok("Difficulty breakdown retrieved")
        passed += 1
    else:
        fail("Could not retrieve difficulty breakdown")
        failed += 1

    # ── 4. Duplicate question_no check ───────────────────────────────────────
    divider()
    print(f"{BOLD}[4] Duplicate question_no check{RESET}")
    cur.execute("""
        SELECT question_no, COUNT(*) as cnt
        FROM oops_java_questions
        GROUP BY question_no
        HAVING COUNT(*) > 1
    """)
    dupes = cur.fetchall()
    if not dupes:
        ok("No duplicate question_no found — data is clean")
        passed += 1
    else:
        fail(f"Found {len(dupes)} duplicate question_no(s)!")
        for qno, count in dupes[:5]:
            warn(f"  question_no={qno} appears {count} times")
        failed += 1

    # ── 5. NULL check on required fields ─────────────────────────────────────
    divider()
    print(f"{BOLD}[5] NULL values in required fields{RESET}")
    required_fields = ["question_no", "subject", "difficulty", "question_text"]
    null_issues = []
    for field in required_fields:
        cur.execute(f"""
            SELECT COUNT(*) FROM oops_java_questions
            WHERE {field} IS NULL
        """)
        null_count = cur.fetchone()[0]
        if null_count > 0:
            null_issues.append((field, null_count))

    if not null_issues:
        ok("No NULL values in any required field")
        passed += 1
    else:
        for field, count in null_issues:
            fail(f"Field '{field}' has {count} NULL value(s)")
        failed += 1

    # ── 6. Valid difficulty values ────────────────────────────────────────────
    divider()
    print(f"{BOLD}[6] Difficulty value validity{RESET}")
    valid_difficulties = ("Easy", "Medium", "Hard", "Expert")
    cur.execute("SELECT DISTINCT difficulty FROM oops_java_questions")
    found_diffs = [row[0] for row in cur.fetchall()]
    invalid = [d for d in found_diffs if d not in valid_difficulties]
    if not invalid:
        ok(f"All difficulty values are valid: {found_diffs}")
        passed += 1
    else:
        fail(f"Invalid difficulty values found: {invalid}")
        warn(f"  Valid values are: {list(valid_difficulties)}")
        failed += 1

    # ── 7. question_no sequence check ────────────────────────────────────────
    divider()
    print(f"{BOLD}[7] question_no range check{RESET}")
    cur.execute("""
        SELECT MIN(question_no), MAX(question_no), COUNT(*)
        FROM oops_java_questions
    """)
    min_no, max_no, count = cur.fetchone()
    info(f"  question_no range : {min_no} → {max_no}")
    info(f"  Total rows        : {count}")
    expected_range = max_no - min_no + 1
    if count == expected_range:
        ok("No gaps in question_no sequence")
        passed += 1
    else:
        gaps = expected_range - count
        warn(f"Found {gaps} gap(s) in question_no sequence (this may be intentional)")
        passed += 1  # warn only — gaps are allowed

    # ── 8. JSONB rules field check ────────────────────────────────────────────
    divider()
    print(f"{BOLD}[8] JSONB rules field check{RESET}")
    cur.execute("""
        SELECT COUNT(*) FROM oops_java_questions
        WHERE rules IS NULL OR rules::text = 'null'
    """)
    null_rules = cur.fetchone()[0]
    cur.execute("SELECT COUNT(*) FROM oops_java_questions WHERE rules != '{}'")
    has_rules = cur.fetchone()[0]
    if null_rules == 0:
        ok("All rows have rules field populated")
        passed += 1
    else:
        warn(f"{null_rules} rows have NULL rules (should default to {{}})")
        passed += 1  # warn only

    info(f"  {has_rules} questions have non-empty rules")

    # ── 9. Sample rows preview ────────────────────────────────────────────────
    divider()
    print(f"{BOLD}[9] Sample rows preview ({sample_count} rows){RESET}")
    cur.execute(f"""
        SELECT question_no, difficulty, subject,
               LEFT(question_text, 55) AS question_preview,
               LEFT(expected_function_signature, 35) AS signature
        FROM oops_java_questions
        ORDER BY RANDOM()
        LIMIT {sample_count}
    """)
    samples = cur.fetchall()
    if samples:
        print(
            f"\n  {'No':<5} {'Difficulty':<10} {'Subject':<8} {'Question (preview)':<57} {'Signature'}"
        )
        print(f"  {'─' * 5} {'─' * 10} {'─' * 8} {'─' * 57} {'─' * 35}")
        for row in samples:
            qno, diff, subj, preview, sig = row
            sig = sig or "—"
            print(
                f"  {str(qno):<5} {str(diff):<10} {str(subj):<8} {str(preview) + '...':<57} {sig}"
            )
        ok("Sample rows retrieved successfully")
        passed += 1
    else:
        fail("Could not retrieve sample rows")
        failed += 1

    return passed, failed


# ─────────────────────────────────────────────────────────────────────────────
# Final summary
# ─────────────────────────────────────────────────────────────────────────────


def print_final_summary(mcq_passed, mcq_failed, java_passed, java_failed):
    total_passed = mcq_passed + java_passed
    total_failed = mcq_failed + java_failed

    print(f"\n{'═' * 60}")
    print(f"{BOLD}  FINAL VERIFICATION SUMMARY{RESET}")
    print(f"{'═' * 60}")
    print(f"\n  {'Table':<30} {'Passed':<10} {'Failed'}")
    print(f"  {'─' * 30} {'─' * 10} {'─' * 6}")
    print(
        f"  {'questions (MCQ)':<30} {GREEN}{mcq_passed:<10}{RESET} {RED if mcq_failed else GREEN}{mcq_failed}{RESET}"
    )
    print(
        f"  {'oops_java_questions (Java)':<30} {GREEN}{java_passed:<10}{RESET} {RED if java_failed else GREEN}{java_failed}{RESET}"
    )
    print(f"  {'─' * 30} {'─' * 10} {'─' * 6}")
    print(
        f"  {'TOTAL':<30} {GREEN}{total_passed:<10}{RESET} {RED if total_failed else GREEN}{total_failed}{RESET}"
    )

    print()
    if total_failed == 0:
        print(f"  {GREEN}{BOLD}✓ ALL CHECKS PASSED — Questions inserted correctly!{RESET}")
    else:
        print(f"  {RED}{BOLD}✗ {total_failed} CHECK(S) FAILED — See details above.{RESET}")
        print("\n  Suggested fixes:")
        print("    • Run quiz_db.sql         → if 'questions' table missing")
        print("    • Run oops_java_table.sql  → if 'oops_java_questions' table missing")
        print("    • Run insert_oops_mcq.py   → if MCQ questions missing")
        print("    • Run import_oops_java.py  → if Java questions missing")
    print(f"\n{'═' * 60}\n")


# ─────────────────────────────────────────────────────────────────────────────
# Entry point
# ─────────────────────────────────────────────────────────────────────────────

if __name__ == "__main__":
    parser = argparse.ArgumentParser(
        description="Verify questions were inserted correctly into both tables"
    )
    parser.add_argument(
        "--table",
        choices=["mcq", "java", "both"],
        default="both",
        help="Which table to verify (default: both)",
    )
    parser.add_argument(
        "--sample",
        type=int,
        default=3,
        help="Number of sample rows to preview per table (default: 3)",
    )
    args = parser.parse_args()

    conn = get_connection()
    cur = conn.cursor()

    mcq_passed = mcq_failed = 0
    java_passed = java_failed = 0

    try:
        if args.table in ("mcq", "both"):
            mcq_passed, mcq_failed = verify_mcq_table(cur, args.sample)

        if args.table in ("java", "both"):
            java_passed, java_failed = verify_java_table(cur, args.sample)

        print_final_summary(mcq_passed, mcq_failed, java_passed, java_failed)

    finally:
        cur.close()
        conn.close()
