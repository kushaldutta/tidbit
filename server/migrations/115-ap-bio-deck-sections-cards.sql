-- Migration 115: AP Biology full deck. Chemistry of life, cells, genetics, evolution, ecology, and gene expression.
-- Catalog class id hs-ap:ap_bio:ap26, slug ap-bio.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'hs-ap:ap_bio:ap26',
  'high-school-ap',
  'AP Biology',
  'AP Biology',
  'ap26',
  'Biology'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'hs-ap:ap_bio:ap26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'hs-ap:ap_bio:ap26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'ap-bio',
  'AP Biology',
  'Cells, genetics, evolution, ecology, and biological systems',
  'hs-ap:ap_bio:ap26',
  'system',
  true,
  '🔬',
  0
)
ON CONFLICT (slug) DO UPDATE SET
  title       = EXCLUDED.title,
  description = EXCLUDED.description,
  class_id    = EXCLUDED.class_id,
  cover_emoji = EXCLUDED.cover_emoji;

DELETE FROM public.saved_tidbits
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'ap-bio');

DELETE FROM public.tidbits
WHERE category_id = 'ap-bio';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-bio');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-bio');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('chem-life', 'Chemistry of Life', 'Water, macromolecules, and biological molecules', 0),
  ('cells', 'Cell Structure and Function', 'Organelles, membranes, and transport', 1),
  ('energy', 'Cellular Energetics', 'Enzymes, respiration, and photosynthesis', 2),
  ('cycle', 'Cell Communication and the Cell Cycle', 'Signaling, mitosis, and regulation', 3),
  ('heredity', 'Heredity', 'Meiosis, Mendelian genetics, and chromosomal inheritance', 4),
  ('gene-exp', 'Gene Expression and Regulation', 'DNA, transcription, translation, and regulation', 5),
  ('evo', 'Natural Selection and Evolution', 'Evidence, mechanisms, and phylogeny', 6),
  ('eco', 'Ecology', 'Populations, communities, and ecosystems', 7),
  ('plants-animals', 'Plant and Animal Form and Function', 'Homeostasis, transport, and response', 8),
  ('bio-skills', 'Experimental Design and Data Analysis', 'Variables, statistics, and scientific reasoning', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'ap-bio'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Chemistry of Life
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'chem-life'
CROSS JOIN (VALUES
  (0, 'polarity of water', 'Unequal sharing of electrons makes water a polar molecule that forms hydrogen bonds.'),
  (1, 'cohesion', 'Water molecules sticking to each other.'),
  (2, 'adhesion', 'Water molecules sticking to other polar surfaces.'),
  (3, 'specific heat of water', 'Water resists temperature change because of hydrogen bonding.'),
  (4, 'carbohydrate', 'A sugar or polymer of sugars used for energy and structure.'),
  (5, 'monosaccharide', 'A simple sugar such as glucose.'),
  (6, 'lipid', 'A hydrophobic molecule such as a fat, phospholipid, or steroid.'),
  (7, 'phospholipid bilayer', 'The basic structure of cell membranes.'),
  (8, 'protein', 'A polymer of amino acids that folds into a functional shape.'),
  (9, 'primary structure', 'The amino acid sequence of a protein.'),
  (10, 'denaturation', 'Loss of a protein''s functional shape due to heat, pH, or chemicals.'),
  (11, 'nucleic acid', 'DNA or RNA, polymers of nucleotides that store or transmit information.'),
  (12, 'enzyme', 'A biological catalyst, usually a protein, that lowers activation energy.'),
  (13, 'active site', 'The region of an enzyme that binds substrate.'),
  (14, 'competitive inhibitor', 'A molecule that binds the active site and blocks substrate.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-bio';

-- =====================================================================
-- 2. Cell Structure and Function
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'cells'
CROSS JOIN (VALUES
  (0, 'prokaryote', 'A cell without a nucleus, such as a bacterium.'),
  (1, 'eukaryote', 'A cell with a nucleus and membrane-bound organelles.'),
  (2, 'nucleus', 'The organelle that houses eukaryotic DNA.'),
  (3, 'ribosome', 'The site of protein synthesis.'),
  (4, 'rough ER', 'Endoplasmic reticulum studded with ribosomes that make secreted or membrane proteins.'),
  (5, 'Golgi apparatus', 'Organelle that modifies, sorts, and ships proteins.'),
  (6, 'mitochondrion', 'Organelle of cellular respiration that produces ATP.'),
  (7, 'chloroplast', 'Organelle of photosynthesis in plants and algae.'),
  (8, 'lysosome', 'Organelle that digests macromolecules and worn-out parts.'),
  (9, 'cytoskeleton', 'Protein filaments that give shape, support, and movement.'),
  (10, 'selective permeability', 'The membrane allows some substances to cross more easily than others.'),
  (11, 'diffusion', 'Net movement of particles from high to low concentration.'),
  (12, 'osmosis', 'Diffusion of water across a selectively permeable membrane.'),
  (13, 'facilitated diffusion', 'Passive transport through a membrane protein.'),
  (14, 'active transport', 'Movement against a gradient that requires energy.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-bio';

-- =====================================================================
-- 3. Cellular Energetics
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'energy'
CROSS JOIN (VALUES
  (0, 'ATP', 'The main energy currency of the cell.'),
  (1, 'endergonic reaction', 'A reaction that requires free-energy input.'),
  (2, 'exergonic reaction', 'A reaction that releases free energy.'),
  (3, 'glycolysis', 'Breakdown of glucose to pyruvate in the cytosol, producing a net of 2 ATP.'),
  (4, 'Krebs cycle', 'The citric acid cycle that oxidizes acetyl-CoA in the mitochondrial matrix.'),
  (5, 'oxidative phosphorylation', 'ATP production using the electron transport chain and chemiosmosis.'),
  (6, 'chemiosmosis', 'ATP synthesis driven by a proton gradient across a membrane.'),
  (7, 'fermentation', 'Anaerobic regeneration of NAD+ so glycolysis can continue.'),
  (8, 'light reactions', 'Photosynthetic steps that capture light energy to make ATP and NADPH.'),
  (9, 'Calvin cycle', 'Light-independent reactions that fix CO2 into sugar.'),
  (10, 'chlorophyll', 'The main photosynthetic pigment that absorbs red and blue light.'),
  (11, 'photosystem', 'A protein-pigment complex that captures light and transfers electrons.'),
  (12, 'rubisco', 'The enzyme that fixes CO2 in the Calvin cycle.'),
  (13, 'aerobic respiration yield', 'Complete oxidation of glucose yields about 30 to 32 ATP in eukaryotes.'),
  (14, 'feedback inhibition', 'A pathway product binds an earlier enzyme and slows the pathway.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-bio';

-- =====================================================================
-- 4. Cell Communication and the Cell Cycle
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'cycle'
CROSS JOIN (VALUES
  (0, 'signal transduction', 'Conversion of an extracellular signal into a cellular response.'),
  (1, 'ligand', 'A signaling molecule that binds a receptor.'),
  (2, 'G protein-coupled receptor', 'A membrane receptor that activates a G protein when a ligand binds.'),
  (3, 'phosphorylation cascade', 'A series of kinase activations that amplifies a signal.'),
  (4, 'second messenger', 'A small intracellular molecule such as cAMP that relays a signal.'),
  (5, 'apoptosis', 'Programmed cell death.'),
  (6, 'cell cycle', 'The ordered sequence of growth, DNA replication, and division.'),
  (7, 'interphase', 'G1, S, and G2, when the cell grows and copies DNA.'),
  (8, 'S phase', 'The stage when DNA is replicated.'),
  (9, 'mitosis', 'Division of the nucleus into two genetically identical nuclei.'),
  (10, 'cytokinesis', 'Division of the cytoplasm after mitosis.'),
  (11, 'cyclin', 'A protein whose concentration cycles and helps regulate the cell cycle.'),
  (12, 'checkpoint', 'A control point that can halt the cycle if conditions are not met.'),
  (13, 'cancer', 'Uncontrolled cell division often caused by failed cell-cycle regulation.'),
  (14, 'quorum sensing', 'Bacterial communication that coordinates behavior based on population density.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-bio';

-- =====================================================================
-- 5. Heredity
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'heredity'
CROSS JOIN (VALUES
  (0, 'meiosis', 'Two divisions that produce haploid gametes from a diploid cell.'),
  (1, 'homologous chromosomes', 'A pair of chromosomes with the same genes, one from each parent.'),
  (2, 'crossing over', 'Exchange of segments between homologous chromosomes in prophase I.'),
  (3, 'independent assortment', 'Random orientation of homologous pairs at metaphase I.'),
  (4, 'haploid', 'Having one set of chromosomes, n.'),
  (5, 'diploid', 'Having two sets of chromosomes, 2n.'),
  (6, 'allele', 'A variant of a gene.'),
  (7, 'genotype', 'The genetic makeup of an organism.'),
  (8, 'phenotype', 'The observable traits of an organism.'),
  (9, 'dominant allele', 'An allele that is expressed in a heterozygote.'),
  (10, 'law of segregation', 'The two alleles for a gene separate during gamete formation.'),
  (11, 'Punnett square', 'A diagram that predicts offspring genotype ratios.'),
  (12, 'incomplete dominance', 'Heterozygotes show a blended phenotype.'),
  (13, 'codominance', 'Both alleles are fully expressed in a heterozygote.'),
  (14, 'sex-linked gene', 'A gene located on a sex chromosome, often the X.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-bio';

-- =====================================================================
-- 6. Gene Expression and Regulation
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'gene-exp'
CROSS JOIN (VALUES
  (0, 'DNA replication', 'Semiconservative copying of DNA before cell division.'),
  (1, 'helicase', 'The enzyme that unwinds the DNA double helix.'),
  (2, 'DNA polymerase', 'The enzyme that adds nucleotides to a growing DNA strand.'),
  (3, 'transcription', 'Synthesis of RNA from a DNA template.'),
  (4, 'mRNA', 'Messenger RNA that carries a gene''s code to a ribosome.'),
  (5, 'codon', 'A three-nucleotide sequence that specifies an amino acid or stop.'),
  (6, 'translation', 'Synthesis of a polypeptide from an mRNA template.'),
  (7, 'tRNA', 'Transfer RNA that brings amino acids to the ribosome.'),
  (8, 'intron', 'A noncoding sequence removed from eukaryotic pre-mRNA.'),
  (9, 'exon', 'A coding sequence retained in mature mRNA.'),
  (10, 'operon', 'A cluster of prokaryotic genes controlled by one promoter.'),
  (11, 'transcription factor', 'A protein that binds DNA and regulates transcription in eukaryotes.'),
  (12, 'epigenetics', 'Heritable changes in gene expression without changes in DNA sequence.'),
  (13, 'mutation', 'A change in DNA sequence.'),
  (14, 'biotechnology PCR', 'Polymerase chain reaction, a method that amplifies a DNA segment.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-bio';

-- =====================================================================
-- 7. Natural Selection and Evolution
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'evo'
CROSS JOIN (VALUES
  (0, 'natural selection', 'Differential survival and reproduction based on heritable traits.'),
  (1, 'fitness', 'Reproductive success relative to others in a population.'),
  (2, 'adaptation', 'A heritable trait that improves fitness in a given environment.'),
  (3, 'genetic drift', 'Random change in allele frequencies, strongest in small populations.'),
  (4, 'bottleneck effect', 'Drift after a population is drastically reduced.'),
  (5, 'founder effect', 'Drift when a small group starts a new population.'),
  (6, 'gene flow', 'Movement of alleles between populations.'),
  (7, 'Hardy-Weinberg equilibrium', 'Allele and genotype frequencies stay constant if no evolution occurs.'),
  (8, 'Hardy-Weinberg equations', 'p + q = 1 and p^2 + 2pq + q^2 = 1.'),
  (9, 'speciation', 'Formation of a new species.'),
  (10, 'allopatric speciation', 'Speciation after geographic isolation.'),
  (11, 'sympatric speciation', 'Speciation without geographic isolation.'),
  (12, 'homologous structures', 'Features with a common ancestry, even if functions differ.'),
  (13, 'analogous structures', 'Features with similar function that evolved independently.'),
  (14, 'phylogenetic tree', 'A diagram of evolutionary relationships among taxa.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-bio';

-- =====================================================================
-- 8. Ecology
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'eco'
CROSS JOIN (VALUES
  (0, 'population', 'Individuals of one species living in the same area.'),
  (1, 'exponential growth', 'Growth at a constant per-capita rate, producing a J-shaped curve.'),
  (2, 'logistic growth', 'Growth that slows as population size approaches carrying capacity.'),
  (3, 'carrying capacity', 'The maximum population size an environment can sustain, K.'),
  (4, 'density-dependent factor', 'A factor whose effect intensifies as population density rises, such as disease.'),
  (5, 'community', 'All populations of different species in an area.'),
  (6, 'niche', 'The role and resource use of a species.'),
  (7, 'competitive exclusion', 'Two species cannot occupy the same niche indefinitely.'),
  (8, 'predation', 'One organism consumes another.'),
  (9, 'mutualism', 'An interaction that benefits both species.'),
  (10, 'keystone species', 'A species with a disproportionately large effect on community structure.'),
  (11, 'trophic level', 'A feeding position in a food web.'),
  (12, 'energy pyramid', 'Energy decreases at higher trophic levels, often about 10 percent transfer.'),
  (13, 'primary productivity', 'The rate at which producers convert energy into biomass.'),
  (14, 'biogeochemical cycle', 'The cycling of elements such as carbon, nitrogen, and water through ecosystems.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-bio';

-- =====================================================================
-- 9. Plant and Animal Form and Function
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'plants-animals'
CROSS JOIN (VALUES
  (0, 'homeostasis', 'Maintenance of a stable internal environment.'),
  (1, 'negative feedback', 'A response that counteracts a change and restores a set point.'),
  (2, 'positive feedback', 'A response that amplifies a change, such as labor contractions.'),
  (3, 'xylem', 'Plant tissue that transports water and minerals.'),
  (4, 'phloem', 'Plant tissue that transports sugars.'),
  (5, 'transpiration', 'Evaporation of water from leaves that pulls water up the xylem.'),
  (6, 'stomata', 'Pores that regulate gas exchange and water loss in leaves.'),
  (7, 'hormone', 'A chemical messenger transported to target cells.'),
  (8, 'neuron', 'A nerve cell that transmits electrical and chemical signals.'),
  (9, 'action potential', 'A rapid change in membrane potential that travels along an axon.'),
  (10, 'synapse', 'A junction where a neuron communicates with another cell.'),
  (11, 'innate immunity', 'Nonspecific defenses present from birth, such as barriers and phagocytes.'),
  (12, 'adaptive immunity', 'Specific defenses involving B and T lymphocytes and memory.'),
  (13, 'antibody', 'A protein that binds a specific antigen.'),
  (14, 'thermoregulation', 'Maintaining body temperature within a functional range.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-bio';

-- =====================================================================
-- 10. Experimental Design and Data Analysis
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'bio-skills'
CROSS JOIN (VALUES
  (0, 'hypothesis', 'A testable explanation for an observation.'),
  (1, 'null hypothesis', 'A statement of no effect or no difference, used in statistical tests.'),
  (2, 'independent variable', 'The factor deliberately changed in an experiment.'),
  (3, 'dependent variable', 'The factor measured as a response.'),
  (4, 'control group', 'A group that does not receive the experimental treatment.'),
  (5, 'constant', 'A factor kept the same across experimental groups.'),
  (6, 'sample size', 'The number of observations; larger samples usually give more reliable results.'),
  (7, 'mean', 'The average of a data set.'),
  (8, 'standard error', 'A measure of how precisely a sample mean estimates a population mean.'),
  (9, 'chi-square test', 'A test comparing observed and expected counts.'),
  (10, 'cladogram', 'A branching diagram based on shared derived characters.'),
  (11, 'BLAST idea', 'Comparing a sequence with databases to find similar sequences.'),
  (12, 'gel electrophoresis', 'Separating DNA fragments by size in an electric field.'),
  (13, 'restriction enzyme', 'An enzyme that cuts DNA at a specific sequence.'),
  (14, 'scientific claim', 'A statement supported by evidence and reasoning.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-bio';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'ap-bio';
