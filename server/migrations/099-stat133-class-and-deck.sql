-- Migration 099: STAT 133 — Concepts in Computing with Data, full deck. Catalog: databases, visualization, statistical learning, model validation, and presentation of results, using R.
-- Catalog class id uc-berkeley:stat133:fa26, slug stat133.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'uc-berkeley:stat133:fa26',
  'uc-berkeley',
  'STAT 133',
  'Concepts in Computing with Data',
  'fa26',
  'Statistics'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'uc-berkeley:stat133:fa26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'uc-berkeley:stat133:fa26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'stat133',
  'STAT 133',
  'Concepts in Computing with Data — R, visualization, and data analysis',
  'uc-berkeley:stat133:fa26',
  'system',
  true,
  '📊',
  0
)
ON CONFLICT (slug) DO UPDATE SET
  title       = EXCLUDED.title,
  description = EXCLUDED.description,
  class_id    = EXCLUDED.class_id,
  cover_emoji = EXCLUDED.cover_emoji;

DELETE FROM public.saved_tidbits
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'stat133');

DELETE FROM public.tidbits
WHERE category_id = 'stat133';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'stat133');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'stat133');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('r-basics', 'R Basics and Objects', 'Values, types, assignment, and the interactive environment', 0),
  ('structures', 'Data Structures', 'Vectors, lists, matrices, factors, and data frames', 1),
  ('import', 'Importing and Cleaning Data', 'Files, types, missingness, and tidy layout', 2),
  ('wrangle', 'Data Wrangling', 'Filter, select, mutate, group, summarize, and join', 3),
  ('viz', 'Visualization', 'Grammar of graphics, common plots, and honest display', 4),
  ('functions', 'Functions and Iteration', 'Writing functions, control flow, apply family, and debugging', 5),
  ('databases', 'Databases and Tabular Storage', 'Relational tables, keys, SQL queries, and joins', 6),
  ('simulation', 'Simulation and Resampling', 'Random numbers, Monte Carlo, bootstrap, and permutation', 7),
  ('learning', 'Statistical Learning Introduction', 'Prediction, training, validation, and common models', 8),
  ('reporting', 'Reproducible Reporting', 'Scripts, notebooks, figures, and communicating results', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'stat133'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. R Basics and Objects
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'r-basics'
CROSS JOIN (VALUES
  (0, 'R', 'A language and environment for statistical computing and graphics.'),
  (1, 'console', 'The interactive prompt where expressions are typed and evaluated.'),
  (2, 'assignment', 'Storing a value in a name, commonly with <- in R.'),
  (3, 'numeric', 'A double-precision number type used for most real-valued data.'),
  (4, 'integer', 'A whole-number type written with an L suffix, such as 3L.'),
  (5, 'character', 'A string type used for text, written in quotes.'),
  (6, 'logical', 'A Boolean type with values TRUE, FALSE, and NA.'),
  (7, 'NA', 'A missing value marker; most operations on NA return NA unless na.rm is used.'),
  (8, 'NULL', 'An empty object with length zero, distinct from NA.'),
  (9, 'Inf', 'The floating-point representation of infinity, as in 1/0.'),
  (10, 'NaN', 'Not a number, produced by undefined operations such as 0/0.'),
  (11, 'vectorized operation', 'An operation applied elementwise to whole vectors without an explicit loop.'),
  (12, 'recycling', 'Repeating a shorter vector to match a longer one in an elementwise operation.'),
  (13, 'help page', 'Documentation opened with ? or help() for a function or topic.'),
  (14, 'workspace', 'The collection of objects currently defined in an R session.')
) AS c(pos, front, back)
WHERE d.slug = 'stat133';

-- =====================================================================
-- 2. Data Structures
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'structures'
CROSS JOIN (VALUES
  (0, 'vector', 'An ordered collection of elements of the same type.'),
  (1, 'atomic vector', 'A vector whose elements are all numeric, character, logical, or another single atomic type.'),
  (2, 'list', 'An ordered collection that can hold objects of different types and lengths.'),
  (3, 'matrix', 'A two-dimensional array with one element type, stored column-major in R.'),
  (4, 'array', 'A multidimensional container with one element type.'),
  (5, 'data frame', 'A table of equal-length columns that may have different types.'),
  (6, 'tibble', 'A modern data-frame variant with stricter printing and subsetting rules.'),
  (7, 'factor', 'A categorical vector stored as integer codes with a levels attribute.'),
  (8, 'level', 'One allowed category of a factor.'),
  (9, 'index', 'A position used to extract elements; R indexing starts at 1.'),
  (10, 'logical subsetting', 'Selecting elements with a TRUE/FALSE vector of the same length.'),
  (11, 'named vector', 'A vector whose elements have names used for lookup.'),
  (12, 'str', 'A function that compactly displays the structure of an object.'),
  (13, 'length', 'The number of elements in a vector or list.'),
  (14, 'dim', 'The dimensions of a matrix, array, or data frame.')
) AS c(pos, front, back)
WHERE d.slug = 'stat133';

-- =====================================================================
-- 3. Importing and Cleaning Data
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'import'
CROSS JOIN (VALUES
  (0, 'CSV', 'A comma-separated text table commonly used to exchange rectangular data.'),
  (1, 'read.csv', 'A base R function that imports a comma-separated file into a data frame.'),
  (2, 'readr', 'A package that parses common delimited files with explicit column types.'),
  (3, 'working directory', 'The folder R uses as the default location for relative file paths.'),
  (4, 'encoding', 'The character mapping of a text file, such as UTF-8.'),
  (5, 'header row', 'The first line of a table that stores column names.'),
  (6, 'type coercion', 'Automatic conversion of a value to another type, such as number to character in a mixed vector.'),
  (7, 'missing value', 'An unobserved entry, often coded as NA, blank, or a sentinel such as -999.'),
  (8, 'sentinel value', 'A special code used in a file to stand for missing or invalid data.'),
  (9, 'tidy data', 'A layout in which each variable is a column, each observation is a row, and each value is a cell.'),
  (10, 'wide format', 'A layout with repeated measurements spread across columns.'),
  (11, 'long format', 'A layout with repeated measurements stacked in rows and identified by a key column.'),
  (12, 'reshape', 'Converting data between wide and long layouts.'),
  (13, 'duplicate row', 'A repeated observation that may need to be flagged or removed before analysis.'),
  (14, 'data dictionary', 'A document that defines variables, units, codes, and missing-value conventions.')
) AS c(pos, front, back)
WHERE d.slug = 'stat133';

-- =====================================================================
-- 4. Data Wrangling
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'wrangle'
CROSS JOIN (VALUES
  (0, 'filter', 'Keeping rows that satisfy a logical condition.'),
  (1, 'select', 'Keeping or dropping columns by name or position.'),
  (2, 'mutate', 'Creating or transforming columns.'),
  (3, 'arrange', 'Sorting rows by one or more columns.'),
  (4, 'summarize', 'Reducing groups of rows to summary statistics.'),
  (5, 'group_by', 'Splitting a table into groups so later verbs operate within each group.'),
  (6, 'pipe', 'An operator that passes the left-hand result into the next function, written %>% or |>. '),
  (7, 'join', 'Combining two tables by matching key columns.'),
  (8, 'inner join', 'A join that keeps only rows with matches in both tables.'),
  (9, 'left join', 'A join that keeps all rows from the left table and matching rows from the right table.'),
  (10, 'key', 'A column or set of columns used to identify rows for matching.'),
  (11, 'dplyr', 'A package of table verbs for filtering, transforming, grouping, and joining.'),
  (12, 'tidyr', 'A package for pivoting, separating, and otherwise tidying data.'),
  (13, 'window function', 'A computation such as rank or lag that uses a group of rows but returns one value per row.'),
  (14, 'split-apply-combine', 'A pattern that divides data into groups, computes on each group, and reassembles the results.')
) AS c(pos, front, back)
WHERE d.slug = 'stat133';

-- =====================================================================
-- 5. Visualization
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'viz'
CROSS JOIN (VALUES
  (0, 'grammar of graphics', 'A layered description of a plot: data, aesthetics, geoms, scales, and facets.'),
  (1, 'ggplot2', 'An R package that implements the grammar of graphics.'),
  (2, 'aesthetic mapping', 'A link from a variable to a visual property such as x, y, color, or size.'),
  (3, 'geom', 'A geometric layer such as points, lines, bars, or boxplots.'),
  (4, 'scatterplot', 'A plot of two numeric variables as points, used to inspect association.'),
  (5, 'histogram', 'A plot of a numeric variable binned into intervals, showing distribution shape.'),
  (6, 'boxplot', 'A display of median, quartiles, and outliers for a numeric variable, often by group.'),
  (7, 'bar chart', 'A plot of counts or summaries for categorical groups.'),
  (8, 'facet', 'Small multiples that repeat a plot across levels of a conditioning variable.'),
  (9, 'scale', 'A mapping from data values to visual values, including axes, colors, and legends.'),
  (10, 'overplotting', 'Points covering one another so density is hard to see; reduced by transparency or binning.'),
  (11, 'log scale', 'An axis transformation that spreads multiplicative differences evenly.'),
  (12, 'chartjunk', 'Decorative elements that do not encode data and can obscure the comparison.'),
  (13, 'small multiple', 'A repeated graphic with the same scales, used to compare subsets.'),
  (14, 'exploratory plot', 'A graphic made to discover structure, outliers, and data problems before modeling.')
) AS c(pos, front, back)
WHERE d.slug = 'stat133';

-- =====================================================================
-- 6. Functions and Iteration
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'functions'
CROSS JOIN (VALUES
  (0, 'function', 'A reusable block of code with arguments and a return value.'),
  (1, 'argument', 'An input passed to a function.'),
  (2, 'default argument', 'A value used when the caller does not supply that argument.'),
  (3, 'return value', 'The object produced by a function; in R it is the last evaluated expression unless return() is used.'),
  (4, 'scope', 'The region of code where a name is visible; R looks up names in nested environments.'),
  (5, 'if statement', 'A control structure that runs code only when a condition is TRUE.'),
  (6, 'for loop', 'A control structure that repeats a block once for each element of a sequence.'),
  (7, 'while loop', 'A control structure that repeats while a condition remains TRUE.'),
  (8, 'apply family', 'Functions such as lapply, sapply, and apply that iterate over lists, vectors, or array margins.'),
  (9, 'lapply', 'A function that applies another function to each element of a list or vector and returns a list.'),
  (10, 'vectorization', 'Replacing an explicit loop with a whole-object operation, often faster and clearer in R.'),
  (11, 'anonymous function', 'A function defined inline without being assigned a name.'),
  (12, 'error', 'A condition that stops evaluation, such as a missing argument or invalid type.'),
  (13, 'warning', 'A condition that reports a problem but allows evaluation to continue.'),
  (14, 'traceback', 'A display of the call stack used to locate where an error occurred.')
) AS c(pos, front, back)
WHERE d.slug = 'stat133';

-- =====================================================================
-- 7. Databases and Tabular Storage
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'databases'
CROSS JOIN (VALUES
  (0, 'database', 'An organized collection of data designed for reliable storage and query.'),
  (1, 'relational table', 'A set of rows with named columns, the basic unit of a relational database.'),
  (2, 'SQL', 'A language for defining, querying, and updating relational data.'),
  (3, 'SQL SELECT clause', 'The SQL clause that chooses columns or expressions to return.'),
  (4, 'WHERE', 'The SQL clause that filters rows by a condition.'),
  (5, 'GROUP BY', 'The SQL clause that aggregates rows sharing the same key values.'),
  (6, 'ORDER BY', 'The SQL clause that sorts the result of a query.'),
  (7, 'primary key', 'A column or set of columns that uniquely identifies each row.'),
  (8, 'foreign key', 'A column that references a key in another table and enforces a relationship.'),
  (9, 'SQL join', 'A query that combines rows from two tables using a matching condition.'),
  (10, 'aggregation', 'A summary such as COUNT, SUM, AVG, MIN, or MAX computed over a group of rows.'),
  (11, 'schema', 'The definition of tables, columns, types, and constraints in a database.'),
  (12, 'SQLite', 'A lightweight file-based relational database often used from R for local analysis.'),
  (13, 'dplyr backend', 'A translation layer that can run table verbs against a database instead of in-memory frames.'),
  (14, 'query plan', 'The database strategy for executing a query, affected by indexes and join order.')
) AS c(pos, front, back)
WHERE d.slug = 'stat133';

-- =====================================================================
-- 8. Simulation and Resampling
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'simulation'
CROSS JOIN (VALUES
  (0, 'pseudorandom number', 'A deterministic sequence that mimics randomness, started from a seed.'),
  (1, 'set.seed', 'A function that fixes the random-number generator so a simulation can be reproduced.'),
  (2, 'sample', 'Drawing elements from a vector, with or without replacement.'),
  (3, 'Monte Carlo method', 'Estimating a quantity by repeated random sampling and averaging.'),
  (4, 'simulation study', 'Generating data from a known model to check a method''s behavior.'),
  (5, 'bootstrap', 'Resampling observations with replacement to approximate a sampling distribution.'),
  (6, 'bootstrap replicate', 'One statistic computed from a bootstrap resample.'),
  (7, 'permutation test', 'A test that shuffles group labels to build a null distribution of a statistic.'),
  (8, 'with replacement', 'Sampling in which an item can be drawn more than once.'),
  (9, 'without replacement', 'Sampling in which each item can be drawn at most once.'),
  (10, 'law of large numbers', 'Sample averages approach the expected value as the number of independent draws grows.'),
  (11, 'standard error', 'The standard deviation of a sampling distribution, often estimated by simulation or formula.'),
  (12, 'coverage', 'The long-run fraction of simulated intervals that contain the true parameter.'),
  (13, 'bias', 'The difference between the expected value of an estimator and the true parameter.'),
  (14, 'reproducible simulation', 'A random experiment whose seed, code, and inputs are recorded so results can be regenerated.')
) AS c(pos, front, back)
WHERE d.slug = 'stat133';

-- =====================================================================
-- 9. Statistical Learning Introduction
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'learning'
CROSS JOIN (VALUES
  (0, 'statistical learning', 'Using data to estimate a function that predicts an outcome or describes structure.'),
  (1, 'supervised learning', 'Learning a mapping from predictors to a labeled response.'),
  (2, 'unsupervised learning', 'Finding structure such as clusters or principal components without a response label.'),
  (3, 'response', 'The outcome variable a supervised model tries to predict.'),
  (4, 'predictor', 'An input variable used to explain or predict the response.'),
  (5, 'training set', 'The data used to fit a model.'),
  (6, 'test set', 'Held-out data used to estimate how a fitted model performs on new cases.'),
  (7, 'overfitting', 'Fitting noise in the training data so that test performance is worse than training performance.'),
  (8, 'cross-validation', 'Repeatedly splitting data into fit and assessment folds to estimate prediction error.'),
  (9, 'linear regression', 'A model that predicts a numeric response as a linear combination of predictors.'),
  (10, 'classification', 'Predicting a categorical response.'),
  (11, 'k-nearest neighbors', 'A method that predicts from the labels or values of the closest training points.'),
  (12, 'clustering', 'Grouping observations so that members of a group are more similar to each other than to other groups.'),
  (13, 'principal component analysis', 'A rotation that finds orthogonal directions of maximum variance.'),
  (14, 'model validation', 'Checking assumptions, residuals, and out-of-sample error before trusting a fitted model.')
) AS c(pos, front, back)
WHERE d.slug = 'stat133';

-- =====================================================================
-- 10. Reproducible Reporting
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'reporting'
CROSS JOIN (VALUES
  (0, 'script', 'A text file of commands that can be run from start to finish.'),
  (1, 'reproducible analysis', 'An analysis whose data, code, and environment can regenerate the reported results.'),
  (2, 'R Markdown', 'A document format that mixes narrative text with executable R code chunks.'),
  (3, 'Quarto', 'A publishing system for computational documents, similar in purpose to R Markdown.'),
  (4, 'code chunk', 'A block of executable code inside a computational document.'),
  (5, 'knitr', 'A tool that runs code chunks and weaves their output into a report.'),
  (6, 'session info', 'A record of R version and loaded packages, useful for reproducing an analysis.'),
  (7, 'figure caption', 'Text that explains what a plot shows, including units and sample.'),
  (8, 'significant digits', 'The precision reported for a numerical result, chosen to match measurement and estimation error.'),
  (9, 'table of estimates', 'A summary that reports fitted values, standard errors, and intervals in a readable layout.'),
  (10, 'version control', 'A system such as Git that records changes to code and documents over time.'),
  (11, 'project directory', 'A folder that keeps data, scripts, and outputs of one analysis together.'),
  (12, 'relative path', 'A file location specified from the project directory rather than from the machine root.'),
  (13, 'literate programming', 'Writing code and explanation together so the analysis can be read as a document.'),
  (14, 'presentation of results', 'Communicating methods, uncertainty, and limitations so a reader can judge the evidence.')
) AS c(pos, front, back)
WHERE d.slug = 'stat133';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'stat133';
