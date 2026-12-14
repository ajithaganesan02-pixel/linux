--
-- PostgreSQL database dump
--

\restrict DqBvzBtK1eFkqnP93Ncw4jpJTRZbViThBNlMCxPCKEGKDuUesY2nzMPhsQ63ZKI

-- Dumped from database version 17.6 (Ubuntu 17.6-1.pgdg24.04+1)
-- Dumped by pg_dump version 17.6 (Ubuntu 17.6-1.pgdg24.04+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: public; Type: SCHEMA; Schema: -; Owner: quiz_user
--

-- *not* creating schema, since initdb creates it


ALTER SCHEMA public OWNER TO quiz_user;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: quiz_attempts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.quiz_attempts (
    attempt_id integer NOT NULL,
    user_id integer NOT NULL,
    score integer NOT NULL,
    total_questions integer NOT NULL,
    time_taken integer,
    attempted_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    category character varying(50),
    CONSTRAINT quiz_attempts_score_check CHECK ((score >= 0)),
    CONSTRAINT quiz_attempts_time_taken_check CHECK ((time_taken >= 0)),
    CONSTRAINT quiz_attempts_total_questions_check CHECK ((total_questions > 0))
);


ALTER TABLE public.quiz_attempts OWNER TO postgres;

--
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(50) NOT NULL,
    email character varying(100) NOT NULL,
    password_hash character varying(255) NOT NULL,
    full_name character varying(100),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    is_admin boolean DEFAULT false
);


ALTER TABLE public.users OWNER TO postgres;

--
-- Name: leaderboard_view; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.leaderboard_view AS
 SELECT u.user_id,
    u.username,
    u.full_name,
    qa.attempt_id,
    qa.score,
    qa.total_questions,
    round((((qa.score)::numeric / (qa.total_questions)::numeric) * (100)::numeric), 2) AS percentage,
    qa.time_taken,
    qa.attempted_at,
    rank() OVER (ORDER BY ((qa.score)::numeric / (qa.total_questions)::numeric) DESC, qa.time_taken) AS rank
   FROM (public.quiz_attempts qa
     JOIN public.users u ON ((qa.user_id = u.user_id)))
  ORDER BY (round((((qa.score)::numeric / (qa.total_questions)::numeric) * (100)::numeric), 2)) DESC, qa.time_taken;


ALTER VIEW public.leaderboard_view OWNER TO postgres;

--
-- Name: questions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.questions (
    question_id integer NOT NULL,
    question_text text NOT NULL,
    option_a character varying(255) NOT NULL,
    option_b character varying(255) NOT NULL,
    option_c character varying(255) NOT NULL,
    option_d character varying(255) NOT NULL,
    correct_answer character(1) NOT NULL,
    difficulty character varying(20) DEFAULT 'medium'::character varying,
    category character varying(50) DEFAULT 'General'::character varying,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    is_active boolean DEFAULT true,
    CONSTRAINT questions_correct_answer_check CHECK ((correct_answer = ANY (ARRAY['A'::bpchar, 'B'::bpchar, 'C'::bpchar, 'D'::bpchar]))),
    CONSTRAINT questions_difficulty_check CHECK (((difficulty)::text = ANY ((ARRAY['easy'::character varying, 'medium'::character varying, 'hard'::character varying])::text[])))
);


ALTER TABLE public.questions OWNER TO postgres;

--
-- Name: user_answers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_answers (
    answer_id integer NOT NULL,
    attempt_id integer NOT NULL,
    question_id integer NOT NULL,
    user_answer character(1),
    is_correct boolean NOT NULL,
    answered_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT user_answers_user_answer_check CHECK ((user_answer = ANY (ARRAY['A'::bpchar, 'B'::bpchar, 'C'::bpchar, 'D'::bpchar])))
);


ALTER TABLE public.user_answers OWNER TO postgres;

--
-- Name: question_stats; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.question_stats AS
 SELECT q.question_id,
    q.question_text,
    q.category,
    q.difficulty,
    count(ua.answer_id) AS times_attempted,
    sum(
        CASE
            WHEN ua.is_correct THEN 1
            ELSE 0
        END) AS correct_answers,
    round(avg(
        CASE
            WHEN ua.is_correct THEN 100
            ELSE 0
        END), 2) AS success_rate
   FROM (public.questions q
     LEFT JOIN public.user_answers ua ON ((q.question_id = ua.question_id)))
  GROUP BY q.question_id, q.question_text, q.category, q.difficulty;


ALTER VIEW public.question_stats OWNER TO postgres;

--
-- Name: questions_question_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.questions_question_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.questions_question_id_seq OWNER TO postgres;

--
-- Name: questions_question_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.questions_question_id_seq OWNED BY public.questions.question_id;


--
-- Name: quiz_attempts_attempt_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.quiz_attempts_attempt_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.quiz_attempts_attempt_id_seq OWNER TO postgres;

--
-- Name: quiz_attempts_attempt_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.quiz_attempts_attempt_id_seq OWNED BY public.quiz_attempts.attempt_id;


--
-- Name: technical_categories; Type: VIEW; Schema: public; Owner: quiz_user
--

CREATE VIEW public.technical_categories AS
 SELECT DISTINCT category
   FROM public.questions
  WHERE ((category)::text = ANY ((ARRAY['Python'::character varying, 'DSA'::character varying, 'SQL'::character varying, 'Networks'::character varying, 'OOPS'::character varying, 'Web'::character varying, 'OS'::character varying])::text[]))
  ORDER BY category;


ALTER VIEW public.technical_categories OWNER TO quiz_user;

--
-- Name: user_answers_answer_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.user_answers_answer_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.user_answers_answer_id_seq OWNER TO postgres;

--
-- Name: user_answers_answer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.user_answers_answer_id_seq OWNED BY public.user_answers.answer_id;


--
-- Name: user_performance; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.user_performance AS
 SELECT u.user_id,
    u.username,
    u.full_name,
    count(qa.attempt_id) AS total_attempts,
    avg(qa.score) AS avg_score,
    max(qa.score) AS best_score,
    avg(qa.time_taken) AS avg_time,
    round(avg((((qa.score)::numeric / (qa.total_questions)::numeric) * (100)::numeric)), 2) AS avg_percentage
   FROM (public.users u
     LEFT JOIN public.quiz_attempts qa ON ((u.user_id = qa.user_id)))
  GROUP BY u.user_id, u.username, u.full_name;


ALTER VIEW public.user_performance OWNER TO postgres;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_user_id_seq OWNER TO postgres;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: questions question_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.questions ALTER COLUMN question_id SET DEFAULT nextval('public.questions_question_id_seq'::regclass);


--
-- Name: quiz_attempts attempt_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.quiz_attempts ALTER COLUMN attempt_id SET DEFAULT nextval('public.quiz_attempts_attempt_id_seq'::regclass);


