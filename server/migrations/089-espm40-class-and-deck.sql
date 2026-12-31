-- Migration 089: ESPM 40 — Insects and Human Society, full deck.
-- Catalog class id uc-berkeley:espm40:fa26, slug espm40.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'uc-berkeley:espm40:fa26',
  'uc-berkeley',
  'ESPM 40',
  'Insects and Human Society',
  'fa26',
  'Environmental Science'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'uc-berkeley:espm40:fa26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'uc-berkeley:espm40:fa26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'espm40',
  'ESPM 40',
  'Insects and Human Society — diversity, ecology, and human impacts',
  'uc-berkeley:espm40:fa26',
  'system',
  true,
  '🪲',
  0
)
ON CONFLICT (slug) DO UPDATE SET
  title       = EXCLUDED.title,
  description = EXCLUDED.description,
  class_id    = EXCLUDED.class_id,
  cover_emoji = EXCLUDED.cover_emoji;

DELETE FROM public.saved_tidbits
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'espm40');

DELETE FROM public.tidbits
WHERE category_id = 'espm40';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'espm40');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'espm40');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('body-plan', 'Insect Body Plan and Diversity', 'Tagmata, cuticle, senses, and why insects dominate animal species counts', 0),
  ('development', 'Development and Life Cycles', 'Metamorphosis, eggs, larvae, pupae, and seasonal timing', 1),
  ('ecology', 'Insect Ecology and Behavior', 'Feeding guilds, communication, defense, and population roles', 2),
  ('plants', 'Plant-Insect Interactions and Pollination', 'Herbivory, plant defenses, pollinators, and coevolution', 3),
  ('agriculture', 'Agricultural Pests and IPM', 'Crop damage, resistance, biological control, and integrated management', 4),
  ('vectors', 'Disease Vectors and Public Health', 'Mosquitoes, other vectors, pathogens, and control principles', 5),
  ('products', 'Insects as Food, Products, and Culture', 'Silk, honey, dyes, entomophagy, and cultural uses', 6),
  ('social', 'Social Insects', 'Eusociality, castes, bees, ants, wasps, and termites', 7),
  ('conservation', 'Conservation and Invasive Insects', 'Decline, habitat, invasive species, and beneficial insect protection', 8),
  ('urban', 'Urban, Forensic, and Beneficial Insects', 'Household pests, beneficials, and insects in built environments', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'espm40'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Insect Body Plan and Diversity
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'body-plan'
CROSS JOIN (VALUES
  (0, 'Insecta', 'The arthropod class whose adults have three body regions, three pairs of legs, and usually one or two pairs of wings.'),
  (1, 'tagmata', 'The functional body regions of an insect: head, thorax, and abdomen.'),
  (2, 'exoskeleton', 'The external cuticle of chitin and protein that supports the body, limits water loss, and provides muscle attachment.'),
  (3, 'sclerite', 'A hardened plate of cuticle separated from neighboring plates by flexible membrane.'),
  (4, 'ecdysis', 'Molting: shedding the old cuticle so the insect can grow a larger one.'),
  (5, 'instar', 'The growth stage between two successive molts.'),
  (6, 'compound eye', 'An eye built from many ommatidia, giving a wide field of view and strong motion detection.'),
  (7, 'ocellus', 'A simple eye that detects light intensity and helps stabilize flight.'),
  (8, 'antenna', 'A paired sensory appendage used for smell, touch, humidity, and sometimes hearing.'),
  (9, 'mandible', 'A jaw-like mouthpart used to bite, chew, or grind food.'),
  (10, 'spiracle', 'An external opening of the tracheal respiratory system, usually along the thorax and abdomen.'),
  (11, 'tracheal system', 'A network of air tubes that delivers oxygen directly to tissues without using blood as the main carrier.'),
  (12, 'Malpighian tubules', 'Excretory organs that dump nitrogenous waste into the hindgut while reclaiming water and ions.'),
  (13, 'hemolymph', 'The insect circulatory fluid that bathes organs in an open body cavity rather than flowing only inside vessels.'),
  (14, 'hexapod', 'An animal with six legs; all insects are hexapods, which distinguishes them from arachnids and crustaceans.')
) AS c(pos, front, back)
WHERE d.slug = 'espm40';

-- =====================================================================
-- 2. Development and Life Cycles
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'development'
CROSS JOIN (VALUES
  (0, 'ametabolous development', 'Little change in form from hatchling to adult, as in silverfish; juveniles look like small wingless adults.'),
  (1, 'hemimetabolous development', 'Incomplete metamorphosis: egg, nymph, adult. Nymphs resemble adults but lack functional wings.'),
  (2, 'holometabolous development', 'Complete metamorphosis: egg, larva, pupa, adult. Larvae and adults often eat different foods and live in different places.'),
  (3, 'nymph', 'The immature stage of a hemimetabolous insect, such as a grasshopper or true bug.'),
  (4, 'larva', 'The immature feeding stage of a holometabolous insect, such as a caterpillar, maggot, or grub.'),
  (5, 'pupa', 'The nonfeeding reorganization stage between larva and adult in complete metamorphosis.'),
  (6, 'chrysalis', 'A butterfly pupa, often exposed and attached by silk rather than enclosed in a cocoon.'),
  (7, 'cocoon', 'A silk covering spun by some larvae, such as moths, around the pupa.'),
  (8, 'imago', 'The adult, reproductively mature stage of an insect.'),
  (9, 'diapause', 'A hormonally programmed pause in development that times life cycles to seasons or harsh conditions.'),
  (10, 'voltinism', 'The number of generations a population completes in one year.'),
  (11, 'chorion', 'The protective outer shell of an insect egg.'),
  (12, 'ovipositor', 'An egg-laying structure, sometimes modified for piercing plants, wood, or hosts.'),
  (13, 'pterygote', 'A winged insect, or a member of a lineage whose ancestors had wings.'),
  (14, 'apterygote', 'A primitively wingless insect, such as a silverfish or bristletail.')
) AS c(pos, front, back)
WHERE d.slug = 'espm40';

-- =====================================================================
-- 3. Insect Ecology and Behavior
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'ecology'
CROSS JOIN (VALUES
  (0, 'herbivore', 'An insect that eats living plant tissue, sap, nectar, pollen, or seeds.'),
  (1, 'predator', 'An insect that captures and eats other animals, often other arthropods.'),
  (2, 'parasitoid', 'An insect whose larva develops in or on a single host and eventually kills that host.'),
  (3, 'decomposer', 'An insect that feeds on dead plants, dung, or carrion and returns nutrients to the ecosystem.'),
  (4, 'pheromone', 'A chemical signal released by one individual that changes the behavior or physiology of another of the same species.'),
  (5, 'kairomone', 'A chemical cue that benefits the receiver rather than the emitter, such as a predator detecting prey odor.'),
  (6, 'stridulation', 'Sound production by rubbing body parts together, as in crickets and some beetles.'),
  (7, 'aposematism', 'Warning coloration that advertises chemical defense, stings, or other unprofitability to predators.'),
  (8, 'mimicry', 'Resemblance of one species to another that changes how predators or prey respond.'),
  (9, 'Batesian mimicry', 'A palatable species resembling a defended model, gaining protection without paying the defense cost.'),
  (10, 'Mullerian mimicry', 'Two or more defended species sharing a warning pattern, so predators learn the signal faster.'),
  (11, 'crypsis', 'Camouflage that reduces detection by matching background color, texture, or shape.'),
  (12, 'territoriality', 'Defense of a space that holds mates, food, or oviposition sites.'),
  (13, 'migration', 'Seasonal long-distance movement, as in monarch butterflies, that tracks resources or climate.'),
  (14, 'keystone consumer', 'A species whose feeding strongly shapes community structure relative to its abundance.')
) AS c(pos, front, back)
WHERE d.slug = 'espm40';

-- =====================================================================
-- 4. Plant-Insect Interactions and Pollination
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'plants'
CROSS JOIN (VALUES
  (0, 'pollination', 'Transfer of pollen from anther to stigma, often carried by insects visiting flowers for nectar or pollen.'),
  (1, 'pollinator', 'An animal that moves pollen between flowers; bees, flies, butterflies, moths, and some beetles and wasps do this work.'),
  (2, 'nectar', 'A sugar-rich floral reward that pays insects for visiting and carrying pollen.'),
  (3, 'pollen basket', 'A fringe of hairs on a honey bee hind leg that packs pollen for transport back to the nest.'),
  (4, 'coevolution', 'Reciprocal evolutionary change in interacting lineages, such as flowers and their specialist pollinators.'),
  (5, 'floral syndrome', 'A suite of flower traits, such as color, scent, and shape, associated with a type of pollinator.'),
  (6, 'herbivory', 'Feeding on living plant tissue, which can reduce growth, reproduction, or survival of the plant.'),
  (7, 'induced defense', 'A plant defense that increases after attack, such as extra toxins or toughness.'),
  (8, 'secondary metabolite', 'A plant chemical not required for basic metabolism that often deters or poisons herbivores.'),
  (9, 'trichome', 'A plant hair that can block small insects, secrete sticky or toxic compounds, or both.'),
  (10, 'leaf miner', 'A larva that feeds inside a leaf, leaving a visible tunnel or blotch.'),
  (11, 'gall', 'An abnormal plant growth induced by an insect that feeds and shelters inside the altered tissue.'),
  (12, 'myrmecophyte', 'A plant that houses ants, often trading food or nest space for protection from herbivores.'),
  (13, 'seed predator', 'An insect that eats seeds, reducing the number of offspring a plant can produce.'),
  (14, 'monophagy', 'Feeding on a single plant species or a very narrow set of hosts.')
) AS c(pos, front, back)
WHERE d.slug = 'espm40';

-- =====================================================================
-- 5. Agricultural Pests and IPM
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'agriculture'
CROSS JOIN (VALUES
  (0, 'economic injury level', 'The pest density at which crop damage equals the cost of control.'),
  (1, 'economic threshold', 'The pest density at which action should start so numbers do not reach the economic injury level.'),
  (2, 'integrated pest management', 'A decision framework that combines monitoring, thresholds, and multiple tactics to keep pests below damaging levels.'),
  (3, 'biological control', 'Use of predators, parasitoids, or pathogens to suppress a pest population.'),
  (4, 'classical biological control', 'Importation and release of a natural enemy from the pest''s native range.'),
  (5, 'conservation biological control', 'Habitat or pesticide practices that protect and boost existing natural enemies.'),
  (6, 'cultural control', 'Farming practices such as rotation, sanitation, or planting date that make the crop less suitable for pests.'),
  (7, 'host-plant resistance', 'Crop traits that reduce pest preference, survival, or damage.'),
  (8, 'insecticide resistance', 'A heritable drop in susceptibility after selection by repeated chemical exposure.'),
  (9, 'refuge strategy', 'Planting untreated crop area so susceptible pests survive and dilute resistance alleles.'),
  (10, 'Bt crop', 'A plant engineered to produce Bacillus thuringiensis proteins that kill certain chewing or boring larvae.'),
  (11, 'secondary pest outbreak', 'A previously minor species becoming damaging after a pesticide removes its natural enemies.'),
  (12, 'trap crop', 'A more attractive planting that draws pests away from the main crop.'),
  (13, 'pheromone mating disruption', 'Flooding a field with synthetic sex pheromone so males fail to find females.'),
  (14, 'degree-day model', 'A heat-accumulation forecast that predicts when insect stages will appear in the field.')
) AS c(pos, front, back)
WHERE d.slug = 'espm40';

-- =====================================================================
-- 6. Disease Vectors and Public Health
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'vectors'
CROSS JOIN (VALUES
  (0, 'vector', 'An organism that carries a pathogen from one host to another.'),
  (1, 'mechanical transmission', 'Pathogen transfer on contaminated mouthparts or body surfaces without development inside the vector.'),
  (2, 'biological transmission', 'Pathogen survival, and often multiplication or development, inside the vector before it infects a new host.'),
  (3, 'Anopheles mosquito', 'The mosquito genus whose females transmit the Plasmodium parasites that cause malaria.'),
  (4, 'Aedes aegypti', 'A day-biting mosquito that thrives near people and transmits dengue, Zika, chikungunya, and yellow fever viruses.'),
  (5, 'Plasmodium', 'The protozoan parasite that causes malaria and must complete part of its life cycle in a mosquito.'),
  (6, 'extrinsic incubation period', 'The time a pathogen needs inside a vector before that vector can infect a new host.'),
  (7, 'vector competence', 'The ability of a vector to acquire, maintain, and transmit a pathogen.'),
  (8, 'vectorial capacity', 'A measure of transmission potential that combines vector density, biting rate, survival, and competence.'),
  (9, 'flea-borne plague', 'Transmission of Yersinia pestis by fleas that bite infected rodents and then people.'),
  (10, 'body louse', 'A clothing-dwelling louse that can transmit epidemic typhus and trench fever.'),
  (11, 'tsetse fly', 'An African biting fly that transmits the trypanosomes that cause sleeping sickness.'),
  (12, 'Chagas disease vector', 'A triatomine kissing bug that transmits Trypanosoma cruzi, often through infected feces near a bite.'),
  (13, 'larval source management', 'Reducing mosquito breeding sites or treating water where larvae develop.'),
  (14, 'insecticide-treated net', 'A bed net coated with insecticide that kills or repels night-biting mosquitoes and reduces malaria risk.')
) AS c(pos, front, back)
WHERE d.slug = 'espm40';

-- =====================================================================
-- 7. Insects as Food, Products, and Culture
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'products'
CROSS JOIN (VALUES
  (0, 'sericulture', 'Rearing silkworms to produce silk from the cocoons of Bombyx mori.'),
  (1, 'Bombyx mori', 'The domesticated silk moth whose larva spins a continuous silk filament around the pupa.'),
  (2, 'silk fibroin', 'The strong protein core of silk fiber, coated by sticky sericin.'),
  (3, 'apiculture', 'Beekeeping: managing honey bee colonies for honey, wax, pollination, or other products.'),
  (4, 'honey', 'A concentrated sugar food that bees make from nectar by reducing water and adding enzymes.'),
  (5, 'beeswax', 'A wax secreted by worker honey bees and used to build comb.'),
  (6, 'propolis', 'A resinous mixture bees collect from plants and use to seal and sanitize the nest.'),
  (7, 'royal jelly', 'A glandular secretion fed to larvae; continuous feeding helps produce a queen rather than a worker.'),
  (8, 'cochineal', 'A scale insect farmed on cactus; its body yields carminic acid, a red dye.'),
  (9, 'shellac', 'A resin secreted by lac insects, historically used in finishes, records, and coatings.'),
  (10, 'entomophagy', 'The practice of eating insects as food.'),
  (11, 'insect protein conversion', 'The high efficiency with which many insects turn feed into body mass compared with cattle or pigs.'),
  (12, 'forensic entomology', 'Using insect succession on remains to estimate time since death and other case details.'),
  (13, 'maggot debridement', 'Medical use of sterile fly larvae to remove dead tissue from wounds.'),
  (14, 'cultural entomology', 'The study of how insects appear in art, religion, language, and everyday social life.')
) AS c(pos, front, back)
WHERE d.slug = 'espm40';

-- =====================================================================
-- 8. Social Insects
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'social'
CROSS JOIN (VALUES
  (0, 'eusociality', 'Social organization with overlapping generations, cooperative brood care, and reproductive division of labor.'),
  (1, 'caste', 'A morphological or behavioral role in a colony, such as queen, worker, or soldier.'),
  (2, 'queen', 'The primary reproductive female in many social insect colonies.'),
  (3, 'worker', 'A usually nonreproductive colony member that forages, builds, nurses brood, or defends the nest.'),
  (4, 'haplodiploidy', 'A sex-determination system in Hymenoptera: unfertilized eggs become haploid males and fertilized eggs become diploid females.'),
  (5, 'honey bee dance language', 'Waggle and round dances that communicate direction and distance of food to nestmates.'),
  (6, 'swarming', 'Colony reproduction in honey bees: the old queen leaves with many workers to found a new nest.'),
  (7, 'superorganism', 'A colony that functions as an integrated unit, with workers acting like tissues of one reproductive body.'),
  (8, 'trophallaxis', 'Mouth-to-mouth or anus-to-mouth exchange of food and chemical cues among nestmates.'),
  (9, 'ant trail pheromone', 'A chemical laid by foraging ants that recruits nestmates to a food source.'),
  (10, 'termite', 'A eusocial insect related to cockroaches that digests cellulose with gut symbionts and lives in colonies with kings and queens.'),
  (11, 'soldier caste', 'A defensive morph with enlarged jaws, chemical sprays, or other weapons that protect the colony.'),
  (12, 'polyethism', 'Age- or caste-based division of labor, such as young bees nursing before they forage.'),
  (13, 'kin selection', 'Selection that favors helping relatives because shared genes can spread through the relatives'' reproduction.'),
  (14, 'colony collapse', 'A sudden loss of worker bees that leaves a hive unable to maintain brood, stores, and defense.')
) AS c(pos, front, back)
WHERE d.slug = 'espm40';

-- =====================================================================
-- 9. Conservation and Invasive Insects
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'conservation'
CROSS JOIN (VALUES
  (0, 'insect decline', 'Documented drops in insect abundance or diversity linked to habitat loss, pesticides, climate, and light pollution.'),
  (1, 'habitat fragmentation', 'Breakup of continuous habitat into smaller patches, which isolates populations and reduces resources.'),
  (2, 'invasive insect', 'A nonnative insect that establishes, spreads, and causes ecological or economic harm.'),
  (3, 'emerald ash borer', 'An invasive beetle whose larvae girdle and kill ash trees by feeding under the bark.'),
  (4, 'spongy moth', 'An invasive defoliator, formerly called gypsy moth, that outbreaks on oaks and many other trees.'),
  (5, 'spotted lanternfly', 'An invasive planthopper that feeds on sap, stresses crops and trees, and excretes honeydew.'),
  (6, 'propagule pressure', 'The number of arriving individuals and introduction events, which strongly predicts invasion success.'),
  (7, 'enemy release', 'The idea that an introduced species thrives partly because specialist enemies were left behind.'),
  (8, 'native pollinator', 'A locally evolved bee, fly, butterfly, or other pollinator, often more specialized than managed honey bees.'),
  (9, 'monarch decline', 'Long-term drops in migratory monarch numbers tied to milkweed loss, climate, and overwintering habitat change.'),
  (10, 'pesticide drift', 'Movement of pesticide off the target site, which can kill nontarget insects in nearby habitat.'),
  (11, 'light pollution', 'Artificial night light that disorients nocturnal insects and disrupts feeding, mating, and migration.'),
  (12, 'insectary planting', 'Flowers or habitat strips grown to feed and shelter predators and parasitoids.'),
  (13, 'umbrella species', 'A species whose protection also conserves habitat used by many other organisms.'),
  (14, 'red list assessment', 'A standardized ranking of extinction risk based on population size, trend, and range.')
) AS c(pos, front, back)
WHERE d.slug = 'espm40';

-- =====================================================================
-- 10. Urban, Forensic, and Beneficial Insects
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'urban'
CROSS JOIN (VALUES
  (0, 'synanthropic insect', 'A species that lives closely with people and human structures, such as cockroaches or house flies.'),
  (1, 'German cockroach', 'A small indoor cockroach that breeds rapidly in kitchens and can contaminate food and trigger allergies.'),
  (2, 'bed bug', 'A wingless blood-feeding bug that hides near sleeping sites and bites at night.'),
  (3, 'house fly', 'A filth fly that breeds in decaying organic matter and can mechanically move pathogens onto food.'),
  (4, 'termite damage', 'Structural wood loss caused by termites feeding on cellulose, often hidden until galleries are extensive.'),
  (5, 'clothes moth', 'A moth whose larvae digest keratin in wool, fur, and other animal fibers.'),
  (6, 'stored-product pest', 'An insect that infests grain, flour, or packaged food, such as weevils and flour beetles.'),
  (7, 'lady beetle', 'A predatory beetle whose larvae and adults eat aphids and other soft-bodied pests.'),
  (8, 'lacewing', 'A beneficial insect whose larvae, called aphid lions, consume aphids and other small prey.'),
  (9, 'hoverfly', 'A fly that mimics bees as an adult and, in many species, eats aphids as a larva while pollinating as an adult.'),
  (10, 'ground beetle', 'A mostly nocturnal predator that hunts caterpillars, slugs, and other soil-surface prey.'),
  (11, 'parasitoid wasp', 'A wasp that lays eggs in or on a host insect; the developing larva consumes and kills the host.'),
  (12, 'blow fly succession', 'A predictable arrival order of carrion flies used to estimate a postmortem interval.'),
  (13, 'accumulated degree hours', 'A temperature-sum method forensic entomologists use to age maggots more precisely than calendar time.'),
  (14, 'integrated urban pest management', 'Inspection, exclusion, sanitation, monitoring, and targeted treatment used instead of routine spraying.')
) AS c(pos, front, back)
WHERE d.slug = 'espm40';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'espm40';
