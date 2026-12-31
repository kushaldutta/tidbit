-- Migration 092: PHYSICS 177 — Principles of Molecular Biophysics, full deck.
-- Catalog class id uc-berkeley:physics177:fa26, slug physics177.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'uc-berkeley:physics177:fa26',
  'uc-berkeley',
  'PHYSICS 177',
  'Principles of Molecular Biophysics',
  'fa26',
  'Physics'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'uc-berkeley:physics177:fa26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'uc-berkeley:physics177:fa26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'physics177',
  'PHYSICS 177',
  'Principles of Molecular Biophysics — free energy, folding, motors, and cellular dynamics',
  'uc-berkeley:physics177:fa26',
  'system',
  true,
  '🧬',
  0
)
ON CONFLICT (slug) DO UPDATE SET
  title       = EXCLUDED.title,
  description = EXCLUDED.description,
  class_id    = EXCLUDED.class_id,
  cover_emoji = EXCLUDED.cover_emoji;

DELETE FROM public.saved_tidbits
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'physics177');

DELETE FROM public.tidbits
WHERE category_id = 'physics177';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'physics177');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'physics177');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('structure', 'Biomolecular Structure', 'Proteins, nucleic acids, lipids, carbohydrates, and structural hierarchy', 0),
  ('forces', 'Forces and Interactions in Water', 'Electrostatics, hydrogen bonds, crowding, and low Reynolds number life', 1),
  ('thermo', 'Free Energy and Entropy', 'Boltzmann weights, chemical potential, binding, and cooperativity basics', 2),
  ('folding', 'Protein Folding and Cooperativity', 'Folding funnels, two-state kinetics, denaturation, and switches', 3),
  ('polymers', 'Polymer Physics of Biopolymers', 'Random walks, persistence length, helix-coil, and DNA mechanics', 4),
  ('motors', 'Molecular Motors and the Cytoskeleton', 'Actin, microtubules, myosin, kinesin, dynein, and stepping', 5),
  ('membranes', 'Membranes, Neurons, and Electrophysiology', 'Membrane potential, ion channels, action potentials, and patch clamp', 6),
  ('motility', 'Bacterial Chemotaxis and Motility', 'Run-and-tumble, flagella, sensing, and low Reynolds swimming', 7),
  ('sensing', 'Photosynthesis, Vision, and Sensing', 'Light capture, phototransduction, receptors, and biological networks', 8),
  ('methods', 'Single-Molecule Methods and Networks', 'Imaging, manipulation, fluorescence, and systems-level biophysics', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'physics177'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Biomolecular Structure
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'structure'
CROSS JOIN (VALUES
  (0, 'amino acid', 'The monomer of proteins, with an amino group, a carboxyl group, and a side chain that sets chemistry and charge.'),
  (1, 'peptide bond', 'The covalent link between the carboxyl carbon of one amino acid and the nitrogen of the next, formed by dehydration.'),
  (2, 'primary structure', 'The linear amino-acid sequence of a protein, which encodes the information for higher-order folding.'),
  (3, 'secondary structure', 'Local backbone patterns such as alpha helices and beta sheets, stabilized mainly by hydrogen bonds.'),
  (4, 'alpha helix', 'A right-handed coil with hydrogen bonds between residues i and i+4, a common secondary-structure element.'),
  (5, 'beta sheet', 'A secondary structure of extended strands hydrogen-bonded side by side, either parallel or antiparallel.'),
  (6, 'tertiary structure', 'The three-dimensional fold of a single polypeptide, set by side-chain packing, hydrophobicity, and other interactions.'),
  (7, 'quaternary structure', 'The arrangement of multiple polypeptide subunits in a protein complex.'),
  (8, 'hydrophobic effect', 'The tendency of nonpolar groups to cluster away from water, a major driving force of protein folding and membrane assembly.'),
  (9, 'DNA double helix', 'Two antiparallel strands wound around each other, with bases paired A-T and G-C inside a sugar-phosphate backbone.'),
  (10, 'RNA secondary structure', 'Base-paired stems and unpaired loops that let RNA fold into functional shapes without a protein partner.'),
  (11, 'phospholipid', 'An amphipathic lipid with a hydrophilic head and hydrophobic tails, the main building block of cell membranes.'),
  (12, 'lipid bilayer', 'A two-leaflet membrane in which hydrophobic tails face inward and hydrophilic heads face water.'),
  (13, 'glycan', 'A carbohydrate chain attached to proteins or lipids that can mediate recognition and stability.'),
  (14, 'intrinsically disordered protein', 'A protein or region that lacks a unique fold yet still binds partners and carries out cellular work.')
) AS c(pos, front, back)
WHERE d.slug = 'physics177';

-- =====================================================================
-- 2. Forces and Interactions in Water
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'forces'
CROSS JOIN (VALUES
  (0, 'hydrogen bond', 'A directional attraction between a hydrogen donor and an electronegative acceptor, crucial for base pairing and secondary structure.'),
  (1, 'van der Waals interaction', 'A short-range attraction from fluctuating dipoles that becomes important when atoms pack tightly.'),
  (2, 'electrostatic interaction', 'Attraction or repulsion between charges, screened by salt and water in the cell.'),
  (3, 'Debye length', 'The distance over which electrostatic potentials are screened in an ionic solution.'),
  (4, 'salt bridge', 'An electrostatic interaction between oppositely charged side chains, often on a protein surface or interface.'),
  (5, 'dielectric constant of water', 'The high polarizability of water that weakens charge-charge interactions compared with vacuum or oil.'),
  (6, 'hydrophobic collapse', 'The burial of nonpolar residues that drives a protein toward a compact molten or folded state.'),
  (7, 'depletion force', 'An entropic attraction between large particles caused by excluding smaller crowders from the gap between them.'),
  (8, 'macromolecular crowding', 'The high concentration of macromolecules in cytoplasm, which favors compact states and association.'),
  (9, 'viscosity', 'A fluid''s resistance to shear; cytoplasm is viscous enough that inertia is negligible for molecules and microbes.'),
  (10, 'Reynolds number', 'The ratio of inertial to viscous forces; for bacteria and molecular machines it is tiny, so motion stops when drive stops.'),
  (11, 'Brownian motion', 'Random thermal jiggling of particles suspended in fluid, the background against which cells must do directed work.'),
  (12, 'diffusion coefficient', 'A measure of how fast a particle spreads by thermal motion, smaller for larger particles and more viscous media.'),
  (13, 'Stokes-Einstein relation', 'D = kT / (6 pi eta r) for a sphere, linking diffusion to temperature, viscosity, and radius.'),
  (14, 'kT', 'The thermal energy scale, about 4.1 pN nm at room temperature, against which molecular forces and binding energies are compared.')
) AS c(pos, front, back)
WHERE d.slug = 'physics177';

-- =====================================================================
-- 3. Free Energy and Entropy
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'thermo'
CROSS JOIN (VALUES
  (0, 'entropy', 'A measure of multiplicity or dispersal of energy; spontaneous processes increase the entropy of the universe.'),
  (1, 'free energy', 'The thermodynamic potential that decreases in spontaneous processes at constant temperature; cells care about differences in G or F.'),
  (2, 'Boltzmann distribution', 'The rule that the probability of a state falls exponentially with its energy in units of kT.'),
  (3, 'partition function', 'The sum of Boltzmann weights over states, from which free energy and average observables can be computed.'),
  (4, 'chemical potential', 'The free-energy cost of adding one particle; gradients of chemical potential drive diffusion and reactions.'),
  (5, 'equilibrium constant', 'The ratio of product to reactant activities at equilibrium, related to standard free-energy change by K = exp(-dG / kT).'),
  (6, 'binding free energy', 'The free-energy change when two molecules associate, combining energetic contacts with entropic costs of losing freedom.'),
  (7, 'dissociation constant Kd', 'The concentration at which half of a receptor is bound; smaller Kd means tighter binding.'),
  (8, 'Langmuir isotherm', 'The hyperbolic occupancy curve for simple one-site binding, theta = [L] / (Kd + [L]).'),
  (9, 'cooperativity', 'Binding or switching in which one event changes the ease of the next, producing steep response curves.'),
  (10, 'Hill coefficient', 'A phenomenological measure of steepness in a binding curve; values above 1 indicate positive cooperativity.'),
  (11, 'two-state transition', 'A switch between two dominant states, such as folded and unfolded, with a free-energy difference that sets the equilibrium ratio.'),
  (12, 'enthalpy-entropy compensation', 'The common pattern that stronger energetic contacts are paid for by lost entropy, so free energy changes less than either term.'),
  (13, 'chemical equilibrium vs steady state', 'Equilibrium has no net flux; a living steady state can hold concentrations constant while continuously dissipating free energy.'),
  (14, 'detailed balance', 'At equilibrium, every forward microscopic transition is matched by its reverse, forbidding net cyclic flux.')
) AS c(pos, front, back)
WHERE d.slug = 'physics177';

-- =====================================================================
-- 4. Protein Folding and Cooperativity
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'folding'
CROSS JOIN (VALUES
  (0, 'protein folding', 'The process by which a polypeptide chain reaches its functional three-dimensional structure.'),
  (1, 'Anfinsen dogma', 'The idea that a protein''s native structure is determined by its amino-acid sequence under physiological conditions.'),
  (2, 'Levinthal paradox', 'The puzzle that a random search of conformations would take longer than the age of the universe, so folding must be guided.'),
  (3, 'folding funnel', 'An energy landscape picture in which many unfolded states drain toward a native basin rather than searching blindly.'),
  (4, 'two-state folder', 'A protein that populates mainly unfolded and folded ensembles, with little accumulation of intermediates.'),
  (5, 'folding rate', 'The speed of reaching the native state, often limited by a free-energy barrier between unfolded and folded basins.'),
  (6, 'phi-value analysis', 'A mutational method that infers which contacts are formed in the folding transition state.'),
  (7, 'molten globule', 'A compact intermediate with native-like secondary structure but loose tertiary packing.'),
  (8, 'denaturation', 'Loss of native structure caused by heat, chemical denaturant, pH, or force.'),
  (9, 'melting temperature Tm', 'The temperature at which folded and unfolded populations are equal for a two-state protein.'),
  (10, 'chaperone', 'A helper protein that binds exposed hydrophobics and reduces misfolding or aggregation without remaining in the final structure.'),
  (11, 'amyloid', 'A highly ordered fibrillar aggregate of misfolded protein, associated with several diseases and also some functional assemblies.'),
  (12, 'allostery', 'Regulation in which binding or modification at one site changes activity at a distant site through conformational coupling.'),
  (13, 'MWC model', 'A concerted allosteric model in which subunits switch together between tense and relaxed states.'),
  (14, 'conformational switch', 'A molecule that toggles between discrete structures, often used as a sensor, latch, or signaling element.')
) AS c(pos, front, back)
WHERE d.slug = 'physics177';

-- =====================================================================
-- 5. Polymer Physics of Biopolymers
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'polymers'
CROSS JOIN (VALUES
  (0, 'random walk polymer', 'A chain whose segments point independently, so the mean-square end-to-end distance grows linearly with contour length.'),
  (1, 'contour length', 'The full length of a polymer measured along its backbone.'),
  (2, 'end-to-end distance', 'The straight-line separation of a chain''s two ends, a standard measure of polymer size.'),
  (3, 'radius of gyration', 'The root-mean-square distance of monomers from the chain''s center of mass.'),
  (4, 'Kuhn length', 'The effective segment length that lets a real chain be treated as a freely jointed random walk.'),
  (5, 'persistence length', 'The distance over which a polymer''s tangent direction remains correlated; DNA is about 50 nm, actin much stiffer.'),
  (6, 'worm-like chain', 'A semiflexible polymer model that interpolates between a rigid rod and a flexible coil.'),
  (7, 'entropic elasticity', 'The restoring force of a stretched polymer that arises because stretching reduces conformational entropy.'),
  (8, 'force-extension curve', 'The relation between applied force and polymer extension, used to measure persistence length and unfolding.'),
  (9, 'Freely jointed chain', 'An ideal polymer of rigid links with no bending energy, whose extension saturates as force grows.'),
  (10, 'helix-coil transition', 'The cooperative switch of a polypeptide or nucleic-acid helix into a disordered coil as temperature or solvent changes.'),
  (11, 'Zimm-Bragg model', 'A statistical model of helix-coil cooperativity with nucleation and propagation parameters.'),
  (12, 'DNA melting', 'Strand separation when thermal energy overcomes base pairing and stacking, occurring over a characteristic temperature range.'),
  (13, 'supercoiling', 'Twist and writhe stored in closed circular DNA, which affects transcription, packing, and enzyme access.'),
  (14, 'polymer brush', 'A dense layer of chains grafted to a surface, whose crowding stretches the chains away from the wall.')
) AS c(pos, front, back)
WHERE d.slug = 'physics177';

-- =====================================================================
-- 6. Molecular Motors and the Cytoskeleton
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'motors'
CROSS JOIN (VALUES
  (0, 'cytoskeleton', 'The network of actin filaments, microtubules, and intermediate filaments that gives cells shape, transport, and force.'),
  (1, 'actin filament', 'A polar helical polymer of actin monomers that supports cell shape, motility, and myosin traffic.'),
  (2, 'microtubule', 'A hollow polar tube of tubulin dimers that organizes intracellular transport and the mitotic spindle.'),
  (3, 'polarity of filaments', 'The structural difference between plus and minus ends, which sets the preferred direction of motor travel.'),
  (4, 'treadmilling', 'Net assembly at one filament end and disassembly at the other, so the polymer appears to move while subunits cycle.'),
  (5, 'dynamic instability', 'The stochastic switching of microtubules between growth and rapid shrinkage.'),
  (6, 'myosin', 'A motor family that walks on actin and powers muscle contraction and many forms of intracellular force.'),
  (7, 'kinesin', 'A motor that typically walks toward microtubule plus ends, carrying vesicles and organelles.'),
  (8, 'dynein', 'A large minus-end-directed microtubule motor involved in cargo transport and flagellar beating.'),
  (9, 'power stroke', 'The force-generating conformational change of a motor after nucleotide-driven binding or hydrolysis steps.'),
  (10, 'hand-over-hand walking', 'The gait in which a two-headed motor alternates leading heads, taking 8 nm steps on microtubules for kinesin.'),
  (11, 'processivity', 'The ability of a motor to take many steps before detaching, essential for long-distance cargo transport.'),
  (12, 'duty ratio', 'The fraction of the ATPase cycle a motor head spends strongly bound to its track.'),
  (13, 'optical tweezers force clamp', 'A single-molecule method that holds a bead at controlled force while a motor or polymerase moves.'),
  (14, 'stall force', 'The opposing load at which a motor''s average velocity drops to zero.')
) AS c(pos, front, back)
WHERE d.slug = 'physics177';

-- =====================================================================
-- 7. Membranes, Neurons, and Electrophysiology
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'membranes'
CROSS JOIN (VALUES
  (0, 'membrane potential', 'The voltage difference across a cell membrane, negative inside at rest in typical animal cells.'),
  (1, 'Nernst potential', 'The equilibrium voltage for one ion species, set by the concentration ratio across the membrane.'),
  (2, 'Goldman equation', 'The resting-potential formula that weights Nernst potentials by the membrane''s relative permeabilities to major ions.'),
  (3, 'ion channel', 'A membrane protein that lets specific ions flow down their electrochemical gradient when open.'),
  (4, 'selectivity filter', 'The narrow channel region that prefers certain ions, such as potassium over sodium.'),
  (5, 'voltage-gated channel', 'A channel whose open probability depends on membrane voltage, enabling action potentials.'),
  (6, 'ligand-gated channel', 'A channel that opens when a chemical transmitter or other ligand binds.'),
  (7, 'patch clamp', 'An electrophysiology method that records current through a tiny membrane patch or a whole cell with a glass pipette.'),
  (8, 'action potential', 'A rapid, all-or-none spike of membrane voltage that propagates along axons.'),
  (9, 'threshold', 'The voltage at which inward sodium current becomes regenerative and an action potential fires.'),
  (10, 'refractory period', 'The interval after a spike when another action potential is harder or impossible to fire.'),
  (11, 'saltatory conduction', 'Jumping of the action potential between nodes of Ranvier on myelinated axons, which speeds signaling.'),
  (12, 'synapse', 'The junction where one neuron communicates with another, chemically or electrically.'),
  (13, 'cable theory', 'The model of dendrites and axons as leaky cables, explaining how voltage decays and spreads in space and time.'),
  (14, 'capacitance of a bilayer', 'The membrane''s ability to store charge, about 1 microfarad per square centimeter, which sets how fast voltage can change.')
) AS c(pos, front, back)
WHERE d.slug = 'physics177';

-- =====================================================================
-- 8. Bacterial Chemotaxis and Motility
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'motility'
CROSS JOIN (VALUES
  (0, 'chemotaxis', 'Directed movement of a cell in response to a chemical gradient.'),
  (1, 'run and tumble', 'The bacterial search strategy of nearly straight swims interrupted by random reorientations.'),
  (2, 'biased random walk', 'A random walk in which runs lengthen when the cell moves up an attractant gradient, producing net drift.'),
  (3, 'flagellum', 'A rotary helical filament that bacteria spin to swim; distinct from the bending eukaryotic flagellum.'),
  (4, 'flagellar motor', 'A rotary ion-driven machine at the base of a bacterial flagellum that can reverse direction.'),
  (5, 'proton motive force', 'The electrochemical gradient of protons that powers the bacterial flagellar motor and ATP synthase.'),
  (6, 'tumble', 'A brief uncoordinated flagellar motion that reorients the cell before the next run.'),
  (7, 'temporal sensing', 'Bacterial comparison of current concentration with recent past, rather than measuring a spatial gradient across the tiny cell body.'),
  (8, 'adaptation in chemotaxis', 'Resetting of receptor sensitivity by methylation so the cell can detect changes over a wide concentration range.'),
  (9, 'CheY', 'The phosphorylated response regulator that binds the flagellar motor and promotes tumbling.'),
  (10, 'perfect adaptation', 'Return of tumbling frequency to baseline after a step change in attractant, even if the new concentration persists.'),
  (11, 'scallop theorem', 'The result that reciprocal motion cannot produce net swimming at zero Reynolds number, so bacteria must use nonreciprocal strokes or rotation.'),
  (12, 'sperm swimming', 'Eukaryotic flagellar beating that pushes a gamete through viscous fluid toward chemical cues from the egg.'),
  (13, 'low Reynolds number swimming', 'Locomotion in which viscosity dominates, so propulsion requires drag asymmetry or continuous rotation rather than inertia.'),
  (14, 'phototaxis', 'Directed movement toward or away from light, used by some microbes to find favorable illumination.')
) AS c(pos, front, back)
WHERE d.slug = 'physics177';

-- =====================================================================
-- 9. Photosynthesis, Vision, and Sensing
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'sensing'
CROSS JOIN (VALUES
  (0, 'photosynthesis', 'The conversion of light energy into chemical free energy, storing it in sugars and oxygen in oxygenic organisms.'),
  (1, 'chlorophyll', 'The green pigment that absorbs photons and starts photosynthetic charge separation.'),
  (2, 'reaction center', 'The protein complex where absorbed light energy drives electron transfer across a membrane.'),
  (3, 'photosystem', 'A light-harvesting antenna plus reaction center that oxidizes water or transfers electrons onward.'),
  (4, 'electron transport chain', 'A series of redox carriers that convert electron flow into a proton gradient.'),
  (5, 'ATP synthase', 'A rotary enzyme that uses proton flow to make ATP, coupling membrane free energy to chemical work.'),
  (6, 'rhodopsin', 'A light-sensitive G-protein-coupled receptor in photoreceptor cells, activated when retinal isomerizes.'),
  (7, 'phototransduction', 'The cascade that converts photon absorption into a change in photoreceptor membrane current.'),
  (8, 'amplification cascade', 'A signaling chain in which one activated molecule turns on many downstream molecules, raising sensitivity.'),
  (9, 'adaptation in vision', 'Adjustment of photoreceptor gain so the eye can operate from starlight to daylight.'),
  (10, 'receptor', 'A protein that detects a ligand or physical cue and starts a cellular response.'),
  (11, 'signal transduction', 'The conversion of an external cue into an intracellular chemical or electrical change.'),
  (12, 'bacterial two-component system', 'A sensor kinase and response regulator pair that lets bacteria respond to environmental signals.'),
  (13, 'gene regulatory network', 'A set of genes and regulators whose interactions produce switches, oscillators, or graded responses.'),
  (14, 'pattern formation', 'The emergence of spatial structure from local reactions and diffusion or growth, as in morphogen gradients.')
) AS c(pos, front, back)
WHERE d.slug = 'physics177';

-- =====================================================================
-- 10. Single-Molecule Methods and Networks
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'methods'
CROSS JOIN (VALUES
  (0, 'single-molecule imaging', 'Detection of individual fluorescent molecules, which reveals heterogeneity hidden in ensemble averages.'),
  (1, 'fluorescence', 'Emission of longer-wavelength light after absorption, used to label and track biomolecules.'),
  (2, 'FRET', 'Forster resonance energy transfer, a distance-dependent coupling between donor and acceptor dyes used as a molecular ruler.'),
  (3, 'GFP', 'Green fluorescent protein, a genetically encoded fluorophore that made live-cell imaging of specific proteins routine.'),
  (4, 'super-resolution microscopy', 'Optical methods that beat the diffraction limit and resolve structures tens of nanometers apart.'),
  (5, 'optical tweezers', 'A focused laser trap that holds and moves micron-scale beads, used to measure piconewton forces on molecules.'),
  (6, 'atomic force microscopy', 'A scanning probe that maps surfaces and can unfold proteins or image membranes at high resolution.'),
  (7, 'cryo-electron microscopy', 'Imaging of flash-frozen specimens with electrons, now able to reconstruct many biomolecular structures at near-atomic detail.'),
  (8, 'X-ray crystallography', 'Diffraction from a crystal that yields atomic coordinates of proteins, nucleic acids, and complexes.'),
  (9, 'NMR spectroscopy', 'A magnetic-resonance method that reports atomic environments and dynamics, useful for smaller proteins in solution.'),
  (10, 'TIRF microscopy', 'Total internal reflection fluorescence, which illuminates only a thin layer near a coverslip and reduces background.'),
  (11, 'single-molecule tracking', 'Following one labeled particle over time to measure diffusion, binding, or directed transport.'),
  (12, 'force spectroscopy', 'Measuring how molecules respond to applied force, revealing unfolding, unbinding, and motor mechanics.'),
  (13, 'systems biophysics', 'The study of how molecular mechanisms produce cell-scale behaviors such as chemotaxis, oscillations, and robust patterning.'),
  (14, 'evolution as a biophysical constraint', 'The idea that physical limits on diffusion, error, energy, and mechanics shape which biological designs can persist.')
) AS c(pos, front, back)
WHERE d.slug = 'physics177';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'physics177';