--
-- Name: user_answers answer_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_answers ALTER COLUMN answer_id SET DEFAULT nextval('public.user_answers_answer_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: questions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.questions (question_id, question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, category, created_at, is_active) FROM stdin;
1	What is the capital of France?	London	Berlin	Paris	Madrid	C	easy	Geography	2025-11-14 13:21:45.020801	t
2	Which is the largest ocean on Earth?	Atlantic Ocean	Indian Ocean	Arctic Ocean	Pacific Ocean	D	easy	Geography	2025-11-14 13:21:45.020801	t
3	Mount Everest is located in which mountain range?	Alps	Andes	Himalayas	Rockies	C	medium	Geography	2025-11-14 13:21:45.020801	t
4	What is the smallest country in the world?	Monaco	Vatican City	San Marino	Liechtenstein	B	medium	Geography	2025-11-14 13:21:45.020801	t
5	The Great Barrier Reef is located off the coast of which country?	Brazil	Australia	Indonesia	Philippines	B	easy	Geography	2025-11-14 13:21:45.020801	t
6	Which planet is known as the Red Planet?	Venus	Mars	Jupiter	Saturn	B	easy	Science	2025-11-14 13:21:45.034776	t
7	What is the chemical symbol for gold?	Go	Gd	Au	Ag	C	medium	Science	2025-11-14 13:21:45.034776	t
8	What is the speed of light in vacuum?	300,000 km/s	150,000 km/s	450,000 km/s	600,000 km/s	A	medium	Science	2025-11-14 13:21:45.034776	t
9	Which gas do plants absorb from the atmosphere?	Oxygen	Nitrogen	Carbon Dioxide	Hydrogen	C	easy	Science	2025-11-14 13:21:45.034776	t
10	What is the hardest natural substance on Earth?	Gold	Iron	Diamond	Quartz	C	easy	Science	2025-11-14 13:21:45.034776	t
11	In which year did World War II end?	1943	1944	1945	1946	C	medium	History	2025-11-14 13:21:45.052255	t
12	Who was the first President of the United States?	Thomas Jefferson	George Washington	John Adams	Benjamin Franklin	B	easy	History	2025-11-14 13:21:45.052255	t
13	The Roman Empire fell in which year?	376 AD	476 AD	576 AD	676 AD	B	hard	History	2025-11-14 13:21:45.052255	t
14	Who discovered America in 1492?	Vasco da Gama	Ferdinand Magellan	Christopher Columbus	Marco Polo	C	easy	History	2025-11-14 13:21:45.052255	t
15	The Great Wall of China was built during which dynasty?	Ming Dynasty	Qing Dynasty	Tang Dynasty	Han Dynasty	A	hard	History	2025-11-14 13:21:45.052255	t
16	Who wrote "Romeo and Juliet"?	Charles Dickens	William Shakespeare	Mark Twain	Jane Austen	B	medium	Literature	2025-11-14 13:21:45.06843	t
17	What is the title of the first Harry Potter book?	Chamber of Secrets	Prisoner of Azkaban	Philosopher's Stone	Goblet of Fire	C	easy	Literature	2025-11-14 13:21:45.06843	t
18	Who wrote "1984"?	Aldous Huxley	George Orwell	Ray Bradbury	H.G. Wells	B	medium	Literature	2025-11-14 13:21:45.06843	t
19	Which Shakespeare play features the character Hamlet?	Macbeth	Othello	Hamlet	King Lear	C	easy	Literature	2025-11-14 13:21:45.06843	t
20	Who wrote "Pride and Prejudice"?	Emily Bronte	Charlotte Bronte	Jane Austen	Mary Shelley	C	medium	Literature	2025-11-14 13:21:45.06843	t
21	What is 15 × 8?	110	120	130	140	B	easy	Mathematics	2025-11-14 13:21:45.087576	t
22	What is the smallest prime number?	0	1	2	3	C	medium	Mathematics	2025-11-14 13:21:45.087576	t
23	What is the value of π (pi) approximately?	2.14	3.14	4.14	5.14	B	easy	Mathematics	2025-11-14 13:21:45.087576	t
24	What is the square root of 144?	10	11	12	13	C	easy	Mathematics	2025-11-14 13:21:45.087576	t
25	What is 25% of 200?	25	50	75	100	B	easy	Mathematics	2025-11-14 13:21:45.087576	t
26	Which programming language is known as the "language of the web"?	Python	Java	JavaScript	C++	C	easy	Technology	2025-11-14 13:21:45.101447	t
27	What does CPU stand for?	Central Process Unit	Central Processing Unit	Computer Personal Unit	Central Processor Unit	B	easy	Technology	2025-11-14 13:21:45.101447	t
28	Who is known as the father of computers?	Bill Gates	Steve Jobs	Charles Babbage	Alan Turing	C	medium	Technology	2025-11-14 13:21:45.101447	t
29	What does HTML stand for?	Hyper Text Markup Language	High Tech Modern Language	Home Tool Markup Language	Hyperlinks and Text Markup Language	A	easy	Technology	2025-11-14 13:21:45.101447	t
30	Which company developed the Java programming language?	Microsoft	Sun Microsystems	Apple	Google	B	medium	Technology	2025-11-14 13:21:45.101447	t
31	How many players are there in a soccer team on the field?	9	10	11	12	C	easy	Sports	2025-11-14 13:21:45.120618	t
32	In which sport would you perform a slam dunk?	Volleyball	Basketball	Tennis	Baseball	B	easy	Sports	2025-11-14 13:21:45.120618	t
33	How many rings are there in the Olympic symbol?	4	5	6	7	B	easy	Sports	2025-11-14 13:21:45.120618	t
34	Which country won the FIFA World Cup in 2018?	Brazil	Germany	France	Argentina	C	medium	Sports	2025-11-14 13:21:45.120618	t
35	What is the maximum score in a single game of bowling?	200	250	300	350	C	medium	Sports	2025-11-14 13:21:45.120618	t
36	Who painted the Mona Lisa?	Vincent van Gogh	Leonardo da Vinci	Pablo Picasso	Michelangelo	B	medium	Art	2025-11-14 13:21:45.13502	t
37	Which artist is famous for cutting off his own ear?	Pablo Picasso	Vincent van Gogh	Claude Monet	Salvador Dali	B	medium	Art	2025-11-14 13:21:45.13502	t
38	The Sistine Chapel ceiling was painted by which artist?	Raphael	Leonardo da Vinci	Michelangelo	Donatello	C	medium	Art	2025-11-14 13:21:45.13502	t
39	Which art movement is Salvador Dali associated with?	Cubism	Impressionism	Surrealism	Expressionism	C	hard	Art	2025-11-14 13:21:45.13502	t
40	What is the primary medium used in oil painting?	Water	Egg	Oil	Acrylic	C	easy	Art	2025-11-14 13:21:45.13502	t
41	Q1. Which keyword is used to define a function in Python?	func	def	function	define	B	easy	Python	2026-01-25 14:12:01.216407	t
42	Q2. What is the output of type([])?	list	<class list>	<class 'list'>	[]	C	easy	Python	2026-01-25 14:12:01.216407	t
43	Q3. Which data type is immutable?	List	Set	Dict	Tuple	D	easy	Python	2026-01-25 14:12:01.216407	t
44	Q4. What does __init__() do?	Delete object	Initialize object	Stop execution	Create module	B	easy	Python	2026-01-25 14:12:01.216407	t
45	Q5. Which keyword is used for generators?	return	yield	gen	lambda	B	easy	Python	2026-01-25 14:12:01.216407	t
46	Q6. What is the output of bool(0)?	True	False	0	Error	B	easy	Python	2026-01-25 14:12:01.216407	t
47	Q7. Which operator is used for exponentiation?	*	^	**	//	C	easy	Python	2026-01-25 14:12:01.216407	t
48	Q8. Which function returns length?	count()	size()	len()	length()	C	easy	Python	2026-01-25 14:12:01.216407	t
49	Q9. What is PEP8?	Compiler	Interpreter	Style guide	Library	C	easy	Python	2026-01-25 14:12:01.216407	t
50	Q10. Which module handles regex?	regex	re	match	pyre	B	easy	Python	2026-01-25 14:12:01.216407	t
51	Q11. Which is a valid variable name?	1var	_var	var-1	var one	B	easy	Python	2026-01-25 14:12:01.216407	t
52	Q12. Which keyword exits a loop?	stop	exit	break	end	C	easy	Python	2026-01-25 14:12:01.216407	t
53	Q13. What does input() return?	int	float	string	boolean	C	easy	Python	2026-01-25 14:12:01.216407	t
54	Q14. Which symbol is used for comments?	//	#	/*	--	B	easy	Python	2026-01-25 14:12:01.216407	t
55	Q15. What is the output of print(2+3*2)?	10	7	12	Error	B	easy	Python	2026-01-25 14:12:01.216407	t
56	Q16. What is list comprehension?	Loop	Compact list creation	Sorting method	Function	B	medium	Python	2026-01-25 14:12:01.216407	t
57	Q17. What is slicing?	Sorting list	Extracting part of sequence	Looping	Indexing only	B	medium	Python	2026-01-25 14:12:01.216407	t
58	Q18. Which is mutable?	tuple	string	list	int	C	medium	Python	2026-01-25 14:12:01.216407	t
59	Q19. What does global keyword do?	Creates variable	Deletes variable	Access global variable	Locks variable	C	medium	Python	2026-01-25 14:12:01.216407	t
60	Q20. What is lambda?	Loop	Anonymous function	Class	Decorator	B	medium	Python	2026-01-25 14:12:01.216407	t
61	Q21. Which statement handles exceptions?	try-except	catch	throw	error	A	medium	Python	2026-01-25 14:12:01.216407	t
62	Q22. What is shallow copy?	Copy values	Copy reference	Deep copy	No copy	B	medium	Python	2026-01-25 14:12:01.216407	t
63	Q23. What does *args represent?	Dictionary	Multiple arguments	Single argument	Keyword only	B	medium	Python	2026-01-25 14:12:01.216407	t
64	Q24. What does **kwargs represent?	Tuple	List	Dictionary	Set	C	medium	Python	2026-01-25 14:12:01.216407	t
65	Q25. Which library is used for arrays?	pandas	numpy	math	arraylib	B	medium	Python	2026-01-25 14:12:01.216407	t
66	Q26. Which keyword creates class?	struct	define	class	object	C	medium	Python	2026-01-25 14:12:01.216407	t
67	Q27. What is None?	0	False	Null value	Empty string	C	medium	Python	2026-01-25 14:12:01.216407	t
68	Q28. Which converts string to int?	str()	int()	float()	eval()	B	medium	Python	2026-01-25 14:12:01.216407	t
69	Q29. What is default file mode?	read	write	append	binary	A	medium	Python	2026-01-25 14:12:01.216407	t
70	Q30. Which loop is best when iterations unknown?	for	while	do-while	foreach	B	medium	Python	2026-01-25 14:12:01.216407	t
71	Q31. Which collection has unique values?	list	tuple	set	dict	C	medium	Python	2026-01-25 14:12:01.216407	t
72	Q32. What is dict key property?	Duplicate allowed	Immutable	Mutable	Ordered only	B	medium	Python	2026-01-25 14:12:01.216407	t
73	Q33. What does pass do?	Skip iteration	Exit loop	Do nothing	Raise error	C	medium	Python	2026-01-25 14:12:01.216407	t
74	Q34. Which function sorts list?	sort()	sorted()	both A & B	order()	C	medium	Python	2026-01-25 14:12:01.216407	t
75	Q35. What is __name__ == \\"__main__\\"?	Loop	Entry check	Decorator	Import rule	B	medium	Python	2026-01-25 14:12:01.216407	t
76	Q36. What is GIL?	Garbage collector	Global Interpreter Lock	Global Index List	None	B	hard	Python	2026-01-25 14:12:01.216407	t
77	Q37. What is MRO?	Memory order	Method Resolution Order	Module Run Order	None	B	hard	Python	2026-01-25 14:12:01.216407	t
78	Q38. What is decorator?	Design pattern	Function wrapper	Class	Module	B	hard	Python	2026-01-25 14:12:01.216407	t
79	Q39. What is deep copy?	Reference copy	Value copy	Shallow copy	None	B	hard	Python	2026-01-25 14:12:01.216407	t
80	Q40. What is monkey patching?	Runtime modification	Debugging	Testing	Compilation	A	hard	Python	2026-01-25 14:12:01.216407	t
81	Q41. Which supports multiple inheritance?	Java	C	Python	HTML	C	hard	Python	2026-01-25 14:12:01.216407	t
82	Q42. Which module supports threading?	process	threading	async	thread	B	hard	Python	2026-01-25 14:12:01.216407	t
83	Q43. What is async/await?	Multithreading	Asynchronous programming	Loop	Generator	B	hard	Python	2026-01-25 14:12:01.216407	t
84	Q44. Which is thread-safe?	List	Set	Dict	Queue	D	hard	Python	2026-01-25 14:12:01.216407	t
85	Q45. What is pickle used for?	Encryption	Serialization	Compression	Hashing	B	hard	Python	2026-01-25 14:12:01.216407	t
86	Q46. What is context manager?	Loop	Resource handler	Decorator	Exception	B	hard	Python	2026-01-25 14:12:01.216407	t
87	Q47. Which keyword creates iterator?	iter	next	__iter__	yield	D	hard	Python	2026-01-25 14:12:01.216407	t
88	Q48. What is __slots__?	Memory optimization	Loop control	Decorator	Compiler flag	A	hard	Python	2026-01-25 14:12:01.216407	t
89	Q49. Which improves performance?	Recursion	Memoization	Iteration	None	B	hard	Python	2026-01-25 14:12:01.216407	t
90	Q50. What is garbage collection?	Manual memory free	Automatic memory management	Memory leak	None	B	hard	Python	2026-01-25 14:12:01.216407	t
91	Q1. Which data structure follows FIFO?	Stack	Queue	Tree	Graph	B	easy	DSA	2026-01-25 14:12:01.646008	t
92	Q2. Which data structure follows LIFO?	Queue	Stack	Array	Tree	B	easy	DSA	2026-01-25 14:12:01.646008	t
93	Q3. Binary search works on?	Any array	Sorted array	Linked list	Tree	B	easy	DSA	2026-01-25 14:12:01.646008	t
94	Q4. Time complexity of linear search?	O(log n)	O(n)	O(1)	O(n log n)	B	easy	DSA	2026-01-25 14:12:01.646008	t
95	Q5. Which DS uses nodes and pointers?	Array	Stack	Linked List	Queue	C	easy	DSA	2026-01-25 14:12:01.646008	t
96	Q6. Which DS is used for recursion?	Queue	Stack	Array	Tree	B	easy	DSA	2026-01-25 14:12:01.646008	t
97	Q7. Which DS allows duplicate values?	Set	Array	Map	None	B	easy	DSA	2026-01-25 14:12:01.646008	t
98	Q8. Which traversal is DFS?	Queue based	Stack based	Level order	None	B	easy	DSA	2026-01-25 14:12:01.646008	t
99	Q9. Which sorting is comparison based?	Radix	Counting	Quick sort	Bucket	C	easy	DSA	2026-01-25 14:12:01.646008	t
100	Q10. Which data structure is linear?	Tree	Graph	Array	Heap	C	easy	DSA	2026-01-25 14:12:01.646008	t
101	Q11. Which DS stores key-value pairs?	List	Stack	Hash table	Queue	C	easy	DSA	2026-01-25 14:12:01.646008	t
102	Q12. Which traversal uses queue?	DFS	BFS	Inorder	Preorder	B	easy	DSA	2026-01-25 14:12:01.646008	t
103	Q13. Which DS supports dynamic size?	Array	Linked List	Matrix	Tuple	B	easy	DSA	2026-01-25 14:12:01.646008	t
104	Q14. Which operation removes top element?	push	insert	pop	enqueue	C	easy	DSA	2026-01-25 14:12:01.646008	t
105	Q15. Which DS is best for undo operation?	Queue	Stack	Tree	Array	B	easy	DSA	2026-01-25 14:12:01.646008	t
106	Q16. Worst case time of quick sort?	O(n log n)	O(n)	O(n²)	O(log n)	C	medium	DSA	2026-01-25 14:12:01.646008	t
107	Q17. Average case of binary search?	O(n)	O(log n)	O(1)	O(n log n)	B	medium	DSA	2026-01-25 14:12:01.646008	t
108	Q18. Which DS is used in BFS?	Stack	Queue	Set	Array	B	medium	DSA	2026-01-25 14:12:01.646008	t
109	Q19. Which sorting algorithm is stable?	Quick	Heap	Merge	Selection	C	medium	DSA	2026-01-25 14:12:01.646008	t
110	Q20. Which DS is best for priority scheduling?	Stack	Queue	Heap	Array	C	medium	DSA	2026-01-25 14:12:01.646008	t
111	Q21. Height of balanced binary tree?	O(n)	O(log n)	O(1)	O(n²)	B	medium	DSA	2026-01-25 14:12:01.646008	t
112	Q22. Which traversal gives sorted order in BST?	Preorder	Postorder	Inorder	Level order	C	medium	DSA	2026-01-25 14:12:01.646008	t
113	Q23. Which collision resolution uses linked list?	Linear probing	Chaining	Quadratic probing	Double hashing	B	medium	DSA	2026-01-25 14:12:01.646008	t
114	Q24. Which DS is non-linear?	Array	Stack	Graph	Queue	C	medium	DSA	2026-01-25 14:12:01.646008	t
115	Q25. Which algorithm uses divide & conquer?	Bubble sort	Insertion sort	Merge sort	Selection sort	C	medium	DSA	2026-01-25 14:12:01.646008	t
116	Q26. Which DS is used in expression evaluation?	Queue	Stack	Tree	Graph	B	medium	DSA	2026-01-25 14:12:01.646008	t
117	Q27. Which traversal uses recursion naturally?	BFS	DFS	Level order	Heap	B	medium	DSA	2026-01-25 14:12:01.646008	t
118	Q28. Which DS is best for LRU cache?	Stack	Queue	Hash + DLL	Tree	C	medium	DSA	2026-01-25 14:12:01.646008	t
119	Q29. Which algorithm is greedy?	Merge sort	Quick sort	Dijkstra	DFS	C	medium	DSA	2026-01-25 14:12:01.646008	t
120	Q30. Which DS allows fast search?	Array	Linked List	Hash table	Stack	C	medium	DSA	2026-01-25 14:12:01.646008	t
121	Q31. Which sorting algorithm has best worst case?	Quick	Merge	Bubble	Selection	B	medium	DSA	2026-01-25 14:12:01.646008	t
122	Q32. Which DS is used in compiler parsing?	Queue	Stack	Graph	Heap	B	medium	DSA	2026-01-25 14:12:01.646008	t
123	Q33. Which tree is height balanced?	BST	AVL	Heap	Trie	B	medium	DSA	2026-01-25 14:12:01.646008	t
124	Q34. Which DS supports FIFO + priority?	Stack	Queue	Priority Queue	Deque	C	medium	DSA	2026-01-25 14:12:01.646008	t
125	Q35. Which graph traversal finds shortest path (unweighted)?	DFS	BFS	Dijkstra	Prim	B	medium	DSA	2026-01-25 14:12:01.646008	t
126	Q36. AVL tree balance factor values?	0,1	-1,0,1	1,2	Any	B	hard	DSA	2026-01-25 14:12:01.646008	t
127	Q37. Time complexity of heap sort?	O(n)	O(n log n)	O(log n)	O(n²)	B	hard	DSA	2026-01-25 14:12:01.646008	t
128	Q38. Red-black tree height complexity?	O(n)	O(log n)	O(1)	O(n²)	B	hard	DSA	2026-01-25 14:12:01.646008	t
129	Q39. Which algorithm finds MST?	Dijkstra	Kruskal	DFS	Binary search	B	hard	DSA	2026-01-25 14:12:01.646008	t
130	Q40. Which DS is used in topological sorting?	Queue	Stack	Graph	Tree	C	hard	DSA	2026-01-25 14:12:01.646008	t
131	Q41. Which algorithm detects cycle in graph?	DFS	BFS	Binary search	Merge sort	A	hard	DSA	2026-01-25 14:12:01.646008	t
132	Q42. Which DS is best for adjacency list?	Matrix	Array	Linked List	Stack	C	hard	DSA	2026-01-25 14:12:01.646008	t
133	Q43. Which algorithm uses backtracking?	Binary search	N-Queens	Merge sort	Heap sort	B	hard	DSA	2026-01-25 14:12:01.646008	t
134	Q44. Which DS is used in union-find?	Stack	Queue	Disjoint set	Graph	C	hard	DSA	2026-01-25 14:12:01.646008	t
135	Q45. Which traversal is used in heap?	Inorder	Preorder	Level order	Postorder	C	hard	DSA	2026-01-25 14:12:01.646008	t
136	Q46. Which DS supports amortized O(1) insert?	ArrayList	Linked List	Stack	Queue	A	hard	DSA	2026-01-25 14:12:01.646008	t
137	Q47. Which algorithm solves shortest path with negative weights?	Dijkstra	Bellman-Ford	Prim	Kruskal	B	hard	DSA	2026-01-25 14:12:01.646008	t
138	Q48. Which DS is used in tries?	Array	Linked nodes	Stack	Heap	B	hard	DSA	2026-01-25 14:12:01.646008	t
139	Q49. Which problem uses sliding window?	Binary search	Max subarray	Sorting	Traversal	B	hard	DSA	2026-01-25 14:12:01.646008	t
140	Q50. Which DS is best for interval scheduling?	Queue	Heap	Stack	Array	B	hard	DSA	2026-01-25 14:12:01.646008	t
141	Q1. What does SQL stand for?	Structured Query Language	Simple Query Language	System Query Language	Sequential Query Language	A	easy	SQL	2026-01-25 14:12:01.704311	t
142	Q2. Which command retrieves data?	GET	FETCH	SELECT	READ	C	easy	SQL	2026-01-25 14:12:01.704311	t
143	Q3. Which command removes a table?	DELETE	DROP	REMOVE	TRUNCATE	B	easy	SQL	2026-01-25 14:12:01.704311	t
144	Q4. Which clause filters rows?	WHERE	GROUP BY	ORDER BY	HAVING	A	easy	SQL	2026-01-25 14:12:01.704311	t
145	Q5. Which SQL keyword sorts result?	SORT	ORDER BY	GROUP BY	FILTER	B	easy	SQL	2026-01-25 14:12:01.704311	t
146	Q6. Which function counts rows?	SUM()	TOTAL()	COUNT()	NUM()	C	easy	SQL	2026-01-25 14:12:01.704311	t
147	Q7. Which operator checks equality?	=	==	!=	<>	A	easy	SQL	2026-01-25 14:12:01.704311	t
148	Q8. Which constraint ensures uniqueness?	PRIMARY KEY	FOREIGN KEY	CHECK	DEFAULT	A	easy	SQL	2026-01-25 14:12:01.704311	t
149	Q9. Which command adds data?	INSERT	ADD	PUT	UPDATE	A	easy	SQL	2026-01-25 14:12:01.704311	t
150	Q10. Which clause groups rows?	WHERE	GROUP BY	ORDER BY	JOIN	B	easy	SQL	2026-01-25 14:12:01.704311	t
151	Q11. Which SQL keyword updates rows?	MODIFY	CHANGE	UPDATE	SET	C	easy	SQL	2026-01-25 14:12:01.704311	t
152	Q12. Which symbol represents wildcard?	*	%	#	_	B	easy	SQL	2026-01-25 14:12:01.704311	t
153	Q13. Which command deletes rows?	DROP	TRUNCATE	DELETE	REMOVE	C	easy	SQL	2026-01-25 14:12:01.704311	t
154	Q14. Which keyword limits result rows?	LIMIT	TOP	ROWNUM	FETCH	A	easy	SQL	2026-01-25 14:12:01.704311	t
155	Q15. Which DB uses tables?	NoSQL	File system	Relational DB	Graph DB	C	easy	SQL	2026-01-25 14:12:01.704311	t
156	Q16. Difference between DELETE and TRUNCATE?	Speed	Rollback support	Logging	All	D	medium	SQL	2026-01-25 14:12:01.704311	t
157	Q17. Which join returns matching rows?	LEFT	RIGHT	INNER	FULL	C	medium	SQL	2026-01-25 14:12:01.704311	t
158	Q18. Which join returns all left rows?	LEFT JOIN	RIGHT JOIN	INNER JOIN	CROSS JOIN	A	medium	SQL	2026-01-25 14:12:01.704311	t
159	Q19. Which constraint enforces relation?	PRIMARY KEY	FOREIGN KEY	UNIQUE	NOT NULL	B	medium	SQL	2026-01-25 14:12:01.704311	t
160	Q20. What is normalization?	Reduce redundancy	Increase speed	Duplicate data	Denormalize tables	A	medium	SQL	2026-01-25 14:12:01.704311	t
161	Q21. Which normal form removes transitive dependency?	1NF	2NF	3NF	BCNF	C	medium	SQL	2026-01-25 14:12:01.704311	t
162	Q22. Which clause filters groups?	WHERE	HAVING	GROUP BY	ORDER BY	B	medium	SQL	2026-01-25 14:12:01.704311	t
163	Q23. Which index improves read speed?	Clustered	Non-clustered	Both	None	C	medium	SQL	2026-01-25 14:12:01.704311	t
164	Q24. Which SQL statement creates view?	MAKE VIEW	CREATE VIEW	ADD VIEW	NEW VIEW	B	medium	SQL	2026-01-25 14:12:01.704311	t
165	Q25. What is ACID?	Transaction properties	Index type	Join method	Constraint	A	medium	SQL	2026-01-25 14:12:01.704311	t
166	Q26. Which isolation level prevents dirty reads?	READ UNCOMMITTED	READ COMMITTED	REPEATABLE READ	SERIALIZABLE	B	medium	SQL	2026-01-25 14:12:01.704311	t
167	Q27. Which function replaces NULL?	ISNULL()	COALESCE()	NVL()	All	D	medium	SQL	2026-01-25 14:12:01.704311	t
168	Q28. Which command changes table structure?	ALTER	MODIFY	CHANGE	UPDATE	A	medium	SQL	2026-01-25 14:12:01.704311	t
169	Q29. What is a view?	Virtual table	Physical table	Index	Trigger	A	medium	SQL	2026-01-25 14:12:01.704311	t
170	Q30. Which SQL supports transactions?	DDL	DML	DCL	TCL	D	medium	SQL	2026-01-25 14:12:01.704311	t
171	Q31. Which keyword prevents duplicates?	UNIQUE	DISTINCT	PRIMARY	FILTER	B	medium	SQL	2026-01-25 14:12:01.704311	t
172	Q32. Which join produces Cartesian product?	INNER	LEFT	RIGHT	CROSS	D	medium	SQL	2026-01-25 14:12:01.704311	t
173	Q33. Which command grants permission?	ALLOW	PERMIT	GRANT	ACCESS	C	medium	SQL	2026-01-25 14:12:01.704311	t
174	Q34. Which keyword removes permission?	DENY	REVOKE	REMOVE	DROP	B	medium	SQL	2026-01-25 14:12:01.704311	t
175	Q35. Which clause sorts groups?	WHERE	HAVING	GROUP BY	ORDER BY	D	medium	SQL	2026-01-25 14:12:01.704311	t
176	Q36. What is deadlock?	Infinite loop	Transaction waiting cycle	Crash	Timeout	B	hard	SQL	2026-01-25 14:12:01.704311	t
236	Q46. Which disk algorithm moves both directions?	SCAN	C-SCAN	LOOK	FCFS	A	hard	OS	2026-01-25 14:12:01.737675	t
177	Q37. Which index stores actual data order?	Non-clustered	Hash	Clustered	Bitmap	C	hard	SQL	2026-01-25 14:12:01.704311	t
178	Q38. Which join is fastest generally?	LEFT	RIGHT	INNER	FULL	C	hard	SQL	2026-01-25 14:12:01.704311	t
179	Q39. What is sharding?	Vertical split	Horizontal partition	Indexing	Replication	B	hard	SQL	2026-01-25 14:12:01.704311	t
180	Q40. Which prevents phantom reads?	READ COMMITTED	REPEATABLE READ	SERIALIZABLE	NONE	C	hard	SQL	2026-01-25 14:12:01.704311	t
181	Q41. Which improves write performance?	Indexing	Denormalization	Normalization	View	B	hard	SQL	2026-01-25 14:12:01.704311	t
182	Q42. What is materialized view?	Cached view	Temporary table	Index	Trigger	A	hard	SQL	2026-01-25 14:12:01.704311	t
183	Q43. Which key uniquely identifies row?	Candidate key	Foreign key	Composite key	Super key	A	hard	SQL	2026-01-25 14:12:01.704311	t
184	Q44. Which command commits transaction?	SAVE	COMMIT	END	APPLY	B	hard	SQL	2026-01-25 14:12:01.704311	t
185	Q45. Which command rolls back changes?	RESET	UNDO	ROLLBACK	REVERT	C	hard	SQL	2026-01-25 14:12:01.704311	t
186	Q46. Which function ranks rows?	COUNT()	ROWNUM()	RANK()	INDEX()	C	hard	SQL	2026-01-25 14:12:01.704311	t
187	Q47. What is window function?	Aggregate per row	Group function	Join function	Trigger	A	hard	SQL	2026-01-25 14:12:01.704311	t
188	Q48. Which index is good for low-cardinality?	B-tree	Hash	Bitmap	Clustered	C	hard	SQL	2026-01-25 14:12:01.704311	t
189	Q49. Which improves query plan reuse?	Stored procedure	View	Index	Trigger	A	hard	SQL	2026-01-25 14:12:01.704311	t
190	Q50. What is replication?	Data backup	Data copy across servers	Indexing	Partitioning	B	hard	SQL	2026-01-25 14:12:01.704311	t
191	Q1. What is an operating system?	Hardware	Software	Firmware	Compiler	B	easy	OS	2026-01-25 14:12:01.737675	t
192	Q2. Which OS manages hardware resources?	Application	Compiler	Operating System	BIOS	C	easy	OS	2026-01-25 14:12:01.737675	t
193	Q3. What is a process?	Program in execution	Program file	Thread	CPU	A	easy	OS	2026-01-25 14:12:01.737675	t
194	Q4. What is a thread?	Lightweight process	Heavy process	Program file	CPU core	A	easy	OS	2026-01-25 14:12:01.737675	t
195	Q5. Which component schedules processes?	Memory manager	File system	CPU scheduler	Loader	C	easy	OS	2026-01-25 14:12:01.737675	t
196	Q6. Which scheduling is non-preemptive?	Round Robin	FCFS	Priority	SJF preemptive	B	easy	OS	2026-01-25 14:12:01.737675	t
197	Q7. Which OS is open source?	Windows	Linux	macOS	DOS	B	easy	OS	2026-01-25 14:12:01.737675	t
198	Q8. What is kernel?	User program	Hardware	Core of OS	Application	C	easy	OS	2026-01-25 14:12:01.737675	t
199	Q9. Which memory is volatile?	ROM	SSD	RAM	HDD	C	easy	OS	2026-01-25 14:12:01.737675	t
200	Q10. What is context switch?	Process termination	Switch CPU between processes	Memory allocation	I/O operation	B	easy	OS	2026-01-25 14:12:01.737675	t
201	Q11. Which system call creates process?	fork()	exec()	wait()	exit()	A	easy	OS	2026-01-25 14:12:01.737675	t
202	Q12. Which OS supports multitasking?	Batch OS	Single-user OS	Modern OS	None	C	easy	OS	2026-01-25 14:12:01.737675	t
203	Q13. What is deadlock?	Infinite loop	Processes waiting forever	Starvation	Crash	B	easy	OS	2026-01-25 14:12:01.737675	t
204	Q14. Which is NOT OS?	Linux	Windows	Oracle	macOS	C	easy	OS	2026-01-25 14:12:01.737675	t
205	Q15. Which device is I/O device?	CPU	RAM	Keyboard	Cache	C	easy	OS	2026-01-25 14:12:01.737675	t
206	Q16. Which scheduling gives minimum avg waiting time?	FCFS	SJF	Round Robin	Priority	B	medium	OS	2026-01-25 14:12:01.737675	t
207	Q17. Which algorithm is preemptive?	FCFS	SJF non-preemptive	Round Robin	FIFO	C	medium	OS	2026-01-25 14:12:01.737675	t
208	Q18. What is starvation?	Deadlock	Indefinite waiting	Crash	Overflow	B	medium	OS	2026-01-25 14:12:01.737675	t
209	Q19. Which prevents starvation?	Aging	Deadlock	Paging	Segmentation	A	medium	OS	2026-01-25 14:12:01.737675	t
210	Q20. What is virtual memory?	Cache	Secondary memory	Logical memory using disk	RAM	C	medium	OS	2026-01-25 14:12:01.737675	t
211	Q21. Which memory management uses pages?	Segmentation	Paging	Swapping	Fragmentation	B	medium	OS	2026-01-25 14:12:01.737675	t
212	Q22. Which fragmentation is external?	Paging	Segmentation	Cache	Virtual memory	B	medium	OS	2026-01-25 14:12:01.737675	t
213	Q23. Which is internal fragmentation?	Paging	Segmentation	Disk	Swap	A	medium	OS	2026-01-25 14:12:01.737675	t
214	Q24. Which page replacement is optimal?	FIFO	LRU	Optimal	Clock	C	medium	OS	2026-01-25 14:12:01.737675	t
215	Q25. Which algorithm may cause Belady’s anomaly?	FIFO	LRU	Optimal	Clock	A	medium	OS	2026-01-25 14:12:01.737675	t
216	Q26. What is thrashing?	High CPU usage	Excessive paging	Deadlock	Crash	B	medium	OS	2026-01-25 14:12:01.737675	t
217	Q27. Which system call replaces process image?	fork()	exec()	wait()	exit()	B	medium	OS	2026-01-25 14:12:01.737675	t
218	Q28. What is semaphore?	Variable for sync	Process	Thread	Memory	A	medium	OS	2026-01-25 14:12:01.737675	t
219	Q29. Which semaphore type allows multiple access?	Binary	Counting	Mutex	Spinlock	B	medium	OS	2026-01-25 14:12:01.737675	t
220	Q30. Which prevents race condition?	Deadlock	Critical section	Thrashing	Paging	B	medium	OS	2026-01-25 14:12:01.737675	t
221	Q31. What is critical section?	Memory area	Code accessing shared data	Process state	Thread type	B	medium	OS	2026-01-25 14:12:01.737675	t
222	Q32. Which IPC uses message passing?	Shared memory	Semaphore	Message queue	Mutex	C	medium	OS	2026-01-25 14:12:01.737675	t
223	Q33. Which OS structure has layers?	Monolithic	Microkernel	Layered	Hybrid	C	medium	OS	2026-01-25 14:12:01.737675	t
224	Q34. Which OS uses minimal kernel?	Monolithic	Microkernel	Batch	Time-sharing	B	medium	OS	2026-01-25 14:12:01.737675	t
225	Q35. Which scheduling uses time quantum?	FCFS	Priority	Round Robin	SJF	C	medium	OS	2026-01-25 14:12:01.737675	t
226	Q36. Necessary condition for deadlock?	Mutual exclusion	Hold and wait	No preemption	All of these	D	hard	OS	2026-01-25 14:12:01.737675	t
227	Q37. Which avoids deadlock?	Banker’s algorithm	FIFO	Round Robin	Paging	A	hard	OS	2026-01-25 14:12:01.737675	t
228	Q38. Which algorithm detects deadlock?	Banker’s	Wait-die	Wound-wait	Resource allocation graph	D	hard	OS	2026-01-25 14:12:01.737675	t
229	Q39. Which is safe state?	Deadlock free	Deadlock	Starvation	Thrashing	A	hard	OS	2026-01-25 14:12:01.737675	t
230	Q40. What is copy-on-write?	Shared memory optimization	Paging	Segmentation	Swapping	A	hard	OS	2026-01-25 14:12:01.737675	t
231	Q41. Which scheduling is used in real-time OS?	FCFS	Round Robin	Priority	Lottery	C	hard	OS	2026-01-25 14:12:01.737675	t
232	Q42. Which prevents priority inversion?	Aging	Priority inheritance	Paging	Mutex	B	hard	OS	2026-01-25 14:12:01.737675	t
233	Q43. Which file allocation uses linked list?	Contiguous	Indexed	Linked	Tree	C	hard	OS	2026-01-25 14:12:01.737675	t
234	Q44. Which allocation avoids external fragmentation?	Contiguous	Linked	Indexed	Paging	D	hard	OS	2026-01-25 14:12:01.737675	t
235	Q45. Which disk scheduling minimizes seek time?	FCFS	SSTF	SCAN	C-SCAN	B	hard	OS	2026-01-25 14:12:01.737675	t
237	Q47. What is inode?	File name	File metadata	Disk block	Process	B	hard	OS	2026-01-25 14:12:01.737675	t
238	Q48. Which OS supports SMP?	Single-core OS	Distributed OS	Multiprocessor OS	Batch OS	C	hard	OS	2026-01-25 14:12:01.737675	t
239	Q49. Which scheduling minimizes response time?	FCFS	SJF	Round Robin	Priority	B	hard	OS	2026-01-25 14:12:01.737675	t
240	Q50. Which concept allows multiple threads in process?	Multitasking	Multithreading	Multiprogramming	Multiprocessing	B	hard	OS	2026-01-25 14:12:01.737675	t
241	Q1. What does LAN stand for?	Large Area Network	Local Area Network	Logical Area Network	Long Area Network	B	easy	Networks	2026-01-25 14:12:01.763627	t
242	Q2. Which device forwards packets?	Hub	Switch	Router	Repeater	C	easy	Networks	2026-01-25 14:12:01.763627	t
243	Q3. Which layer is responsible for routing?	Data Link	Network	Transport	Session	B	easy	Networks	2026-01-25 14:12:01.763627	t
244	Q4. What is IP?	Internet Protocol	Internal Process	Interface Program	Internet Packet	A	easy	Networks	2026-01-25 14:12:01.763627	t
245	Q5. Which protocol is connection-oriented?	UDP	IP	TCP	HTTP	C	easy	Networks	2026-01-25 14:12:01.763627	t
246	Q6. Which protocol is faster?	TCP	UDP	HTTP	FTP	B	easy	Networks	2026-01-25 14:12:01.763627	t
247	Q7. What is bandwidth?	Speed of CPU	Data transfer rate	Delay	Packet size	B	easy	Networks	2026-01-25 14:12:01.763627	t
248	Q8. Which device works at Layer 2?	Router	Switch	Gateway	Firewall	B	easy	Networks	2026-01-25 14:12:01.763627	t
249	Q9. Which topology uses single cable?	Star	Ring	Bus	Mesh	C	easy	Networks	2026-01-25 14:12:01.763627	t
250	Q10. Which address is physical?	IP	MAC	Port	URL	B	easy	Networks	2026-01-25 14:12:01.763627	t
251	Q11. Which protocol resolves IP to MAC?	ARP	RARP	DNS	ICMP	A	easy	Networks	2026-01-25 14:12:01.763627	t
252	Q12. Which network is largest?	LAN	MAN	WAN	PAN	C	easy	Networks	2026-01-25 14:12:01.763627	t
253	Q13. Which layer provides encryption?	Transport	Session	Presentation	Network	C	easy	Networks	2026-01-25 14:12:01.763627	t
254	Q14. Which protocol checks errors?	HTTP	FTP	TCP	SMTP	C	easy	Networks	2026-01-25 14:12:01.763627	t
255	Q15. Which device amplifies signal?	Router	Switch	Repeater	Bridge	C	easy	Networks	2026-01-25 14:12:01.763627	t
256	Q16. What is OSI model layers count?	5	6	7	8	C	medium	Networks	2026-01-25 14:12:01.763627	t
257	Q17. Which layer handles segmentation?	Network	Transport	Session	Data Link	B	medium	Networks	2026-01-25 14:12:01.763627	t
258	Q18. Which protocol sends email?	HTTP	FTP	SMTP	SNMP	C	medium	Networks	2026-01-25 14:12:01.763627	t
259	Q19. Which protocol receives email?	SMTP	POP3	ARP	FTP	B	medium	Networks	2026-01-25 14:12:01.763627	t
260	Q20. What is DNS?	Protocol	Server	Domain name resolver	Firewall	C	medium	Networks	2026-01-25 14:12:01.763627	t
261	Q21. What is ping?	File transfer	Packet loss	Connectivity test	Routing	C	medium	Networks	2026-01-25 14:12:01.763627	t
262	Q22. Which port does HTTP use?	21	23	80	443	C	medium	Networks	2026-01-25 14:12:01.763627	t
263	Q23. Which port does HTTPS use?	80	21	443	25	C	medium	Networks	2026-01-25 14:12:01.763627	t
264	Q24. What is latency?	Data size	Delay	Bandwidth	Jitter	B	medium	Networks	2026-01-25 14:12:01.763627	t
265	Q25. Which protocol is stateless?	TCP	FTP	HTTP	SMTP	C	medium	Networks	2026-01-25 14:12:01.763627	t
266	Q26. Which device breaks collision domain?	Hub	Switch	Repeater	Cable	B	medium	Networks	2026-01-25 14:12:01.763627	t
267	Q27. What is subnetting?	Network merging	Network division	Routing	Switching	B	medium	Networks	2026-01-25 14:12:01.763627	t
268	Q28. What is default subnet mask for Class C?	255.0.0.0	255.255.0.0	255.255.255.0	255.255.255.255	C	medium	Networks	2026-01-25 14:12:01.763627	t
269	Q29. Which address is loopback?	0.0.0.0	127.0.0.1	192.168.1.1	255.255.255.0	B	medium	Networks	2026-01-25 14:12:01.763627	t
270	Q30. What is NAT?	Network Access Table	Network Address Translation	Node Access Type	New Address Tech	B	medium	Networks	2026-01-25 14:12:01.763627	t
271	Q31. Which protocol reports errors?	TCP	UDP	ICMP	ARP	C	medium	Networks	2026-01-25 14:12:01.763627	t
272	Q32. Which routing algorithm uses distance?	Link state	Distance vector	Flooding	Static	B	medium	Networks	2026-01-25 14:12:01.763627	t
273	Q33. Which protocol is used for secure shell?	FTP	HTTP	SSH	TELNET	C	medium	Networks	2026-01-25 14:12:01.763627	t
274	Q34. Which protocol transfers files securely?	FTP	SFTP	TFTP	SMTP	B	medium	Networks	2026-01-25 14:12:01.763627	t
275	Q35. Which device connects different networks?	Switch	Hub	Router	Bridge	C	medium	Networks	2026-01-25 14:12:01.763627	t
276	Q36. What is three-way handshake?	TCP connection setup	UDP transfer	HTTP request	ARP process	A	hard	Networks	2026-01-25 14:12:01.763627	t
277	Q37. Which flag terminates TCP?	SYN	ACK	FIN	RST	C	hard	Networks	2026-01-25 14:12:01.763627	t
278	Q38. What is congestion control?	Packet loss handling	Traffic management	Routing	Encryption	B	hard	Networks	2026-01-25 14:12:01.763627	t
279	Q39. Which algorithm avoids congestion?	Slow start	AIMD	Both	None	C	hard	Networks	2026-01-25 14:12:01.763627	t
280	Q40. What is socket?	IP only	Port only	IP + Port	MAC	C	hard	Networks	2026-01-25 14:12:01.763627	t
281	Q41. What is CIDR?	Classless routing	Class based routing	Protocol	Firewall	A	hard	Networks	2026-01-25 14:12:01.763627	t
282	Q42. Which protocol uses sliding window?	UDP	ICMP	TCP	ARP	C	hard	Networks	2026-01-25 14:12:01.763627	t
283	Q43. Which attack floods traffic?	Phishing	Spoofing	DDoS	Sniffing	C	hard	Networks	2026-01-25 14:12:01.763627	t
284	Q44. What is jitter?	Delay variation	Packet loss	Speed	Bandwidth	A	hard	Networks	2026-01-25 14:12:01.763627	t
285	Q45. Which protocol uses port 53?	FTP	HTTP	DNS	SMTP	C	hard	Networks	2026-01-25 14:12:01.763627	t
286	Q46. Which protocol handles IP to MAC?	RARP	ARP	ICMP	DNS	B	hard	Networks	2026-01-25 14:12:01.763627	t
287	Q47. What is firewall?	Virus	Router	Security device	Protocol	C	hard	Networks	2026-01-25 14:12:01.763627	t
288	Q48. Which layer ensures end-to-end delivery?	Network	Transport	Session	Application	B	hard	Networks	2026-01-25 14:12:01.763627	t
289	Q49. What is packet switching?	Dedicated path	Shared path data transfer	Circuit	Broadcast	B	hard	Networks	2026-01-25 14:12:01.763627	t
290	Q50. Which protocol supports real-time streaming?	TCP	UDP	FTP	SMTP	B	hard	Networks	2026-01-25 14:12:01.763627	t
291	Q1. What does HTTP stand for?	HyperText Transfer Protocol	High Transfer Text Protocol	Hyper Transfer Text Process	None	A	easy	Web	2026-01-25 14:12:01.787684	t
292	Q2. Which protocol is stateless?	TCP	FTP	HTTP	SMTP	C	easy	Web	2026-01-25 14:12:01.787684	t
293	Q3. Which HTTP method retrieves data?	POST	PUT	GET	DELETE	C	easy	Web	2026-01-25 14:12:01.787684	t
294	Q4. Which HTTP method sends data?	GET	POST	FETCH	HEAD	B	easy	Web	2026-01-25 14:12:01.787684	t
295	Q5. Which status code means success?	200	301	404	500	A	easy	Web	2026-01-25 14:12:01.787684	t
296	Q6. Which format is commonly used in REST?	XML	JSON	HTML	CSV	B	easy	Web	2026-01-25 14:12:01.787684	t
297	Q7. What is REST?	Protocol	Architecture style	Framework	Library	B	easy	Web	2026-01-25 14:12:01.787684	t
298	Q8. Which HTTP method is idempotent?	POST	GET	PATCH	CONNECT	B	easy	Web	2026-01-25 14:12:01.787684	t
299	Q9. Which status code means not found?	200	201	403	404	D	easy	Web	2026-01-25 14:12:01.787684	t
300	Q10. Which HTTP method deletes resource?	REMOVE	POST	DELETE	PUT	C	easy	Web	2026-01-25 14:12:01.787684	t
301	Q11. What is URL?	Uniform Resource Locator	Universal Route Link	Unified Resource Link	None	A	easy	Web	2026-01-25 14:12:01.787684	t
302	Q12. Which protocol secures HTTP?	SSL/TLS	FTP	TCP	UDP	A	easy	Web	2026-01-25 14:12:01.787684	t
303	Q13. Which header defines content type?	Accept	Content-Type	Authorization	Host	B	easy	Web	2026-01-25 14:12:01.787684	t
304	Q14. Which HTTP method updates entire resource?	POST	PUT	PATCH	GET	B	easy	Web	2026-01-25 14:12:01.787684	t
305	Q15. Which client tool tests APIs?	Git	Postman	Docker	Jenkins	B	easy	Web	2026-01-25 14:12:01.787684	t
306	Q16. Difference between PUT and PATCH?	Full vs partial update	Speed	Security	None	A	medium	Web	2026-01-25 14:12:01.787684	t
307	Q17. Which status code means created?	200	201	204	301	B	medium	Web	2026-01-25 14:12:01.787684	t
308	Q18. Which HTTP header carries token?	Cookie	Authorization	Accept	Host	B	medium	Web	2026-01-25 14:12:01.787684	t
309	Q19. What is CORS?	Security policy	API format	Protocol	Framework	A	medium	Web	2026-01-25 14:12:01.787684	t
310	Q20. Which status code means unauthorized?	401	403	404	500	A	medium	Web	2026-01-25 14:12:01.787684	t
311	Q21. Which status code means forbidden?	401	403	404	409	B	medium	Web	2026-01-25 14:12:01.787684	t
312	Q22. Which API style uses WSDL?	REST	SOAP	GraphQL	gRPC	B	medium	Web	2026-01-25 14:12:01.787684	t
313	Q23. What is statelessness?	No server memory of client	Slow server	Token based	Session	A	medium	Web	2026-01-25 14:12:01.787684	t
314	Q24. Which HTTP method is NOT idempotent?	GET	PUT	POST	DELETE	C	medium	Web	2026-01-25 14:12:01.787684	t
315	Q25. Which code means no content?	200	201	204	304	C	medium	Web	2026-01-25 14:12:01.787684	t
316	Q26. Which header handles caching?	Cache-Control	Accept	Origin	User-Agent	A	medium	Web	2026-01-25 14:12:01.787684	t
317	Q27. Which tool documents APIs?	Swagger	Postman	Git	Nginx	A	medium	Web	2026-01-25 14:12:01.787684	t
318	Q28. Which API supports query flexibility?	REST	SOAP	GraphQL	HTTP	C	medium	Web	2026-01-25 14:12:01.787684	t
319	Q29. What is JWT?	Session ID	Token standard	Cookie	Protocol	B	medium	Web	2026-01-25 14:12:01.787684	t
320	Q30. Which layer handles request routing?	Controller	Service	Repository	Model	A	medium	Web	2026-01-25 14:12:01.787684	t
321	Q31. Which HTTP method checks resource existence?	GET	HEAD	OPTIONS	TRACE	B	medium	Web	2026-01-25 14:12:01.787684	t
322	Q32. Which HTTP method lists allowed methods?	HEAD	OPTIONS	TRACE	PATCH	B	medium	Web	2026-01-25 14:12:01.787684	t
323	Q33. Which code indicates server error?	404	401	500	301	C	medium	Web	2026-01-25 14:12:01.787684	t
324	Q34. Which header handles cross origin?	CORS	Origin	Allow	Access-Control-Allow-Origin	D	medium	Web	2026-01-25 14:12:01.787684	t
325	Q35. Which response is cacheable?	POST	PUT	GET	PATCH	C	medium	Web	2026-01-25 14:12:01.787684	t
326	Q36. What is HATEOAS?	REST constraint	Auth method	Caching	Protocol	A	hard	Web	2026-01-25 14:12:01.787684	t
327	Q37. Which status code means conflict?	400	401	409	500	C	hard	Web	2026-01-25 14:12:01.787684	t
328	Q38. What is rate limiting?	Traffic control	Auth	Caching	Compression	A	hard	Web	2026-01-25 14:12:01.787684	t
329	Q39. Which improves API security?	HTTPS	JWT	OAuth	All	D	hard	Web	2026-01-25 14:12:01.787684	t
330	Q40. Which OAuth version is widely used?	OAuth1	OAuth2	OAuth3	OAuthX	B	hard	Web	2026-01-25 14:12:01.787684	t
331	Q41. What is API Gateway?	Reverse proxy	Single entry point	Firewall	Load balancer	B	hard	Web	2026-01-25 14:12:01.787684	t
332	Q42. Which status code means too many requests?	400	401	429	500	C	hard	Web	2026-01-25 14:12:01.787684	t
333	Q43. Which HTTP version supports multiplexing?	HTTP/1.1	HTTP/2	HTTP/3	All	B	hard	Web	2026-01-25 14:12:01.787684	t
334	Q44. Which protocol uses QUIC?	HTTP/1	HTTP/2	HTTP/3	FTP	C	hard	Web	2026-01-25 14:12:01.787684	t
335	Q45. Which improves performance?	Caching	Compression	CDN	All	D	hard	Web	2026-01-25 14:12:01.787684	t
336	Q46. Which API style uses schema-first?	REST	SOAP	GraphQL	HTTP	C	hard	Web	2026-01-25 14:12:01.787684	t
337	Q47. Which header prevents clickjacking?	X-Frame-Options	XSS-Protection	CSP	Authorization	A	hard	Web	2026-01-25 14:12:01.787684	t
338	Q48. Which attack targets APIs?	SQL Injection	XSS	CSRF	All	D	hard	Web	2026-01-25 14:12:01.787684	t
339	Q49. Which REST method is safe?	GET	POST	PUT	DELETE	A	hard	Web	2026-01-25 14:12:01.787684	t
340	Q50. What is versioning best practice?	URL versioning	Header versioning	Both	None	C	hard	Web	2026-01-25 14:12:01.787684	t
341	Q1. What does OOP stand for?	Object Oriented Programming	Open Object Program	Optional Object Process	None	A	easy	OOPS	2026-01-25 14:12:01.804418	t
342	Q2. Which is NOT an OOP concept?	Encapsulation	Inheritance	Compilation	Polymorphism	C	easy	OOPS	2026-01-25 14:12:01.804418	t
343	Q3. What is a class?	Object	Blueprint of object	Method	Variable	B	easy	OOPS	2026-01-25 14:12:01.804418	t
344	Q4. What is an object?	Blueprint	Instance of class	Method	Package	B	easy	OOPS	2026-01-25 14:12:01.804418	t
345	Q5. Which concept binds data and methods?	Inheritance	Abstraction	Encapsulation	Polymorphism	C	easy	OOPS	2026-01-25 14:12:01.804418	t
346	Q6. Which concept allows reuse?	Encapsulation	Inheritance	Abstraction	Interface	B	easy	OOPS	2026-01-25 14:12:01.804418	t
347	Q7. Which keyword creates object in Java?	class	new	create	object	B	easy	OOPS	2026-01-25 14:12:01.804418	t
348	Q8. Which access modifier is most restrictive?	public	protected	default	private	D	easy	OOPS	2026-01-25 14:12:01.804418	t
349	Q9. Which supports multiple inheritance in Java?	Class	Abstract class	Interface	Object	C	easy	OOPS	2026-01-25 14:12:01.804418	t
350	Q10. Which method runs automatically?	start()	run()	main()	init()	C	easy	OOPS	2026-01-25 14:12:01.804418	t
351	Q11. Which keyword prevents inheritance?	final	static	private	const	A	easy	OOPS	2026-01-25 14:12:01.804418	t
352	Q12. Which keyword refers current object?	this	super	self	object	A	easy	OOPS	2026-01-25 14:12:01.804418	t
353	Q13. Which method is called when object destroyed?	delete()	free()	finalize()	destroy()	C	easy	OOPS	2026-01-25 14:12:01.804418	t
354	Q14. Which supports runtime polymorphism?	Overloading	Overriding	Compilation	Casting	B	easy	OOPS	2026-01-25 14:12:01.804418	t
355	Q15. Which keyword accesses parent class?	this	super	parent	base	B	easy	OOPS	2026-01-25 14:12:01.804418	t
356	Q16. What is abstraction?	Hiding implementation	Hiding data	Code reuse	Overriding	A	medium	OOPS	2026-01-25 14:12:01.804418	t
357	Q17. Which achieves abstraction in Java?	Class	Object	Interface & abstract class	Method	C	medium	OOPS	2026-01-25 14:12:01.804418	t
358	Q18. Difference between abstract class & interface?	Multiple inheritance	Constructor support	Method implementation	All	D	medium	OOPS	2026-01-25 14:12:01.804418	t
359	Q19. Which binding occurs at compile time?	Dynamic	Static	Runtime	Late	B	medium	OOPS	2026-01-25 14:12:01.804418	t
360	Q20. Which binding occurs at runtime?	Static	Early	Dynamic	Compile	C	medium	OOPS	2026-01-25 14:12:01.804418	t
361	Q21. What is method overloading?	Same name diff params	Same params diff return	Same code	Override	A	medium	OOPS	2026-01-25 14:12:01.804418	t
362	Q22. What is method overriding?	Same class method	Different name	Same signature subclass	Static method	C	medium	OOPS	2026-01-25 14:12:01.804418	t
363	Q23. Can static methods be overridden?	Yes	No	Sometimes	Depends	B	medium	OOPS	2026-01-25 14:12:01.804418	t
364	Q24. Which variable belongs to class?	Instance	Local	Static	Final	C	medium	OOPS	2026-01-25 14:12:01.804418	t
365	Q25. Which block runs first?	Constructor	Static block	Method	Main	B	medium	OOPS	2026-01-25 14:12:01.804418	t
366	Q26. What is constructor?	Method	Block	Class initializer	Object initializer	D	medium	OOPS	2026-01-25 14:12:01.804418	t
367	Q27. Can constructor be inherited?	Yes	No	Sometimes	Depends	B	medium	OOPS	2026-01-25 14:12:01.804418	t
368	Q28. Which keyword creates constant?	static	const	final	immutable	C	medium	OOPS	2026-01-25 14:12:01.804418	t
369	Q29. What is IS-A relationship?	Association	Aggregation	Inheritance	Composition	C	medium	OOPS	2026-01-25 14:12:01.804418	t
370	Q30. What is HAS-A relationship?	Inheritance	Encapsulation	Association	Polymorphism	C	medium	OOPS	2026-01-25 14:12:01.804418	t
371	Q31. Which supports loose coupling?	Inheritance	Interface	Class	Object	B	medium	OOPS	2026-01-25 14:12:01.804418	t
372	Q32. Which exception is unchecked?	IOException	SQLException	NullPointerException	FileNotFound	C	medium	OOPS	2026-01-25 14:12:01.804418	t
373	Q33. Which keyword handles exception?	throw	throws	try-catch	final	C	medium	OOPS	2026-01-25 14:12:01.804418	t
374	Q34. Which block always executes?	try	catch	throw	finally	D	medium	OOPS	2026-01-25 14:12:01.804418	t
375	Q35. Which supports memory cleanup?	Constructor	Destructor	Garbage collector	Finalize only	C	medium	OOPS	2026-01-25 14:12:01.804418	t
376	Q36. What is diamond problem?	Multiple inheritance issue	Memory leak	Deadlock	Compilation error	A	hard	OOPS	2026-01-25 14:12:01.804418	t
377	Q37. How Java solves diamond problem?	Multiple classes	Interfaces	Pointers	Overloading	B	hard	OOPS	2026-01-25 14:12:01.804418	t
378	Q38. Which design principle favors composition?	DRY	KISS	Composition over inheritance	YAGNI	C	hard	OOPS	2026-01-25 14:12:01.804418	t
379	Q39. What is immutable class?	Object can’t change	No constructor	Final method	Static class	A	hard	OOPS	2026-01-25 14:12:01.804418	t
380	Q40. Which class is immutable?	ArrayList	String	StringBuilder	HashMap	B	hard	OOPS	2026-01-25 14:12:01.804418	t
381	Q41. Difference between == and equals()?	Reference vs content	Same	Speed	Memory	A	hard	OOPS	2026-01-25 14:12:01.804418	t
382	Q42. What is marker interface?	Empty interface	Abstract class	Final class	Static interface	A	hard	OOPS	2026-01-25 14:12:01.804418	t
383	Q43. Which collection doesn’t allow duplicates?	List	Set	Map	Array	B	hard	OOPS	2026-01-25 14:12:01.804418	t
384	Q44. Which map allows null key?	Hashtable	TreeMap	HashMap	ConcurrentMap	C	hard	OOPS	2026-01-25 14:12:01.804418	t
385	Q45. Which collection is thread-safe?	ArrayList	HashSet	Vector	LinkedList	C	hard	OOPS	2026-01-25 14:12:01.804418	t
386	Q46. What is fail-fast?	Throws exception on modification	Slow iterator	Thread-safe	Garbage	A	hard	OOPS	2026-01-25 14:12:01.804418	t
387	Q47. What is JVM?	Java Compiler	Java Virtual Machine	Java Vendor Model	Java Variable Manager	B	hard	OOPS	2026-01-25 14:12:01.804418	t
388	Q48. Which memory stores objects?	Stack	Heap	Register	Cache	B	hard	OOPS	2026-01-25 14:12:01.804418	t
389	Q49. Which supports lambda?	Java 6	Java 7	Java 8	Java 9	C	hard	OOPS	2026-01-25 14:12:01.804418	t
390	Q50. What is functional interface?	One abstract method	No method	Many methods	Static only	A	hard	OOPS	2026-01-25 14:12:01.804418	t
391	Q1. What does LAN stand for?	Large Area Network	Local Area Network	Logical Area Network	Long Area Network	B	easy	Networks	2026-01-25 14:12:01.822577	t
392	Q2. Which device forwards packets?	Hub	Switch	Router	Repeater	C	easy	Networks	2026-01-25 14:12:01.822577	t
393	Q3. Which layer is responsible for routing?	Data Link	Network	Transport	Session	B	easy	Networks	2026-01-25 14:12:01.822577	t
394	Q4. What is IP?	Internet Protocol	Internal Process	Interface Program	Internet Packet	A	easy	Networks	2026-01-25 14:12:01.822577	t
395	Q5. Which protocol is connection-oriented?	UDP	IP	TCP	HTTP	C	easy	Networks	2026-01-25 14:12:01.822577	t
396	Q6. Which protocol is faster?	TCP	UDP	HTTP	FTP	B	easy	Networks	2026-01-25 14:12:01.822577	t
397	Q7. What is bandwidth?	Speed of CPU	Data transfer rate	Delay	Packet size	B	easy	Networks	2026-01-25 14:12:01.822577	t
398	Q8. Which device works at Layer 2?	Router	Switch	Gateway	Firewall	B	easy	Networks	2026-01-25 14:12:01.822577	t
399	Q9. Which topology uses single cable?	Star	Ring	Bus	Mesh	C	easy	Networks	2026-01-25 14:12:01.822577	t
400	Q10. Which address is physical?	IP	MAC	Port	URL	B	easy	Networks	2026-01-25 14:12:01.822577	t
401	Q11. Which protocol resolves IP to MAC?	ARP	RARP	DNS	ICMP	A	easy	Networks	2026-01-25 14:12:01.822577	t
402	Q12. Which network is largest?	LAN	MAN	WAN	PAN	C	easy	Networks	2026-01-25 14:12:01.822577	t
403	Q13. Which layer provides encryption?	Transport	Session	Presentation	Network	C	easy	Networks	2026-01-25 14:12:01.822577	t
404	Q14. Which protocol checks errors?	HTTP	FTP	TCP	SMTP	C	easy	Networks	2026-01-25 14:12:01.822577	t
405	Q15. Which device amplifies signal?	Router	Switch	Repeater	Bridge	C	easy	Networks	2026-01-25 14:12:01.822577	t
406	Q16. What is OSI model layers count?	5	6	7	8	C	medium	Networks	2026-01-25 14:12:01.822577	t
407	Q17. Which layer handles segmentation?	Network	Transport	Session	Data Link	B	medium	Networks	2026-01-25 14:12:01.822577	t
408	Q18. Which protocol sends email?	HTTP	FTP	SMTP	SNMP	C	medium	Networks	2026-01-25 14:12:01.822577	t
409	Q19. Which protocol receives email?	SMTP	POP3	ARP	FTP	B	medium	Networks	2026-01-25 14:12:01.822577	t
410	Q20. What is DNS?	Protocol	Server	Domain name resolver	Firewall	C	medium	Networks	2026-01-25 14:12:01.822577	t
411	Q21. What is ping?	File transfer	Packet loss	Connectivity test	Routing	C	medium	Networks	2026-01-25 14:12:01.822577	t
412	Q22. Which port does HTTP use?	21	23	80	443	C	medium	Networks	2026-01-25 14:12:01.822577	t
413	Q23. Which port does HTTPS use?	80	21	443	25	C	medium	Networks	2026-01-25 14:12:01.822577	t
414	Q24. What is latency?	Data size	Delay	Bandwidth	Jitter	B	medium	Networks	2026-01-25 14:12:01.822577	t
415	Q25. Which protocol is stateless?	TCP	FTP	HTTP	SMTP	C	medium	Networks	2026-01-25 14:12:01.822577	t
416	Q26. Which device breaks collision domain?	Hub	Switch	Repeater	Cable	B	medium	Networks	2026-01-25 14:12:01.822577	t
417	Q27. What is subnetting?	Network merging	Network division	Routing	Switching	B	medium	Networks	2026-01-25 14:12:01.822577	t
418	Q28. What is default subnet mask for Class C?	255.0.0.0	255.255.0.0	255.255.255.0	255.255.255.255	C	medium	Networks	2026-01-25 14:12:01.822577	t
419	Q29. Which address is loopback?	0.0.0.0	127.0.0.1	192.168.1.1	255.255.255.0	B	medium	Networks	2026-01-25 14:12:01.822577	t
420	Q30. What is NAT?	Network Access Table	Network Address Translation	Node Access Type	New Address Tech	B	medium	Networks	2026-01-25 14:12:01.822577	t
421	Q31. Which protocol reports errors?	TCP	UDP	ICMP	ARP	C	medium	Networks	2026-01-25 14:12:01.822577	t
422	Q32. Which routing algorithm uses distance?	Link state	Distance vector	Flooding	Static	B	medium	Networks	2026-01-25 14:12:01.822577	t
423	Q33. Which protocol is used for secure shell?	FTP	HTTP	SSH	TELNET	C	medium	Networks	2026-01-25 14:12:01.822577	t
424	Q34. Which protocol transfers files securely?	FTP	SFTP	TFTP	SMTP	B	medium	Networks	2026-01-25 14:12:01.822577	t
425	Q35. Which device connects different networks?	Switch	Hub	Router	Bridge	C	medium	Networks	2026-01-25 14:12:01.822577	t
426	Q36. What is three-way handshake?	TCP connection setup	UDP transfer	HTTP request	ARP process	A	hard	Networks	2026-01-25 14:12:01.822577	t
427	Q37. Which flag terminates TCP?	SYN	ACK	FIN	RST	C	hard	Networks	2026-01-25 14:12:01.822577	t
428	Q38. What is congestion control?	Packet loss handling	Traffic management	Routing	Encryption	B	hard	Networks	2026-01-25 14:12:01.822577	t
429	Q39. Which algorithm avoids congestion?	Slow start	AIMD	Both	None	C	hard	Networks	2026-01-25 14:12:01.822577	t
430	Q40. What is socket?	IP only	Port only	IP + Port	MAC	C	hard	Networks	2026-01-25 14:12:01.822577	t
431	Q41. What is CIDR?	Classless routing	Class based routing	Protocol	Firewall	A	hard	Networks	2026-01-25 14:12:01.822577	t
432	Q42. Which protocol uses sliding window?	UDP	ICMP	TCP	ARP	C	hard	Networks	2026-01-25 14:12:01.822577	t
433	Q43. Which attack floods traffic?	Phishing	Spoofing	DDoS	Sniffing	C	hard	Networks	2026-01-25 14:12:01.822577	t
434	Q44. What is jitter?	Delay variation	Packet loss	Speed	Bandwidth	A	hard	Networks	2026-01-25 14:12:01.822577	t
435	Q45. Which protocol uses port 53?	FTP	HTTP	DNS	SMTP	C	hard	Networks	2026-01-25 14:12:01.822577	t
436	Q46. Which protocol handles IP to MAC?	RARP	ARP	ICMP	DNS	B	hard	Networks	2026-01-25 14:12:01.822577	t
437	Q47. What is firewall?	Virus	Router	Security device	Protocol	C	hard	Networks	2026-01-25 14:12:01.822577	t
438	Q48. Which layer ensures end-to-end delivery?	Network	Transport	Session	Application	B	hard	Networks	2026-01-25 14:12:01.822577	t
439	Q49. What is packet switching?	Dedicated path	Shared path data transfer	Circuit	Broadcast	B	hard	Networks	2026-01-25 14:12:01.822577	t
440	Q50. Which protocol supports real-time streaming?	TCP	UDP	FTP	SMTP	B	hard	Networks	2026-01-25 14:12:01.822577	t
441	Q1. What is an operating system?	Hardware	Software	Firmware	Compiler	B	easy	OS	2026-01-25 14:12:01.838217	t
442	Q2. Which OS manages hardware resources?	Application	Compiler	Operating System	BIOS	C	easy	OS	2026-01-25 14:12:01.838217	t
443	Q3. What is a process?	Program in execution	Program file	Thread	CPU	A	easy	OS	2026-01-25 14:12:01.838217	t
444	Q4. What is a thread?	Lightweight process	Heavy process	Program file	CPU core	A	easy	OS	2026-01-25 14:12:01.838217	t
445	Q5. Which component schedules processes?	Memory manager	File system	CPU scheduler	Loader	C	easy	OS	2026-01-25 14:12:01.838217	t
446	Q6. Which scheduling is non-preemptive?	Round Robin	FCFS	Priority	SJF preemptive	B	easy	OS	2026-01-25 14:12:01.838217	t
447	Q7. Which OS is open source?	Windows	Linux	macOS	DOS	B	easy	OS	2026-01-25 14:12:01.838217	t
448	Q8. What is kernel?	User program	Hardware	Core of OS	Application	C	easy	OS	2026-01-25 14:12:01.838217	t
449	Q9. Which memory is volatile?	ROM	SSD	RAM	HDD	C	easy	OS	2026-01-25 14:12:01.838217	t
450	Q10. What is context switch?	Process termination	Switch CPU between processes	Memory allocation	I/O operation	B	easy	OS	2026-01-25 14:12:01.838217	t
451	Q11. Which system call creates process?	fork()	exec()	wait()	exit()	A	easy	OS	2026-01-25 14:12:01.838217	t
452	Q12. Which OS supports multitasking?	Batch OS	Single-user OS	Modern OS	None	C	easy	OS	2026-01-25 14:12:01.838217	t
453	Q13. What is deadlock?	Infinite loop	Processes waiting forever	Starvation	Crash	B	easy	OS	2026-01-25 14:12:01.838217	t
454	Q14. Which is NOT OS?	Linux	Windows	Oracle	macOS	C	easy	OS	2026-01-25 14:12:01.838217	t
455	Q15. Which device is I/O device?	CPU	RAM	Keyboard	Cache	C	easy	OS	2026-01-25 14:12:01.838217	t
456	Q16. Which scheduling gives minimum avg waiting time?	FCFS	SJF	Round Robin	Priority	B	medium	OS	2026-01-25 14:12:01.838217	t
457	Q17. Which algorithm is preemptive?	FCFS	SJF non-preemptive	Round Robin	FIFO	C	medium	OS	2026-01-25 14:12:01.838217	t
458	Q18. What is starvation?	Deadlock	Indefinite waiting	Crash	Overflow	B	medium	OS	2026-01-25 14:12:01.838217	t
459	Q19. Which prevents starvation?	Aging	Deadlock	Paging	Segmentation	A	medium	OS	2026-01-25 14:12:01.838217	t
460	Q20. What is virtual memory?	Cache	Secondary memory	Logical memory using disk	RAM	C	medium	OS	2026-01-25 14:12:01.838217	t
461	Q21. Which memory management uses pages?	Segmentation	Paging	Swapping	Fragmentation	B	medium	OS	2026-01-25 14:12:01.838217	t
462	Q22. Which fragmentation is external?	Paging	Segmentation	Cache	Virtual memory	B	medium	OS	2026-01-25 14:12:01.838217	t
463	Q23. Which is internal fragmentation?	Paging	Segmentation	Disk	Swap	A	medium	OS	2026-01-25 14:12:01.838217	t
464	Q24. Which page replacement is optimal?	FIFO	LRU	Optimal	Clock	C	medium	OS	2026-01-25 14:12:01.838217	t
465	Q25. Which algorithm may cause Belady’s anomaly?	FIFO	LRU	Optimal	Clock	A	medium	OS	2026-01-25 14:12:01.838217	t
466	Q26. What is thrashing?	High CPU usage	Excessive paging	Deadlock	Crash	B	medium	OS	2026-01-25 14:12:01.838217	t
467	Q27. Which system call replaces process image?	fork()	exec()	wait()	exit()	B	medium	OS	2026-01-25 14:12:01.838217	t
468	Q28. What is semaphore?	Variable for sync	Process	Thread	Memory	A	medium	OS	2026-01-25 14:12:01.838217	t
469	Q29. Which semaphore type allows multiple access?	Binary	Counting	Mutex	Spinlock	B	medium	OS	2026-01-25 14:12:01.838217	t
470	Q30. Which prevents race condition?	Deadlock	Critical section	Thrashing	Paging	B	medium	OS	2026-01-25 14:12:01.838217	t
471	Q31. What is critical section?	Memory area	Code accessing shared data	Process state	Thread type	B	medium	OS	2026-01-25 14:12:01.838217	t
472	Q32. Which IPC uses message passing?	Shared memory	Semaphore	Message queue	Mutex	C	medium	OS	2026-01-25 14:12:01.838217	t
473	Q33. Which OS structure has layers?	Monolithic	Microkernel	Layered	Hybrid	C	medium	OS	2026-01-25 14:12:01.838217	t
474	Q34. Which OS uses minimal kernel?	Monolithic	Microkernel	Batch	Time-sharing	B	medium	OS	2026-01-25 14:12:01.838217	t
475	Q35. Which scheduling uses time quantum?	FCFS	Priority	Round Robin	SJF	C	medium	OS	2026-01-25 14:12:01.838217	t
476	Q36. Necessary condition for deadlock?	Mutual exclusion	Hold and wait	No preemption	All of these	D	hard	OS	2026-01-25 14:12:01.838217	t
477	Q37. Which avoids deadlock?	Banker’s algorithm	FIFO	Round Robin	Paging	A	hard	OS	2026-01-25 14:12:01.838217	t
478	Q38. Which algorithm detects deadlock?	Banker’s	Wait-die	Wound-wait	Resource allocation graph	D	hard	OS	2026-01-25 14:12:01.838217	t
479	Q39. Which is safe state?	Deadlock free	Deadlock	Starvation	Thrashing	A	hard	OS	2026-01-25 14:12:01.838217	t
480	Q40. What is copy-on-write?	Shared memory optimization	Paging	Segmentation	Swapping	A	hard	OS	2026-01-25 14:12:01.838217	t
481	Q41. Which scheduling is used in real-time OS?	FCFS	Round Robin	Priority	Lottery	C	hard	OS	2026-01-25 14:12:01.838217	t
482	Q42. Which prevents priority inversion?	Aging	Priority inheritance	Paging	Mutex	B	hard	OS	2026-01-25 14:12:01.838217	t
483	Q43. Which file allocation uses linked list?	Contiguous	Indexed	Linked	Tree	C	hard	OS	2026-01-25 14:12:01.838217	t
484	Q44. Which allocation avoids external fragmentation?	Contiguous	Linked	Indexed	Paging	D	hard	OS	2026-01-25 14:12:01.838217	t
485	Q45. Which disk scheduling minimizes seek time?	FCFS	SSTF	SCAN	C-SCAN	B	hard	OS	2026-01-25 14:12:01.838217	t
486	Q46. Which disk algorithm moves both directions?	SCAN	C-SCAN	LOOK	FCFS	A	hard	OS	2026-01-25 14:12:01.838217	t
487	Q47. What is inode?	File name	File metadata	Disk block	Process	B	hard	OS	2026-01-25 14:12:01.838217	t
488	Q48. Which OS supports SMP?	Single-core OS	Distributed OS	Multiprocessor OS	Batch OS	C	hard	OS	2026-01-25 14:12:01.838217	t
489	Q49. Which scheduling minimizes response time?	FCFS	SJF	Round Robin	Priority	B	hard	OS	2026-01-25 14:12:01.838217	t
490	Q50. Which concept allows multiple threads in process?	Multitasking	Multithreading	Multiprogramming	Multiprocessing	B	hard	OS	2026-01-25 14:12:01.838217	t
491	Q1. What does SQL stand for?	Structured Query Language	Simple Query Language	System Query Language	Sequential Query Language	A	easy	SQL	2026-01-25 14:12:01.854737	t
492	Q2. Which command retrieves data?	GET	FETCH	SELECT	READ	C	easy	SQL	2026-01-25 14:12:01.854737	t
493	Q3. Which command removes a table?	DELETE	DROP	REMOVE	TRUNCATE	B	easy	SQL	2026-01-25 14:12:01.854737	t
494	Q4. Which clause filters rows?	WHERE	GROUP BY	ORDER BY	HAVING	A	easy	SQL	2026-01-25 14:12:01.854737	t
495	Q5. Which SQL keyword sorts result?	SORT	ORDER BY	GROUP BY	FILTER	B	easy	SQL	2026-01-25 14:12:01.854737	t
496	Q6. Which function counts rows?	SUM()	TOTAL()	COUNT()	NUM()	C	easy	SQL	2026-01-25 14:12:01.854737	t
497	Q7. Which operator checks equality?	=	==	!=	<>	A	easy	SQL	2026-01-25 14:12:01.854737	t
498	Q8. Which constraint ensures uniqueness?	PRIMARY KEY	FOREIGN KEY	CHECK	DEFAULT	A	easy	SQL	2026-01-25 14:12:01.854737	t
499	Q9. Which command adds data?	INSERT	ADD	PUT	UPDATE	A	easy	SQL	2026-01-25 14:12:01.854737	t
500	Q10. Which clause groups rows?	WHERE	GROUP BY	ORDER BY	JOIN	B	easy	SQL	2026-01-25 14:12:01.854737	t
501	Q11. Which SQL keyword updates rows?	MODIFY	CHANGE	UPDATE	SET	C	easy	SQL	2026-01-25 14:12:01.854737	t
502	Q12. Which symbol represents wildcard?	*	%	#	_	B	easy	SQL	2026-01-25 14:12:01.854737	t
503	Q13. Which command deletes rows?	DROP	TRUNCATE	DELETE	REMOVE	C	easy	SQL	2026-01-25 14:12:01.854737	t
504	Q14. Which keyword limits result rows?	LIMIT	TOP	ROWNUM	FETCH	A	easy	SQL	2026-01-25 14:12:01.854737	t
505	Q15. Which DB uses tables?	NoSQL	File system	Relational DB	Graph DB	C	easy	SQL	2026-01-25 14:12:01.854737	t
506	Q16. Difference between DELETE and TRUNCATE?	Speed	Rollback support	Logging	All	D	medium	SQL	2026-01-25 14:12:01.854737	t
507	Q17. Which join returns matching rows?	LEFT	RIGHT	INNER	FULL	C	medium	SQL	2026-01-25 14:12:01.854737	t
508	Q18. Which join returns all left rows?	LEFT JOIN	RIGHT JOIN	INNER JOIN	CROSS JOIN	A	medium	SQL	2026-01-25 14:12:01.854737	t
509	Q19. Which constraint enforces relation?	PRIMARY KEY	FOREIGN KEY	UNIQUE	NOT NULL	B	medium	SQL	2026-01-25 14:12:01.854737	t
510	Q20. What is normalization?	Reduce redundancy	Increase speed	Duplicate data	Denormalize tables	A	medium	SQL	2026-01-25 14:12:01.854737	t
511	Q21. Which normal form removes transitive dependency?	1NF	2NF	3NF	BCNF	C	medium	SQL	2026-01-25 14:12:01.854737	t
512	Q22. Which clause filters groups?	WHERE	HAVING	GROUP BY	ORDER BY	B	medium	SQL	2026-01-25 14:12:01.854737	t
513	Q23. Which index improves read speed?	Clustered	Non-clustered	Both	None	C	medium	SQL	2026-01-25 14:12:01.854737	t
514	Q24. Which SQL statement creates view?	MAKE VIEW	CREATE VIEW	ADD VIEW	NEW VIEW	B	medium	SQL	2026-01-25 14:12:01.854737	t
515	Q25. What is ACID?	Transaction properties	Index type	Join method	Constraint	A	medium	SQL	2026-01-25 14:12:01.854737	t
516	Q26. Which isolation level prevents dirty reads?	READ UNCOMMITTED	READ COMMITTED	REPEATABLE READ	SERIALIZABLE	B	medium	SQL	2026-01-25 14:12:01.854737	t
517	Q27. Which function replaces NULL?	ISNULL()	COALESCE()	NVL()	All	D	medium	SQL	2026-01-25 14:12:01.854737	t
518	Q28. Which command changes table structure?	ALTER	MODIFY	CHANGE	UPDATE	A	medium	SQL	2026-01-25 14:12:01.854737	t
519	Q29. What is a view?	Virtual table	Physical table	Index	Trigger	A	medium	SQL	2026-01-25 14:12:01.854737	t
520	Q30. Which SQL supports transactions?	DDL	DML	DCL	TCL	D	medium	SQL	2026-01-25 14:12:01.854737	t
521	Q31. Which keyword prevents duplicates?	UNIQUE	DISTINCT	PRIMARY	FILTER	B	medium	SQL	2026-01-25 14:12:01.854737	t
522	Q32. Which join produces Cartesian product?	INNER	LEFT	RIGHT	CROSS	D	medium	SQL	2026-01-25 14:12:01.854737	t
523	Q33. Which command grants permission?	ALLOW	PERMIT	GRANT	ACCESS	C	medium	SQL	2026-01-25 14:12:01.854737	t
524	Q34. Which keyword removes permission?	DENY	REVOKE	REMOVE	DROP	B	medium	SQL	2026-01-25 14:12:01.854737	t
525	Q35. Which clause sorts groups?	WHERE	HAVING	GROUP BY	ORDER BY	D	medium	SQL	2026-01-25 14:12:01.854737	t
526	Q36. What is deadlock?	Infinite loop	Transaction waiting cycle	Crash	Timeout	B	hard	SQL	2026-01-25 14:12:01.854737	t
527	Q37. Which index stores actual data order?	Non-clustered	Hash	Clustered	Bitmap	C	hard	SQL	2026-01-25 14:12:01.854737	t
528	Q38. Which join is fastest generally?	LEFT	RIGHT	INNER	FULL	C	hard	SQL	2026-01-25 14:12:01.854737	t
529	Q39. What is sharding?	Vertical split	Horizontal partition	Indexing	Replication	B	hard	SQL	2026-01-25 14:12:01.854737	t
530	Q40. Which prevents phantom reads?	READ COMMITTED	REPEATABLE READ	SERIALIZABLE	NONE	C	hard	SQL	2026-01-25 14:12:01.854737	t
531	Q41. Which improves write performance?	Indexing	Denormalization	Normalization	View	B	hard	SQL	2026-01-25 14:12:01.854737	t
532	Q42. What is materialized view?	Cached view	Temporary table	Index	Trigger	A	hard	SQL	2026-01-25 14:12:01.854737	t
533	Q43. Which key uniquely identifies row?	Candidate key	Foreign key	Composite key	Super key	A	hard	SQL	2026-01-25 14:12:01.854737	t
534	Q44. Which command commits transaction?	SAVE	COMMIT	END	APPLY	B	hard	SQL	2026-01-25 14:12:01.854737	t
535	Q45. Which command rolls back changes?	RESET	UNDO	ROLLBACK	REVERT	C	hard	SQL	2026-01-25 14:12:01.854737	t
536	Q46. Which function ranks rows?	COUNT()	ROWNUM()	RANK()	INDEX()	C	hard	SQL	2026-01-25 14:12:01.854737	t
537	Q47. What is window function?	Aggregate per row	Group function	Join function	Trigger	A	hard	SQL	2026-01-25 14:12:01.854737	t
538	Q48. Which index is good for low-cardinality?	B-tree	Hash	Bitmap	Clustered	C	hard	SQL	2026-01-25 14:12:01.854737	t
539	Q49. Which improves query plan reuse?	Stored procedure	View	Index	Trigger	A	hard	SQL	2026-01-25 14:12:01.854737	t
540	Q50. What is replication?	Data backup	Data copy across servers	Indexing	Partitioning	B	hard	SQL	2026-01-25 14:12:01.854737	t
541	Q1. Which data structure follows FIFO?	Stack	Queue	Tree	Graph	B	easy	DSA	2026-01-25 14:12:01.913479	t
542	Q2. Which data structure follows LIFO?	Queue	Stack	Array	Tree	B	easy	DSA	2026-01-25 14:12:01.913479	t
543	Q3. Binary search works on?	Any array	Sorted array	Linked list	Tree	B	easy	DSA	2026-01-25 14:12:01.913479	t
544	Q4. Time complexity of linear search?	O(log n)	O(n)	O(1)	O(n log n)	B	easy	DSA	2026-01-25 14:12:01.913479	t
545	Q5. Which DS uses nodes and pointers?	Array	Stack	Linked List	Queue	C	easy	DSA	2026-01-25 14:12:01.913479	t
546	Q6. Which DS is used for recursion?	Queue	Stack	Array	Tree	B	easy	DSA	2026-01-25 14:12:01.913479	t
547	Q7. Which DS allows duplicate values?	Set	Array	Map	None	B	easy	DSA	2026-01-25 14:12:01.913479	t
548	Q8. Which traversal is DFS?	Queue based	Stack based	Level order	None	B	easy	DSA	2026-01-25 14:12:01.913479	t
549	Q9. Which sorting is comparison based?	Radix	Counting	Quick sort	Bucket	C	easy	DSA	2026-01-25 14:12:01.913479	t
550	Q10. Which data structure is linear?	Tree	Graph	Array	Heap	C	easy	DSA	2026-01-25 14:12:01.913479	t
551	Q11. Which DS stores key-value pairs?	List	Stack	Hash table	Queue	C	easy	DSA	2026-01-25 14:12:01.913479	t
552	Q12. Which traversal uses queue?	DFS	BFS	Inorder	Preorder	B	easy	DSA	2026-01-25 14:12:01.913479	t
553	Q13. Which DS supports dynamic size?	Array	Linked List	Matrix	Tuple	B	easy	DSA	2026-01-25 14:12:01.913479	t
554	Q14. Which operation removes top element?	push	insert	pop	enqueue	C	easy	DSA	2026-01-25 14:12:01.913479	t
555	Q15. Which DS is best for undo operation?	Queue	Stack	Tree	Array	B	easy	DSA	2026-01-25 14:12:01.913479	t
556	Q16. Worst case time of quick sort?	O(n log n)	O(n)	O(n²)	O(log n)	C	medium	DSA	2026-01-25 14:12:01.913479	t
557	Q17. Average case of binary search?	O(n)	O(log n)	O(1)	O(n log n)	B	medium	DSA	2026-01-25 14:12:01.913479	t
558	Q18. Which DS is used in BFS?	Stack	Queue	Set	Array	B	medium	DSA	2026-01-25 14:12:01.913479	t
559	Q19. Which sorting algorithm is stable?	Quick	Heap	Merge	Selection	C	medium	DSA	2026-01-25 14:12:01.913479	t
560	Q20. Which DS is best for priority scheduling?	Stack	Queue	Heap	Array	C	medium	DSA	2026-01-25 14:12:01.913479	t
561	Q21. Height of balanced binary tree?	O(n)	O(log n)	O(1)	O(n²)	B	medium	DSA	2026-01-25 14:12:01.913479	t
562	Q22. Which traversal gives sorted order in BST?	Preorder	Postorder	Inorder	Level order	C	medium	DSA	2026-01-25 14:12:01.913479	t
563	Q23. Which collision resolution uses linked list?	Linear probing	Chaining	Quadratic probing	Double hashing	B	medium	DSA	2026-01-25 14:12:01.913479	t
564	Q24. Which DS is non-linear?	Array	Stack	Graph	Queue	C	medium	DSA	2026-01-25 14:12:01.913479	t
565	Q25. Which algorithm uses divide & conquer?	Bubble sort	Insertion sort	Merge sort	Selection sort	C	medium	DSA	2026-01-25 14:12:01.913479	t
566	Q26. Which DS is used in expression evaluation?	Queue	Stack	Tree	Graph	B	medium	DSA	2026-01-25 14:12:01.913479	t
567	Q27. Which traversal uses recursion naturally?	BFS	DFS	Level order	Heap	B	medium	DSA	2026-01-25 14:12:01.913479	t
568	Q28. Which DS is best for LRU cache?	Stack	Queue	Hash + DLL	Tree	C	medium	DSA	2026-01-25 14:12:01.913479	t
569	Q29. Which algorithm is greedy?	Merge sort	Quick sort	Dijkstra	DFS	C	medium	DSA	2026-01-25 14:12:01.913479	t
570	Q30. Which DS allows fast search?	Array	Linked List	Hash table	Stack	C	medium	DSA	2026-01-25 14:12:01.913479	t
571	Q31. Which sorting algorithm has best worst case?	Quick	Merge	Bubble	Selection	B	medium	DSA	2026-01-25 14:12:01.913479	t
572	Q32. Which DS is used in compiler parsing?	Queue	Stack	Graph	Heap	B	medium	DSA	2026-01-25 14:12:01.913479	t
573	Q33. Which tree is height balanced?	BST	AVL	Heap	Trie	B	medium	DSA	2026-01-25 14:12:01.913479	t
574	Q34. Which DS supports FIFO + priority?	Stack	Queue	Priority Queue	Deque	C	medium	DSA	2026-01-25 14:12:01.913479	t
575	Q35. Which graph traversal finds shortest path (unweighted)?	DFS	BFS	Dijkstra	Prim	B	medium	DSA	2026-01-25 14:12:01.913479	t
576	Q36. AVL tree balance factor values?	0,1	-1,0,1	1,2	Any	B	hard	DSA	2026-01-25 14:12:01.913479	t
577	Q37. Time complexity of heap sort?	O(n)	O(n log n)	O(log n)	O(n²)	B	hard	DSA	2026-01-25 14:12:01.913479	t
578	Q38. Red-black tree height complexity?	O(n)	O(log n)	O(1)	O(n²)	B	hard	DSA	2026-01-25 14:12:01.913479	t
579	Q39. Which algorithm finds MST?	Dijkstra	Kruskal	DFS	Binary search	B	hard	DSA	2026-01-25 14:12:01.913479	t
580	Q40. Which DS is used in topological sorting?	Queue	Stack	Graph	Tree	C	hard	DSA	2026-01-25 14:12:01.913479	t
581	Q41. Which algorithm detects cycle in graph?	DFS	BFS	Binary search	Merge sort	A	hard	DSA	2026-01-25 14:12:01.913479	t
582	Q42. Which DS is best for adjacency list?	Matrix	Array	Linked List	Stack	C	hard	DSA	2026-01-25 14:12:01.913479	t
583	Q43. Which algorithm uses backtracking?	Binary search	N-Queens	Merge sort	Heap sort	B	hard	DSA	2026-01-25 14:12:01.913479	t
584	Q44. Which DS is used in union-find?	Stack	Queue	Disjoint set	Graph	C	hard	DSA	2026-01-25 14:12:01.913479	t
585	Q45. Which traversal is used in heap?	Inorder	Preorder	Level order	Postorder	C	hard	DSA	2026-01-25 14:12:01.913479	t
586	Q46. Which DS supports amortized O(1) insert?	ArrayList	Linked List	Stack	Queue	A	hard	DSA	2026-01-25 14:12:01.913479	t
587	Q47. Which algorithm solves shortest path with negative weights?	Dijkstra	Bellman-Ford	Prim	Kruskal	B	hard	DSA	2026-01-25 14:12:01.913479	t
588	Q48. Which DS is used in tries?	Array	Linked nodes	Stack	Heap	B	hard	DSA	2026-01-25 14:12:01.913479	t
589	Q49. Which problem uses sliding window?	Binary search	Max subarray	Sorting	Traversal	B	hard	DSA	2026-01-25 14:12:01.913479	t
590	Q50. Which DS is best for interval scheduling?	Queue	Heap	Stack	Array	B	hard	DSA	2026-01-25 14:12:01.913479	t
591	Q1. Which keyword is used to define a function in Python?	func	def	function	define	B	easy	Python	2026-01-25 14:12:01.98122	t
592	Q2. What is the output of type([])?	list	<class list>	<class 'list'>	[]	C	easy	Python	2026-01-25 14:12:01.98122	t
593	Q3. Which data type is immutable?	List	Set	Dict	Tuple	D	easy	Python	2026-01-25 14:12:01.98122	t
594	Q4. What does __init__() do?	Delete object	Initialize object	Stop execution	Create module	B	easy	Python	2026-01-25 14:12:01.98122	t
595	Q5. Which keyword is used for generators?	return	yield	gen	lambda	B	easy	Python	2026-01-25 14:12:01.98122	t
596	Q6. What is the output of bool(0)?	True	False	0	Error	B	easy	Python	2026-01-25 14:12:01.98122	t
597	Q7. Which operator is used for exponentiation?	*	^	**	//	C	easy	Python	2026-01-25 14:12:01.98122	t
598	Q8. Which function returns length?	count()	size()	len()	length()	C	easy	Python	2026-01-25 14:12:01.98122	t
599	Q9. What is PEP8?	Compiler	Interpreter	Style guide	Library	C	easy	Python	2026-01-25 14:12:01.98122	t
600	Q10. Which module handles regex?	regex	re	match	pyre	B	easy	Python	2026-01-25 14:12:01.98122	t
601	Q11. Which is a valid variable name?	1var	_var	var-1	var one	B	easy	Python	2026-01-25 14:12:01.98122	t
602	Q12. Which keyword exits a loop?	stop	exit	break	end	C	easy	Python	2026-01-25 14:12:01.98122	t
603	Q13. What does input() return?	int	float	string	boolean	C	easy	Python	2026-01-25 14:12:01.98122	t
604	Q14. Which symbol is used for comments?	//	#	/*	--	B	easy	Python	2026-01-25 14:12:01.98122	t
605	Q15. What is the output of print(2+3*2)?	10	7	12	Error	B	easy	Python	2026-01-25 14:12:01.98122	t
606	Q16. What is list comprehension?	Loop	Compact list creation	Sorting method	Function	B	medium	Python	2026-01-25 14:12:01.98122	t
607	Q17. What is slicing?	Sorting list	Extracting part of sequence	Looping	Indexing only	B	medium	Python	2026-01-25 14:12:01.98122	t
608	Q18. Which is mutable?	tuple	string	list	int	C	medium	Python	2026-01-25 14:12:01.98122	t
609	Q19. What does global keyword do?	Creates variable	Deletes variable	Access global variable	Locks variable	C	medium	Python	2026-01-25 14:12:01.98122	t
610	Q20. What is lambda?	Loop	Anonymous function	Class	Decorator	B	medium	Python	2026-01-25 14:12:01.98122	t
611	Q21. Which statement handles exceptions?	try-except	catch	throw	error	A	medium	Python	2026-01-25 14:12:01.98122	t
612	Q22. What is shallow copy?	Copy values	Copy reference	Deep copy	No copy	B	medium	Python	2026-01-25 14:12:01.98122	t
613	Q23. What does *args represent?	Dictionary	Multiple arguments	Single argument	Keyword only	B	medium	Python	2026-01-25 14:12:01.98122	t
614	Q24. What does **kwargs represent?	Tuple	List	Dictionary	Set	C	medium	Python	2026-01-25 14:12:01.98122	t
615	Q25. Which library is used for arrays?	pandas	numpy	math	arraylib	B	medium	Python	2026-01-25 14:12:01.98122	t
616	Q26. Which keyword creates class?	struct	define	class	object	C	medium	Python	2026-01-25 14:12:01.98122	t
617	Q27. What is None?	0	False	Null value	Empty string	C	medium	Python	2026-01-25 14:12:01.98122	t
618	Q28. Which converts string to int?	str()	int()	float()	eval()	B	medium	Python	2026-01-25 14:12:01.98122	t
619	Q29. What is default file mode?	read	write	append	binary	A	medium	Python	2026-01-25 14:12:01.98122	t
620	Q30. Which loop is best when iterations unknown?	for	while	do-while	foreach	B	medium	Python	2026-01-25 14:12:01.98122	t
621	Q31. Which collection has unique values?	list	tuple	set	dict	C	medium	Python	2026-01-25 14:12:01.98122	t
622	Q32. What is dict key property?	Duplicate allowed	Immutable	Mutable	Ordered only	B	medium	Python	2026-01-25 14:12:01.98122	t
623	Q33. What does pass do?	Skip iteration	Exit loop	Do nothing	Raise error	C	medium	Python	2026-01-25 14:12:01.98122	t
624	Q34. Which function sorts list?	sort()	sorted()	both A & B	order()	C	medium	Python	2026-01-25 14:12:01.98122	t
625	Q35. What is __name__ == \\"__main__\\"?	Loop	Entry check	Decorator	Import rule	B	medium	Python	2026-01-25 14:12:01.98122	t
626	Q36. What is GIL?	Garbage collector	Global Interpreter Lock	Global Index List	None	B	hard	Python	2026-01-25 14:12:01.98122	t
627	Q37. What is MRO?	Memory order	Method Resolution Order	Module Run Order	None	B	hard	Python	2026-01-25 14:12:01.98122	t
628	Q38. What is decorator?	Design pattern	Function wrapper	Class	Module	B	hard	Python	2026-01-25 14:12:01.98122	t
629	Q39. What is deep copy?	Reference copy	Value copy	Shallow copy	None	B	hard	Python	2026-01-25 14:12:01.98122	t
630	Q40. What is monkey patching?	Runtime modification	Debugging	Testing	Compilation	A	hard	Python	2026-01-25 14:12:01.98122	t
631	Q41. Which supports multiple inheritance?	Java	C	Python	HTML	C	hard	Python	2026-01-25 14:12:01.98122	t
632	Q42. Which module supports threading?	process	threading	async	thread	B	hard	Python	2026-01-25 14:12:01.98122	t
633	Q43. What is async/await?	Multithreading	Asynchronous programming	Loop	Generator	B	hard	Python	2026-01-25 14:12:01.98122	t
634	Q44. Which is thread-safe?	List	Set	Dict	Queue	D	hard	Python	2026-01-25 14:12:01.98122	t
635	Q45. What is pickle used for?	Encryption	Serialization	Compression	Hashing	B	hard	Python	2026-01-25 14:12:01.98122	t
636	Q46. What is context manager?	Loop	Resource handler	Decorator	Exception	B	hard	Python	2026-01-25 14:12:01.98122	t
637	Q47. Which keyword creates iterator?	iter	next	__iter__	yield	D	hard	Python	2026-01-25 14:12:01.98122	t
638	Q48. What is __slots__?	Memory optimization	Loop control	Decorator	Compiler flag	A	hard	Python	2026-01-25 14:12:01.98122	t
639	Q49. Which improves performance?	Recursion	Memoization	Iteration	None	B	hard	Python	2026-01-25 14:12:01.98122	t
640	Q50. What is garbage collection?	Manual memory free	Automatic memory management	Memory leak	None	B	hard	Python	2026-01-25 14:12:01.98122	t
641	Q1. Which keyword is used to define a function in Python?	func	def	function	define	B	easy	Python	2026-01-25 14:24:58.923427	t
642	Q2. What is the output of type([])?	list	<class list>	<class 'list'>	[]	C	easy	Python	2026-01-25 14:24:58.923427	t
643	Q3. Which data type is immutable?	List	Set	Dict	Tuple	D	easy	Python	2026-01-25 14:24:58.923427	t
644	Q4. What does __init__() do?	Delete object	Initialize object	Stop execution	Create module	B	easy	Python	2026-01-25 14:24:58.923427	t
645	Q5. Which keyword is used for generators?	return	yield	gen	lambda	B	easy	Python	2026-01-25 14:24:58.923427	t
646	Q6. What is the output of bool(0)?	True	False	0	Error	B	easy	Python	2026-01-25 14:24:58.923427	t
647	Q7. Which operator is used for exponentiation?	*	^	**	//	C	easy	Python	2026-01-25 14:24:58.923427	t
648	Q8. Which function returns length?	count()	size()	len()	length()	C	easy	Python	2026-01-25 14:24:58.923427	t
649	Q9. What is PEP8?	Compiler	Interpreter	Style guide	Library	C	easy	Python	2026-01-25 14:24:58.923427	t
650	Q10. Which module handles regex?	regex	re	match	pyre	B	easy	Python	2026-01-25 14:24:58.923427	t
651	Q11. Which is a valid variable name?	1var	_var	var-1	var one	B	easy	Python	2026-01-25 14:24:58.923427	t
652	Q12. Which keyword exits a loop?	stop	exit	break	end	C	easy	Python	2026-01-25 14:24:58.923427	t
653	Q13. What does input() return?	int	float	string	boolean	C	easy	Python	2026-01-25 14:24:58.923427	t
654	Q14. Which symbol is used for comments?	//	#	/*	--	B	easy	Python	2026-01-25 14:24:58.923427	t
655	Q15. What is the output of print(2+3*2)?	10	7	12	Error	B	easy	Python	2026-01-25 14:24:58.923427	t
656	Q16. What is list comprehension?	Loop	Compact list creation	Sorting method	Function	B	medium	Python	2026-01-25 14:24:58.923427	t
657	Q17. What is slicing?	Sorting list	Extracting part of sequence	Looping	Indexing only	B	medium	Python	2026-01-25 14:24:58.923427	t
658	Q18. Which is mutable?	tuple	string	list	int	C	medium	Python	2026-01-25 14:24:58.923427	t
659	Q19. What does global keyword do?	Creates variable	Deletes variable	Access global variable	Locks variable	C	medium	Python	2026-01-25 14:24:58.923427	t
660	Q20. What is lambda?	Loop	Anonymous function	Class	Decorator	B	medium	Python	2026-01-25 14:24:58.923427	t
661	Q21. Which statement handles exceptions?	try-except	catch	throw	error	A	medium	Python	2026-01-25 14:24:58.923427	t
662	Q22. What is shallow copy?	Copy values	Copy reference	Deep copy	No copy	B	medium	Python	2026-01-25 14:24:58.923427	t
663	Q23. What does *args represent?	Dictionary	Multiple arguments	Single argument	Keyword only	B	medium	Python	2026-01-25 14:24:58.923427	t
664	Q24. What does **kwargs represent?	Tuple	List	Dictionary	Set	C	medium	Python	2026-01-25 14:24:58.923427	t
665	Q25. Which library is used for arrays?	pandas	numpy	math	arraylib	B	medium	Python	2026-01-25 14:24:58.923427	t
666	Q26. Which keyword creates class?	struct	define	class	object	C	medium	Python	2026-01-25 14:24:58.923427	t
667	Q27. What is None?	0	False	Null value	Empty string	C	medium	Python	2026-01-25 14:24:58.923427	t
668	Q28. Which converts string to int?	str()	int()	float()	eval()	B	medium	Python	2026-01-25 14:24:58.923427	t
669	Q29. What is default file mode?	read	write	append	binary	A	medium	Python	2026-01-25 14:24:58.923427	t
670	Q30. Which loop is best when iterations unknown?	for	while	do-while	foreach	B	medium	Python	2026-01-25 14:24:58.923427	t
671	Q31. Which collection has unique values?	list	tuple	set	dict	C	medium	Python	2026-01-25 14:24:58.923427	t
672	Q32. What is dict key property?	Duplicate allowed	Immutable	Mutable	Ordered only	B	medium	Python	2026-01-25 14:24:58.923427	t
673	Q33. What does pass do?	Skip iteration	Exit loop	Do nothing	Raise error	C	medium	Python	2026-01-25 14:24:58.923427	t
674	Q34. Which function sorts list?	sort()	sorted()	both A & B	order()	C	medium	Python	2026-01-25 14:24:58.923427	t
675	Q35. What is __name__ == \\"__main__\\"?	Loop	Entry check	Decorator	Import rule	B	medium	Python	2026-01-25 14:24:58.923427	t
676	Q36. What is GIL?	Garbage collector	Global Interpreter Lock	Global Index List	None	B	hard	Python	2026-01-25 14:24:58.923427	t
677	Q37. What is MRO?	Memory order	Method Resolution Order	Module Run Order	None	B	hard	Python	2026-01-25 14:24:58.923427	t
678	Q38. What is decorator?	Design pattern	Function wrapper	Class	Module	B	hard	Python	2026-01-25 14:24:58.923427	t
679	Q39. What is deep copy?	Reference copy	Value copy	Shallow copy	None	B	hard	Python	2026-01-25 14:24:58.923427	t
680	Q40. What is monkey patching?	Runtime modification	Debugging	Testing	Compilation	A	hard	Python	2026-01-25 14:24:58.923427	t
681	Q41. Which supports multiple inheritance?	Java	C	Python	HTML	C	hard	Python	2026-01-25 14:24:58.923427	t
682	Q42. Which module supports threading?	process	threading	async	thread	B	hard	Python	2026-01-25 14:24:58.923427	t
683	Q43. What is async/await?	Multithreading	Asynchronous programming	Loop	Generator	B	hard	Python	2026-01-25 14:24:58.923427	t
684	Q44. Which is thread-safe?	List	Set	Dict	Queue	D	hard	Python	2026-01-25 14:24:58.923427	t
685	Q45. What is pickle used for?	Encryption	Serialization	Compression	Hashing	B	hard	Python	2026-01-25 14:24:58.923427	t
686	Q46. What is context manager?	Loop	Resource handler	Decorator	Exception	B	hard	Python	2026-01-25 14:24:58.923427	t
687	Q47. Which keyword creates iterator?	iter	next	__iter__	yield	D	hard	Python	2026-01-25 14:24:58.923427	t
688	Q48. What is __slots__?	Memory optimization	Loop control	Decorator	Compiler flag	A	hard	Python	2026-01-25 14:24:58.923427	t
689	Q49. Which improves performance?	Recursion	Memoization	Iteration	None	B	hard	Python	2026-01-25 14:24:58.923427	t
690	Q50. What is garbage collection?	Manual memory free	Automatic memory management	Memory leak	None	B	hard	Python	2026-01-25 14:24:58.923427	t
691	Q1. Which data structure follows FIFO?	Stack	Queue	Tree	Graph	B	easy	DSA	2026-01-25 14:24:58.959526	t
692	Q2. Which data structure follows LIFO?	Queue	Stack	Array	Tree	B	easy	DSA	2026-01-25 14:24:58.959526	t
693	Q3. Binary search works on?	Any array	Sorted array	Linked list	Tree	B	easy	DSA	2026-01-25 14:24:58.959526	t
694	Q4. Time complexity of linear search?	O(log n)	O(n)	O(1)	O(n log n)	B	easy	DSA	2026-01-25 14:24:58.959526	t
695	Q5. Which DS uses nodes and pointers?	Array	Stack	Linked List	Queue	C	easy	DSA	2026-01-25 14:24:58.959526	t
696	Q6. Which DS is used for recursion?	Queue	Stack	Array	Tree	B	easy	DSA	2026-01-25 14:24:58.959526	t
697	Q7. Which DS allows duplicate values?	Set	Array	Map	None	B	easy	DSA	2026-01-25 14:24:58.959526	t
698	Q8. Which traversal is DFS?	Queue based	Stack based	Level order	None	B	easy	DSA	2026-01-25 14:24:58.959526	t
699	Q9. Which sorting is comparison based?	Radix	Counting	Quick sort	Bucket	C	easy	DSA	2026-01-25 14:24:58.959526	t
700	Q10. Which data structure is linear?	Tree	Graph	Array	Heap	C	easy	DSA	2026-01-25 14:24:58.959526	t
701	Q11. Which DS stores key-value pairs?	List	Stack	Hash table	Queue	C	easy	DSA	2026-01-25 14:24:58.959526	t
702	Q12. Which traversal uses queue?	DFS	BFS	Inorder	Preorder	B	easy	DSA	2026-01-25 14:24:58.959526	t
703	Q13. Which DS supports dynamic size?	Array	Linked List	Matrix	Tuple	B	easy	DSA	2026-01-25 14:24:58.959526	t
704	Q14. Which operation removes top element?	push	insert	pop	enqueue	C	easy	DSA	2026-01-25 14:24:58.959526	t
705	Q15. Which DS is best for undo operation?	Queue	Stack	Tree	Array	B	easy	DSA	2026-01-25 14:24:58.959526	t
706	Q16. Worst case time of quick sort?	O(n log n)	O(n)	O(n²)	O(log n)	C	medium	DSA	2026-01-25 14:24:58.959526	t
707	Q17. Average case of binary search?	O(n)	O(log n)	O(1)	O(n log n)	B	medium	DSA	2026-01-25 14:24:58.959526	t
708	Q18. Which DS is used in BFS?	Stack	Queue	Set	Array	B	medium	DSA	2026-01-25 14:24:58.959526	t
709	Q19. Which sorting algorithm is stable?	Quick	Heap	Merge	Selection	C	medium	DSA	2026-01-25 14:24:58.959526	t
710	Q20. Which DS is best for priority scheduling?	Stack	Queue	Heap	Array	C	medium	DSA	2026-01-25 14:24:58.959526	t
711	Q21. Height of balanced binary tree?	O(n)	O(log n)	O(1)	O(n²)	B	medium	DSA	2026-01-25 14:24:58.959526	t
712	Q22. Which traversal gives sorted order in BST?	Preorder	Postorder	Inorder	Level order	C	medium	DSA	2026-01-25 14:24:58.959526	t
713	Q23. Which collision resolution uses linked list?	Linear probing	Chaining	Quadratic probing	Double hashing	B	medium	DSA	2026-01-25 14:24:58.959526	t
714	Q24. Which DS is non-linear?	Array	Stack	Graph	Queue	C	medium	DSA	2026-01-25 14:24:58.959526	t
715	Q25. Which algorithm uses divide & conquer?	Bubble sort	Insertion sort	Merge sort	Selection sort	C	medium	DSA	2026-01-25 14:24:58.959526	t
716	Q26. Which DS is used in expression evaluation?	Queue	Stack	Tree	Graph	B	medium	DSA	2026-01-25 14:24:58.959526	t
717	Q27. Which traversal uses recursion naturally?	BFS	DFS	Level order	Heap	B	medium	DSA	2026-01-25 14:24:58.959526	t
718	Q28. Which DS is best for LRU cache?	Stack	Queue	Hash + DLL	Tree	C	medium	DSA	2026-01-25 14:24:58.959526	t
719	Q29. Which algorithm is greedy?	Merge sort	Quick sort	Dijkstra	DFS	C	medium	DSA	2026-01-25 14:24:58.959526	t
720	Q30. Which DS allows fast search?	Array	Linked List	Hash table	Stack	C	medium	DSA	2026-01-25 14:24:58.959526	t
721	Q31. Which sorting algorithm has best worst case?	Quick	Merge	Bubble	Selection	B	medium	DSA	2026-01-25 14:24:58.959526	t
722	Q32. Which DS is used in compiler parsing?	Queue	Stack	Graph	Heap	B	medium	DSA	2026-01-25 14:24:58.959526	t
723	Q33. Which tree is height balanced?	BST	AVL	Heap	Trie	B	medium	DSA	2026-01-25 14:24:58.959526	t
724	Q34. Which DS supports FIFO + priority?	Stack	Queue	Priority Queue	Deque	C	medium	DSA	2026-01-25 14:24:58.959526	t
725	Q35. Which graph traversal finds shortest path (unweighted)?	DFS	BFS	Dijkstra	Prim	B	medium	DSA	2026-01-25 14:24:58.959526	t
726	Q36. AVL tree balance factor values?	0,1	-1,0,1	1,2	Any	B	hard	DSA	2026-01-25 14:24:58.959526	t
727	Q37. Time complexity of heap sort?	O(n)	O(n log n)	O(log n)	O(n²)	B	hard	DSA	2026-01-25 14:24:58.959526	t
728	Q38. Red-black tree height complexity?	O(n)	O(log n)	O(1)	O(n²)	B	hard	DSA	2026-01-25 14:24:58.959526	t
729	Q39. Which algorithm finds MST?	Dijkstra	Kruskal	DFS	Binary search	B	hard	DSA	2026-01-25 14:24:58.959526	t
730	Q40. Which DS is used in topological sorting?	Queue	Stack	Graph	Tree	C	hard	DSA	2026-01-25 14:24:58.959526	t
731	Q41. Which algorithm detects cycle in graph?	DFS	BFS	Binary search	Merge sort	A	hard	DSA	2026-01-25 14:24:58.959526	t
732	Q42. Which DS is best for adjacency list?	Matrix	Array	Linked List	Stack	C	hard	DSA	2026-01-25 14:24:58.959526	t
733	Q43. Which algorithm uses backtracking?	Binary search	N-Queens	Merge sort	Heap sort	B	hard	DSA	2026-01-25 14:24:58.959526	t
734	Q44. Which DS is used in union-find?	Stack	Queue	Disjoint set	Graph	C	hard	DSA	2026-01-25 14:24:58.959526	t
735	Q45. Which traversal is used in heap?	Inorder	Preorder	Level order	Postorder	C	hard	DSA	2026-01-25 14:24:58.959526	t
736	Q46. Which DS supports amortized O(1) insert?	ArrayList	Linked List	Stack	Queue	A	hard	DSA	2026-01-25 14:24:58.959526	t
737	Q47. Which algorithm solves shortest path with negative weights?	Dijkstra	Bellman-Ford	Prim	Kruskal	B	hard	DSA	2026-01-25 14:24:58.959526	t
738	Q48. Which DS is used in tries?	Array	Linked nodes	Stack	Heap	B	hard	DSA	2026-01-25 14:24:58.959526	t
739	Q49. Which problem uses sliding window?	Binary search	Max subarray	Sorting	Traversal	B	hard	DSA	2026-01-25 14:24:58.959526	t
740	Q50. Which DS is best for interval scheduling?	Queue	Heap	Stack	Array	B	hard	DSA	2026-01-25 14:24:58.959526	t
741	Q1. What does SQL stand for?	Structured Query Language	Simple Query Language	System Query Language	Sequential Query Language	A	easy	SQL	2026-01-25 14:24:58.976178	t
742	Q2. Which command retrieves data?	GET	FETCH	SELECT	READ	C	easy	SQL	2026-01-25 14:24:58.976178	t
743	Q3. Which command removes a table?	DELETE	DROP	REMOVE	TRUNCATE	B	easy	SQL	2026-01-25 14:24:58.976178	t
744	Q4. Which clause filters rows?	WHERE	GROUP BY	ORDER BY	HAVING	A	easy	SQL	2026-01-25 14:24:58.976178	t
745	Q5. Which SQL keyword sorts result?	SORT	ORDER BY	GROUP BY	FILTER	B	easy	SQL	2026-01-25 14:24:58.976178	t
746	Q6. Which function counts rows?	SUM()	TOTAL()	COUNT()	NUM()	C	easy	SQL	2026-01-25 14:24:58.976178	t
747	Q7. Which operator checks equality?	=	==	!=	<>	A	easy	SQL	2026-01-25 14:24:58.976178	t
748	Q8. Which constraint ensures uniqueness?	PRIMARY KEY	FOREIGN KEY	CHECK	DEFAULT	A	easy	SQL	2026-01-25 14:24:58.976178	t
749	Q9. Which command adds data?	INSERT	ADD	PUT	UPDATE	A	easy	SQL	2026-01-25 14:24:58.976178	t
750	Q10. Which clause groups rows?	WHERE	GROUP BY	ORDER BY	JOIN	B	easy	SQL	2026-01-25 14:24:58.976178	t
751	Q11. Which SQL keyword updates rows?	MODIFY	CHANGE	UPDATE	SET	C	easy	SQL	2026-01-25 14:24:58.976178	t
752	Q12. Which symbol represents wildcard?	*	%	#	_	B	easy	SQL	2026-01-25 14:24:58.976178	t
753	Q13. Which command deletes rows?	DROP	TRUNCATE	DELETE	REMOVE	C	easy	SQL	2026-01-25 14:24:58.976178	t
754	Q14. Which keyword limits result rows?	LIMIT	TOP	ROWNUM	FETCH	A	easy	SQL	2026-01-25 14:24:58.976178	t
755	Q15. Which DB uses tables?	NoSQL	File system	Relational DB	Graph DB	C	easy	SQL	2026-01-25 14:24:58.976178	t
756	Q16. Difference between DELETE and TRUNCATE?	Speed	Rollback support	Logging	All	D	medium	SQL	2026-01-25 14:24:58.976178	t
757	Q17. Which join returns matching rows?	LEFT	RIGHT	INNER	FULL	C	medium	SQL	2026-01-25 14:24:58.976178	t
758	Q18. Which join returns all left rows?	LEFT JOIN	RIGHT JOIN	INNER JOIN	CROSS JOIN	A	medium	SQL	2026-01-25 14:24:58.976178	t
759	Q19. Which constraint enforces relation?	PRIMARY KEY	FOREIGN KEY	UNIQUE	NOT NULL	B	medium	SQL	2026-01-25 14:24:58.976178	t
760	Q20. What is normalization?	Reduce redundancy	Increase speed	Duplicate data	Denormalize tables	A	medium	SQL	2026-01-25 14:24:58.976178	t
761	Q21. Which normal form removes transitive dependency?	1NF	2NF	3NF	BCNF	C	medium	SQL	2026-01-25 14:24:58.976178	t
762	Q22. Which clause filters groups?	WHERE	HAVING	GROUP BY	ORDER BY	B	medium	SQL	2026-01-25 14:24:58.976178	t
763	Q23. Which index improves read speed?	Clustered	Non-clustered	Both	None	C	medium	SQL	2026-01-25 14:24:58.976178	t
764	Q24. Which SQL statement creates view?	MAKE VIEW	CREATE VIEW	ADD VIEW	NEW VIEW	B	medium	SQL	2026-01-25 14:24:58.976178	t
765	Q25. What is ACID?	Transaction properties	Index type	Join method	Constraint	A	medium	SQL	2026-01-25 14:24:58.976178	t
766	Q26. Which isolation level prevents dirty reads?	READ UNCOMMITTED	READ COMMITTED	REPEATABLE READ	SERIALIZABLE	B	medium	SQL	2026-01-25 14:24:58.976178	t
767	Q27. Which function replaces NULL?	ISNULL()	COALESCE()	NVL()	All	D	medium	SQL	2026-01-25 14:24:58.976178	t
768	Q28. Which command changes table structure?	ALTER	MODIFY	CHANGE	UPDATE	A	medium	SQL	2026-01-25 14:24:58.976178	t
769	Q29. What is a view?	Virtual table	Physical table	Index	Trigger	A	medium	SQL	2026-01-25 14:24:58.976178	t
770	Q30. Which SQL supports transactions?	DDL	DML	DCL	TCL	D	medium	SQL	2026-01-25 14:24:58.976178	t
771	Q31. Which keyword prevents duplicates?	UNIQUE	DISTINCT	PRIMARY	FILTER	B	medium	SQL	2026-01-25 14:24:58.976178	t
772	Q32. Which join produces Cartesian product?	INNER	LEFT	RIGHT	CROSS	D	medium	SQL	2026-01-25 14:24:58.976178	t
773	Q33. Which command grants permission?	ALLOW	PERMIT	GRANT	ACCESS	C	medium	SQL	2026-01-25 14:24:58.976178	t
774	Q34. Which keyword removes permission?	DENY	REVOKE	REMOVE	DROP	B	medium	SQL	2026-01-25 14:24:58.976178	t
775	Q35. Which clause sorts groups?	WHERE	HAVING	GROUP BY	ORDER BY	D	medium	SQL	2026-01-25 14:24:58.976178	t
776	Q36. What is deadlock?	Infinite loop	Transaction waiting cycle	Crash	Timeout	B	hard	SQL	2026-01-25 14:24:58.976178	t
777	Q37. Which index stores actual data order?	Non-clustered	Hash	Clustered	Bitmap	C	hard	SQL	2026-01-25 14:24:58.976178	t
778	Q38. Which join is fastest generally?	LEFT	RIGHT	INNER	FULL	C	hard	SQL	2026-01-25 14:24:58.976178	t
779	Q39. What is sharding?	Vertical split	Horizontal partition	Indexing	Replication	B	hard	SQL	2026-01-25 14:24:58.976178	t
780	Q40. Which prevents phantom reads?	READ COMMITTED	REPEATABLE READ	SERIALIZABLE	NONE	C	hard	SQL	2026-01-25 14:24:58.976178	t
781	Q41. Which improves write performance?	Indexing	Denormalization	Normalization	View	B	hard	SQL	2026-01-25 14:24:58.976178	t
782	Q42. What is materialized view?	Cached view	Temporary table	Index	Trigger	A	hard	SQL	2026-01-25 14:24:58.976178	t
783	Q43. Which key uniquely identifies row?	Candidate key	Foreign key	Composite key	Super key	A	hard	SQL	2026-01-25 14:24:58.976178	t
784	Q44. Which command commits transaction?	SAVE	COMMIT	END	APPLY	B	hard	SQL	2026-01-25 14:24:58.976178	t
785	Q45. Which command rolls back changes?	RESET	UNDO	ROLLBACK	REVERT	C	hard	SQL	2026-01-25 14:24:58.976178	t
786	Q46. Which function ranks rows?	COUNT()	ROWNUM()	RANK()	INDEX()	C	hard	SQL	2026-01-25 14:24:58.976178	t
787	Q47. What is window function?	Aggregate per row	Group function	Join function	Trigger	A	hard	SQL	2026-01-25 14:24:58.976178	t
788	Q48. Which index is good for low-cardinality?	B-tree	Hash	Bitmap	Clustered	C	hard	SQL	2026-01-25 14:24:58.976178	t
789	Q49. Which improves query plan reuse?	Stored procedure	View	Index	Trigger	A	hard	SQL	2026-01-25 14:24:58.976178	t
790	Q50. What is replication?	Data backup	Data copy across servers	Indexing	Partitioning	B	hard	SQL	2026-01-25 14:24:58.976178	t
791	Q1. What is an operating system?	Hardware	Software	Firmware	Compiler	B	easy	OS	2026-01-25 14:24:58.992663	t
792	Q2. Which OS manages hardware resources?	Application	Compiler	Operating System	BIOS	C	easy	OS	2026-01-25 14:24:58.992663	t
793	Q3. What is a process?	Program in execution	Program file	Thread	CPU	A	easy	OS	2026-01-25 14:24:58.992663	t
794	Q4. What is a thread?	Lightweight process	Heavy process	Program file	CPU core	A	easy	OS	2026-01-25 14:24:58.992663	t
795	Q5. Which component schedules processes?	Memory manager	File system	CPU scheduler	Loader	C	easy	OS	2026-01-25 14:24:58.992663	t
796	Q6. Which scheduling is non-preemptive?	Round Robin	FCFS	Priority	SJF preemptive	B	easy	OS	2026-01-25 14:24:58.992663	t
797	Q7. Which OS is open source?	Windows	Linux	macOS	DOS	B	easy	OS	2026-01-25 14:24:58.992663	t
798	Q8. What is kernel?	User program	Hardware	Core of OS	Application	C	easy	OS	2026-01-25 14:24:58.992663	t
799	Q9. Which memory is volatile?	ROM	SSD	RAM	HDD	C	easy	OS	2026-01-25 14:24:58.992663	t
800	Q10. What is context switch?	Process termination	Switch CPU between processes	Memory allocation	I/O operation	B	easy	OS	2026-01-25 14:24:58.992663	t
801	Q11. Which system call creates process?	fork()	exec()	wait()	exit()	A	easy	OS	2026-01-25 14:24:58.992663	t
802	Q12. Which OS supports multitasking?	Batch OS	Single-user OS	Modern OS	None	C	easy	OS	2026-01-25 14:24:58.992663	t
803	Q13. What is deadlock?	Infinite loop	Processes waiting forever	Starvation	Crash	B	easy	OS	2026-01-25 14:24:58.992663	t
804	Q14. Which is NOT OS?	Linux	Windows	Oracle	macOS	C	easy	OS	2026-01-25 14:24:58.992663	t
805	Q15. Which device is I/O device?	CPU	RAM	Keyboard	Cache	C	easy	OS	2026-01-25 14:24:58.992663	t
806	Q16. Which scheduling gives minimum avg waiting time?	FCFS	SJF	Round Robin	Priority	B	medium	OS	2026-01-25 14:24:58.992663	t
807	Q17. Which algorithm is preemptive?	FCFS	SJF non-preemptive	Round Robin	FIFO	C	medium	OS	2026-01-25 14:24:58.992663	t
808	Q18. What is starvation?	Deadlock	Indefinite waiting	Crash	Overflow	B	medium	OS	2026-01-25 14:24:58.992663	t
809	Q19. Which prevents starvation?	Aging	Deadlock	Paging	Segmentation	A	medium	OS	2026-01-25 14:24:58.992663	t
810	Q20. What is virtual memory?	Cache	Secondary memory	Logical memory using disk	RAM	C	medium	OS	2026-01-25 14:24:58.992663	t
811	Q21. Which memory management uses pages?	Segmentation	Paging	Swapping	Fragmentation	B	medium	OS	2026-01-25 14:24:58.992663	t
812	Q22. Which fragmentation is external?	Paging	Segmentation	Cache	Virtual memory	B	medium	OS	2026-01-25 14:24:58.992663	t
813	Q23. Which is internal fragmentation?	Paging	Segmentation	Disk	Swap	A	medium	OS	2026-01-25 14:24:58.992663	t
814	Q24. Which page replacement is optimal?	FIFO	LRU	Optimal	Clock	C	medium	OS	2026-01-25 14:24:58.992663	t
815	Q25. Which algorithm may cause Belady’s anomaly?	FIFO	LRU	Optimal	Clock	A	medium	OS	2026-01-25 14:24:58.992663	t
816	Q26. What is thrashing?	High CPU usage	Excessive paging	Deadlock	Crash	B	medium	OS	2026-01-25 14:24:58.992663	t
817	Q27. Which system call replaces process image?	fork()	exec()	wait()	exit()	B	medium	OS	2026-01-25 14:24:58.992663	t
818	Q28. What is semaphore?	Variable for sync	Process	Thread	Memory	A	medium	OS	2026-01-25 14:24:58.992663	t
819	Q29. Which semaphore type allows multiple access?	Binary	Counting	Mutex	Spinlock	B	medium	OS	2026-01-25 14:24:58.992663	t
820	Q30. Which prevents race condition?	Deadlock	Critical section	Thrashing	Paging	B	medium	OS	2026-01-25 14:24:58.992663	t
821	Q31. What is critical section?	Memory area	Code accessing shared data	Process state	Thread type	B	medium	OS	2026-01-25 14:24:58.992663	t
822	Q32. Which IPC uses message passing?	Shared memory	Semaphore	Message queue	Mutex	C	medium	OS	2026-01-25 14:24:58.992663	t
823	Q33. Which OS structure has layers?	Monolithic	Microkernel	Layered	Hybrid	C	medium	OS	2026-01-25 14:24:58.992663	t
824	Q34. Which OS uses minimal kernel?	Monolithic	Microkernel	Batch	Time-sharing	B	medium	OS	2026-01-25 14:24:58.992663	t
825	Q35. Which scheduling uses time quantum?	FCFS	Priority	Round Robin	SJF	C	medium	OS	2026-01-25 14:24:58.992663	t
826	Q36. Necessary condition for deadlock?	Mutual exclusion	Hold and wait	No preemption	All of these	D	hard	OS	2026-01-25 14:24:58.992663	t
827	Q37. Which avoids deadlock?	Banker’s algorithm	FIFO	Round Robin	Paging	A	hard	OS	2026-01-25 14:24:58.992663	t
828	Q38. Which algorithm detects deadlock?	Banker’s	Wait-die	Wound-wait	Resource allocation graph	D	hard	OS	2026-01-25 14:24:58.992663	t
829	Q39. Which is safe state?	Deadlock free	Deadlock	Starvation	Thrashing	A	hard	OS	2026-01-25 14:24:58.992663	t
830	Q40. What is copy-on-write?	Shared memory optimization	Paging	Segmentation	Swapping	A	hard	OS	2026-01-25 14:24:58.992663	t
831	Q41. Which scheduling is used in real-time OS?	FCFS	Round Robin	Priority	Lottery	C	hard	OS	2026-01-25 14:24:58.992663	t
832	Q42. Which prevents priority inversion?	Aging	Priority inheritance	Paging	Mutex	B	hard	OS	2026-01-25 14:24:58.992663	t
833	Q43. Which file allocation uses linked list?	Contiguous	Indexed	Linked	Tree	C	hard	OS	2026-01-25 14:24:58.992663	t
834	Q44. Which allocation avoids external fragmentation?	Contiguous	Linked	Indexed	Paging	D	hard	OS	2026-01-25 14:24:58.992663	t
835	Q45. Which disk scheduling minimizes seek time?	FCFS	SSTF	SCAN	C-SCAN	B	hard	OS	2026-01-25 14:24:58.992663	t
836	Q46. Which disk algorithm moves both directions?	SCAN	C-SCAN	LOOK	FCFS	A	hard	OS	2026-01-25 14:24:58.992663	t
837	Q47. What is inode?	File name	File metadata	Disk block	Process	B	hard	OS	2026-01-25 14:24:58.992663	t
838	Q48. Which OS supports SMP?	Single-core OS	Distributed OS	Multiprocessor OS	Batch OS	C	hard	OS	2026-01-25 14:24:58.992663	t
839	Q49. Which scheduling minimizes response time?	FCFS	SJF	Round Robin	Priority	B	hard	OS	2026-01-25 14:24:58.992663	t
840	Q50. Which concept allows multiple threads in process?	Multitasking	Multithreading	Multiprogramming	Multiprocessing	B	hard	OS	2026-01-25 14:24:58.992663	t
841	Q1. What does LAN stand for?	Large Area Network	Local Area Network	Logical Area Network	Long Area Network	B	easy	Networks	2026-01-25 14:24:59.009478	t
842	Q2. Which device forwards packets?	Hub	Switch	Router	Repeater	C	easy	Networks	2026-01-25 14:24:59.009478	t
843	Q3. Which layer is responsible for routing?	Data Link	Network	Transport	Session	B	easy	Networks	2026-01-25 14:24:59.009478	t
844	Q4. What is IP?	Internet Protocol	Internal Process	Interface Program	Internet Packet	A	easy	Networks	2026-01-25 14:24:59.009478	t
845	Q5. Which protocol is connection-oriented?	UDP	IP	TCP	HTTP	C	easy	Networks	2026-01-25 14:24:59.009478	t
846	Q6. Which protocol is faster?	TCP	UDP	HTTP	FTP	B	easy	Networks	2026-01-25 14:24:59.009478	t
847	Q7. What is bandwidth?	Speed of CPU	Data transfer rate	Delay	Packet size	B	easy	Networks	2026-01-25 14:24:59.009478	t
848	Q8. Which device works at Layer 2?	Router	Switch	Gateway	Firewall	B	easy	Networks	2026-01-25 14:24:59.009478	t
849	Q9. Which topology uses single cable?	Star	Ring	Bus	Mesh	C	easy	Networks	2026-01-25 14:24:59.009478	t
850	Q10. Which address is physical?	IP	MAC	Port	URL	B	easy	Networks	2026-01-25 14:24:59.009478	t
851	Q11. Which protocol resolves IP to MAC?	ARP	RARP	DNS	ICMP	A	easy	Networks	2026-01-25 14:24:59.009478	t
852	Q12. Which network is largest?	LAN	MAN	WAN	PAN	C	easy	Networks	2026-01-25 14:24:59.009478	t
853	Q13. Which layer provides encryption?	Transport	Session	Presentation	Network	C	easy	Networks	2026-01-25 14:24:59.009478	t
854	Q14. Which protocol checks errors?	HTTP	FTP	TCP	SMTP	C	easy	Networks	2026-01-25 14:24:59.009478	t
855	Q15. Which device amplifies signal?	Router	Switch	Repeater	Bridge	C	easy	Networks	2026-01-25 14:24:59.009478	t
856	Q16. What is OSI model layers count?	5	6	7	8	C	medium	Networks	2026-01-25 14:24:59.009478	t
857	Q17. Which layer handles segmentation?	Network	Transport	Session	Data Link	B	medium	Networks	2026-01-25 14:24:59.009478	t
858	Q18. Which protocol sends email?	HTTP	FTP	SMTP	SNMP	C	medium	Networks	2026-01-25 14:24:59.009478	t
859	Q19. Which protocol receives email?	SMTP	POP3	ARP	FTP	B	medium	Networks	2026-01-25 14:24:59.009478	t
860	Q20. What is DNS?	Protocol	Server	Domain name resolver	Firewall	C	medium	Networks	2026-01-25 14:24:59.009478	t
861	Q21. What is ping?	File transfer	Packet loss	Connectivity test	Routing	C	medium	Networks	2026-01-25 14:24:59.009478	t
862	Q22. Which port does HTTP use?	21	23	80	443	C	medium	Networks	2026-01-25 14:24:59.009478	t
863	Q23. Which port does HTTPS use?	80	21	443	25	C	medium	Networks	2026-01-25 14:24:59.009478	t
864	Q24. What is latency?	Data size	Delay	Bandwidth	Jitter	B	medium	Networks	2026-01-25 14:24:59.009478	t
865	Q25. Which protocol is stateless?	TCP	FTP	HTTP	SMTP	C	medium	Networks	2026-01-25 14:24:59.009478	t
866	Q26. Which device breaks collision domain?	Hub	Switch	Repeater	Cable	B	medium	Networks	2026-01-25 14:24:59.009478	t
867	Q27. What is subnetting?	Network merging	Network division	Routing	Switching	B	medium	Networks	2026-01-25 14:24:59.009478	t
868	Q28. What is default subnet mask for Class C?	255.0.0.0	255.255.0.0	255.255.255.0	255.255.255.255	C	medium	Networks	2026-01-25 14:24:59.009478	t
869	Q29. Which address is loopback?	0.0.0.0	127.0.0.1	192.168.1.1	255.255.255.0	B	medium	Networks	2026-01-25 14:24:59.009478	t
870	Q30. What is NAT?	Network Access Table	Network Address Translation	Node Access Type	New Address Tech	B	medium	Networks	2026-01-25 14:24:59.009478	t
871	Q31. Which protocol reports errors?	TCP	UDP	ICMP	ARP	C	medium	Networks	2026-01-25 14:24:59.009478	t
872	Q32. Which routing algorithm uses distance?	Link state	Distance vector	Flooding	Static	B	medium	Networks	2026-01-25 14:24:59.009478	t
873	Q33. Which protocol is used for secure shell?	FTP	HTTP	SSH	TELNET	C	medium	Networks	2026-01-25 14:24:59.009478	t
874	Q34. Which protocol transfers files securely?	FTP	SFTP	TFTP	SMTP	B	medium	Networks	2026-01-25 14:24:59.009478	t
875	Q35. Which device connects different networks?	Switch	Hub	Router	Bridge	C	medium	Networks	2026-01-25 14:24:59.009478	t
876	Q36. What is three-way handshake?	TCP connection setup	UDP transfer	HTTP request	ARP process	A	hard	Networks	2026-01-25 14:24:59.009478	t
877	Q37. Which flag terminates TCP?	SYN	ACK	FIN	RST	C	hard	Networks	2026-01-25 14:24:59.009478	t
878	Q38. What is congestion control?	Packet loss handling	Traffic management	Routing	Encryption	B	hard	Networks	2026-01-25 14:24:59.009478	t
879	Q39. Which algorithm avoids congestion?	Slow start	AIMD	Both	None	C	hard	Networks	2026-01-25 14:24:59.009478	t
880	Q40. What is socket?	IP only	Port only	IP + Port	MAC	C	hard	Networks	2026-01-25 14:24:59.009478	t
881	Q41. What is CIDR?	Classless routing	Class based routing	Protocol	Firewall	A	hard	Networks	2026-01-25 14:24:59.009478	t
882	Q42. Which protocol uses sliding window?	UDP	ICMP	TCP	ARP	C	hard	Networks	2026-01-25 14:24:59.009478	t
883	Q43. Which attack floods traffic?	Phishing	Spoofing	DDoS	Sniffing	C	hard	Networks	2026-01-25 14:24:59.009478	t
884	Q44. What is jitter?	Delay variation	Packet loss	Speed	Bandwidth	A	hard	Networks	2026-01-25 14:24:59.009478	t
885	Q45. Which protocol uses port 53?	FTP	HTTP	DNS	SMTP	C	hard	Networks	2026-01-25 14:24:59.009478	t
886	Q46. Which protocol handles IP to MAC?	RARP	ARP	ICMP	DNS	B	hard	Networks	2026-01-25 14:24:59.009478	t
887	Q47. What is firewall?	Virus	Router	Security device	Protocol	C	hard	Networks	2026-01-25 14:24:59.009478	t
888	Q48. Which layer ensures end-to-end delivery?	Network	Transport	Session	Application	B	hard	Networks	2026-01-25 14:24:59.009478	t
889	Q49. What is packet switching?	Dedicated path	Shared path data transfer	Circuit	Broadcast	B	hard	Networks	2026-01-25 14:24:59.009478	t
890	Q50. Which protocol supports real-time streaming?	TCP	UDP	FTP	SMTP	B	hard	Networks	2026-01-25 14:24:59.009478	t
891	Q1. What does HTTP stand for?	HyperText Transfer Protocol	High Transfer Text Protocol	Hyper Transfer Text Process	None	A	easy	Web	2026-01-25 14:24:59.072793	t
892	Q2. Which protocol is stateless?	TCP	FTP	HTTP	SMTP	C	easy	Web	2026-01-25 14:24:59.072793	t
893	Q3. Which HTTP method retrieves data?	POST	PUT	GET	DELETE	C	easy	Web	2026-01-25 14:24:59.072793	t
894	Q4. Which HTTP method sends data?	GET	POST	FETCH	HEAD	B	easy	Web	2026-01-25 14:24:59.072793	t
895	Q5. Which status code means success?	200	301	404	500	A	easy	Web	2026-01-25 14:24:59.072793	t
896	Q6. Which format is commonly used in REST?	XML	JSON	HTML	CSV	B	easy	Web	2026-01-25 14:24:59.072793	t
897	Q7. What is REST?	Protocol	Architecture style	Framework	Library	B	easy	Web	2026-01-25 14:24:59.072793	t
898	Q8. Which HTTP method is idempotent?	POST	GET	PATCH	CONNECT	B	easy	Web	2026-01-25 14:24:59.072793	t
899	Q9. Which status code means not found?	200	201	403	404	D	easy	Web	2026-01-25 14:24:59.072793	t
900	Q10. Which HTTP method deletes resource?	REMOVE	POST	DELETE	PUT	C	easy	Web	2026-01-25 14:24:59.072793	t
901	Q11. What is URL?	Uniform Resource Locator	Universal Route Link	Unified Resource Link	None	A	easy	Web	2026-01-25 14:24:59.072793	t
902	Q12. Which protocol secures HTTP?	SSL/TLS	FTP	TCP	UDP	A	easy	Web	2026-01-25 14:24:59.072793	t
903	Q13. Which header defines content type?	Accept	Content-Type	Authorization	Host	B	easy	Web	2026-01-25 14:24:59.072793	t
904	Q14. Which HTTP method updates entire resource?	POST	PUT	PATCH	GET	B	easy	Web	2026-01-25 14:24:59.072793	t
905	Q15. Which client tool tests APIs?	Git	Postman	Docker	Jenkins	B	easy	Web	2026-01-25 14:24:59.072793	t
906	Q16. Difference between PUT and PATCH?	Full vs partial update	Speed	Security	None	A	medium	Web	2026-01-25 14:24:59.072793	t
907	Q17. Which status code means created?	200	201	204	301	B	medium	Web	2026-01-25 14:24:59.072793	t
908	Q18. Which HTTP header carries token?	Cookie	Authorization	Accept	Host	B	medium	Web	2026-01-25 14:24:59.072793	t
909	Q19. What is CORS?	Security policy	API format	Protocol	Framework	A	medium	Web	2026-01-25 14:24:59.072793	t
910	Q20. Which status code means unauthorized?	401	403	404	500	A	medium	Web	2026-01-25 14:24:59.072793	t
911	Q21. Which status code means forbidden?	401	403	404	409	B	medium	Web	2026-01-25 14:24:59.072793	t
912	Q22. Which API style uses WSDL?	REST	SOAP	GraphQL	gRPC	B	medium	Web	2026-01-25 14:24:59.072793	t
913	Q23. What is statelessness?	No server memory of client	Slow server	Token based	Session	A	medium	Web	2026-01-25 14:24:59.072793	t
914	Q24. Which HTTP method is NOT idempotent?	GET	PUT	POST	DELETE	C	medium	Web	2026-01-25 14:24:59.072793	t
915	Q25. Which code means no content?	200	201	204	304	C	medium	Web	2026-01-25 14:24:59.072793	t
916	Q26. Which header handles caching?	Cache-Control	Accept	Origin	User-Agent	A	medium	Web	2026-01-25 14:24:59.072793	t
917	Q27. Which tool documents APIs?	Swagger	Postman	Git	Nginx	A	medium	Web	2026-01-25 14:24:59.072793	t
918	Q28. Which API supports query flexibility?	REST	SOAP	GraphQL	HTTP	C	medium	Web	2026-01-25 14:24:59.072793	t
919	Q29. What is JWT?	Session ID	Token standard	Cookie	Protocol	B	medium	Web	2026-01-25 14:24:59.072793	t
920	Q30. Which layer handles request routing?	Controller	Service	Repository	Model	A	medium	Web	2026-01-25 14:24:59.072793	t
921	Q31. Which HTTP method checks resource existence?	GET	HEAD	OPTIONS	TRACE	B	medium	Web	2026-01-25 14:24:59.072793	t
922	Q32. Which HTTP method lists allowed methods?	HEAD	OPTIONS	TRACE	PATCH	B	medium	Web	2026-01-25 14:24:59.072793	t
923	Q33. Which code indicates server error?	404	401	500	301	C	medium	Web	2026-01-25 14:24:59.072793	t
924	Q34. Which header handles cross origin?	CORS	Origin	Allow	Access-Control-Allow-Origin	D	medium	Web	2026-01-25 14:24:59.072793	t
925	Q35. Which response is cacheable?	POST	PUT	GET	PATCH	C	medium	Web	2026-01-25 14:24:59.072793	t
926	Q36. What is HATEOAS?	REST constraint	Auth method	Caching	Protocol	A	hard	Web	2026-01-25 14:24:59.072793	t
927	Q37. Which status code means conflict?	400	401	409	500	C	hard	Web	2026-01-25 14:24:59.072793	t
928	Q38. What is rate limiting?	Traffic control	Auth	Caching	Compression	A	hard	Web	2026-01-25 14:24:59.072793	t
929	Q39. Which improves API security?	HTTPS	JWT	OAuth	All	D	hard	Web	2026-01-25 14:24:59.072793	t
930	Q40. Which OAuth version is widely used?	OAuth1	OAuth2	OAuth3	OAuthX	B	hard	Web	2026-01-25 14:24:59.072793	t
931	Q41. What is API Gateway?	Reverse proxy	Single entry point	Firewall	Load balancer	B	hard	Web	2026-01-25 14:24:59.072793	t
932	Q42. Which status code means too many requests?	400	401	429	500	C	hard	Web	2026-01-25 14:24:59.072793	t
933	Q43. Which HTTP version supports multiplexing?	HTTP/1.1	HTTP/2	HTTP/3	All	B	hard	Web	2026-01-25 14:24:59.072793	t
934	Q44. Which protocol uses QUIC?	HTTP/1	HTTP/2	HTTP/3	FTP	C	hard	Web	2026-01-25 14:24:59.072793	t
935	Q45. Which improves performance?	Caching	Compression	CDN	All	D	hard	Web	2026-01-25 14:24:59.072793	t
936	Q46. Which API style uses schema-first?	REST	SOAP	GraphQL	HTTP	C	hard	Web	2026-01-25 14:24:59.072793	t
937	Q47. Which header prevents clickjacking?	X-Frame-Options	XSS-Protection	CSP	Authorization	A	hard	Web	2026-01-25 14:24:59.072793	t
938	Q48. Which attack targets APIs?	SQL Injection	XSS	CSRF	All	D	hard	Web	2026-01-25 14:24:59.072793	t
939	Q49. Which REST method is safe?	GET	POST	PUT	DELETE	A	hard	Web	2026-01-25 14:24:59.072793	t
940	Q50. What is versioning best practice?	URL versioning	Header versioning	Both	None	C	hard	Web	2026-01-25 14:24:59.072793	t
941	Q1. What does OOP stand for?	Object Oriented Programming	Open Object Program	Optional Object Process	None	A	easy	OOPS	2026-01-25 14:24:59.102261	t
942	Q2. Which is NOT an OOP concept?	Encapsulation	Inheritance	Compilation	Polymorphism	C	easy	OOPS	2026-01-25 14:24:59.102261	t
943	Q3. What is a class?	Object	Blueprint of object	Method	Variable	B	easy	OOPS	2026-01-25 14:24:59.102261	t
944	Q4. What is an object?	Blueprint	Instance of class	Method	Package	B	easy	OOPS	2026-01-25 14:24:59.102261	t
945	Q5. Which concept binds data and methods?	Inheritance	Abstraction	Encapsulation	Polymorphism	C	easy	OOPS	2026-01-25 14:24:59.102261	t
946	Q6. Which concept allows reuse?	Encapsulation	Inheritance	Abstraction	Interface	B	easy	OOPS	2026-01-25 14:24:59.102261	t
947	Q7. Which keyword creates object in Java?	class	new	create	object	B	easy	OOPS	2026-01-25 14:24:59.102261	t
948	Q8. Which access modifier is most restrictive?	public	protected	default	private	D	easy	OOPS	2026-01-25 14:24:59.102261	t
949	Q9. Which supports multiple inheritance in Java?	Class	Abstract class	Interface	Object	C	easy	OOPS	2026-01-25 14:24:59.102261	t
950	Q10. Which method runs automatically?	start()	run()	main()	init()	C	easy	OOPS	2026-01-25 14:24:59.102261	t
951	Q11. Which keyword prevents inheritance?	final	static	private	const	A	easy	OOPS	2026-01-25 14:24:59.102261	t
952	Q12. Which keyword refers current object?	this	super	self	object	A	easy	OOPS	2026-01-25 14:24:59.102261	t
953	Q13. Which method is called when object destroyed?	delete()	free()	finalize()	destroy()	C	easy	OOPS	2026-01-25 14:24:59.102261	t
954	Q14. Which supports runtime polymorphism?	Overloading	Overriding	Compilation	Casting	B	easy	OOPS	2026-01-25 14:24:59.102261	t
955	Q15. Which keyword accesses parent class?	this	super	parent	base	B	easy	OOPS	2026-01-25 14:24:59.102261	t
956	Q16. What is abstraction?	Hiding implementation	Hiding data	Code reuse	Overriding	A	medium	OOPS	2026-01-25 14:24:59.102261	t
957	Q17. Which achieves abstraction in Java?	Class	Object	Interface & abstract class	Method	C	medium	OOPS	2026-01-25 14:24:59.102261	t
958	Q18. Difference between abstract class & interface?	Multiple inheritance	Constructor support	Method implementation	All	D	medium	OOPS	2026-01-25 14:24:59.102261	t
959	Q19. Which binding occurs at compile time?	Dynamic	Static	Runtime	Late	B	medium	OOPS	2026-01-25 14:24:59.102261	t
960	Q20. Which binding occurs at runtime?	Static	Early	Dynamic	Compile	C	medium	OOPS	2026-01-25 14:24:59.102261	t
961	Q21. What is method overloading?	Same name diff params	Same params diff return	Same code	Override	A	medium	OOPS	2026-01-25 14:24:59.102261	t
962	Q22. What is method overriding?	Same class method	Different name	Same signature subclass	Static method	C	medium	OOPS	2026-01-25 14:24:59.102261	t
963	Q23. Can static methods be overridden?	Yes	No	Sometimes	Depends	B	medium	OOPS	2026-01-25 14:24:59.102261	t
964	Q24. Which variable belongs to class?	Instance	Local	Static	Final	C	medium	OOPS	2026-01-25 14:24:59.102261	t
965	Q25. Which block runs first?	Constructor	Static block	Method	Main	B	medium	OOPS	2026-01-25 14:24:59.102261	t
966	Q26. What is constructor?	Method	Block	Class initializer	Object initializer	D	medium	OOPS	2026-01-25 14:24:59.102261	t
967	Q27. Can constructor be inherited?	Yes	No	Sometimes	Depends	B	medium	OOPS	2026-01-25 14:24:59.102261	t
968	Q28. Which keyword creates constant?	static	const	final	immutable	C	medium	OOPS	2026-01-25 14:24:59.102261	t
969	Q29. What is IS-A relationship?	Association	Aggregation	Inheritance	Composition	C	medium	OOPS	2026-01-25 14:24:59.102261	t
970	Q30. What is HAS-A relationship?	Inheritance	Encapsulation	Association	Polymorphism	C	medium	OOPS	2026-01-25 14:24:59.102261	t
971	Q31. Which supports loose coupling?	Inheritance	Interface	Class	Object	B	medium	OOPS	2026-01-25 14:24:59.102261	t
972	Q32. Which exception is unchecked?	IOException	SQLException	NullPointerException	FileNotFound	C	medium	OOPS	2026-01-25 14:24:59.102261	t
973	Q33. Which keyword handles exception?	throw	throws	try-catch	final	C	medium	OOPS	2026-01-25 14:24:59.102261	t
974	Q34. Which block always executes?	try	catch	throw	finally	D	medium	OOPS	2026-01-25 14:24:59.102261	t
975	Q35. Which supports memory cleanup?	Constructor	Destructor	Garbage collector	Finalize only	C	medium	OOPS	2026-01-25 14:24:59.102261	t
976	Q36. What is diamond problem?	Multiple inheritance issue	Memory leak	Deadlock	Compilation error	A	hard	OOPS	2026-01-25 14:24:59.102261	t
977	Q37. How Java solves diamond problem?	Multiple classes	Interfaces	Pointers	Overloading	B	hard	OOPS	2026-01-25 14:24:59.102261	t
978	Q38. Which design principle favors composition?	DRY	KISS	Composition over inheritance	YAGNI	C	hard	OOPS	2026-01-25 14:24:59.102261	t
979	Q39. What is immutable class?	Object can’t change	No constructor	Final method	Static class	A	hard	OOPS	2026-01-25 14:24:59.102261	t
980	Q40. Which class is immutable?	ArrayList	String	StringBuilder	HashMap	B	hard	OOPS	2026-01-25 14:24:59.102261	t
981	Q41. Difference between == and equals()?	Reference vs content	Same	Speed	Memory	A	hard	OOPS	2026-01-25 14:24:59.102261	t
982	Q42. What is marker interface?	Empty interface	Abstract class	Final class	Static interface	A	hard	OOPS	2026-01-25 14:24:59.102261	t
983	Q43. Which collection doesn’t allow duplicates?	List	Set	Map	Array	B	hard	OOPS	2026-01-25 14:24:59.102261	t
984	Q44. Which map allows null key?	Hashtable	TreeMap	HashMap	ConcurrentMap	C	hard	OOPS	2026-01-25 14:24:59.102261	t
985	Q45. Which collection is thread-safe?	ArrayList	HashSet	Vector	LinkedList	C	hard	OOPS	2026-01-25 14:24:59.102261	t
986	Q46. What is fail-fast?	Throws exception on modification	Slow iterator	Thread-safe	Garbage	A	hard	OOPS	2026-01-25 14:24:59.102261	t
987	Q47. What is JVM?	Java Compiler	Java Virtual Machine	Java Vendor Model	Java Variable Manager	B	hard	OOPS	2026-01-25 14:24:59.102261	t
988	Q48. Which memory stores objects?	Stack	Heap	Register	Cache	B	hard	OOPS	2026-01-25 14:24:59.102261	t
989	Q49. Which supports lambda?	Java 6	Java 7	Java 8	Java 9	C	hard	OOPS	2026-01-25 14:24:59.102261	t
990	Q50. What is functional interface?	One abstract method	No method	Many methods	Static only	A	hard	OOPS	2026-01-25 14:24:59.102261	t
991	Q1. What does LAN stand for?	Large Area Network	Local Area Network	Logical Area Network	Long Area Network	B	easy	Networks	2026-01-25 14:24:59.118506	t
992	Q2. Which device forwards packets?	Hub	Switch	Router	Repeater	C	easy	Networks	2026-01-25 14:24:59.118506	t
993	Q3. Which layer is responsible for routing?	Data Link	Network	Transport	Session	B	easy	Networks	2026-01-25 14:24:59.118506	t
994	Q4. What is IP?	Internet Protocol	Internal Process	Interface Program	Internet Packet	A	easy	Networks	2026-01-25 14:24:59.118506	t
995	Q5. Which protocol is connection-oriented?	UDP	IP	TCP	HTTP	C	easy	Networks	2026-01-25 14:24:59.118506	t
996	Q6. Which protocol is faster?	TCP	UDP	HTTP	FTP	B	easy	Networks	2026-01-25 14:24:59.118506	t
997	Q7. What is bandwidth?	Speed of CPU	Data transfer rate	Delay	Packet size	B	easy	Networks	2026-01-25 14:24:59.118506	t
998	Q8. Which device works at Layer 2?	Router	Switch	Gateway	Firewall	B	easy	Networks	2026-01-25 14:24:59.118506	t
999	Q9. Which topology uses single cable?	Star	Ring	Bus	Mesh	C	easy	Networks	2026-01-25 14:24:59.118506	t
1000	Q10. Which address is physical?	IP	MAC	Port	URL	B	easy	Networks	2026-01-25 14:24:59.118506	t
1001	Q11. Which protocol resolves IP to MAC?	ARP	RARP	DNS	ICMP	A	easy	Networks	2026-01-25 14:24:59.118506	t
1002	Q12. Which network is largest?	LAN	MAN	WAN	PAN	C	easy	Networks	2026-01-25 14:24:59.118506	t
1003	Q13. Which layer provides encryption?	Transport	Session	Presentation	Network	C	easy	Networks	2026-01-25 14:24:59.118506	t
1004	Q14. Which protocol checks errors?	HTTP	FTP	TCP	SMTP	C	easy	Networks	2026-01-25 14:24:59.118506	t
1005	Q15. Which device amplifies signal?	Router	Switch	Repeater	Bridge	C	easy	Networks	2026-01-25 14:24:59.118506	t
1006	Q16. What is OSI model layers count?	5	6	7	8	C	medium	Networks	2026-01-25 14:24:59.118506	t
1007	Q17. Which layer handles segmentation?	Network	Transport	Session	Data Link	B	medium	Networks	2026-01-25 14:24:59.118506	t
1008	Q18. Which protocol sends email?	HTTP	FTP	SMTP	SNMP	C	medium	Networks	2026-01-25 14:24:59.118506	t
1009	Q19. Which protocol receives email?	SMTP	POP3	ARP	FTP	B	medium	Networks	2026-01-25 14:24:59.118506	t
1010	Q20. What is DNS?	Protocol	Server	Domain name resolver	Firewall	C	medium	Networks	2026-01-25 14:24:59.118506	t
1011	Q21. What is ping?	File transfer	Packet loss	Connectivity test	Routing	C	medium	Networks	2026-01-25 14:24:59.118506	t
1012	Q22. Which port does HTTP use?	21	23	80	443	C	medium	Networks	2026-01-25 14:24:59.118506	t
1013	Q23. Which port does HTTPS use?	80	21	443	25	C	medium	Networks	2026-01-25 14:24:59.118506	t
1014	Q24. What is latency?	Data size	Delay	Bandwidth	Jitter	B	medium	Networks	2026-01-25 14:24:59.118506	t
1015	Q25. Which protocol is stateless?	TCP	FTP	HTTP	SMTP	C	medium	Networks	2026-01-25 14:24:59.118506	t
1016	Q26. Which device breaks collision domain?	Hub	Switch	Repeater	Cable	B	medium	Networks	2026-01-25 14:24:59.118506	t
1017	Q27. What is subnetting?	Network merging	Network division	Routing	Switching	B	medium	Networks	2026-01-25 14:24:59.118506	t
1018	Q28. What is default subnet mask for Class C?	255.0.0.0	255.255.0.0	255.255.255.0	255.255.255.255	C	medium	Networks	2026-01-25 14:24:59.118506	t
1019	Q29. Which address is loopback?	0.0.0.0	127.0.0.1	192.168.1.1	255.255.255.0	B	medium	Networks	2026-01-25 14:24:59.118506	t
1020	Q30. What is NAT?	Network Access Table	Network Address Translation	Node Access Type	New Address Tech	B	medium	Networks	2026-01-25 14:24:59.118506	t
1021	Q31. Which protocol reports errors?	TCP	UDP	ICMP	ARP	C	medium	Networks	2026-01-25 14:24:59.118506	t
1022	Q32. Which routing algorithm uses distance?	Link state	Distance vector	Flooding	Static	B	medium	Networks	2026-01-25 14:24:59.118506	t
1023	Q33. Which protocol is used for secure shell?	FTP	HTTP	SSH	TELNET	C	medium	Networks	2026-01-25 14:24:59.118506	t
1024	Q34. Which protocol transfers files securely?	FTP	SFTP	TFTP	SMTP	B	medium	Networks	2026-01-25 14:24:59.118506	t
1025	Q35. Which device connects different networks?	Switch	Hub	Router	Bridge	C	medium	Networks	2026-01-25 14:24:59.118506	t
1026	Q36. What is three-way handshake?	TCP connection setup	UDP transfer	HTTP request	ARP process	A	hard	Networks	2026-01-25 14:24:59.118506	t
1027	Q37. Which flag terminates TCP?	SYN	ACK	FIN	RST	C	hard	Networks	2026-01-25 14:24:59.118506	t
1028	Q38. What is congestion control?	Packet loss handling	Traffic management	Routing	Encryption	B	hard	Networks	2026-01-25 14:24:59.118506	t
1029	Q39. Which algorithm avoids congestion?	Slow start	AIMD	Both	None	C	hard	Networks	2026-01-25 14:24:59.118506	t
1030	Q40. What is socket?	IP only	Port only	IP + Port	MAC	C	hard	Networks	2026-01-25 14:24:59.118506	t
1031	Q41. What is CIDR?	Classless routing	Class based routing	Protocol	Firewall	A	hard	Networks	2026-01-25 14:24:59.118506	t
1032	Q42. Which protocol uses sliding window?	UDP	ICMP	TCP	ARP	C	hard	Networks	2026-01-25 14:24:59.118506	t
1033	Q43. Which attack floods traffic?	Phishing	Spoofing	DDoS	Sniffing	C	hard	Networks	2026-01-25 14:24:59.118506	t
1034	Q44. What is jitter?	Delay variation	Packet loss	Speed	Bandwidth	A	hard	Networks	2026-01-25 14:24:59.118506	t
1035	Q45. Which protocol uses port 53?	FTP	HTTP	DNS	SMTP	C	hard	Networks	2026-01-25 14:24:59.118506	t
1036	Q46. Which protocol handles IP to MAC?	RARP	ARP	ICMP	DNS	B	hard	Networks	2026-01-25 14:24:59.118506	t
1037	Q47. What is firewall?	Virus	Router	Security device	Protocol	C	hard	Networks	2026-01-25 14:24:59.118506	t
1038	Q48. Which layer ensures end-to-end delivery?	Network	Transport	Session	Application	B	hard	Networks	2026-01-25 14:24:59.118506	t
1039	Q49. What is packet switching?	Dedicated path	Shared path data transfer	Circuit	Broadcast	B	hard	Networks	2026-01-25 14:24:59.118506	t
1040	Q50. Which protocol supports real-time streaming?	TCP	UDP	FTP	SMTP	B	hard	Networks	2026-01-25 14:24:59.118506	t
1041	Q1. What is an operating system?	Hardware	Software	Firmware	Compiler	B	easy	OS	2026-01-25 14:24:59.135225	t
1042	Q2. Which OS manages hardware resources?	Application	Compiler	Operating System	BIOS	C	easy	OS	2026-01-25 14:24:59.135225	t
1043	Q3. What is a process?	Program in execution	Program file	Thread	CPU	A	easy	OS	2026-01-25 14:24:59.135225	t
1044	Q4. What is a thread?	Lightweight process	Heavy process	Program file	CPU core	A	easy	OS	2026-01-25 14:24:59.135225	t
1045	Q5. Which component schedules processes?	Memory manager	File system	CPU scheduler	Loader	C	easy	OS	2026-01-25 14:24:59.135225	t
1046	Q6. Which scheduling is non-preemptive?	Round Robin	FCFS	Priority	SJF preemptive	B	easy	OS	2026-01-25 14:24:59.135225	t
1047	Q7. Which OS is open source?	Windows	Linux	macOS	DOS	B	easy	OS	2026-01-25 14:24:59.135225	t
1048	Q8. What is kernel?	User program	Hardware	Core of OS	Application	C	easy	OS	2026-01-25 14:24:59.135225	t
1049	Q9. Which memory is volatile?	ROM	SSD	RAM	HDD	C	easy	OS	2026-01-25 14:24:59.135225	t
1050	Q10. What is context switch?	Process termination	Switch CPU between processes	Memory allocation	I/O operation	B	easy	OS	2026-01-25 14:24:59.135225	t
1051	Q11. Which system call creates process?	fork()	exec()	wait()	exit()	A	easy	OS	2026-01-25 14:24:59.135225	t
1052	Q12. Which OS supports multitasking?	Batch OS	Single-user OS	Modern OS	None	C	easy	OS	2026-01-25 14:24:59.135225	t
1053	Q13. What is deadlock?	Infinite loop	Processes waiting forever	Starvation	Crash	B	easy	OS	2026-01-25 14:24:59.135225	t
1054	Q14. Which is NOT OS?	Linux	Windows	Oracle	macOS	C	easy	OS	2026-01-25 14:24:59.135225	t
1055	Q15. Which device is I/O device?	CPU	RAM	Keyboard	Cache	C	easy	OS	2026-01-25 14:24:59.135225	t
1056	Q16. Which scheduling gives minimum avg waiting time?	FCFS	SJF	Round Robin	Priority	B	medium	OS	2026-01-25 14:24:59.135225	t
1057	Q17. Which algorithm is preemptive?	FCFS	SJF non-preemptive	Round Robin	FIFO	C	medium	OS	2026-01-25 14:24:59.135225	t
1058	Q18. What is starvation?	Deadlock	Indefinite waiting	Crash	Overflow	B	medium	OS	2026-01-25 14:24:59.135225	t
1059	Q19. Which prevents starvation?	Aging	Deadlock	Paging	Segmentation	A	medium	OS	2026-01-25 14:24:59.135225	t
1060	Q20. What is virtual memory?	Cache	Secondary memory	Logical memory using disk	RAM	C	medium	OS	2026-01-25 14:24:59.135225	t
1061	Q21. Which memory management uses pages?	Segmentation	Paging	Swapping	Fragmentation	B	medium	OS	2026-01-25 14:24:59.135225	t
1062	Q22. Which fragmentation is external?	Paging	Segmentation	Cache	Virtual memory	B	medium	OS	2026-01-25 14:24:59.135225	t
1063	Q23. Which is internal fragmentation?	Paging	Segmentation	Disk	Swap	A	medium	OS	2026-01-25 14:24:59.135225	t
1064	Q24. Which page replacement is optimal?	FIFO	LRU	Optimal	Clock	C	medium	OS	2026-01-25 14:24:59.135225	t
1065	Q25. Which algorithm may cause Belady’s anomaly?	FIFO	LRU	Optimal	Clock	A	medium	OS	2026-01-25 14:24:59.135225	t
1066	Q26. What is thrashing?	High CPU usage	Excessive paging	Deadlock	Crash	B	medium	OS	2026-01-25 14:24:59.135225	t
1067	Q27. Which system call replaces process image?	fork()	exec()	wait()	exit()	B	medium	OS	2026-01-25 14:24:59.135225	t
1068	Q28. What is semaphore?	Variable for sync	Process	Thread	Memory	A	medium	OS	2026-01-25 14:24:59.135225	t
1069	Q29. Which semaphore type allows multiple access?	Binary	Counting	Mutex	Spinlock	B	medium	OS	2026-01-25 14:24:59.135225	t
1070	Q30. Which prevents race condition?	Deadlock	Critical section	Thrashing	Paging	B	medium	OS	2026-01-25 14:24:59.135225	t
1071	Q31. What is critical section?	Memory area	Code accessing shared data	Process state	Thread type	B	medium	OS	2026-01-25 14:24:59.135225	t
1072	Q32. Which IPC uses message passing?	Shared memory	Semaphore	Message queue	Mutex	C	medium	OS	2026-01-25 14:24:59.135225	t
1073	Q33. Which OS structure has layers?	Monolithic	Microkernel	Layered	Hybrid	C	medium	OS	2026-01-25 14:24:59.135225	t
1074	Q34. Which OS uses minimal kernel?	Monolithic	Microkernel	Batch	Time-sharing	B	medium	OS	2026-01-25 14:24:59.135225	t
1075	Q35. Which scheduling uses time quantum?	FCFS	Priority	Round Robin	SJF	C	medium	OS	2026-01-25 14:24:59.135225	t
1076	Q36. Necessary condition for deadlock?	Mutual exclusion	Hold and wait	No preemption	All of these	D	hard	OS	2026-01-25 14:24:59.135225	t
1077	Q37. Which avoids deadlock?	Banker’s algorithm	FIFO	Round Robin	Paging	A	hard	OS	2026-01-25 14:24:59.135225	t
1078	Q38. Which algorithm detects deadlock?	Banker’s	Wait-die	Wound-wait	Resource allocation graph	D	hard	OS	2026-01-25 14:24:59.135225	t
1079	Q39. Which is safe state?	Deadlock free	Deadlock	Starvation	Thrashing	A	hard	OS	2026-01-25 14:24:59.135225	t
1080	Q40. What is copy-on-write?	Shared memory optimization	Paging	Segmentation	Swapping	A	hard	OS	2026-01-25 14:24:59.135225	t
1081	Q41. Which scheduling is used in real-time OS?	FCFS	Round Robin	Priority	Lottery	C	hard	OS	2026-01-25 14:24:59.135225	t
1082	Q42. Which prevents priority inversion?	Aging	Priority inheritance	Paging	Mutex	B	hard	OS	2026-01-25 14:24:59.135225	t
1083	Q43. Which file allocation uses linked list?	Contiguous	Indexed	Linked	Tree	C	hard	OS	2026-01-25 14:24:59.135225	t
1084	Q44. Which allocation avoids external fragmentation?	Contiguous	Linked	Indexed	Paging	D	hard	OS	2026-01-25 14:24:59.135225	t
1085	Q45. Which disk scheduling minimizes seek time?	FCFS	SSTF	SCAN	C-SCAN	B	hard	OS	2026-01-25 14:24:59.135225	t
1086	Q46. Which disk algorithm moves both directions?	SCAN	C-SCAN	LOOK	FCFS	A	hard	OS	2026-01-25 14:24:59.135225	t
1087	Q47. What is inode?	File name	File metadata	Disk block	Process	B	hard	OS	2026-01-25 14:24:59.135225	t
1088	Q48. Which OS supports SMP?	Single-core OS	Distributed OS	Multiprocessor OS	Batch OS	C	hard	OS	2026-01-25 14:24:59.135225	t
1089	Q49. Which scheduling minimizes response time?	FCFS	SJF	Round Robin	Priority	B	hard	OS	2026-01-25 14:24:59.135225	t
1090	Q50. Which concept allows multiple threads in process?	Multitasking	Multithreading	Multiprogramming	Multiprocessing	B	hard	OS	2026-01-25 14:24:59.135225	t
1091	Q1. What does SQL stand for?	Structured Query Language	Simple Query Language	System Query Language	Sequential Query Language	A	easy	SQL	2026-01-25 14:24:59.152111	t
1092	Q2. Which command retrieves data?	GET	FETCH	SELECT	READ	C	easy	SQL	2026-01-25 14:24:59.152111	t
1093	Q3. Which command removes a table?	DELETE	DROP	REMOVE	TRUNCATE	B	easy	SQL	2026-01-25 14:24:59.152111	t
1094	Q4. Which clause filters rows?	WHERE	GROUP BY	ORDER BY	HAVING	A	easy	SQL	2026-01-25 14:24:59.152111	t
1095	Q5. Which SQL keyword sorts result?	SORT	ORDER BY	GROUP BY	FILTER	B	easy	SQL	2026-01-25 14:24:59.152111	t
1096	Q6. Which function counts rows?	SUM()	TOTAL()	COUNT()	NUM()	C	easy	SQL	2026-01-25 14:24:59.152111	t
1097	Q7. Which operator checks equality?	=	==	!=	<>	A	easy	SQL	2026-01-25 14:24:59.152111	t
1098	Q8. Which constraint ensures uniqueness?	PRIMARY KEY	FOREIGN KEY	CHECK	DEFAULT	A	easy	SQL	2026-01-25 14:24:59.152111	t
1099	Q9. Which command adds data?	INSERT	ADD	PUT	UPDATE	A	easy	SQL	2026-01-25 14:24:59.152111	t
1100	Q10. Which clause groups rows?	WHERE	GROUP BY	ORDER BY	JOIN	B	easy	SQL	2026-01-25 14:24:59.152111	t
1101	Q11. Which SQL keyword updates rows?	MODIFY	CHANGE	UPDATE	SET	C	easy	SQL	2026-01-25 14:24:59.152111	t
1102	Q12. Which symbol represents wildcard?	*	%	#	_	B	easy	SQL	2026-01-25 14:24:59.152111	t
1103	Q13. Which command deletes rows?	DROP	TRUNCATE	DELETE	REMOVE	C	easy	SQL	2026-01-25 14:24:59.152111	t
1104	Q14. Which keyword limits result rows?	LIMIT	TOP	ROWNUM	FETCH	A	easy	SQL	2026-01-25 14:24:59.152111	t
1105	Q15. Which DB uses tables?	NoSQL	File system	Relational DB	Graph DB	C	easy	SQL	2026-01-25 14:24:59.152111	t
1106	Q16. Difference between DELETE and TRUNCATE?	Speed	Rollback support	Logging	All	D	medium	SQL	2026-01-25 14:24:59.152111	t
1107	Q17. Which join returns matching rows?	LEFT	RIGHT	INNER	FULL	C	medium	SQL	2026-01-25 14:24:59.152111	t
1108	Q18. Which join returns all left rows?	LEFT JOIN	RIGHT JOIN	INNER JOIN	CROSS JOIN	A	medium	SQL	2026-01-25 14:24:59.152111	t
1109	Q19. Which constraint enforces relation?	PRIMARY KEY	FOREIGN KEY	UNIQUE	NOT NULL	B	medium	SQL	2026-01-25 14:24:59.152111	t
1110	Q20. What is normalization?	Reduce redundancy	Increase speed	Duplicate data	Denormalize tables	A	medium	SQL	2026-01-25 14:24:59.152111	t
1111	Q21. Which normal form removes transitive dependency?	1NF	2NF	3NF	BCNF	C	medium	SQL	2026-01-25 14:24:59.152111	t
1112	Q22. Which clause filters groups?	WHERE	HAVING	GROUP BY	ORDER BY	B	medium	SQL	2026-01-25 14:24:59.152111	t
1113	Q23. Which index improves read speed?	Clustered	Non-clustered	Both	None	C	medium	SQL	2026-01-25 14:24:59.152111	t
1114	Q24. Which SQL statement creates view?	MAKE VIEW	CREATE VIEW	ADD VIEW	NEW VIEW	B	medium	SQL	2026-01-25 14:24:59.152111	t
1115	Q25. What is ACID?	Transaction properties	Index type	Join method	Constraint	A	medium	SQL	2026-01-25 14:24:59.152111	t
1116	Q26. Which isolation level prevents dirty reads?	READ UNCOMMITTED	READ COMMITTED	REPEATABLE READ	SERIALIZABLE	B	medium	SQL	2026-01-25 14:24:59.152111	t
1117	Q27. Which function replaces NULL?	ISNULL()	COALESCE()	NVL()	All	D	medium	SQL	2026-01-25 14:24:59.152111	t
1118	Q28. Which command changes table structure?	ALTER	MODIFY	CHANGE	UPDATE	A	medium	SQL	2026-01-25 14:24:59.152111	t
1119	Q29. What is a view?	Virtual table	Physical table	Index	Trigger	A	medium	SQL	2026-01-25 14:24:59.152111	t
1120	Q30. Which SQL supports transactions?	DDL	DML	DCL	TCL	D	medium	SQL	2026-01-25 14:24:59.152111	t
1121	Q31. Which keyword prevents duplicates?	UNIQUE	DISTINCT	PRIMARY	FILTER	B	medium	SQL	2026-01-25 14:24:59.152111	t
1122	Q32. Which join produces Cartesian product?	INNER	LEFT	RIGHT	CROSS	D	medium	SQL	2026-01-25 14:24:59.152111	t
1123	Q33. Which command grants permission?	ALLOW	PERMIT	GRANT	ACCESS	C	medium	SQL	2026-01-25 14:24:59.152111	t
1124	Q34. Which keyword removes permission?	DENY	REVOKE	REMOVE	DROP	B	medium	SQL	2026-01-25 14:24:59.152111	t
1125	Q35. Which clause sorts groups?	WHERE	HAVING	GROUP BY	ORDER BY	D	medium	SQL	2026-01-25 14:24:59.152111	t
1126	Q36. What is deadlock?	Infinite loop	Transaction waiting cycle	Crash	Timeout	B	hard	SQL	2026-01-25 14:24:59.152111	t
1127	Q37. Which index stores actual data order?	Non-clustered	Hash	Clustered	Bitmap	C	hard	SQL	2026-01-25 14:24:59.152111	t
1128	Q38. Which join is fastest generally?	LEFT	RIGHT	INNER	FULL	C	hard	SQL	2026-01-25 14:24:59.152111	t
1129	Q39. What is sharding?	Vertical split	Horizontal partition	Indexing	Replication	B	hard	SQL	2026-01-25 14:24:59.152111	t
1130	Q40. Which prevents phantom reads?	READ COMMITTED	REPEATABLE READ	SERIALIZABLE	NONE	C	hard	SQL	2026-01-25 14:24:59.152111	t
1131	Q41. Which improves write performance?	Indexing	Denormalization	Normalization	View	B	hard	SQL	2026-01-25 14:24:59.152111	t
1132	Q42. What is materialized view?	Cached view	Temporary table	Index	Trigger	A	hard	SQL	2026-01-25 14:24:59.152111	t
1133	Q43. Which key uniquely identifies row?	Candidate key	Foreign key	Composite key	Super key	A	hard	SQL	2026-01-25 14:24:59.152111	t
1134	Q44. Which command commits transaction?	SAVE	COMMIT	END	APPLY	B	hard	SQL	2026-01-25 14:24:59.152111	t
1135	Q45. Which command rolls back changes?	RESET	UNDO	ROLLBACK	REVERT	C	hard	SQL	2026-01-25 14:24:59.152111	t
1136	Q46. Which function ranks rows?	COUNT()	ROWNUM()	RANK()	INDEX()	C	hard	SQL	2026-01-25 14:24:59.152111	t
1137	Q47. What is window function?	Aggregate per row	Group function	Join function	Trigger	A	hard	SQL	2026-01-25 14:24:59.152111	t
1138	Q48. Which index is good for low-cardinality?	B-tree	Hash	Bitmap	Clustered	C	hard	SQL	2026-01-25 14:24:59.152111	t
1139	Q49. Which improves query plan reuse?	Stored procedure	View	Index	Trigger	A	hard	SQL	2026-01-25 14:24:59.152111	t
1140	Q50. What is replication?	Data backup	Data copy across servers	Indexing	Partitioning	B	hard	SQL	2026-01-25 14:24:59.152111	t
1141	Q1. Which data structure follows FIFO?	Stack	Queue	Tree	Graph	B	easy	DSA	2026-01-25 14:24:59.168878	t
1142	Q2. Which data structure follows LIFO?	Queue	Stack	Array	Tree	B	easy	DSA	2026-01-25 14:24:59.168878	t
1143	Q3. Binary search works on?	Any array	Sorted array	Linked list	Tree	B	easy	DSA	2026-01-25 14:24:59.168878	t
1144	Q4. Time complexity of linear search?	O(log n)	O(n)	O(1)	O(n log n)	B	easy	DSA	2026-01-25 14:24:59.168878	t
1145	Q5. Which DS uses nodes and pointers?	Array	Stack	Linked List	Queue	C	easy	DSA	2026-01-25 14:24:59.168878	t
1146	Q6. Which DS is used for recursion?	Queue	Stack	Array	Tree	B	easy	DSA	2026-01-25 14:24:59.168878	t
1147	Q7. Which DS allows duplicate values?	Set	Array	Map	None	B	easy	DSA	2026-01-25 14:24:59.168878	t
1148	Q8. Which traversal is DFS?	Queue based	Stack based	Level order	None	B	easy	DSA	2026-01-25 14:24:59.168878	t
1149	Q9. Which sorting is comparison based?	Radix	Counting	Quick sort	Bucket	C	easy	DSA	2026-01-25 14:24:59.168878	t
1150	Q10. Which data structure is linear?	Tree	Graph	Array	Heap	C	easy	DSA	2026-01-25 14:24:59.168878	t
1151	Q11. Which DS stores key-value pairs?	List	Stack	Hash table	Queue	C	easy	DSA	2026-01-25 14:24:59.168878	t
1152	Q12. Which traversal uses queue?	DFS	BFS	Inorder	Preorder	B	easy	DSA	2026-01-25 14:24:59.168878	t
1153	Q13. Which DS supports dynamic size?	Array	Linked List	Matrix	Tuple	B	easy	DSA	2026-01-25 14:24:59.168878	t
1154	Q14. Which operation removes top element?	push	insert	pop	enqueue	C	easy	DSA	2026-01-25 14:24:59.168878	t
1155	Q15. Which DS is best for undo operation?	Queue	Stack	Tree	Array	B	easy	DSA	2026-01-25 14:24:59.168878	t
1156	Q16. Worst case time of quick sort?	O(n log n)	O(n)	O(n²)	O(log n)	C	medium	DSA	2026-01-25 14:24:59.168878	t
1157	Q17. Average case of binary search?	O(n)	O(log n)	O(1)	O(n log n)	B	medium	DSA	2026-01-25 14:24:59.168878	t
1158	Q18. Which DS is used in BFS?	Stack	Queue	Set	Array	B	medium	DSA	2026-01-25 14:24:59.168878	t
1159	Q19. Which sorting algorithm is stable?	Quick	Heap	Merge	Selection	C	medium	DSA	2026-01-25 14:24:59.168878	t
1160	Q20. Which DS is best for priority scheduling?	Stack	Queue	Heap	Array	C	medium	DSA	2026-01-25 14:24:59.168878	t
1161	Q21. Height of balanced binary tree?	O(n)	O(log n)	O(1)	O(n²)	B	medium	DSA	2026-01-25 14:24:59.168878	t
1162	Q22. Which traversal gives sorted order in BST?	Preorder	Postorder	Inorder	Level order	C	medium	DSA	2026-01-25 14:24:59.168878	t
1163	Q23. Which collision resolution uses linked list?	Linear probing	Chaining	Quadratic probing	Double hashing	B	medium	DSA	2026-01-25 14:24:59.168878	t
1164	Q24. Which DS is non-linear?	Array	Stack	Graph	Queue	C	medium	DSA	2026-01-25 14:24:59.168878	t
1165	Q25. Which algorithm uses divide & conquer?	Bubble sort	Insertion sort	Merge sort	Selection sort	C	medium	DSA	2026-01-25 14:24:59.168878	t
1166	Q26. Which DS is used in expression evaluation?	Queue	Stack	Tree	Graph	B	medium	DSA	2026-01-25 14:24:59.168878	t
1167	Q27. Which traversal uses recursion naturally?	BFS	DFS	Level order	Heap	B	medium	DSA	2026-01-25 14:24:59.168878	t
1168	Q28. Which DS is best for LRU cache?	Stack	Queue	Hash + DLL	Tree	C	medium	DSA	2026-01-25 14:24:59.168878	t
1169	Q29. Which algorithm is greedy?	Merge sort	Quick sort	Dijkstra	DFS	C	medium	DSA	2026-01-25 14:24:59.168878	t
1170	Q30. Which DS allows fast search?	Array	Linked List	Hash table	Stack	C	medium	DSA	2026-01-25 14:24:59.168878	t
1171	Q31. Which sorting algorithm has best worst case?	Quick	Merge	Bubble	Selection	B	medium	DSA	2026-01-25 14:24:59.168878	t
1172	Q32. Which DS is used in compiler parsing?	Queue	Stack	Graph	Heap	B	medium	DSA	2026-01-25 14:24:59.168878	t
1173	Q33. Which tree is height balanced?	BST	AVL	Heap	Trie	B	medium	DSA	2026-01-25 14:24:59.168878	t
1174	Q34. Which DS supports FIFO + priority?	Stack	Queue	Priority Queue	Deque	C	medium	DSA	2026-01-25 14:24:59.168878	t
1175	Q35. Which graph traversal finds shortest path (unweighted)?	DFS	BFS	Dijkstra	Prim	B	medium	DSA	2026-01-25 14:24:59.168878	t
1176	Q36. AVL tree balance factor values?	0,1	-1,0,1	1,2	Any	B	hard	DSA	2026-01-25 14:24:59.168878	t
1177	Q37. Time complexity of heap sort?	O(n)	O(n log n)	O(log n)	O(n²)	B	hard	DSA	2026-01-25 14:24:59.168878	t
1178	Q38. Red-black tree height complexity?	O(n)	O(log n)	O(1)	O(n²)	B	hard	DSA	2026-01-25 14:24:59.168878	t
1179	Q39. Which algorithm finds MST?	Dijkstra	Kruskal	DFS	Binary search	B	hard	DSA	2026-01-25 14:24:59.168878	t
1180	Q40. Which DS is used in topological sorting?	Queue	Stack	Graph	Tree	C	hard	DSA	2026-01-25 14:24:59.168878	t
1181	Q41. Which algorithm detects cycle in graph?	DFS	BFS	Binary search	Merge sort	A	hard	DSA	2026-01-25 14:24:59.168878	t
1182	Q42. Which DS is best for adjacency list?	Matrix	Array	Linked List	Stack	C	hard	DSA	2026-01-25 14:24:59.168878	t
1183	Q43. Which algorithm uses backtracking?	Binary search	N-Queens	Merge sort	Heap sort	B	hard	DSA	2026-01-25 14:24:59.168878	t
1184	Q44. Which DS is used in union-find?	Stack	Queue	Disjoint set	Graph	C	hard	DSA	2026-01-25 14:24:59.168878	t
1185	Q45. Which traversal is used in heap?	Inorder	Preorder	Level order	Postorder	C	hard	DSA	2026-01-25 14:24:59.168878	t
1186	Q46. Which DS supports amortized O(1) insert?	ArrayList	Linked List	Stack	Queue	A	hard	DSA	2026-01-25 14:24:59.168878	t
1187	Q47. Which algorithm solves shortest path with negative weights?	Dijkstra	Bellman-Ford	Prim	Kruskal	B	hard	DSA	2026-01-25 14:24:59.168878	t
1188	Q48. Which DS is used in tries?	Array	Linked nodes	Stack	Heap	B	hard	DSA	2026-01-25 14:24:59.168878	t
1189	Q49. Which problem uses sliding window?	Binary search	Max subarray	Sorting	Traversal	B	hard	DSA	2026-01-25 14:24:59.168878	t
1190	Q50. Which DS is best for interval scheduling?	Queue	Heap	Stack	Array	B	hard	DSA	2026-01-25 14:24:59.168878	t
1191	Q1. Which keyword is used to define a function in Python?	func	def	function	define	B	easy	Python	2026-01-25 14:24:59.185686	t
1192	Q2. What is the output of type([])?	list	<class list>	<class 'list'>	[]	C	easy	Python	2026-01-25 14:24:59.185686	t
1193	Q3. Which data type is immutable?	List	Set	Dict	Tuple	D	easy	Python	2026-01-25 14:24:59.185686	t
1194	Q4. What does __init__() do?	Delete object	Initialize object	Stop execution	Create module	B	easy	Python	2026-01-25 14:24:59.185686	t
1195	Q5. Which keyword is used for generators?	return	yield	gen	lambda	B	easy	Python	2026-01-25 14:24:59.185686	t
1196	Q6. What is the output of bool(0)?	True	False	0	Error	B	easy	Python	2026-01-25 14:24:59.185686	t
1197	Q7. Which operator is used for exponentiation?	*	^	**	//	C	easy	Python	2026-01-25 14:24:59.185686	t
1198	Q8. Which function returns length?	count()	size()	len()	length()	C	easy	Python	2026-01-25 14:24:59.185686	t
1199	Q9. What is PEP8?	Compiler	Interpreter	Style guide	Library	C	easy	Python	2026-01-25 14:24:59.185686	t
1200	Q10. Which module handles regex?	regex	re	match	pyre	B	easy	Python	2026-01-25 14:24:59.185686	t
1201	Q11. Which is a valid variable name?	1var	_var	var-1	var one	B	easy	Python	2026-01-25 14:24:59.185686	t
1202	Q12. Which keyword exits a loop?	stop	exit	break	end	C	easy	Python	2026-01-25 14:24:59.185686	t
1203	Q13. What does input() return?	int	float	string	boolean	C	easy	Python	2026-01-25 14:24:59.185686	t
1204	Q14. Which symbol is used for comments?	//	#	/*	--	B	easy	Python	2026-01-25 14:24:59.185686	t
1205	Q15. What is the output of print(2+3*2)?	10	7	12	Error	B	easy	Python	2026-01-25 14:24:59.185686	t
1206	Q16. What is list comprehension?	Loop	Compact list creation	Sorting method	Function	B	medium	Python	2026-01-25 14:24:59.185686	t
1207	Q17. What is slicing?	Sorting list	Extracting part of sequence	Looping	Indexing only	B	medium	Python	2026-01-25 14:24:59.185686	t
1208	Q18. Which is mutable?	tuple	string	list	int	C	medium	Python	2026-01-25 14:24:59.185686	t
1209	Q19. What does global keyword do?	Creates variable	Deletes variable	Access global variable	Locks variable	C	medium	Python	2026-01-25 14:24:59.185686	t
1210	Q20. What is lambda?	Loop	Anonymous function	Class	Decorator	B	medium	Python	2026-01-25 14:24:59.185686	t
1211	Q21. Which statement handles exceptions?	try-except	catch	throw	error	A	medium	Python	2026-01-25 14:24:59.185686	t
1212	Q22. What is shallow copy?	Copy values	Copy reference	Deep copy	No copy	B	medium	Python	2026-01-25 14:24:59.185686	t
1213	Q23. What does *args represent?	Dictionary	Multiple arguments	Single argument	Keyword only	B	medium	Python	2026-01-25 14:24:59.185686	t
1214	Q24. What does **kwargs represent?	Tuple	List	Dictionary	Set	C	medium	Python	2026-01-25 14:24:59.185686	t
1215	Q25. Which library is used for arrays?	pandas	numpy	math	arraylib	B	medium	Python	2026-01-25 14:24:59.185686	t
1216	Q26. Which keyword creates class?	struct	define	class	object	C	medium	Python	2026-01-25 14:24:59.185686	t
1217	Q27. What is None?	0	False	Null value	Empty string	C	medium	Python	2026-01-25 14:24:59.185686	t
1218	Q28. Which converts string to int?	str()	int()	float()	eval()	B	medium	Python	2026-01-25 14:24:59.185686	t
1219	Q29. What is default file mode?	read	write	append	binary	A	medium	Python	2026-01-25 14:24:59.185686	t
1220	Q30. Which loop is best when iterations unknown?	for	while	do-while	foreach	B	medium	Python	2026-01-25 14:24:59.185686	t
1221	Q31. Which collection has unique values?	list	tuple	set	dict	C	medium	Python	2026-01-25 14:24:59.185686	t
1222	Q32. What is dict key property?	Duplicate allowed	Immutable	Mutable	Ordered only	B	medium	Python	2026-01-25 14:24:59.185686	t
1223	Q33. What does pass do?	Skip iteration	Exit loop	Do nothing	Raise error	C	medium	Python	2026-01-25 14:24:59.185686	t
1224	Q34. Which function sorts list?	sort()	sorted()	both A & B	order()	C	medium	Python	2026-01-25 14:24:59.185686	t
1225	Q35. What is __name__ == \\"__main__\\"?	Loop	Entry check	Decorator	Import rule	B	medium	Python	2026-01-25 14:24:59.185686	t
1226	Q36. What is GIL?	Garbage collector	Global Interpreter Lock	Global Index List	None	B	hard	Python	2026-01-25 14:24:59.185686	t
1227	Q37. What is MRO?	Memory order	Method Resolution Order	Module Run Order	None	B	hard	Python	2026-01-25 14:24:59.185686	t
1228	Q38. What is decorator?	Design pattern	Function wrapper	Class	Module	B	hard	Python	2026-01-25 14:24:59.185686	t
1229	Q39. What is deep copy?	Reference copy	Value copy	Shallow copy	None	B	hard	Python	2026-01-25 14:24:59.185686	t
1230	Q40. What is monkey patching?	Runtime modification	Debugging	Testing	Compilation	A	hard	Python	2026-01-25 14:24:59.185686	t
1231	Q41. Which supports multiple inheritance?	Java	C	Python	HTML	C	hard	Python	2026-01-25 14:24:59.185686	t
1232	Q42. Which module supports threading?	process	threading	async	thread	B	hard	Python	2026-01-25 14:24:59.185686	t
1233	Q43. What is async/await?	Multithreading	Asynchronous programming	Loop	Generator	B	hard	Python	2026-01-25 14:24:59.185686	t
1234	Q44. Which is thread-safe?	List	Set	Dict	Queue	D	hard	Python	2026-01-25 14:24:59.185686	t
1235	Q45. What is pickle used for?	Encryption	Serialization	Compression	Hashing	B	hard	Python	2026-01-25 14:24:59.185686	t
1236	Q46. What is context manager?	Loop	Resource handler	Decorator	Exception	B	hard	Python	2026-01-25 14:24:59.185686	t
1237	Q47. Which keyword creates iterator?	iter	next	__iter__	yield	D	hard	Python	2026-01-25 14:24:59.185686	t
1238	Q48. What is __slots__?	Memory optimization	Loop control	Decorator	Compiler flag	A	hard	Python	2026-01-25 14:24:59.185686	t
1239	Q49. Which improves performance?	Recursion	Memoization	Iteration	None	B	hard	Python	2026-01-25 14:24:59.185686	t
1240	Q50. What is garbage collection?	Manual memory free	Automatic memory management	Memory leak	None	B	hard	Python	2026-01-25 14:24:59.185686	t
\.


--
-- Data for Name: quiz_attempts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.quiz_attempts (attempt_id, user_id, score, total_questions, time_taken, attempted_at, category) FROM stdin;
1	1	4	5	60	2026-01-24 20:12:11.914557	\N
2	1	3	6	51	2026-01-25 13:35:14.070194	\N
3	2	3	6	63	2026-01-26 08:03:47.622961	\N
4	1	2	6	64	2026-01-26 08:06:47.785916	\N
5	1	6	10	115	2026-01-26 08:18:43.655981	\N
6	1	0	7	31	2026-01-27 00:27:19.199853	\N
7	1	3	6	33	2026-01-27 01:06:20.268673	\N
8	1	1	5	16	2026-01-27 01:11:18.273221	\N
\.


--
-- Data for Name: user_answers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_answers (answer_id, attempt_id, question_id, user_answer, is_correct, answered_at) FROM stdin;
1	1	7	C	t	2026-01-24 20:12:11.914557
2	1	10	C	t	2026-01-24 20:12:11.914557
3	1	22	C	t	2026-01-24 20:12:11.914557
4	1	37	C	f	2026-01-24 20:12:11.914557
5	1	40	C	t	2026-01-24 20:12:11.914557
6	2	4	B	t	2026-01-25 13:35:14.070194
7	2	9	C	t	2026-01-25 13:35:14.070194
8	2	13	A	f	2026-01-25 13:35:14.070194
9	2	15	C	f	2026-01-25 13:35:14.070194
10	2	23	B	t	2026-01-25 13:35:14.070194
11	2	30	A	f	2026-01-25 13:35:14.070194
12	3	358	A	f	2026-01-26 08:03:47.622961
13	3	387	B	t	2026-01-26 08:03:47.622961
14	3	541	A	f	2026-01-26 08:03:47.622961
15	3	598	C	t	2026-01-26 08:03:47.622961
16	3	741	A	t	2026-01-26 08:03:47.622961
17	3	1232	D	f	2026-01-26 08:03:47.622961
18	4	186	C	t	2026-01-26 08:06:47.785916
19	4	558	B	t	2026-01-26 08:06:47.785916
20	4	762	C	f	2026-01-26 08:06:47.785916
21	4	996	A	f	2026-01-26 08:06:47.785916
22	4	1034	C	f	2026-01-26 08:06:47.785916
23	4	1148	D	f	2026-01-26 08:06:47.785916
24	5	252	D	f	2026-01-26 08:18:43.655981
25	5	462	A	f	2026-01-26 08:18:43.655981
26	5	463	A	t	2026-01-26 08:18:43.655981
27	5	494	D	f	2026-01-26 08:18:43.655981
28	5	527	C	t	2026-01-26 08:18:43.655981
29	5	554	C	t	2026-01-26 08:18:43.655981
30	5	787	A	t	2026-01-26 08:18:43.655981
31	5	912	C	f	2026-01-26 08:18:43.655981
32	5	1099	A	t	2026-01-26 08:18:43.655981
33	5	1158	B	t	2026-01-26 08:18:43.655981
34	6	63	C	f	2026-01-27 00:27:19.199853
35	6	234	C	f	2026-01-27 00:27:19.199853
36	6	533	C	f	2026-01-27 00:27:19.199853
37	6	625	A	f	2026-01-27 00:27:19.199853
38	6	843	C	f	2026-01-27 00:27:19.199853
39	6	897	C	f	2026-01-27 00:27:19.199853
40	6	921	C	f	2026-01-27 00:27:19.199853
41	7	15	A	t	2026-01-27 01:06:20.268673
42	7	119	A	f	2026-01-27 01:06:20.268673
43	7	208	A	f	2026-01-27 01:06:20.268673
44	7	218	A	t	2026-01-27 01:06:20.268673
45	7	659	C	t	2026-01-27 01:06:20.268673
46	7	1213	A	f	2026-01-27 01:06:20.268673
47	8	599	C	t	2026-01-27 01:11:18.273221
48	8	600	D	f	2026-01-27 01:11:18.273221
49	8	601	D	f	2026-01-27 01:11:18.273221
50	8	602	D	f	2026-01-27 01:11:18.273221
51	8	642	B	f	2026-01-27 01:11:18.273221
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (user_id, username, email, password_hash, full_name, created_at, is_admin) FROM stdin;
1	suganya	suganyaInbox32@gmail.com	scrypt:32768:8:1$pmUyR1mKdNMa5XqT$385bf397bd1265e7f219dd4b44523171acb6babb39ffd725335dc9c1f7c4d1cbb850c4da0c2a4d64862b09a7d7895d580b7f163238179cfce036e186abc6677e	suganya	2026-01-24 19:12:58.629258	f
2	ajay	xoboy2011ajay@gmail.com	scrypt:32768:8:1$AeE0mfR4nC4Ky7UB$070de74ec8c2ded97beefdc7a17b0f794d06fb3061bfb5dffb51e1eaabda35f2b48093e110b29b43ad132ecb7df85f5e94f6d1a0da33677c88d9aeae33430763	ajay	2026-01-26 07:56:19.535928	f
\.


--
-- Name: questions_question_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.questions_question_id_seq', 1240, true);


--
-- Name: quiz_attempts_attempt_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.quiz_attempts_attempt_id_seq', 8, true);


--
-- Name: user_answers_answer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.user_answers_answer_id_seq', 51, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_user_id_seq', 2, true);


