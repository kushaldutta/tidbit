-- Migration 106: MCB 102 — Survey of Biochemistry and Molecular Biology, full deck. Catalog: metabolites, macromolecules, metabolic logic, and the molecular basis of genetics and gene expression.
-- Catalog class id uc-berkeley:mcb102:fa26, slug mcb102.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'uc-berkeley:mcb102:fa26',
  'uc-berkeley',
  'MCB 102',
  'Biochemistry and Molecular Biology',
  'fa26',
  'Molecular Biology'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'uc-berkeley:mcb102:fa26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'uc-berkeley:mcb102:fa26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'mcb102',
  'MCB 102',
  'Survey of Biochemistry and Molecular Biology — proteins, metabolism, and gene expression',
  'uc-berkeley:mcb102:fa26',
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
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'mcb102');

DELETE FROM public.tidbits
WHERE category_id = 'mcb102';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'mcb102');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'mcb102');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('water-aa', 'Water, Amino Acids, and Protein Structure', 'pH, side chains, and the four levels of protein organization', 0),
  ('fold-bind', 'Folding, Binding, and Hemoglobin', 'Stability, ligand binding, and cooperative oxygen transport', 1),
  ('enzymes', 'Enzymes and Kinetics', 'Catalysis, Michaelis-Menten parameters, and inhibition', 2),
  ('carbs-lipids', 'Carbohydrates, Lipids, and Membranes', 'Sugars, storage polymers, bilayers, and membrane proteins', 3),
  ('bioenergetics', 'Bioenergetics and Glycolysis', 'Free energy, ATP, glycolysis, and fermentation', 4),
  ('tca-oxphos', 'Citric Acid Cycle and Oxidative Phosphorylation', 'Acetyl-CoA oxidation, electron transport, and ATP synthase', 5),
  ('dna-rna', 'DNA, RNA, and Replication', 'Nucleic acid structure, genomes, and DNA copying', 6),
  ('transcription', 'Transcription and RNA Processing', 'Promoters, polymerases, splicing, and RNA types', 7),
  ('translation', 'Translation and the Genetic Code', 'Codons, tRNA, ribosomes, and protein targeting', 8),
  ('regulation', 'Gene Regulation and Molecular Methods', 'Operons, eukaryotic control, mutation, and recombinant DNA', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'mcb102'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Water, Amino Acids, and Protein Structure
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'water-aa'
CROSS JOIN (VALUES
  (0, 'water polarity', 'The partial charges on water that make it an excellent solvent for ions and polar molecules.'),
  (1, 'hydrogen bond', 'A directional interaction between a hydrogen donor and an electronegative acceptor.'),
  (2, 'hydrophobic effect', 'The tendency of nonpolar groups to cluster away from water.'),
  (3, 'pH', 'The negative log of hydrogen-ion concentration.'),
  (4, 'buffer', 'A solution that resists pH change, typically a weak acid and its conjugate base.'),
  (5, 'Henderson-Hasselbalch equation', 'pH = pKa + log([A-]/[HA]).'),
  (6, 'amino acid', 'A molecule with an amino group and a carboxyl group; proteins use alpha-amino acids.'),
  (7, 'zwitterion', 'A form with a protonated amino group and a deprotonated carboxyl group.'),
  (8, 'isoelectric point', 'The pH at which a molecule has no net charge.'),
  (9, 'peptide bond', 'The planar amide linkage between amino acids.'),
  (10, 'primary structure', 'The amino acid sequence of a polypeptide.'),
  (11, 'alpha helix', 'A right-handed coil stabilized by backbone hydrogen bonds between residue i and i+4.'),
  (12, 'beta sheet', 'Extended strands hydrogen-bonded side by side.'),
  (13, 'tertiary structure', 'The overall three-dimensional fold of one polypeptide.'),
  (14, 'quaternary structure', 'The assembly of multiple polypeptide subunits.')
) AS c(pos, front, back)
WHERE d.slug = 'mcb102';

-- =====================================================================
-- 2. Folding, Binding, and Hemoglobin
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'fold-bind'
CROSS JOIN (VALUES
  (0, 'native fold', 'The functional three-dimensional structure of a protein.'),
  (1, 'denaturation', 'Loss of native structure without breaking the peptide backbone.'),
  (2, 'chaperone', 'A protein that helps other proteins fold and reduces aggregation.'),
  (3, 'ligand', 'A molecule that binds specifically to a protein.'),
  (4, 'dissociation constant', 'Kd, the ligand concentration at half occupancy; lower Kd means tighter binding.'),
  (5, 'myoglobin', 'An oxygen-storage protein with hyperbolic binding.'),
  (6, 'hemoglobin', 'A tetrameric oxygen-transport protein with cooperative binding.'),
  (7, 'cooperativity', 'Binding at one site that changes affinity at other sites.'),
  (8, 'T state', 'The low-affinity tense state of hemoglobin.'),
  (9, 'R state', 'The high-affinity relaxed state of hemoglobin.'),
  (10, 'Bohr effect', 'Lower oxygen affinity of hemoglobin at lower pH or higher carbon dioxide.'),
  (11, '2,3-BPG', 'A red-cell metabolite that lowers hemoglobin oxygen affinity and favors unloading.'),
  (12, 'sickle-cell mutation', 'A Glu-to-Val substitution in beta-globin that causes hemoglobin polymerization.'),
  (13, 'allosteric effector', 'A molecule that binds away from the active site and shifts a protein between states.'),
  (14, 'induced fit', 'A conformational change after ligand binding that improves complementarity.')
) AS c(pos, front, back)
WHERE d.slug = 'mcb102';

-- =====================================================================
-- 3. Enzymes and Kinetics
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'enzymes'
CROSS JOIN (VALUES
  (0, 'enzyme', 'A biological catalyst that speeds a reaction without being consumed.'),
  (1, 'active site', 'The pocket where substrate binds and catalysis occurs.'),
  (2, 'activation energy', 'The free-energy barrier to the transition state; enzymes lower this barrier.'),
  (3, 'transition state', 'The highest-energy arrangement along the reaction path.'),
  (4, 'Michaelis-Menten equation', 'v = Vmax [S] / (Km + [S]).'),
  (5, 'Km', 'The substrate concentration at half Vmax.'),
  (6, 'Vmax', 'The maximum rate when enzyme is saturated with substrate.'),
  (7, 'kcat', 'The turnover number, Vmax divided by total enzyme concentration.'),
  (8, 'catalytic efficiency', 'kcat / Km.'),
  (9, 'competitive inhibition', 'Inhibition that raises apparent Km and can be overcome by high substrate.'),
  (10, 'noncompetitive inhibition', 'Inhibition that lowers Vmax in the classic model.'),
  (11, 'Lineweaver-Burk plot', 'A double-reciprocal plot of 1/v versus 1/[S].'),
  (12, 'serine protease', 'A protease family that uses a catalytic triad including serine.'),
  (13, 'cofactor', 'A nonprotein helper, such as a metal ion or coenzyme, required by some enzymes.'),
  (14, 'zymogen', 'An inactive enzyme precursor activated by proteolytic cleavage.')
) AS c(pos, front, back)
WHERE d.slug = 'mcb102';

-- =====================================================================
-- 4. Carbohydrates, Lipids, and Membranes
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'carbs-lipids'
CROSS JOIN (VALUES
  (0, 'monosaccharide', 'A simple sugar that cannot be hydrolyzed into smaller carbohydrates.'),
  (1, 'glycosidic bond', 'The linkage that joins sugars in oligo- and polysaccharides.'),
  (2, 'starch', 'A plant glucose polymer with alpha linkages, used for energy storage.'),
  (3, 'glycogen', 'A highly branched animal glucose polymer.'),
  (4, 'cellulose', 'A plant structural glucose polymer with beta-1,4 linkages.'),
  (5, 'fatty acid', 'A hydrocarbon chain with a terminal carboxyl group.'),
  (6, 'triacylglycerol', 'A storage lipid with three fatty acids esterified to glycerol.'),
  (7, 'phospholipid', 'An amphipathic membrane lipid with a polar head and hydrophobic tails.'),
  (8, 'lipid bilayer', 'The basic membrane structure, with hydrophobic tails inward and polar heads facing water.'),
  (9, 'fluid mosaic model', 'The view of a membrane as a fluid bilayer with embedded proteins.'),
  (10, 'integral membrane protein', 'A protein embedded in the bilayer, often spanning it.'),
  (11, 'peripheral membrane protein', 'A protein attached to the membrane surface rather than embedded in the core.'),
  (12, 'facilitated diffusion', 'Passive transport through a protein down a concentration gradient.'),
  (13, 'active transport', 'Transport against a gradient, requiring energy input.'),
  (14, 'sodium-potassium pump', 'An ATPase that exports sodium and imports potassium, maintaining membrane gradients.')
) AS c(pos, front, back)
WHERE d.slug = 'mcb102';

-- =====================================================================
-- 5. Bioenergetics and Glycolysis
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'bioenergetics'
CROSS JOIN (VALUES
  (0, 'Gibbs free energy', 'The thermodynamic potential whose change predicts spontaneity at constant T and P.'),
  (1, 'exergonic reaction', 'A reaction with negative delta G.'),
  (2, 'ATP', 'The main short-term energy currency of the cell.'),
  (3, 'coupled reaction', 'An endergonic process driven by linkage to a more exergonic process.'),
  (4, 'NAD+', 'A soluble electron carrier that is reduced to NADH.'),
  (5, 'glycolysis', 'The pathway that converts glucose to two pyruvate, producing ATP and NADH.'),
  (6, 'hexokinase', 'The enzyme that phosphorylates glucose, trapping it in the cell.'),
  (7, 'phosphofructokinase-1', 'The committed-step enzyme of glycolysis.'),
  (8, 'pyruvate kinase', 'The enzyme that forms pyruvate and ATP from phosphoenolpyruvate and ADP.'),
  (9, 'substrate-level phosphorylation', 'ATP synthesis by direct phosphate transfer from a metabolic intermediate.'),
  (10, 'fermentation', 'Anaerobic regeneration of NAD+ by reducing pyruvate to lactate or ethanol.'),
  (11, 'gluconeogenesis', 'Synthesis of glucose from noncarbohydrate precursors.'),
  (12, 'Cori cycle', 'The cycle in which muscle lactate is converted to glucose in the liver.'),
  (13, 'pentose phosphate pathway', 'A pathway that generates NADPH and ribose 5-phosphate.'),
  (14, 'regulation of glycolysis', 'Control at hexokinase, PFK-1, and pyruvate kinase by energy charge and metabolites.')
) AS c(pos, front, back)
WHERE d.slug = 'mcb102';

-- =====================================================================
-- 6. Citric Acid Cycle and Oxidative Phosphorylation
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'tca-oxphos'
CROSS JOIN (VALUES
  (0, 'pyruvate dehydrogenase', 'The complex that converts pyruvate to acetyl-CoA.'),
  (1, 'acetyl-CoA', 'A two-carbon unit that enters the citric acid cycle.'),
  (2, 'citric acid cycle', 'The mitochondrial pathway that oxidizes acetyl-CoA to CO2 and captures electrons.'),
  (3, 'anaplerotic reaction', 'A reaction that replenishes cycle intermediates.'),
  (4, 'electron transport chain', 'Complexes that pass electrons from NADH and FADH2 to oxygen.'),
  (5, 'Complex I', 'NADH dehydrogenase, which oxidizes NADH and pumps protons.'),
  (6, 'ubiquinone', 'A lipid-soluble electron carrier in the inner mitochondrial membrane.'),
  (7, 'cytochrome c', 'A mobile carrier between Complexes III and IV.'),
  (8, 'Complex IV', 'Cytochrome oxidase, which reduces oxygen to water.'),
  (9, 'proton motive force', 'The electrochemical proton gradient across the inner mitochondrial membrane.'),
  (10, 'chemiosmotic theory', 'The idea that electron transport stores energy as a proton gradient used to make ATP.'),
  (11, 'ATP synthase', 'The rotary enzyme that uses proton flow to make ATP.'),
  (12, 'uncoupler', 'A compound that dissipates the proton gradient so electron transport proceeds without ATP synthesis.'),
  (13, 'P/O ratio', 'ATP formed per pair of electrons transferred to oxygen.'),
  (14, 'reactive oxygen species', 'Partially reduced oxygen species that can damage biomolecules.')
) AS c(pos, front, back)
WHERE d.slug = 'mcb102';

-- =====================================================================
-- 7. DNA, RNA, and Replication
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'dna-rna'
CROSS JOIN (VALUES
  (0, 'nucleotide', 'A sugar, phosphate, and nitrogenous base.'),
  (1, 'DNA double helix', 'Two antiparallel strands held by base pairing and stacking.'),
  (2, 'base pairing', 'A with T or U, and G with C.'),
  (3, 'Chargaff rule', 'In double-stranded DNA, A equals T and G equals C.'),
  (4, 'RNA', 'A nucleic acid with ribose and uracil, usually single-stranded.'),
  (5, 'genome', 'The complete DNA sequence of an organism or virus.'),
  (6, 'chromosome', 'A DNA molecule packaged with proteins.'),
  (7, 'semiconservative replication', 'Each daughter duplex keeps one parental strand.'),
  (8, 'DNA polymerase', 'An enzyme that synthesizes DNA 5-prime to 3-prime from a template.'),
  (9, 'helicase', 'An enzyme that unwinds the double helix at the replication fork.'),
  (10, 'primase', 'An enzyme that lays down the RNA primer needed to start a DNA strand.'),
  (11, 'Okazaki fragment', 'A short DNA piece made on the lagging strand.'),
  (12, 'DNA ligase', 'An enzyme that seals nicks by joining DNA ends.'),
  (13, 'telomere', 'A chromosome-end structure that protects against shortening and fusion.'),
  (14, 'PCR', 'Polymerase chain reaction, in vitro DNA amplification by thermal cycling.')
) AS c(pos, front, back)
WHERE d.slug = 'mcb102';

-- =====================================================================
-- 8. Transcription and RNA Processing
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'transcription'
CROSS JOIN (VALUES
  (0, 'transcription', 'Synthesis of RNA from a DNA template.'),
  (1, 'RNA polymerase', 'The enzyme that synthesizes RNA.'),
  (2, 'promoter', 'A DNA sequence that binds RNA polymerase and initiates transcription.'),
  (3, 'template strand', 'The DNA strand read by RNA polymerase.'),
  (4, 'coding strand', 'The DNA strand with the same sequence as the RNA transcript, except T/U.'),
  (5, 'sigma factor', 'A bacterial protein that helps RNA polymerase recognize promoters.'),
  (6, 'transcription factor', 'A protein that binds DNA and regulates transcription initiation.'),
  (7, 'messenger RNA', 'The RNA copy of a gene that is translated into protein.'),
  (8, '5-prime cap', 'A modified guanine added to the start of eukaryotic mRNA.'),
  (9, 'poly-A tail', 'A string of adenines added to the 3-prime end of eukaryotic mRNA.'),
  (10, 'intron', 'A transcribed sequence removed from pre-mRNA.'),
  (11, 'exon', 'A sequence retained in mature mRNA.'),
  (12, 'splicing', 'Removal of introns and joining of exons.'),
  (13, 'alternative splicing', 'Producing different mRNAs from one pre-mRNA by choosing different exons.'),
  (14, 'ribosomal RNA', 'The catalytic and structural RNA of the ribosome.')
) AS c(pos, front, back)
WHERE d.slug = 'mcb102';

-- =====================================================================
-- 9. Translation and the Genetic Code
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'translation'
CROSS JOIN (VALUES
  (0, 'translation', 'Synthesis of a polypeptide from an mRNA template.'),
  (1, 'codon', 'A three-nucleotide unit of mRNA that specifies an amino acid or stop.'),
  (2, 'genetic code', 'The mapping of 64 codons to amino acids and stop signals; the code is degenerate.'),
  (3, 'start codon', 'AUG, which codes for methionine and initiates translation.'),
  (4, 'stop codon', 'UAA, UAG, or UGA, which terminate translation.'),
  (5, 'reading frame', 'The grouping of nucleotides into codons, set by the start site.'),
  (6, 'transfer RNA', 'An adaptor RNA that carries an amino acid and reads a codon with its anticodon.'),
  (7, 'aminoacyl-tRNA synthetase', 'The enzyme that charges a tRNA with its cognate amino acid.'),
  (8, 'ribosome', 'The RNA-protein machine that translates mRNA.'),
  (9, 'A site', 'The ribosomal site that binds incoming aminoacyl-tRNA.'),
  (10, 'P site', 'The ribosomal site that holds the growing peptide.'),
  (11, 'wobble', 'Flexible pairing at the third codon position that lets one tRNA read more than one codon.'),
  (12, 'polysome', 'An mRNA being translated by multiple ribosomes at once.'),
  (13, 'signal sequence', 'An N-terminal peptide that directs a protein to the secretory pathway.'),
  (14, 'chaperonin', 'A barrel-shaped chaperone complex that helps proteins fold.')
) AS c(pos, front, back)
WHERE d.slug = 'mcb102';

-- =====================================================================
-- 10. Gene Regulation and Molecular Methods
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'regulation'
CROSS JOIN (VALUES
  (0, 'operon', 'A cluster of bacterial genes transcribed together under one promoter.'),
  (1, 'lac operon', 'An inducible operon for lactose metabolism, repressed by LacI and activated by CAP.'),
  (2, 'repressor', 'A protein that binds an operator and reduces transcription.'),
  (3, 'activator', 'A protein that increases transcription.'),
  (4, 'attenuation', 'Premature transcription termination controlled by translation in some bacterial operons.'),
  (5, 'chromatin', 'DNA packaged with histones and other proteins.'),
  (6, 'histone acetylation', 'A modification that often loosens chromatin and favors transcription.'),
  (7, 'enhancer', 'A DNA element that can increase transcription from a distance.'),
  (8, 'epigenetics', 'Heritable changes in gene expression that do not change the DNA sequence.'),
  (9, 'mutation', 'A heritable change in DNA sequence.'),
  (10, 'point mutation', 'A change of a single base pair.'),
  (11, 'frameshift mutation', 'An insertion or deletion that shifts the reading frame.'),
  (12, 'restriction enzyme', 'A nuclease that cuts DNA at a specific recognition sequence.'),
  (13, 'plasmid', 'A small circular DNA used as a cloning vector in bacteria.'),
  (14, 'CRISPR', 'A bacterial immune system adapted for targeted genome editing.')
) AS c(pos, front, back)
WHERE d.slug = 'mcb102';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'mcb102';
