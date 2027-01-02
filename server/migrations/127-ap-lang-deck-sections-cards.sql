-- Migration 127: AP English Language full deck. Rhetoric, argument, synthesis, style, and evidence.
-- Catalog class id hs-ap:ap_eng_lang:ap26, slug ap-lang.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'hs-ap:ap_eng_lang:ap26',
  'high-school-ap',
  'AP Lang',
  'AP English Language and Composition',
  'ap26',
  'English'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'hs-ap:ap_eng_lang:ap26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'hs-ap:ap_eng_lang:ap26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'ap-lang',
  'AP English Language',
  'Rhetorical analysis, argument, and synthesis writing',
  'hs-ap:ap_eng_lang:ap26',
  'system',
  true,
  '📚',
  0
)
ON CONFLICT (slug) DO UPDATE SET
  title       = EXCLUDED.title,
  description = EXCLUDED.description,
  class_id    = EXCLUDED.class_id,
  cover_emoji = EXCLUDED.cover_emoji;

DELETE FROM public.saved_tidbits
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'ap-lang');

DELETE FROM public.tidbits
WHERE category_id = 'ap-lang';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-lang');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-lang');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('rhetoric', 'Rhetorical Situation', 'Speaker, audience, purpose, context, and exigence', 0),
  ('appeals', 'Appeals and Persuasion', 'Ethos, pathos, logos, and related strategies', 1),
  ('claims', 'Claims, Evidence, and Reasoning', 'Argument structure and logical support', 2),
  ('fallacies', 'Logical Fallacies', 'Common errors in reasoning', 3),
  ('org', 'Organization and Structure', 'Introductions, arrangement, and cohesion', 4),
  ('style', 'Style and Diction', 'Word choice, syntax, and figurative language', 5),
  ('synth', 'Synthesis', 'Using multiple sources to build an argument', 6),
  ('genre', 'Genre, Mode, and Media', 'Narrative, exposition, argument, and visual texts', 7),
  ('revision', 'Revision and Editing', 'Clarity, precision, and correctness', 8),
  ('lang-skills', 'Exam Skills for Rhetorical Reading and Writing', 'Multiple choice, FRQs, and commentary', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'ap-lang'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Rhetorical Situation
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'rhetoric'
CROSS JOIN (VALUES
  (0, 'rhetoric', 'The art of using language to persuade, inform, or move an audience.'),
  (1, 'rhetorical situation', 'The context in which a text is produced, including speaker, audience, purpose, and occasion.'),
  (2, 'speaker', 'The person or persona whose voice presents the text.'),
  (3, 'audience', 'The intended or actual readers or listeners of a text.'),
  (4, 'purpose', 'What the speaker aims to accomplish with the text.'),
  (5, 'context', 'The historical, cultural, or situational circumstances surrounding a text.'),
  (6, 'exigence', 'The problem or occasion that calls a text into being.'),
  (7, 'persona', 'The constructed identity a speaker adopts in a text.'),
  (8, 'tone', 'The speaker''s attitude toward the subject or audience.'),
  (9, 'mood', 'The emotional atmosphere a text creates for the audience.'),
  (10, 'kairos', 'The opportune moment or timeliness of a rhetorical act.'),
  (11, 'constraint', 'A limit on the speaker, such as time, genre, or audience beliefs.'),
  (12, 'occasion', 'The specific event or setting that prompts a text.'),
  (13, 'stance', 'The speaker''s position or attitude toward the issue.'),
  (14, 'rhetorical analysis', 'Examining how a text uses language and structure to achieve a purpose.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-lang';

-- =====================================================================
-- 2. Appeals and Persuasion
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'appeals'
CROSS JOIN (VALUES
  (0, 'ethos', 'An appeal based on the speaker''s credibility or character.'),
  (1, 'pathos', 'An appeal to the audience''s emotions.'),
  (2, 'logos', 'An appeal to logic, evidence, and reasoning.'),
  (3, 'credibility', 'The audience''s trust in the speaker''s knowledge, honesty, or goodwill.'),
  (4, 'goodwill', 'The audience''s sense that the speaker has their interests in mind.'),
  (5, 'emotional appeal', 'Language or imagery intended to evoke feelings that support a claim.'),
  (6, 'logical appeal', 'Reasoning that connects evidence to a conclusion.'),
  (7, 'concession', 'Admitting a point on the other side to appear fair and strengthen credibility.'),
  (8, 'counterargument', 'An opposing claim that a writer addresses or refutes.'),
  (9, 'rebuttal', 'A response that challenges a counterargument.'),
  (10, 'bandwagon', 'An appeal suggesting that one should join because many others have.'),
  (11, 'fear appeal', 'An emotional strategy that motivates by highlighting danger.'),
  (12, 'loaded language', 'Word choice with strong emotional connotations.'),
  (13, 'humor as strategy', 'Using wit to disarm, entertain, or critique.'),
  (14, 'call to action', 'A closing move that urges the audience to do something.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-lang';

-- =====================================================================
-- 3. Claims, Evidence, and Reasoning
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'claims'
CROSS JOIN (VALUES
  (0, 'claim', 'A debatable statement that an argument seeks to support.'),
  (1, 'claim of fact', 'A claim that something is or is not the case.'),
  (2, 'claim of value', 'A claim that something is good, bad, right, or wrong.'),
  (3, 'claim of policy', 'A claim that a certain action should or should not be taken.'),
  (4, 'evidence', 'Facts, examples, statistics, testimony, or anecdotes that support a claim.'),
  (5, 'anecdote', 'A brief story used as evidence or illustration.'),
  (6, 'statistic', 'A numerical fact used to support a claim.'),
  (7, 'expert testimony', 'Evidence from a knowledgeable authority.'),
  (8, 'warrant', 'The reasoning that links evidence to a claim.'),
  (9, 'qualifier', 'Language that limits the scope of a claim, such as often or in many cases.'),
  (10, 'thesis', 'The central claim of an argument.'),
  (11, 'line of reasoning', 'The logical sequence of claims that develops a thesis.'),
  (12, 'commentary', 'The writer''s explanation of how evidence supports the claim.'),
  (13, 'assumption', 'An unstated belief that an argument relies on.'),
  (14, 'logical fallacy', 'A flaw in reasoning that weakens an argument.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-lang';

-- =====================================================================
-- 4. Logical Fallacies
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'fallacies'
CROSS JOIN (VALUES
  (0, 'ad hominem', 'Attacking the person rather than the argument.'),
  (1, 'straw man', 'Misrepresenting an opponent''s position to make it easier to attack.'),
  (2, 'false dilemma', 'Presenting only two options when more exist.'),
  (3, 'hasty generalization', 'Drawing a broad conclusion from too little evidence.'),
  (4, 'post hoc', 'Assuming that because one event followed another, the first caused the second.'),
  (5, 'slippery slope', 'Claiming that one step will inevitably lead to extreme consequences.'),
  (6, 'circular reasoning', 'Using the claim itself as evidence for the claim.'),
  (7, 'red herring', 'Introducing an irrelevant issue to distract from the real one.'),
  (8, 'appeal to authority fallacy', 'Citing an authority who is not qualified on the issue.'),
  (9, 'equivocation', 'Using a word in two different senses to mislead.'),
  (10, 'tu quoque', 'Dismissing criticism by accusing the critic of the same fault.'),
  (11, 'false analogy', 'Comparing two things that are not similar in relevant ways.'),
  (12, 'cherry-picking', 'Selecting only evidence that supports a claim and ignoring contrary evidence.'),
  (13, 'appeal to tradition', 'Arguing that something is right because it has long been done.'),
  (14, 'non sequitur', 'A conclusion that does not logically follow from the premises.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-lang';

-- =====================================================================
-- 5. Organization and Structure
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'org'
CROSS JOIN (VALUES
  (0, 'introduction', 'The opening that presents the topic, context, and often the thesis.'),
  (1, 'hook', 'An opening device that captures attention.'),
  (2, 'thesis placement', 'A thesis may appear at the beginning, middle, or end depending on purpose.'),
  (3, 'body paragraph', 'A paragraph that develops one part of the line of reasoning.'),
  (4, 'topic sentence', 'A sentence that states the main idea of a paragraph.'),
  (5, 'transition', 'A word or phrase that links ideas, such as however or therefore.'),
  (6, 'coherence', 'The logical flow of ideas within and between sentences.'),
  (7, 'unity', 'Focusing a paragraph or essay on a single controlling idea.'),
  (8, 'chronological order', 'Arranging ideas by time.'),
  (9, 'spatial order', 'Arranging ideas by physical location.'),
  (10, 'order of importance', 'Arranging ideas from least to most important, or the reverse.'),
  (11, 'compare and contrast', 'Organizing by similarities and differences.'),
  (12, 'problem-solution', 'Organizing by presenting a problem and proposing a response.'),
  (13, 'conclusion', 'The ending that reinforces the thesis and leaves a final impression.'),
  (14, 'circular structure', 'Ending by returning to an image, phrase, or idea from the opening.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-lang';

-- =====================================================================
-- 6. Style and Diction
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'style'
CROSS JOIN (VALUES
  (0, 'diction', 'Word choice.'),
  (1, 'connotation', 'The emotional or associative meaning of a word.'),
  (2, 'denotation', 'The dictionary meaning of a word.'),
  (3, 'syntax', 'Sentence structure and word order.'),
  (4, 'periodic sentence', 'A sentence that delays the main clause until the end.'),
  (5, 'loose sentence', 'A sentence that states the main idea first and then adds details.'),
  (6, 'parallelism', 'Repeating grammatical structures for rhythm and emphasis.'),
  (7, 'antithesis', 'Juxtaposing contrasting ideas in balanced structures.'),
  (8, 'anaphora', 'Repeating a word or phrase at the beginning of successive clauses.'),
  (9, 'asyndeton', 'Omitting conjunctions between items in a series.'),
  (10, 'polysyndeton', 'Using many conjunctions in a series.'),
  (11, 'metaphor', 'A comparison that identifies one thing as another.'),
  (12, 'simile', 'A comparison using like or as.'),
  (13, 'irony', 'A contrast between expectation and reality, or between what is said and what is meant.'),
  (14, 'understatement', 'Presenting something as less important than it is.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-lang';

-- =====================================================================
-- 7. Synthesis
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'synth'
CROSS JOIN (VALUES
  (0, 'synthesis', 'Combining ideas from multiple sources to support a position.'),
  (1, 'source', 'A text, image, or data set used as evidence.'),
  (2, 'conversation among sources', 'Showing how sources agree, disagree, or qualify one another.'),
  (3, 'attribution', 'Identifying the source of an idea or quotation.'),
  (4, 'paraphrase', 'Restating a source''s idea in one''s own words.'),
  (5, 'quotation', 'Using a source''s exact words.'),
  (6, 'summary', 'Condensing a source''s main points.'),
  (7, 'integrating evidence', 'Weaving source material into one''s own sentences rather than dropping it in.'),
  (8, 'signal phrase', 'A phrase such as according to that introduces source material.'),
  (9, 'bias in a source', 'A source''s slant that should be considered when using it.'),
  (10, 'credibility of a source', 'How trustworthy and relevant a source is for the claim.'),
  (11, 'qualifying a source', 'Noting limits of a source''s evidence or perspective.'),
  (12, 'original argument', 'A position that is the writer''s own, supported by sources rather than replaced by them.'),
  (13, 'citation', 'A reference that identifies where information came from.'),
  (14, 'plagiarism', 'Presenting someone else''s words or ideas as one''s own.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-lang';

-- =====================================================================
-- 8. Genre, Mode, and Media
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'genre'
CROSS JOIN (VALUES
  (0, 'genre', 'A category of texts with shared conventions, such as essay, speech, or editorial.'),
  (1, 'narrative', 'Writing that tells a story.'),
  (2, 'exposition', 'Writing that explains or informs.'),
  (3, 'argument', 'Writing that defends a claim with reasons and evidence.'),
  (4, 'description', 'Writing that creates a sensory impression of a person, place, or thing.'),
  (5, 'satire', 'Writing that uses humor or irony to criticize.'),
  (6, 'editorial', 'An opinion piece representing a publication''s stance.'),
  (7, 'op-ed', 'An opinion piece by a writer who is not on the editorial board.'),
  (8, 'speech', 'A text composed for oral delivery to a live audience.'),
  (9, 'letter', 'A text addressed to a specific recipient.'),
  (10, 'memoir', 'A first-person account of the writer''s experiences.'),
  (11, 'visual rhetoric', 'Persuasion through images, layout, and design.'),
  (12, 'caption', 'Text that identifies or comments on an image.'),
  (13, 'infographic', 'A visual that combines data, images, and brief text.'),
  (14, 'media literacy', 'The ability to analyze how media construct messages.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-lang';

-- =====================================================================
-- 9. Revision and Editing
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'revision'
CROSS JOIN (VALUES
  (0, 'revision', 'Rethinking content, organization, and argument.'),
  (1, 'editing', 'Improving sentences, word choice, and mechanics.'),
  (2, 'clarity', 'Writing that is easy to understand.'),
  (3, 'concision', 'Expressing ideas without unnecessary words.'),
  (4, 'precision', 'Choosing words that match the intended meaning exactly.'),
  (5, 'voice', 'The distinctive personality or stance that comes through in writing.'),
  (6, 'register', 'The level of formality appropriate to audience and purpose.'),
  (7, 'active voice', 'A sentence in which the subject performs the action.'),
  (8, 'passive voice', 'A sentence in which the subject receives the action.'),
  (9, 'modifier', 'A word or phrase that describes another part of the sentence.'),
  (10, 'dangling modifier', 'A modifier that does not clearly attach to the intended word.'),
  (11, 'pronoun agreement', 'A pronoun matching its antecedent in number and gender.'),
  (12, 'subject-verb agreement', 'A verb matching its subject in number.'),
  (13, 'punctuation for rhetoric', 'Using commas, dashes, or semicolons to control pace and emphasis.'),
  (14, 'proofreading', 'Checking a finished text for remaining errors.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-lang';

-- =====================================================================
-- 10. Exam Skills for Rhetorical Reading and Writing
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'lang-skills'
CROSS JOIN (VALUES
  (0, 'close reading', 'Careful attention to language, structure, and purpose.'),
  (1, 'annotating', 'Marking a text to track claims, shifts, and strategies.'),
  (2, 'shift', 'A change in tone, focus, or strategy within a text.'),
  (3, 'juxtaposition', 'Placing two ideas or images side by side to create meaning.'),
  (4, 'rhetorical question', 'A question asked for effect rather than for an answer.'),
  (5, 'defensible thesis', 'A claim that takes a position and can be supported with evidence.'),
  (6, 'commentary after evidence', 'Explaining why a piece of evidence matters to the claim.'),
  (7, 'complexity', 'Recognizing tensions, qualifications, or multiple perspectives.'),
  (8, 'sophistication', 'Nuanced argument that considers implications or alternative views.'),
  (9, 'timed writing', 'Producing a complete essay under a time limit.'),
  (10, 'planning an essay', 'Briefly outlining claims and evidence before drafting.'),
  (11, 'reading a prompt', 'Identifying the task, the sources, and the required stance or analysis.'),
  (12, 'using all sources', 'In synthesis, drawing on the required number of provided sources.'),
  (13, 'avoiding summary-only', 'Moving beyond restating a text to analyzing how it works or arguing a position.'),
  (14, 'evidence from the passage', 'Quoting or paraphrasing specific language to support analysis.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-lang';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'ap-lang';