--
-- Name: questions questions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.questions
    ADD CONSTRAINT questions_pkey PRIMARY KEY (question_id);


--
-- Name: quiz_attempts quiz_attempts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.quiz_attempts
    ADD CONSTRAINT quiz_attempts_pkey PRIMARY KEY (attempt_id);


--
-- Name: user_answers user_answers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_answers
    ADD CONSTRAINT user_answers_pkey PRIMARY KEY (answer_id);


--
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: idx_answers_attempt; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_answers_attempt ON public.user_answers USING btree (attempt_id);


--
-- Name: idx_answers_question; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_answers_question ON public.user_answers USING btree (question_id);


--
-- Name: idx_attempts_date; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_attempts_date ON public.quiz_attempts USING btree (attempted_at DESC);


--
-- Name: idx_attempts_score; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_attempts_score ON public.quiz_attempts USING btree (score DESC);


--
-- Name: idx_attempts_user; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_attempts_user ON public.quiz_attempts USING btree (user_id);


--
-- Name: idx_questions_active; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_questions_active ON public.questions USING btree (is_active);


--
-- Name: idx_questions_category; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_questions_category ON public.questions USING btree (category);


--
-- Name: idx_questions_difficulty; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_questions_difficulty ON public.questions USING btree (difficulty);


--
-- Name: idx_users_email; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_users_email ON public.users USING btree (email);


