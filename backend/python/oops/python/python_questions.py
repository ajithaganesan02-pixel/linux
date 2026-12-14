# migrations/questions/python/questions.py

QUESTIONS = [
    {
        'question_text': 'What is the output of: print(type([]))?',
        'category':      'Python',
        'difficulty':    'easy',
        'question_type': 'mcq',
        'option_a': "<class 'list'>",
        'option_b': "<class 'array'>",
        'option_c': "<class 'tuple'>",
        'option_d': "<class 'dict'>",
        'correct_answer': 'A',
        'explanation': '[] creates an empty list. type([]) returns the list class.'
    },
    {
        'question_text': 'Which of the following is an immutable data type in Python?',
        'category':      'Python',
        'difficulty':    'easy',
        'question_type': 'mcq',
        'option_a': 'list',
        'option_b': 'dict',
        'option_c': 'set',
        'option_d': 'tuple',
        'correct_answer': 'D',
        'explanation': (
            'Tuples are immutable — once created, their contents cannot be changed. '
            'Lists, dicts, and sets are all mutable.'
        )
    },
    {
        'question_text': 'What does the "self" parameter represent in a Python class method?',
        'category':      'Python',
        'difficulty':    'easy',
        'question_type': 'mcq',
        'option_a': 'A static reference to the class',
        'option_b': 'The current instance of the class',
        'option_c': 'The parent class',
        'option_d': 'A global variable',
        'correct_answer': 'B',
        'explanation': (
            'self refers to the instance calling the method, giving access '
            'to its attributes and other methods.'
        )
    },
    {
        'question_text': 'What is a Python decorator?',
        'category':      'Python',
        'difficulty':    'medium',
        'question_type': 'mcq',
        'option_a': 'A way to add comments to a function',
        'option_b': 'A function that takes another function and extends its behavior without explicitly modifying it',
        'option_c': 'A method for importing modules',
        'option_d': 'A type of loop',
        'correct_answer': 'B',
        'explanation': (
            'Decorators wrap a function, adding behavior before or after execution. '
            'Syntax: @decorator above the function definition.'
        )
    },
    {
        'question_text': 'What is the difference between "==" and "is" in Python?',
        'category':      'Python',
        'difficulty':    'medium',
        'question_type': 'mcq',
        'option_a': 'They are identical',
        'option_b': '"==" checks identity; "is" checks value equality',
        'option_c': '"==" checks value equality; "is" checks object identity (same memory address)',
        'option_d': '"is" is only used for None comparisons',
        'correct_answer': 'C',
        'explanation': (
            '"==" compares values. "is" compares whether two names point to the '
            'exact same object in memory. Always use "is" when checking for None.'
        )
    },
    {
        'question_text': 'What will list(range(1, 10, 2)) produce?',
        'category':      'Python',
        'difficulty':    'easy',
        'question_type': 'mcq',
        'option_a': '[1, 2, 3, 4, 5, 6, 7, 8, 9]',
        'option_b': '[1, 3, 5, 7, 9]',
        'option_c': '[2, 4, 6, 8]',
        'option_d': '[1, 3, 5, 7]',
        'correct_answer': 'B',
        'explanation': 'range(start, stop, step) — starts at 1, stops before 10, steps by 2.'
    },
]