-- Migration 128: AP English Literature full deck. Poetry, prose fiction, drama, literary devices, and interpretation.
-- Catalog class id hs-ap:ap_eng_lit:ap26, slug ap-lit.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'hs-ap:ap_eng_lit:ap26',
  'high-school-ap',
  'AP Lit',
  'AP English Literature and Composition',
  'ap26',
  'English'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'hs-ap:ap_eng_lit:ap26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'hs-ap:ap_eng_lit:ap26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'ap-lit',
  'AP English Literature',
  'Literary analysis, poetry, and prose interpretation',
  'hs-ap:ap_eng_lit:ap26',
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
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'ap-lit');

DELETE FROM public.tidbits
WHERE category_id = 'ap-lit';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-lit');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-lit');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('character', 'Character', 'Characterization, motivation, and change', 0),
  ('plot', 'Plot and Structure', 'Conflict, sequence, and narrative design', 1),
  ('setting', 'Setting and Atmosphere', 'Time, place, and social context', 2),
  ('pov', 'Narration and Point of View', 'Voice, reliability, and perspective', 3),
  ('poetry', 'Poetry: Form and Sound', 'Meter, rhyme, stanza, and poetic forms', 4),
  ('devices', 'Figurative Language and Imagery', 'Metaphor, symbol, and sensory detail', 5),
  ('theme', 'Theme and Interpretation', 'Meaning, tension, and literary argument', 6),
  ('drama', 'Drama', 'Dialogue, stagecraft, and dramatic structure', 7),
  ('prose-style', 'Prose Style and Fiction Techniques', 'Syntax, diction, and narrative craft', 8),
  ('lit-skills', 'Literary Analysis Skills', 'Close reading, evidence, and essays', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'ap-lit'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Character
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'character'
CROSS JOIN (VALUES
  (0, 'character', 'A person, animal, or figure who acts in a literary work.'),
  (1, 'protagonist', 'The central character whose conflict drives the plot.'),
  (2, 'antagonist', 'A character or force that opposes the protagonist.'),
  (3, 'foil', 'A character who contrasts with another to highlight traits.'),
  (4, 'dynamic character', 'A character who changes in a significant way.'),
  (5, 'static character', 'A character who remains essentially the same.'),
  (6, 'flat character', 'A character with few traits, often serving a single function.'),
  (7, 'round character', 'A complex character with multiple traits and contradictions.'),
  (8, 'characterization', 'The methods a writer uses to reveal a character.'),
  (9, 'direct characterization', 'The narrator or speaker explicitly describing a character.'),
  (10, 'indirect characterization', 'Revealing character through speech, action, thoughts, and others'' reactions.'),
  (11, 'motivation', 'The reasons behind a character''s choices.'),
  (12, 'interiority', 'A character''s inner thoughts and feelings.'),
  (13, 'stock character', 'A conventional character type, such as the wise mentor.'),
  (14, 'antihero', 'A protagonist who lacks traditional heroic qualities.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-lit';

-- =====================================================================
-- 2. Plot and Structure
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'plot'
CROSS JOIN (VALUES
  (0, 'plot', 'The sequence of events in a narrative.'),
  (1, 'exposition', 'The opening that introduces setting, characters, and situation.'),
  (2, 'rising action', 'Events that build tension after the inciting incident.'),
  (3, 'climax', 'The turning point of greatest intensity.'),
  (4, 'falling action', 'Events that follow the climax and lead toward resolution.'),
  (5, 'resolution', 'The outcome of the conflict, also called denouement.'),
  (6, 'inciting incident', 'The event that sets the main conflict in motion.'),
  (7, 'conflict', 'A struggle between opposing forces.'),
  (8, 'internal conflict', 'A struggle within a character''s mind.'),
  (9, 'external conflict', 'A struggle between a character and an outside force.'),
  (10, 'in medias res', 'Beginning a story in the middle of the action.'),
  (11, 'flashback', 'A scene that returns to an earlier time.'),
  (12, 'foreshadowing', 'Hints that prepare the reader for later events.'),
  (13, 'subplot', 'A secondary storyline connected to the main plot.'),
  (14, 'frame narrative', 'A story that contains another story within it.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-lit';

-- =====================================================================
-- 3. Setting and Atmosphere
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'setting'
CROSS JOIN (VALUES
  (0, 'setting', 'The time, place, and social environment of a work.'),
  (1, 'historical setting', 'A setting located in a specific past period.'),
  (2, 'atmosphere', 'The emotional mood created by setting and description.'),
  (3, 'local color', 'Details of dialect, customs, and landscape that evoke a region.'),
  (4, 'symbolic setting', 'A setting that stands for an idea, such as a decaying house representing decline.'),
  (5, 'pastoral setting', 'An idealized rural landscape.'),
  (6, 'urban setting', 'A city environment that can suggest anonymity, energy, or inequality.'),
  (7, 'dystopian setting', 'An imagined society marked by oppression or collapse.'),
  (8, 'microcosm', 'A small setting that reflects a larger world.'),
  (9, 'pathetic fallacy', 'Attributing human emotions to nature or weather.'),
  (10, 'social setting', 'The class, customs, and institutions that shape characters'' lives.'),
  (11, 'isolation in setting', 'A remote place that intensifies conflict or self-discovery.'),
  (12, 'threshold setting', 'A liminal place, such as a doorway or border, marking transition.'),
  (13, 'seasonal imagery', 'Using seasons to suggest stages of life or mood.'),
  (14, 'setting as antagonist', 'An environment that actively opposes a character.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-lit';

-- =====================================================================
-- 4. Narration and Point of View
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'pov'
CROSS JOIN (VALUES
  (0, 'narrator', 'The voice that tells a story.'),
  (1, 'first-person narrator', 'A narrator who uses I and participates in the story.'),
  (2, 'third-person limited', 'A narrator outside the story who knows one character''s thoughts.'),
  (3, 'third-person omniscient', 'A narrator who knows the thoughts of multiple characters.'),
  (4, 'objective narration', 'A narrator who reports only observable actions and speech.'),
  (5, 'unreliable narrator', 'A narrator whose account cannot be fully trusted.'),
  (6, 'naive narrator', 'A narrator, often a child, who does not fully understand events.'),
  (7, 'stream of consciousness', 'A style that imitates the flow of a character''s thoughts.'),
  (8, 'free indirect discourse', 'Third-person narration that blends with a character''s voice.'),
  (9, 'speaker of a poem', 'The voice that speaks in a poem, not necessarily the poet.'),
  (10, 'dramatic monologue', 'A poem in which a speaker addresses a silent listener.'),
  (11, 'persona in poetry', 'A speaker whose identity is constructed for the poem.'),
  (12, 'point of view shift', 'A change in narrative perspective that can alter interpretation.'),
  (13, 'distance', 'How close or detached the narration feels from characters.'),
  (14, 'tone of narration', 'The narrator''s attitude toward characters and events.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-lit';

-- =====================================================================
-- 5. Poetry: Form and Sound
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'poetry'
CROSS JOIN (VALUES
  (0, 'line', 'A row of words in a poem, a basic unit of poetic form.'),
  (1, 'stanza', 'A grouped set of lines in a poem.'),
  (2, 'meter', 'The rhythmic pattern of stressed and unstressed syllables.'),
  (3, 'iamb', 'An unstressed syllable followed by a stressed syllable.'),
  (4, 'iambic pentameter', 'A line of five iambs.'),
  (5, 'blank verse', 'Unrhymed iambic pentameter.'),
  (6, 'free verse', 'Poetry without a regular meter or rhyme scheme.'),
  (7, 'rhyme scheme', 'The pattern of end rhymes, labeled with letters.'),
  (8, 'slant rhyme', 'An imperfect rhyme, also called near rhyme.'),
  (9, 'enjambment', 'Continuing a sentence past the end of a line.'),
  (10, 'caesura', 'A pause within a line of poetry.'),
  (11, 'sonnet', 'A 14-line poem, often in iambic pentameter, with a volta.'),
  (12, 'volta', 'The turn or shift in a sonnet.'),
  (13, 'haiku', 'A short poem, traditionally three lines with a seasonal image.'),
  (14, 'ode', 'A lyric poem of praise or meditation.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-lit';

-- =====================================================================
-- 6. Figurative Language and Imagery
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'devices'
CROSS JOIN (VALUES
  (0, 'imagery', 'Language that appeals to the senses.'),
  (1, 'symbol', 'An object, person, or event that suggests a meaning beyond itself.'),
  (2, 'allegory', 'A narrative in which characters and events systematically represent ideas.'),
  (3, 'personification', 'Giving human qualities to a nonhuman thing.'),
  (4, 'apostrophe', 'Addressing an absent person, abstract idea, or inanimate object.'),
  (5, 'hyperbole', 'Deliberate exaggeration.'),
  (6, 'oxymoron', 'Combining contradictory terms, such as deafening silence.'),
  (7, 'paradox', 'A statement that seems contradictory but reveals a truth.'),
  (8, 'allusion', 'A reference to another text, person, or event.'),
  (9, 'motif', 'A recurring image, idea, or situation that develops a theme.'),
  (10, 'conceit', 'An elaborate, surprising metaphor sustained through a passage or poem.'),
  (11, 'synecdoche', 'Using a part to represent the whole, or the whole for a part.'),
  (12, 'metonymy', 'Substituting a closely associated term, such as crown for monarchy.'),
  (13, 'synesthesia', 'Describing one sense in terms of another.'),
  (14, 'ambiguity', 'Language that supports more than one interpretation.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-lit';

-- =====================================================================
-- 7. Theme and Interpretation
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'theme'
CROSS JOIN (VALUES
  (0, 'theme', 'A central idea or insight about life that a work explores.'),
  (1, 'theme vs topic', 'A topic is a subject such as love; a theme is a claim about that subject.'),
  (2, 'universal theme', 'An idea that resonates across cultures and times.'),
  (3, 'ambiguity of theme', 'A work may support more than one thematic reading.'),
  (4, 'tension', 'Opposing forces or meanings that complicate a work.'),
  (5, 'irony of situation', 'An outcome contrary to what characters or readers expect.'),
  (6, 'dramatic irony', 'The audience knows something a character does not.'),
  (7, 'verbal irony', 'Saying one thing while meaning another.'),
  (8, 'satire in literature', 'Using humor, irony, or exaggeration to criticize.'),
  (9, 'tone in literature', 'The author''s or speaker''s attitude toward the subject.'),
  (10, 'didactic work', 'A work intended to teach a moral or lesson.'),
  (11, 'open ending', 'A conclusion that leaves questions unresolved.'),
  (12, 'epiphany', 'A sudden moment of insight for a character.'),
  (13, 'bildungsroman', 'A novel of education or coming of age.'),
  (14, 'literary argument', 'A thesis about how a work''s elements create meaning.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-lit';

-- =====================================================================
-- 8. Drama
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'drama'
CROSS JOIN (VALUES
  (0, 'drama', 'Literature written to be performed.'),
  (1, 'dialogue', 'Conversation between characters.'),
  (2, 'soliloquy', 'A speech in which a character, alone on stage, reveals inner thoughts.'),
  (3, 'aside', 'A remark heard by the audience but not by other characters.'),
  (4, 'stage direction', 'Instructions about setting, movement, or delivery.'),
  (5, 'act', 'A major division of a play.'),
  (6, 'scene', 'A subdivision of an act, often marked by a change of place or time.'),
  (7, 'tragedy', 'A drama in which a protagonist suffers a downfall.'),
  (8, 'comedy', 'A drama that typically ends happily and uses humor.'),
  (9, 'tragic flaw', 'A character weakness that contributes to a tragic downfall.'),
  (10, 'catharsis', 'The purging of pity and fear that Aristotle associated with tragedy.'),
  (11, 'chorus', 'A group that comments on the action, especially in Greek drama.'),
  (12, 'deus ex machina', 'An unexpected intervention that resolves a plot.'),
  (13, 'fourth wall', 'The imaginary barrier between performers and audience.'),
  (14, 'blocking', 'The planned movement of actors on stage.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-lit';

-- =====================================================================
-- 9. Prose Style and Fiction Techniques
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'prose-style'
CROSS JOIN (VALUES
  (0, 'diction in prose', 'Word choice that establishes voice, class, or tone.'),
  (1, 'syntax in prose', 'Sentence patterns that control pace and emphasis.'),
  (2, 'cumulative sentence', 'A sentence that adds modifying details after the main clause.'),
  (3, 'fragment', 'An incomplete sentence used for effect.'),
  (4, 'dialogue tag', 'A phrase such as she said that identifies a speaker.'),
  (5, 'vernacular', 'Everyday speech of a region or group.'),
  (6, 'satiric diction', 'Word choice that mocks or criticizes.'),
  (7, 'understated style', 'A restrained style that leaves emotion implicit.'),
  (8, 'ornate style', 'A highly figurative, elaborate style.'),
  (9, 'pacing', 'The speed at which a narrative moves.'),
  (10, 'summary narration', 'Compressing a long period into a brief account.'),
  (11, 'narrative scene', 'A dramatized moment shown in real time.'),
  (12, 'motif in fiction', 'A recurring detail that accumulates meaning.'),
  (13, 'contrast', 'Placing differences side by side to sharpen meaning.'),
  (14, 'repetition in prose', 'Repeating words or structures for emphasis or rhythm.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-lit';

-- =====================================================================
-- 10. Literary Analysis Skills
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'lit-skills'
CROSS JOIN (VALUES
  (0, 'close reading of literature', 'Analyzing how specific language choices create meaning.'),
  (1, 'textual evidence', 'Quotations or details that support an interpretation.'),
  (2, 'commentary in literary analysis', 'Explaining how evidence supports the claim about the text.'),
  (3, 'defensible interpretation', 'A reading that the text can reasonably support.'),
  (4, 'avoiding plot summary', 'Focusing on analysis rather than retelling events.'),
  (5, 'poetry prompt', 'A task asking how a poem''s elements contribute to meaning or effect.'),
  (6, 'prose fiction prompt', 'A task asking how a passage or work develops character, conflict, or theme.'),
  (7, 'literary argument prompt', 'A task asking for a thesis about a whole work, supported by evidence.'),
  (8, 'complexity in literature essays', 'Acknowledging tensions or alternative readings.'),
  (9, 'title analysis', 'Considering how a title frames interpretation.'),
  (10, 'shift in a poem', 'A change in speaker, tone, or focus that often marks the volta or turn.'),
  (11, 'character arc', 'The trajectory of a character''s change across a work.'),
  (12, 'setting as evidence', 'Using place and time details to support a claim.'),
  (13, 'comparing works', 'Identifying similarities and differences that illuminate meaning.'),
  (14, 'timed literary essay', 'Writing a complete analysis under exam time constraints.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-lit';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'ap-lit';
