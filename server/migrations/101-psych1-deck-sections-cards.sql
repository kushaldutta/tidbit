-- Migration 101: PSYCH 1 — General Psychology, full deck. Catalog: principal areas, problems, and concepts of psychology.
-- Catalog class id uc-berkeley:psych1:fa26, slug psych1.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'uc-berkeley:psych1:fa26',
  'uc-berkeley',
  'PSYCH 1',
  'General Psychology',
  'fa26',
  'Psychology'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'uc-berkeley:psych1:fa26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'uc-berkeley:psych1:fa26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'psych1',
  'PSYCH 1',
  'General Psychology — methods, brain, learning, memory, development, and social behavior',
  'uc-berkeley:psych1:fa26',
  'system',
  true,
  '🧠',
  0
)
ON CONFLICT (slug) DO UPDATE SET
  title       = EXCLUDED.title,
  description = EXCLUDED.description,
  class_id    = EXCLUDED.class_id,
  cover_emoji = EXCLUDED.cover_emoji;

DELETE FROM public.saved_tidbits
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'psych1');

DELETE FROM public.tidbits
WHERE category_id = 'psych1';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'psych1');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'psych1');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('methods', 'Methods and History', 'How psychologists ask questions and evaluate evidence', 0),
  ('bio', 'Biological Bases of Behavior', 'Neurons, the nervous system, and the brain', 1),
  ('sensation', 'Sensation and Perception', 'How sensory signals become meaningful experience', 2),
  ('conscious', 'Consciousness and Sleep', 'Awareness, sleep stages, and altered states', 3),
  ('learning', 'Learning', 'Classical conditioning, operant conditioning, and observational learning', 4),
  ('memory', 'Memory', 'Encoding, storage, retrieval, and forgetting', 5),
  ('cognition', 'Cognition, Language, and Intelligence', 'Thinking, problem solving, language, and mental abilities', 6),
  ('develop', 'Development', 'Prenatal change, childhood, adolescence, and aging', 7),
  ('social', 'Social Psychology', 'Attitudes, conformity, groups, and helping', 8),
  ('clinical', 'Personality, Disorders, and Treatment', 'Trait theories, psychological disorders, and therapies', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'psych1'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Methods and History
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'methods'
CROSS JOIN (VALUES
  (0, 'psychology', 'The scientific study of mind and behavior.'),
  (1, 'structuralism', 'An early school that tried to analyze conscious experience into basic elements.'),
  (2, 'functionalism', 'An early school that asked how mental processes help organisms adapt.'),
  (3, 'behaviorism', 'The view that psychology should study observable behavior rather than private mental states.'),
  (4, 'cognitive revolution', 'The mid-twentieth-century return to studying mental processes such as memory and language.'),
  (5, 'hypothesis', 'A testable prediction derived from a theory.'),
  (6, 'operational definition', 'A precise statement of how a variable is measured or manipulated.'),
  (7, 'case study', 'An in-depth investigation of one person or small group.'),
  (8, 'naturalistic observation', 'Recording behavior in its ordinary setting without intervention.'),
  (9, 'survey', 'A method that asks many people the same questions about attitudes or behavior.'),
  (10, 'correlation', 'A measure of how two variables vary together; correlation does not prove causation.'),
  (11, 'experiment', 'A study that manipulates an independent variable and measures a dependent variable under controlled conditions.'),
  (12, 'random assignment', 'Placing participants into conditions by chance so groups are comparable at the start.'),
  (13, 'double-blind procedure', 'A design in which neither participants nor experimenters know who received the treatment.'),
  (14, 'informed consent', 'A participant''s agreement to take part after being told the study''s purpose, risks, and right to withdraw.')
) AS c(pos, front, back)
WHERE d.slug = 'psych1';

-- =====================================================================
-- 2. Biological Bases of Behavior
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'bio'
CROSS JOIN (VALUES
  (0, 'neuron', 'A nerve cell that receives, integrates, and transmits information.'),
  (1, 'dendrite', 'A branched extension that receives signals from other neurons.'),
  (2, 'axon', 'The long fiber that carries an action potential away from the cell body.'),
  (3, 'myelin', 'A fatty sheath that speeds conduction of the action potential.'),
  (4, 'action potential', 'A brief electrical impulse that travels down an axon when a neuron fires.'),
  (5, 'synapse', 'The junction where one neuron communicates with another.'),
  (6, 'neurotransmitter', 'A chemical messenger released into the synapse.'),
  (7, 'dopamine', 'A neurotransmitter involved in reward, motivation, and movement.'),
  (8, 'serotonin', 'A neurotransmitter involved in mood, sleep, and appetite.'),
  (9, 'central nervous system', 'The brain and spinal cord.'),
  (10, 'peripheral nervous system', 'Nerves outside the brain and spinal cord, including somatic and autonomic branches.'),
  (11, 'amygdala', 'A limbic structure important for emotion, especially fear.'),
  (12, 'hippocampus', 'A structure critical for forming new explicit memories and for spatial navigation.'),
  (13, 'prefrontal cortex', 'A frontal region involved in planning, decision making, and impulse control.'),
  (14, 'neuroplasticity', 'The brain''s ability to change its connections with experience, learning, and injury.')
) AS c(pos, front, back)
WHERE d.slug = 'psych1';

-- =====================================================================
-- 3. Sensation and Perception
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'sensation'
CROSS JOIN (VALUES
  (0, 'sensation', 'The process by which receptors detect physical energy from the environment.'),
  (1, 'perception', 'The process of organizing and interpreting sensory information.'),
  (2, 'absolute threshold', 'The minimum stimulus energy needed to detect a stimulus half the time.'),
  (3, 'difference threshold', 'The smallest detectable change in a stimulus, also called the just noticeable difference.'),
  (4, 'sensory adaptation', 'Decreased sensitivity after constant stimulation.'),
  (5, 'transduction', 'Conversion of physical energy into neural signals.'),
  (6, 'retina', 'The light-sensitive layer at the back of the eye containing rods and cones.'),
  (7, 'rods', 'Photoreceptors specialized for dim light and peripheral vision.'),
  (8, 'cones', 'Photoreceptors specialized for color and fine detail.'),
  (9, 'trichromatic theory', 'The idea that color vision begins with three cone types sensitive to different wavelengths.'),
  (10, 'opponent-process theory', 'The idea that color is coded by opposing pairs such as red-green and blue-yellow.'),
  (11, 'Gestalt principles', 'Rules such as proximity, similarity, and closure that describe how perception organizes parts into wholes.'),
  (12, 'depth cue', 'A source of information, such as linear perspective or binocular disparity, used to perceive distance.'),
  (13, 'bottom-up processing', 'Perception that starts with sensory features and builds toward a whole.'),
  (14, 'top-down processing', 'Perception guided by knowledge, expectations, and context.')
) AS c(pos, front, back)
WHERE d.slug = 'psych1';

-- =====================================================================
-- 4. Consciousness and Sleep
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'conscious'
CROSS JOIN (VALUES
  (0, 'consciousness', 'Awareness of oneself and the environment.'),
  (1, 'circadian rhythm', 'A roughly 24-hour biological cycle that regulates sleep, temperature, and hormone release.'),
  (2, 'REM sleep', 'A sleep stage with rapid eye movements, vivid dreaming, and muscle paralysis.'),
  (3, 'NREM sleep', 'Non-REM sleep, including light sleep and deep slow-wave sleep.'),
  (4, 'slow-wave sleep', 'Deep sleep marked by large slow brain waves, important for restoration.'),
  (5, 'insomnia', 'Persistent difficulty falling or staying asleep.'),
  (6, 'sleep apnea', 'A disorder in which breathing repeatedly stops during sleep.'),
  (7, 'narcolepsy', 'A disorder of sudden, uncontrollable sleep attacks.'),
  (8, 'activation-synthesis theory', 'The view that dreams arise as the cortex interprets random brainstem activity.'),
  (9, 'manifest content', 'The remembered storyline of a dream.'),
  (10, 'latent content', 'The hidden meaning Freud attributed to a dream.'),
  (11, 'hypnosis', 'A cooperative social interaction with heightened suggestibility and focused attention.'),
  (12, 'meditation', 'A practice of focusing attention to produce calm awareness.'),
  (13, 'psychoactive drug', 'A chemical that alters perception, mood, or consciousness.'),
  (14, 'tolerance', 'A reduced response after repeated drug exposure, so a larger dose is needed for the same effect.')
) AS c(pos, front, back)
WHERE d.slug = 'psych1';

-- =====================================================================
-- 5. Learning
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'learning'
CROSS JOIN (VALUES
  (0, 'learning', 'A relatively permanent change in behavior or knowledge due to experience.'),
  (1, 'classical conditioning', 'Learning in which a neutral stimulus comes to elicit a response after pairing with an unconditioned stimulus.'),
  (2, 'unconditioned stimulus', 'A stimulus that naturally triggers a response, such as food triggering salivation.'),
  (3, 'conditioned stimulus', 'A previously neutral stimulus that elicits a response after conditioning.'),
  (4, 'acquisition', 'The initial stage of conditioning when a response is learned.'),
  (5, 'extinction', 'The weakening of a conditioned response when the conditioned stimulus is presented without the unconditioned stimulus.'),
  (6, 'spontaneous recovery', 'The reappearance of an extinguished conditioned response after a rest.'),
  (7, 'generalization', 'Responding to stimuli similar to the conditioned stimulus.'),
  (8, 'discrimination', 'Learning to respond differently to distinct stimuli.'),
  (9, 'operant conditioning', 'Learning in which behavior is shaped by its consequences.'),
  (10, 'reinforcement', 'A consequence that increases the likelihood of a behavior.'),
  (11, 'punishment', 'A consequence that decreases the likelihood of a behavior.'),
  (12, 'shaping', 'Reinforcing successive approximations toward a target behavior.'),
  (13, 'partial reinforcement', 'Reinforcing a response only some of the time, which makes it more resistant to extinction.'),
  (14, 'observational learning', 'Learning by watching others, as in Bandura''s Bobo doll studies.')
) AS c(pos, front, back)
WHERE d.slug = 'psych1';

-- =====================================================================
-- 6. Memory
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'memory'
CROSS JOIN (VALUES
  (0, 'encoding', 'Getting information into memory.'),
  (1, 'storage', 'Retaining information over time.'),
  (2, 'retrieval', 'Getting information back out of memory.'),
  (3, 'sensory memory', 'A brief trace of sensory input, such as iconic or echoic memory.'),
  (4, 'short-term memory', 'A limited-capacity store that holds information for seconds unless it is rehearsed.'),
  (5, 'working memory', 'An active system that holds and manipulates information for current tasks.'),
  (6, 'long-term memory', 'A relatively permanent store with essentially unlimited capacity.'),
  (7, 'explicit memory', 'Conscious memory for facts and events.'),
  (8, 'implicit memory', 'Memory that affects behavior without conscious recollection, such as skills and priming.'),
  (9, 'semantic memory', 'Memory for general knowledge and facts.'),
  (10, 'episodic memory', 'Memory for personally experienced events.'),
  (11, 'chunking', 'Grouping items into larger units to expand effective short-term capacity.'),
  (12, 'serial position effect', 'Better recall of items at the beginning and end of a list.'),
  (13, 'proactive interference', 'Old learning disrupting recall of new information.'),
  (14, 'misinformation effect', 'Distortion of memory by misleading information presented after an event.')
) AS c(pos, front, back)
WHERE d.slug = 'psych1';

-- =====================================================================
-- 7. Cognition, Language, and Intelligence
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'cognition'
CROSS JOIN (VALUES
  (0, 'cognition', 'Mental activities involved in acquiring, storing, and using knowledge.'),
  (1, 'concept', 'A mental grouping of similar objects, events, or ideas.'),
  (2, 'prototype', 'The best or most typical example of a category.'),
  (3, 'algorithm', 'A step-by-step procedure that guarantees a solution if followed correctly.'),
  (4, 'heuristic', 'A mental shortcut that is efficient but can produce errors.'),
  (5, 'availability heuristic', 'Judging frequency by how easily examples come to mind.'),
  (6, 'representativeness heuristic', 'Judging likelihood by similarity to a prototype, sometimes ignoring base rates.'),
  (7, 'confirmation bias', 'The tendency to seek and favor information that supports existing beliefs.'),
  (8, 'functional fixedness', 'Seeing an object only in its usual role, which can block problem solving.'),
  (9, 'phoneme', 'The smallest distinctive sound unit in a language.'),
  (10, 'morpheme', 'The smallest language unit that carries meaning.'),
  (11, 'syntax', 'The rules for combining words into sentences.'),
  (12, 'language acquisition device', 'Chomsky''s proposed innate capacity that helps children learn grammar.'),
  (13, 'g factor', 'Spearman''s general intelligence factor underlying performance across mental tasks.'),
  (14, 'stereotype threat', 'Impaired performance when a person fears confirming a negative group stereotype.')
) AS c(pos, front, back)
WHERE d.slug = 'psych1';

-- =====================================================================
-- 8. Development
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'develop'
CROSS JOIN (VALUES
  (0, 'developmental psychology', 'The study of change across the lifespan.'),
  (1, 'nature and nurture', 'The joint influence of genes and environment on development and behavior.'),
  (2, 'teratogen', 'An agent such as alcohol or a virus that can harm prenatal development.'),
  (3, 'attachment', 'An enduring emotional bond, often studied between infant and caregiver.'),
  (4, 'secure attachment', 'A pattern in which a child uses the caregiver as a safe base and is comforted by reunion.'),
  (5, 'schema', 'A mental framework used to organize knowledge, central to Piaget''s theory.'),
  (6, 'assimilation', 'Fitting new experience into an existing schema.'),
  (7, 'accommodation', 'Changing a schema to fit new experience.'),
  (8, 'object permanence', 'The understanding that objects continue to exist when out of sight.'),
  (9, 'conservation', 'The understanding that quantity stays the same despite changes in appearance.'),
  (10, 'egocentrism', 'Difficulty taking another person''s perspective, common in early childhood.'),
  (11, 'zone of proximal development', 'Vygotsky''s gap between what a learner can do alone and with guidance.'),
  (12, 'theory of mind', 'The understanding that other people have beliefs, desires, and knowledge different from one''s own.'),
  (13, 'identity vs role confusion', 'Erikson''s adolescent crisis of forming a coherent sense of self.'),
  (14, 'crystallized intelligence', 'Accumulated knowledge and verbal skill, which often remains stable or grows with age.')
) AS c(pos, front, back)
WHERE d.slug = 'psych1';

-- =====================================================================
-- 9. Social Psychology
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'social'
CROSS JOIN (VALUES
  (0, 'social psychology', 'The study of how people think about, influence, and relate to one another.'),
  (1, 'attribution', 'An explanation of why someone behaved as they did.'),
  (2, 'fundamental attribution error', 'Overestimating disposition and underestimating situation when explaining others'' behavior.'),
  (3, 'attitude', 'An evaluation of a person, object, or idea that can guide behavior.'),
  (4, 'cognitive dissonance', 'Discomfort from holding conflicting beliefs or from acting against one''s beliefs.'),
  (5, 'conformity', 'Adjusting behavior or thinking to match a group.'),
  (6, 'normative social influence', 'Conformity driven by the desire to be liked or accepted.'),
  (7, 'informational social influence', 'Conformity driven by the desire to be correct.'),
  (8, 'obedience', 'Following orders from an authority, as studied in Milgram''s experiments.'),
  (9, 'social facilitation', 'Improved performance on easy tasks in the presence of others.'),
  (10, 'social loafing', 'Reduced individual effort when working in a group.'),
  (11, 'deindividuation', 'Loss of self-awareness and restraint in a group or crowd.'),
  (12, 'groupthink', 'Poor group decisions caused by a desire for harmony over critical evaluation.'),
  (13, 'bystander effect', 'A lower likelihood of helping when other people are present.'),
  (14, 'mere exposure effect', 'Increased liking for stimuli that become familiar through repeated exposure.')
) AS c(pos, front, back)
WHERE d.slug = 'psych1';

-- =====================================================================
-- 10. Personality, Disorders, and Treatment
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'clinical'
CROSS JOIN (VALUES
  (0, 'personality', 'An individual''s characteristic pattern of thinking, feeling, and acting.'),
  (1, 'trait', 'A relatively stable disposition to behave in a certain way.'),
  (2, 'Big Five', 'Openness, conscientiousness, extraversion, agreeableness, and neuroticism.'),
  (3, 'psychodynamic theory', 'Freud''s view that unconscious conflicts shape personality and behavior.'),
  (4, 'id, ego, and superego', 'Freud''s three psychic structures: instinctual drives, reality-oriented mediator, and internalized moral standards.'),
  (5, 'self-actualization', 'Maslow''s motive to fulfill one''s potential after basic needs are met.'),
  (6, 'psychological disorder', 'A pattern of thoughts, feelings, or behaviors that is deviant, distressful, and dysfunctional.'),
  (7, 'DSM', 'A classification system used to diagnose mental disorders.'),
  (8, 'generalized anxiety disorder', 'Persistent, excessive worry that is difficult to control.'),
  (9, 'major depressive disorder', 'A mood disorder marked by prolonged sadness, loss of interest, and related cognitive and physical symptoms.'),
  (10, 'schizophrenia', 'A disorder involving disturbed thought, perception, and emotion, including hallucinations or delusions.'),
  (11, 'psychoanalysis', 'Freud''s therapy aimed at bringing unconscious conflicts into awareness.'),
  (12, 'cognitive behavioral therapy', 'A treatment that changes maladaptive thoughts and behaviors.'),
  (13, 'systematic desensitization', 'A behavioral therapy that pairs relaxation with gradual exposure to a feared stimulus.'),
  (14, 'antipsychotic medication', 'A drug used to reduce symptoms such as hallucinations and delusions, often by affecting dopamine.')
) AS c(pos, front, back)
WHERE d.slug = 'psych1';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'psych1';
