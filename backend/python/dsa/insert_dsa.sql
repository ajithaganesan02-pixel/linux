-- =====================================================
-- QuizMaster - DSA Questions Insert Script
-- Total: 790 questions
-- Safe to run: Uses INSERT ... ON CONFLICT DO NOTHING
-- Difficulty: Basic→easy, Intermediate→medium, Advanced/Expert→hard
-- =====================================================

-- Ensure explanation column exists
ALTER TABLE questions ADD COLUMN IF NOT EXISTS explanation TEXT;

-- DSA Questions 1 to 50
INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, category, explanation)
VALUES
('What is a data structure?',
 'A programming language', 'A way to store and organize data', 'A compiler', 'An operating system',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
A data structure is used to store and organize data efficiently.
Option A is wrong because a programming language is used to write code.
Option C is wrong because a compiler translates code.
Option D is wrong because an operating system manages hardware and software.'),
('Which data structure follows First In First Out (FIFO)?',
 'Stack', 'Tree', 'Queue', 'Graph',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Queue follows FIFO where first inserted element is removed first.
Option A is wrong because Stack follows LIFO.
Option B is wrong because Tree is hierarchical.
Option D is wrong because Graph represents networks.'),
('Which data structure follows Last In First Out (LIFO)?',
 'Queue', 'Array', 'Stack', 'Linked List',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Stack removes the last inserted element first.
Option A is wrong because Queue follows FIFO.
Option B is wrong because Array is a linear collection.
Option D is wrong because Linked List stores nodes.'),
('What is the index of the first element in an array?',
 '0', '1', '-1', 'Depends on size',
 'A', 'easy', 'DSA',
 'Correct Answer: A.
Array indexing usually starts from 0.
Option B is wrong because indexing does not start at 1.
Option C is wrong because negative indexing is invalid.
Option D is wrong because index does not depend on size.'),
('Which data structure uses nodes and pointers?',
 'Array', 'Stack', 'Queue', 'Linked List',
 'D', 'easy', 'DSA',
 'Correct Answer: D.
Linked List consists of nodes connected using pointers.
Option A is wrong because arrays store contiguous memory.
Option B is wrong because stack is a logical structure.
Option C is wrong because queue follows FIFO.'),
('Which operation adds an element to a stack?',
 'Delete', 'Pop', 'Push', 'Peek',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Push operation inserts an element into stack.
Option A is wrong because delete removes data.
Option B is wrong because pop removes element.
Option D is wrong because peek only views top.'),
('Which operation removes an element from a stack?',
 'Push', 'Insert', 'Pop', 'Enqueue',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Pop removes the top element of stack.
Option A is wrong because push adds element.
Option B is wrong because insert is general.
Option D is wrong because enqueue is for queue.'),
('Which operation inserts an element into a queue?',
 'Push', 'Pop', 'Dequeue', 'Enqueue',
 'D', 'easy', 'DSA',
 'Correct Answer: D.
Enqueue adds an element to the queue.
Option A is wrong because push is stack operation.
Option B is wrong because pop removes element.
Option C is wrong because dequeue removes element.'),
('Which operation removes an element from a queue?',
 'Enqueue', 'Dequeue', 'Push', 'Peek',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Dequeue removes element from the front of queue.
Option A is wrong because enqueue adds element.
Option C is wrong because push is stack operation.
Option D is wrong because peek only views element.'),
('Which data structure stores elements in contiguous memory?',
 'Linked List', 'Graph', 'Tree', 'Array',
 'D', 'easy', 'DSA',
 'Correct Answer: D.
Array stores elements in continuous memory locations.
Option A is wrong because linked list uses nodes.
Option B is wrong because graph uses vertices.
Option C is wrong because tree is hierarchical.'),
('What is the time complexity to access an element in an array?',
 'O(n)', 'O(log n)', 'O(1)', 'O(n²)',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Array allows direct access using index.
Option A is wrong because linear time is not needed.
Option B is wrong because binary search is O(log n).
Option D is wrong because quadratic time is slow.'),
('Which data structure represents hierarchical relationships?',
 'Array', 'Queue', 'Tree', 'Stack',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Tree represents parent-child relationships.
Option A is wrong because array is linear.
Option B is wrong because queue is FIFO.
Option D is wrong because stack is LIFO.'),
('Which traversal visits root first in a tree?',
 'Inorder', 'Postorder', 'Preorder', 'Level order',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Preorder traversal visits root first.
Option A is wrong because inorder visits left first.
Option B is wrong because postorder visits root last.
Option D is wrong because level order is BFS.'),
('Which data structure is best for implementing recursion?',
 'Queue', 'Array', 'Stack', 'Graph',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Stack stores function calls during recursion.
Option A is wrong because queue is FIFO.
Option B is wrong because array does not manage calls.
Option D is wrong because graph is unrelated.'),
('What is the full form of DSA?',
 'Data Storage Algorithm', 'Digital System Architecture', 'Data Structure and Algorithm', 'Dynamic Software Analysis',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
DSA stands for Data Structure and Algorithm.
Option A is wrong because it is incorrect expansion.
Option B is wrong because it refers to hardware.
Option D is wrong because it is unrelated.'),
('Which data structure is used in Breadth First Search?',
 'Stack', 'Queue', 'Array', 'Tree',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
BFS uses queue to explore level by level.
Option A is wrong because stack is for DFS.
Option C is wrong because array does not control order.
Option D is wrong because tree is a structure.'),
('Which data structure is used in Depth First Search?',
 'Queue', 'Stack', 'Heap', 'Graph',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
DFS uses stack either explicitly or implicitly.
Option A is wrong because queue is for BFS.
Option C is wrong because heap is for priority.
Option D is wrong because graph is the input.'),
('Which sorting algorithm is the simplest?',
 'Merge Sort', 'Quick Sort', 'Bubble Sort', 'Heap Sort',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Bubble sort is simple and easy to understand.
Option A is wrong because merge sort is complex.
Option B is wrong because quick sort uses recursion.
Option D is wrong because heap sort uses heap.'),
('What is the worst case time complexity of Bubble Sort?',
 'O(n)', 'O(n log n)', 'O(n²)', 'O(log n)',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Bubble sort compares elements repeatedly.
Option A is wrong because it is too optimistic.
Option B is wrong because bubble sort is slower.
Option D is wrong because logarithmic is incorrect.'),
('Which sorting algorithm divides the array into two halves?',
 'Bubble Sort', 'Insertion Sort', 'Merge Sort', 'Selection Sort',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Merge sort divides array recursively.
Option A is wrong because bubble sort swaps elements.
Option B is wrong because insertion shifts elements.
Option D is wrong because selection finds minimum.'),
('Which data structure allows insertion and deletion at both ends?',
 'Stack', 'Deque', 'Queue', 'Array',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Deque allows insertion and deletion from both front and rear.
Option A is wrong because stack allows access only from top.
Option C is wrong because queue allows operations at one end.
Option D is wrong because array does not define such operations.'),
('Which data structure is non-linear?',
 'Array', 'Linked List', 'Stack', 'Tree',
 'D', 'easy', 'DSA',
 'Correct Answer: D.
Tree is a non-linear data structure.
Option A is wrong because array is linear.
Option B is wrong because linked list is linear.
Option C is wrong because stack is linear.'),
('What is the maximum number of children a binary tree node can have?',
 '1', '2', '3', 'Unlimited',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Binary tree allows at most two children.
Option A is wrong because node can have two children.
Option C is wrong because more than two is not allowed.
Option D is wrong because binary restricts children.'),
('Which traversal visits left subtree, root, then right subtree?',
 'Preorder', 'Postorder', 'Inorder', 'Level order',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Inorder traversal visits left, root, right.
Option A is wrong because preorder visits root first.
Option B is wrong because postorder visits root last.
Option D is wrong because level order is BFS.'),
('Which data structure is best for implementing undo operations?',
 'Queue', 'Array', 'Stack', 'Tree',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Stack follows LIFO, useful for undo operations.
Option A is wrong because queue follows FIFO.
Option B is wrong because array lacks control.
Option D is wrong because tree is hierarchical.'),
('What is the time complexity of linear search in worst case?',
 'O(1)', 'O(log n)', 'O(n)', 'O(n²)',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Linear search checks each element one by one.
Option A is wrong because constant time is not guaranteed.
Option B is wrong because it is for binary search.
Option D is wrong because quadratic time is incorrect.'),
('Which searching technique requires sorted data?',
 'Linear Search', 'Binary Search', 'Hashing', 'DFS',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Binary search works only on sorted data.
Option A is wrong because linear search needs no sorting.
Option C is wrong because hashing uses keys.
Option D is wrong because DFS is traversal.'),
('Which sorting algorithm repeatedly selects the smallest element?',
 'Bubble Sort', 'Insertion Sort', 'Selection Sort', 'Quick Sort',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Selection sort selects the minimum element repeatedly.
Option A is wrong because bubble swaps adjacent elements.
Option B is wrong because insertion inserts elements.
Option D is wrong because quick sort uses partitioning.'),
('What does a stack overflow mean?',
 'Deleting element from empty stack', 'Inserting element into full stack', 'Accessing random element', 'Sorting stack',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Stack overflow occurs when stack is full.
Option A is wrong because that is underflow.
Option C is wrong because random access is not allowed.
Option D is wrong because sorting is unrelated.'),
('What does stack underflow indicate?',
 'Stack is full', 'Stack is sorted', 'Deletion from empty stack', 'Insertion into stack',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Underflow occurs when deleting from empty stack.
Option A is wrong because that is overflow.
Option B is wrong because sorting is irrelevant.
Option D is wrong because insertion causes overflow.'),
('Which data structure is used to implement priority queue?',
 'Array', 'Linked List', 'Heap', 'Stack',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Heap efficiently implements priority queue.
Option A is wrong because array is inefficient.
Option B is wrong because linked list is slow.
Option D is wrong because stack has no priority.'),
('What is the root node in a tree?',
 'First inserted node', 'Last inserted node', 'Topmost node', 'Bottom node',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Root is the topmost node in a tree.
Option A is wrong because insertion order does not define root.
Option B is wrong because last inserted is irrelevant.
Option D is wrong because bottom nodes are leaves.'),
('Which data structure is best for BFS traversal?',
 'Stack', 'Queue', 'Heap', 'Array',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Queue processes nodes level by level in BFS.
Option A is wrong because stack is used in DFS.
Option C is wrong because heap is for priority.
Option D is wrong because array does not manage order.'),
('What is a leaf node?',
 'Node with two children', 'Node with one child', 'Node with no children', 'Root node',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Leaf node has no children.
Option A is wrong because it has children.
Option B is wrong because it has a child.
Option D is wrong because root may have children.'),
('Which sorting algorithm uses divide and conquer?',
 'Bubble Sort', 'Insertion Sort', 'Merge Sort', 'Selection Sort',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Merge sort uses divide and conquer technique.
Option A is wrong because bubble sort uses swapping.
Option B is wrong because insertion shifts elements.
Option D is wrong because selection finds minimum.'),
('What is the best case time complexity of Bubble Sort?',
 'O(n)', 'O(n log n)', 'O(n²)', 'O(log n)',
 'A', 'easy', 'DSA',
 'Correct Answer: A.
Best case occurs when array is already sorted.
Option B is wrong because bubble sort does not use log.
Option C is wrong because worst case is n².
Option D is wrong because log time is not possible.'),
('Which data structure is used for function calls?',
 'Queue', 'Stack', 'Tree', 'Graph',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Function calls are stored in call stack.
Option A is wrong because queue is FIFO.
Option C is wrong because tree stores hierarchy.
Option D is wrong because graph stores connections.'),
('Which data structure stores key-value pairs?',
 'Array', 'Stack', 'Hash Table', 'Queue',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Hash table stores data as key-value pairs.
Option A is wrong because array stores values only.
Option B is wrong because stack stores sequence.
Option D is wrong because queue is FIFO.'),
('Which data structure uses hashing?',
 'Array', 'Linked List', 'Hash Table', 'Stack',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Hash table uses hash functions.
Option A is wrong because array uses index.
Option B is wrong because linked list uses pointers.
Option D is wrong because stack is LIFO.'),
('Which traversal technique uses a queue?',
 'DFS', 'Inorder', 'Preorder', 'BFS',
 'D', 'easy', 'DSA',
 'Correct Answer: D.
BFS uses queue to traverse level by level.
Option A is wrong because DFS uses stack.
Option B is wrong because inorder is DFS.
Option C is wrong because preorder is DFS.'),
('Which operation retrieves the top element of stack without removing it?',
 'Push', 'Pop', 'Peek', 'Insert',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Peek returns top element without removal.
Option A is wrong because push adds element.
Option B is wrong because pop removes element.
Option D is wrong because insert is generic.'),
('Which data structure can grow and shrink dynamically?',
 'Array', 'Linked List', 'Static Stack', 'Static Queue',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Linked list size can change dynamically.
Option A is wrong because array size is fixed.
Option C is wrong because static stack is fixed.
Option D is wrong because static queue is fixed.'),
('Which sorting algorithm is also known as sinking sort?',
 'Bubble Sort', 'Merge Sort', 'Quick Sort', 'Heap Sort',
 'A', 'easy', 'DSA',
 'Correct Answer: A.
Bubble sort is called sinking sort.
Option B is wrong because merge uses divide.
Option C is wrong because quick uses partition.
Option D is wrong because heap uses tree.'),
('Which data structure is used in expression evaluation?',
 'Queue', 'Tree', 'Stack', 'Array',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Stack is used to evaluate expressions.
Option A is wrong because queue is FIFO.
Option B is wrong because tree represents expression.
Option D is wrong because array stores values.'),
('What is the height of a single node tree?',
 '0', '1', '2', 'Depends on value',
 'A', 'easy', 'DSA',
 'Correct Answer: A.
Height of a single node tree is 0.
Option B is wrong because height counts edges.
Option C is wrong because more nodes are needed.
Option D is wrong because value does not matter.'),
('Which data structure is best for implementing recursion?',
 'Queue', 'Array', 'Stack', 'Heap',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Recursion uses stack memory.
Option A is wrong because queue is FIFO.
Option B is wrong because array lacks control.
Option D is wrong because heap stores priority.'),
('Which operation is performed at the rear end of a queue?',
 'Dequeue', 'Peek', 'Enqueue', 'Pop',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Enqueue inserts element at rear.
Option A is wrong because dequeue removes front.
Option B is wrong because peek only views.
Option D is wrong because pop is stack operation.'),
('Which sorting algorithm is best for small datasets?',
 'Quick Sort', 'Merge Sort', 'Insertion Sort', 'Heap Sort',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Insertion sort works efficiently for small data.
Option A is wrong because quick has overhead.
Option B is wrong because merge uses extra space.
Option D is wrong because heap is complex.'),
('Which data structure represents network connections?',
 'Tree', 'Array', 'Graph', 'Stack',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Graph represents networks using nodes and edges.
Option A is wrong because tree is hierarchical.
Option B is wrong because array is linear.
Option D is wrong because stack is LIFO.'),
('Which traversal technique uses recursion?',
 'BFS', 'Level order', 'DFS', 'Circular traversal',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
DFS commonly uses recursion.
Option A is wrong because BFS uses queue.
Option B is wrong because level order is BFS.
Option D is wrong because circular traversal is invalid.')
ON CONFLICT DO NOTHING;

-- DSA Questions 51 to 100
INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, category, explanation)
VALUES
('Which data structure is used to store hierarchical data?',
 'Array', 'Tree', 'Queue', 'Stack',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Tree stores data in hierarchical form.
Option A is wrong because array is linear.
Option C is wrong because queue is FIFO.
Option D is wrong because stack is LIFO.'),
('Which sorting algorithm compares adjacent elements?',
 'Selection Sort', 'Insertion Sort', 'Bubble Sort', 'Merge Sort',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Bubble sort compares adjacent elements repeatedly.
Option A is wrong because selection finds minimum.
Option B is wrong because insertion shifts elements.
Option D is wrong because merge divides array.'),
('Which data structure uses a circular form?',
 'Linear Queue', 'Circular Queue', 'Stack', 'Tree',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Circular queue connects last position to first.
Option A is wrong because linear queue is straight.
Option C is wrong because stack is linear.
Option D is wrong because tree is hierarchical.'),
('What is the minimum number of edges in a tree with n nodes?',
 'n', 'n-1', 'n+1', '2n',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
A tree with n nodes has exactly n-1 edges.
Option A is wrong because edges are fewer.
Option C is wrong because extra edge creates cycle.
Option D is wrong because it is incorrect.'),
('Which data structure is best for implementing backtracking?',
 'Queue', 'Stack', 'Heap', 'Array',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Stack supports backtracking using LIFO.
Option A is wrong because queue is FIFO.
Option C is wrong because heap uses priority.
Option D is wrong because array lacks control.'),
('Which search algorithm works on unsorted data?',
 'Binary Search', 'Linear Search', 'Jump Search', 'Interpolation Search',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Linear search does not require sorted data.
Option A is wrong because binary needs sorted array.
Option C is wrong because jump needs sorted data.
Option D is wrong because interpolation needs sorted data.'),
('Which data structure is used in parentheses checking?',
 'Queue', 'Array', 'Stack', 'Tree',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Stack helps track opening and closing brackets.
Option A is wrong because queue is FIFO.
Option B is wrong because array lacks logic.
Option D is wrong because tree is unrelated.'),
('Which sorting algorithm places elements in correct position one by one?',
 'Insertion Sort', 'Bubble Sort', 'Quick Sort', 'Heap Sort',
 'A', 'easy', 'DSA',
 'Correct Answer: A.
Insertion sort inserts elements into sorted part.
Option B is wrong because bubble swaps elements.
Option C is wrong because quick partitions.
Option D is wrong because heap uses tree.'),
('What is the main disadvantage of arrays?',
 'Slow access', 'Fixed size', 'Uses pointers', 'Complex structure',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Array size is fixed and cannot grow dynamically.
Option A is wrong because access is fast.
Option C is wrong because arrays do not use pointers.
Option D is wrong because array is simple.'),
('Which data structure is best for implementing playlists?',
 'Stack', 'Queue', 'Linked List', 'Tree',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Linked list allows easy insertion and deletion.
Option A is wrong because stack restricts order.
Option B is wrong because queue is FIFO.
Option D is wrong because tree is hierarchical.'),
('Which traversal visits root last?',
 'Preorder', 'Inorder', 'Postorder', 'Level order',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Postorder traversal visits root at the end.
Option A is wrong because preorder visits root first.
Option B is wrong because inorder visits middle.
Option D is wrong because level order is BFS.'),
('Which data structure is used to reverse a string?',
 'Queue', 'Tree', 'Stack', 'Graph',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Stack reverses order using LIFO.
Option A is wrong because queue maintains order.
Option B is wrong because tree is hierarchical.
Option D is wrong because graph is unrelated.'),
('Which sorting algorithm is stable?',
 'Quick Sort', 'Heap Sort', 'Bubble Sort', 'Selection Sort',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Bubble sort maintains relative order of elements.
Option A is wrong because quick is unstable.
Option B is wrong because heap is unstable.
Option D is wrong because selection is unstable.'),
('Which data structure uses priority?',
 'Queue', 'Stack', 'Priority Queue', 'Array',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Priority queue removes elements based on priority.
Option A is wrong because queue is FIFO.
Option B is wrong because stack is LIFO.
Option D is wrong because array has no priority.'),
('Which search algorithm divides the list into halves?',
 'Linear Search', 'Binary Search', 'DFS', 'BFS',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Binary search divides list into halves.
Option A is wrong because linear checks one by one.
Option C is wrong because DFS is traversal.
Option D is wrong because BFS is traversal.'),
('Which data structure stores elements sequentially?',
 'Graph', 'Tree', 'Array', 'Heap',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Array stores elements sequentially.
Option A is wrong because graph is network.
Option B is wrong because tree is hierarchical.
Option D is wrong because heap is tree-based.'),
('What is the default order of stack operations?',
 'FIFO', 'LIFO', 'Random', 'Priority-based',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Stack follows Last In First Out.
Option A is wrong because FIFO is queue.
Option C is wrong because access is controlled.
Option D is wrong because stack has no priority.'),
('Which data structure is best for BFS in graphs?',
 'Stack', 'Queue', 'Heap', 'Array',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Queue ensures level-wise traversal.
Option A is wrong because stack is for DFS.
Option C is wrong because heap is for priority.
Option D is wrong because array lacks order control.'),
('Which sorting algorithm uses pivot element?',
 'Merge Sort', 'Quick Sort', 'Bubble Sort', 'Insertion Sort',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Quick sort uses pivot for partitioning.
Option A is wrong because merge divides equally.
Option C is wrong because bubble swaps.
Option D is wrong because insertion shifts.'),
('Which data structure is suitable for call history?',
 'Queue', 'Stack', 'Tree', 'Graph',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Call history follows LIFO order.
Option A is wrong because queue is FIFO.
Option C is wrong because tree is hierarchical.
Option D is wrong because graph is network-based.'),
('Which data structure uses nodes connected by edges?',
 'Array', 'Stack', 'Graph', 'Queue',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Graph consists of vertices and edges.
Option A is wrong because array is linear.
Option B is wrong because stack is linear.
Option D is wrong because queue is FIFO.'),
('Which operation checks whether stack is empty?',
 'Push', 'Pop', 'IsEmpty', 'Peek',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
IsEmpty checks stack condition.
Option A is wrong because push inserts.
Option B is wrong because pop removes.
Option D is wrong because peek views element.'),
('Which data structure is best for browser back button?',
 'Queue', 'Stack', 'Array', 'Tree',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Stack stores previously visited pages.
Option A is wrong because queue is FIFO.
Option C is wrong because array lacks control.
Option D is wrong because tree is hierarchical.'),
('Which sorting algorithm has best case O(n)?',
 'Bubble Sort', 'Merge Sort', 'Quick Sort', 'Heap Sort',
 'A', 'easy', 'DSA',
 'Correct Answer: A.
Bubble sort best case occurs when sorted.
Option B is wrong because merge is O(n log n).
Option C is wrong because quick depends on pivot.
Option D is wrong because heap is O(n log n).'),
('Which data structure is dynamic in nature?',
 'Array', 'Linked List', 'Static Stack', 'Static Queue',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Linked list can grow and shrink dynamically.
Option A is wrong because array is fixed.
Option C is wrong because static stack is fixed.
Option D is wrong because static queue is fixed.'),
('Which traversal is also known as breadth traversal?',
 'DFS', 'Inorder', 'BFS', 'Postorder',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
BFS is called breadth traversal.
Option A is wrong because DFS is depth traversal.
Option B is wrong because inorder is DFS.
Option D is wrong because postorder is DFS.'),
('Which data structure is used for scheduling processes?',
 'Stack', 'Queue', 'Tree', 'Array',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Queue is used in CPU scheduling.
Option A is wrong because stack is LIFO.
Option C is wrong because tree is hierarchical.
Option D is wrong because array lacks control.'),
('Which sorting algorithm is fastest on average?',
 'Bubble Sort', 'Insertion Sort', 'Quick Sort', 'Selection Sort',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Quick sort has good average performance.
Option A is wrong because bubble is slow.
Option B is wrong because insertion is slow.
Option D is wrong because selection is slow.'),
('Which data structure supports random access?',
 'Linked List', 'Stack', 'Queue', 'Array',
 'D', 'easy', 'DSA',
 'Correct Answer: D.
Array allows random access using index.
Option A is wrong because linked list is sequential.
Option B is wrong because stack is controlled.
Option C is wrong because queue is controlled.'),
('Which data structure is used to represent social networks?',
 'Tree', 'Stack', 'Graph', 'Queue',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Graph models relationships in networks.
Option A is wrong because tree is hierarchical.
Option B is wrong because stack is linear.
Option D is wrong because queue is FIFO.'),
('Which operation removes the front element of queue?',
 'Enqueue', 'Pop', 'Dequeue', 'Peek',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Dequeue removes front element.
Option A is wrong because enqueue adds element.
Option B is wrong because pop is stack operation.
Option D is wrong because peek views element.'),
('Which data structure is best for expression conversion?',
 'Queue', 'Stack', 'Tree', 'Array',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Stack is used for infix to postfix conversion.
Option A is wrong because queue is FIFO.
Option C is wrong because tree stores expression.
Option D is wrong because array stores data.'),
('Which sorting algorithm uses heap data structure?',
 'Quick Sort', 'Heap Sort', 'Bubble Sort', 'Insertion Sort',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Heap sort is based on heap.
Option A is wrong because quick uses partition.
Option C is wrong because bubble swaps.
Option D is wrong because insertion shifts.'),
('Which data structure allows duplicate values?',
 'Set', 'Array', 'Tree', 'Graph',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Array can store duplicate values.
Option A is wrong because set stores unique.
Option C is wrong because tree may restrict.
Option D is wrong because graph stores nodes.'),
('Which traversal prints nodes level by level?',
 'DFS', 'Inorder', 'Level Order', 'Postorder',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Level order traversal visits level-wise.
Option A is wrong because DFS goes deep.
Option B is wrong because inorder is DFS.
Option D is wrong because postorder is DFS.'),
('Which data structure is used in job scheduling?',
 'Stack', 'Queue', 'Tree', 'Graph',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Queue manages jobs in order.
Option A is wrong because stack is LIFO.
Option C is wrong because tree is hierarchical.
Option D is wrong because graph is network.'),
('Which data structure has fast insertion and deletion?',
 'Array', 'Linked List', 'Stack', 'Queue',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Linked list allows easy insertion and deletion.
Option A is wrong because shifting is needed.
Option C is wrong because stack is restricted.
Option D is wrong because queue is restricted.'),
('Which algorithm finds shortest path?',
 'DFS', 'BFS', 'Dijkstra', 'Bubble Sort',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Dijkstra finds shortest path.
Option A is wrong because DFS explores depth.
Option B is wrong because BFS is unweighted.
Option D is wrong because bubble is sorting.'),
('Which data structure stores elements in sorted order?',
 'Heap', 'Stack', 'Queue', 'Graph',
 'A', 'easy', 'DSA',
 'Correct Answer: A.
Heap maintains partial order.
Option B is wrong because stack is LIFO.
Option C is wrong because queue is FIFO.
Option D is wrong because graph is network.'),
('Which operation inserts element at front in deque?',
 'EnqueueRear', 'Push', 'EnqueueFront', 'Pop',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
EnqueueFront inserts at front.
Option A is wrong because it inserts at rear.
Option B is wrong because push is stack.
Option D is wrong because pop removes.'),
('Which data structure is best for implementing cache?',
 'Stack', 'Queue', 'Hash Table', 'Tree',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Hash table provides fast access.
Option A is wrong because stack is LIFO.
Option B is wrong because queue is FIFO.
Option D is wrong because tree is slower.'),
('Which sorting algorithm is comparison based?',
 'Bubble Sort', 'Counting Sort', 'Radix Sort', 'Bucket Sort',
 'A', 'easy', 'DSA',
 'Correct Answer: A.
Bubble sort compares elements.
Option B is wrong because counting uses keys.
Option C is wrong because radix uses digits.
Option D is wrong because bucket uses ranges.'),
('Which data structure supports FIFO?',
 'Stack', 'Queue', 'Heap', 'Tree',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Queue follows First In First Out.
Option A is wrong because stack is LIFO.
Option C is wrong because heap is priority.
Option D is wrong because tree is hierarchical.'),
('Which traversal uses stack internally?',
 'BFS', 'DFS', 'Level Order', 'Circular',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
DFS uses stack internally.
Option A is wrong because BFS uses queue.
Option C is wrong because level order uses queue.
Option D is wrong because circular is invalid.'),
('Which data structure is suitable for dynamic memory?',
 'Array', 'Linked List', 'Static Stack', 'Static Queue',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Linked list uses dynamic memory allocation.
Option A is wrong because array is fixed.
Option C is wrong because static stack is fixed.
Option D is wrong because static queue is fixed.'),
('Which operation returns front element without removing?',
 'Dequeue', 'Enqueue', 'Peek', 'Pop',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Peek shows element without removal.
Option A is wrong because dequeue removes.
Option B is wrong because enqueue inserts.
Option D is wrong because pop removes.'),
('Which data structure is used in undo-redo feature?',
 'Queue', 'Stack', 'Tree', 'Graph',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Stack supports undo and redo.
Option A is wrong because queue is FIFO.
Option C is wrong because tree is hierarchical.
Option D is wrong because graph is network.'),
('Which sorting algorithm is slowest?',
 'Bubble Sort', 'Quick Sort', 'Merge Sort', 'Heap Sort',
 'A', 'easy', 'DSA',
 'Correct Answer: A.
Bubble sort has highest time complexity.
Option B is wrong because quick is faster.
Option C is wrong because merge is efficient.
Option D is wrong because heap is efficient.'),
('Which data structure represents parent-child relationship?',
 'Graph', 'Tree', 'Queue', 'Stack',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Tree models parent-child structure.
Option A is wrong because graph is general.
Option C is wrong because queue is linear.
Option D is wrong because stack is linear.'),
('Which traversal is depth based?',
 'BFS', 'Level Order', 'DFS', 'Circular',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
DFS explores depth before breadth.
Option A is wrong because BFS is breadth.
Option B is wrong because level order is BFS.
Option D is wrong because circular is invalid.')
ON CONFLICT DO NOTHING;

-- DSA Questions 101 to 150
INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, category, explanation)
VALUES
('What is the default initial index of an array?',
 '1', '0', '-1', 'Depends on compiler',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Array indexing starts from 0 in most programming languages.
Option A is wrong because index does not start from 1.
Option C is wrong because negative indexing is invalid.
Option D is wrong because compiler does not change indexing.'),
('Which data structure is best for implementing LRU cache?',
 'Stack', 'Queue', 'Linked List and Hash Map', 'Tree',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
LRU cache uses linked list with hash map.
Option A is wrong because stack cannot track usage.
Option B is wrong because queue lacks random access.
Option D is wrong because tree is inefficient.'),
('Which operation is not allowed in stack?',
 'Push', 'Pop', 'Peek', 'Random access',
 'D', 'easy', 'DSA',
 'Correct Answer: D.
Stack does not allow random access.
Option A is wrong because push is allowed.
Option B is wrong because pop is allowed.
Option C is wrong because peek is allowed.'),
('Which data structure can be implemented using array?',
 'Stack', 'Queue', 'Deque', 'All of the above',
 'D', 'easy', 'DSA',
 'Correct Answer: D.
All listed structures can be implemented using arrays.
Option A is wrong because it is incomplete.
Option B is wrong because it is incomplete.
Option C is wrong because it is incomplete.'),
('Which data structure is used to store edges and vertices?',
 'Tree', 'Graph', 'Array', 'Stack',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Graph consists of vertices and edges.
Option A is wrong because tree is hierarchical.
Option C is wrong because array is linear.
Option D is wrong because stack is LIFO.'),
('What is the time complexity of accessing top element in stack?',
 'O(n)', 'O(log n)', 'O(1)', 'O(n²)',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Top element can be accessed directly.
Option A is wrong because traversal is not needed.
Option B is wrong because no division is involved.
Option D is wrong because quadratic time is incorrect.'),
('Which data structure is used in infix to postfix conversion?',
 'Queue', 'Stack', 'Tree', 'Graph',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Stack is used to manage operators.
Option A is wrong because queue is FIFO.
Option C is wrong because tree stores expression.
Option D is wrong because graph is unrelated.'),
('Which sorting algorithm repeatedly swaps adjacent elements?',
 'Insertion Sort', 'Bubble Sort', 'Merge Sort', 'Quick Sort',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Bubble sort swaps adjacent elements.
Option A is wrong because insertion shifts elements.
Option C is wrong because merge divides array.
Option D is wrong because quick partitions.'),
('Which data structure is used to maintain sorted data dynamically?',
 'Array', 'Heap', 'Stack', 'Queue',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Heap maintains partial order dynamically.
Option A is wrong because array needs sorting.
Option C is wrong because stack is LIFO.
Option D is wrong because queue is FIFO.'),
('Which algorithm is used to find minimum spanning tree?',
 'DFS', 'BFS', 'Prim’s Algorithm', 'Bubble Sort',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Prim’s algorithm finds MST.
Option A is wrong because DFS is traversal.
Option B is wrong because BFS is traversal.
Option D is wrong because bubble is sorting.'),
('Which data structure uses hash function?',
 'Stack', 'Queue', 'Hash Table', 'Tree',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Hash table uses hash function.
Option A is wrong because stack is LIFO.
Option B is wrong because queue is FIFO.
Option D is wrong because tree uses hierarchy.'),
('Which operation removes last element from array?',
 'Insert', 'Delete', 'Pop', 'Push',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Pop removes the last element.
Option A is wrong because insert adds.
Option B is wrong because delete is general.
Option D is wrong because push adds.'),
('Which data structure is best for storing polynomial expressions?',
 'Array', 'Linked List', 'Stack', 'Queue',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Linked list efficiently stores polynomial terms.
Option A is wrong because array wastes space.
Option C is wrong because stack restricts access.
Option D is wrong because queue is FIFO.'),
('Which traversal visits root between left and right?',
 'Preorder', 'Inorder', 'Postorder', 'Level order',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Inorder traversal visits root in between.
Option A is wrong because preorder visits root first.
Option C is wrong because postorder visits root last.
Option D is wrong because level order is BFS.'),
('Which data structure allows insertion at both ends?',
 'Queue', 'Deque', 'Stack', 'Tree',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Deque allows insertion at both ends.
Option A is wrong because queue is one-directional.
Option C is wrong because stack is top-based.
Option D is wrong because tree is hierarchical.'),
('Which algorithm is used for searching in sorted array?',
 'Linear Search', 'Binary Search', 'DFS', 'BFS',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Binary search requires sorted array.
Option A is wrong because it checks sequentially.
Option C is wrong because DFS is traversal.
Option D is wrong because BFS is traversal.'),
('Which data structure is used in syntax parsing?',
 'Queue', 'Stack', 'Array', 'Graph',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Stack is used in syntax parsing.
Option A is wrong because queue is FIFO.
Option C is wrong because array stores data.
Option D is wrong because graph is unrelated.'),
('Which sorting algorithm has worst case O(n²)?',
 'Merge Sort', 'Quick Sort', 'Bubble Sort', 'Heap Sort',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Bubble sort has worst case O(n²).
Option A is wrong because merge is O(n log n).
Option B is wrong because quick average is fast.
Option D is wrong because heap is O(n log n).'),
('Which data structure is ideal for BFS traversal?',
 'Stack', 'Queue', 'Array', 'Tree',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Queue is used in BFS.
Option A is wrong because stack is for DFS.
Option C is wrong because array lacks order.
Option D is wrong because tree is structure.'),
('Which structure follows LIFO?',
 'Queue', 'Stack', 'Deque', 'Graph',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Stack follows Last In First Out.
Option A is wrong because queue is FIFO.
Option C is wrong because deque is flexible.
Option D is wrong because graph is network.'),
('Which data structure supports dynamic size?',
 'Array', 'Linked List', 'Static Stack', 'Static Queue',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Linked list can grow dynamically.
Option A is wrong because array is fixed.
Option C is wrong because static stack is fixed.
Option D is wrong because static queue is fixed.'),
('Which operation inserts element at rear of queue?',
 'Dequeue', 'Peek', 'Enqueue', 'Pop',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Enqueue inserts element at rear.
Option A is wrong because dequeue removes.
Option B is wrong because peek views.
Option D is wrong because pop is stack operation.'),
('Which data structure is used to reverse a list?',
 'Queue', 'Stack', 'Tree', 'Graph',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Stack reverses order using LIFO.
Option A is wrong because queue preserves order.
Option C is wrong because tree is hierarchical.
Option D is wrong because graph is unrelated.'),
('Which algorithm is used to sort data by comparing?',
 'Radix Sort', 'Counting Sort', 'Bubble Sort', 'Bucket Sort',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Bubble sort is comparison based.
Option A is wrong because radix is non-comparison.
Option B is wrong because counting is non-comparison.
Option D is wrong because bucket is non-comparison.'),
('Which data structure stores unique keys?',
 'Array', 'Set', 'Stack', 'Queue',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Set stores unique elements.
Option A is wrong because array allows duplicates.
Option C is wrong because stack allows duplicates.
Option D is wrong because queue allows duplicates.'),
('Which traversal uses recursion most commonly?',
 'BFS', 'DFS', 'Level Order', 'Circular',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
DFS commonly uses recursion.
Option A is wrong because BFS uses queue.
Option C is wrong because level order is BFS.
Option D is wrong because circular is invalid.'),
('Which data structure is best for adjacency list?',
 'Array', 'Linked List', 'Stack', 'Queue',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Linked list is used in adjacency list.
Option A is wrong because array wastes space.
Option C is wrong because stack restricts access.
Option D is wrong because queue is FIFO.'),
('Which data structure is used for priority scheduling?',
 'Stack', 'Queue', 'Priority Queue', 'Array',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Priority queue schedules based on priority.
Option A is wrong because stack is LIFO.
Option B is wrong because queue is FIFO.
Option D is wrong because array has no priority.'),
('Which sorting algorithm is best for nearly sorted data?',
 'Insertion Sort', 'Bubble Sort', 'Heap Sort', 'Quick Sort',
 'A', 'easy', 'DSA',
 'Correct Answer: A.
Insertion sort is efficient for nearly sorted data.
Option B is wrong because bubble is slower.
Option C is wrong because heap has overhead.
Option D is wrong because quick may degrade.'),
('Which data structure uses pointers?',
 'Array', 'Linked List', 'Stack', 'Queue',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Linked list nodes use pointers.
Option A is wrong because array uses index.
Option C is wrong because stack is abstract.
Option D is wrong because queue is abstract.'),
('Which data structure represents many-to-many relationships?',
 'Tree', 'Graph', 'Stack', 'Queue',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Graph represents complex relationships.
Option A is wrong because tree is one-to-many.
Option C is wrong because stack is linear.
Option D is wrong because queue is linear.'),
('Which operation checks top element without deletion?',
 'Pop', 'Push', 'Peek', 'Insert',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Peek views top element without removal.
Option A is wrong because pop removes.
Option B is wrong because push inserts.
Option D is wrong because insert adds.'),
('Which data structure is best for implementing editor undo?',
 'Queue', 'Stack', 'Tree', 'Graph',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Undo operations use stack.
Option A is wrong because queue is FIFO.
Option C is wrong because tree is hierarchical.
Option D is wrong because graph is network.'),
('Which traversal prints left child before right child?',
 'Inorder', 'Preorder', 'Postorder', 'Level order',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Preorder visits root then left.
Option A is wrong because root is in middle.
Option C is wrong because root is last.
Option D is wrong because level order is BFS.'),
('Which data structure is used to store sparse matrix?',
 'Array', 'Linked List', 'Stack', 'Queue',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Linked list efficiently stores sparse matrix.
Option A is wrong because array wastes space.
Option C is wrong because stack restricts access.
Option D is wrong because queue is FIFO.'),
('Which algorithm sorts by selecting minimum repeatedly?',
 'Bubble Sort', 'Selection Sort', 'Insertion Sort', 'Quick Sort',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Selection sort selects minimum each time.
Option A is wrong because bubble swaps.
Option C is wrong because insertion shifts.
Option D is wrong because quick partitions.'),
('Which data structure stores nodes in hierarchy?',
 'Array', 'Tree', 'Stack', 'Queue',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Tree stores data hierarchically.
Option A is wrong because array is linear.
Option C is wrong because stack is linear.
Option D is wrong because queue is linear.'),
('Which algorithm is best for shortest path in weighted graph?',
 'BFS', 'DFS', 'Dijkstra', 'Bubble Sort',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Dijkstra works for weighted graphs.
Option A is wrong because BFS is for unweighted.
Option B is wrong because DFS does not find shortest.
Option D is wrong because bubble is sorting.'),
('Which data structure is best for memory management?',
 'Stack', 'Queue', 'Linked List', 'Tree',
 'A', 'easy', 'DSA',
 'Correct Answer: A.
Stack manages memory using call stack.
Option B is wrong because queue is FIFO.
Option C is wrong because linked list stores data.
Option D is wrong because tree is hierarchical.'),
('Which sorting algorithm uses divide and conquer?',
 'Bubble Sort', 'Selection Sort', 'Merge Sort', 'Insertion Sort',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Merge sort uses divide and conquer.
Option A is wrong because bubble swaps.
Option B is wrong because selection selects.
Option D is wrong because insertion shifts.'),
('Which data structure is used in compiler parsing?',
 'Queue', 'Stack', 'Graph', 'Array',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Stack is used in parsing.
Option A is wrong because queue is FIFO.
Option C is wrong because graph is unrelated.
Option D is wrong because array stores data.'),
('Which data structure supports bidirectional traversal?',
 'Array', 'Linked List', 'Stack', 'Queue',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Doubly linked list allows bidirectional traversal.
Option A is wrong because array is indexed.
Option C is wrong because stack is LIFO.
Option D is wrong because queue is FIFO.'),
('Which traversal visits nodes level-wise?',
 'DFS', 'Inorder', 'Level Order', 'Postorder',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Level order visits nodes level by level.
Option A is wrong because DFS goes deep.
Option B is wrong because inorder is DFS.
Option D is wrong because postorder is DFS.'),
('Which data structure is best for adjacency matrix?',
 'Array', 'Linked List', 'Stack', 'Queue',
 'A', 'easy', 'DSA',
 'Correct Answer: A.
Adjacency matrix uses array.
Option B is wrong because list is for adjacency list.
Option C is wrong because stack is unrelated.
Option D is wrong because queue is unrelated.'),
('Which sorting algorithm is in-place?',
 'Merge Sort', 'Quick Sort', 'Counting Sort', 'Radix Sort',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Quick sort is in-place.
Option A is wrong because merge uses extra space.
Option C is wrong because counting uses extra array.
Option D is wrong because radix uses buckets.'),
('Which data structure is used for expression tree?',
 'Stack', 'Queue', 'Tree', 'Array',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Expression is represented using tree.
Option A is wrong because stack evaluates.
Option B is wrong because queue is FIFO.
Option D is wrong because array is linear.'),
('Which operation removes element from front of deque?',
 'Pop', 'EnqueueRear', 'DequeueFront', 'Push',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
DequeueFront removes front element.
Option A is wrong because pop is stack.
Option B is wrong because it inserts.
Option D is wrong because push inserts.'),
('Which data structure is used in topological sorting?',
 'Stack', 'Queue', 'Graph', 'Tree',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Topological sorting is applied on graph.
Option A is wrong because stack is helper.
Option B is wrong because queue is helper.
Option D is wrong because tree is acyclic.'),
('Which data structure maintains insertion order?',
 'Stack', 'Queue', 'Set', 'Heap',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Queue maintains insertion order.
Option A is wrong because stack reverses order.
Option C is wrong because set does not guarantee order.
Option D is wrong because heap is priority-based.'),
('Which data structure is best for implementing recursion?',
 'Queue', 'Stack', 'Array', 'Graph',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Recursion uses stack for function calls.
Option A is wrong because queue is FIFO.
Option C is wrong because array stores data.
Option D is wrong because graph is unrelated.')
ON CONFLICT DO NOTHING;

-- DSA Questions 151 to 200
INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, category, explanation)
VALUES
('Which data structure is used to store function activation records?',
 'Queue', 'Stack', 'Heap', 'Array',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Function activation records are stored in stack.
Option A is wrong because queue is FIFO.
Option C is wrong because heap is for dynamic memory.
Option D is wrong because array stores data.'),
('Which data structure supports constant time insertion at front?',
 'Array', 'Linked List', 'Stack', 'Queue',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Linked list allows O(1) insertion at front.
Option A is wrong because shifting is needed.
Option C is wrong because stack inserts only at top.
Option D is wrong because queue inserts at rear.'),
('Which data structure is used in round-robin scheduling?',
 'Stack', 'Queue', 'Tree', 'Heap',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Round-robin scheduling uses queue.
Option A is wrong because stack is LIFO.
Option C is wrong because tree is hierarchical.
Option D is wrong because heap is priority-based.'),
('Which sorting algorithm compares each element with all others?',
 'Bubble Sort', 'Selection Sort', 'Insertion Sort', 'Merge Sort',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Selection sort compares to find minimum.
Option A is wrong because bubble compares adjacent.
Option C is wrong because insertion shifts.
Option D is wrong because merge divides.'),
('Which data structure stores data in key-index form?',
 'Array', 'Linked List', 'Stack', 'Queue',
 'A', 'easy', 'DSA',
 'Correct Answer: A.
Array uses index to access data.
Option B is wrong because linked list uses pointers.
Option C is wrong because stack is abstract.
Option D is wrong because queue is abstract.'),
('Which operation adds element to front of deque?',
 'EnqueueRear', 'Pop', 'EnqueueFront', 'DequeueFront',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
EnqueueFront inserts at front.
Option A is wrong because it inserts at rear.
Option B is wrong because pop removes.
Option D is wrong because dequeue removes.'),
('Which data structure is best for storing undo history?',
 'Queue', 'Stack', 'Array', 'Tree',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Undo follows LIFO principle.
Option A is wrong because queue is FIFO.
Option C is wrong because array lacks control.
Option D is wrong because tree is hierarchical.'),
('Which sorting algorithm uses smallest element selection?',
 'Insertion Sort', 'Bubble Sort', 'Selection Sort', 'Quick Sort',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Selection sort selects smallest element.
Option A is wrong because insertion shifts.
Option B is wrong because bubble swaps.
Option D is wrong because quick partitions.'),
('Which data structure is used to represent weighted graphs?',
 'Tree', 'Graph', 'Stack', 'Queue',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Graph supports weighted edges.
Option A is wrong because tree has no cycles.
Option C is wrong because stack is linear.
Option D is wrong because queue is linear.'),
('Which operation removes element from rear of deque?',
 'Pop', 'DequeueRear', 'EnqueueFront', 'Peek',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
DequeueRear removes rear element.
Option A is wrong because pop is stack.
Option C is wrong because it inserts.
Option D is wrong because peek views.'),
('Which data structure is used in symbol table?',
 'Stack', 'Queue', 'Hash Table', 'Tree',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Symbol table uses hash table.
Option A is wrong because stack is LIFO.
Option B is wrong because queue is FIFO.
Option D is wrong because tree is slower.'),
('Which traversal is used to delete a tree?',
 'Inorder', 'Preorder', 'Postorder', 'Level Order',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Postorder deletes children before root.
Option A is wrong because root is in middle.
Option B is wrong because root is deleted first.
Option D is wrong because level order is BFS.'),
('Which data structure allows fast search using keys?',
 'Array', 'Hash Table', 'Stack', 'Queue',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Hash table provides fast key-based search.
Option A is wrong because array search is linear.
Option C is wrong because stack is restricted.
Option D is wrong because queue is restricted.'),
('Which sorting algorithm uses extra space?',
 'Quick Sort', 'Heap Sort', 'Merge Sort', 'Selection Sort',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Merge sort uses extra auxiliary space.
Option A is wrong because quick is in-place.
Option B is wrong because heap is in-place.
Option D is wrong because selection is in-place.'),
('Which data structure is used in backtracking problems?',
 'Queue', 'Stack', 'Heap', 'Array',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Backtracking uses stack.
Option A is wrong because queue is FIFO.
Option C is wrong because heap is priority-based.
Option D is wrong because array lacks control.'),
('Which algorithm is used to detect cycles in graph?',
 'Bubble Sort', 'DFS', 'Binary Search', 'Insertion Sort',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
DFS helps detect cycles.
Option A is wrong because bubble is sorting.
Option C is wrong because binary is search.
Option D is wrong because insertion is sorting.'),
('Which data structure is best for adjacency list representation?',
 'Array', 'Linked List', 'Stack', 'Queue',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Linked list efficiently stores adjacency list.
Option A is wrong because array wastes space.
Option C is wrong because stack restricts access.
Option D is wrong because queue is FIFO.'),
('Which operation inserts element at top of stack?',
 'Pop', 'Push', 'Peek', 'Delete',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Push inserts element into stack.
Option A is wrong because pop removes.
Option C is wrong because peek views.
Option D is wrong because delete is generic.'),
('Which data structure is suitable for implementing queues?',
 'Array', 'Linked List', 'Both A and B', 'None',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Queue can be implemented using array or linked list.
Option A is wrong because it is incomplete.
Option B is wrong because it is incomplete.
Option D is wrong because it is possible.'),
('Which traversal is breadth based?',
 'DFS', 'Inorder', 'BFS', 'Postorder',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
BFS explores level by level.
Option A is wrong because DFS is depth-based.
Option B is wrong because inorder is DFS.
Option D is wrong because postorder is DFS.'),
('Which data structure is best for job queue?',
 'Stack', 'Queue', 'Tree', 'Heap',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Jobs are processed in FIFO order.
Option A is wrong because stack is LIFO.
Option C is wrong because tree is hierarchical.
Option D is wrong because heap uses priority.'),
('Which sorting algorithm is simple but inefficient?',
 'Bubble Sort', 'Quick Sort', 'Merge Sort', 'Heap Sort',
 'A', 'easy', 'DSA',
 'Correct Answer: A.
Bubble sort is simple but slow.
Option B is wrong because quick is efficient.
Option C is wrong because merge is efficient.
Option D is wrong because heap is efficient.'),
('Which data structure allows traversal in both directions?',
 'Singly Linked List', 'Doubly Linked List', 'Stack', 'Queue',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Doubly linked list supports bidirectional traversal.
Option A is wrong because it is one-directional.
Option C is wrong because stack is LIFO.
Option D is wrong because queue is FIFO.'),
('Which operation deletes element from stack?',
 'Push', 'Insert', 'Pop', 'Peek',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Pop removes top element from stack.
Option A is wrong because push inserts.
Option B is wrong because insert is generic.
Option D is wrong because peek views.'),
('Which data structure is used in expression evaluation?',
 'Queue', 'Stack', 'Tree', 'Array',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Stack evaluates expressions.
Option A is wrong because queue is FIFO.
Option C is wrong because tree represents expression.
Option D is wrong because array stores data.'),
('Which sorting algorithm is best for large datasets?',
 'Bubble Sort', 'Insertion Sort', 'Quick Sort', 'Selection Sort',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Quick sort performs well on large data.
Option A is wrong because bubble is slow.
Option B is wrong because insertion is slow.
Option D is wrong because selection is slow.'),
('Which data structure is used for BFS traversal?',
 'Stack', 'Queue', 'Heap', 'Array',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Queue is used in BFS.
Option A is wrong because stack is for DFS.
Option C is wrong because heap is priority-based.
Option D is wrong because array lacks control.'),
('Which data structure supports fast insertion and deletion?',
 'Array', 'Linked List', 'Heap', 'Tree',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Linked list allows easy insertion and deletion.
Option A is wrong because shifting is needed.
Option C is wrong because heap is structured.
Option D is wrong because tree is hierarchical.'),
('Which algorithm is used for shortest path in unweighted graph?',
 'DFS', 'BFS', 'Dijkstra', 'Bubble Sort',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
BFS finds shortest path in unweighted graph.
Option A is wrong because DFS does not guarantee shortest.
Option C is wrong because Dijkstra is for weighted.
Option D is wrong because bubble is sorting.'),
('Which data structure is used to implement recursion internally?',
 'Queue', 'Stack', 'Array', 'Graph',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Recursion uses call stack.
Option A is wrong because queue is FIFO.
Option C is wrong because array stores data.
Option D is wrong because graph is unrelated.'),
('Which traversal visits root first?',
 'Inorder', 'Preorder', 'Postorder', 'Level Order',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Preorder visits root first.
Option A is wrong because root is middle.
Option C is wrong because root is last.
Option D is wrong because level order is BFS.'),
('Which data structure stores data temporarily?',
 'Hard Disk', 'Cache', 'Stack', 'Queue',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Stack stores temporary function data.
Option A is wrong because disk is permanent.
Option B is wrong because cache is hardware.
Option D is wrong because queue manages tasks.'),
('Which sorting algorithm uses recursion?',
 'Bubble Sort', 'Insertion Sort', 'Quick Sort', 'Selection Sort',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Quick sort uses recursion.
Option A is wrong because bubble is iterative.
Option B is wrong because insertion is iterative.
Option D is wrong because selection is iterative.'),
('Which data structure stores parent-child relationship?',
 'Graph', 'Tree', 'Queue', 'Stack',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Tree represents parent-child structure.
Option A is wrong because graph is general.
Option C is wrong because queue is linear.
Option D is wrong because stack is linear.'),
('Which operation checks stack top?',
 'Push', 'Pop', 'Peek', 'Delete',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Peek returns top without removing.
Option A is wrong because push inserts.
Option B is wrong because pop removes.
Option D is wrong because delete is generic.'),
('Which data structure is suitable for implementing history?',
 'Queue', 'Stack', 'Tree', 'Heap',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
History uses LIFO structure.
Option A is wrong because queue is FIFO.
Option C is wrong because tree is hierarchical.
Option D is wrong because heap is priority-based.'),
('Which sorting algorithm repeatedly inserts element in sorted part?',
 'Bubble Sort', 'Insertion Sort', 'Selection Sort', 'Heap Sort',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Insertion sort inserts into sorted subarray.
Option A is wrong because bubble swaps.
Option C is wrong because selection selects.
Option D is wrong because heap uses tree.'),
('Which data structure is used to store graph edges?',
 'Array', 'Graph', 'Stack', 'Queue',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Graph contains vertices and edges.
Option A is wrong because array is linear.
Option C is wrong because stack is LIFO.
Option D is wrong because queue is FIFO.'),
('Which operation removes element from front of queue?',
 'Enqueue', 'Pop', 'Dequeue', 'Peek',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Dequeue removes front element.
Option A is wrong because enqueue inserts.
Option B is wrong because pop is stack.
Option D is wrong because peek views.'),
('Which data structure is best for FIFO?',
 'Stack', 'Queue', 'Tree', 'Heap',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Queue follows FIFO.
Option A is wrong because stack is LIFO.
Option C is wrong because tree is hierarchical.
Option D is wrong because heap is priority-based.'),
('Which traversal is depth-first?',
 'BFS', 'Level Order', 'DFS', 'Circular',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
DFS explores depth before breadth.
Option A is wrong because BFS is breadth.
Option B is wrong because level order is BFS.
Option D is wrong because circular is invalid.'),
('Which data structure is used in memory allocation?',
 'Stack', 'Queue', 'Graph', 'Tree',
 'A', 'easy', 'DSA',
 'Correct Answer: A.
Stack manages memory allocation.
Option B is wrong because queue schedules tasks.
Option C is wrong because graph is network.
Option D is wrong because tree is hierarchical.'),
('Which sorting algorithm is easiest to understand?',
 'Quick Sort', 'Merge Sort', 'Bubble Sort', 'Heap Sort',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Bubble sort is simple to understand.
Option A is wrong because quick is complex.
Option B is wrong because merge uses recursion.
Option D is wrong because heap is complex.'),
('Which data structure supports indexing?',
 'Linked List', 'Stack', 'Queue', 'Array',
 'D', 'easy', 'DSA',
 'Correct Answer: D.
Array supports direct indexing.
Option A is wrong because linked list is sequential.
Option B is wrong because stack is restricted.
Option C is wrong because queue is restricted.'),
('Which data structure is used for BFS in trees?',
 'Stack', 'Queue', 'Array', 'Heap',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Queue is used for BFS.
Option A is wrong because stack is DFS.
Option C is wrong because array lacks order.
Option D is wrong because heap is priority-based.'),
('Which operation adds element at end of array?',
 'Insert', 'Delete', 'Pop', 'Push',
 'D', 'easy', 'DSA',
 'Correct Answer: D.
Push adds element at end.
Option A is wrong because insert is generic.
Option B is wrong because delete removes.
Option C is wrong because pop removes.'),
('Which data structure is used to store graph adjacency?',
 'Array', 'Linked List', 'Graph', 'Queue',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Graph stores adjacency information.
Option A is wrong because array is linear.
Option B is wrong because linked list is helper.
Option D is wrong because queue is FIFO.'),
('Which sorting algorithm is not stable?',
 'Bubble Sort', 'Insertion Sort', 'Merge Sort', 'Selection Sort',
 'D', 'easy', 'DSA',
 'Correct Answer: D.
Selection sort is not stable.
Option A is wrong because bubble is stable.
Option B is wrong because insertion is stable.
Option C is wrong because merge is stable.'),
('Which data structure is best for implementing stack?',
 'Array', 'Linked List', 'Both A and B', 'None',
 'C', 'easy', 'DSA',
 'Correct Answer: C.
Stack can be implemented using array or linked list.
Option A is wrong because it is incomplete.
Option B is wrong because it is incomplete.
Option D is wrong because it is possible.'),
('Which data structure is used for function return addresses?',
 'Queue', 'Stack', 'Array', 'Graph',
 'B', 'easy', 'DSA',
 'Correct Answer: B.
Return addresses are stored in stack.
Option A is wrong because queue is FIFO.
Option C is wrong because array stores data.
Option D is wrong because graph is unrelated.')
ON CONFLICT DO NOTHING;

-- DSA Questions 201 to 250
INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, category, explanation)
VALUES
('What is the time complexity of inserting an element at the beginning of a singly linked list?',
 'O(1)', 'O(n)', 'O(log n)', 'O(n log n)',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Insertion at the beginning only changes the head pointer.
Option B is wrong because traversal is not needed.
Option C is wrong because logarithmic time is not involved.
Option D is wrong because no sorting or multiple operations occur.'),
('Which traversal of a Binary Search Tree gives sorted output?',
 'Preorder', 'Postorder', 'Inorder', 'Level order',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Inorder traversal of BST produces sorted sequence.
Option A is wrong because preorder does not sort.
Option B is wrong because postorder does not sort.
Option D is wrong because level order is unsorted.'),
('What is the average case time complexity of Quick Sort?',
 'O(n)', 'O(n log n)', 'O(log n)', 'O(n²)',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Quick sort performs n log n comparisons on average.
Option A is wrong because linear time is not possible.
Option C is wrong because log n alone is insufficient.
Option D is wrong because that is worst case.'),
('Which collision resolution technique uses linked lists?',
 'Open addressing', 'Linear probing', 'Chaining', 'Double hashing',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Chaining uses linked lists to store collided elements.
Option A is wrong because it uses probing.
Option B is wrong because it searches next slots.
Option D is wrong because it uses secondary hash.'),
('Which data structure is used in Dijkstra’s algorithm?',
 'Stack', 'Queue', 'Priority Queue', 'Array',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Priority queue selects minimum distance efficiently.
Option A is wrong because stack is LIFO.
Option B is wrong because normal queue is inefficient.
Option D is wrong because array gives poor performance.'),
('What is the worst-case time complexity of searching in a BST?',
 'O(log n)', 'O(n)', 'O(n log n)', 'O(1)',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
In worst case BST becomes skewed.
Option A is wrong because balanced tree is best case.
Option C is wrong because multiplication is incorrect.
Option D is wrong because constant time is impossible.'),
('Which algorithm is used to find Minimum Spanning Tree?',
 'Kruskal’s', 'DFS', 'Binary Search', 'Bellman-Ford',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Kruskal’s algorithm finds MST using greedy method.
Option B is wrong because DFS is traversal.
Option C is wrong because it searches elements.
Option D is wrong because it finds shortest paths.'),
('What is the auxiliary space complexity of Merge Sort?',
 'O(1)', 'O(log n)', 'O(n)', 'O(n log n)',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Merge sort needs extra space for merging.
Option A is wrong because in-place sorting is not done.
Option B is wrong because recursion stack is smaller.
Option D is wrong because space is linear, not multiplied.'),
('Which data structure is best to check balanced parentheses?',
 'Queue', 'Array', 'Stack', 'Graph',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Stack tracks opening and closing brackets.
Option A is wrong because order matters.
Option B is wrong because logic becomes complex.
Option D is wrong because graph is unnecessary.'),
('What does a complete binary tree mean?',
 'All nodes have two children', 'Tree is perfectly balanced', 'All levels filled except possibly last', 'Only leaf nodes exist',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Complete binary tree fills levels left to right.
Option A is wrong because not all nodes need two children.
Option B is wrong because that is full tree.
Option D is wrong because internal nodes exist.'),
('Which sorting algorithm is not stable?',
 'Merge Sort', 'Bubble Sort', 'Insertion Sort', 'Quick Sort',
 'D', 'medium', 'DSA',
 'Correct Answer: D.
Quick sort does not preserve order of equal elements.
Option A is wrong because merge sort is stable.
Option B is wrong because bubble sort is stable.
Option C is wrong because insertion sort is stable.'),
('Which graph traversal uses recursion or stack?',
 'BFS', 'DFS', 'Dijkstra', 'Prim',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
DFS uses recursion or stack.
Option A is wrong because BFS uses queue.
Option C is wrong because it finds shortest path.
Option D is wrong because it builds MST.'),
('Which condition causes worst case of Quick Sort?',
 'Balanced partition', 'Already sorted array', 'Random pivot', 'Equal elements',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Sorted array causes unbalanced partitions.
Option A is wrong because balanced is best case.
Option C is wrong because random pivot improves performance.
Option D is wrong because duplicates alone do not cause worst case.'),
('What is load factor in hashing?',
 'Number of buckets', 'Keys divided by table size', 'Table size', 'Hash function value',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Load factor = number of keys / table size.
Option A is wrong because buckets are slots.
Option C is wrong because table size is denominator.
Option D is wrong because hash value is unrelated.'),
('Which data structure is used for LRU cache implementation?',
 'Queue and Hash Map', 'Stack', 'Tree', 'Graph',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
LRU uses queue and hash map for efficiency.
Option B is wrong because stack cannot track usage.
Option C is wrong because tree adds complexity.
Option D is wrong because graph is irrelevant.'),
('What is the degree of a node in a graph?',
 'Number of vertices', 'Number of edges connected', 'Weight of edge', 'Path length',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Degree is number of edges incident on node.
Option A is wrong because vertices are nodes.
Option C is wrong because weight is cost.
Option D is wrong because path length is distance.'),
('Which algorithm is used to detect cycle in graph?',
 'Binary Search', 'DFS', 'Merge Sort', 'Linear Search',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
DFS helps detect back edges indicating cycles.
Option A is wrong because searching is unrelated.
Option C is wrong because sorting does not detect cycles.
Option D is wrong because linear search is irrelevant.'),
('What is the height of a balanced binary tree with n nodes?',
 'O(n)', 'O(log n)', 'O(n log n)', 'O(1)',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Balanced tree height grows logarithmically.
Option A is wrong because skewed tree grows linearly.
Option C is wrong because multiplication is incorrect.
Option D is wrong because height increases with nodes.'),
('Which data structure supports FIFO order?',
 'Stack', 'Queue', 'Tree', 'Heap',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Queue follows First In First Out.
Option A is wrong because stack is LIFO.
Option C is wrong because tree is hierarchical.
Option D is wrong because heap is priority based.'),
('Which technique is used in dynamic programming?',
 'Divide and Conquer', 'Backtracking', 'Memoization', 'Greedy',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Memoization stores subproblem results.
Option A is wrong because DP avoids recomputation.
Option B is wrong because it explores all paths.
Option D is wrong because greedy is not optimal always.'),
('What is the time complexity of heapify operation?',
 'O(n)', 'O(log n)', 'O(n log n)', 'O(1)',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Heapify takes logarithmic time.
Option A is wrong because full build heap differs.
Option C is wrong because sorting is not done.
Option D is wrong because adjustments are needed.'),
('Which traversal prints root before children?',
 'Inorder', 'Postorder', 'Preorder', 'Level order',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Preorder visits root first.
Option A is wrong because root is visited middle.
Option B is wrong because root is visited last.
Option D is wrong because it is level based.'),
('Which algorithm finds shortest path with negative weights?',
 'Dijkstra', 'Prim', 'Bellman-Ford', 'Kruskal',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Bellman-Ford handles negative edges.
Option A is wrong because Dijkstra fails with negatives.
Option B is wrong because it finds MST.
Option D is wrong because it also finds MST.'),
('What is the worst-case time complexity of Merge Sort?',
 'O(n)', 'O(log n)', 'O(n log n)', 'O(n²)',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Merge sort always runs in n log n time.
Option A is wrong because linear is insufficient.
Option B is wrong because log alone is too small.
Option D is wrong because quadratic is incorrect.'),
('Which data structure is best for adjacency list representation?',
 'Array', 'Linked List', 'Matrix', 'Stack',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Linked list efficiently stores neighbors.
Option A is wrong because array wastes space.
Option C is wrong because matrix uses more memory.
Option D is wrong because stack is irrelevant.'),
('Which case gives best performance of binary search?',
 'Element at end', 'Element absent', 'Element at middle', 'Unsorted array',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Middle element is found in one comparison.
Option A is wrong because multiple comparisons occur.
Option B is wrong because full search is needed.
Option D is wrong because binary search needs sorting.'),
('What is the purpose of rehashing?',
 'Increase collisions', 'Reduce collisions', 'Delete elements', 'Sort keys',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Rehashing reduces collisions by resizing table.
Option A is wrong because collisions should be minimized.
Option C is wrong because deletion is unrelated.
Option D is wrong because hashing does not sort.'),
('Which traversal is used to copy a tree?',
 'Inorder', 'Postorder', 'Preorder', 'Level order',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Preorder copies root before children.
Option A is wrong because root is visited later.
Option B is wrong because root is last.
Option D is wrong because order may break structure.'),
('Which sorting algorithm uses heap data structure?',
 'Quick Sort', 'Heap Sort', 'Bubble Sort', 'Insertion Sort',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Heap sort uses binary heap.
Option A is wrong because it uses partitioning.
Option C is wrong because it swaps adjacent elements.
Option D is wrong because it shifts elements.'),
('What does amortized analysis describe?',
 'Worst-case cost', 'Average cost over operations', 'Best-case cost', 'Exact cost',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Amortized analysis averages cost over sequence.
Option A is wrong because worst case is separate.
Option C is wrong because best case is minimal.
Option D is wrong because exact cost varies.'),
('Which data structure is used in topological sorting?',
 'Stack', 'Queue', 'Tree', 'Heap',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Queue is used in Kahn’s algorithm.
Option A is wrong because stack is optional.
Option C is wrong because tree is not DAG.
Option D is wrong because heap is unnecessary.'),
('What is a DAG?',
 'Directed Acyclic Graph', 'Double Array Graph', 'Dynamic Acyclic Graph', 'Directed Array Graph',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
DAG has no cycles and is directed.
Option B is wrong because term is invalid.
Option C is wrong because name is incorrect.
Option D is wrong because array is irrelevant.'),
('Which traversal helps find height of tree?',
 'Inorder', 'Preorder', 'Postorder', 'Level order',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Postorder computes height bottom-up.
Option A is wrong because order is not bottom-up.
Option B is wrong because children processed later.
Option D is wrong because height logic is complex.'),
('Which algorithm is greedy in nature?',
 'Merge Sort', 'Bellman-Ford', 'Prim’s', 'Binary Search',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Prim’s algorithm selects minimum edge greedily.
Option A is wrong because merge is divide-conquer.
Option B is wrong because it relaxes edges repeatedly.
Option D is wrong because it is searching algorithm.'),
('Which structure is used in recursion internally?',
 'Queue', 'Stack', 'Heap', 'Graph',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Recursion uses call stack.
Option A is wrong because FIFO is unsuitable.
Option C is wrong because heap stores objects.
Option D is wrong because graph is unrelated.'),
('What is the main disadvantage of linked list?',
 'Dynamic size', 'Extra memory usage', 'Easy insertion', 'Fast deletion',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Linked list uses extra memory for pointers.
Option A is wrong because dynamic size is advantage.
Option C is wrong because insertion is easy.
Option D is wrong because deletion is efficient.'),
('Which data structure is used to reverse a string?',
 'Queue', 'Stack', 'Tree', 'Graph',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Stack reverses order using LIFO.
Option A is wrong because queue preserves order.
Option C is wrong because tree is unnecessary.
Option D is wrong because graph is irrelevant.'),
('Which algorithm uses backtracking?',
 'DFS', 'Quick Sort', 'N-Queens', 'Merge Sort',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
N-Queens uses backtracking approach.
Option A is wrong because DFS is traversal.
Option B is wrong because quick sort is divide-conquer.
Option D is wrong because merge sort is divide-conquer.'),
('What is the worst-case complexity of DFS?',
 'O(V + E)', 'O(log n)', 'O(n²)', 'O(1)',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
DFS visits all vertices and edges.
Option B is wrong because log time is too small.
Option C is wrong because quadratic is incorrect.
Option D is wrong because constant time is impossible.'),
('Which algorithm is used for shortest path in unweighted graph?',
 'Dijkstra', 'BFS', 'Prim', 'Kruskal',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
BFS gives shortest path in unweighted graph.
Option A is wrong because BFS is simpler.
Option C is wrong because Prim finds MST.
Option D is wrong because Kruskal finds MST.'),
('Which data structure is best for implementing scheduler?',
 'Stack', 'Queue', 'Tree', 'Graph',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Queue manages processes in scheduling.
Option A is wrong because LIFO is unsuitable.
Option C is wrong because tree is hierarchical.
Option D is wrong because graph is unnecessary.'),
('Which algorithm uses relaxation technique?',
 'Binary Search', 'Bellman-Ford', 'Merge Sort', 'DFS',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Bellman-Ford relaxes edges repeatedly.
Option A is wrong because searching does not relax.
Option C is wrong because sorting is unrelated.
Option D is wrong because DFS does not relax.'),
('What is the time complexity of building a heap?',
 'O(n)', 'O(n log n)', 'O(log n)', 'O(n²)',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Heap can be built in linear time.
Option B is wrong because it is higher.
Option C is wrong because single operation only.
Option D is wrong because quadratic is incorrect.'),
('Which problem is solved using sliding window technique?',
 'Sorting array', 'Longest substring', 'Binary search', 'Tree traversal',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Sliding window is used in substring problems.
Option A is wrong because sorting is different.
Option C is wrong because binary search is divide-conquer.
Option D is wrong because traversal is unrelated.'),
('Which data structure supports fast union and find?',
 'Stack', 'Queue', 'Disjoint Set', 'Heap',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Disjoint set supports union-find operations.
Option A is wrong because stack has no sets.
Option B is wrong because queue has no union.
Option D is wrong because heap is priority based.'),
('What is path compression used in?',
 'Graph traversal', 'Heap', 'Disjoint Set', 'Sorting',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Path compression optimizes disjoint sets.
Option A is wrong because traversal is different.
Option B is wrong because heap does not compress.
Option D is wrong because sorting is unrelated.'),
('Which tree is self-balancing?',
 'Binary Tree', 'BST', 'AVL Tree', 'N-ary Tree',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
AVL tree balances height automatically.
Option A is wrong because binary tree may be skewed.
Option B is wrong because BST is not always balanced.
Option D is wrong because N-ary is not self-balancing.'),
('Which rotation is used in AVL tree?',
 'Single and Double', 'Left only', 'Right only', 'Circular',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
AVL uses single and double rotations.
Option B is wrong because left alone is insufficient.
Option C is wrong because right alone is insufficient.
Option D is wrong because circular rotation is invalid.'),
('Which traversal uses queue internally?',
 'DFS', 'Preorder', 'Inorder', 'BFS',
 'D', 'medium', 'DSA',
 'Correct Answer: D.
BFS uses queue to process nodes.
Option A is wrong because DFS uses stack.
Option B is wrong because preorder is DFS.
Option C is wrong because inorder is DFS.'),
('What is the main goal of greedy algorithms?',
 'Explore all possibilities', 'Choose locally optimal solution', 'Use recursion', 'Use dynamic programming',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Greedy chooses best local option.
Option A is wrong because greedy avoids full search.
Option C is wrong because recursion is optional.
Option D is wrong because DP considers subproblems.')
ON CONFLICT DO NOTHING;

-- DSA Questions 251 to 300
INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, category, explanation)
VALUES
('What is the worst-case time complexity of insertion in a hash table?',
 'O(1)', 'O(n)', 'O(log n)', 'O(n log n)',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
In worst case, all elements collide and form a chain.
Option A is wrong because constant time is average case.
Option C is wrong because logarithmic time is not guaranteed.
Option D is wrong because sorting is not involved.'),
('Which data structure is used to implement recursion?',
 'Queue', 'Heap', 'Stack', 'Graph',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Recursion uses stack to store function calls.
Option A is wrong because queue is FIFO.
Option B is wrong because heap stores objects.
Option D is wrong because graph is unrelated.'),
('What is the balance factor in AVL tree?',
 'Height of left subtree minus right subtree', 'Total number of nodes', 'Height of tree', 'Difference between nodes',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Balance factor = height(left) - height(right).
Option B is wrong because nodes are not counted.
Option C is wrong because tree height is different.
Option D is wrong because nodes difference is invalid.'),
('Which operation is NOT supported efficiently by array?',
 'Random access', 'Insertion at end', 'Deletion at beginning', 'Access by index',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Deletion at beginning requires shifting elements.
Option A is wrong because arrays allow random access.
Option B is wrong because insertion at end is efficient.
Option D is wrong because indexing is direct.'),
('Which traversal is used to delete a tree?',
 'Inorder', 'Preorder', 'Postorder', 'Level order',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Postorder deletes children before parent.
Option A is wrong because parent may be deleted early.
Option B is wrong because parent is visited first.
Option D is wrong because level order is unsafe.'),
('Which data structure is best for implementing expression tree?',
 'Queue', 'Stack', 'Graph', 'Tree',
 'D', 'medium', 'DSA',
 'Correct Answer: D.
Expression tree represents operators and operands.
Option A is wrong because queue is sequential.
Option B is wrong because stack is temporary.
Option C is wrong because graph is general.'),
('Which algorithm finds all-pairs shortest path?',
 'Dijkstra', 'Bellman-Ford', 'Floyd-Warshall', 'Prim',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Floyd-Warshall computes all-pairs shortest paths.
Option A is wrong because it finds single-source paths.
Option B is wrong because it is also single-source.
Option D is wrong because it finds MST.'),
('What is the time complexity of Floyd-Warshall algorithm?',
 'O(n)', 'O(n log n)', 'O(n²)', 'O(n³)',
 'D', 'medium', 'DSA',
 'Correct Answer: D.
Floyd-Warshall uses three nested loops.
Option A is wrong because linear time is impossible.
Option B is wrong because logarithmic is insufficient.
Option C is wrong because quadratic is too small.'),
('Which data structure is used in Prim’s algorithm?',
 'Queue', 'Stack', 'Priority Queue', 'Array',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Priority queue selects minimum weight edge.
Option A is wrong because normal queue is inefficient.
Option B is wrong because LIFO is unsuitable.
Option D is wrong because array is slow.'),
('Which sorting algorithm is in-place?',
 'Merge Sort', 'Heap Sort', 'Counting Sort', 'Radix Sort',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Heap sort does not require extra memory.
Option A is wrong because merge sort uses extra space.
Option C is wrong because counting uses auxiliary array.
Option D is wrong because radix uses buckets.'),
('Which technique avoids recomputation in dynamic programming?',
 'Greedy', 'Backtracking', 'Memoization', 'Divide and Conquer',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Memoization stores previously solved results.
Option A is wrong because greedy ignores history.
Option B is wrong because it explores all paths.
Option D is wrong because recomputation may occur.'),
('Which data structure is suitable for breadth-first search?',
 'Stack', 'Queue', 'Tree', 'Heap',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Queue processes nodes level-wise.
Option A is wrong because stack leads to DFS.
Option C is wrong because tree is structure.
Option D is wrong because heap is priority based.'),
('What is the worst-case complexity of insertion sort?',
 'O(n)', 'O(log n)', 'O(n²)', 'O(n log n)',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Insertion sort shifts elements in reverse order.
Option A is wrong because linear is best case.
Option B is wrong because log time is insufficient.
Option D is wrong because multiplication is incorrect.'),
('Which problem uses backtracking technique?',
 'Binary search', 'Merge sort', 'N-Queens', 'Heap sort',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
N-Queens explores all valid placements.
Option A is wrong because binary search is divide-conquer.
Option B is wrong because merge sort is divide-conquer.
Option D is wrong because heap sort is selection based.'),
('What is the purpose of topological sorting?',
 'Sort numbers', 'Detect cycles', 'Order tasks with dependencies', 'Find shortest path',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Topological sort orders dependent tasks.
Option A is wrong because it sorts graphs, not numbers.
Option B is wrong because cycle detection is secondary.
Option D is wrong because it does not compute distances.'),
('Which data structure is used in Kahn’s algorithm?',
 'Stack', 'Queue', 'Heap', 'Tree',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Kahn’s algorithm uses queue.
Option A is wrong because stack is optional.
Option C is wrong because heap is unnecessary.
Option D is wrong because tree is not DAG.'),
('Which graph representation uses more memory?',
 'Adjacency List', 'Adjacency Matrix', 'Edge List', 'Linked List',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Adjacency matrix stores V×V entries.
Option A is wrong because list stores only edges.
Option C is wrong because it stores edges only.
Option D is wrong because linked list is compact.'),
('Which operation is costly in singly linked list?',
 'Insertion at head', 'Deletion at head', 'Traversal', 'Insertion at tail without pointer',
 'D', 'medium', 'DSA',
 'Correct Answer: D.
Tail insertion needs traversal without tail pointer.
Option A is wrong because head insertion is constant.
Option B is wrong because head deletion is constant.
Option C is wrong because traversal is linear but expected.'),
('Which data structure is best for implementing undo-redo?',
 'Queue', 'Stack', 'Array', 'Tree',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Stack follows LIFO, ideal for undo-redo.
Option A is wrong because queue is FIFO.
Option C is wrong because array is static.
Option D is wrong because tree is hierarchical.'),
('What does amortized time complexity represent?',
 'Worst case only', 'Best case only', 'Average over sequence of operations', 'Exact running time',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Amortized analysis averages over multiple operations.
Option A is wrong because worst case is separate.
Option B is wrong because best case is minimal.
Option D is wrong because exact time varies.'),
('Which algorithm is NOT greedy?',
 'Prim', 'Kruskal', 'Dijkstra', 'Merge Sort',
 'D', 'medium', 'DSA',
 'Correct Answer: D.
Merge sort uses divide and conquer.
Option A is wrong because Prim is greedy.
Option B is wrong because Kruskal is greedy.
Option C is wrong because Dijkstra is greedy.'),
('Which data structure supports O(1) average lookup?',
 'Linked List', 'Array', 'Hash Table', 'Tree',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Hash table provides constant-time lookup on average.
Option A is wrong because traversal is required.
Option B is wrong because search is linear.
Option D is wrong because tree search is logarithmic.'),
('What is the main disadvantage of recursion?',
 'Uses stack memory', 'Easy to understand', 'Reduces code length', 'Improves readability',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Recursion consumes extra stack memory.
Option B is wrong because it is an advantage.
Option C is wrong because shorter code is benefit.
Option D is wrong because readability improves.'),
('Which data structure is best for job scheduling?',
 'Stack', 'Queue', 'Heap', 'Graph',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Heap efficiently selects highest priority job.
Option A is wrong because LIFO is unsuitable.
Option B is wrong because FIFO ignores priority.
Option D is wrong because graph is complex.'),
('Which algorithm is used for cycle detection in directed graph?',
 'BFS', 'DFS', 'Binary Search', 'Prim',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
DFS detects back edges indicating cycles.
Option A is wrong because BFS alone is insufficient.
Option C is wrong because search is unrelated.
Option D is wrong because Prim finds MST.'),
('Which sorting algorithm works best on nearly sorted data?',
 'Quick Sort', 'Insertion Sort', 'Heap Sort', 'Merge Sort',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Insertion sort performs well on nearly sorted data.
Option A is wrong because partition overhead exists.
Option C is wrong because heap ignores order.
Option D is wrong because merge always divides.'),
('What is the purpose of sentinel node?',
 'Store data', 'Terminate loop', 'Simplify boundary conditions', 'Balance tree',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Sentinel node simplifies edge-case handling.
Option A is wrong because it does not store real data.
Option B is wrong because it is not loop control.
Option D is wrong because balancing is unrelated.'),
('Which tree traversal uses queue?',
 'Preorder', 'Inorder', 'Postorder', 'Level order',
 'D', 'medium', 'DSA',
 'Correct Answer: D.
Level order traversal uses queue.
Option A is wrong because it uses recursion/stack.
Option B is wrong because it is DFS.
Option C is wrong because it is DFS.'),
('Which algorithm is used to find strongly connected components?',
 'Kruskal', 'Kosaraju', 'Prim', 'Dijkstra',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Kosaraju’s algorithm finds SCCs.
Option A is wrong because Kruskal finds MST.
Option C is wrong because Prim finds MST.
Option D is wrong because Dijkstra finds shortest path.'),
('What is the worst-case complexity of binary search?',
 'O(1)', 'O(log n)', 'O(n)', 'O(n log n)',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Binary search halves search space each step.
Option A is wrong because one comparison is best case.
Option C is wrong because linear scan is incorrect.
Option D is wrong because multiplication is wrong.'),
('Which technique is used in Rabin-Karp algorithm?',
 'Divide and conquer', 'Hashing', 'Dynamic programming', 'Greedy',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Rabin-Karp uses hashing for string matching.
Option A is wrong because no division occurs.
Option C is wrong because no memoization is used.
Option D is wrong because greedy is unrelated.'),
('Which data structure is used for implementing BFS in graph?',
 'Stack', 'Queue', 'Heap', 'Array',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Queue maintains traversal order in BFS.
Option A is wrong because it leads to DFS.
Option C is wrong because heap adds overhead.
Option D is wrong because array is inefficient.'),
('Which case gives worst time complexity for merge sort?',
 'Sorted array', 'Reverse sorted array', 'Random order', 'All cases',
 'D', 'medium', 'DSA',
 'Correct Answer: D.
Merge sort always runs in n log n time.
Option A is wrong because input order does not matter.
Option B is wrong because same complexity applies.
Option C is wrong because complexity remains same.'),
('Which data structure is used to detect palindrome?',
 'Queue and Stack', 'Array', 'Graph', 'Tree',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Stack and queue together compare order.
Option B is wrong because logic becomes complex.
Option C is wrong because graph is unrelated.
Option D is wrong because tree is unnecessary.'),
('Which algorithm is used in compiler syntax parsing?',
 'DFS', 'Stack', 'Queue', 'Binary Search',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Stack is used in parsing expressions.
Option A is wrong because DFS is traversal.
Option C is wrong because FIFO is unsuitable.
Option D is wrong because searching is irrelevant.'),
('Which operation is fastest in doubly linked list?',
 'Traversal', 'Deletion with pointer', 'Searching', 'Insertion at tail without pointer',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Deletion is constant time with pointer.
Option A is wrong because traversal is linear.
Option C is wrong because searching is linear.
Option D is wrong because traversal may be needed.'),
('Which algorithm is used for pattern matching?',
 'Knuth-Morris-Pratt', 'Prim', 'Kruskal', 'DFS',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
KMP efficiently matches string patterns.
Option B is wrong because Prim finds MST.
Option C is wrong because Kruskal finds MST.
Option D is wrong because DFS is traversal.'),
('What is the primary use of deque?',
 'Only FIFO', 'Only LIFO', 'Insertion and deletion at both ends', 'Random access',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Deque supports both-end operations.
Option A is wrong because it is not only FIFO.
Option B is wrong because it is not only LIFO.
Option D is wrong because random access is limited.'),
('Which algorithm uses divide and conquer strategy?',
 'Quick Sort', 'Bellman-Ford', 'Prim', 'BFS',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Quick sort divides array into partitions.
Option B is wrong because it uses relaxation.
Option C is wrong because it is greedy.
Option D is wrong because it is traversal.'),
('Which data structure is used in sliding window problems?',
 'Stack', 'Queue', 'Deque', 'Heap',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Deque supports efficient window operations.
Option A is wrong because LIFO is unsuitable.
Option B is wrong because removal from rear is hard.
Option D is wrong because heap adds overhead.'),
('What is the purpose of union by rank?',
 'Reduce height of tree', 'Increase tree size', 'Sort elements', 'Detect cycles',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Union by rank keeps tree shallow.
Option B is wrong because size increase is side effect.
Option C is wrong because it does not sort.
Option D is wrong because cycle detection is separate.'),
('Which problem can be solved using two pointers?',
 'Binary search', 'Palindrome check', 'Tree traversal', 'Graph coloring',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Two pointers compare characters from both ends.
Option A is wrong because binary search is divide-conquer.
Option C is wrong because traversal is recursive.
Option D is wrong because coloring is complex.'),
('Which structure is best for maintaining sorted data dynamically?',
 'Array', 'Linked List', 'Balanced BST', 'Stack',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Balanced BST maintains order efficiently.
Option A is wrong because insertion is costly.
Option B is wrong because searching is slow.
Option D is wrong because stack is unordered.'),
('Which algorithm is stable?',
 'Heap Sort', 'Quick Sort', 'Merge Sort', 'Selection Sort',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Merge sort preserves relative order.
Option A is wrong because heap sort is unstable.
Option B is wrong because quick sort is unstable.
Option D is wrong because selection sort is unstable.'),
('Which data structure is used in expression evaluation?',
 'Queue', 'Stack', 'Graph', 'Heap',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Stack evaluates expressions efficiently.
Option A is wrong because FIFO is unsuitable.
Option C is wrong because graph is unnecessary.
Option D is wrong because heap is irrelevant.'),
('Which problem uses prefix sum technique?',
 'Sorting', 'Range sum query', 'Binary search', 'Tree traversal',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Prefix sum computes range queries efficiently.
Option A is wrong because sorting is unrelated.
Option C is wrong because search is different.
Option D is wrong because traversal is unrelated.'),
('Which algorithm is used to find articulation points?',
 'DFS', 'BFS', 'Dijkstra', 'Prim',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
DFS helps identify articulation points.
Option B is wrong because BFS lacks depth info.
Option C is wrong because it finds shortest path.
Option D is wrong because it finds MST.'),
('Which data structure supports fast minimum extraction?',
 'Stack', 'Queue', 'Min Heap', 'Array',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Min heap extracts minimum in log time.
Option A is wrong because stack is LIFO.
Option B is wrong because queue ignores priority.
Option D is wrong because scanning is required.'),
('Which algorithm is used for interval scheduling?',
 'Dynamic programming', 'Greedy', 'Backtracking', 'Divide and conquer',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Greedy selects earliest finishing interval.
Option A is wrong because DP is unnecessary.
Option C is wrong because full exploration is costly.
Option D is wrong because division is not needed.'),
('What is the main advantage of adjacency list over matrix?',
 'Faster access', 'Less memory usage', 'Simpler implementation', 'Better visualization',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Adjacency list uses memory proportional to edges.
Option A is wrong because matrix gives faster lookup.
Option C is wrong because matrix is simpler.
Option D is wrong because visualization is subjective.')
ON CONFLICT DO NOTHING;

-- DSA Questions 301 to 350
INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, category, explanation)
VALUES
('Which algorithm is best suited to find the kth smallest element?',
 'Merge Sort', 'Quick Select', 'Binary Search', 'Counting Sort',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Quick Select finds kth element in average linear time.
Option A is wrong because sorting fully is unnecessary.
Option C is wrong because binary search needs sorted data.
Option D is wrong because counting sort needs bounded range.'),
('What is the time complexity of deleting a node in a BST (average case)?',
 'O(1)', 'O(log n)', 'O(n)', 'O(n log n)',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Balanced BST deletion takes logarithmic time.
Option A is wrong because re-linking is needed.
Option C is wrong because linear occurs only in skewed case.
Option D is wrong because multiplication is incorrect.'),
('Which technique is used in Kadane’s algorithm?',
 'Greedy', 'Divide and conquer', 'Dynamic programming', 'Backtracking',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Kadane’s algorithm uses DP to store maximum subarray sum.
Option A is wrong because greedy alone is insufficient.
Option B is wrong because no recursion is used.
Option D is wrong because it does not explore all paths.'),
('Which data structure is used to implement adjacency list?',
 'Array of arrays', 'Array of linked lists', 'Matrix', 'Heap',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Adjacency list is commonly stored as array of linked lists.
Option A is wrong because it wastes space.
Option C is wrong because it represents adjacency matrix.
Option D is wrong because heap is unrelated.'),
('What is the best case time complexity of Quick Sort?',
 'O(n)', 'O(n log n)', 'O(log n)', 'O(n²)',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Balanced partitions reduce comparisons to linear time.
Option B is wrong because it is average case.
Option C is wrong because log n alone is insufficient.
Option D is wrong because that is worst case.'),
('Which algorithm is used to find bridges in a graph?',
 'BFS', 'DFS with low time', 'Dijkstra', 'Prim',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
DFS with discovery and low time finds bridges.
Option A is wrong because BFS lacks depth tracking.
Option C is wrong because it finds shortest path.
Option D is wrong because it finds MST.'),
('Which data structure supports efficient range minimum queries?',
 'Array', 'Segment Tree', 'Stack', 'Queue',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Segment tree answers range queries efficiently.
Option A is wrong because linear scan is slow.
Option C is wrong because stack is LIFO.
Option D is wrong because queue is FIFO.'),
('What is the space complexity of recursive DFS?',
 'O(1)', 'O(V)', 'O(E)', 'O(V+E)',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
DFS recursion stack can grow to number of vertices.
Option A is wrong because recursion uses stack.
Option C is wrong because edges are not stored in stack.
Option D is wrong because stack stores vertices only.'),
('Which algorithm is used to compress paths in disjoint sets?',
 'Union by rank', 'Path compression', 'Greedy', 'Divide and conquer',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Path compression flattens the tree structure.
Option A is wrong because it controls tree height only.
Option C is wrong because greedy is unrelated.
Option D is wrong because no division occurs.'),
('Which data structure is best for implementing a cache?',
 'Stack', 'Queue', 'Hash Map', 'Tree',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Hash map provides fast lookup for cached data.
Option A is wrong because stack is LIFO.
Option B is wrong because FIFO ignores priority.
Option D is wrong because tree lookup is slower.'),
('Which sorting algorithm is comparison-based?',
 'Counting Sort', 'Radix Sort', 'Merge Sort', 'Bucket Sort',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Merge sort compares elements directly.
Option A is wrong because counting uses frequencies.
Option B is wrong because radix uses digits.
Option D is wrong because bucket uses distribution.'),
('What is the main purpose of a trie?',
 'Sorting numbers', 'Storing strings efficiently', 'Graph traversal', 'Heap operations',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Trie efficiently stores and searches strings.
Option A is wrong because numbers are not primary use.
Option C is wrong because traversal is unrelated.
Option D is wrong because heap is different structure.'),
('Which algorithm is used in Huffman coding?',
 'Dynamic programming', 'Greedy', 'Divide and conquer', 'Backtracking',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Huffman coding selects minimum frequency greedily.
Option A is wrong because DP is not used.
Option C is wrong because no division occurs.
Option D is wrong because exhaustive search is unnecessary.'),
('What is the worst-case complexity of BFS?',
 'O(V)', 'O(E)', 'O(V+E)', 'O(log V)',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
BFS visits all vertices and edges.
Option A is wrong because edges are also traversed.
Option B is wrong because vertices are also visited.
Option D is wrong because traversal is not logarithmic.'),
('Which tree guarantees O(log n) operations?',
 'Binary Tree', 'BST', 'AVL Tree', 'Skewed Tree',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
AVL tree maintains balance to ensure log time.
Option A is wrong because binary tree may be unbalanced.
Option B is wrong because BST may be skewed.
Option D is wrong because skewed tree is linear.'),
('Which algorithm finds maximum flow in a network?',
 'Prim', 'Kruskal', 'Ford-Fulkerson', 'Dijkstra',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Ford-Fulkerson computes maximum flow.
Option A is wrong because it finds MST.
Option B is wrong because it finds MST.
Option D is wrong because it finds shortest path.'),
('Which data structure is best for implementing BFS queue?',
 'Array', 'Linked List', 'Circular Queue', 'Stack',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Circular queue efficiently uses space.
Option A is wrong because resizing is costly.
Option B is wrong because random access is absent.
Option D is wrong because LIFO is unsuitable.'),
('What is the purpose of sentinel in merge sort?',
 'Speed up sorting', 'Reduce boundary checks', 'Store temporary data', 'Balance recursion',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Sentinel avoids repeated boundary condition checks.
Option A is wrong because complexity remains same.
Option C is wrong because temp arrays store data.
Option D is wrong because recursion depth is unchanged.'),
('Which traversal is used in expression evaluation trees?',
 'Inorder', 'Preorder', 'Postorder', 'Level order',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Postorder evaluates operands before operators.
Option A is wrong because operator is visited in middle.
Option B is wrong because operator comes before operands.
Option D is wrong because evaluation order breaks.'),
('Which data structure helps implement priority scheduling?',
 'Stack', 'Queue', 'Heap', 'Array',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Heap efficiently selects highest priority element.
Option A is wrong because LIFO ignores priority.
Option B is wrong because FIFO ignores priority.
Option D is wrong because scanning is slow.'),
('Which problem is solved using bit masking?',
 'Sorting', 'Subset generation', 'Tree traversal', 'Graph coloring',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Bit masking represents subsets efficiently.
Option A is wrong because sorting uses comparisons.
Option C is wrong because traversal is unrelated.
Option D is wrong because coloring uses constraints.'),
('Which algorithm is used in string matching with prefix table?',
 'Rabin-Karp', 'KMP', 'Naive', 'Boyer-Moore',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
KMP uses prefix function for matching.
Option A is wrong because it uses hashing.
Option C is wrong because it checks all shifts.
Option D is wrong because it uses suffix heuristics.'),
('What is the worst-case space complexity of merge sort?',
 'O(1)', 'O(log n)', 'O(n)', 'O(n log n)',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Merge sort needs extra linear space.
Option A is wrong because it is not in-place.
Option B is wrong because recursion stack is smaller.
Option D is wrong because space is not multiplied.'),
('Which data structure is ideal for implementing BFS on graphs?',
 'Stack', 'Queue', 'Heap', 'Deque',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Queue maintains FIFO order required for BFS.
Option A is wrong because it causes DFS.
Option C is wrong because priority is not required.
Option D is wrong because simple queue is sufficient.'),
('Which algorithm finds minimum cuts in a graph?',
 'Kruskal', 'Prim', 'Ford-Fulkerson', 'DFS',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Max-flow min-cut theorem uses Ford-Fulkerson.
Option A is wrong because it finds MST.
Option B is wrong because it finds MST.
Option D is wrong because traversal does not find cuts.'),
('Which data structure supports efficient prefix queries?',
 'Array', 'Trie', 'Heap', 'Stack',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Trie supports prefix-based searching.
Option A is wrong because scanning is needed.
Option C is wrong because heap is priority-based.
Option D is wrong because stack is sequential.'),
('Which case gives worst performance for insertion sort?',
 'Already sorted', 'Reverse sorted', 'Random order', 'Few elements',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Reverse sorted causes maximum shifts.
Option A is wrong because sorted is best case.
Option C is wrong because average shifts occur.
Option D is wrong because small size is fast.'),
('Which data structure is used to implement undo in text editors?',
 'Queue', 'Stack', 'Heap', 'Tree',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Stack stores last operations for undo.
Option A is wrong because FIFO breaks order.
Option C is wrong because heap uses priority.
Option D is wrong because hierarchy is unnecessary.'),
('Which traversal technique avoids recursion?',
 'Recursive DFS', 'Iterative DFS', 'Recursive BFS', 'Recursive inorder',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Iterative DFS uses explicit stack.
Option A is wrong because it uses recursion.
Option C is wrong because BFS is iterative.
Option D is wrong because inorder is recursive.'),
('Which algorithm is optimal for interval partitioning?',
 'Dynamic programming', 'Greedy', 'Backtracking', 'Divide and conquer',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Greedy assigns earliest finishing intervals.
Option A is wrong because DP is unnecessary.
Option C is wrong because exhaustive search is costly.
Option D is wrong because splitting is not needed.'),
('What is the purpose of heap property?',
 'Ensure sorted order', 'Ensure complete tree', 'Maintain priority', 'Reduce memory',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Heap property maintains priority ordering.
Option A is wrong because heap is not fully sorted.
Option B is wrong because completeness is separate.
Option D is wrong because memory is unchanged.'),
('Which algorithm finds Euler path?',
 'DFS', 'Hierholzer’s', 'Dijkstra', 'Prim',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Hierholzer’s algorithm finds Euler path.
Option A is wrong because DFS alone is insufficient.
Option C is wrong because it finds shortest path.
Option D is wrong because it finds MST.'),
('Which data structure is best for storing sparse graphs?',
 'Adjacency Matrix', 'Adjacency List', '2D Array', 'Heap',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Adjacency list saves space for sparse graphs.
Option A is wrong because matrix wastes space.
Option C is wrong because it is same as matrix.
Option D is wrong because heap is unrelated.'),
('Which algorithm uses relaxation repeatedly?',
 'Prim', 'Dijkstra', 'Bellman-Ford', 'Kruskal',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Bellman-Ford relaxes all edges multiple times.
Option A is wrong because it selects edges greedily.
Option B is wrong because it relaxes differently.
Option D is wrong because it sorts edges.'),
('Which data structure helps detect duplicates efficiently?',
 'Array', 'Hash Set', 'Stack', 'Queue',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Hash set provides fast membership testing.
Option A is wrong because scanning is needed.
Option C is wrong because order matters.
Option D is wrong because FIFO is irrelevant.'),
('What is the main drawback of recursion?',
 'Uses more memory', 'Hard to read', 'Slower than loops always', 'Cannot solve problems',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Recursive calls consume stack memory.
Option B is wrong because recursion can be readable.
Option C is wrong because not always slower.
Option D is wrong because many problems use recursion.'),
('Which data structure is best for sliding window maximum?',
 'Stack', 'Queue', 'Deque', 'Heap',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Deque maintains useful window elements.
Option A is wrong because stack lacks window removal.
Option B is wrong because removal from rear is hard.
Option D is wrong because heap adds overhead.'),
('Which algorithm finds the longest common subsequence?',
 'Greedy', 'Dynamic programming', 'Divide and conquer', 'Backtracking',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
LCS is solved using DP table.
Option A is wrong because greedy fails.
Option C is wrong because overlapping subproblems exist.
Option D is wrong because DP is optimal.'),
('Which data structure supports constant time push and pop?',
 'Queue', 'Stack', 'Tree', 'Graph',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Stack operations are O(1).
Option A is wrong because dequeue may vary.
Option C is wrong because traversal is needed.
Option D is wrong because graph is complex.'),
('Which algorithm is used to find minimum number of platforms?',
 'Dynamic programming', 'Greedy', 'Backtracking', 'Divide and conquer',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Greedy with sorting arrival/departure times works.
Option A is wrong because DP is unnecessary.
Option C is wrong because brute force is costly.
Option D is wrong because splitting is not used.'),
('Which data structure helps implement BFS efficiently?',
 'Stack', 'Queue', 'Heap', 'Deque',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Queue preserves BFS order.
Option A is wrong because it leads to DFS.
Option C is wrong because priority is not required.
Option D is wrong because simple queue suffices.'),
('Which algorithm finds shortest path in weighted DAG?',
 'BFS', 'Dijkstra', 'Topological sort + DP', 'Prim',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Topological order allows DP relaxation in DAG.
Option A is wrong because weights exist.
Option B is wrong because DAG can be optimized.
Option D is wrong because it finds MST.'),
('Which data structure is used in monotonic stack problems?',
 'Queue', 'Deque', 'Stack', 'Heap',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Monotonic stack maintains ordered elements.
Option A is wrong because FIFO breaks order.
Option B is wrong because deque is optional.
Option D is wrong because heap is unnecessary.'),
('Which algorithm is optimal for scheduling jobs with deadlines?',
 'Greedy with heap', 'Dynamic programming', 'Backtracking', 'Divide and conquer',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Greedy with max-heap selects profitable jobs.
Option B is wrong because DP is complex here.
Option C is wrong because exhaustive search is slow.
Option D is wrong because splitting is not useful.'),
('Which data structure supports efficient union operations?',
 'Stack', 'Queue', 'Disjoint Set', 'Tree',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Disjoint set supports fast union-find.
Option A is wrong because stack has no sets.
Option B is wrong because queue has no union.
Option D is wrong because tree operations are slower.'),
('Which algorithm finds longest path in DAG?',
 'DFS', 'Dynamic programming', 'Greedy', 'Binary search',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
DP over topological order finds longest path.
Option A is wrong because DFS alone is insufficient.
Option C is wrong because greedy fails.
Option D is wrong because searching is unrelated.'),
('Which data structure is best for frequency counting?',
 'Array', 'Hash Map', 'Stack', 'Queue',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Hash map counts frequencies efficiently.
Option A is wrong because size may be large.
Option C is wrong because order matters.
Option D is wrong because FIFO is irrelevant.'),
('Which traversal is best for checking tree symmetry?',
 'Inorder', 'Preorder', 'Postorder', 'Level order',
 'D', 'medium', 'DSA',
 'Correct Answer: D.
Level order compares nodes level-wise.
Option A is wrong because middle order mismatches.
Option B is wrong because direction matters.
Option C is wrong because bottom-up is complex.'),
('Which algorithm finds minimum swaps to sort array?',
 'Greedy with visited array', 'Dynamic programming', 'Backtracking', 'Divide and conquer',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Greedy detects cycles to minimize swaps.
Option B is wrong because DP is unnecessary.
Option C is wrong because exhaustive search is slow.
Option D is wrong because splitting is not needed.'),
('Which data structure is best for implementing priority queue?',
 'Array', 'Linked List', 'Heap', 'Stack',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Heap supports efficient insert and extract operations.
Option A is wrong because scanning is required.
Option B is wrong because insertion is slow.
Option D is wrong because stack ignores priority.')
ON CONFLICT DO NOTHING;

-- DSA Questions 351 to 400
INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, category, explanation)
VALUES
('What is the time complexity of searching in a balanced AVL tree?',
 'O(n)', 'O(log n)', 'O(n log n)', 'O(1)',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
AVL trees remain height-balanced, so search runs in logarithmic time.
Option A is wrong because linear time occurs in skewed trees.
Option C is wrong because n log n is sorting complexity.
Option D is wrong because constant time is not guaranteed.'),
('Which technique is used in dynamic programming to store previously computed results?',
 'Greedy choice', 'Backtracking', 'Memoization', 'Divide step',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Memoization stores computed results to avoid recomputation.
Option A is wrong because greedy makes local choices.
Option B is wrong because backtracking explores possibilities.
Option D is wrong because divide step splits problem only.'),
('In a max heap, where is the largest element located?',
 'Leaf node', 'Root node', 'Middle level', 'Last inserted position',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Max heap keeps largest element at root.
Option A is wrong because leaves are smallest.
Option C is wrong because heap property does not guarantee middle.
Option D is wrong because insertion position changes.'),
('Which algorithm detects cycle in a directed graph using DFS?',
 'Prim’s Algorithm', 'Topological Sort', 'Kruskal’s Algorithm', 'Dijkstra’s Algorithm',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Topological sort fails if cycle exists, detecting cycle via DFS.
Option A is wrong because Prim finds MST.
Option C is wrong because Kruskal finds MST.
Option D is wrong because Dijkstra finds shortest path.'),
('What is the worst-case time complexity of Quick Sort?',
 'O(n log n)', 'O(log n)', 'O(n)', 'O(n²)',
 'D', 'medium', 'DSA',
 'Correct Answer: D.
Worst case occurs when pivot produces unbalanced partitions.
Option A is wrong because that is average case.
Option B is wrong because log n is too small.
Option C is wrong because linear is impossible.'),
('Which data structure is used in Breadth First Search?',
 'Stack', 'Queue', 'Heap', 'Set',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
BFS uses queue for level order traversal.
Option A is wrong because stack is used in DFS.
Option C is wrong because heap is priority-based.
Option D is wrong because set does not manage order.'),
('Which tree traversal gives sorted output in BST?',
 'Preorder', 'Postorder', 'Inorder', 'Level order',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Inorder traversal of BST produces sorted sequence.
Option A is wrong because preorder starts at root.
Option B is wrong because postorder visits root last.
Option D is wrong because level order is breadth-first.'),
('What is the time complexity of inserting into a hash table on average?',
 'O(n)', 'O(log n)', 'O(1)', 'O(n log n)',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Average insertion in hash table is constant time.
Option A is wrong because linear occurs in worst case.
Option B is wrong because log n is not typical.
Option D is wrong because n log n is sorting time.'),
('Which algorithm is used for finding Minimum Spanning Tree?',
 'Binary Search', 'Kruskal’s Algorithm', 'DFS', 'Bellman-Ford',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Kruskal constructs MST using greedy approach.
Option A is wrong because binary search is searching.
Option C is wrong because DFS is traversal.
Option D is wrong because Bellman-Ford finds shortest path.'),
('What is the height of a complete binary tree with n nodes?',
 'O(log n)', 'O(n)', 'O(n²)', 'O(1)',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Height of complete binary tree is logarithmic.
Option B is wrong because linear occurs in skewed tree.
Option C is wrong because quadratic is incorrect.
Option D is wrong because height depends on nodes.'),
('Which technique reduces time complexity by dividing problem into subproblems?',
 'Greedy', 'Divide and Conquer', 'Hashing', 'Traversal',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Divide and conquer splits problem recursively.
Option A is wrong because greedy chooses local optimum.
Option C is wrong because hashing maps keys.
Option D is wrong because traversal only visits nodes.'),
('Which graph representation uses less memory for sparse graphs?',
 'Adjacency Matrix', 'Adjacency List', 'Incidence Matrix', '2D Array',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Adjacency list is efficient for sparse graphs.
Option A is wrong because matrix wastes space.
Option C is wrong because incidence matrix uses more space.
Option D is wrong because generic 2D array is inefficient.'),
('Which data structure supports LIFO principle?',
 'Queue', 'Deque', 'Stack', 'Heap',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Stack follows Last In First Out.
Option A is wrong because queue is FIFO.
Option B is wrong because deque supports both ends.
Option D is wrong because heap is priority-based.'),
('Which shortest path algorithm works with negative weights?',
 'Dijkstra', 'Prim', 'Bellman-Ford', 'Kruskal',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Bellman-Ford handles negative edge weights.
Option A is wrong because Dijkstra fails with negatives.
Option B is wrong because Prim finds MST.
Option D is wrong because Kruskal finds MST.'),
('Which rotation is used to balance AVL tree?',
 'Single and Double rotations', 'Binary rotation', 'Heapify', 'Swap rotation',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
AVL uses single and double rotations.
Option B is wrong because no such rotation.
Option C is wrong because heapify is heap operation.
Option D is wrong because swapping is insufficient.'),
('What is the time complexity of merge sort?',
 'O(n)', 'O(n log n)', 'O(log n)', 'O(n²)',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Merge sort divides and merges in n log n time.
Option A is wrong because linear is too small.
Option C is wrong because log n is partial.
Option D is wrong because quadratic is incorrect.'),
('Which data structure is best for implementing LRU cache?',
 'Stack', 'Queue', 'Hash Map with Doubly Linked List', 'Array',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
LRU uses hash map for lookup and DLL for order.
Option A is wrong because stack cannot track usage.
Option B is wrong because queue alone is insufficient.
Option D is wrong because array shifting is costly.'),
('Which traversal method uses stack explicitly?',
 'BFS', 'Level Order', 'DFS Iterative', 'Binary Search',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
DFS iterative uses stack.
Option A is wrong because BFS uses queue.
Option B is wrong because level order is BFS.
Option D is wrong because binary search is not traversal.'),
('Which algorithm is greedy?',
 'Merge Sort', 'Quick Sort', 'Kruskal’s Algorithm', 'Binary Search',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Kruskal selects smallest edge greedily.
Option A is wrong because merge is divide and conquer.
Option B is wrong because quick uses partition.
Option D is wrong because binary search is searching.'),
('Which data structure is used in recursion internally?',
 'Queue', 'Stack', 'Tree', 'Graph',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Recursion uses call stack.
Option A is wrong because queue is FIFO.
Option C is wrong because tree is structure.
Option D is wrong because graph is network.'),
('Which problem is solved using dynamic programming?',
 'Fibonacci', 'Binary Search', 'Linear Search', 'Stack Push',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Fibonacci optimized using DP avoids recomputation.
Option B is wrong because binary search is divide method.
Option C is wrong because linear search is iteration.
Option D is wrong because stack push is operation.'),
('What is the auxiliary space of merge sort?',
 'O(1)', 'O(log n)', 'O(n)', 'O(n²)',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Merge sort requires extra array space.
Option A is wrong because constant space is false.
Option B is wrong because recursion stack is log n only.
Option D is wrong because quadratic space not required.'),
('Which data structure is used in Dijkstra algorithm?',
 'Queue', 'Priority Queue', 'Stack', 'Array',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Dijkstra uses priority queue for minimum distance.
Option A is wrong because normal queue is insufficient.
Option C is wrong because stack is LIFO.
Option D is wrong because array alone is inefficient.'),
('Which technique is used in Quick Sort?',
 'Greedy', 'Backtracking', 'Partitioning', 'Hashing',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Quick sort partitions array around pivot.
Option A is wrong because greedy is different.
Option B is wrong because backtracking explores.
Option D is wrong because hashing maps keys.'),
('Which graph algorithm finds strongly connected components?',
 'Kruskal', 'Kosaraju', 'Prim', 'Dijkstra',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Kosaraju finds strongly connected components.
Option A is wrong because Kruskal finds MST.
Option C is wrong because Prim finds MST.
Option D is wrong because Dijkstra finds shortest path.'),
('What is load factor in hashing?',
 'Number of buckets', 'Number of elements / table size', 'Table size', 'Hash function value',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Load factor equals elements divided by table size.
Option A is wrong because buckets alone are not ratio.
Option C is wrong because size alone is insufficient.
Option D is wrong because hash value is key mapping.'),
('Which tree is self-balancing?',
 'Binary Tree', 'AVL Tree', 'Heap', 'Trie',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
AVL tree maintains balance factor.
Option A is wrong because normal binary tree may skew.
Option C is wrong because heap is partially ordered.
Option D is wrong because trie stores strings.'),
('Which traversal is used in topological sorting?',
 'DFS', 'BFS', 'Inorder', 'Postorder only',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
DFS is used to perform topological sorting.
Option B is wrong because BFS is not typical.
Option C is wrong because inorder is tree traversal.
Option D is wrong because not limited only to postorder.'),
('Which data structure is used to detect cycle in undirected graph?',
 'Union-Find', 'Stack', 'Queue', 'Heap',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Union-Find detects cycles efficiently.
Option B is wrong because stack alone insufficient.
Option C is wrong because queue not suitable.
Option D is wrong because heap is priority-based.'),
('What is time complexity of heapify operation?',
 'O(log n)', 'O(n)', 'O(1)', 'O(n log n)',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Heapify adjusts tree in logarithmic time.
Option B is wrong because linear is build heap.
Option C is wrong because constant not possible.
Option D is wrong because n log n is sorting.'),
('Which sorting algorithm is stable?',
 'Quick Sort', 'Heap Sort', 'Merge Sort', 'Selection Sort',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Merge sort maintains relative order.
Option A is wrong because quick sort unstable.
Option B is wrong because heap unstable.
Option D is wrong because selection unstable.'),
('Which data structure stores hierarchical data?',
 'Graph', 'Tree', 'Array', 'Stack',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Tree represents hierarchy.
Option A is wrong because graph general network.
Option C is wrong because array linear.
Option D is wrong because stack sequential.'),
('Which algorithm uses relaxation technique?',
 'Bellman-Ford', 'Binary Search', 'Heap Sort', 'DFS',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Bellman-Ford relaxes edges repeatedly.
Option B is wrong because binary search divides.
Option C is wrong because heap sort arranges heap.
Option D is wrong because DFS traverses.'),
('Which data structure is used for autocomplete?',
 'Trie', 'Stack', 'Queue', 'Heap',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Trie efficiently stores prefixes.
Option B is wrong because stack LIFO.
Option C is wrong because queue FIFO.
Option D is wrong because heap priority-based.'),
('Which problem can be solved using backtracking?',
 'N-Queens', 'Binary Search', 'Heap Insert', 'Linear Search',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
N-Queens uses backtracking to try positions.
Option B is wrong because binary search deterministic.
Option C is wrong because heap insert direct.
Option D is wrong because linear search simple.'),
('Which traversal is Depth First?',
 'BFS', 'Level Order', 'DFS', 'Circular',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
DFS explores depth before breadth.
Option A is wrong because BFS breadth-first.
Option B is wrong because level order BFS.
Option D is wrong because circular invalid.'),
('Which algorithm finds shortest path in weighted graph without negative cycle?',
 'Dijkstra', 'Prim', 'Kruskal', 'Selection Sort',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Dijkstra finds shortest path with non-negative weights.
Option B is wrong because Prim MST.
Option C is wrong because Kruskal MST.
Option D is wrong because selection sort sorting.'),
('Which data structure is best for implementing BFS?',
 'Stack', 'Queue', 'Deque', 'Heap',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Queue ensures FIFO order.
Option A is wrong because stack LIFO.
Option C is wrong because deque unnecessary.
Option D is wrong because heap priority.'),
('Which algorithm is used to find articulation points?',
 'DFS', 'Binary Search', 'Merge Sort', 'Heapify',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
DFS based algorithm finds articulation points.
Option B is wrong because binary search searching.
Option C is wrong because merge sorting.
Option D is wrong because heapify heap operation.'),
('Which structure is used in Topological Sort BFS version?',
 'Stack', 'Queue', 'Heap', 'Array',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Kahn’s algorithm uses queue.
Option A is wrong because stack DFS method.
Option C is wrong because heap unnecessary.
Option D is wrong because array static.'),
('Which algorithm detects negative weight cycles?',
 'Bellman-Ford', 'Dijkstra', 'Prim', 'BFS',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Bellman-Ford can detect negative cycles.
Option B is wrong because Dijkstra cannot.
Option C is wrong because Prim MST.
Option D is wrong because BFS traversal.'),
('Which data structure supports prefix search?',
 'Trie', 'Graph', 'Stack', 'Heap',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Trie stores strings by prefix.
Option B is wrong because graph general.
Option C is wrong because stack sequential.
Option D is wrong because heap priority.'),
('Which technique avoids overlapping subproblems recomputation?',
 'Dynamic Programming', 'Greedy', 'DFS', 'Sorting',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
DP stores solutions to avoid repetition.
Option B is wrong because greedy no storage.
Option C is wrong because DFS traversal.
Option D is wrong because sorting rearranges.'),
('Which data structure is used in Prim’s algorithm?',
 'Priority Queue', 'Stack', 'Queue', 'Array only',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Prim uses priority queue to select min edge.
Option B is wrong because stack not needed.
Option C is wrong because queue insufficient.
Option D is wrong because array inefficient.'),
('Which tree is used in database indexing?',
 'Binary Tree', 'AVL Tree', 'B-Tree', 'Heap',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
B-Tree is used in indexing systems.
Option A is wrong because binary tree may unbalanced.
Option B is wrong because AVL not disk optimized.
Option D is wrong because heap priority-based.'),
('Which algorithm sorts using heap structure?',
 'Heap Sort', 'Merge Sort', 'Insertion Sort', 'Quick Sort',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Heap sort builds heap then extracts max.
Option B is wrong because merge divides.
Option C is wrong because insertion shifts.
Option D is wrong because quick partitions.'),
('Which traversal visits root before children?',
 'Inorder', 'Postorder', 'Preorder', 'Level order',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Preorder visits root first.
Option A is wrong because inorder root middle.
Option B is wrong because postorder root last.
Option D is wrong because level order breadth.'),
('Which data structure allows fast union operations?',
 'Union-Find', 'Stack', 'Queue', 'Heap',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Union-Find supports union efficiently.
Option B is wrong because stack LIFO.
Option C is wrong because queue FIFO.
Option D is wrong because heap priority.'),
('Which algorithm is used for string pattern matching?',
 'KMP', 'Heap Sort', 'Prim', 'Dijkstra',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
KMP efficiently matches pattern in text.
Option B is wrong because heap sort sorting.
Option C is wrong because Prim MST.
Option D is wrong because Dijkstra path.'),
('Which data structure is used to represent weighted graph efficiently?',
 'Adjacency Matrix', 'Adjacency List', 'Stack', 'Queue',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Adjacency list efficiently stores weighted sparse graphs.
Option A is wrong because matrix wastes memory.
Option C is wrong because stack not for graph.
Option D is wrong because queue not representation.')
ON CONFLICT DO NOTHING;

-- DSA Questions 401 to 450
INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, category, explanation)
VALUES
('Given an array, find the maximum subarray sum using Kadane’s Algorithm.',
 'O(n²)', 'O(n log n)', 'O(n)', 'O(log n)',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Kadane’s algorithm computes max subarray sum in linear time.
Option A is wrong because brute force checks all subarrays.
Option B is wrong because divide and conquer is slower.
Option D is wrong because logarithmic time is impossible.'),
('Which data structure is most suitable to implement a sliding window maximum?',
 'Stack', 'Queue', 'Deque', 'Heap',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Deque allows insertion and deletion from both ends efficiently.
Option A is wrong because stack is LIFO.
Option B is wrong because queue cannot remove from both ends.
Option D is wrong because heap increases time complexity.'),
('What is the time complexity of Floyd-Warshall algorithm?',
 'O(V³)', 'O(V²)', 'O(E log V)', 'O(V log V)',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Floyd-Warshall computes all-pairs shortest path in cubic time.
Option B is wrong because two loops are insufficient.
Option C is wrong because that is Dijkstra based.
Option D is wrong because log factor not involved.'),
('Which problem uses two-pointer technique efficiently?',
 'Longest Palindromic Substring', 'Two Sum in sorted array', 'Topological Sorting', 'Dijkstra Algorithm',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Two pointers reduce complexity in sorted arrays.
Option A is wrong because it uses DP.
Option C is wrong because it is graph-based.
Option D is wrong because it is greedy + PQ.'),
('Which algorithm is used to find maximum flow in a network?',
 'Dijkstra', 'Prim', 'Ford-Fulkerson', 'Kruskal',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Ford-Fulkerson computes max flow using augmenting paths.
Option A is wrong because Dijkstra finds shortest path.
Option B is wrong because Prim finds MST.
Option D is wrong because Kruskal finds MST.'),
('What is the time complexity of building a heap?',
 'O(n log n)', 'O(n)', 'O(log n)', 'O(n²)',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Heap can be built in linear time using bottom-up approach.
Option A is wrong because that is repeated insert.
Option C is wrong because log n is per operation.
Option D is wrong because quadratic is incorrect.'),
('Which algorithm is used in HackerRank for string pattern matching?',
 'Rabin-Karp', 'Binary Search', 'Heap Sort', 'Prim',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Rabin-Karp uses hashing for efficient pattern matching.
Option B is wrong because binary search needs sorted input.
Option C is wrong because heap sort is sorting.
Option D is wrong because Prim is MST.'),
('Which problem can be solved using bit manipulation?',
 'Counting set bits', 'Binary Search', 'DFS traversal', 'Merge Sort',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Bit manipulation directly counts set bits efficiently.
Option B is wrong because it searches sorted data.
Option C is wrong because traversal is graph-based.
Option D is wrong because merge sort is divide and conquer.'),
('Which algorithm detects cycle in directed graph efficiently?',
 'DFS with recursion stack', 'BFS only', 'Binary Search', 'Heapify',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
DFS with recursion stack detects back edges.
Option B is wrong because BFS alone cannot detect cycles.
Option C is wrong because binary search unrelated.
Option D is wrong because heapify is for heaps.'),
('Which data structure is used to optimize LCA queries?',
 'Segment Tree', 'Sparse Table', 'Queue', 'Stack',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Sparse table allows fast RMQ for LCA.
Option A is wrong because segment tree is slower.
Option C is wrong because queue is FIFO.
Option D is wrong because stack LIFO.'),
('Which algorithm solves the N-Queens problem?',
 'Greedy', 'Backtracking', 'Dynamic Programming', 'Divide and Conquer',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Backtracking tries all valid configurations.
Option A is wrong because greedy fails.
Option C is wrong because DP not suitable.
Option D is wrong because no optimal substructure.'),
('Which data structure is ideal for interval scheduling?',
 'Priority Queue', 'Stack', 'Array', 'Graph',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Priority queue selects minimum end time.
Option B is wrong because stack is LIFO.
Option C is wrong because array static.
Option D is wrong because graph unnecessary.'),
('What is the time complexity of KMP algorithm?',
 'O(n + m)', 'O(n²)', 'O(log n)', 'O(m log n)',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
KMP preprocesses pattern for linear matching.
Option B is wrong because brute force is quadratic.
Option C is wrong because logarithmic is impossible.
Option D is wrong because log factor not used.'),
('Which technique is used to optimize recursive DP?',
 'Memoization', 'Sorting', 'Greedy', 'Traversal',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Memoization stores computed states.
Option B is wrong because sorting rearranges.
Option C is wrong because greedy ignores future.
Option D is wrong because traversal only visits.'),
('Which data structure supports order statistics?',
 'Balanced BST', 'Queue', 'Stack', 'Array',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Balanced BST supports kth smallest efficiently.
Option B is wrong because queue FIFO.
Option C is wrong because stack LIFO.
Option D is wrong because array needs sorting.'),
('Which algorithm is used for range minimum queries?',
 'Sparse Table', 'Bubble Sort', 'DFS', 'Heapify',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Sparse table answers RMQ in O(1).
Option B is wrong because bubble sort sorts.
Option C is wrong because DFS traverses.
Option D is wrong because heapify builds heap.'),
('Which problem uses monotonic stack?',
 'Next Greater Element', 'Binary Search', 'BFS', 'Counting Sort',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Monotonic stack finds next greater efficiently.
Option B is wrong because binary search unrelated.
Option C is wrong because BFS graph-based.
Option D is wrong because counting sort different.'),
('Which algorithm is used to find bridges in graph?',
 'DFS', 'Prim', 'Kruskal', 'Dijkstra',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
DFS with low-link values finds bridges.
Option B is wrong because Prim MST.
Option C is wrong because Kruskal MST.
Option D is wrong because shortest path.'),
('Which data structure is used in sliding window median?',
 'Two Heaps', 'Stack', 'Queue', 'Array',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Two heaps maintain median efficiently.
Option B is wrong because stack insufficient.
Option C is wrong because queue unordered.
Option D is wrong because array inefficient.'),
('Which algorithm is used for topological sorting using BFS?',
 'Kahn’s Algorithm', 'DFS', 'Dijkstra', 'Bellman-Ford',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Kahn’s algorithm uses indegree and queue.
Option B is wrong because DFS different approach.
Option C is wrong because Dijkstra shortest path.
Option D is wrong because Bellman-Ford weighted.'),
('Which algorithm is used to find strongly connected components in linear time?',
 'Prim', 'Kosaraju', 'Dijkstra', 'Bellman-Ford',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Kosaraju’s algorithm finds SCCs using two DFS passes in O(V+E).
Option A is wrong because Prim finds MST.
Option C is wrong because Dijkstra finds shortest path.
Option D is wrong because Bellman-Ford handles negative weights.'),
('What is the time complexity of Tarjan’s algorithm for SCC?',
 'O(V²)', 'O(V log V)', 'O(V+E)', 'O(E log V)',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Tarjan’s algorithm runs in linear time O(V+E).
Option A is wrong because quadratic is incorrect.
Option B is wrong because log factor not used.
Option D is wrong because heap not required.'),
('Which data structure is used for persistent segment tree?',
 'Array', 'Linked List', 'Binary Tree', 'Stack',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
Persistent segment tree is a versioned binary tree.
Option A is wrong because array cannot maintain versions.
Option B is wrong because linked list unsuitable.
Option D is wrong because stack LIFO.'),
('Which technique is used in Mo’s Algorithm?',
 'Square root decomposition', 'Divide and Conquer', 'Greedy', 'Backtracking',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Mo’s algorithm uses sqrt decomposition for query optimization.
Option B is wrong because not recursive divide.
Option C is wrong because not greedy.
Option D is wrong because not backtracking.'),
('What is the time complexity of Sieve of Eratosthenes?',
 'O(n log log n)', 'O(n log n)', 'O(n²)', 'O(log n)',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Sieve runs in O(n log log n).
Option B is wrong because extra log factor.
Option C is wrong because too slow.
Option D is wrong because log n is incorrect.'),
('Which data structure is used in A* search algorithm?',
 'Queue', 'Priority Queue', 'Stack', 'Array',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
A* uses priority queue ordered by f-cost.
Option A is wrong because simple queue insufficient.
Option C is wrong because stack LIFO.
Option D is wrong because array not efficient.'),
('Which algorithm finds articulation points in graph?',
 'DFS with low time', 'Binary Search', 'Heapify', 'Quick Sort',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
DFS using discovery and low values finds articulation points.
Option B is wrong because binary search unrelated.
Option C is wrong because heapify builds heap.
Option D is wrong because quick sort sorts.'),
('What is amortized time complexity of dynamic array push_back?',
 'O(n)', 'O(1)', 'O(log n)', 'O(n log n)',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Amortized insertion is constant time.
Option A is wrong because resizing rare.
Option C is wrong because no log factor.
Option D is wrong because no sorting.'),
('Which algorithm is used for finding Eulerian Path?',
 'Hierholzer’s Algorithm', 'Dijkstra', 'Prim', 'Kruskal',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Hierholzer’s algorithm constructs Eulerian path.
Option B is wrong because Dijkstra shortest path.
Option C is wrong because Prim MST.
Option D is wrong because Kruskal MST.'),
('Which technique is used in meet-in-the-middle problems?',
 'Divide search space into two halves', 'Greedy selection', 'Backtracking only', 'Sorting only',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Meet-in-the-middle splits problem into two halves.
Option B is wrong because greedy insufficient.
Option C is wrong because not brute recursion.
Option D is wrong because sorting alone insufficient.'),
('Which data structure helps in heavy-light decomposition?',
 'Segment Tree', 'Stack', 'Queue', 'Heap',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Segment tree is used over decomposed chains.
Option B is wrong because stack LIFO.
Option C is wrong because queue FIFO.
Option D is wrong because heap priority-based.'),
('Which algorithm computes shortest path in DAG efficiently?',
 'Topological Sort + Relaxation', 'Dijkstra', 'Prim', 'BFS only',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
DAG shortest path uses topological order relaxation.
Option B is wrong because not required.
Option C is wrong because Prim MST.
Option D is wrong because BFS ignores weights.'),
('Which structure is used in Fenwick Tree?',
 'Binary Indexed Tree', 'Heap', 'Trie', 'Graph',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Fenwick tree is Binary Indexed Tree.
Option B is wrong because heap different.
Option C is wrong because trie stores strings.
Option D is wrong because graph network.'),
('Which algorithm is used to find maximum bipartite matching?',
 'Hopcroft-Karp', 'Prim', 'Dijkstra', 'Heap Sort',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Hopcroft-Karp solves bipartite matching efficiently.
Option B is wrong because Prim MST.
Option C is wrong because shortest path.
Option D is wrong because sorting.'),
('Which concept is used in rolling hash?',
 'Polynomial hashing', 'Heap property', 'Greedy choice', 'Traversal',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Rolling hash uses polynomial hashing.
Option B is wrong because heap unrelated.
Option C is wrong because greedy not hashing.
Option D is wrong because traversal different.'),
('Which data structure is used in suffix array construction?',
 'Array with sorting', 'Queue', 'Stack', 'Heap',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Suffix array built using sorting techniques.
Option B is wrong because queue FIFO.
Option C is wrong because stack LIFO.
Option D is wrong because heap not necessary.'),
('Which algorithm finds minimum cut in graph?',
 'Ford-Fulkerson', 'Dijkstra', 'Prim', 'Binary Search',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Max-flow min-cut theorem applies.
Option B is wrong because shortest path.
Option C is wrong because MST.
Option D is wrong because searching.'),
('Which technique is used in bitmask DP?',
 'State compression', 'Greedy', 'Heapify', 'Traversal',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Bitmask DP compresses state using bits.
Option B is wrong because greedy no states.
Option C is wrong because heapify heap.
Option D is wrong because traversal only.'),
('Which tree supports range updates and queries?',
 'Segment Tree with Lazy Propagation', 'Stack', 'Queue', 'Trie',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Lazy propagation optimizes range updates.
Option B is wrong because stack LIFO.
Option C is wrong because queue FIFO.
Option D is wrong because trie prefix-based.'),
('Which algorithm is used to compute convex hull?',
 'Graham Scan', 'Merge Sort', 'Binary Search', 'Heapify',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Graham Scan finds convex hull in O(n log n).
Option B is wrong because merge sorts only.
Option C is wrong because binary search unrelated.
Option D is wrong because heapify heap.'),
('Which algorithm is used to find minimum spanning tree in dense graphs efficiently?',
 'Prim using adjacency matrix', 'Kruskal using union find', 'Dijkstra algorithm', 'Bellman-Ford algorithm',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Prim with adjacency matrix performs better on dense graphs.
Option B is wrong because Kruskal suits sparse graphs.
Option C is wrong because Dijkstra finds shortest paths.
Option D is wrong because Bellman-Ford handles negative edges.'),
('What is the time complexity of Hopcroft–Karp algorithm?',
 'O(VE)', 'O(E√V)', 'O(V²)', 'O(E log V)',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Hopcroft–Karp runs in O(E√V).
Option A is wrong because that is naive matching.
Option C is wrong because quadratic not optimal.
Option D is wrong because no heap involved.'),
('Which data structure enables persistent stack implementation?',
 'Linked List', 'Array', 'Binary Heap', 'Queue',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Linked lists allow versioning easily.
Option B is wrong because arrays overwrite memory.
Option C is wrong because heap is priority-based.
Option D is wrong because queue FIFO.'),
('Which algorithm finds minimum cost to connect all points in 2D plane?',
 'Prim’s Algorithm', 'DFS', 'Bellman-Ford', 'Binary Search',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Prim constructs MST minimizing total distance.
Option B is wrong because DFS does not optimize.
Option C is wrong because Bellman-Ford is for paths.
Option D is wrong because binary search is searching.'),
('What is the space complexity of Floyd-Warshall algorithm?',
 'O(V)', 'O(E)', 'O(V²)', 'O(V log V)',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
It uses a 2D matrix of size V×V.
Option A is wrong because single dimension insufficient.
Option B is wrong because edges not stored alone.
Option D is wrong because no log factor.'),
('Which technique is used to avoid TLE in brute force recursion?',
 'Memoization', 'Iteration', 'Sorting', 'Binary Search',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Memoization stores results and avoids recomputation.
Option B is wrong because iteration alone insufficient.
Option C is wrong because sorting does not reduce recursion.
Option D is wrong because binary search unrelated.'),
('Which data structure supports efficient offline range queries?',
 'Mo’s Algorithm with array', 'Stack', 'Queue', 'Heap',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Mo’s algorithm reorders queries for efficiency.
Option B is wrong because stack LIFO.
Option C is wrong because queue FIFO.
Option D is wrong because heap unnecessary.'),
('Which algorithm is used to find longest palindromic substring in linear time?',
 'Manacher’s Algorithm', 'KMP', 'Rabin-Karp', 'Z Algorithm',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Manacher’s algorithm runs in O(n).
Option B is wrong because KMP is for pattern matching.
Option C is wrong because Rabin-Karp uses hashing.
Option D is wrong because Z algorithm matches prefix.'),
('Which data structure is used to process queries on static arrays?',
 'Sparse Table', 'Segment Tree', 'Stack', 'Queue',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Sparse table answers queries in O(1).
Option B is wrong because it is dynamic.
Option C is wrong because stack sequential.
Option D is wrong because queue FIFO.'),
('Which graph algorithm runs using BFS on residual graph?',
 'Edmonds-Karp', 'Dijkstra', 'Prim', 'DFS',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Edmonds-Karp is BFS-based max flow.
Option B is wrong because Dijkstra shortest path.
Option C is wrong because Prim MST.
Option D is wrong because DFS not used.')
ON CONFLICT DO NOTHING;

-- DSA Questions 451 to 500
INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, category, explanation)
VALUES
('Which technique is used to optimize knapsack from O(nW) to O(W)?',
 'Space optimization DP', 'Greedy choice', 'Divide and conquer', 'Sorting',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Only previous row is required in DP.
Option B is wrong because greedy fails.
Option C is wrong because overlapping subproblems exist.
Option D is wrong because sorting does not help.'),
('Which algorithm is used for substring search with multiple patterns?',
 'Aho-Corasick', 'KMP', 'Binary Search', 'DFS',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Aho-Corasick handles multiple patterns efficiently.
Option B is wrong because KMP handles single pattern.
Option C is wrong because binary search unrelated.
Option D is wrong because DFS traversal.'),
('Which data structure is required for median of stream?',
 'Two heaps', 'Queue', 'Stack', 'Array',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Min heap and max heap balance median.
Option B is wrong because queue FIFO.
Option C is wrong because stack LIFO.
Option D is wrong because array inefficient.'),
('Which problem is solved using interval DP?',
 'Matrix Chain Multiplication', 'Binary Search', 'Counting Sort', 'DFS traversal',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Matrix chain uses interval partitioning.
Option B is wrong because binary search searching.
Option C is wrong because counting sort linear.
Option D is wrong because DFS traversal.'),
('Which algorithm finds maximum independent set in tree?',
 'Tree DP', 'Greedy', 'BFS', 'Heapify',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Tree DP considers include/exclude cases.
Option B is wrong because greedy fails.
Option C is wrong because BFS traversal.
Option D is wrong because heapify heap.'),
('Which technique is used in binary lifting?',
 'Precomputation', 'Greedy', 'Sorting', 'Traversal',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Binary lifting precomputes ancestors.
Option B is wrong because greedy not applicable.
Option C is wrong because sorting unnecessary.
Option D is wrong because traversal insufficient.'),
('Which algorithm is used for minimum vertex cover in bipartite graph?',
 'Konig’s theorem', 'Prim', 'Dijkstra', 'DFS',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Konig’s theorem relates matching to vertex cover.
Option B is wrong because Prim MST.
Option C is wrong because Dijkstra shortest path.
Option D is wrong because DFS traversal.'),
('Which problem is solved using inclusion-exclusion principle?',
 'Counting subsets', 'Binary search', 'Heap sort', 'DFS',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Inclusion-exclusion handles overlapping counts.
Option B is wrong because binary search searching.
Option C is wrong because heap sort sorting.
Option D is wrong because DFS traversal.'),
('Which data structure supports XOR range queries efficiently?',
 'Segment Tree', 'Queue', 'Stack', 'Linked List',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Segment tree supports range operations.
Option B is wrong because queue FIFO.
Option C is wrong because stack LIFO.
Option D is wrong because linked list slow.'),
('Which algorithm detects negative cycle reachable from source?',
 'Bellman-Ford', 'Dijkstra', 'Prim', 'BFS',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Bellman-Ford checks relaxation in Vth iteration.
Option B is wrong because Dijkstra fails.
Option C is wrong because Prim MST.
Option D is wrong because BFS unweighted.'),
('Which algorithm finds all pairs shortest paths efficiently?',
 'Floyd-Warshall', 'Dijkstra', 'DFS', 'Prim',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Floyd-Warshall computes all-pairs paths.
Option B is wrong because single-source.
Option C is wrong because traversal.
Option D is wrong because MST.'),
('Which problem uses bitmasking with DP?',
 'Travelling Salesman', 'Binary Search', 'Insertion Sort', 'DFS',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
TSP uses state compression DP.
Option B is wrong because binary search.
Option C is wrong because sorting.
Option D is wrong because traversal.'),
('Which structure enables fast prefix XOR queries?',
 'Prefix array', 'Queue', 'Stack', 'Heap',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Prefix array allows O(1) XOR queries.
Option B is wrong because queue FIFO.
Option C is wrong because stack LIFO.
Option D is wrong because heap priority.'),
('Which algorithm is used for minimum cost max flow?',
 'Successive SPFA', 'Prim', 'DFS', 'Heap sort',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
SPFA finds shortest augmenting path.
Option B is wrong because Prim MST.
Option C is wrong because DFS traversal.
Option D is wrong because sorting.'),
('Which technique helps reduce recursion depth?',
 'Tail recursion optimization', 'Sorting', 'Greedy', 'Hashing',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Tail recursion can be optimized by compiler.
Option B is wrong because sorting unrelated.
Option C is wrong because greedy logic.
Option D is wrong because hashing keys.'),
('Which problem uses centroid decomposition?',
 'Tree distance queries', 'Binary search', 'Sorting arrays', 'Stack operations',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Centroid decomposition optimizes tree queries.
Option B is wrong because searching.
Option C is wrong because sorting.
Option D is wrong because stack LIFO.'),
('Which algorithm finds maximum rectangle in histogram?',
 'Stack-based algorithm', 'Binary search', 'Heap sort', 'DFS',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Monotonic stack computes nearest smaller elements.
Option B is wrong because binary search not suitable.
Option C is wrong because heap sort sorting.
Option D is wrong because DFS traversal.'),
('Which algorithm solves assignment problem optimally?',
 'Hungarian Algorithm', 'Greedy', 'DFS', 'Binary Search',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Hungarian algorithm solves assignment optimally.
Option B is wrong because greedy fails.
Option C is wrong because DFS traversal.
Option D is wrong because binary search.'),
('Which technique is used in fast exponentiation?',
 'Binary exponentiation', 'Linear multiplication', 'Greedy', 'Sorting',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Binary exponentiation reduces time to log n.
Option B is wrong because linear slower.
Option C is wrong because greedy irrelevant.
Option D is wrong because sorting unrelated.'),
('Which structure supports online queries efficiently?',
 'Segment Tree', 'Stack', 'Queue', 'Array',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Segment tree handles updates and queries online.
Option B is wrong because stack sequential.
Option C is wrong because queue FIFO.
Option D is wrong because array static.'),
('Which algorithm is used in minimum enclosing circle problem?',
 'Welzl’s Algorithm', 'Graham Scan', 'Binary Search', 'DFS',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Welzl’s algorithm finds minimum enclosing circle.
Option B is wrong because convex hull only.
Option C is wrong because binary search unrelated.
Option D is wrong because DFS traversal.'),
('Which technique reduces recursive stack overflow?',
 'Iterative conversion', 'Sorting', 'Greedy', 'Hashing',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Iterative approach avoids recursion depth.
Option B is wrong because sorting unrelated.
Option C is wrong because greedy logic.
Option D is wrong because hashing keys.'),
('Which algorithm finds minimum number of swaps to sort array?',
 'Cycle decomposition', 'Merge sort', 'Binary search', 'DFS',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Cycle decomposition counts swaps.
Option B is wrong because merge sorts.
Option C is wrong because searching.
Option D is wrong because traversal.'),
('Which problem uses difference array technique?',
 'Range update queries', 'Binary search', 'Heap sort', 'DFS',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Difference array optimizes range updates.
Option B is wrong because searching.
Option C is wrong because sorting.
Option D is wrong because traversal.'),
('Which structure is used in order statistic tree?',
 'Balanced BST', 'Queue', 'Stack', 'Array',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Balanced BST supports rank queries.
Option B is wrong because queue FIFO.
Option C is wrong because stack LIFO.
Option D is wrong because array inefficient.'),
('Which algorithm is used to find k shortest paths?',
 'Yen’s Algorithm', 'Dijkstra', 'Prim', 'DFS',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Yen’s algorithm finds k shortest paths.
Option B is wrong because Dijkstra single path.
Option C is wrong because Prim MST.
Option D is wrong because DFS traversal.'),
('Which data structure helps compress coordinates?',
 'Map with sorting', 'Stack', 'Queue', 'Heap',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Sorting + map assigns compressed indices.
Option B is wrong because stack LIFO.
Option C is wrong because queue FIFO.
Option D is wrong because heap priority.'),
('Which algorithm handles dynamic connectivity?',
 'Union-Find with rollback', 'DFS', 'BFS', 'Heapify',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Rollback DSU supports dynamic connectivity.
Option B is wrong because DFS static.
Option C is wrong because BFS static.
Option D is wrong because heapify heap.'),
('Which technique is used in randomized algorithms?',
 'Random pivot selection', 'Greedy choice', 'Sorting', 'Traversal',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Random pivot avoids worst case.
Option B is wrong because greedy deterministic.
Option C is wrong because sorting unrelated.
Option D is wrong because traversal.'),
('Which algorithm is used for maximum XOR pair?',
 'Binary Trie', 'Queue', 'Stack', 'Array',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Binary trie finds max XOR efficiently.
Option B is wrong because queue FIFO.
Option C is wrong because stack LIFO.
Option D is wrong because array brute.'),
('Which problem uses sweep line algorithm?',
 'Interval overlap detection', 'Binary search', 'Heap sort', 'DFS',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Sweep line processes events efficiently.
Option B is wrong because searching.
Option C is wrong because sorting only.
Option D is wrong because traversal.'),
('Which algorithm is used to find minimum cut in undirected graph?',
 'Stoer–Wagner', 'Prim', 'Dijkstra', 'DFS',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Stoer–Wagner finds global min cut.
Option B is wrong because Prim MST.
Option C is wrong because shortest path.
Option D is wrong because traversal.'),
('Which technique helps solve digit DP problems?',
 'State DP', 'Greedy', 'Sorting', 'Traversal',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Digit DP uses digit states.
Option B is wrong because greedy fails.
Option C is wrong because sorting irrelevant.
Option D is wrong because traversal.'),
('Which algorithm finds minimum time to complete tasks with dependencies?',
 'Topological sort + DP', 'Binary search', 'Heap sort', 'DFS only',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
DP on DAG computes minimum time.
Option B is wrong because searching.
Option C is wrong because sorting.
Option D is wrong because DFS alone insufficient.'),
('Which technique is used to avoid recursion in DFS?',
 'Explicit stack', 'Queue', 'Array', 'Heap',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Stack simulates recursion.
Option B is wrong because queue BFS.
Option C is wrong because array static.
Option D is wrong because heap priority.'),
('Which problem uses centroid finding?',
 'Tree decomposition', 'Binary search', 'Sorting', 'Stack usage',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Centroid divides tree efficiently.
Option B is wrong because searching.
Option C is wrong because sorting.
Option D is wrong because stack.'),
('Which algorithm finds maximum submatrix sum?',
 '2D Kadane’s Algorithm', 'Binary search', 'Heap sort', 'DFS',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
2D Kadane extends 1D approach.
Option B is wrong because searching.
Option C is wrong because sorting.
Option D is wrong because traversal.'),
('Which structure supports fast LCA queries?',
 'Binary Lifting', 'Queue', 'Stack', 'Heap',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Binary lifting answers LCA in log n.
Option B is wrong because queue FIFO.
Option C is wrong because stack LIFO.
Option D is wrong because heap priority.'),
('Which algorithm is used for maximum clique problem?',
 'Branch and Bound', 'Greedy', 'DFS', 'Binary search',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Branch and bound prunes search space.
Option B is wrong because greedy fails.
Option C is wrong because DFS brute.
Option D is wrong because searching.'),
('Which technique is used in fast IO optimization?',
 'Buffering', 'Greedy', 'Sorting', 'DFS',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Buffering reduces IO overhead.
Option B is wrong because greedy logic.
Option C is wrong because sorting unrelated.
Option D is wrong because traversal.'),
('Which algorithm is used to find bridges in an undirected graph?',
 'Breadth First Search', 'Tarjan DFS with low-link values', 'Prim Algorithm', 'Floyd Warshall',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Tarjan’s DFS using discovery time and low-link values finds bridges in O(V+E).
Option A is wrong because BFS alone cannot compute low-link values.
Option C is wrong because Prim finds MST.
Option D is wrong because Floyd Warshall finds all-pairs shortest paths.'),
('What is the time complexity of building a heap from an array?',
 'O(n)', 'O(n log n)', 'O(log n)', 'O(n²)',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Building heap using heapify bottom-up takes O(n).
Option B is wrong because that is for repeated insertions.
Option C is wrong because not logarithmic.
Option D is wrong because quadratic is incorrect.'),
('Which data structure is best for implementing LRU Cache efficiently?',
 'Stack', 'Queue', 'HashMap with Doubly Linked List', 'Binary Search Tree',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
LRU uses hashmap for O(1) access and doubly linked list for order maintenance.
Option A is wrong because stack cannot update middle nodes.
Option B is wrong because queue lacks direct access.
Option D is wrong because BST gives O(log n).'),
('Which algorithm solves 2-SAT problem efficiently?',
 'Kosaraju SCC', 'Dijkstra', 'Prim', 'Kruskal',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
2-SAT is solved by reducing to SCC using Kosaraju or Tarjan.
Option B is wrong because shortest path.
Option C is wrong because MST.
Option D is wrong because MST.'),
('Which data structure is used in Treap?',
 'BST + Heap property', 'Queue + Stack', 'Graph + Array', 'Trie + Hashing',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Treap combines Binary Search Tree and Heap priorities.
Option B is wrong because not combination.
Option C is wrong because unrelated.
Option D is wrong because unrelated.'),
('What is the complexity of KMP string matching?',
 'O(n + m)', 'O(n²)', 'O(n log n)', 'O(log n)',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
KMP runs in linear time using LPS array.
Option B is wrong because naive approach.
Option C is wrong because no log factor.
Option D is wrong because too small.'),
('Which algorithm is used for minimum spanning tree using union-find?',
 'Dijkstra', 'Kruskal', 'Bellman Ford', 'BFS',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Kruskal uses sorting edges and union-find.
Option A is wrong because shortest path.
Option C is wrong because negative edge handling.
Option D is wrong because traversal only.'),
('Which problem uses sliding window with deque for O(n) solution?',
 'Maximum of all subarrays of size k', 'Binary search tree insertion', 'Merge sort', 'Heap construction',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Deque maintains candidates for window maximum.
Option B is wrong because tree operation.
Option C is wrong because sorting.
Option D is wrong because heap build.'),
('Which technique is used in Sparse Table?',
 'Dynamic Programming', 'Greedy', 'Backtracking', 'Divide and Conquer only',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Sparse table precomputes overlapping intervals for RMQ.
Option B is wrong because greedy not used.
Option C is wrong because not recursion search.
Option D is wrong because preprocessing required.'),
('Which algorithm detects negative weight cycles?',
 'Bellman-Ford', 'Prim', 'Dijkstra', 'Heap Sort',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Bellman-Ford detects negative cycles after V-1 relaxations.
Option B is wrong because MST.
Option C is wrong because fails on negative edges.
Option D is wrong because sorting.')
ON CONFLICT DO NOTHING;

-- DSA Questions 501 to 550
INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, category, explanation)
VALUES
('Which structure is used for disjoint set optimization?',
 'Path Compression and Union by Rank', 'Binary Search', 'Greedy Choice', 'Heapify',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
DSU optimized using path compression and union by rank.
Option B is wrong because searching.
Option C is wrong because greedy unrelated.
Option D is wrong because heap build.'),
('Which algorithm is used in topological sorting?',
 'DFS or Kahn’s Algorithm', 'Prim', 'Binary Search', 'Merge Sort',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Topological sorting uses DFS or Kahn’s algorithm.
Option B is wrong because MST.
Option C is wrong because searching sorted array.
Option D is wrong because sorting numbers.'),
('Which technique is used in binary lifting?',
 'Precomputing 2^k ancestors', 'Greedy', 'Stack', 'Queue',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Binary lifting stores powers of two ancestors.
Option B is wrong because greedy unrelated.
Option C is wrong because stack not ancestor table.
Option D is wrong because queue not used.'),
('Which algorithm computes all-pairs shortest path?',
 'Floyd Warshall', 'Prim', 'Kruskal', 'BFS only',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Floyd Warshall runs in O(n³).
Option B is wrong because MST.
Option C is wrong because MST.
Option D is wrong because BFS ignores weights.'),
('Which tree structure supports order statistics?',
 'Augmented BST', 'Stack', 'Queue', 'Graph',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Order statistic tree stores subtree sizes.
Option B is wrong because stack LIFO.
Option C is wrong because queue FIFO.
Option D is wrong because graph network.'),
('Which problem can be solved using meet-in-the-middle for subset sum?',
 'Subset sum with n ≤ 40', 'Binary search tree traversal', 'Heap sort', 'Graph BFS',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Meet-in-the-middle splits into two halves for n ≤ 40.
Option B is wrong because tree traversal.
Option C is wrong because sorting.
Option D is wrong because BFS.'),
('Which data structure is used in persistent DSU?',
 'Versioned Parent Array', 'Stack', 'Queue', 'Trie',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Persistent DSU keeps version history of parent links.
Option B is wrong because stack LIFO.
Option C is wrong because queue FIFO.
Option D is wrong because trie prefix tree.'),
('Which technique optimizes DP with monotonic property?',
 'Divide and Conquer Optimization', 'Greedy only', 'Heapify', 'Stack',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Divide and conquer DP optimization reduces transitions.
Option B is wrong because greedy insufficient.
Option C is wrong because heap build.
Option D is wrong because stack unrelated.'),
('Which data structure supports prefix maximum queries efficiently?',
 'Segment Tree', 'Stack', 'Queue', 'Linked List',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Segment tree answers range queries in log n.
Option B is wrong because LIFO.
Option C is wrong because FIFO.
Option D is wrong because sequential access.'),
('Which algorithm is used for pattern searching with rolling hash?',
 'Rabin-Karp', 'Merge Sort', 'Prim', 'Dijkstra',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Rabin-Karp uses rolling hash for substring search.
Option B is wrong because sorting.
Option C is wrong because MST.
Option D is wrong because shortest path.'),
('Which algorithm solves maximum flow efficiently in practice?',
 'Edmonds-Karp', 'Heap Sort', 'Binary Search', 'Merge Sort',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Edmonds-Karp is BFS-based Ford-Fulkerson implementation.
Option B is wrong because sorting.
Option C is wrong because searching.
Option D is wrong because sorting.'),
('Which property ensures AVL tree balance?',
 'Height difference ≤ 1', 'Heap property', 'Color property', 'Queue property',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
AVL maintains balance factor -1,0,1.
Option B is wrong because heap.
Option C is wrong because red-black tree.
Option D is wrong because queue.'),
('Which algorithm finds longest increasing subsequence in O(n log n)?',
 'Binary search on tails', 'Bubble Sort', 'DFS', 'Heapify',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
LIS optimized uses binary search on tail array.
Option B is wrong because O(n²).
Option C is wrong because traversal only.
Option D is wrong because heap.'),
('Which structure is used for fast substring queries?',
 'Suffix Tree', 'Stack', 'Queue', 'Heap',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Suffix tree supports substring search in linear time.
Option B is wrong because LIFO.
Option C is wrong because FIFO.
Option D is wrong because priority-based.'),
('Which technique is used in binary exponentiation?',
 'Divide and Conquer', 'Greedy', 'Backtracking', 'Heapify',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Binary exponentiation halves exponent recursively.
Option B is wrong because greedy not used.
Option C is wrong because not search tree.
Option D is wrong because heap.'),
('Which structure supports lowest common ancestor queries efficiently?',
 'Binary Lifting Table', 'Stack', 'Queue', 'Array only',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Binary lifting answers LCA in O(log n).
Option B is wrong because LIFO.
Option C is wrong because FIFO.
Option D is wrong because static.'),
('Which algorithm is used for strongly connected components in one DFS pass?',
 'Tarjan', 'Prim', 'Dijkstra', 'Heap Sort',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Tarjan finds SCC in single DFS traversal.
Option B is wrong because MST.
Option C is wrong because shortest path.
Option D is wrong because sorting.'),
('Which technique is used to detect cycle in directed graph?',
 'DFS with recursion stack', 'Binary Search', 'Heapify', 'Merge Sort',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
DFS with recursion stack detects back edge.
Option B is wrong because searching sorted data.
Option C is wrong because heap.
Option D is wrong because sorting.'),
('Which data structure is optimal for interval queries?',
 'Segment Tree', 'Stack', 'Queue', 'Trie',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Segment tree supports interval queries.
Option B is wrong because LIFO.
Option C is wrong because FIFO.
Option D is wrong because string-based.'),
('Which algorithm finds minimum spanning tree using priority queue?',
 'Prim', 'Kruskal', 'Dijkstra', 'Bellman Ford',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Prim uses priority queue.
Option B is wrong because uses sorting.
Option C is wrong because shortest path.
Option D is wrong because negative edges.'),
('Which structure is used in skip list?',
 'Layered Linked Lists', 'Stack', 'Queue', 'Heap',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Skip list uses multiple linked list levels.
Option B is wrong because stack LIFO.
Option C is wrong because queue FIFO.
Option D is wrong because heap tree.'),
('Which technique reduces recursion stack overflow in DFS?',
 'Iterative DFS using stack', 'Greedy', 'Binary Search', 'Heapify',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Using explicit stack avoids recursion limit.
Option B is wrong because greedy unrelated.
Option C is wrong because searching.
Option D is wrong because heap.'),
('Which data structure supports k-th smallest query?',
 'Order Statistic Tree', 'Stack', 'Queue', 'Array only',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Order statistic tree maintains subtree sizes.
Option B is wrong because LIFO.
Option C is wrong because FIFO.
Option D is wrong because linear scan.'),
('Which algorithm is used for shortest path in weighted DAG?',
 'Topological + Relaxation', 'Prim', 'Heap Sort', 'Binary Search',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
DAG shortest path uses topological order.
Option B is wrong because MST.
Option C is wrong because sorting.
Option D is wrong because searching.'),
('Which technique is used in persistent segment tree?',
 'Node cloning', 'Heapify', 'Greedy', 'Queue',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Persistent tree clones nodes for versioning.
Option B is wrong because heap build.
Option C is wrong because greedy unrelated.
Option D is wrong because FIFO.'),
('Which algorithm is used for maximum bipartite matching improvement?',
 'Hopcroft-Karp', 'Dijkstra', 'Prim', 'Merge Sort',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Hopcroft-Karp improves matching to O(E√V).
Option B is wrong because shortest path.
Option C is wrong because MST.
Option D is wrong because sorting.'),
('Which technique is used in sliding window minimum?',
 'Deque', 'Stack only', 'Queue only', 'Heapify',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Deque maintains candidates efficiently.
Option B is wrong because stack insufficient.
Option C is wrong because queue lacks ordering.
Option D is wrong because heap slower.'),
('Which data structure is used in Trie for prefix matching?',
 'Character-indexed children array', 'Heap', 'Stack', 'Queue',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Trie stores children by characters.
Option B is wrong because heap priority.
Option C is wrong because LIFO.
Option D is wrong because FIFO.'),
('Which algorithm uses divide and conquer for closest pair of points?',
 'Closest Pair D&C', 'Prim', 'Dijkstra', 'Heap Sort',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Closest pair solved in O(n log n) using divide and conquer.
Option B is wrong because MST.
Option C is wrong because shortest path.
Option D is wrong because sorting only.'),
('Which property ensures Red-Black tree balance?',
 'Coloring and black-height rule', 'Height difference ≤1', 'Heap property', 'Queue property',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Red-black tree maintains color rules.
Option B is wrong because AVL property.
Option C is wrong because heap.
Option D is wrong because queue.'),
('Which technique is used in binary indexed tree?',
 'Prefix sum manipulation', 'Heapify', 'Greedy', 'Traversal only',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
BIT updates prefix sums efficiently.
Option B is wrong because heap.
Option C is wrong because greedy.
Option D is wrong because insufficient.'),
('Which algorithm finds strongly connected components efficiently?',
 'Kosaraju', 'Prim', 'Merge Sort', 'Binary Search',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Kosaraju runs two DFS passes.
Option B is wrong because MST.
Option C is wrong because sorting.
Option D is wrong because searching.'),
('Which data structure supports undo operations efficiently?',
 'Persistent Data Structure', 'Stack only', 'Queue', 'Heap',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Persistent structures maintain versions.
Option B is wrong because limited.
Option C is wrong because FIFO.
Option D is wrong because priority.'),
('Which technique is used in DP optimization with convex hull trick?',
 'Maintaining lower hull of lines', 'Heapify', 'Greedy only', 'Binary Search Tree traversal',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Convex hull trick keeps candidate lines.
Option B is wrong because heap build.
Option C is wrong because greedy insufficient.
Option D is wrong because traversal only.'),
('Which algorithm computes transitive closure?',
 'Floyd Warshall', 'Prim', 'Dijkstra', 'Heap Sort',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Floyd Warshall computes reachability.
Option B is wrong because MST.
Option C is wrong because shortest path.
Option D is wrong because sorting.'),
('Which technique is used in meet-in-the-middle knapsack?',
 'Split items into halves', 'Greedy only', 'Heapify', 'Queue traversal',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Meet-in-the-middle splits into halves.
Option B is wrong because greedy not optimal.
Option C is wrong because heap.
Option D is wrong because traversal.'),
('Which data structure is used for suffix automaton?',
 'State machine with transitions', 'Heap', 'Stack', 'Queue',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Suffix automaton is finite automaton.
Option B is wrong because heap.
Option C is wrong because LIFO.
Option D is wrong because FIFO.'),
('Which algorithm is used for Eulerian circuit?',
 'Hierholzer', 'Dijkstra', 'Prim', 'Merge Sort',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Hierholzer constructs Eulerian circuit.
Option B is wrong because shortest path.
Option C is wrong because MST.
Option D is wrong because sorting.'),
('Which technique is used in matrix exponentiation?',
 'Fast exponentiation by squaring', 'Heapify', 'Greedy', 'Binary Search',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Matrix exponentiation uses repeated squaring.
Option B is wrong because heap.
Option C is wrong because greedy.
Option D is wrong because searching.'),
('Which data structure supports range minimum query efficiently with updates?',
 'Segment Tree', 'Stack', 'Queue', 'Array only',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Segment tree handles RMQ with updates in O(log n).
Option B is wrong because LIFO.
Option C is wrong because FIFO.
Option D is wrong because static array insufficient.'),
('Which algorithm is most suitable for finding articulation points in a graph?',
 'Breadth First Search', 'Tarjan DFS algorithm', 'Prim Algorithm', 'Bellman Ford',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Tarjan DFS uses discovery time and low values to identify articulation points.
Option A is wrong because BFS cannot track low-link values.
Option C is wrong because Prim finds MST.
Option D is wrong because Bellman Ford finds shortest paths.'),
('What is the amortized time complexity of push operation in a dynamic array?',
 'O(1)', 'O(log n)', 'O(n)', 'O(n log n)',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Dynamic arrays resize occasionally but average cost per push is O(1).
Option B is wrong because no logarithmic behavior.
Option C is wrong because resizing is not frequent.
Option D is wrong because no sorting involved.'),
('Which algorithm efficiently finds median of two sorted arrays?',
 'Merge both arrays', 'Binary search on partitions', 'Heap sort', 'Linear scan',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
Binary search partition approach works in O(log(min(n,m))).
Option A is wrong because merging is O(n+m).
Option C is wrong because sorting not required.
Option D is wrong because linear scan is slower.'),
('Which data structure is used in A* search algorithm?',
 'Queue', 'Priority Queue', 'Stack', 'Linked List',
 'B', 'medium', 'DSA',
 'Correct Answer: B.
A* uses priority queue based on cost + heuristic.
Option A is wrong because FIFO fails ordering.
Option C is wrong because LIFO unsuitable.
Option D is wrong because inefficient ordering.'),
('Which technique is used to reduce space in DP from 2D to 1D?',
 'State compression', 'Greedy choice', 'Backtracking', 'Divide and conquer',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
State compression reuses previous row values.
Option B is wrong because greedy is not DP.
Option C is wrong because not optimization.
Option D is wrong because unrelated.'),
('Which algorithm is optimal for finding shortest path in unweighted graph?',
 'Dijkstra', 'Bellman Ford', 'Breadth First Search', 'Prim',
 'C', 'medium', 'DSA',
 'Correct Answer: C.
BFS guarantees shortest path in unweighted graphs.
Option A is wrong because heavier than needed.
Option B is wrong because unnecessary relaxations.
Option D is wrong because MST algorithm.'),
('Which problem is solved using Floyd cycle detection?',
 'Cycle in linked list', 'Sorting array', 'Graph traversal', 'Matrix multiplication',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Floyd’s algorithm uses slow and fast pointers.
Option B is wrong because sorting unrelated.
Option C is wrong because graph needs DFS/BFS.
Option D is wrong because math operation.'),
('Which data structure supports efficient undo/rollback?',
 'Persistent Stack', 'Normal Queue', 'Array', 'Heap',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Persistent stack maintains previous versions.
Option B is wrong because queue loses history.
Option C is wrong because overwrite occurs.
Option D is wrong because priority-based.'),
('Which algorithm is used to find maximum subarray sum?',
 'Kadane’s Algorithm', 'Merge Sort', 'Dijkstra', 'Heapify',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Kadane’s algorithm uses DP for max subarray.
Option B is wrong because sorting.
Option C is wrong because shortest path.
Option D is wrong because heap build.'),
('Which tree traversal is used to serialize a BST uniquely?',
 'Preorder', 'Inorder', 'Postorder', 'Level order',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Preorder with null markers uniquely represents BST.
Option B is wrong because sorted output loses structure.
Option C is wrong because reconstruction ambiguous.
Option D is wrong because needs extra markers.')
ON CONFLICT DO NOTHING;

-- DSA Questions 551 to 600
INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, category, explanation)
VALUES
('Which algorithm is used for minimum cut in a graph?',
 'Ford-Fulkerson', 'Prim', 'DFS', 'Heap Sort',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Max-flow min-cut theorem uses Ford-Fulkerson.
Option B is wrong because MST.
Option C is wrong because traversal.
Option D is wrong because sorting.'),
('Which structure is used to maintain sliding window median?',
 'Two Heaps', 'Single Stack', 'Queue', 'Array only',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Two heaps balance lower and upper halves.
Option B is wrong because order lost.
Option C is wrong because no median support.
Option D is wrong because inefficient.'),
('Which algorithm finds kth smallest element efficiently?',
 'Quickselect', 'Bubble Sort', 'Merge Sort', 'DFS',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Quickselect runs in average O(n).
Option B is wrong because O(n²).
Option C is wrong because full sorting.
Option D is wrong because traversal.'),
('Which technique avoids TLE in exponential recursion?',
 'Memoization', 'Greedy', 'Sorting', 'Traversal',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Memoization stores computed results.
Option B is wrong because greedy not always correct.
Option C is wrong because sorting irrelevant.
Option D is wrong because traversal only.'),
('Which data structure is used for range sum query with updates?',
 'Fenwick Tree', 'Stack', 'Queue', 'Linked List',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Fenwick tree supports prefix sums in log n.
Option B is wrong because LIFO.
Option C is wrong because FIFO.
Option D is wrong because linear traversal.'),
('Which algorithm is used for shortest path with negative weights?',
 'Bellman Ford', 'Dijkstra', 'Prim', 'BFS',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Bellman Ford handles negative edges.
Option B is wrong because fails on negative weights.
Option C is wrong because MST.
Option D is wrong because ignores weights.'),
('Which technique is used in LRU Cache eviction?',
 'Least recently used order tracking', 'Random removal', 'FIFO removal', 'LIFO removal',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
LRU evicts least recently accessed element.
Option B is wrong because random not optimal.
Option C is wrong because FIFO differs.
Option D is wrong because LIFO incorrect.'),
('Which algorithm computes longest common subsequence?',
 'Dynamic Programming', 'Greedy', 'Binary Search', 'Heapify',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
LCS uses DP table of size n*m.
Option B is wrong because greedy fails.
Option C is wrong because searching only.
Option D is wrong because heap.'),
('Which data structure helps detect cycle in undirected graph?',
 'Disjoint Set Union', 'Queue', 'Stack', 'Array',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
DSU detects cycles during union.
Option B is wrong because traversal incomplete.
Option C is wrong because no component tracking.
Option D is wrong because static.'),
('Which technique speeds up exponentiation in modular arithmetic?',
 'Binary exponentiation', 'Linear multiplication', 'Sorting', 'Traversal',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Binary exponentiation reduces power calculation.
Option B is wrong because slow.
Option C is wrong because irrelevant.
Option D is wrong because no math.'),
('Which algorithm is used in Huffman coding?',
 'Greedy with min heap', 'Dynamic Programming', 'Divide and conquer', 'Backtracking',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Huffman coding greedily merges lowest frequencies.
Option B is wrong because no DP table.
Option C is wrong because no splitting.
Option D is wrong because not search tree.'),
('Which structure supports fast string prefix queries?',
 'Trie', 'Heap', 'Queue', 'Stack',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Trie supports prefix matching efficiently.
Option B is wrong because priority-based.
Option C is wrong because FIFO.
Option D is wrong because LIFO.'),
('Which algorithm finds shortest augmenting path in max flow?',
 'Edmonds-Karp', 'Prim', 'DFS', 'Heap Sort',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Edmonds-Karp uses BFS for shortest augmenting path.
Option B is wrong because MST.
Option C is wrong because DFS may be inefficient.
Option D is wrong because sorting.'),
('Which technique reduces recursion depth in tree traversal?',
 'Tail recursion elimination', 'Greedy choice', 'Heapify', 'Sorting',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Tail recursion can be optimized to loops.
Option B is wrong because greedy unrelated.
Option C is wrong because heap.
Option D is wrong because sorting.'),
('Which algorithm finds strongly connected components?',
 'Kosaraju', 'Prim', 'Binary Search', 'Heapify',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Kosaraju uses two DFS passes.
Option B is wrong because MST.
Option C is wrong because searching.
Option D is wrong because heap.'),
('Which data structure supports range maximum query?',
 'Segment Tree', 'Queue', 'Stack', 'Array only',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Segment tree answers RMQ in log n.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because slow.'),
('Which technique is used in DP on trees?',
 'Postorder traversal', 'Preorder traversal', 'Level order traversal', 'Binary search',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Tree DP usually uses postorder traversal.
Option B is wrong because children not processed first.
Option C is wrong because order unsuitable.
Option D is wrong because searching.'),
('Which algorithm is used to detect cycle in directed graph?',
 'DFS with recursion stack', 'Union Find', 'Binary Search', 'Heap Sort',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Back edge detection via recursion stack.
Option B is wrong because DSU for undirected graph.
Option C is wrong because searching.
Option D is wrong because sorting.'),
('Which structure supports fast merging of sets?',
 'Disjoint Set Union', 'Queue', 'Stack', 'Array',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
DSU merges sets efficiently.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because static.'),
('Which algorithm is used in scheduling with deadlines?',
 'Greedy with priority queue', 'Dynamic Programming', 'Backtracking', 'DFS',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Jobs are scheduled by profit using heap.
Option B is wrong because greedy optimal.
Option C is wrong because slow.
Option D is wrong because traversal.'),
('Which data structure is used for fast union operations?',
 'Union Find', 'Stack', 'Queue', 'Heap',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Union-Find merges sets efficiently.
Option B is wrong because LIFO.
Option C is wrong because FIFO.
Option D is wrong because priority-based.'),
('Which technique speeds up substring search?',
 'Rolling Hash', 'Linear scan', 'Sorting', 'Heapify',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Rolling hash reduces comparisons.
Option B is wrong because slow.
Option C is wrong because irrelevant.
Option D is wrong because heap.'),
('Which algorithm finds articulation bridges?',
 'Tarjan', 'Prim', 'Binary Search', 'Merge Sort',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Tarjan identifies bridges using low values.
Option B is wrong because MST.
Option C is wrong because searching.
Option D is wrong because sorting.'),
('Which structure supports version control of arrays?',
 'Persistent Array', 'Stack', 'Queue', 'Heap',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Persistent arrays maintain historical versions.
Option B is wrong because limited.
Option C is wrong because FIFO.
Option D is wrong because priority.'),
('Which algorithm is used for longest palindromic substring?',
 'Manacher’s Algorithm', 'DP O(n²)', 'Greedy', 'Heapify',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Manacher’s algorithm runs in O(n).
Option B is wrong because slower.
Option C is wrong because incorrect.
Option D is wrong because heap.'),
('Which algorithm finds minimum vertex cover in bipartite graph?',
 'Konig’s theorem', 'Dijkstra', 'Prim', 'DFS',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Minimum vertex cover equals maximum matching.
Option B is wrong because shortest path.
Option C is wrong because MST.
Option D is wrong because traversal.'),
('Which data structure supports fast k-th order statistics?',
 'Balanced BST with size', 'Queue', 'Stack', 'Array only',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Augmented BST maintains subtree sizes.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because linear.'),
('Which technique reduces DP transitions in convex problems?',
 'Convex Hull Trick', 'Greedy', 'Heapify', 'Sorting',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
CHT optimizes DP with linear functions.
Option B is wrong because greedy insufficient.
Option C is wrong because heap.
Option D is wrong because sorting.'),
('Which algorithm finds shortest path in DAG?',
 'Topological sorting', 'Prim', 'Dijkstra', 'Heap Sort',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Relax edges in topological order.
Option B is wrong because MST.
Option C is wrong because overhead.
Option D is wrong because sorting.'),
('Which structure is used for efficient backtracking undo?',
 'Persistent Stack', 'Queue', 'Array', 'Heap',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Persistent stack allows rollback.
Option B is wrong because FIFO.
Option C is wrong because overwrite.
Option D is wrong because priority.'),
('Which algorithm is used in minimum cost maximum flow?',
 'Successive Shortest Path', 'Prim', 'DFS', 'Heap Sort',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Uses shortest path repeatedly.
Option B is wrong because MST.
Option C is wrong because traversal.
Option D is wrong because sorting.'),
('Which technique is used in heavy-light decomposition?',
 'Tree path decomposition', 'Greedy', 'Heapify', 'Binary Search',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
HLD decomposes tree into heavy paths.
Option B is wrong because greedy.
Option C is wrong because heap.
Option D is wrong because searching.'),
('Which algorithm finds minimum number of swaps to sort array?',
 'Cycle decomposition', 'Bubble Sort', 'Insertion Sort', 'DFS',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Each cycle needs length-1 swaps.
Option B is wrong because slow.
Option C is wrong because inefficient.
Option D is wrong because traversal.'),
('Which data structure supports fast prefix XOR queries?',
 'Fenwick Tree', 'Stack', 'Queue', 'Heap',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Fenwick tree supports prefix XOR.
Option B is wrong because LIFO.
Option C is wrong because FIFO.
Option D is wrong because priority.'),
('Which algorithm is used for pattern matching in linear time?',
 'Z Algorithm', 'Naive search', 'Bubble Sort', 'Heapify',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Z algorithm preprocesses pattern efficiently.
Option B is wrong because O(n*m).
Option C is wrong because sorting.
Option D is wrong because heap.'),
('Which technique optimizes recursive divide problems?',
 'Memoization', 'Greedy', 'Traversal', 'Sorting',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Memoization avoids recomputation.
Option B is wrong because greedy insufficient.
Option C is wrong because traversal only.
Option D is wrong because sorting.'),
('Which algorithm is used in detecting odd-length cycle?',
 'Bipartite check using BFS', 'Prim', 'Heap Sort', 'Binary Search',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Non-bipartite graph has odd cycle.
Option B is wrong because MST.
Option C is wrong because sorting.
Option D is wrong because searching.'),
('Which structure is used to represent sparse graphs efficiently?',
 'Adjacency List', 'Adjacency Matrix', 'Array', 'Heap',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Adjacency list uses less memory.
Option B is wrong because wastes space.
Option C is wrong because insufficient.
Option D is wrong because priority.'),
('Which algorithm finds maximum independent set in bipartite graph?',
 'Complement of minimum vertex cover', 'DFS', 'Prim', 'Heap Sort',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
MIS is complement of min vertex cover.
Option B is wrong because traversal.
Option C is wrong because MST.
Option D is wrong because sorting.'),
('Which data structure supports fast rollback and persistence?',
 'Persistent Segment Tree', 'Queue', 'Stack', 'Array',
 'A', 'medium', 'DSA',
 'Correct Answer: A.
Persistent segment tree stores versions efficiently.
Option B is wrong because FIFO.
Option C is wrong because limited.
Option D is wrong because overwrite.'),
('Which data structure is most suitable for dynamic connectivity with offline queries?',
 'Persistent Segment Tree', 'Disjoint Set Union with Rollback', 'Binary Indexed Tree', 'AVL Tree',
 'B', 'hard', 'DSA',
 'Correct Answer: B.
DSU with rollback handles offline dynamic connectivity efficiently.
Option A is wrong because segment tree is for range queries.
Option C is wrong because BIT handles prefix sums.
Option D is wrong because AVL maintains balance but not connectivity.'),
('What is the time complexity of building a suffix array using the doubling algorithm?',
 'O(n log n)', 'O(n)', 'O(n²)', 'O(log n)',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Doubling algorithm sorts suffixes in O(n log n).
Option B is wrong because linear requires advanced methods.
Option C is wrong because quadratic is naive.
Option D is wrong because too small.'),
('Which technique is used in centroid decomposition?',
 'Divide tree into balanced subtrees', 'Greedy edge selection', 'Binary search', 'Heapify',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Centroid decomposition splits tree around centroid nodes.
Option B is wrong because not MST.
Option C is wrong because not search problem.
Option D is wrong because heap unrelated.'),
('Which algorithm solves minimum cost flow problem efficiently?',
 'Successive Shortest Augmenting Path', 'Prim', 'Merge Sort', 'DFS',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Minimum cost flow uses repeated shortest path augmentation.
Option B is wrong because MST.
Option C is wrong because sorting.
Option D is wrong because traversal only.'),
('Which data structure is used in link-cut trees?',
 'Splay Tree', 'Heap', 'Queue', 'Trie',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Link-cut trees use splay trees to maintain dynamic forests.
Option B is wrong because heap priority-based.
Option C is wrong because FIFO.
Option D is wrong because prefix tree.'),
('Which algorithm finds maximum matching in general graph?',
 'Blossom Algorithm', 'Hopcroft-Karp', 'Prim', 'Dijkstra',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Blossom algorithm handles odd cycles in general graphs.
Option B is wrong because for bipartite graphs only.
Option C is wrong because MST.
Option D is wrong because shortest path.'),
('Which technique optimizes DP when quadrangle inequality holds?',
 'Knuth Optimization', 'Greedy', 'Backtracking', 'Binary Search',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Knuth optimization reduces DP complexity.
Option B is wrong because greedy insufficient.
Option C is wrong because exponential.
Option D is wrong because unrelated.'),
('Which algorithm is used for finding dominator tree in directed graph?',
 'Lengauer-Tarjan', 'Kosaraju', 'Prim', 'Heap Sort',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Lengauer-Tarjan computes dominators efficiently.
Option B is wrong because finds SCC.
Option C is wrong because MST.
Option D is wrong because sorting.'),
('Which structure supports 2D range queries efficiently?',
 '2D Segment Tree', 'Stack', 'Queue', 'Array only',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
2D segment tree answers rectangular queries.
Option B is wrong because LIFO.
Option C is wrong because FIFO.
Option D is wrong because inefficient.'),
('Which technique is used in offline query processing?',
 'Mo’s Algorithm', 'Greedy', 'Heapify', 'DFS',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Mo’s algorithm reorders queries to minimize updates.
Option B is wrong because greedy not query-based.
Option C is wrong because heap building.
Option D is wrong because traversal only.')
ON CONFLICT DO NOTHING;

-- DSA Questions 601 to 650
INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, category, explanation)
VALUES
('Which algorithm finds strongly connected components in linear time?',
 'Tarjan', 'Prim', 'Binary Search', 'Merge Sort',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Tarjan finds SCC in O(V+E).
Option B is wrong because MST.
Option C is wrong because searching.
Option D is wrong because sorting.'),
('Which data structure is used for persistent range queries?',
 'Persistent Segment Tree', 'Queue', 'Stack', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Persistent segment tree stores versioned nodes.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because priority-based.'),
('Which algorithm solves assignment problem optimally?',
 'Hungarian Algorithm', 'Prim', 'Dijkstra', 'Heap Sort',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Hungarian algorithm solves bipartite matching cost problem.
Option B is wrong because MST.
Option C is wrong because shortest path.
Option D is wrong because sorting.'),
('Which technique is used in polynomial multiplication efficiently?',
 'FFT', 'Greedy', 'Backtracking', 'Heapify',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Fast Fourier Transform multiplies polynomials in O(n log n).
Option B is wrong because greedy not valid.
Option C is wrong because exponential.
Option D is wrong because heap.'),
('Which data structure supports dynamic tree connectivity queries?',
 'Link-Cut Tree', 'Stack', 'Queue', 'Array',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Link-cut trees maintain forest dynamically.
Option B is wrong because LIFO.
Option C is wrong because FIFO.
Option D is wrong because static.'),
('Which algorithm finds minimum spanning arborescence?',
 'Edmonds Algorithm', 'Prim', 'Kruskal', 'BFS',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Edmonds algorithm finds directed MST.
Option B is wrong because undirected MST.
Option C is wrong because undirected.
Option D is wrong because traversal.'),
('Which technique is used for solving k-th ancestor queries?',
 'Binary Lifting', 'Greedy', 'Heapify', 'Sorting',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Binary lifting precomputes 2^k ancestors.
Option B is wrong because greedy unrelated.
Option C is wrong because heap.
Option D is wrong because sorting.'),
('Which algorithm is used to compute strongly connected components efficiently?',
 'Kosaraju', 'Prim', 'Merge Sort', 'Binary Search',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Kosaraju performs two DFS passes.
Option B is wrong because MST.
Option C is wrong because sorting.
Option D is wrong because searching.'),
('Which technique is used to optimize divide and conquer DP?',
 'Divide and Conquer Optimization', 'Greedy', 'Heapify', 'DFS',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
This reduces DP transition complexity.
Option B is wrong because greedy not always optimal.
Option C is wrong because heap.
Option D is wrong because traversal.'),
('Which algorithm solves maximum flow in O(V^3)?',
 'Dinic Algorithm', 'Prim', 'Binary Search', 'Heap Sort',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Dinic improves flow using blocking flows.
Option B is wrong because MST.
Option C is wrong because searching.
Option D is wrong because sorting.'),
('Which structure supports substring queries in linear time?',
 'Suffix Tree', 'Queue', 'Stack', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Suffix tree allows O(m) substring search.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because priority.'),
('Which technique is used in heavy-light decomposition?',
 'Tree path partitioning', 'Greedy', 'Sorting', 'Heapify',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
HLD splits tree into heavy paths.
Option B is wrong because greedy insufficient.
Option C is wrong because sorting.
Option D is wrong because heap.'),
('Which algorithm finds minimum cut in undirected graph?',
 'Stoer-Wagner', 'Prim', 'Dijkstra', 'DFS',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Stoer-Wagner computes global min cut.
Option B is wrong because MST.
Option C is wrong because shortest path.
Option D is wrong because traversal.'),
('Which technique is used in convex hull trick?',
 'Maintain candidate lines in hull', 'Greedy', 'Heapify', 'Binary Search only',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Convex hull trick optimizes linear DP.
Option B is wrong because greedy insufficient.
Option C is wrong because heap.
Option D is wrong because incomplete.'),
('Which algorithm finds lexicographically minimal rotation?',
 'Booth Algorithm', 'Merge Sort', 'Prim', 'DFS',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Booth algorithm runs in linear time.
Option B is wrong because sorting.
Option C is wrong because MST.
Option D is wrong because traversal.'),
('Which data structure supports range XOR queries?',
 'Segment Tree', 'Queue', 'Stack', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Segment tree supports XOR range queries.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because priority.'),
('Which algorithm is used for maximum clique detection?',
 'Bron–Kerbosch', 'Prim', 'Binary Search', 'Heap Sort',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Bron–Kerbosch finds maximal cliques.
Option B is wrong because MST.
Option C is wrong because searching.
Option D is wrong because sorting.'),
('Which technique is used for solving 2-SAT?',
 'SCC on implication graph', 'Greedy', 'Heapify', 'DFS only',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
2-SAT reduces to SCC problem.
Option B is wrong because greedy fails.
Option C is wrong because heap.
Option D is wrong because incomplete.'),
('Which algorithm finds minimum spanning tree in dense graph efficiently?',
 'Prim using adjacency matrix', 'Kruskal', 'Dijkstra', 'BFS',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Prim with matrix works well for dense graphs.
Option B is wrong because sorting overhead.
Option C is wrong because shortest path.
Option D is wrong because traversal.'),
('Which technique reduces complexity in range DP?',
 'Knuth Optimization', 'Greedy', 'Heapify', 'Sorting',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Knuth reduces DP transitions.
Option B is wrong because greedy insufficient.
Option C is wrong because heap.
Option D is wrong because sorting.'),
('Which data structure supports dynamic median queries?',
 'Two Heaps', 'Stack', 'Queue', 'Array only',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Two heaps maintain balanced halves.
Option B is wrong because LIFO.
Option C is wrong because FIFO.
Option D is wrong because inefficient.'),
('Which algorithm computes transitive closure?',
 'Floyd Warshall', 'Prim', 'Binary Search', 'Heap Sort',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Floyd Warshall computes reachability.
Option B is wrong because MST.
Option C is wrong because searching.
Option D is wrong because sorting.'),
('Which structure is used in suffix automaton?',
 'State graph with transitions', 'Heap', 'Stack', 'Queue',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Suffix automaton is DFA-based structure.
Option B is wrong because heap.
Option C is wrong because LIFO.
Option D is wrong because FIFO.'),
('Which algorithm solves Chinese Postman Problem?',
 'Matching odd-degree vertices', 'Prim', 'Dijkstra', 'Heap Sort',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Add minimum weight matching for odd-degree vertices.
Option B is wrong because MST.
Option C is wrong because shortest path only.
Option D is wrong because sorting.'),
('Which technique is used for persistent DSU?',
 'Rollback stack', 'Greedy', 'Sorting', 'Heapify',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Rollback stack stores parent changes.
Option B is wrong because greedy not versioned.
Option C is wrong because sorting.
Option D is wrong because heap.'),
('Which algorithm finds k shortest paths?',
 'Yen Algorithm', 'Prim', 'Binary Search', 'Merge Sort',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Yen finds k loopless shortest paths.
Option B is wrong because MST.
Option C is wrong because searching.
Option D is wrong because sorting.'),
('Which structure supports efficient order statistics?',
 'Augmented Red-Black Tree', 'Queue', 'Stack', 'Heap only',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Augmented RB tree stores subtree sizes.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because incomplete.'),
('Which algorithm finds maximum flow using blocking flow?',
 'Dinic', 'Prim', 'Dijkstra', 'Heap Sort',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Dinic builds level graph and blocking flows.
Option B is wrong because MST.
Option C is wrong because shortest path.
Option D is wrong because sorting.'),
('Which technique is used in Mo’s algorithm?',
 'Square root decomposition', 'Greedy', 'Heapify', 'DFS',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Mo’s algorithm divides queries into blocks.
Option B is wrong because greedy.
Option C is wrong because heap.
Option D is wrong because traversal.'),
('Which algorithm computes minimum spanning tree for directed graph?',
 'Edmonds Algorithm', 'Prim', 'Kruskal', 'BFS',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Edmonds finds directed MST.
Option B is wrong because undirected only.
Option C is wrong because undirected.
Option D is wrong because traversal.'),
('Which technique is used in binary lifting LCA?',
 'Precompute ancestors at powers of two', 'Greedy', 'Heapify', 'Sorting',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Binary lifting stores 2^k ancestors.
Option B is wrong because greedy.
Option C is wrong because heap.
Option D is wrong because sorting.'),
('Which algorithm finds minimum cut in directed graph?',
 'Max Flow Min Cut theorem', 'Prim', 'Binary Search', 'Heap Sort',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Min cut equals max flow.
Option B is wrong because MST.
Option C is wrong because searching.
Option D is wrong because sorting.'),
('Which data structure supports efficient 3D range queries?',
 '3D Segment Tree', 'Stack', 'Queue', 'Array only',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
3D segment tree handles volumetric queries.
Option B is wrong because LIFO.
Option C is wrong because FIFO.
Option D is wrong because inefficient.'),
('Which algorithm solves maximum bipartite matching optimally?',
 'Hopcroft-Karp', 'Prim', 'Dijkstra', 'Heap Sort',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Hopcroft-Karp runs in O(E√V).
Option B is wrong because MST.
Option C is wrong because shortest path.
Option D is wrong because sorting.'),
('Which technique is used for polynomial convolution?',
 'FFT', 'Greedy', 'DFS', 'Heapify',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
FFT performs convolution in O(n log n).
Option B is wrong because greedy not valid.
Option C is wrong because traversal.
Option D is wrong because heap.'),
('Which structure supports dynamic graph connectivity?',
 'Link-Cut Tree', 'Queue', 'Stack', 'Array',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Link-cut tree maintains dynamic forest.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because static.'),
('Which algorithm is used for maximum clique?',
 'Bron–Kerbosch', 'Prim', 'Binary Search', 'Heap Sort',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Bron–Kerbosch enumerates maximal cliques.
Option B is wrong because MST.
Option C is wrong because searching.
Option D is wrong because sorting.'),
('Which technique optimizes DP with monotonic queue?',
 'Monotonic Queue Optimization', 'Greedy', 'Heapify', 'Sorting',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Monotonic queue reduces DP transition.
Option B is wrong because greedy.
Option C is wrong because heap.
Option D is wrong because sorting.'),
('Which algorithm computes strongly connected components in one DFS pass?',
 'Tarjan', 'Prim', 'Dijkstra', 'Heap Sort',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Tarjan uses low-link values.
Option B is wrong because MST.
Option C is wrong because shortest path.
Option D is wrong because sorting.'),
('Which data structure supports persistent range minimum query?',
 'Persistent Segment Tree', 'Stack', 'Queue', 'Array only',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Persistent segment tree stores versions for RMQ.
Option B is wrong because LIFO.
Option C is wrong because FIFO.
Option D is wrong because static.'),
('Which technique supports online range minimum queries with point updates and persistence?',
 'Binary Indexed Tree', 'Persistent Segment Tree', 'Splay Tree', 'Skip List',
 'B', 'hard', 'DSA',
 'Correct Answer: B.
Persistent segment trees keep versioned nodes enabling RMQ with updates.
Option A is wrong because BIT lacks persistence.
Option C is wrong because splay trees do not natively provide persistence.
Option D is wrong because skip lists are probabilistic and not persistent.'),
('Which algorithm computes maximum flow with best practical performance on large graphs?',
 'Edmonds-Karp', 'Dinic with scaling', 'Ford-Fulkerson DFS', 'Push-Relabel',
 'D', 'hard', 'DSA',
 'Correct Answer: D.
Push-Relabel performs well in practice with local operations.
Option A is wrong due to higher complexity.
Option B is wrong as scaling helps but still slower in practice.
Option C is wrong due to potential exponential behavior.'),
('Which data structure enables dynamic tree path queries and updates?',
 'Heavy-Light Decomposition', 'Fenwick Tree', 'AVL Tree', 'Trie',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
HLD decomposes tree paths enabling segment tree operations.
Option B is wrong because BIT is for arrays.
Option C is wrong because AVL lacks path queries.
Option D is wrong because trie is for strings.'),
('Which algorithm finds minimum cut in directed graphs?',
 'Stoer-Wagner', 'Max-Flow Min-Cut', 'Prim', 'Kruskal',
 'B', 'hard', 'DSA',
 'Correct Answer: B.
Min cut in directed graphs is derived from max flow.
Option A is wrong because it is for undirected graphs.
Option C is wrong because MST.
Option D is wrong because MST.'),
('Which optimization applies when DP decision boundaries are monotonic?',
 'Divide and Conquer Optimization', 'Knuth Optimization', 'Greedy', 'Memoization',
 'B', 'hard', 'DSA',
 'Correct Answer: B.
Knuth optimization applies with quadrangle inequality and monotonicity.
Option A is wrong because it requires different conditions.
Option C is wrong because greedy is insufficient.
Option D is wrong because it does not reduce transitions.'),
('Which algorithm constructs suffix array in linear time?',
 'Doubling Method', 'DC3 / Skew Algorithm', 'Radix Sort', 'Booth Algorithm',
 'B', 'hard', 'DSA',
 'Correct Answer: B.
DC3 builds suffix arrays in O(n).
Option A is wrong because it is O(n log n).
Option C is wrong because it is a subroutine.
Option D is wrong because it finds minimal rotation.'),
('Which technique supports answering k-th smallest on dynamic set?',
 'Order Statistic Tree', 'Binary Heap', 'Queue', 'Hash Set',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Order statistic trees maintain subtree sizes.
Option B is wrong because heap lacks order statistics.
Option C is wrong because FIFO.
Option D is wrong because unordered.'),
('Which algorithm solves maximum matching in general graphs?',
 'Hopcroft-Karp', 'Blossom Algorithm', 'Ford-Fulkerson', 'Dinic',
 'B', 'hard', 'DSA',
 'Correct Answer: B.
Blossom handles odd cycles in general graphs.
Option A is wrong because it is for bipartite graphs.
Option C is wrong because it targets flow.
Option D is wrong because it is flow-based.'),
('Which data structure supports amortized O(1) concatenation?',
 'Rope', 'Array', 'Deque', 'Binary Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Ropes allow efficient string concatenation.
Option B is wrong because arrays require copying.
Option C is wrong because deques are not for strings.
Option D is wrong because heaps are priority-based.'),
('Which algorithm finds shortest paths with negative edges but no cycles?',
 'Bellman-Ford', 'Dijkstra', 'Prim', 'BFS',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Bellman-Ford handles negative edges safely.
Option B is wrong because it fails with negatives.
Option C is wrong because MST.
Option D is wrong because unweighted only.')
ON CONFLICT DO NOTHING;

-- DSA Questions 651 to 700
INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, category, explanation)
VALUES
('Which technique answers offline queries with small modifications efficiently?',
 'Mo’s Algorithm', 'Binary Search', 'Greedy', 'Heapify',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Mo’s algorithm reorders queries to minimize changes.
Option B is wrong because searching.
Option C is wrong because greedy.
Option D is wrong because heap.'),
('Which algorithm computes dominator trees in flow graphs?',
 'Lengauer-Tarjan', 'Kosaraju', 'Tarjan', 'Prim',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Lengauer-Tarjan is specialized for dominators.
Option B is wrong because SCC.
Option C is wrong because SCC.
Option D is wrong because MST.'),
('Which structure supports persistent union-find operations?',
 'Rollback DSU', 'Fenwick Tree', 'AVL Tree', 'Queue',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Rollback DSU records changes for undo.
Option B is wrong because prefix sums.
Option C is wrong because tree balancing.
Option D is wrong because FIFO.'),
('Which algorithm computes global minimum cut in undirected graphs?',
 'Stoer-Wagner', 'Karger', 'Prim', 'Dijkstra',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Stoer-Wagner is deterministic polynomial-time.
Option B is wrong because randomized with probability.
Option C is wrong because MST.
Option D is wrong because shortest path.'),
('Which technique accelerates DP with linear cost functions?',
 'Convex Hull Trick', 'Greedy', 'Heapify', 'Sorting',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
CHT maintains candidate lines for fast queries.
Option B is wrong because greedy fails.
Option C is wrong because heap.
Option D is wrong because sorting.'),
('Which algorithm solves assignment problem optimally?',
 'Hungarian Algorithm', 'Greedy Matching', 'DFS', 'Heap Sort',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Hungarian algorithm finds minimum cost perfect matching.
Option B is wrong because greedy fails.
Option C is wrong because traversal.
Option D is wrong because sorting.'),
('Which structure supports fast predecessor queries?',
 'Van Emde Boas Tree', 'Binary Heap', 'Queue', 'Linked List',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
vEB tree supports predecessor in O(log log U).
Option B is wrong because heap lacks predecessor.
Option C is wrong because FIFO.
Option D is wrong because linear.'),
('Which algorithm finds Euler tour in graphs efficiently?',
 'Hierholzer', 'DFS', 'Prim', 'Kruskal',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Hierholzer constructs Eulerian circuit/path.
Option B is wrong because traversal alone insufficient.
Option C is wrong because MST.
Option D is wrong because MST.'),
('Which data structure supports range queries with lazy propagation?',
 'Segment Tree', 'Stack', 'Queue', 'Array',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Lazy propagation optimizes range updates.
Option B is wrong because LIFO.
Option C is wrong because FIFO.
Option D is wrong because inefficient.'),
('Which algorithm finds k shortest loopless paths?',
 'Yen Algorithm', 'Prim', 'Dijkstra', 'BFS',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Yen finds k loopless shortest paths.
Option B is wrong because MST.
Option C is wrong because single shortest path.
Option D is wrong because unweighted.'),
('Which technique supports dynamic connectivity offline?',
 'Divide and Conquer with DSU', 'Greedy', 'Heapify', 'Binary Search',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Offline dynamic connectivity uses divide-and-conquer with DSU rollback.
Option B is wrong because greedy.
Option C is wrong because heap.
Option D is wrong because searching.'),
('Which algorithm computes LCA in O(1) per query after preprocessing?',
 'Euler Tour + RMQ', 'Binary Lifting', 'DFS', 'BFS',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Euler tour with RMQ yields O(1) queries.
Option B is wrong because O(log n).
Option C is wrong because traversal.
Option D is wrong because traversal.'),
('Which structure enables efficient string dictionary with wildcard queries?',
 'Trie with Backtracking', 'Hash Table', 'Queue', 'Stack',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Trie supports branching on wildcards.
Option B is wrong because hashing lacks wildcard support.
Option C is wrong because FIFO.
Option D is wrong because LIFO.'),
('Which algorithm detects negative cycles in graphs?',
 'Bellman-Ford', 'Dijkstra', 'Prim', 'BFS',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Bellman-Ford checks relaxations after V-1 steps.
Option B is wrong because it fails with negatives.
Option C is wrong because MST.
Option D is wrong because unweighted.'),
('Which technique supports fast exponentiation of matrices?',
 'Exponentiation by Squaring', 'Greedy', 'Heapify', 'Sorting',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Repeated squaring reduces complexity.
Option B is wrong because greedy.
Option C is wrong because heap.
Option D is wrong because sorting.'),
('Which algorithm computes maximum independent set in bipartite graphs?',
 'Complement of Minimum Vertex Cover', 'DFS', 'Prim', 'Heap Sort',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
In bipartite graphs, MIS is complement of min vertex cover.
Option B is wrong because traversal.
Option C is wrong because MST.
Option D is wrong because sorting.'),
('Which structure supports fast concatenation and splitting of sequences?',
 'Treap', 'Array', 'Queue', 'Binary Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Implicit treaps support split and merge in log n.
Option B is wrong because copying needed.
Option C is wrong because FIFO.
Option D is wrong because priority-based.'),
('Which algorithm solves minimum spanning arborescence?',
 'Edmonds Algorithm', 'Prim', 'Kruskal', 'DFS',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Edmonds computes directed MST.
Option B is wrong because undirected.
Option C is wrong because undirected.
Option D is wrong because traversal.'),
('Which technique answers range mode queries approximately?',
 'Sqrt Decomposition', 'Greedy', 'Heapify', 'Binary Search',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Sqrt decomposition balances preprocessing and queries.
Option B is wrong because greedy.
Option C is wrong because heap.
Option D is wrong because searching.'),
('Which algorithm builds minimum cost flow optimally?',
 'Successive Shortest Path', 'Prim', 'DFS', 'Heap Sort',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Repeated shortest augmenting paths minimize cost.
Option B is wrong because MST.
Option C is wrong because traversal.
Option D is wrong because sorting.'),
('Which structure supports efficient undo in backtracking?',
 'Persistent Stack', 'Queue', 'Array', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Persistent stacks maintain previous versions.
Option B is wrong because FIFO.
Option C is wrong because overwrite.
Option D is wrong because priority.'),
('Which algorithm computes strongly connected components in one DFS?',
 'Tarjan', 'Kosaraju', 'Prim', 'Dijkstra',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Tarjan uses low-link values in one pass.
Option B is wrong because it needs two passes.
Option C is wrong because MST.
Option D is wrong because shortest path.'),
('Which technique optimizes DP over intervals?',
 'Knuth Optimization', 'Greedy', 'Heapify', 'Sorting',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Knuth reduces transitions for interval DP.
Option B is wrong because greedy.
Option C is wrong because heap.
Option D is wrong because sorting.'),
('Which structure supports fast substring queries?',
 'Suffix Automaton', 'Queue', 'Stack', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Suffix automaton answers substring existence efficiently.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because priority.'),
('Which algorithm finds closest pair of points in plane?',
 'Divide and Conquer', 'Greedy', 'DFS', 'Heap Sort',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Divide-and-conquer solves in O(n log n).
Option B is wrong because greedy fails.
Option C is wrong because traversal.
Option D is wrong because sorting.'),
('Which data structure supports fast prefix XOR queries?',
 'Fenwick Tree', 'Queue', 'Stack', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Fenwick tree supports XOR prefix operations.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because priority.'),
('Which algorithm enumerates all maximal cliques?',
 'Bron–Kerbosch', 'Prim', 'Binary Search', 'Merge Sort',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Bron–Kerbosch is standard for cliques.
Option B is wrong because MST.
Option C is wrong because searching.
Option D is wrong because sorting.'),
('Which technique supports answering k-th ancestor queries?',
 'Binary Lifting', 'Greedy', 'Heapify', 'Sorting',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Binary lifting precomputes powers of two ancestors.
Option B is wrong because greedy.
Option C is wrong because heap.
Option D is wrong because sorting.'),
('Which algorithm solves Chinese Postman Problem?',
 'Minimum Matching on Odd Vertices', 'Prim', 'Dijkstra', 'Heap Sort',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Pair odd-degree vertices minimally.
Option B is wrong because MST.
Option C is wrong because shortest path.
Option D is wrong because sorting.'),
('Which structure supports fast predecessor/successor queries?',
 'Balanced BST', 'Queue', 'Stack', 'Array',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Balanced BST supports ordered operations.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because linear.'),
('Which algorithm computes all-pairs shortest paths?',
 'Floyd-Warshall', 'Prim', 'Dijkstra', 'BFS',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Floyd-Warshall handles all pairs.
Option B is wrong because MST.
Option C is wrong because single source.
Option D is wrong because unweighted.'),
('Which technique supports dynamic range counting?',
 'Wavelet Tree', 'Heap', 'Queue', 'Stack',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Wavelet trees answer range frequency queries.
Option B is wrong because priority-based.
Option C is wrong because FIFO.
Option D is wrong because LIFO.'),
('Which algorithm detects articulation points?',
 'Tarjan DFS', 'BFS', 'Prim', 'Heap Sort',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Tarjan DFS uses discovery and low times.
Option B is wrong because BFS insufficient.
Option C is wrong because MST.
Option D is wrong because sorting.'),
('Which structure supports fast concatenation and persistence?',
 'Persistent Treap', 'Array', 'Queue', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Persistent treaps support merge/split with versions.
Option B is wrong because copying.
Option C is wrong because FIFO.
Option D is wrong because priority.'),
('Which algorithm solves maximum flow with capacity scaling?',
 'Dinic with Scaling', 'Prim', 'DFS', 'Heap Sort',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Scaling improves Dinic performance.
Option B is wrong because MST.
Option C is wrong because traversal.
Option D is wrong because sorting.'),
('Which technique supports efficient RMQ after preprocessing?',
 'Sparse Table', 'Greedy', 'Heapify', 'Sorting',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Sparse table answers RMQ in O(1).
Option B is wrong because greedy.
Option C is wrong because heap.
Option D is wrong because sorting.'),
('Which algorithm finds minimum feedback edge set in DAG?',
 'Remove back edges via DFS', 'Prim', 'Dijkstra', 'Heap Sort',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Back edges identify cycles to remove.
Option B is wrong because MST.
Option C is wrong because shortest path.
Option D is wrong because sorting.'),
('Which structure supports fast online order statistics?',
 'Fenwick Tree with Frequency', 'Queue', 'Stack', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Fenwick tree maintains cumulative frequencies.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because partial.'),
('Which algorithm constructs minimal DFA from automaton?',
 'Hopcroft Minimization', 'KMP', 'Prim', 'DFS',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Hopcroft minimizes DFA states efficiently.
Option B is wrong because pattern matching.
Option C is wrong because MST.
Option D is wrong because traversal.'),
('Which data structure supports efficient persistent RMQ?',
 'Persistent Segment Tree', 'Queue', 'Stack', 'Array',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Persistent segment tree stores versioned RMQ states.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because static.'),
('Which data structure is optimal for fully dynamic connectivity queries?',
 'Segment Tree', 'Link-Cut Tree', 'Fenwick Tree', 'Trie',
 'B', 'hard', 'DSA',
 'Correct Answer: B.
Link-Cut Trees support dynamic tree connectivity and path queries.
Option A is wrong because segment trees are array-based.
Option C is wrong because Fenwick handles prefix sums only.
Option D is wrong because trie is string-based.'),
('Which algorithm finds minimum cost maximum flow efficiently?',
 'Successive Shortest Path with Potentials', 'Prim', 'Binary Search', 'DFS',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Using potentials avoids negative cycles and ensures efficiency.
Option B is wrong because Prim finds MST.
Option C is wrong because searching alone insufficient.
Option D is wrong because DFS does not optimize cost.'),
('Which technique is used to optimize DP with convex quadrangle inequality?',
 'Knuth Optimization', 'Greedy', 'Heapify', 'Backtracking',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Knuth optimization reduces transition complexity.
Option B is wrong because greedy fails for DP.
Option C is wrong because heap unrelated.
Option D is wrong because brute-force.'),
('Which structure supports implicit sequence with split and merge in O(log n)?',
 'Implicit Treap', 'Queue', 'Stack', 'Binary Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Implicit treaps maintain order with priorities.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because heap does not support splitting.'),
('Which algorithm finds bridges in a graph?',
 'Tarjan DFS', 'BFS', 'Prim', 'Dijkstra',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Low-link values detect bridges.
Option B is wrong because BFS lacks low-link.
Option C is wrong because MST.
Option D is wrong because shortest path.'),
('Which data structure allows O(log log n) operations for integer keys?',
 'Van Emde Boas Tree', 'AVL Tree', 'Queue', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
vEB tree provides fast operations on bounded universe.
Option B is wrong because AVL is O(log n).
Option C is wrong because FIFO.
Option D is wrong because heap lacks predecessor queries.'),
('Which algorithm computes strongly connected components using stack?',
 'Tarjan', 'Prim', 'Kruskal', 'Bellman-Ford',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Tarjan uses a stack and low-link values.
Option B is wrong because MST.
Option C is wrong because MST.
Option D is wrong because shortest path.'),
('Which technique supports offline range distinct queries efficiently?',
 'Mo’s Algorithm', 'Binary Search', 'Greedy', 'Heapify',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Mo’s algorithm reduces movement cost.
Option B is wrong because searching alone insufficient.
Option C is wrong because greedy fails.
Option D is wrong because heap unrelated.'),
('Which algorithm finds maximum matching in general graph?',
 'Blossom Algorithm', 'Hopcroft-Karp', 'DFS', 'Prim',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Blossom handles odd cycles.
Option B is wrong because bipartite only.
Option C is wrong because traversal.
Option D is wrong because MST.'),
('Which structure is used in suffix automaton construction?',
 'Directed Acyclic Graph', 'Queue', 'Stack', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Suffix automaton is a compressed DAG of substrings.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because heap.')
ON CONFLICT DO NOTHING;

-- DSA Questions 701 to 750
INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, category, explanation)
VALUES
('Which algorithm computes transitive closure of graph?',
 'Floyd-Warshall', 'Prim', 'Dijkstra', 'Heap Sort',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Floyd-Warshall can compute reachability.
Option B is wrong because MST.
Option C is wrong because single source.
Option D is wrong because sorting.'),
('Which structure supports 2D range sum queries efficiently?',
 '2D Fenwick Tree', 'Stack', 'Queue', 'Binary Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
2D BIT supports updates and queries.
Option B is wrong because LIFO.
Option C is wrong because FIFO.
Option D is wrong because priority.'),
('Which technique reduces tree queries to array queries?',
 'Euler Tour Flattening', 'Greedy', 'Heapify', 'Backtracking',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Flattening converts subtree queries to range queries.
Option B is wrong because greedy.
Option C is wrong because heap.
Option D is wrong because brute-force.'),
('Which algorithm finds lexicographically minimal string rotation?',
 'Booth Algorithm', 'KMP', 'Prim', 'DFS',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Booth finds minimal rotation in linear time.
Option B is wrong because pattern matching.
Option C is wrong because MST.
Option D is wrong because traversal.'),
('Which data structure supports dynamic median maintenance?',
 'Two Heaps', 'Queue', 'Stack', 'Trie',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Two heaps maintain lower and upper halves.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because prefix tree.'),
('Which technique accelerates DP with linear slopes?',
 'Convex Hull Trick', 'Greedy', 'Binary Search', 'Heapify',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
CHT optimizes linear cost transitions.
Option B is wrong because greedy.
Option C is wrong because searching.
Option D is wrong because heap.'),
('Which structure supports persistent union-find operations?',
 'Rollback DSU', 'AVL Tree', 'Queue', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Rollback DSU reverts changes efficiently.
Option B is wrong because balancing.
Option C is wrong because FIFO.
Option D is wrong because priority.'),
('Which algorithm finds k-th smallest pair distance?',
 'Binary Search on Answer', 'Prim', 'Dijkstra', 'Heap Sort',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Binary search combined with counting pairs.
Option B is wrong because MST.
Option C is wrong because shortest path.
Option D is wrong because sorting only.'),
('Which structure supports wavelet-based frequency queries?',
 'Wavelet Tree', 'Stack', 'Queue', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Wavelet tree answers range k-th queries.
Option B is wrong because LIFO.
Option C is wrong because FIFO.
Option D is wrong because priority.'),
('Which algorithm solves directed MST problem?',
 'Edmonds Algorithm', 'Prim', 'Kruskal', 'DFS',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Edmonds computes minimum arborescence.
Option B is wrong because undirected.
Option C is wrong because undirected.
Option D is wrong because traversal.'),
('Which technique finds centroid of tree efficiently?',
 'Centroid Decomposition', 'Greedy', 'Heapify', 'Binary Search',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Centroid decomposition divides tree recursively.
Option B is wrong because greedy.
Option C is wrong because heap.
Option D is wrong because searching.'),
('Which structure supports O(1) LCA after preprocessing?',
 'Sparse Table with Euler Tour', 'Binary Heap', 'Queue', 'Stack',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
RMQ over Euler tour answers LCA.
Option B is wrong because heap.
Option C is wrong because FIFO.
Option D is wrong because LIFO.'),
('Which algorithm enumerates all simple paths?',
 'Backtracking DFS', 'Prim', 'Dijkstra', 'Heap Sort',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
DFS explores all possible paths.
Option B is wrong because MST.
Option C is wrong because shortest path.
Option D is wrong because sorting.'),
('Which structure enables persistent balanced BST?',
 'Persistent Treap', 'Queue', 'Stack', 'Array',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Persistent treap maintains versions.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because static.'),
('Which algorithm solves assignment with minimum cost?',
 'Hungarian Algorithm', 'Prim', 'DFS', 'Binary Search',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Hungarian solves weighted bipartite matching.
Option B is wrong because MST.
Option C is wrong because traversal.
Option D is wrong because searching.'),
('Which structure supports prefix minimum queries dynamically?',
 'Segment Tree', 'Queue', 'Stack', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Segment tree handles dynamic range queries.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because partial order.'),
('Which algorithm computes maximum clique?',
 'Bron–Kerbosch', 'Prim', 'Kruskal', 'Dijkstra',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Bron–Kerbosch enumerates maximal cliques.
Option B is wrong because MST.
Option C is wrong because MST.
Option D is wrong because shortest path.'),
('Which technique supports dynamic subtree queries?',
 'Euler Tour + Segment Tree', 'Greedy', 'Heapify', 'Sorting',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Flattened tree maps subtree to segment.
Option B is wrong because greedy.
Option C is wrong because heap.
Option D is wrong because sorting.'),
('Which structure supports fast k-th order statistic?',
 'Order Statistic Tree', 'Queue', 'Stack', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Maintains subtree sizes.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because heap partial.'),
('Which algorithm solves Chinese Remainder Theorem efficiently?',
 'Extended Euclidean Algorithm', 'Prim', 'Dijkstra', 'Heap Sort',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Extended Euclid finds modular inverses.
Option B is wrong because MST.
Option C is wrong because shortest path.
Option D is wrong because sorting.'),
('Which structure supports dynamic RMQ with updates?',
 'Segment Tree', 'Queue', 'Stack', 'Array',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Segment tree handles dynamic updates.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because static.'),
('Which algorithm finds minimum feedback vertex set approximately?',
 'Greedy Heuristic', 'Prim', 'DFS', 'Heap Sort',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Exact solution is NP-hard, greedy approximates.
Option B is wrong because MST.
Option C is wrong because traversal.
Option D is wrong because sorting.'),
('Which technique reduces complexity in tree DP?',
 'Rerooting Technique', 'Heapify', 'Greedy', 'Sorting',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Rerooting computes DP for all roots efficiently.
Option B is wrong because heap.
Option C is wrong because greedy.
Option D is wrong because sorting.'),
('Which structure supports substring frequency queries?',
 'Suffix Array + LCP', 'Queue', 'Stack', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Binary search over suffix array.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because priority.'),
('Which algorithm computes minimum spanning tree faster on dense graph?',
 'Prim with adjacency matrix', 'Kruskal', 'DFS', 'Binary Search',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Prim runs efficiently on dense graphs.
Option B is wrong because sorting edges costly.
Option C is wrong because traversal.
Option D is wrong because searching.'),
('Which technique is used in meet-in-the-middle subset problems?',
 'Split and Combine', 'Greedy', 'Heapify', 'Sorting',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Divide subsets into halves.
Option B is wrong because greedy fails.
Option C is wrong because heap.
Option D is wrong because sorting only.'),
('Which structure supports dynamic connectivity queries?',
 'Link-Cut Tree', 'Queue', 'Stack', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Link-Cut maintains forest dynamically.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because priority.'),
('Which algorithm computes maximum bipartite matching efficiently?',
 'Hopcroft-Karp', 'Prim', 'Dijkstra', 'Heap Sort',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Runs in O(E sqrt V).
Option B is wrong because MST.
Option C is wrong because shortest path.
Option D is wrong because sorting.'),
('Which structure supports implicit persistent array?',
 'Persistent Segment Tree', 'Queue', 'Stack', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Persistent tree stores array versions.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because priority.'),
('Which algorithm detects negative cycle reachable from source?',
 'Bellman-Ford', 'Dijkstra', 'Prim', 'BFS',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Extra relaxation indicates cycle.
Option B is wrong because fails on negatives.
Option C is wrong because MST.
Option D is wrong because unweighted.'),
('Which technique optimizes DP with monotonic queue?',
 'Sliding Window Optimization', 'Heapify', 'Greedy', 'Sorting',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Monotonic queue reduces complexity.
Option B is wrong because heap.
Option C is wrong because greedy.
Option D is wrong because sorting.'),
('Which structure supports range GCD queries efficiently?',
 'Sparse Table', 'Queue', 'Stack', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
GCD is idempotent, sparse table works.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because priority.'),
('Which algorithm computes maximum flow using blocking flow concept?',
 'Dinic', 'Prim', 'Dijkstra', 'Heap Sort',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Dinic uses level graph and blocking flow.
Option B is wrong because MST.
Option C is wrong because shortest path.
Option D is wrong because sorting.'),
('Which structure supports fast interval union operations?',
 'Interval Tree', 'Queue', 'Stack', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Interval tree manages overlapping intervals.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because priority.'),
('Which algorithm builds suffix tree in linear time?',
 'Ukkonen Algorithm', 'KMP', 'Prim', 'DFS',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Ukkonen builds suffix tree online in O(n).
Option B is wrong because pattern match.
Option C is wrong because MST.
Option D is wrong because traversal.'),
('Which technique solves k-th smallest element in sorted matrix?',
 'Binary Search on Value', 'Prim', 'DFS', 'Heap Sort',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Binary search counts <= mid elements.
Option B is wrong because MST.
Option C is wrong because traversal.
Option D is wrong because sorting.'),
('Which structure supports fast prefix sum and updates?',
 'Fenwick Tree', 'Queue', 'Stack', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
BIT supports log n updates.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because priority.'),
('Which algorithm finds articulation points and bridges?',
 'Tarjan DFS', 'Prim', 'Dijkstra', 'Heap Sort',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Uses discovery and low arrays.
Option B is wrong because MST.
Option C is wrong because shortest path.
Option D is wrong because sorting.'),
('Which structure supports dynamic priority queue with decrease-key?',
 'Fibonacci Heap', 'Queue', 'Stack', 'Array',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Fibonacci heap supports amortized decrease-key.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because static.'),
('Which algorithm computes minimum spanning tree in O(E log V)?',
 'Kruskal', 'DFS', 'Binary Search', 'Heap Sort',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Kruskal sorts edges and uses DSU.
Option B is wrong because traversal.
Option C is wrong because searching.
Option D is wrong because sorting alone insufficient.'),
('Which technique is used to answer dynamic range mode queries?',
 'Mo’s Algorithm with Updates', 'Segment Tree', 'Greedy', 'Heapify',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Mo’s algorithm can be extended to support updates efficiently.
Option B is wrong because segment tree cannot handle mode easily.
Option C is wrong because greedy fails.
Option D is wrong because heapify irrelevant.'),
('Which algorithm solves minimum Steiner Tree approximately?',
 'Dynamic Programming on Subsets', 'Prim', 'Dijkstra', 'Binary Search',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Steiner Tree is NP-hard; subset DP gives approximation.
Option B is wrong because Prim handles MST only.
Option C is wrong because shortest path.
Option D is wrong because searching.'),
('Which structure supports dynamic convex hull queries?',
 'Li Chao Tree', 'Queue', 'Stack', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Li Chao Tree handles dynamic line insertion and queries.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because heap priority only.'),
('Which algorithm efficiently finds minimum enclosing circle?',
 'Welzl’s Algorithm', 'Graham Scan', 'DFS', 'Prim',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Welzl’s algorithm works in expected linear time.
Option B is wrong because convex hull only.
Option C is wrong because traversal.
Option D is wrong because MST.'),
('Which technique is used in bitwise convolution?',
 'Fast Walsh–Hadamard Transform', 'FFT', 'Greedy', 'Heapify',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
FWHT handles XOR, AND, OR convolutions.
Option B is wrong because FFT is polynomial convolution.
Option C is wrong because greedy insufficient.
Option D is wrong because heap irrelevant.'),
('Which algorithm finds longest path in DAG?',
 'Topological Order DP', 'BFS', 'Dijkstra', 'Prim',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
DP over topological order computes longest path.
Option B is wrong because BFS ignores weights.
Option C is wrong because shortest path.
Option D is wrong because MST.'),
('Which structure supports range majority queries?',
 'Boyer–Moore with Segment Tree', 'Queue', 'Stack', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Combining Boyer–Moore with segment tree works.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because priority only.'),
('Which algorithm solves maximum submatrix sum efficiently?',
 'Kadane with Prefix Compression', 'DFS', 'Heap Sort', 'Binary Search',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
2D Kadane reduces problem to 1D.
Option B is wrong because traversal.
Option C is wrong because sorting.
Option D is wrong because searching.'),
('Which data structure supports implicit interval scheduling?',
 'Treap with Lazy Propagation', 'Queue', 'Stack', 'Array',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Treap allows implicit indexing and lazy updates.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because static.'),
('Which algorithm is used for fast polynomial multiplication?',
 'FFT', 'Bubble Sort', 'DFS', 'Greedy',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
FFT multiplies polynomials in O(n log n).
Option B is wrong because sorting.
Option C is wrong because traversal.
Option D is wrong because greedy.')
ON CONFLICT DO NOTHING;

-- DSA Questions 751 to 790
INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, difficulty, category, explanation)
VALUES
('Which technique reduces tree diameter queries?',
 'Binary Lifting', 'Heapify', 'Sorting', 'Greedy',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Binary lifting speeds up ancestor queries.
Option B is wrong because heap.
Option C is wrong because sorting.
Option D is wrong because greedy.'),
('Which structure supports online palindrome queries?',
 'Palindromic Tree (Eertree)', 'Queue', 'Stack', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Eertree maintains all palindromic substrings.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because priority.'),
('Which algorithm computes minimum path cover in DAG?',
 'Maximum Bipartite Matching', 'DFS', 'Prim', 'Heap Sort',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Reduction to bipartite matching solves it.
Option B is wrong because traversal.
Option C is wrong because MST.
Option D is wrong because sorting.'),
('Which technique is used in offline LCA queries?',
 'Tarjan with DSU', 'Binary Search', 'Heapify', 'Greedy',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Tarjan LCA uses DSU and DFS.
Option B is wrong because searching.
Option C is wrong because heap.
Option D is wrong because greedy.'),
('Which structure supports fast suffix queries?',
 'Suffix Automaton', 'Queue', 'Stack', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Suffix automaton represents all substrings.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because priority.'),
('Which algorithm computes minimum cut in weighted graph?',
 'Stoer–Wagner', 'Prim', 'Dijkstra', 'DFS',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Stoer–Wagner finds global minimum cut.
Option B is wrong because MST.
Option C is wrong because shortest path.
Option D is wrong because traversal.'),
('Which structure supports dynamic range XOR queries?',
 'Segment Tree', 'Queue', 'Stack', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Segment tree supports XOR operations.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because priority.'),
('Which technique is used in k-center problem approximation?',
 'Greedy Farthest First', 'Heapify', 'Sorting', 'Binary Search',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Greedy gives 2-approximation.
Option B is wrong because heap only supports priority.
Option C is wrong because sorting.
Option D is wrong because searching.'),
('Which algorithm finds maximum independent set in bipartite graph?',
 'Using Konig’s Theorem', 'Prim', 'Dijkstra', 'DFS',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
MIS = V − maximum matching in bipartite graphs.
Option B is wrong because MST.
Option C is wrong because shortest path.
Option D is wrong because traversal.'),
('Which structure supports persistent range minimum queries?',
 'Persistent Segment Tree', 'Queue', 'Stack', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Each version preserves previous states.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because priority.'),
('Which algorithm computes longest common substring?',
 'Suffix Array + LCP', 'DFS', 'Prim', 'Binary Search',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
LCP between suffixes gives longest substring.
Option B is wrong because traversal.
Option C is wrong because MST.
Option D is wrong because searching.'),
('Which technique handles large constraints in DP?',
 'Divide and Conquer Optimization', 'Heapify', 'Sorting', 'Greedy',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
D&C optimization reduces DP transitions.
Option B is wrong because heap.
Option C is wrong because sorting.
Option D is wrong because greedy.'),
('Which structure supports interval stabbing queries?',
 'Interval Tree', 'Queue', 'Stack', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Interval tree answers overlap queries.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because priority.'),
('Which algorithm finds minimum cost arborescence?',
 'Edmonds Algorithm', 'Prim', 'Kruskal', 'DFS',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Edmonds handles directed graphs.
Option B is wrong because undirected.
Option C is wrong because undirected.
Option D is wrong because traversal.'),
('Which structure supports order statistics dynamically?',
 'Balanced BST with Augmentation', 'Queue', 'Stack', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Stores subtree sizes.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because partial order.'),
('Which algorithm computes minimum vertex cover in bipartite graph?',
 'Konig’s Algorithm', 'Prim', 'Dijkstra', 'Heap Sort',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Vertex cover equals maximum matching.
Option B is wrong because MST.
Option C is wrong because shortest path.
Option D is wrong because sorting.'),
('Which technique supports fast offline connectivity queries?',
 'DSU on Tree', 'Heapify', 'Greedy', 'Sorting',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
DSU on tree merges subtree info efficiently.
Option B is wrong because heap.
Option C is wrong because greedy.
Option D is wrong because sorting.'),
('Which structure supports compressed string representation?',
 'Rope Data Structure', 'Queue', 'Stack', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Rope supports efficient string operations.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because priority.'),
('Which algorithm solves maximum flow with highest efficiency?',
 'Dinic Algorithm', 'Prim', 'Dijkstra', 'Binary Search',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Dinic improves over Ford–Fulkerson.
Option B is wrong because MST.
Option C is wrong because shortest path.
Option D is wrong because searching.'),
('Which structure supports fast k-th ancestor queries?',
 'Binary Lifting Table', 'Queue', 'Stack', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Binary lifting jumps ancestors quickly.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because priority.'),
('Which technique reduces memory in DP?',
 'State Compression', 'Greedy', 'Heapify', 'Sorting',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Bitmasking compresses states.
Option B is wrong because greedy.
Option C is wrong because heap.
Option D is wrong because sorting.'),
('Which structure supports online range median queries?',
 'Two-Level Segment Tree', 'Queue', 'Stack', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Nested segment trees handle medians.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because priority.'),
('Which algorithm finds maximum subgraph isomorphism?',
 'Ullmann Algorithm', 'Prim', 'Dijkstra', 'DFS',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Ullmann checks mapping constraints.
Option B is wrong because MST.
Option C is wrong because shortest path.
Option D is wrong because traversal.'),
('Which structure supports multidimensional queries?',
 'KD-Tree', 'Queue', 'Stack', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
KD-tree partitions space efficiently.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because priority.'),
('Which algorithm computes all-pairs shortest paths efficiently for dense graphs?',
 'Floyd-Warshall', 'Prim', 'DFS', 'Binary Search',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Runs in O(V³).
Option B is wrong because MST.
Option C is wrong because traversal.
Option D is wrong because searching.'),
('Which technique is used in string periodicity detection?',
 'Z-Algorithm', 'Heapify', 'Sorting', 'Greedy',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Z-array reveals prefix matches.
Option B is wrong because heap.
Option C is wrong because sorting.
Option D is wrong because greedy.'),
('Which structure supports prefix XOR queries?',
 'Fenwick Tree', 'Queue', 'Stack', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Fenwick supports XOR with modification.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because priority.'),
('Which algorithm finds minimal perfect matching?',
 'Blossom Algorithm', 'Prim', 'DFS', 'Heap Sort',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Blossom handles general graphs.
Option B is wrong because MST.
Option C is wrong because traversal.
Option D is wrong because sorting.'),
('Which structure supports dynamic interval intersection?',
 'Segment Tree', 'Queue', 'Stack', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Segment tree manages overlapping intervals.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because priority.'),
('Which technique accelerates shortest path on grid?',
 '0–1 BFS', 'Dijkstra', 'Prim', 'DFS',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
0–1 BFS uses deque for small weights.
Option B is wrong because slower.
Option C is wrong because MST.
Option D is wrong because traversal.'),
('Which algorithm finds maximum weighted closure?',
 'Max Flow Reduction', 'Greedy', 'Binary Search', 'Heapify',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Closure problems reduce to max flow.
Option B is wrong because greedy insufficient.
Option C is wrong because searching.
Option D is wrong because heap.'),
('Which structure supports dynamic prefix minimum queries?',
 'Segment Tree', 'Queue', 'Stack', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Segment tree supports range min.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because priority.'),
('Which algorithm computes minimum cycle mean?',
 'Karp’s Algorithm', 'Prim', 'Dijkstra', 'DFS',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Karp finds minimum mean weight cycle.
Option B is wrong because MST.
Option C is wrong because shortest path.
Option D is wrong because traversal.'),
('Which structure supports persistent graph versions?',
 'Persistent DSU', 'Queue', 'Stack', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
DSU versions track connectivity history.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because priority.'),
('Which technique is used in range color queries?',
 'Mo’s Algorithm', 'Heapify', 'Sorting', 'Greedy',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Mo’s handles offline frequency queries.
Option B is wrong because heap.
Option C is wrong because sorting.
Option D is wrong because greedy.'),
('Which algorithm builds minimal DFA?',
 'Hopcroft’s Algorithm', 'Prim', 'Dijkstra', 'DFS',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Hopcroft minimizes states efficiently.
Option B is wrong because MST.
Option C is wrong because shortest path.
Option D is wrong because traversal.'),
('Which structure supports substring hashing efficiently?',
 'Rolling Hash', 'Queue', 'Stack', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Precomputed hashes allow O(1) queries.
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because priority.'),
('Which algorithm solves maximum flow with scaling?',
 'Capacity Scaling Algorithm', 'Prim', 'Dijkstra', 'Heap Sort',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Scaling improves Ford–Fulkerson.
Option B is wrong because MST.
Option C is wrong because shortest path.
Option D is wrong because sorting.'),
('Which structure supports fast suffix minimum queries?',
 'Sparse Table', 'Queue', 'Stack', 'Heap',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Idempotent queries answered in O(1).
Option B is wrong because FIFO.
Option C is wrong because LIFO.
Option D is wrong because priority.'),
('Which algorithm finds minimum cost circulation?',
 'Min-Cost Max-Flow', 'Prim', 'Dijkstra', 'DFS',
 'A', 'hard', 'DSA',
 'Correct Answer: A.
Circulation reduces to min-cost flow.
Option B is wrong because MST.
Option C is wrong because shortest path.
Option D is wrong because traversal.')
ON CONFLICT DO NOTHING;






# migrations/questions/dsa/questions.py
"""
DSA question bank.
Add questions here — the migration script will insert them idempotently.

MCQ format:
    {
        'question_text': '...',   ← must be unique across ALL questions
        'category':      'DSA',
        'difficulty':    'easy' | 'medium' | 'hard',
        'question_type': 'mcq',
        'option_a': '...', 'option_b': '...', 'option_c': '...', 'option_d': '...',
        'correct_answer': 'A' | 'B' | 'C' | 'D',
        'explanation': '...'
    }

Coding format:
    {
        'question_text': '...',
        'category':      'DSA',
        'difficulty':    'medium',
        'question_type': 'coding',
        'explanation':   '...',
        'coding_data': {
            'prompt':        '...',
            'examples':      [{'input': '...', 'output': '...', 'explanation': '...'}],
            'constraints':   '...',
            'sample_input':  '...',
            'sample_output': '...',
            'solution':      '...'   (optional — shown in study mode only)
        }
    }
"""

QUESTIONS = [
    # ── Arrays ────────────────────────────────────────────────────────────────
    {
        'question_text': 'What is the time complexity of accessing an element in an array by index?',
        'category':      'DSA',
        'difficulty':    'easy',
        'question_type': 'mcq',
        'option_a': 'O(n)',
        'option_b': 'O(log n)',
        'option_c': 'O(1)',
        'option_d': 'O(n²)',
        'correct_answer': 'C',
        'explanation': (
            'Array elements are stored in contiguous memory. '
            'Accessing by index is a single memory lookup — O(1).'
        )
    },
    {
        'question_text': 'Which data structure uses LIFO (Last In First Out) order?',
        'category':      'DSA',
        'difficulty':    'easy',
        'question_type': 'mcq',
        'option_a': 'Queue',
        'option_b': 'Stack',
        'option_c': 'Heap',
        'option_d': 'Linked List',
        'correct_answer': 'B',
        'explanation': 'A stack follows LIFO — the last element pushed is the first popped.'
    },
    {
        'question_text': 'What is the worst-case time complexity of Quick Sort?',
        'category':      'DSA',
        'difficulty':    'medium',
        'question_type': 'mcq',
        'option_a': 'O(n log n)',
        'option_b': 'O(n)',
        'option_c': 'O(n²)',
        'option_d': 'O(log n)',
        'correct_answer': 'C',
        'explanation': (
            'Quick Sort degrades to O(n²) when the pivot is always the smallest or '
            'largest element (already sorted input with a bad pivot strategy).'
        )
    },
    {
        'question_text': 'What is the space complexity of Merge Sort?',
        'category':      'DSA',
        'difficulty':    'medium',
        'question_type': 'mcq',
        'option_a': 'O(1)',
        'option_b': 'O(log n)',
        'option_c': 'O(n)',
        'option_d': 'O(n²)',
        'correct_answer': 'C',
        'explanation': 'Merge Sort requires O(n) auxiliary space for the temporary merge arrays.'
    },
    {
        'question_text': 'In a binary search tree, where is the smallest element located?',
        'category':      'DSA',
        'difficulty':    'easy',
        'question_type': 'mcq',
        'option_a': 'Root node',
        'option_b': 'Rightmost node',
        'option_c': 'Leftmost node',
        'option_d': 'Any leaf node',
        'correct_answer': 'C',
        'explanation': (
            'In a BST, all left children are smaller than the parent. '
            'Following left pointers to the leaf gives the minimum.'
        )
    },
    {
        'question_text': 'What is the time complexity of searching in a balanced BST?',
        'category':      'DSA',
        'difficulty':    'medium',
        'question_type': 'mcq',
        'option_a': 'O(n)',
        'option_b': 'O(log n)',
        'option_c': 'O(1)',
        'option_d': 'O(n log n)',
        'correct_answer': 'B',
        'explanation': (
            'A balanced BST halves the search space at each step, giving O(log n) search time.'
        )
    },
    # ── Coding question example ────────────────────────────────────────────────
    {
        'question_text': 'Two Sum: Given an array of integers and a target, return indices of two numbers that add up to the target.',
        'category':      'DSA',
        'difficulty':    'easy',
        'question_type': 'coding',
        'explanation':   'Classic hash-map problem. Store each number and its index; check if complement exists.',
        'coding_data': {
            'prompt': (
                'Given an array nums and an integer target, return the indices of '
                'the two numbers that add up to target. You may not use the same '
                'element twice. Exactly one solution exists.'
            ),
            'examples': [
                {'input': 'nums = [2,7,11,15], target = 9', 'output': '[0,1]',
                 'explanation': 'nums[0] + nums[1] = 2 + 7 = 9'},
                {'input': 'nums = [3,2,4], target = 6',    'output': '[1,2]',
                 'explanation': 'nums[1] + nums[2] = 2 + 4 = 6'},
            ],
            'constraints': '2 ≤ nums.length ≤ 10⁴  |  -10⁹ ≤ nums[i] ≤ 10⁹',
            'sample_input':  '[2, 7, 11, 15]\n9',
            'sample_output': '[0, 1]',
            'solution': (
                'def two_sum(nums, target):\n'
                '    seen = {}\n'
                '    for i, n in enumerate(nums):\n'
                '        complement = target - n\n'
                '        if complement in seen:\n'
                '            return [seen[complement], i]\n'
                '        seen[n] = i\n'
            )
        }
    },
]