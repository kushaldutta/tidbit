-- Migration 113: AP Computer Science Principles full deck. Creativity, data, algorithms, programming, the internet, and impact.
-- Catalog class id hs-ap:ap_csp:ap26, slug ap-csp.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'hs-ap:ap_csp:ap26',
  'high-school-ap',
  'AP CS P',
  'AP Computer Science Principles',
  'ap26',
  'Computer Science'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'hs-ap:ap_csp:ap26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'hs-ap:ap_csp:ap26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'ap-csp',
  'AP Computer Science Principles',
  'Computing concepts, data, algorithms, and the internet',
  'hs-ap:ap_csp:ap26',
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
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'ap-csp');

DELETE FROM public.tidbits
WHERE category_id = 'ap-csp';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-csp');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-csp');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('creative', 'Creative Development', 'Collaboration, program design, and iterative development', 0),
  ('data', 'Data', 'Binary, compression, metadata, and extracting information', 1),
  ('algo', 'Algorithms and Programming', 'Variables, control, lists, procedures, and algorithm design', 2),
  ('search-sort-csp', 'Searching, Efficiency, and Undecidability', 'Linear vs binary search, runtime, and limits of computation', 3),
  ('internet', 'The Internet', 'Packets, protocols, routing, and fault tolerance', 4),
  ('cyber', 'Cybersecurity and Privacy', 'Encryption, attacks, and protecting data', 5),
  ('impact', 'Impact of Computing', 'Benefits, harms, bias, and the digital divide', 6),
  ('abstraction', 'Abstraction and Program Design', 'Layers, procedures, and managing complexity', 7),
  ('lists-csp', 'Lists, Traversals, and Procedures', 'Processing collections and writing reusable code', 8),
  ('csp-create', 'Create Performance and Exam Skills', 'Writing, explaining, and analyzing programs', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'ap-csp'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Creative Development
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'creative'
CROSS JOIN (VALUES
  (0, 'program', 'A set of instructions that a computer can execute.'),
  (1, 'iterative development', 'Building a program in cycles of design, implementation, and testing.'),
  (2, 'incremental development', 'Adding and testing small pieces of a program over time.'),
  (3, 'collaboration', 'Working with others to design, write, and review a program.'),
  (4, 'comment', 'A note in code that explains intent for human readers.'),
  (5, 'documentation', 'Written information that helps others use or maintain a program.'),
  (6, 'requirement', 'A description of what a program must do.'),
  (7, 'specification', 'A precise statement of program behavior and constraints.'),
  (8, 'debugging', 'Finding and fixing errors in a program.'),
  (9, 'syntax error', 'An error caused by code that does not follow language rules.'),
  (10, 'logic error', 'An error in which a program runs but produces the wrong result.'),
  (11, 'runtime error', 'An error that occurs while a program is executing.'),
  (12, 'test case', 'A specific input and expected behavior used to check a program.'),
  (13, 'user interface', 'The part of a program that a person interacts with.'),
  (14, 'event-driven program', 'A program that responds to events such as clicks or key presses.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-csp';

-- =====================================================================
-- 2. Data
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'data'
CROSS JOIN (VALUES
  (0, 'bit', 'A binary digit, 0 or 1.'),
  (1, 'byte', 'A group of 8 bits.'),
  (2, 'binary', 'A base-2 number system used by computers.'),
  (3, 'overflow', 'An error that occurs when a value exceeds the bits available to store it.'),
  (4, 'roundoff error', 'Imprecision from representing real numbers with a finite number of bits.'),
  (5, 'analog data', 'Data that change continuously.'),
  (6, 'digital data', 'Data represented by discrete values, often binary.'),
  (7, 'sampling', 'Measuring an analog signal at regular intervals to digitize it.'),
  (8, 'lossless compression', 'Compression that allows the original data to be reconstructed exactly.'),
  (9, 'lossy compression', 'Compression that discards some data to achieve a smaller size.'),
  (10, 'metadata', 'Data about data, such as a photo''s date or location.'),
  (11, 'dataset', 'A collection of related data.'),
  (12, 'cleaning data', 'Fixing or removing incomplete, incorrect, or duplicate records.'),
  (13, 'visualization', 'A chart or graphic that helps people see patterns in data.'),
  (14, 'correlation vs causation', 'A relationship between variables does not by itself prove that one causes the other.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-csp';

-- =====================================================================
-- 3. Algorithms and Programming
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'algo'
CROSS JOIN (VALUES
  (0, 'algorithm', 'A finite sequence of steps that solves a problem or completes a task.'),
  (1, 'variable', 'A named storage location that holds a value.'),
  (2, 'assignment', 'Giving a variable a value.'),
  (3, 'expression', 'A combination of values and operators that evaluates to a value.'),
  (4, 'boolean', 'A value that is true or false.'),
  (5, 'selection', 'A control structure that chooses which code runs, such as if.'),
  (6, 'iteration', 'Repeating a block of code, such as with a loop.'),
  (7, 'list', 'An ordered collection of elements.'),
  (8, 'index', 'The position of an element in a list.'),
  (9, 'procedure', 'A named, reusable block of code, also called a function or method.'),
  (10, 'parameter', 'An input variable in a procedure definition.'),
  (11, 'return value', 'The output a procedure sends back to the caller.'),
  (12, 'modularity', 'Breaking a program into procedures that each do a focused job.'),
  (13, 'pseudocode', 'An informal, language-like description of an algorithm.'),
  (14, 'flowchart', 'A diagram of an algorithm using shapes for steps and decisions.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-csp';

-- =====================================================================
-- 4. Searching, Efficiency, and Undecidability
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'search-sort-csp'
CROSS JOIN (VALUES
  (0, 'linear search', 'Checking each element in order until the target is found.'),
  (1, 'binary search', 'Repeatedly halving a sorted list to find a target.'),
  (2, 'efficiency', 'How the number of steps grows as input size grows.'),
  (3, 'reasonable time', 'A runtime that grows polynomially with input size.'),
  (4, 'unreasonable time', 'A runtime that grows exponentially or worse.'),
  (5, 'heuristic', 'A practical approach that finds a good enough solution when an exact one is too costly.'),
  (6, 'decidable problem', 'A problem for which an algorithm always gives a correct yes-or-no answer.'),
  (7, 'undecidable problem', 'A problem for which no algorithm can always give a correct yes-or-no answer.'),
  (8, 'optimization problem', 'A problem that asks for the best solution among many possibilities.'),
  (9, 'sorting', 'Arranging items in order.'),
  (10, 'sequential computing', 'Executing steps one after another.'),
  (11, 'parallel computing', 'Executing parts of a computation at the same time.'),
  (12, 'speedup', 'How much faster a parallel solution is compared with a sequential one.'),
  (13, 'distributed computing', 'A computation spread across multiple devices that communicate.'),
  (14, 'simulation', 'A computational model used to study a real or hypothetical system.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-csp';

-- =====================================================================
-- 5. The Internet
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'internet'
CROSS JOIN (VALUES
  (0, 'internet', 'A global network of interconnected networks.'),
  (1, 'protocol', 'An agreed set of rules for communication.'),
  (2, 'IP address', 'A numerical label that identifies a device on a network.'),
  (3, 'packet', 'A small unit of data sent across a network.'),
  (4, 'packet switching', 'Sending data as packets that may travel different routes and be reassembled.'),
  (5, 'routing', 'Choosing a path for packets through a network.'),
  (6, 'redundancy', 'Extra paths or components that keep a network working after a failure.'),
  (7, 'fault tolerance', 'The ability of a system to continue operating when some parts fail.'),
  (8, 'bandwidth', 'The maximum amount of data that can be transmitted in a given time.'),
  (9, 'latency', 'The delay between sending and receiving data.'),
  (10, 'HTTP', 'The protocol used to transfer web pages.'),
  (11, 'DNS', 'The system that translates domain names into IP addresses.'),
  (12, 'TCP', 'A protocol that provides reliable, ordered delivery of packets.'),
  (13, 'scalability', 'The ability of a system to handle growth in users or data.'),
  (14, 'open standard', 'A publicly available specification that anyone can implement.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-csp';

-- =====================================================================
-- 6. Cybersecurity and Privacy
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'cyber'
CROSS JOIN (VALUES
  (0, 'cybersecurity', 'Practices that protect systems and data from unauthorized access or damage.'),
  (1, 'encryption', 'Transforming data so only authorized parties can read it.'),
  (2, 'decryption', 'Recovering original data from encrypted data.'),
  (3, 'symmetric encryption', 'Encryption that uses the same key to encrypt and decrypt.'),
  (4, 'public key encryption', 'Encryption that uses a public key to encrypt and a private key to decrypt.'),
  (5, 'certificate', 'A digital document that binds a public key to an identity.'),
  (6, 'phishing', 'A social-engineering attack that tricks people into revealing secrets.'),
  (7, 'malware', 'Software designed to harm or exploit a system.'),
  (8, 'virus', 'Malware that spreads by attaching itself to other programs or files.'),
  (9, 'firewall', 'A barrier that filters network traffic.'),
  (10, 'authentication', 'Verifying that a user is who they claim to be.'),
  (11, 'multifactor authentication', 'Authentication that requires two or more independent proofs of identity.'),
  (12, 'privacy', 'Control over how personal information is collected and used.'),
  (13, 'PII', 'Personally identifiable information that can identify a specific person.'),
  (14, 'cookie', 'A small piece of data stored by a browser, often used to track sessions or activity.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-csp';

-- =====================================================================
-- 7. Impact of Computing
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'impact'
CROSS JOIN (VALUES
  (0, 'digital divide', 'Unequal access to computing devices and the internet.'),
  (1, 'crowdsourcing', 'Collecting input or work from a large group of people online.'),
  (2, 'citizen science', 'Public participation in scientific data collection or analysis.'),
  (3, 'open access', 'Making research or data freely available.'),
  (4, 'creative commons', 'A licensing system that lets creators share work with specified permissions.'),
  (5, 'intellectual property', 'Legal rights over creations such as software, music, and inventions.'),
  (6, 'bias in computing', 'Systematic unfairness that can arise from data, design, or use of a system.'),
  (7, 'algorithmic bias', 'Unfair outcomes produced by an algorithm, often reflecting biased training data.'),
  (8, 'targeted advertising', 'Ads selected using data about a person''s behavior or profile.'),
  (9, 'surveillance', 'Monitoring of people''s activities, often enabled by computing systems.'),
  (10, 'accessibility', 'Design that lets people with disabilities use a computing system.'),
  (11, 'Moore law trend', 'The historical pattern that computing power has grown rapidly over time.'),
  (12, 'cloud computing', 'Using remote servers over the internet to store data or run programs.'),
  (13, 'GPS', 'A satellite system that provides location information.'),
  (14, 'unintended consequence', 'An unexpected effect of a computing innovation, which may be harmful.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-csp';

-- =====================================================================
-- 8. Abstraction and Program Design
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'abstraction'
CROSS JOIN (VALUES
  (0, 'abstraction', 'Reducing detail to focus on what matters for a task.'),
  (1, 'high-level language', 'A programming language closer to human language than machine code.'),
  (2, 'machine code', 'Binary instructions executed directly by a processor.'),
  (3, 'compiler', 'A program that translates source code into machine code before execution.'),
  (4, 'interpreter', 'A program that executes source code more directly, often line by line.'),
  (5, 'API', 'An application programming interface that lets programs request services from other software.'),
  (6, 'library', 'A collection of prewritten procedures a program can use.'),
  (7, 'procedural abstraction', 'Treating a procedure as a single action without needing its internal details.'),
  (8, 'data abstraction', 'Representing information in a simplified form, such as a list standing for many values.'),
  (9, 'modularity benefit', 'Smaller pieces are easier to test, reuse, and debug.'),
  (10, 'naming', 'Choosing clear names that make code easier to read.'),
  (11, 'decomposition', 'Breaking a problem into smaller subproblems.'),
  (12, 'pattern recognition', 'Noticing similarities that let a solution be reused.'),
  (13, 'generalization', 'Writing a procedure that works for a range of inputs rather than one case.'),
  (14, 'computational artifact', 'Anything created by a person using a computer, such as a program, image, or dataset.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-csp';

-- =====================================================================
-- 9. Lists, Traversals, and Procedures
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'lists-csp'
CROSS JOIN (VALUES
  (0, 'traversal', 'Visiting each element of a list.'),
  (1, 'append', 'Adding an element to the end of a list.'),
  (2, 'insert', 'Adding an element at a specified position.'),
  (3, 'remove', 'Deleting an element from a list.'),
  (4, 'length of a list', 'The number of elements in a list.'),
  (5, 'filter', 'Creating a new list of elements that satisfy a condition.'),
  (6, 'map operation', 'Applying a procedure to every element of a list.'),
  (7, 'reduce operation', 'Combining list elements into a single value, such as a sum.'),
  (8, 'nested list', 'A list that contains other lists.'),
  (9, 'string as list', 'Treating text as a sequence of characters that can be traversed.'),
  (10, 'procedure call', 'Invoking a procedure with arguments.'),
  (11, 'argument', 'A value passed to a procedure.'),
  (12, 'scope of a variable', 'The part of a program where a variable can be used.'),
  (13, 'local variable', 'A variable that exists only inside a procedure or block.'),
  (14, 'global variable', 'A variable that can be accessed throughout a program.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-csp';

-- =====================================================================
-- 10. Create Performance and Exam Skills
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'csp-create'
CROSS JOIN (VALUES
  (0, 'program purpose', 'A statement of what a program does and why it exists.'),
  (1, 'input', 'Data a program receives from a user, file, or sensor.'),
  (2, 'output', 'Data a program produces for a user or another system.'),
  (3, 'functionality', 'The behaviors a program is able to perform.'),
  (4, 'code segment', 'A portion of a program used to illustrate an algorithm or idea.'),
  (5, 'explaining an algorithm', 'Describing how a procedure works in words a person can follow.'),
  (6, 'identifying a list use', 'Recognizing when a collection of related values should be stored in a list.'),
  (7, 'identifying iteration', 'Recognizing when a task requires repeating steps.'),
  (8, 'identifying selection', 'Recognizing when a task requires a decision.'),
  (9, 'testing with edge cases', 'Checking empty lists, extreme values, and other unusual inputs.'),
  (10, 'binary conversion', 'Translating between binary and decimal representations.'),
  (11, 'packet reassembly', 'Putting packets back in order at the destination.'),
  (12, 'open internet', 'The principle that the internet should be accessible and not controlled by a single party.'),
  (13, 'legal vs ethical', 'An action can be legal but still raise ethical concerns, or the reverse.'),
  (14, 'citing sources', 'Giving credit for code, data, or ideas taken from others.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-csp';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'ap-csp';
