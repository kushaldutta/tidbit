-- Migration 094: MCB 100 — Biochemistry and Molecular Biology, full deck. Catalog row covers protein structure, enzymes, bioenergetics, metabolism, and gene expression.
-- Catalog class id uc-berkeley:mcb100:fa26, slug mcb100.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'uc-berkeley:mcb100:fa26',
  'uc-berkeley',
  'MCB 100',
  'Biochemistry and Molecular Biology',
  'fa26',
  'Molecular Biology'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'uc-berkeley:mcb100:fa26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'uc-berkeley:mcb100:fa26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'mcb100',
  'MCB 100',
  'Biochemistry and Molecular Biology — proteins, enzymes, and metabolism',
  'uc-berkeley:mcb100:fa26',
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
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'mcb100');

DELETE FROM public.tidbits
WHERE category_id = 'mcb100';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'mcb100');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'mcb100');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('aa-structure', 'Amino Acids and Protein Structure', 'Side chains, peptide geometry, and levels of protein organization', 0),
  ('folding', 'Protein Folding and Function', 'Forces that stabilize folds, binding, and allostery', 1),
  ('enzymes', 'Enzyme Kinetics and Catalysis', 'Michaelis-Menten kinetics, inhibition, and catalytic strategies', 2),
  ('bioenergetics', 'Bioenergetics and Thermodynamics', 'Free energy, ATP, and coupled reactions', 3),
  ('glycolysis', 'Glycolysis and Gluconeogenesis', 'Glucose breakdown, regulation, and reverse sugar synthesis', 4),
  ('tca', 'Citric Acid Cycle', 'Acetyl-CoA oxidation, cycle intermediates, and amphibolic roles', 5),
  ('oxphos', 'Oxidative Phosphorylation', 'Electron transport, proton motive force, and ATP synthase', 6),
  ('lipid-n', 'Lipid and Amino Acid Metabolism', 'Fatty acid oxidation, synthesis, nitrogen disposal, and urea', 7),
  ('regulation', 'Metabolic Regulation and Signaling', 'Hormones, energy charge, and pathway control', 8),
  ('gene-expr', 'Nucleic Acids and Gene Expression', 'DNA/RNA structure, replication, transcription, and translation', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'mcb100'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Amino Acids and Protein Structure
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'aa-structure'
CROSS JOIN (VALUES
  (0, 'alpha-amino acid', 'An amino acid with the amino and carboxyl groups attached to the same carbon, the building block of proteins.'),
  (1, 'side chain', 'The variable R group of an amino acid that determines charge, polarity, and size.'),
  (2, 'nonpolar side chain', 'A hydrophobic amino acid group such as alanine, valine, leucine, or phenylalanine.'),
  (3, 'polar uncharged side chain', 'A hydrophilic group that can hydrogen-bond but is not ionized at physiological pH, such as serine or asparagine.'),
  (4, 'acidic side chain', 'A carboxylate-containing group, aspartate or glutamate, that is negatively charged at physiological pH.'),
  (5, 'basic side chain', 'A nitrogen-containing group, lysine, arginine, or histidine, that can be positively charged.'),
  (6, 'peptide bond', 'A planar amide linkage between amino acids, with partial double-bond character.'),
  (7, 'phi and psi angles', 'The backbone dihedral angles that determine polypeptide conformation.'),
  (8, 'alpha helix', 'A right-handed coil stabilized by hydrogen bonds between residue i and i+4.'),
  (9, 'beta sheet', 'An extended structure of strands hydrogen-bonded side by side, parallel or antiparallel.'),
  (10, 'beta turn', 'A tight reversal of chain direction, often involving four residues and a hydrogen bond.'),
  (11, 'primary structure', 'The linear sequence of amino acids in a polypeptide.'),
  (12, 'tertiary structure', 'The three-dimensional fold of one polypeptide, including packing of secondary-structure elements.'),
  (13, 'quaternary structure', 'The assembly of two or more polypeptide subunits.'),
  (14, 'domain', 'An independently folding region of a protein that often has a distinct function.')
) AS c(pos, front, back)
WHERE d.slug = 'mcb100';

-- =====================================================================
-- 2. Protein Folding and Function
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'folding'
CROSS JOIN (VALUES
  (0, 'hydrophobic effect', 'Burial of nonpolar groups away from water, a dominant driving force of protein folding.'),
  (1, 'hydrogen bond', 'A directional interaction between a hydrogen donor and an electronegative acceptor that stabilizes secondary structure.'),
  (2, 'salt bridge', 'An electrostatic interaction between oppositely charged side chains.'),
  (3, 'disulfide bond', 'A covalent link between two cysteines that can stabilize extracellular proteins.'),
  (4, 'Anfinsen experiment', 'The demonstration that a protein can refold spontaneously from its sequence after denaturation.'),
  (5, 'chaperone', 'A protein that helps other proteins fold correctly and reduces aggregation.'),
  (6, 'denaturation', 'Disruption of native structure by heat, pH, or chemicals without hydrolyzing the backbone.'),
  (7, 'ligand', 'A molecule that binds specifically to a protein.'),
  (8, 'binding site', 'The region of a protein complementary in shape and chemistry to its ligand.'),
  (9, 'dissociation constant', 'Kd, the ligand concentration at which half of the binding sites are occupied; lower Kd means tighter binding.'),
  (10, 'myoglobin', 'An oxygen-storage protein with a hyperbolic binding curve.'),
  (11, 'hemoglobin', 'A tetrameric oxygen-transport protein that binds oxygen cooperatively.'),
  (12, 'cooperativity', 'Binding of a ligand at one site that changes affinity at other sites of the same protein.'),
  (13, 'allosteric effector', 'A molecule that binds away from the active site and shifts a protein between functional states.'),
  (14, 'Bohr effect', 'The decrease in hemoglobin oxygen affinity caused by lower pH or higher carbon dioxide.')
) AS c(pos, front, back)
WHERE d.slug = 'mcb100';

-- =====================================================================
-- 3. Enzyme Kinetics and Catalysis
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'enzymes'
CROSS JOIN (VALUES
  (0, 'enzyme', 'A biological catalyst, usually a protein, that speeds a reaction without being consumed.'),
  (1, 'active site', 'The pocket where substrate binds and catalysis occurs.'),
  (2, 'substrate', 'The molecule transformed by an enzyme.'),
  (3, 'activation energy', 'The free-energy barrier between reactants and the transition state; enzymes lower this barrier.'),
  (4, 'transition state', 'The highest-energy arrangement along the reaction path, bound tightly by many enzymes.'),
  (5, 'Michaelis-Menten equation', 'v = Vmax [S] / (Km + [S]), relating initial rate to substrate concentration.'),
  (6, 'Km', 'The substrate concentration at half Vmax; a rough inverse measure of affinity under simplifying assumptions.'),
  (7, 'Vmax', 'The maximum rate when the enzyme is saturated with substrate.'),
  (8, 'kcat', 'The turnover number, equal to Vmax divided by total enzyme concentration.'),
  (9, 'catalytic efficiency', 'kcat/Km, a measure of how well an enzyme converts substrate at low concentration.'),
  (10, 'competitive inhibition', 'Inhibition that raises apparent Km and can be overcome by high substrate.'),
  (11, 'noncompetitive inhibition', 'Inhibition that lowers Vmax without changing Km in the classic model.'),
  (12, 'uncompetitive inhibition', 'Inhibition that binds only the enzyme-substrate complex, lowering both Km and Vmax.'),
  (13, 'Lineweaver-Burk plot', 'A double-reciprocal plot of 1/v versus 1/[S] used to visualize kinetic parameters.'),
  (14, 'induced fit', 'A conformational change of the enzyme after substrate binding that improves complementarity.')
) AS c(pos, front, back)
WHERE d.slug = 'mcb100';

-- =====================================================================
-- 4. Bioenergetics and Thermodynamics
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'bioenergetics'
CROSS JOIN (VALUES
  (0, 'first law of thermodynamics', 'Energy is conserved; it can be transferred or transformed but not created or destroyed.'),
  (1, 'second law of thermodynamics', 'The entropy of the universe increases for spontaneous processes.'),
  (2, 'Gibbs free energy', 'G = H - TS; the sign of delta G predicts whether a process can proceed spontaneously at constant temperature and pressure.'),
  (3, 'exergonic reaction', 'A reaction with negative delta G that releases free energy.'),
  (4, 'endergonic reaction', 'A reaction with positive delta G that requires free-energy input.'),
  (5, 'standard free energy', 'delta G naught prime, the free-energy change under biochemical standard conditions at pH 7.'),
  (6, 'equilibrium constant', 'Keq, related to standard free energy by delta G naught = -RT ln Keq.'),
  (7, 'ATP', 'Adenosine triphosphate, the main short-term energy currency of the cell.'),
  (8, 'phosphoryl transfer', 'Movement of a phosphate group, often from ATP, that can activate a substrate.'),
  (9, 'coupled reaction', 'An endergonic process driven by being linked to a more exergonic process.'),
  (10, 'high-energy phosphate compound', 'A molecule such as ATP or phosphoenolpyruvate with a strongly negative free energy of hydrolysis.'),
  (11, 'redox reaction', 'A reaction that transfers electrons from a reductant to an oxidant.'),
  (12, 'reduction potential', 'A measure of a species tendency to accept electrons; more positive means a stronger oxidant.'),
  (13, 'NAD+', 'A soluble electron carrier that accepts two electrons and one proton to form NADH.'),
  (14, 'FAD', 'A flavin cofactor that can accept one or two electrons, forming FADH2 when fully reduced.')
) AS c(pos, front, back)
WHERE d.slug = 'mcb100';

-- =====================================================================
-- 5. Glycolysis and Gluconeogenesis
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'glycolysis'
CROSS JOIN (VALUES
  (0, 'glycolysis', 'The pathway that converts glucose to two pyruvate molecules, producing ATP and NADH.'),
  (1, 'hexokinase', 'The enzyme that phosphorylates glucose to glucose 6-phosphate, trapping it in the cell.'),
  (2, 'phosphofructokinase-1', 'The committed-step enzyme of glycolysis that phosphorylates fructose 6-phosphate.'),
  (3, 'aldolase', 'The enzyme that splits fructose 1,6-bisphosphate into two triose phosphates.'),
  (4, 'glyceraldehyde 3-phosphate dehydrogenase', 'The glycolytic enzyme that oxidizes an aldehyde and produces NADH plus a high-energy acyl phosphate.'),
  (5, 'pyruvate kinase', 'The enzyme that transfers phosphate from phosphoenolpyruvate to ADP, forming pyruvate and ATP.'),
  (6, 'substrate-level phosphorylation', 'ATP synthesis by direct transfer of a phosphate from a metabolic intermediate to ADP.'),
  (7, 'fermentation', 'Anaerobic regeneration of NAD+ by reducing pyruvate to lactate or ethanol.'),
  (8, 'gluconeogenesis', 'Synthesis of glucose from noncarbohydrate precursors such as lactate, glycerol, and amino acids.'),
  (9, 'pyruvate carboxylase', 'The mitochondrial enzyme that carboxylates pyruvate to oxaloacetate in gluconeogenesis.'),
  (10, 'PEPCK', 'Phosphoenolpyruvate carboxykinase, which converts oxaloacetate to phosphoenolpyruvate.'),
  (11, 'fructose 1,6-bisphosphatase', 'The gluconeogenic enzyme that bypasses the phosphofructokinase step.'),
  (12, 'glucose 6-phosphatase', 'The liver enzyme that releases free glucose from glucose 6-phosphate.'),
  (13, 'Cori cycle', 'The cycle in which muscle lactate is converted to glucose in the liver and returned to muscle.'),
  (14, 'Pasteur effect', 'The slowing of glycolysis when oxygen is available and oxidative phosphorylation supplies ATP.')
) AS c(pos, front, back)
WHERE d.slug = 'mcb100';

-- =====================================================================
-- 6. Citric Acid Cycle
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'tca'
CROSS JOIN (VALUES
  (0, 'pyruvate dehydrogenase', 'The complex that oxidatively decarboxylates pyruvate to acetyl-CoA, linking glycolysis to the citric acid cycle.'),
  (1, 'acetyl-CoA', 'A two-carbon unit attached to coenzyme A, the main fuel entering the citric acid cycle.'),
  (2, 'citric acid cycle', 'The mitochondrial pathway that oxidizes acetyl-CoA to two CO2 and captures electrons in NADH and FADH2.'),
  (3, 'citrate synthase', 'The enzyme that condenses acetyl-CoA with oxaloacetate to form citrate.'),
  (4, 'isocitrate dehydrogenase', 'A regulated cycle enzyme that oxidatively decarboxylates isocitrate to alpha-ketoglutarate.'),
  (5, 'alpha-ketoglutarate dehydrogenase', 'The complex that converts alpha-ketoglutarate to succinyl-CoA, producing NADH and CO2.'),
  (6, 'succinate dehydrogenase', 'The cycle enzyme that is also Complex II of the respiratory chain, producing FADH2.'),
  (7, 'oxaloacetate', 'The four-carbon acceptor that condenses with acetyl-CoA and is regenerated at the end of the cycle.'),
  (8, 'anaplerotic reaction', 'A reaction that replenishes citric acid cycle intermediates, such as pyruvate carboxylase.'),
  (9, 'amphibolic pathway', 'A pathway that serves both catabolic and anabolic roles, as the citric acid cycle does.'),
  (10, 'glyoxylate cycle', 'A plant and microbial shunt that allows net conversion of acetyl-CoA to carbohydrate.'),
  (11, 'thiamine pyrophosphate', 'A cofactor used in oxidative decarboxylation by pyruvate dehydrogenase and alpha-ketoglutarate dehydrogenase.'),
  (12, 'lipoamide', 'A cofactor arm of pyruvate dehydrogenase that carries the acetyl group and redox equivalents.'),
  (13, 'GTP from the cycle', 'The nucleoside triphosphate formed by substrate-level phosphorylation at succinyl-CoA synthetase.'),
  (14, 'cycle regulation', 'Control of the citric acid cycle by energy charge, NADH, and availability of acetyl-CoA and oxaloacetate.')
) AS c(pos, front, back)
WHERE d.slug = 'mcb100';

-- =====================================================================
-- 7. Oxidative Phosphorylation
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'oxphos'
CROSS JOIN (VALUES
  (0, 'electron transport chain', 'A series of mitochondrial complexes that pass electrons from NADH and FADH2 to oxygen.'),
  (1, 'Complex I', 'NADH dehydrogenase, which oxidizes NADH and pumps protons.'),
  (2, 'ubiquinone', 'A lipid-soluble electron carrier that accepts electrons from Complexes I and II.'),
  (3, 'Complex III', 'Cytochrome bc1, which transfers electrons from ubiquinol to cytochrome c and pumps protons.'),
  (4, 'cytochrome c', 'A mobile peripheral membrane protein that carries electrons from Complex III to Complex IV.'),
  (5, 'Complex IV', 'Cytochrome oxidase, which reduces oxygen to water and pumps protons.'),
  (6, 'proton motive force', 'The electrochemical proton gradient across the inner mitochondrial membrane.'),
  (7, 'chemiosmotic theory', 'The idea that electron transport stores energy as a proton gradient used to make ATP.'),
  (8, 'ATP synthase', 'The rotary enzyme that uses proton flow to synthesize ATP from ADP and inorganic phosphate.'),
  (9, 'oxidative phosphorylation', 'ATP synthesis driven by the proton gradient generated during electron transport.'),
  (10, 'P/O ratio', 'The number of ATP molecules formed per pair of electrons transferred to oxygen.'),
  (11, 'uncoupler', 'A compound that dissipates the proton gradient, allowing electron transport without ATP synthesis and releasing heat.'),
  (12, 'oligomycin', 'An inhibitor of ATP synthase that blocks proton flow through the enzyme.'),
  (13, 'rotenone', 'An inhibitor of Complex I.'),
  (14, 'cyanide', 'An inhibitor of Complex IV that blocks reduction of oxygen.')
) AS c(pos, front, back)
WHERE d.slug = 'mcb100';

-- =====================================================================
-- 8. Lipid and Amino Acid Metabolism
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'lipid-n'
CROSS JOIN (VALUES
  (0, 'triacylglycerol', 'A storage lipid with three fatty acids esterified to glycerol.'),
  (1, 'lipolysis', 'Hydrolysis of triacylglycerols to free fatty acids and glycerol.'),
  (2, 'carnitine shuttle', 'The transport system that moves long-chain fatty acyl groups into mitochondria.'),
  (3, 'beta oxidation', 'The spiral pathway that shortens fatty acyl-CoA by two carbons per round, producing acetyl-CoA, NADH, and FADH2.'),
  (4, 'ketone body', 'Acetoacetate, beta-hydroxybutyrate, or acetone, made from acetyl-CoA in liver during fasting.'),
  (5, 'fatty acid synthase', 'The multifunctional enzyme that builds palmitate from acetyl-CoA and malonyl-CoA using NADPH.'),
  (6, 'acetyl-CoA carboxylase', 'The committed-step enzyme of fatty acid synthesis that carboxylates acetyl-CoA to malonyl-CoA.'),
  (7, 'NADPH', 'The reduced cofactor that supplies electrons for biosynthetic reactions such as fatty acid synthesis.'),
  (8, 'transamination', 'Transfer of an amino group from an amino acid to an alpha-keto acid, usually forming glutamate.'),
  (9, 'oxidative deamination', 'Removal of ammonia from glutamate by glutamate dehydrogenase.'),
  (10, 'urea cycle', 'The liver pathway that converts ammonia and aspartate nitrogen into urea for excretion.'),
  (11, 'glucogenic amino acid', 'An amino acid whose carbon skeleton can be converted to glucose.'),
  (12, 'ketogenic amino acid', 'An amino acid whose carbon skeleton yields acetyl-CoA or acetoacetate.'),
  (13, 'nitrogen fixation', 'Biological conversion of N2 to ammonia, carried out by some bacteria and archaea.'),
  (14, 'essential fatty acid', 'A polyunsaturated fatty acid that animals cannot synthesize and must obtain from diet.')
) AS c(pos, front, back)
WHERE d.slug = 'mcb100';

-- =====================================================================
-- 9. Metabolic Regulation and Signaling
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'regulation'
CROSS JOIN (VALUES
  (0, 'energy charge', 'A measure of the cell ATP, ADP, and AMP status that influences metabolic flux.'),
  (1, 'AMP-activated protein kinase', 'A sensor that turns on catabolic pathways and turns off biosynthesis when energy is low.'),
  (2, 'insulin', 'A pancreatic hormone released after a meal that promotes glucose uptake and fuel storage.'),
  (3, 'glucagon', 'A pancreatic hormone released during fasting that promotes glycogen breakdown and gluconeogenesis in liver.'),
  (4, 'epinephrine', 'A stress hormone that mobilizes glucose and fatty acids through G-protein signaling.'),
  (5, 'G protein-coupled receptor', 'A seven-helix membrane receptor that activates heterotrimeric G proteins.'),
  (6, 'cyclic AMP', 'A second messenger made by adenylyl cyclase that activates protein kinase A.'),
  (7, 'protein kinase A', 'A kinase activated by cyclic AMP that phosphorylates metabolic enzymes.'),
  (8, 'glycogen phosphorylase', 'The enzyme that releases glucose 1-phosphate from glycogen.'),
  (9, 'glycogen synthase', 'The enzyme that adds glucose units to glycogen.'),
  (10, 'reciprocal regulation', 'Opposing control of two pathways so that one is active while the other is suppressed.'),
  (11, 'feedforward activation', 'Activation of a later enzyme by an earlier pathway intermediate.'),
  (12, 'feedback inhibition', 'Inhibition of an early pathway enzyme by a downstream product.'),
  (13, 'covalent modification', 'Reversible enzyme control by phosphorylation or other group transfer.'),
  (14, 'allosteric regulation', 'Control of enzyme activity by metabolite binding at a site other than the active site.')
) AS c(pos, front, back)
WHERE d.slug = 'mcb100';

-- =====================================================================
-- 10. Nucleic Acids and Gene Expression
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'gene-expr'
CROSS JOIN (VALUES
  (0, 'DNA double helix', 'Two antiparallel strands wound around each other, held by base pairing and stacking.'),
  (1, 'Chargaff rule', 'In double-stranded DNA, adenine equals thymine and guanine equals cytosine.'),
  (2, 'semiconservative replication', 'DNA copying in which each daughter duplex keeps one parental strand.'),
  (3, 'DNA polymerase', 'An enzyme that synthesizes DNA in the 5-prime to 3-prime direction using a template.'),
  (4, 'Okazaki fragment', 'A short DNA piece made on the lagging strand during replication.'),
  (5, 'RNA polymerase', 'An enzyme that synthesizes RNA from a DNA template.'),
  (6, 'promoter', 'A DNA sequence that binds RNA polymerase and initiates transcription.'),
  (7, 'messenger RNA', 'The RNA copy of a gene that is translated into protein.'),
  (8, 'codon', 'A three-nucleotide unit of mRNA that specifies an amino acid or a stop signal.'),
  (9, 'transfer RNA', 'An adaptor RNA that carries an amino acid and reads a codon with its anticodon.'),
  (10, 'ribosome', 'The RNA-protein machine that translates mRNA into a polypeptide.'),
  (11, 'genetic code', 'The mapping of 64 codons to amino acids and stop signals; the code is degenerate.'),
  (12, 'operon', 'A cluster of bacterial genes transcribed together under one promoter.'),
  (13, 'transcription factor', 'A protein that binds DNA and regulates transcription initiation.'),
  (14, 'mutation', 'A heritable change in DNA sequence that can alter a gene product or its regulation.')
) AS c(pos, front, back)
WHERE d.slug = 'mcb100';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'mcb100';
