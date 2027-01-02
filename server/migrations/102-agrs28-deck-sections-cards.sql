-- Migration 102: AGRS 28 — Greek and Roman Myths, full deck. Cards are terms, figures, and motifs.
-- Catalog class id uc-berkeley:agrs28:fa26, slug agrs28.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'uc-berkeley:agrs28:fa26',
  'uc-berkeley',
  'AGRS 28',
  'Greek and Roman Myths',
  'fa26',
  'Classics'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'uc-berkeley:agrs28:fa26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'uc-berkeley:agrs28:fa26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'agrs28',
  'AGRS 28',
  'Greek and Roman Myths — gods, heroes, epics, and Roman reception',
  'uc-berkeley:agrs28:fa26',
  'system',
  true,
  '📜',
  0
)
ON CONFLICT (slug) DO UPDATE SET
  title       = EXCLUDED.title,
  description = EXCLUDED.description,
  class_id    = EXCLUDED.class_id,
  cover_emoji = EXCLUDED.cover_emoji;

DELETE FROM public.saved_tidbits
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'agrs28');

DELETE FROM public.tidbits
WHERE category_id = 'agrs28';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'agrs28');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'agrs28');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('cosmogony', 'Cosmogony and the Rise of the Gods', 'Origins of the cosmos, Titans, and Olympian succession', 0),
  ('olympians', 'Olympian Gods', 'The major gods, their domains, and Roman names', 1),
  ('heroes', 'Heroes and Labors', 'Heracles, Perseus, Theseus, and the heroic pattern', 2),
  ('troy', 'Troy and the Epic Cycle', 'Causes of the war, Achilles, and the returns of the heroes', 3),
  ('thebes', 'Thebes and Tragic Houses', 'Oedipus, Antigone, and the cursed royal line', 4),
  ('underworld', 'Death, Afterlife, and Mystery Cult', 'The underworld landscape, katabasis, and Eleusis', 5),
  ('mortals', 'Mortals, Metamorphosis, and Local Myth', 'Love stories, transformations, and city legends', 6),
  ('rome', 'Roman Myth and Foundation', 'Aeneas, Romulus, and distinctively Roman traditions', 7),
  ('ritual', 'Myth, Ritual, and Interpretation', 'How myths were performed, explained, and reused', 8),
  ('motifs', 'Recurring Motifs and Themes', 'Hospitality, fate, gender, and the limits of mortals', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'agrs28'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Cosmogony and the Rise of the Gods
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'cosmogony'
CROSS JOIN (VALUES
  (0, 'myth', 'A traditional story about gods, heroes, or origins that a culture treats as meaningful.'),
  (1, 'cosmogony', 'A story of how the universe and the gods came into being.'),
  (2, 'Chaos', 'The gaping void or first state in Hesiod''s account of origins.'),
  (3, 'Gaia', 'Earth, the first stable divine being and mother of the Titans.'),
  (4, 'Ouranos', 'Sky, Gaia''s consort, overthrown by Kronos.'),
  (5, 'Titan', 'A member of the older generation of gods ruled by Kronos.'),
  (6, 'Kronos', 'Titan king who swallowed his children until Zeus escaped and overthrew him.'),
  (7, 'Titanomachy', 'The war in which Zeus and the Olympians defeated the Titans.'),
  (8, 'Gigantomachy', 'The later battle of the gods against the Giants.'),
  (9, 'Prometheus', 'The Titan who stole fire for humans and was punished by Zeus.'),
  (10, 'Pandora', 'The first woman in Hesiod, whose jar released evils into the world.'),
  (11, 'ages of man', 'Hesiod''s sequence of Gold, Silver, Bronze, Heroic, and Iron ages.'),
  (12, 'Theogony', 'Hesiod''s poem on the origin of the gods and the rise of Zeus.'),
  (13, 'Works and Days', 'Hesiod''s poem on justice, labor, and the Pandora story.'),
  (14, 'succession myth', 'The pattern in which a younger god overthrows an older ruler, as Zeus overthrows Kronos.')
) AS c(pos, front, back)
WHERE d.slug = 'agrs28';

-- =====================================================================
-- 2. Olympian Gods
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'olympians'
CROSS JOIN (VALUES
  (0, 'Zeus', 'King of the Olympians, god of sky, weather, and justice; Roman Jupiter.'),
  (1, 'Hera', 'Goddess of marriage and queen of the gods; Roman Juno.'),
  (2, 'Poseidon', 'God of the sea, earthquakes, and horses; Roman Neptune.'),
  (3, 'Hades', 'God of the underworld; Roman Pluto or Dis. Distinct from the realm he rules.'),
  (4, 'Demeter', 'Goddess of grain and agriculture; Roman Ceres.'),
  (5, 'Hestia', 'Goddess of the hearth; Roman Vesta.'),
  (6, 'Athena', 'Goddess of wisdom, crafts, and strategic war; Roman Minerva.'),
  (7, 'Apollo', 'God of prophecy, music, healing, and the bow; keeps the same name in Rome.'),
  (8, 'Artemis', 'Goddess of the hunt, wilderness, and childbirth; Roman Diana.'),
  (9, 'Aphrodite', 'Goddess of love and beauty; Roman Venus.'),
  (10, 'Hermes', 'Messenger god, guide of souls, and patron of travelers and thieves; Roman Mercury.'),
  (11, 'Hephaestus', 'God of fire and metalworking; Roman Vulcan.'),
  (12, 'Ares', 'God of violent war; Roman Mars.'),
  (13, 'Dionysus', 'God of wine, theater, and ecstatic ritual; Roman Bacchus.'),
  (14, 'syncretism', 'The identification of Greek gods with Roman counterparts, such as Zeus with Jupiter.')
) AS c(pos, front, back)
WHERE d.slug = 'agrs28';

-- =====================================================================
-- 3. Heroes and Labors
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'heroes'
CROSS JOIN (VALUES
  (0, 'hero', 'A mortal or demigod whose deeds bring kleos, lasting glory, often after suffering.'),
  (1, 'kleos', 'Glory or renown won by deeds and preserved in song.'),
  (2, 'Heracles', 'Son of Zeus and Alcmene, famous for the twelve labors; Roman Hercules.'),
  (3, 'Nemean lion', 'The invulnerable beast Heracles strangled as his first labor.'),
  (4, 'Lernaean Hydra', 'A many-headed serpent whose heads regrew until Heracles cauterized the necks.'),
  (5, 'Cerberus', 'The many-headed hound guarding the underworld, captured in Heracles'' last labor.'),
  (6, 'Perseus', 'Hero who killed Medusa, rescued Andromeda, and founded a royal line at Mycenae.'),
  (7, 'Medusa', 'A Gorgon whose gaze turned viewers to stone; her head became Athena''s aegis emblem.'),
  (8, 'Theseus', 'Athenian hero who killed the Minotaur and later became a legendary king of Athens.'),
  (9, 'Minotaur', 'The bull-headed creature kept in the Cretan labyrinth.'),
  (10, 'Ariadne', 'The Cretan princess who gave Theseus the thread that guided him out of the labyrinth.'),
  (11, 'Jason', 'Leader of the Argonauts on the quest for the Golden Fleece.'),
  (12, 'Medea', 'The Colchian princess and sorceress who helped Jason and later took revenge when he betrayed her.'),
  (13, 'Bellerophon', 'Hero who tamed Pegasus and killed the Chimera.'),
  (14, 'hero cult', 'Worship of a dead hero at a tomb or shrine, distinct from Olympian cult.')
) AS c(pos, front, back)
WHERE d.slug = 'agrs28';

-- =====================================================================
-- 4. Troy and the Epic Cycle
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'troy'
CROSS JOIN (VALUES
  (0, 'Judgment of Paris', 'Paris''s choice of Aphrodite over Hera and Athena, which led to the abduction of Helen.'),
  (1, 'Helen', 'Wife of Menelaus whose departure to Troy became the immediate cause of the war.'),
  (2, 'Iliad', 'Homer''s epic of Achilles'' wrath during the Trojan War.'),
  (3, 'menis', 'Wrath, the first word of the Iliad and the theme of Achilles'' anger.'),
  (4, 'Achilles', 'Greatest Greek warrior at Troy, son of Peleus and Thetis.'),
  (5, 'Patroclus', 'Achilles'' companion, whose death drives Achilles back into battle.'),
  (6, 'Hector', 'Troy''s leading defender, killed by Achilles.'),
  (7, 'Odyssey', 'Homer''s epic of Odysseus''s long return from Troy.'),
  (8, 'Odysseus', 'King of Ithaca, famous for cunning; Roman Ulysses.'),
  (9, 'nostos', 'A homecoming journey, the central theme of the Odyssey.'),
  (10, 'xenia', 'Guest-friendship, a sacred obligation protected by Zeus Xenios.'),
  (11, 'Trojan horse', 'The wooden horse used by the Greeks to enter and sack Troy.'),
  (12, 'Aeneas', 'Trojan prince who escaped the city and became the legendary ancestor of Rome.'),
  (13, 'Cassandra', 'Trojan prophetess whose true warnings were never believed.'),
  (14, 'epic cycle', 'The broader set of poems covering the Trojan War beyond the Iliad and Odyssey.')
) AS c(pos, front, back)
WHERE d.slug = 'agrs28';

-- =====================================================================
-- 5. Thebes and Tragic Houses
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'thebes'
CROSS JOIN (VALUES
  (0, 'Cadmus', 'Founder of Thebes, who sowed dragon''s teeth and harvested armed men.'),
  (1, 'Oedipus', 'King of Thebes who unknowingly killed his father and married his mother.'),
  (2, 'Laius', 'King of Thebes and father of Oedipus.'),
  (3, 'Jocasta', 'Queen of Thebes, wife and mother of Oedipus.'),
  (4, 'Sphinx', 'The monster whose riddle Oedipus solved to enter Thebes.'),
  (5, 'Tiresias', 'The blind Theban seer who reveals unwelcome truths to kings.'),
  (6, 'Antigone', 'Daughter of Oedipus who buried her brother against Creon''s decree.'),
  (7, 'Creon', 'Ruler of Thebes who forbade Polynices'' burial.'),
  (8, 'Seven against Thebes', 'The expedition of Polynices and his allies against Eteocles.'),
  (9, 'Epigonoi', 'The sons of the Seven, who later captured Thebes.'),
  (10, 'house of Atreus', 'The cursed Argive royal family of Agamemnon, Clytemnestra, and Orestes.'),
  (11, 'Agamemnon', 'Greek commander at Troy, murdered on his return by Clytemnestra.'),
  (12, 'Orestes', 'Son of Agamemnon who killed Clytemnestra and was pursued by the Furies.'),
  (13, 'Furies', 'Avenging goddesses of blood guilt; Greek Erinyes.'),
  (14, 'miasma', 'Ritual pollution caused by bloodshed or sacrilege, requiring purification.')
) AS c(pos, front, back)
WHERE d.slug = 'agrs28';

-- =====================================================================
-- 6. Death, Afterlife, and Mystery Cult
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'underworld'
CROSS JOIN (VALUES
  (0, 'underworld', 'The realm of the dead ruled by Hades and Persephone.'),
  (1, 'Styx', 'The river of the underworld by which gods swore oaths.'),
  (2, 'Charon', 'The ferryman who carried souls across the underworld waters.'),
  (3, 'Elysium', 'A blessed afterlife region for some favored dead.'),
  (4, 'Tartarus', 'The deep prison of the wicked and of defeated divine enemies.'),
  (5, 'Persephone', 'Daughter of Demeter, abducted by Hades and queen of the underworld for part of the year.'),
  (6, 'Homeric Hymn to Demeter', 'The poem that tells Persephone''s abduction and the origin of the Eleusinian Mysteries.'),
  (7, 'Eleusinian Mysteries', 'Secret rites at Eleusis promising initiates a better fate after death.'),
  (8, 'katabasis', 'A descent to the underworld, undertaken by figures such as Odysseus, Orpheus, and Heracles.'),
  (9, 'Orpheus', 'The singer who entered the underworld to recover Eurydice and lost her by looking back.'),
  (10, 'Eurydice', 'Orpheus''s wife, who died and could not be fully restored from the underworld.'),
  (11, 'Sisyphus', 'A trickster condemned to roll a stone uphill forever.'),
  (12, 'Tantalus', 'A king punished with unreachable food and water.'),
  (13, 'psyche', 'Soul or life-breath; also the name of Eros''s beloved in later myth.'),
  (14, 'shade', 'The insubstantial soul of a dead person in Homeric afterlife imagery.')
) AS c(pos, front, back)
WHERE d.slug = 'agrs28';

-- =====================================================================
-- 7. Mortals, Metamorphosis, and Local Myth
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'mortals'
CROSS JOIN (VALUES
  (0, 'metamorphosis', 'A transformation of a person into an animal, plant, or other form.'),
  (1, 'Daphne', 'A nymph who became a laurel tree to escape Apollo.'),
  (2, 'Narcissus', 'A youth who fell in love with his own reflection and became a flower.'),
  (3, 'Echo', 'A nymph whose speech was reduced to repeating others'' last words.'),
  (4, 'Arachne', 'A weaver turned into a spider after challenging Athena.'),
  (5, 'Pygmalion', 'A sculptor whose ivory statue was brought to life.'),
  (6, 'Pyramus and Thisbe', 'Babylonian lovers whose deaths stained the mulberry.'),
  (7, 'Baucis and Philemon', 'A pious couple rewarded with a shared death and transformation into trees.'),
  (8, 'Io', 'A priestess loved by Zeus and transformed into a cow.'),
  (9, 'Europa', 'A Phoenician princess carried to Crete by Zeus in bull form.'),
  (10, 'Callisto', 'A companion of Artemis transformed into a bear and later a constellation.'),
  (11, 'Niobe', 'A queen whose children were killed after she boasted against Leto.'),
  (12, 'hubris', 'Excessive pride or defiance, often punished by the gods.'),
  (13, 'nemesis', 'Retribution that restores balance after arrogance or excess.'),
  (14, 'aition', 'A myth that explains the origin of a custom, name, or natural feature.')
) AS c(pos, front, back)
WHERE d.slug = 'agrs28';

-- =====================================================================
-- 8. Roman Myth and Foundation
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'rome'
CROSS JOIN (VALUES
  (0, 'Aeneid', 'Virgil''s epic of Aeneas''s journey from Troy to Italy.'),
  (1, 'pietas', 'Roman dutiful devotion to gods, family, and country, embodied by Aeneas.'),
  (2, 'Dido', 'Queen of Carthage whose love for Aeneas ends in abandonment and death.'),
  (3, 'Anchises', 'Aeneas''s father, carried from Troy and later encountered in the underworld.'),
  (4, 'Ascanius', 'Aeneas''s son, also called Iulus, linked to the Julian family.'),
  (5, 'Romulus and Remus', 'Twin sons of Mars raised by a wolf; Romulus founded Rome after killing Remus.'),
  (6, 'Rhea Silvia', 'The Vestal mother of Romulus and Remus.'),
  (7, 'rape of the Sabine women', 'The seizure of Sabine women by early Romans to provide wives for the new city.'),
  (8, 'Numa Pompilius', 'Rome''s second king, credited with founding many religious institutions.'),
  (9, 'Vestal Virgins', 'Priestesses who tended Rome''s sacred hearth fire.'),
  (10, 'Janus', 'The two-faced Roman god of beginnings, doorways, and passages.'),
  (11, 'lares and penates', 'Household gods protecting the home and storeroom.'),
  (12, 'triumph', 'A Roman victory procession in which a general was briefly treated as almost divine.'),
  (13, 'apotheosis', 'Elevation of a mortal, such as Hercules or a Roman emperor, to divine status.'),
  (14, 'euhemerism', 'The theory that gods originated as famous humans later worshipped.')
) AS c(pos, front, back)
WHERE d.slug = 'agrs28';

-- =====================================================================
-- 9. Myth, Ritual, and Interpretation
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'ritual'
CROSS JOIN (VALUES
  (0, 'ritual', 'Repeated religious action, often linked to a myth that explains it.'),
  (1, 'sacrifice', 'An offering to a god, typically an animal in Greek civic cult.'),
  (2, 'libation', 'A poured offering of wine or other liquid.'),
  (3, 'oracle', 'A sanctuary or utterance of divine prophecy, such as Delphi.'),
  (4, 'Pythia', 'The priestess of Apollo at Delphi.'),
  (5, 'omen', 'A sign interpreted as revealing divine will.'),
  (6, 'allegory', 'Reading myth as a coded account of natural, moral, or philosophical truths.'),
  (7, 'rationalization', 'Explaining myth as a distorted memory of ordinary events.'),
  (8, 'structuralism', 'An approach that analyzes myths as systems of binary oppositions.'),
  (9, 'comparative mythology', 'Study of shared motifs across Greek, Roman, and other traditions.'),
  (10, 'reception', 'The later reuse of classical myths in literature, art, and politics.'),
  (11, 'Ovid', 'Roman poet whose Metamorphoses became a major source for later mythography.'),
  (12, 'Apollodorus', 'Author associated with the Library, a handbook of Greek myths.'),
  (13, 'iconography', 'The visual attributes that identify a god or hero, such as Athena''s owl or Heracles'' club.'),
  (14, 'polis religion', 'Civic cult in which myth, festival, and sacrifice bound a Greek city together.')
) AS c(pos, front, back)
WHERE d.slug = 'agrs28';

-- =====================================================================
-- 10. Recurring Motifs and Themes
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'motifs'
CROSS JOIN (VALUES
  (0, 'moira', 'Fate or allotted portion, a limit even gods often respect.'),
  (1, 'themis', 'Divine right order and customary law.'),
  (2, 'dike', 'Justice, especially the restoration of balance after wrongdoing.'),
  (3, 'time', 'Honor or τιμή, the public worth a hero or god claims.'),
  (4, 'geras', 'A prize of honor, such as Briseis in the Iliad.'),
  (5, 'short glorious life', 'The heroic choice of lasting fame over a long obscure life, as Achilles weighs in the Iliad.'),
  (6, 'divine epiphany', 'A god appearing in recognizable or disguised form to a mortal.'),
  (7, 'theoxeny', 'A god visiting mortals in disguise to test hospitality.'),
  (8, 'hospitality test', 'A scene in which hosts are judged by how they treat a stranger.'),
  (9, 'recognition scene', 'A moment of anagnorisis, as when Penelope recognizes Odysseus.'),
  (10, 'katabasis and return', 'The pattern of descent, ordeal, and return with new knowledge.'),
  (11, 'founding myth', 'A story that legitimates a city, people, or institution by tracing its origin.'),
  (12, 'gender inversion', 'Myths in which figures such as the Amazons or Tiresias cross expected gender roles.'),
  (13, 'Amazon', 'A legendary female warrior people, often set against Greek heroes.'),
  (14, 'golden bough', 'The talisman Aeneas must find before entering the underworld in Virgil.')
) AS c(pos, front, back)
WHERE d.slug = 'agrs28';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'agrs28';
