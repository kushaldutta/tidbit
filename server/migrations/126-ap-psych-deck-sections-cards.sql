-- Migration 126: AP Psychology full deck. Biological bases, sensation, learning, cognition, development, personality, disorders, and social psychology.
-- Catalog class id hs-ap:ap_psych:ap26, slug ap-psych.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'hs-ap:ap_psych:ap26',
  'high-school-ap',
  'AP Psychology',
  'AP Psychology',
  'ap26',
  'Psychology'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'hs-ap:ap_psych:ap26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'hs-ap:ap_psych:ap26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'ap-psych',
  'AP Psychology',
  'Biological bases, cognition, development, and social psychology',
  'hs-ap:ap_psych:ap26',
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
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'ap-psych');

DELETE FROM public.tidbits
WHERE category_id = 'ap-psych';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-psych');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-psych');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('history-methods', 'History and Research Methods', 'Approaches, experiments, and ethics', 0),
  ('bio', 'Biological Bases of Behavior', 'Neurons, brain, and genetics', 1),
  ('sensation', 'Sensation and Perception', 'Sensory systems and perceptual organization', 2),
  ('learn', 'Learning', 'Classical, operant, and observational learning', 3),
  ('cognition', 'Cognition', 'Memory, thinking, language, and intelligence', 4),
  ('develop', 'Developmental Psychology', 'Lifespan change, attachment, and moral development', 5),
  ('motivation', 'Motivation, Emotion, and Stress', 'Drives, theories of emotion, and health', 6),
  ('personality', 'Personality', 'Theories, assessment, and the self', 7),
  ('disorders', 'Psychological Disorders and Treatment', 'Diagnosis, major disorders, and therapies', 8),
  ('social', 'Social Psychology', 'Attitudes, groups, and social influence', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'ap-psych'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. History and Research Methods
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'history-methods'
CROSS JOIN (VALUES
  (0, 'psychology', 'The scientific study of behavior and mental processes.'),
  (1, 'structuralism', 'An early approach that analyzed conscious experience into basic elements.'),
  (2, 'functionalism', 'An approach focused on the purposes of consciousness and behavior.'),
  (3, 'behaviorism', 'An approach that studies observable behavior and learning.'),
  (4, 'psychoanalytic perspective', 'A view emphasizing unconscious motives and childhood experience.'),
  (5, 'humanistic perspective', 'A view emphasizing growth, free will, and self-actualization.'),
  (6, 'cognitive perspective', 'A view focused on mental processes such as memory and thinking.'),
  (7, 'biological perspective', 'A view linking behavior to brain, genes, and physiology.'),
  (8, 'sociocultural perspective', 'A view emphasizing culture, norms, and social context.'),
  (9, 'hypothesis', 'A testable prediction.'),
  (10, 'operational definition', 'A precise description of how a variable is measured.'),
  (11, 'independent variable', 'The factor manipulated in an experiment.'),
  (12, 'dependent variable', 'The factor measured as the outcome.'),
  (13, 'random assignment', 'Assigning participants to conditions by chance to reduce confounding.'),
  (14, 'informed consent', 'Participants agree to take part after being told the study''s procedures and risks.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-psych';

-- =====================================================================
-- 2. Biological Bases of Behavior
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'bio'
CROSS JOIN (VALUES
  (0, 'neuron', 'A nerve cell that transmits information.'),
  (1, 'dendrite', 'A branch that receives signals from other neurons.'),
  (2, 'axon', 'The fiber that carries impulses away from the cell body.'),
  (3, 'myelin sheath', 'A fatty covering that speeds neural transmission.'),
  (4, 'action potential', 'A brief electrical impulse that travels down an axon.'),
  (5, 'synapse', 'The junction between neurons.'),
  (6, 'neurotransmitter', 'A chemical messenger released into the synapse.'),
  (7, 'dopamine', 'A neurotransmitter involved in reward, movement, and motivation.'),
  (8, 'serotonin', 'A neurotransmitter involved in mood, sleep, and appetite.'),
  (9, 'central nervous system', 'The brain and spinal cord.'),
  (10, 'peripheral nervous system', 'Nerves outside the brain and spinal cord.'),
  (11, 'sympathetic nervous system', 'The division that arouses the body for fight or flight.'),
  (12, 'parasympathetic nervous system', 'The division that calms the body and conserves energy.'),
  (13, 'cerebral cortex', 'The outer layer of the brain responsible for higher functions.'),
  (14, 'plasticity', 'The brain''s ability to change with experience.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-psych';

-- =====================================================================
-- 3. Sensation and Perception
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'sensation'
CROSS JOIN (VALUES
  (0, 'sensation', 'Detecting physical energy from the environment.'),
  (1, 'perception', 'Organizing and interpreting sensory information.'),
  (2, 'absolute threshold', 'The minimum stimulus energy needed to detect a stimulus half the time.'),
  (3, 'difference threshold', 'The smallest detectable difference between two stimuli.'),
  (4, 'Weber law', 'The just-noticeable difference is a constant proportion of the stimulus intensity.'),
  (5, 'sensory adaptation', 'Diminished sensitivity after constant stimulation.'),
  (6, 'transduction', 'Converting sensory energy into neural signals.'),
  (7, 'rods', 'Retinal receptors for dim light and peripheral vision.'),
  (8, 'cones', 'Retinal receptors for color and fine detail.'),
  (9, 'trichromatic theory', 'Color vision based on three types of cones.'),
  (10, 'opponent-process theory', 'Color vision based on opposing pairs such as red-green.'),
  (11, 'place theory', 'Pitch perception based on where the basilar membrane vibrates.'),
  (12, 'gate-control theory', 'A theory that the spinal cord can block or allow pain signals.'),
  (13, 'Gestalt principles', 'Rules such as proximity and closure that organize perception.'),
  (14, 'perceptual set', 'A mental predisposition that influences what we perceive.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-psych';

-- =====================================================================
-- 4. Learning
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'learn'
CROSS JOIN (VALUES
  (0, 'learning', 'A relatively permanent change in behavior due to experience.'),
  (1, 'classical conditioning', 'Learning that a neutral stimulus predicts an unconditioned stimulus.'),
  (2, 'unconditioned stimulus', 'A stimulus that naturally triggers a response.'),
  (3, 'conditioned stimulus', 'A previously neutral stimulus that comes to trigger a conditioned response.'),
  (4, 'acquisition', 'The initial learning of a conditioned association.'),
  (5, 'extinction', 'Weakening of a conditioned response when the CS is presented without the US.'),
  (6, 'spontaneous recovery', 'Reappearance of an extinguished response after a pause.'),
  (7, 'generalization', 'Responding to stimuli similar to the conditioned stimulus.'),
  (8, 'discrimination', 'Learning to distinguish the CS from similar stimuli.'),
  (9, 'operant conditioning', 'Learning in which consequences strengthen or weaken behavior.'),
  (10, 'positive reinforcement', 'Adding a pleasant stimulus to increase a behavior.'),
  (11, 'negative reinforcement', 'Removing an aversive stimulus to increase a behavior.'),
  (12, 'punishment', 'A consequence that decreases a behavior.'),
  (13, 'schedule of reinforcement', 'A rule for when reinforcement is delivered, such as fixed ratio.'),
  (14, 'observational learning', 'Learning by watching others, as in Bandura''s Bobo doll studies.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-psych';

-- =====================================================================
-- 5. Cognition
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'cognition'
CROSS JOIN (VALUES
  (0, 'encoding', 'Getting information into memory.'),
  (1, 'storage', 'Retaining information over time.'),
  (2, 'retrieval', 'Getting information out of memory.'),
  (3, 'sensory memory', 'A brief hold of sensory information.'),
  (4, 'short-term memory', 'Limited-capacity memory that holds information for seconds without rehearsal.'),
  (5, 'working memory', 'An active system for holding and manipulating information.'),
  (6, 'long-term memory', 'Relatively permanent, unlimited storage.'),
  (7, 'explicit memory', 'Conscious memory of facts and experiences.'),
  (8, 'implicit memory', 'Unconscious memory, such as skills and conditioned responses.'),
  (9, 'proactive interference', 'Old learning disrupting recall of new information.'),
  (10, 'retroactive interference', 'New learning disrupting recall of old information.'),
  (11, 'algorithm', 'A step-by-step procedure that guarantees a solution.'),
  (12, 'heuristic', 'A mental shortcut that is efficient but error-prone.'),
  (13, 'confirmation bias', 'Seeking information that supports existing beliefs.'),
  (14, 'phoneme', 'The smallest distinctive sound unit in a language.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-psych';

-- =====================================================================
-- 6. Developmental Psychology
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'develop'
CROSS JOIN (VALUES
  (0, 'developmental psychology', 'The study of physical, cognitive, and social change across the lifespan.'),
  (1, 'nature and nurture', 'The interaction of genes and environment in development.'),
  (2, 'teratogen', 'An agent that can harm a developing fetus.'),
  (3, 'schema', 'A mental framework for organizing information.'),
  (4, 'assimilation', 'Fitting new information into an existing schema.'),
  (5, 'accommodation', 'Changing a schema to fit new information.'),
  (6, 'sensorimotor stage', 'Piaget''s first stage, from birth to about age 2, marked by object permanence.'),
  (7, 'object permanence', 'Understanding that objects continue to exist when out of sight.'),
  (8, 'conservation', 'Understanding that quantity stays the same despite changes in appearance.'),
  (9, 'egocentrism', 'Difficulty taking another person''s perspective, typical of preoperational thought.'),
  (10, 'formal operational stage', 'Piaget''s stage of abstract and hypothetical thinking.'),
  (11, 'attachment', 'An emotional bond, often between infant and caregiver.'),
  (12, 'secure attachment', 'A pattern in which a child explores freely and is comforted by the caregiver''s return.'),
  (13, 'authoritative parenting', 'Warm, demanding parenting associated with positive outcomes.'),
  (14, 'Erikson stages', 'A theory of psychosocial crises across the lifespan, such as identity versus role confusion.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-psych';

-- =====================================================================
-- 7. Motivation, Emotion, and Stress
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'motivation'
CROSS JOIN (VALUES
  (0, 'motivation', 'A need or desire that energizes and directs behavior.'),
  (1, 'drive-reduction theory', 'Motivation to reduce physiological needs and restore homeostasis.'),
  (2, 'homeostasis', 'A balanced internal state.'),
  (3, 'incentive', 'An external stimulus that pulls behavior.'),
  (4, 'hierarchy of needs', 'Maslow''s ranking from physiological needs to self-actualization.'),
  (5, 'intrinsic motivation', 'Doing an activity for its own sake.'),
  (6, 'extrinsic motivation', 'Doing an activity for an external reward or to avoid punishment.'),
  (7, 'James-Lange theory', 'Emotion follows awareness of physiological arousal.'),
  (8, 'Cannon-Bard theory', 'Arousal and emotion occur simultaneously.'),
  (9, 'two-factor theory', 'Emotion requires arousal plus a cognitive label.'),
  (10, 'facial feedback', 'Facial expressions can influence emotional experience.'),
  (11, 'stress', 'The process of appraising and responding to challenging events.'),
  (12, 'general adaptation syndrome', 'Selye''s alarm, resistance, and exhaustion stages of stress response.'),
  (13, 'problem-focused coping', 'Trying to change the stressor itself.'),
  (14, 'emotion-focused coping', 'Trying to manage emotional distress rather than the stressor.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-psych';

-- =====================================================================
-- 8. Personality
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'personality'
CROSS JOIN (VALUES
  (0, 'personality', 'An individual''s characteristic pattern of thinking, feeling, and acting.'),
  (1, 'id', 'Freud''s unconscious reservoir of instinctual drives seeking immediate gratification.'),
  (2, 'ego', 'Freud''s rational mediator that operates on the reality principle.'),
  (3, 'superego', 'Freud''s internalized ideals and moral standards.'),
  (4, 'defense mechanism', 'An unconscious strategy that reduces anxiety, such as repression.'),
  (5, 'repression', 'Banishing anxiety-arousing thoughts from consciousness.'),
  (6, 'collective unconscious', 'Jung''s shared inherited reservoir of memory traces.'),
  (7, 'trait', 'A stable characteristic pattern of behavior.'),
  (8, 'Big Five', 'Openness, conscientiousness, extraversion, agreeableness, and neuroticism.'),
  (9, 'social-cognitive perspective', 'Personality as the interaction of traits, thinking, and situations.'),
  (10, 'reciprocal determinism', 'Bandura''s idea that behavior, cognition, and environment influence each other.'),
  (11, 'self-efficacy', 'Belief in one''s ability to succeed in a specific situation.'),
  (12, 'self-serving bias', 'Attributing successes to oneself and failures to external factors.'),
  (13, 'projective test', 'A test such as the Rorschach that presents ambiguous stimuli.'),
  (14, 'personality inventory', 'A questionnaire such as the MMPI designed to measure traits.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-psych';

-- =====================================================================
-- 9. Psychological Disorders and Treatment
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'disorders'
CROSS JOIN (VALUES
  (0, 'psychological disorder', 'A syndrome marked by clinically significant disturbance in cognition, emotion, or behavior.'),
  (1, 'DSM', 'The Diagnostic and Statistical Manual used to classify disorders.'),
  (2, 'medical model', 'The view that disorders have physical causes and can be diagnosed and treated.'),
  (3, 'biopsychosocial approach', 'Understanding disorders through biological, psychological, and social factors.'),
  (4, 'generalized anxiety disorder', 'Persistent, excessive worry not tied to a specific object.'),
  (5, 'panic disorder', 'Recurrent unexpected panic attacks and fear of future attacks.'),
  (6, 'OCD', 'Unwanted repetitive thoughts and/or actions.'),
  (7, 'PTSD', 'Lingering symptoms after a traumatic event, including flashbacks and hypervigilance.'),
  (8, 'major depressive disorder', 'Persistent depressed mood and loss of interest, with other symptoms.'),
  (9, 'bipolar disorder', 'Alternation between depressive and manic episodes.'),
  (10, 'schizophrenia', 'A disorder involving delusions, hallucinations, disorganized speech, and impaired functioning.'),
  (11, 'dissociative identity disorder', 'The presence of two or more distinct personality states.'),
  (12, 'psychotherapy', 'Treatment through psychological techniques and a therapeutic relationship.'),
  (13, 'cognitive-behavioral therapy', 'A therapy that changes maladaptive thoughts and behaviors.'),
  (14, 'antipsychotic drug', 'Medication used to treat schizophrenia and other psychotic symptoms.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-psych';

-- =====================================================================
-- 10. Social Psychology
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'social'
CROSS JOIN (VALUES
  (0, 'social psychology', 'The study of how people think about, influence, and relate to one another.'),
  (1, 'attribution theory', 'Explaining behavior as due to disposition or situation.'),
  (2, 'fundamental attribution error', 'Overestimating disposition and underestimating situation when explaining others'' behavior.'),
  (3, 'attitude', 'A feeling, often influenced by beliefs, that predisposes responses.'),
  (4, 'cognitive dissonance', 'Discomfort from inconsistent thoughts or from acting against one''s attitudes.'),
  (5, 'foot-in-the-door', 'Agreeing to a small request increases later compliance with a larger request.'),
  (6, 'conformity', 'Adjusting behavior or thinking to match a group.'),
  (7, 'Asch line study', 'A classic experiment showing conformity to an incorrect majority.'),
  (8, 'obedience', 'Following orders from an authority figure.'),
  (9, 'Milgram study', 'An experiment in which many participants obeyed orders to deliver supposed shocks.'),
  (10, 'social facilitation', 'Improved performance of simple tasks in the presence of others.'),
  (11, 'social loafing', 'Exerting less effort when working in a group than when alone.'),
  (12, 'deindividuation', 'Loss of self-awareness and restraint in a group.'),
  (13, 'groupthink', 'A desire for harmony that suppresses dissent and realistic appraisal.'),
  (14, 'bystander effect', 'People are less likely to help when others are present.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-psych';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'ap-psych';
