# #!/usr/bin/env python3
# """
# Database Migration Script - Add quiz_mode column
# Run this script to update your database schema
# """

# import psycopg2
# import sys

# DB_CONFIG = {
#     'host': 'localhost',
#     'database': 'quiz_db',
#     'user': 'quiz_user',
#     'password': 'thinkpad'
# }

# def run_migration():
#     """Add quiz_mode column to quiz_attempts table"""
#     try:
#         print("=" * 60)
#         print("QuizMaster Database Migration")
#         print("=" * 60)
#         print("Connecting to database...")
        
#         conn = psycopg2.connect(**DB_CONFIG)
#         cur = conn.cursor()
        
#         # Check if column already exists
#         cur.execute("""
#             SELECT column_name 
#             FROM information_schema.columns 
#             WHERE table_name='quiz_attempts' 
#             AND column_name='quiz_mode'
#         """)
        
#         if cur.fetchone():
#             print("✓ Column 'quiz_mode' already exists. No migration needed.")
#             cur.close()
#             conn.close()
#             return
        
#         print("Adding 'quiz_mode' column to quiz_attempts table...")
        
#         # Add the quiz_mode column
#         cur.execute("""
#             ALTER TABLE quiz_attempts 
#             ADD COLUMN quiz_mode VARCHAR(20) DEFAULT 'standard'
#         """)
        
#         # Update existing records to have 'standard' mode
#         cur.execute("""
#             UPDATE quiz_attempts 
#             SET quiz_mode = 'standard' 
#             WHERE quiz_mode IS NULL
#         """)
        
#         conn.commit()
        
#         print("✓ Migration completed successfully!")
#         print("✓ Column 'quiz_mode' added to quiz_attempts table")
        
#         # Verify the change
#         cur.execute("""
#             SELECT column_name, data_type, column_default
#             FROM information_schema.columns 
#             WHERE table_name='quiz_attempts' 
#             AND column_name='quiz_mode'
#         """)
        
#         result = cur.fetchone()
#         if result:
#             print(f"✓ Verification: Column exists - {result[0]} ({result[1]}), Default: {result[2]}")
        
#         cur.close()
#         conn.close()
        
#         print("=" * 60)
#         print("Migration completed successfully!")
#         print("You can now restart your Flask application.")
#         print("=" * 60)
        
#     except psycopg2.Error as e:
#         print(f"❌ Database error: {e}")
#         sys.exit(1)
#     except Exception as e:
#         print(f"❌ Error: {e}")
#         sys.exit(1)

# if __name__ == '__main__':
#     run_migration()

#!/usr/bin/env python3
"""
Database Migration Script - Add quiz_mode column
Run this script to update your database schema
"""

import psycopg2
import sys

DB_CONFIG = {
    'host': 'localhost',
    'database': 'quiz_db',
    'user': 'quiz_user',
    'password': 'thinkpad'
}

def run_migration():
    """Add quiz_mode column to quiz_attempts table and fix percentage column"""
    try:
        print("=" * 60)
        print("QuizMaster Database Migration")
        print("=" * 60)
        print("Connecting to database...")
        
        conn = psycopg2.connect(**DB_CONFIG)
        cur = conn.cursor()
        
        # Step 1: Check and add quiz_mode column
        cur.execute("""
            SELECT column_name 
            FROM information_schema.columns 
            WHERE table_name='quiz_attempts' 
            AND column_name='quiz_mode'
        """)
        
        if not cur.fetchone():
            print("Adding 'quiz_mode' column to quiz_attempts table...")
            cur.execute("""
                ALTER TABLE quiz_attempts 
                ADD COLUMN quiz_mode VARCHAR(20) DEFAULT 'standard'
            """)
            
            cur.execute("""
                UPDATE quiz_attempts 
                SET quiz_mode = 'standard' 
                WHERE quiz_mode IS NULL
            """)
            print("✓ Column 'quiz_mode' added successfully")
        else:
            print("✓ Column 'quiz_mode' already exists")
        
        # Step 2: Check percentage column
        cur.execute("""
            SELECT column_name, is_nullable, data_type
            FROM information_schema.columns 
            WHERE table_name='quiz_attempts' 
            AND column_name='percentage'
        """)
        
        result = cur.fetchone()
        
        if result:
            print(f"✓ Column 'percentage' exists: {result[0]} ({result[2]}), Nullable: {result[1]}")
            
            # If percentage has NOT NULL constraint, update any NULL values
            if result[1] == 'NO':
                print("Updating NULL percentage values...")
                cur.execute("""
                    UPDATE quiz_attempts 
                    SET percentage = ROUND((score::DECIMAL / NULLIF(total_questions, 0)) * 100, 2)
                    WHERE percentage IS NULL
                """)
                rows_updated = cur.rowcount
                if rows_updated > 0:
                    print(f"✓ Updated {rows_updated} rows with calculated percentages")
        else:
            # Percentage column doesn't exist, add it
            print("Adding 'percentage' column to quiz_attempts table...")
            cur.execute("""
                ALTER TABLE quiz_attempts 
                ADD COLUMN percentage DECIMAL(5,2)
            """)
            
            # Calculate percentage for existing records
            cur.execute("""
                UPDATE quiz_attempts 
                SET percentage = ROUND((score::DECIMAL / NULLIF(total_questions, 0)) * 100, 2)
            """)
            print("✓ Column 'percentage' added and calculated for existing records")
        
        conn.commit()
        
        print("=" * 60)
        print("Migration completed successfully!")
        print("You can now restart your Flask application.")
        print("=" * 60)
        
        cur.close()
        conn.close()
        
    except psycopg2.Error as e:
        print(f"❌ Database error: {e}")
        if conn:
            conn.rollback()
        sys.exit(1)
    except Exception as e:
        print(f"❌ Error: {e}")
        sys.exit(1)

if __name__ == '__main__':
    run_migration()