--
-- Name: idx_users_username; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_users_username ON public.users USING btree (username);


--
-- Name: quiz_attempts quiz_attempts_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.quiz_attempts
    ADD CONSTRAINT quiz_attempts_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


--
-- Name: user_answers user_answers_attempt_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_answers
    ADD CONSTRAINT user_answers_attempt_id_fkey FOREIGN KEY (attempt_id) REFERENCES public.quiz_attempts(attempt_id) ON DELETE CASCADE;


--
-- Name: user_answers user_answers_question_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_answers
    ADD CONSTRAINT user_answers_question_id_fkey FOREIGN KEY (question_id) REFERENCES public.questions(question_id) ON DELETE CASCADE;


--
-- Name: TABLE quiz_attempts; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.quiz_attempts TO quiz_user;


--
-- Name: TABLE users; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.users TO quiz_user;


--
-- Name: TABLE leaderboard_view; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.leaderboard_view TO quiz_user;


--
-- Name: TABLE questions; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.questions TO quiz_user;


--
-- Name: TABLE user_answers; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.user_answers TO quiz_user;


--
-- Name: TABLE question_stats; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.question_stats TO quiz_user;


--
-- Name: SEQUENCE questions_question_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON SEQUENCE public.questions_question_id_seq TO quiz_user;


--
-- Name: SEQUENCE quiz_attempts_attempt_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON SEQUENCE public.quiz_attempts_attempt_id_seq TO quiz_user;


--
-- Name: SEQUENCE user_answers_answer_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON SEQUENCE public.user_answers_answer_id_seq TO quiz_user;


--
-- Name: TABLE user_performance; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.user_performance TO quiz_user;


--
-- Name: SEQUENCE users_user_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON SEQUENCE public.users_user_id_seq TO quiz_user;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: public; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON SEQUENCES TO quiz_user;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: public; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON TABLES TO quiz_user;


--
-- PostgreSQL database dump complete
--

\unrestrict DqBvzBtK1eFkqnP93Ncw4jpJTRZbViThBNlMCxPCKEGKDuUesY2nzMPhsQ63ZKI

