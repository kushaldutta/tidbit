-- Migration 112: AP Computer Science A full deck. Java, OOP, arrays, ArrayLists, and recursion.
-- Catalog class id hs-ap:ap_csa:ap26, slug ap-csa.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'hs-ap:ap_csa:ap26',
  'high-school-ap',
  'AP CS A',
  'AP Computer Science A',
  'ap26',
  'Computer Science'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'hs-ap:ap_csa:ap26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'hs-ap:ap_csa:ap26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'ap-csa',
  'AP Computer Science A',
  'Java programming, algorithms, and object-oriented design',
  'hs-ap:ap_csa:ap26',
  'system',
  true,
  '💻',
  0
)
ON CONFLICT (slug) DO UPDATE SET
  title       = EXCLUDED.title,
  description = EXCLUDED.description,
  class_id    = EXCLUDED.class_id,
  cover_emoji = EXCLUDED.cover_emoji;

DELETE FROM public.saved_tidbits
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'ap-csa');

DELETE FROM public.tidbits
WHERE category_id = 'ap-csa';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-csa');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-csa');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('java-basics', 'Java Basics', 'Types, expressions, input, and control flow', 0),
  ('loops-methods', 'Loops, Methods, and Strings', 'Iteration, methods, and String processing', 1),
  ('classes', 'Classes and Objects', 'Constructors, instance variables, and encapsulation', 2),
  ('inherit', 'Inheritance and Polymorphism', 'Superclasses, subclasses, and overriding', 3),
  ('arrays', 'Arrays', 'One-dimensional arrays, traversal, and common algorithms', 4),
  ('arraylist', 'ArrayList', 'Resizable lists, wrappers, and list algorithms', 5),
  ('2d', '2D Arrays', 'Row-major grids and nested traversal', 6),
  ('recursion', 'Recursion', 'Base cases, recursive calls, and recursive tracing', 7),
  ('search-sort', 'Searching, Sorting, and Efficiency', 'Algorithm comparison and Big-O intuition', 8),
  ('csa-skills', 'Exam Skills and Common Bugs', 'Tracing, writing methods, and avoiding errors', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'ap-csa'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Java Basics
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'java-basics'
CROSS JOIN (VALUES
  (0, 'primitive type', 'A built-in Java type such as int, double, boolean, or char.'),
  (1, 'int', 'A 32-bit integer type.'),
  (2, 'double', 'A floating-point numeric type.'),
  (3, 'boolean', 'A type with values true and false.'),
  (4, 'String', 'An object type for sequences of characters.'),
  (5, 'assignment', 'Storing a value in a variable with =.'),
  (6, 'arithmetic operators', 'Operators such as +, -, *, /, and %.'),
  (7, 'integer division', 'Division of two ints that discards the fractional part.'),
  (8, 'casting', 'Converting a value from one type to another, such as (int) 3.9.'),
  (9, 'compound assignment', 'Operators such as += that update a variable in place.'),
  (10, 'increment', '++ adds 1 to a numeric variable.'),
  (11, 'Scanner', 'A class commonly used to read input.'),
  (12, 'System.out.println', 'A statement that prints a line to the console.'),
  (13, 'if statement', 'A control structure that runs code when a condition is true.'),
  (14, 'boolean operators', '&&, ||, and ! used to combine or negate conditions.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-csa';

-- =====================================================================
-- 2. Loops, Methods, and Strings
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'loops-methods'
CROSS JOIN (VALUES
  (0, 'while loop', 'A loop that repeats while a condition remains true.'),
  (1, 'for loop', 'A loop with initialization, condition, and update.'),
  (2, 'nested loop', 'A loop inside another loop.'),
  (3, 'method', 'A named block of code that can take parameters and return a value.'),
  (4, 'parameter', 'A variable in a method header that receives an argument.'),
  (5, 'return statement', 'A statement that sends a value back from a method.'),
  (6, 'void method', 'A method that does not return a value.'),
  (7, 'static method', 'A method that belongs to a class rather than an instance.'),
  (8, 'overloading', 'Defining multiple methods with the same name and different parameter lists.'),
  (9, 'String length', 'The number of characters in a String, returned by length().'),
  (10, 'substring', 'A method that returns part of a String.'),
  (11, 'indexOf', 'A method that finds the first index of a character or substring.'),
  (12, 'equals', 'A method that compares String contents, unlike == which compares references.'),
  (13, 'immutable String', 'A String whose characters cannot be changed after creation.'),
  (14, 'Math class', 'A class of static methods such as abs, pow, sqrt, and random.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-csa';

-- =====================================================================
-- 3. Classes and Objects
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'classes'
CROSS JOIN (VALUES
  (0, 'class', 'A blueprint that defines state and behavior of objects.'),
  (1, 'object', 'An instance of a class.'),
  (2, 'instance variable', 'A field that belongs to each object.'),
  (3, 'constructor', 'A special method that initializes a new object.'),
  (4, 'new', 'The keyword that creates an object.'),
  (5, 'this', 'A reference to the current object.'),
  (6, 'accessor', 'A method that returns information about an object, often a getter.'),
  (7, 'mutator', 'A method that changes an object''s state, often a setter.'),
  (8, 'encapsulation', 'Hiding internal state behind public methods.'),
  (9, 'private', 'An access modifier that restricts a member to its own class.'),
  (10, 'public', 'An access modifier that allows access from other classes.'),
  (11, 'static variable', 'A field shared by all instances of a class.'),
  (12, 'null', 'A reference that points to no object.'),
  (13, 'aliasing', 'Two references pointing to the same object.'),
  (14, 'toString', 'A method that returns a String representation of an object.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-csa';

-- =====================================================================
-- 4. Inheritance and Polymorphism
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'inherit'
CROSS JOIN (VALUES
  (0, 'inheritance', 'A subclass acquiring fields and methods from a superclass.'),
  (1, 'superclass', 'The parent class in an inheritance relationship.'),
  (2, 'subclass', 'The child class that extends a superclass.'),
  (3, 'extends', 'The keyword used to declare inheritance.'),
  (4, 'super', 'A reference used to call a superclass constructor or method.'),
  (5, 'override', 'Redefining a superclass method in a subclass.'),
  (6, 'polymorphism', 'Using a superclass reference to call overridden subclass methods.'),
  (7, 'Object class', 'The root class of all Java classes.'),
  (8, 'abstract class', 'A class that cannot be instantiated and may contain abstract methods.'),
  (9, 'interface', 'A type that declares methods a class must implement.'),
  (10, 'implements', 'The keyword a class uses to adopt an interface.'),
  (11, 'is-a relationship', 'The relationship between a subclass and its superclass.'),
  (12, 'has-a relationship', 'A composition relationship in which one object contains another.'),
  (13, 'compile-time type', 'The declared type of a reference variable.'),
  (14, 'run-time type', 'The actual class of the object a reference points to.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-csa';

-- =====================================================================
-- 5. Arrays
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'arrays'
CROSS JOIN (VALUES
  (0, 'array', 'A fixed-length collection of elements of the same type.'),
  (1, 'index', 'The position of an element; Java arrays start at 0.'),
  (2, 'length field', 'The number of elements in an array, accessed as arr.length.'),
  (3, 'ArrayIndexOutOfBoundsException', 'An error from accessing an invalid array index.'),
  (4, 'array initializer', 'A syntax such as {1, 2, 3} that creates and fills an array.'),
  (5, 'traversal', 'Visiting each element of an array, often with a for loop.'),
  (6, 'enhanced for loop', 'A for-each loop that visits each element without an index.'),
  (7, 'linear search', 'Checking elements one by one until a target is found.'),
  (8, 'selection sort', 'A sort that repeatedly selects the next minimum and swaps it into place.'),
  (9, 'insertion sort', 'A sort that inserts each element into a growing sorted prefix.'),
  (10, 'binary search', 'A search on a sorted array that halves the remaining range each step.'),
  (11, 'array as parameter', 'Passing an array reference to a method, so changes to elements are visible to the caller.'),
  (12, 'partially filled array', 'An array with unused slots, tracked by a separate size variable.'),
  (13, 'default array values', '0 for numeric arrays, false for boolean arrays, and null for object arrays.'),
  (14, 'copying an array', 'Creating a new array and copying elements, since assignment copies only the reference.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-csa';

-- =====================================================================
-- 6. ArrayList
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'arraylist'
CROSS JOIN (VALUES
  (0, 'ArrayList', 'A resizable list implementation in java.util.'),
  (1, 'add', 'An ArrayList method that appends or inserts an element.'),
  (2, 'get', 'An ArrayList method that returns the element at an index.'),
  (3, 'set', 'An ArrayList method that replaces the element at an index.'),
  (4, 'remove', 'An ArrayList method that deletes an element and shifts later elements left.'),
  (5, 'size', 'An ArrayList method that returns the number of elements.'),
  (6, 'wrapper class', 'A class such as Integer that wraps a primitive so it can be stored in an ArrayList.'),
  (7, 'autoboxing', 'Automatic conversion from a primitive to its wrapper.'),
  (8, 'unboxing', 'Automatic conversion from a wrapper to its primitive.'),
  (9, 'ArrayList of objects', 'A list that stores references to objects.'),
  (10, 'concurrent modification', 'An error that can occur if a list is changed while being traversed incorrectly.'),
  (11, 'removing while traversing', 'A pattern that decrements the index after a removal so no element is skipped.'),
  (12, 'ArrayList vs array', 'ArrayList resizes and stores objects; arrays have fixed length and can store primitives.'),
  (13, 'generic type', 'The type parameter in ArrayList<E> that specifies element type.'),
  (14, 'list traversal', 'Visiting each ArrayList element with an indexed loop or enhanced for loop.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-csa';

-- =====================================================================
-- 7. 2D Arrays
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = '2d'
CROSS JOIN (VALUES
  (0, '2D array', 'An array of arrays, used to represent a grid.'),
  (1, 'row-major order', 'Storing and often traversing a 2D array row by row.'),
  (2, 'grid[r][c]', 'Accessing the element at row r and column c.'),
  (3, 'number of rows', 'grid.length for a rectangular 2D array.'),
  (4, 'number of columns', 'grid[0].length for a rectangular 2D array.'),
  (5, 'nested traversal', 'Using nested loops to visit every cell of a 2D array.'),
  (6, 'row traversal', 'Visiting every column of one row.'),
  (7, 'column traversal', 'Visiting every row of one column.'),
  (8, 'boundary check', 'Testing that a row and column are inside the grid before accessing a neighbor.'),
  (9, 'neighbor cell', 'An adjacent cell, often up, down, left, or right.'),
  (10, '2D initializer', 'A nested brace syntax that creates and fills a 2D array.'),
  (11, 'ragged array', 'A 2D array whose rows can have different lengths.'),
  (12, 'passing a 2D array', 'Passing the reference so a method can read or modify cells.'),
  (13, 'searching a grid', 'Scanning rows and columns for a target value.'),
  (14, 'updating a grid', 'Writing new values into cells based on current or neighboring values.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-csa';

-- =====================================================================
-- 8. Recursion
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'recursion'
CROSS JOIN (VALUES
  (0, 'recursion', 'A method calling itself to solve a smaller instance of a problem.'),
  (1, 'base case', 'The condition that stops recursive calls.'),
  (2, 'recursive case', 'The part of a method that calls itself on a smaller input.'),
  (3, 'call stack', 'The stack of active method calls, which grows with each recursive call.'),
  (4, 'stack overflow', 'An error from unbounded recursion that exhausts the call stack.'),
  (5, 'factorial recursion', 'n! defined as n times (n-1)!, with 0! = 1.'),
  (6, 'recursive binary search', 'Binary search written as a recursive method on a shrinking range.'),
  (7, 'recursive traversal', 'Processing a structure by recursive calls, such as summing an array recursively.'),
  (8, 'tail recursion idea', 'A recursive call that is the last action of a method.'),
  (9, 'tracing recursion', 'Following each call and return to determine the final result.'),
  (10, 'infinite recursion', 'Recursion that never reaches a base case.'),
  (11, 'helper method', 'An extra method that carries additional parameters for a recursive algorithm.'),
  (12, 'merge sort idea', 'A divide-and-conquer sort that recursively sorts halves and merges them.'),
  (13, 'recursive vs iterative', 'Any recursive algorithm can also be written with loops, though the recursive form may be clearer.'),
  (14, 'Fibonacci recursion', 'A classic example with two recursive calls, inefficient without memoization.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-csa';

-- =====================================================================
-- 9. Searching, Sorting, and Efficiency
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'search-sort'
CROSS JOIN (VALUES
  (0, 'algorithm', 'A finite sequence of steps that solves a problem.'),
  (1, 'efficiency', 'How time or memory use grows with input size.'),
  (2, 'statement count', 'A simple way to compare algorithms by counting executed statements.'),
  (3, 'linear search efficiency', 'Worst-case time proportional to n.'),
  (4, 'binary search efficiency', 'Worst-case time proportional to log n on a sorted list.'),
  (5, 'selection sort efficiency', 'Time proportional to n squared.'),
  (6, 'insertion sort efficiency', 'Time proportional to n squared in the worst case, faster on nearly sorted data.'),
  (7, 'merge sort efficiency', 'Time proportional to n log n.'),
  (8, 'sorted precondition', 'Binary search requires the data to be sorted.'),
  (9, 'in-place sort', 'A sort that rearranges elements without a large extra array.'),
  (10, 'stable sort', 'A sort that preserves the relative order of equal elements.'),
  (11, 'best case', 'The input that makes an algorithm finish fastest.'),
  (12, 'worst case', 'The input that makes an algorithm take the longest.'),
  (13, 'informal runtime', 'Describing growth as constant, logarithmic, linear, or quadratic.'),
  (14, 'choosing a search', 'Using binary search on sorted data and linear search otherwise.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-csa';

-- =====================================================================
-- 10. Exam Skills and Common Bugs
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'csa-skills'
CROSS JOIN (VALUES
  (0, 'tracing code', 'Following variable values line by line to predict output.'),
  (1, 'off-by-one error', 'A loop bound mistake that skips the first or last element.'),
  (2, 'infinite loop', 'A loop whose condition never becomes false.'),
  (3, 'NullPointerException', 'An error from using a null reference as if it were an object.'),
  (4, '== vs equals', '== compares primitive values or references; equals compares object contents when overridden.'),
  (5, 'scope', 'The region of code where a variable is visible.'),
  (6, 'local variable', 'A variable declared inside a method or block.'),
  (7, 'shadowing', 'A local variable hiding a field with the same name.'),
  (8, 'precondition', 'A condition that must be true before a method is called.'),
  (9, 'postcondition', 'A condition that should be true after a method finishes.'),
  (10, 'writing a method', 'Choosing a signature, implementing the body, and returning the required result.'),
  (11, 'array bounds in methods', 'Using length or size correctly so loops stay in range.'),
  (12, 'String immutability bug', 'Expecting a String method to change the original String, which it does not.'),
  (13, 'integer overflow', 'An int result wrapping around after exceeding the int range.'),
  (14, 'comment and documentation', 'Notes that explain intent, including preconditions in a method header.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-csa';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'ap-csa';
