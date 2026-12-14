-- Add quiz_mode column to quiz_attempts table
ALTER TABLE quiz_attempts 
ADD COLUMN IF NOT EXISTS quiz_mode VARCHAR(20) DEFAULT 'standard';

-- Add explanation column to questions table
ALTER TABLE questions 
ADD COLUMN IF NOT EXISTS explanation TEXT;

-- Update existing technical questions with explanations
UPDATE questions SET explanation = 
CASE 
    WHEN question_text LIKE '%def%Python%' THEN 'The def keyword is used to define functions in Python. It is followed by the function name and parameters.'
    WHEN question_text LIKE '%type([])%' THEN 'In Python 3, type([]) returns <class ''list''> which is the class representation of a list object.'
    WHEN question_text LIKE '%immutable%' THEN 'Tuples are immutable in Python, meaning once created, their elements cannot be changed.'
    WHEN question_text LIKE '%__init__%' THEN 'The __init__() method is a constructor in Python that initializes object attributes when an object is created.'
    -- Add more explanations as needed
    ELSE 'Review the concept and practice more examples.'
END
WHERE category IN ('Python', 'DSA', 'SQL', 'Networks', 'OOPS', 'Web', 'OS');

-- Create view for technical categories
CREATE OR REPLACE VIEW technical_categories AS
SELECT DISTINCT category 
FROM questions 
WHERE category IN ('Python', 'DSA', 'SQL', 'Networks', 'OOPS', 'Web', 'OS')
ORDER BY category;

-- Summary
SELECT 'Schema updates completed!' as status;-- Add quiz_mode column to quiz_attempts table
ALTER TABLE quiz_attempts 
ADD COLUMN IF NOT EXISTS quiz_mode VARCHAR(20) DEFAULT 'standard';

-- Add explanation column to questions table
ALTER TABLE questions 
ADD COLUMN IF NOT EXISTS explanation TEXT;

-- Update existing technical questions with explanations
UPDATE questions SET explanation = 
CASE 
    WHEN question_text LIKE '%def%Python%' THEN 'The def keyword is used to define functions in Python. It is followed by the function name and parameters.'
    WHEN question_text LIKE '%type([])%' THEN 'In Python 3, type([]) returns <class ''list''> which is the class representation of a list object.'
    WHEN question_text LIKE '%immutable%' THEN 'Tuples are immutable in Python, meaning once created, their elements cannot be changed.'
    WHEN question_text LIKE '%__init__%' THEN 'The __init__() method is a constructor in Python that initializes object attributes when an object is created.'
    -- Add more explanations as needed
    ELSE 'Review the concept and practice more examples.'
END
WHERE category IN ('Python', 'DSA', 'SQL', 'Networks', 'OOPS', 'Web', 'OS');

-- Create view for technical categories
CREATE OR REPLACE VIEW technical_categories AS
SELECT DISTINCT category 
FROM questions 
WHERE category IN ('Python', 'DSA', 'SQL', 'Networks', 'OOPS', 'Web', 'OS')
ORDER BY category;

-- Summary
SELECT 'Schema updates completed!' as status;