-- Migration 095: PHILOS 25A — Ancient Philosophy, full deck. Catalog: Presocratics, Plato, and Aristotle. Cards are terms and claims, not discussion prompts.
-- Catalog class id uc-berkeley:phil25a:fa26, slug phil25a.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'uc-berkeley:phil25a:fa26',
  'uc-berkeley',
  'PHILOS 25A',
  'Ancient Philosophy',
  'fa26',
  'Philosophy'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'uc-berkeley:phil25a:fa26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'uc-berkeley:phil25a:fa26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'phil25a',
  'PHILOS 25A',
  'Ancient Philosophy — Presocratics, Plato, and Aristotle',
  'uc-berkeley:phil25a:fa26',
  'system',
  true,
  '🏛️',
  0
)
ON CONFLICT (slug) DO UPDATE SET
  title       = EXCLUDED.title,
  description = EXCLUDED.description,
  class_id    = EXCLUDED.class_id,
  cover_emoji = EXCLUDED.cover_emoji;

DELETE FROM public.saved_tidbits
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'phil25a');

DELETE FROM public.tidbits
WHERE category_id = 'phil25a';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'phil25a');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'phil25a');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('presocratics', 'Presocratic Origins', 'Milesians, Pythagoras, and the search for a first principle', 0),
  ('change-being', 'Change, Being, and Pluralists', 'Heraclitus, Parmenides, Empedocles, Anaxagoras, and atomists', 1),
  ('socrates', 'Sophists and Socrates', 'Relativism, elenchus, virtue, and the examined life', 2),
  ('early-plato', 'Early Platonic Dialogues', 'Definitions of virtues and the limits of ordinary expertise', 3),
  ('forms', 'Forms, Knowledge, and Recollection', 'Platonic metaphysics of unchanging objects of understanding', 4),
  ('republic-soul', 'Republic: Justice and the Soul', 'The city-soul analogy, tripartition, and the just life', 5),
  ('republic-pol', 'Republic: Education, Politics, and Art', 'Kallipolis, philosophers, and the critique of imitation', 6),
  ('aristotle-nature', 'Aristotle: Logic, Nature, and Causation', 'Categories, four causes, substance, and change', 7),
  ('aristotle-ethics', 'Aristotle: Ethics and Politics', 'Happiness, virtue, practical wisdom, and the polis', 8),
  ('hellenistic', 'Later Reception of Classical Thought', 'Academy, Lyceum, and the afterlife of Plato and Aristotle', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'phil25a'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Presocratic Origins
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'presocratics'
CROSS JOIN (VALUES
  (0, 'Presocratic', 'A Greek thinker before or contemporary with Socrates who sought natural explanations of the cosmos.'),
  (1, 'arche', 'The first principle or originating stuff from which later thinkers tried to explain the world.'),
  (2, 'Thales', 'A Milesian who proposed water as the underlying principle of all things.'),
  (3, 'Anaximander', 'A Milesian who posited the apeiron, the boundless, as the source of the cosmos.'),
  (4, 'apeiron', 'Anaximander''s unlimited or indefinite source, neither a familiar element nor a particular object.'),
  (5, 'Anaximenes', 'A Milesian who identified air as the basic stuff, changing by condensation and rarefaction.'),
  (6, 'Milesian naturalism', 'The attempt to explain the world by a material principle and regular processes rather than myth alone.'),
  (7, 'Pythagoras', 'A thinker associated with number, harmony, the soul, and a disciplined way of life.'),
  (8, 'harmonia', 'A fitting-together or attunement, used by Pythagoreans for musical and cosmic order.'),
  (9, 'kosmos', 'An ordered whole; early Greek inquiry treats the world as intelligible and structured.'),
  (10, 'mythos to logos', 'The shift from traditional stories of gods to reasoned accounts of nature.'),
  (11, 'Xenophanes', 'A critic of anthropomorphic gods who emphasized the limits of human knowledge.'),
  (12, 'doxa', 'Opinion or seeming, often contrasted with secure knowledge.'),
  (13, 'physis', 'Nature, the growing or being of things, a central object of early inquiry.'),
  (14, 'inquiry into causes', 'The early project of asking what things are made of and why they change.')
) AS c(pos, front, back)
WHERE d.slug = 'phil25a';

-- =====================================================================
-- 2. Change, Being, and Pluralists
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'change-being'
CROSS JOIN (VALUES
  (0, 'Heraclitus', 'A thinker of flux and logos who held that the cosmos is an ever-living fire ordered by measure.'),
  (1, 'logos', 'For Heraclitus, the rational account or principle according to which all things happen.'),
  (2, 'unity of opposites', 'Heraclitus''s claim that opposed qualities such as day and night belong to one process.'),
  (3, 'Parmenides', 'A philosopher who argued that what-is is ungenerated, unchanging, and complete, and that not-being cannot be thought.'),
  (4, 'Way of Truth', 'Parmenides''s path that follows what-is and denies coming-to-be, perishing, and void.'),
  (5, 'Way of Seeming', 'Parmenides''s account of mortal opinions about a changing world of appearances.'),
  (6, 'Zeno of Elea', 'A defender of Parmenides whose paradoxes challenge motion and plurality.'),
  (7, 'Achilles paradox', 'Zeno''s argument that a faster runner cannot overtake a slower one if infinitely many distances must be crossed.'),
  (8, 'Empedocles', 'A pluralist who explained change by mixing and separating four roots under Love and Strife.'),
  (9, 'four roots', 'Empedocles''s earth, water, air, and fire, the enduring ingredients of compounds.'),
  (10, 'Anaxagoras', 'A pluralist who held that everything is in everything and that Mind orders the mixture.'),
  (11, 'Nous', 'Anaxagoras''s Mind, an unmixed intelligent cause of cosmic rotation and order.'),
  (12, 'atomism', 'The view of Leucippus and Democritus that reality consists of atoms and void.'),
  (13, 'atom', 'An indivisible body whose shape, order, and position explain perceptible differences.'),
  (14, 'void', 'Empty space, required by atomists so that atoms can move.')
) AS c(pos, front, back)
WHERE d.slug = 'phil25a';

-- =====================================================================
-- 3. Sophists and Socrates
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'socrates'
CROSS JOIN (VALUES
  (0, 'sophist', 'A paid teacher of rhetoric and civic skill in fifth-century Greece.'),
  (1, 'Protagoras', 'A sophist associated with the claim that a human being is the measure of all things.'),
  (2, 'relativism', 'The view that truth or value depends on a person, city, or perspective.'),
  (3, 'Gorgias', 'A sophist and rhetorician who explored the power of speech and skeptical arguments about being.'),
  (4, 'Socrates', 'An Athenian philosopher who questioned fellow citizens about virtue and claimed to know that he did not know.'),
  (5, 'elenchus', 'Socratic cross-examination that tests a definition by drawing out contradictions.'),
  (6, 'aporia', 'A state of puzzlement reached when a proposed account fails.'),
  (7, 'Socratic ignorance', 'The recognition that one lacks the wisdom one might claim, especially about the most important matters.'),
  (8, 'examined life', 'Socrates''s claim that an unexamined life is not worth living for a human being.'),
  (9, 'virtue is knowledge', 'The Socratic thesis that excellence depends on knowing the good.'),
  (10, 'no one errs willingly', 'The claim that wrongdoing comes from ignorance of the good rather than from a clear-eyed choice of evil.'),
  (11, 'care of the soul', 'Socrates''s priority of justice and wisdom over wealth, reputation, or bodily comfort.'),
  (12, 'daimonion', 'The divine sign Socrates said turned him away from certain actions.'),
  (13, 'Apology', 'Plato''s account of Socrates''s defense at trial, including the Delphic oracle story.'),
  (14, 'gadfly', 'Socrates''s image of himself as a stinging critic who awakens the city.')
) AS c(pos, front, back)
WHERE d.slug = 'phil25a';

-- =====================================================================
-- 4. Early Platonic Dialogues
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'early-plato'
CROSS JOIN (VALUES
  (0, 'dialogue form', 'Plato''s dramatic method of philosophy through conversation rather than a treatise.'),
  (1, 'Euthyphro', 'A dialogue that asks whether the pious is loved by the gods because it is pious, or pious because they love it.'),
  (2, 'Euthyphro dilemma', 'The question of whether divine approval constitutes piety or tracks an independent standard.'),
  (3, 'Laches', 'A dialogue that fails to define courage after testing military and endurance accounts.'),
  (4, 'Charmides', 'A dialogue that examines temperance and the idea of knowledge of knowledge.'),
  (5, 'Lysis', 'A dialogue about friendship that asks what the dear or beloved really is.'),
  (6, 'Ion', 'A dialogue that questions whether rhapsodic skill is a craft or a form of inspiration.'),
  (7, 'craft analogy', 'Socrates''s comparison of virtue with expert skills such as medicine or navigation.'),
  (8, 'ti esti question', 'The demand for a definition: what is piety, courage, or justice itself?'),
  (9, 'counterexample', 'A case that shows a proposed definition is too broad or too narrow.'),
  (10, 'elenctic refutation', 'Showing that an interlocutor''s beliefs cannot all be true together.'),
  (11, 'expert disagreement', 'A Socratic reason to distrust claims of wisdom when supposed experts cannot give a stable account.'),
  (12, 'Meno paradox', 'The puzzle that one cannot inquire into what one does not know, nor recognize it if found.'),
  (13, 'recollection', 'The Meno and Phaedo idea that learning is recovering knowledge the soul already possesses.'),
  (14, 'true belief vs knowledge', 'The distinction between a correct opinion that can wander and knowledge tied down by an account of the cause.')
) AS c(pos, front, back)
WHERE d.slug = 'phil25a';

-- =====================================================================
-- 5. Forms, Knowledge, and Recollection
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'forms'
CROSS JOIN (VALUES
  (0, 'Form', 'A Platonic intelligible object, such as the Beautiful itself, that is one, unchanging, and the cause of many particulars.'),
  (1, 'particular', 'A sensible thing that participates in a Form and can change or perish.'),
  (2, 'participation', 'The relation by which a particular is F because it shares in the Form of F.'),
  (3, 'separation', 'The claim that Forms exist independently of the sensible things that partake of them.'),
  (4, 'Phaedo', 'A dialogue on the soul''s immortality that uses recollection, affinity, and cyclical arguments.'),
  (5, 'affinity argument', 'The claim that the soul is more like the unseen, unchanging Forms than like the body.'),
  (6, 'Symposium', 'A dialogue on love that ascends from beautiful bodies to the Form of Beauty.'),
  (7, 'ladder of love', 'Diotima''s ascent from one beautiful body to souls, laws, sciences, and Beauty itself.'),
  (8, 'divided line', 'Republic''s ranking of images, visibles, mathematical objects, and Forms with corresponding cognitive states.'),
  (9, 'eikasia', 'Imagination or conjecture directed at shadows and reflections.'),
  (10, 'pistis', 'Belief directed at ordinary visible objects.'),
  (11, 'dianoia', 'Thought that uses hypotheses and diagrams, as in mathematics.'),
  (12, 'noesis', 'Understanding that grasps Forms and the unhypothetical first principle.'),
  (13, 'cave allegory', 'The image of prisoners mistaking shadows for reality until education turns the soul toward the light.'),
  (14, 'sun analogy', 'The comparison of the Good to the sun: it makes Forms knowable as the sun makes visibles seen.')
) AS c(pos, front, back)
WHERE d.slug = 'phil25a';

-- =====================================================================
-- 6. Republic: Justice and the Soul
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'republic-soul'
CROSS JOIN (VALUES
  (0, 'Republic', 'Plato''s dialogue that asks what justice is and whether the just life is happier than the unjust.'),
  (1, 'Thrasymachus', 'The interlocutor who claims that justice is the advantage of the stronger.'),
  (2, 'Glaucon''s challenge', 'The demand to show that justice is good in itself, not only for its rewards, using the ring of Gyges.'),
  (3, 'ring of Gyges', 'A story of invisibility used to test whether anyone would remain just without fear of detection.'),
  (4, 'city-soul analogy', 'The method of looking for justice writ large in a city to find it in an individual.'),
  (5, 'healthy city', 'The simple community of crafts that meets basic needs before luxury is introduced.'),
  (6, 'fevered city', 'The luxurious city that requires guardians and expansion.'),
  (7, 'tripartite soul', 'The division of the soul into reason, spirit, and appetite.'),
  (8, 'reason', 'The calculating part that loves truth and should rule the soul.'),
  (9, 'spirit', 'The thumoeidic part associated with anger, honor, and alliance with reason.'),
  (10, 'appetite', 'The desiring part directed at food, drink, sex, and money.'),
  (11, 'justice in the soul', 'Each part doing its own work, with reason ruling and the other parts agreeing.'),
  (12, 'moderation', 'Agreement among the parts about who should rule.'),
  (13, 'courage', 'Preservation of the belief about what is and is not to be feared.'),
  (14, 'wisdom', 'Knowledge belonging to the ruling part, about the good of the whole.')
) AS c(pos, front, back)
WHERE d.slug = 'phil25a';

-- =====================================================================
-- 7. Republic: Education, Politics, and Art
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'republic-pol'
CROSS JOIN (VALUES
  (0, 'Kallipolis', 'The beautiful city of the Republic, ruled by philosopher-kings and queens.'),
  (1, 'guardian', 'A civic protector trained to defend the city and later selected for higher education.'),
  (2, 'philosopher-ruler', 'A person who knows the Forms, especially the Good, and is therefore fit to govern.'),
  (3, 'noble lie', 'A founding myth of metals and autochthony intended to promote civic unity.'),
  (4, 'communism of the guardians', 'The sharing of property, family life, and education among the ruling class.'),
  (5, 'women guardians', 'The claim that women with the right natures should receive the same education and offices as men.'),
  (6, 'education of guardians', 'Training in music and gymnastic that shapes character before dialectic.'),
  (7, 'dialectic', 'The highest study, which questions hypotheses and seeks the unhypothetical principle.'),
  (8, 'five regimes', 'Aristocracy, timocracy, oligarchy, democracy, and tyranny, matched to corresponding soul types.'),
  (9, 'timocracy', 'A honor-loving regime that arises when spirit dominates.'),
  (10, 'oligarchy', 'A wealth-loving regime ruled by the few rich.'),
  (11, 'democracy', 'A freedom-loving regime that treats unequal desires as equal.'),
  (12, 'tyranny', 'Rule by a lawless soul enslaved to unnecessary desires.'),
  (13, 'imitation', 'Mimesis, the artistic copying of appearances that Plato ranks below crafts and knowledge.'),
  (14, 'banishment of poetry', 'The Republic''s restriction of imitative poetry because it feeds the irrational soul and misrepresents gods and heroes.')
) AS c(pos, front, back)
WHERE d.slug = 'phil25a';

-- =====================================================================
-- 8. Aristotle: Logic, Nature, and Causation
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'aristotle-nature'
CROSS JOIN (VALUES
  (0, 'Aristotle', 'Plato''s student who founded the Lyceum and wrote systematic works on logic, nature, ethics, and politics.'),
  (1, 'Categories', 'Aristotle''s classification of kinds of predication, with substance as the primary being.'),
  (2, 'substance', 'That which exists in itself and underlies properties; individual things such as this human or this horse.'),
  (3, 'form and matter', 'The pair that explains a composite: matter is the potential substrate, form is the actual structure.'),
  (4, 'hylomorphism', 'The doctrine that natural substances are composites of matter and form.'),
  (5, 'four causes', 'Material, formal, efficient, and final explanations of why a thing is what it is.'),
  (6, 'material cause', 'That out of which something comes to be, such as bronze for a statue.'),
  (7, 'formal cause', 'The essence or account of what a thing is.'),
  (8, 'efficient cause', 'The source of change or rest, such as the sculptor.'),
  (9, 'final cause', 'The end or that for the sake of which something is done.'),
  (10, 'teleology', 'Explanation by ends; nature does nothing in vain in Aristotle''s natural philosophy.'),
  (11, 'potentiality and actuality', 'Dunamis and energeia: the capacity to be F and the fulfillment of that capacity.'),
  (12, 'change', 'The actualization of what is potential insofar as it is potential.'),
  (13, 'syllogism', 'A deductive argument in which a conclusion follows from two premises sharing a middle term.'),
  (14, 'demonstration', 'A scientific syllogism from true, primary, and explanatory premises.')
) AS c(pos, front, back)
WHERE d.slug = 'phil25a';

-- =====================================================================
-- 9. Aristotle: Ethics and Politics
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'aristotle-ethics'
CROSS JOIN (VALUES
  (0, 'Nicomachean Ethics', 'Aristotle''s treatise on the human good, virtue, friendship, and happiness.'),
  (1, 'eudaimonia', 'Happiness or flourishing, the highest human good, an activity of the soul in accordance with virtue.'),
  (2, 'ergon argument', 'The claim that the human function is rational activity, so the human good is excellent rational activity.'),
  (3, 'virtue of character', 'A stable disposition to choose the mean relative to us, determined by practical wisdom.'),
  (4, 'doctrine of the mean', 'The view that virtue lies between excess and deficiency, as courage lies between rashness and cowardice.'),
  (5, 'habituation', 'Becoming just or temperate by repeatedly doing just or temperate actions.'),
  (6, 'phronesis', 'Practical wisdom, the intellectual virtue that deliberates well about living well.'),
  (7, 'sophia', 'Theoretical wisdom, knowledge of the highest objects combined with understanding of first principles.'),
  (8, 'akrasia', 'Weakness of will, acting against one''s better judgment.'),
  (9, 'friendship', 'Philia, a necessary good; complete friendship is mutual well-wishing for the other''s sake based on virtue.'),
  (10, 'contemplation', 'Theoria, the activity Aristotle ranks as the most complete happiness when a life can sustain it.'),
  (11, 'Politics', 'Aristotle''s work on the polis, constitutions, citizenship, and the best regime.'),
  (12, 'zoon politikon', 'The claim that a human being is by nature a political animal.'),
  (13, 'polis', 'The city-community that exists by nature for the sake of living well, not merely living.'),
  (14, 'correct constitution', 'A regime that rules for the common advantage: kingship, aristocracy, or polity.')
) AS c(pos, front, back)
WHERE d.slug = 'phil25a';

-- =====================================================================
-- 10. Later Reception of Classical Thought
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'hellenistic'
CROSS JOIN (VALUES
  (0, 'Old Academy', 'The school Plato founded, continued by Speusippus and Xenocrates after his death.'),
  (1, 'Lyceum', 'Aristotle''s school in Athens, associated with walking lectures and collaborative research.'),
  (2, 'Peripatetic', 'A follower of Aristotle, named from the Lyceum''s covered walk.'),
  (3, 'esoteric works', 'Aristotle''s surviving treatises, originally school writings rather than popular dialogues.'),
  (4, 'exoteric dialogues', 'Aristotle''s lost popular works, written in a more Platonic literary form.'),
  (5, 'Neoplatonism', 'Later Platonism, associated with Plotinus, that systematized a hierarchy from the One to soul and nature.'),
  (6, 'Plotinus', 'A third-century Platonist who taught emanation from the One through Intellect to Soul.'),
  (7, 'commentary tradition', 'Late antique explanations of Plato and Aristotle that shaped medieval philosophy.'),
  (8, 'Aristotelian science', 'A model of demonstration, causes, and teleological nature that dominated later curricula.'),
  (9, 'Platonic love', 'Later shorthand for ascent from bodily beauty to intelligible beauty, drawn from the Symposium.'),
  (10, 'Socratic method', 'Later name for teaching by questioning, derived from the elenchus in Plato''s dialogues.'),
  (11, 'allegory of the cave', 'A Platonic image reused in later education, religion, and political theory as a picture of enlightenment.'),
  (12, 'golden mean', 'A later popularization of Aristotle''s ethical mean between extremes.'),
  (13, 'natural slave argument', 'Aristotle''s contested claim that some people are slaves by nature, part of his household theory.'),
  (14, 'classical legacy', 'The continuing use of Presocratic inquiry, Platonic Forms, and Aristotelian causes in later philosophy.')
) AS c(pos, front, back)
WHERE d.slug = 'phil25a';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'phil25a';
