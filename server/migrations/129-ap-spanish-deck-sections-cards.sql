-- Migration 129: AP Spanish Language full deck. Communication modes, grammar, vocabulary themes, and cultural products, practices, and perspectives.
-- Catalog class id hs-ap:ap_span:ap26, slug ap-spanish.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'hs-ap:ap_span:ap26',
  'high-school-ap',
  'AP Spanish',
  'AP Spanish Language and Culture',
  'ap26',
  'Language'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'hs-ap:ap_span:ap26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'hs-ap:ap_span:ap26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'ap-spanish',
  'AP Spanish Language',
  'Interpersonal, interpretive, and presentational communication in Spanish',
  'hs-ap:ap_span:ap26',
  'system',
  true,
  '🌍',
  0
)
ON CONFLICT (slug) DO UPDATE SET
  title       = EXCLUDED.title,
  description = EXCLUDED.description,
  class_id    = EXCLUDED.class_id,
  cover_emoji = EXCLUDED.cover_emoji;

DELETE FROM public.saved_tidbits
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'ap-spanish');

DELETE FROM public.tidbits
WHERE category_id = 'ap-spanish';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-spanish');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-spanish');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('modes', 'Communication Modes', 'Interpretive, interpersonal, and presentational skills', 0),
  ('present', 'Present Tense and Core Verbs', 'Regular, stem-changing, and high-frequency verbs', 1),
  ('past', 'Past Tenses', 'Preterite, imperfect, and perfect forms', 2),
  ('future-cond', 'Future, Conditional, and Commands', 'Talking about later time, hypotheticals, and requests', 3),
  ('subj', 'Subjunctive Mood', 'Doubt, emotion, influence, and unreality', 4),
  ('pronouns', 'Pronouns, Por/Para, and Comparisons', 'Object pronouns, prepositions, and comparisons', 5),
  ('themes', 'Thematic Vocabulary', 'Families, communities, science, beauty, and global challenges', 6),
  ('culture', 'Cultural Products, Practices, and Perspectives', 'Connecting language to Spanish-speaking cultures', 7),
  ('writing-speak', 'Presentational and Interpersonal Tasks', 'Email, essay, conversation, and cultural comparison', 8),
  ('span-skills', 'Exam Strategies and Accuracy', 'Listening, reading, and self-correction', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'ap-spanish'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Communication Modes
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'modes'
CROSS JOIN (VALUES
  (0, 'interpretive communication', 'Understanding spoken, written, or visual Spanish.'),
  (1, 'interpersonal communication', 'Two-way spoken or written exchange, such as conversation or email.'),
  (2, 'presentational communication', 'One-way speaking or writing for an audience.'),
  (3, 'main idea', 'The central point of a text or audio source.'),
  (4, 'supporting detail', 'Information that develops or illustrates the main idea.'),
  (5, 'inference', 'A conclusion drawn from clues rather than stated directly.'),
  (6, 'tone in a source', 'The speaker''s or writer''s attitude, inferred from word choice and delivery.'),
  (7, 'register', 'The level of formality, such as tu versus usted.'),
  (8, 'cognate', 'A word similar in form and meaning across languages, such as familia and family.'),
  (9, 'false cognate', 'A word that looks like an English word but has a different meaning, such as exito meaning success.'),
  (10, 'context clue', 'Using surrounding words to guess an unknown word''s meaning.'),
  (11, 'skimming', 'Reading quickly for the gist.'),
  (12, 'scanning', 'Reading quickly to find specific information.'),
  (13, 'note-taking', 'Recording key points while listening or reading.'),
  (14, 'circumlocution', 'Describing a word you do not know instead of switching to English.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-spanish';

-- =====================================================================
-- 2. Present Tense and Core Verbs
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'present'
CROSS JOIN (VALUES
  (0, 'present tense', 'A tense used for current actions, habits, and general truths.'),
  (1, '-ar verb', 'A verb whose infinitive ends in -ar, such as hablar.'),
  (2, '-er verb', 'A verb whose infinitive ends in -er, such as comer.'),
  (3, '-ir verb', 'A verb whose infinitive ends in -ir, such as vivir.'),
  (4, 'stem-changing verb', 'A verb whose stem vowel changes in some present forms, such as pensar to pienso.'),
  (5, 'yo-go verb', 'A verb with an irregular yo form ending in -go, such as tengo or hago.'),
  (6, 'ser', 'A verb meaning to be, used for identity, origin, and essential traits.'),
  (7, 'estar', 'A verb meaning to be, used for location, condition, and progressive tenses.'),
  (8, 'hay', 'There is or there are, from haber.'),
  (9, 'gustar construction', 'A structure in which the thing liked is the subject, as in me gusta la musica.'),
  (10, 'reflexive verb', 'A verb used with a reflexive pronoun, such as levantarse.'),
  (11, 'ir a + infinitive', 'A near-future construction meaning going to do something.'),
  (12, 'tener que + infinitive', 'A construction meaning to have to do something.'),
  (13, 'acabar de + infinitive', 'A construction meaning to have just done something.'),
  (14, 'saber vs conocer', 'Saber is knowing facts or how to do something; conocer is being acquainted with people or places.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-spanish';

-- =====================================================================
-- 3. Past Tenses
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'past'
CROSS JOIN (VALUES
  (0, 'preterite', 'A past tense for completed actions and events.'),
  (1, 'imperfect', 'A past tense for ongoing, habitual, or descriptive past situations.'),
  (2, 'preterite vs imperfect', 'Preterite advances the story; imperfect sets the scene or describes background.'),
  (3, 'irregular preterite', 'Forms such as fui, hice, tuve, and dije.'),
  (4, 'stem-changing preterite', 'Changes such as pedir to pidio in third-person preterite.'),
  (5, 'present perfect', 'Haber in the present plus a past participle, for actions connected to the present.'),
  (6, 'past participle', 'A form such as hablado, comido, or escrito.'),
  (7, 'irregular participle', 'Forms such as hecho, dicho, visto, and puesto.'),
  (8, 'pluperfect', 'Habia plus a past participle, for an action completed before another past action.'),
  (9, 'hace + time', 'A construction meaning ago, as in hace dos anos.'),
  (10, 'ya', 'Already, often used with perfect tenses.'),
  (11, 'todavia no', 'Not yet.'),
  (12, 'mientras', 'While, often used with the imperfect.'),
  (13, 'de repente', 'Suddenly, often introducing a preterite action.'),
  (14, 'narrative past', 'Using imperfect for background and preterite for sequenced events.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-spanish';

-- =====================================================================
-- 4. Future, Conditional, and Commands
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'future-cond'
CROSS JOIN (VALUES
  (0, 'future tense', 'A tense formed by adding endings to the infinitive, such as hablare.'),
  (1, 'irregular future stem', 'Stems such as tendr-, podr-, and har-.'),
  (2, 'conditional', 'A mood for hypothetical results, polite requests, or future-in-the-past, such as hablaria.'),
  (3, 'si clause with present', 'Si + present, then present or future, for real conditions.'),
  (4, 'si clause with imperfect subjunctive', 'Si + imperfect subjunctive, then conditional, for contrary-to-fact conditions.'),
  (5, 'tu command affirmative', 'Usually the third-person present form, such as habla.'),
  (6, 'tu command negative', 'No plus the present subjunctive, such as no hables.'),
  (7, 'usted command', 'The present subjunctive form, such as hable or no hable.'),
  (8, 'nosotros command', 'A form meaning let''s, such as hablemos.'),
  (9, 'vosotros command', 'In Spain, an affirmative form ending in -d, such as hablad.'),
  (10, 'pronoun placement with commands', 'Attach pronouns to affirmative commands; place them before negative commands.'),
  (11, 'por favor', 'Please, a politeness marker.'),
  (12, 'quisiera', 'I would like, a polite conditional form.'),
  (13, 'deberias', 'You should, a conditional of deber used for advice.'),
  (14, 'future of probability', 'Using the future tense to express conjecture about the present, such as seran las tres.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-spanish';

-- =====================================================================
-- 5. Subjunctive Mood
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'subj'
CROSS JOIN (VALUES
  (0, 'subjunctive', 'A mood used for subjectivity, uncertainty, emotion, and non-factual situations.'),
  (1, 'present subjunctive formation', 'Drop the -o of the yo form and add opposite-vowel endings.'),
  (2, 'WEIRDO triggers', 'Wishes, emotions, impersonal expressions, recommendations, doubt, and ojala.'),
  (3, 'impersonal expression', 'A phrase such as es necesario que that often triggers the subjunctive.'),
  (4, 'doubt expression', 'A phrase such as dudo que that triggers the subjunctive.'),
  (5, 'certainty expression', 'A phrase such as es cierto que that takes the indicative.'),
  (6, 'ojala', 'A expression meaning hopefully or if only, followed by the subjunctive.'),
  (7, 'adverbial conjunction of purpose', 'A conjunction such as para que that requires the subjunctive.'),
  (8, 'cuando with future meaning', 'Cuando plus subjunctive when the action has not yet happened.'),
  (9, 'imperfect subjunctive', 'A past subjunctive formed from the ellos preterite, such as hablara.'),
  (10, 'si yo fuera', 'If I were, a common imperfect-subjunctive pattern.'),
  (11, 'como si', 'As if, followed by the imperfect subjunctive.'),
  (12, 'present perfect subjunctive', 'Haya plus a past participle.'),
  (13, 'sequence of tenses', 'Matching subjunctive tense to the tense of the main clause.'),
  (14, 'indicative vs subjunctive', 'Indicative reports facts; subjunctive expresses the speaker''s stance toward non-facts.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-spanish';

-- =====================================================================
-- 6. Pronouns, Por/Para, and Comparisons
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'pronouns'
CROSS JOIN (VALUES
  (0, 'direct object pronoun', 'A pronoun such as lo, la, los, or las that replaces a direct object.'),
  (1, 'indirect object pronoun', 'A pronoun such as le or les that indicates to whom or for whom.'),
  (2, 'double object pronouns', 'When both appear, the indirect pronoun comes first, and le becomes se before lo/la.'),
  (3, 'gustar-type verb', 'A verb such as encantar or doler used with indirect object pronouns.'),
  (4, 'prepositional pronoun', 'A pronoun used after a preposition, such as mi, ti, or el.'),
  (5, 'por', 'A preposition often meaning for, by, through, or because of, used for cause, exchange, and duration.'),
  (6, 'para', 'A preposition often meaning for or in order to, used for purpose, destination, and recipient.'),
  (7, 'por vs para', 'Por often explains motive or means; para often explains goal or intended use.'),
  (8, 'comparative', 'Mas or menos plus adjective plus que.'),
  (9, 'superlative', 'El or la mas plus adjective.'),
  (10, 'tan...como', 'As ... as, for equality.'),
  (11, 'tanto...como', 'As much ... as.'),
  (12, 'mejor and peor', 'Irregular comparatives for better and worse.'),
  (13, 'demonstrative', 'Este, ese, or aquel, indicating relative distance.'),
  (14, 'possessive adjective', 'Mi, tu, su, nuestro, and related forms.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-spanish';

-- =====================================================================
-- 7. Thematic Vocabulary
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'themes'
CROSS JOIN (VALUES
  (0, 'la familia y las comunidades', 'The theme of families, traditions, and community life.'),
  (1, 'la ciencia y la tecnologia', 'The theme of scientific innovation, access, and ethics.'),
  (2, 'la belleza y la estetica', 'The theme of beauty, art, and aesthetic values.'),
  (3, 'la vida contemporanea', 'The theme of education, work, leisure, and daily life.'),
  (4, 'los desafios mundiales', 'The theme of environment, health, population, and human rights.'),
  (5, 'las identidades personales y publicas', 'The theme of identity, language, beliefs, and self-image.'),
  (6, 'el medio ambiente', 'The environment, including conservation and pollution.'),
  (7, 'los derechos humanos', 'Human rights.'),
  (8, 'la inmigracion', 'Immigration, including motives and experiences of migrants.'),
  (9, 'el desempleo', 'Unemployment.'),
  (10, 'la salud publica', 'Public health.'),
  (11, 'las redes sociales', 'Social media networks.'),
  (12, 'el patrimonio cultural', 'Cultural heritage.'),
  (13, 'la desigualdad', 'Inequality.'),
  (14, 'el voluntariado', 'Volunteering and community service.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-spanish';

-- =====================================================================
-- 8. Cultural Products, Practices, and Perspectives
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'culture'
CROSS JOIN (VALUES
  (0, 'producto cultural', 'A tangible or intangible cultural item, such as a song, dish, or monument.'),
  (1, 'practica cultural', 'A pattern of behavior, such as a holiday custom or greeting.'),
  (2, 'perspectiva cultural', 'The values and beliefs behind a product or practice.'),
  (3, 'comparacion cultural', 'Comparing a practice in a Spanish-speaking community with one''s own community.'),
  (4, 'el espanol en el mundo', 'Spanish as a global language spoken across many countries.'),
  (5, 'variedad dialectal', 'Regional differences in pronunciation, vocabulary, and grammar.'),
  (6, 'vosotros', 'The informal plural you used widely in Spain.'),
  (7, 'ustedes', 'The plural you used for formal address, and for all plural you in Latin America.'),
  (8, 'voseo', 'The use of vos instead of tu in parts of Latin America.'),
  (9, 'la sobremesa', 'The custom of lingering in conversation after a meal.'),
  (10, 'el Dia de los Muertos', 'A Mexican tradition honoring deceased loved ones.'),
  (11, 'el mate', 'A shared infusion central to social life in parts of South America.'),
  (12, 'el flamenco', 'An Andalusian art form combining song, dance, and guitar.'),
  (13, 'las lenguas indigenas', 'Indigenous languages that coexist with Spanish in many countries.'),
  (14, 'la diversidad del mundo hispano', 'The cultural, racial, and linguistic diversity of Spanish-speaking communities.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-spanish';

-- =====================================================================
-- 9. Presentational and Interpersonal Tasks
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'writing-speak'
CROSS JOIN (VALUES
  (0, 'correo electronico formal', 'A formal email with greeting, body, and closing such as Atentamente.'),
  (1, 'saludo formal', 'A formal greeting such as Estimado senor or Estimada senora.'),
  (2, 'despedida formal', 'A formal closing such as Cordialmente.'),
  (3, 'ensayo argumentativo', 'An essay that defends a position with evidence from sources.'),
  (4, 'introduccion de un ensayo', 'An opening that presents the topic and thesis.'),
  (5, 'conclusion de un ensayo', 'A closing that restates the position and leaves a final thought.'),
  (6, 'conector', 'A linking word such as ademas, sin embargo, or por lo tanto.'),
  (7, 'cita de una fuente', 'Integrating information from an audio or print source.'),
  (8, 'comparacion cultural oral', 'A spoken comparison of cultural products, practices, and perspectives.'),
  (9, 'conversacion simulada', 'A role-play conversation that requires responding to prompts naturally.'),
  (10, 'pedir clarificacion', 'Asking for repetition or explanation, such as Puede repetir?'),
  (11, 'expresar opinion', 'Phrases such as creo que, me parece que, or en mi opinion.'),
  (12, 'estar de acuerdo', 'To agree.'),
  (13, 'no estar de acuerdo', 'To disagree, often softened with no estoy seguro or entiendo tu punto.'),
  (14, 'mantener la conversacion', 'Using follow-up questions and reactions to keep an exchange going.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-spanish';

-- =====================================================================
-- 10. Exam Strategies and Accuracy
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'span-skills'
CROSS JOIN (VALUES
  (0, 'audio source strategy', 'Reading questions first, then listening for main ideas and key details.'),
  (1, 'print source strategy', 'Identifying genre, audience, and purpose before answering questions.'),
  (2, 'combined sources', 'Using both an audio and a print source in a synthesis essay.'),
  (3, 'tiempo verbal consistente', 'Keeping verb tenses consistent with the time frame of the task.'),
  (4, 'concordancia', 'Agreement of gender and number between nouns, articles, and adjectives.'),
  (5, 'acento ortografico', 'A written accent that can change meaning or mark stress.'),
  (6, 'tilde diacritica', 'An accent that distinguishes words such as tu and tú, or el and él.'),
  (7, 'ortografia', 'Correct spelling, including silent h and b/v distinctions.'),
  (8, 'evitar el spanglish', 'Staying in Spanish rather than inserting English words.'),
  (9, 'variedad de vocabulario', 'Using precise, varied vocabulary rather than repeating the same words.'),
  (10, 'variedad de estructuras', 'Using a range of tenses, clauses, and connectors.'),
  (11, 'autocorreccion', 'Noticing and repairing one''s own errors while speaking or writing.'),
  (12, 'fluidez', 'Speaking smoothly with appropriate pace and fewer long pauses.'),
  (13, 'pronunciacion', 'Clear pronunciation, including rolled r and vowel sounds.'),
  (14, 'registro apropiado', 'Choosing tu or usted and formal or informal language to match the situation.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-spanish';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'ap-spanish';
