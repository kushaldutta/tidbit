-- Migration 114: AP Chemistry full deck. Atomic structure, bonding, kinetics, equilibrium, acids, thermodynamics, and electrochemistry.
-- Catalog class id hs-ap:ap_chem:ap26, slug ap-chem.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'hs-ap:ap_chem:ap26',
  'high-school-ap',
  'AP Chemistry',
  'AP Chemistry',
  'ap26',
  'Chemistry'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'hs-ap:ap_chem:ap26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'hs-ap:ap_chem:ap26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'ap-chem',
  'AP Chemistry',
  'Atomic structure, bonding, thermodynamics, and chemical reactions',
  'hs-ap:ap_chem:ap26',
  'system',
  true,
  '🧪',
  0
)
ON CONFLICT (slug) DO UPDATE SET
  title       = EXCLUDED.title,
  description = EXCLUDED.description,
  class_id    = EXCLUDED.class_id,
  cover_emoji = EXCLUDED.cover_emoji;

DELETE FROM public.saved_tidbits
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'ap-chem');

DELETE FROM public.tidbits
WHERE category_id = 'ap-chem';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-chem');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-chem');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('atoms', 'Atomic Structure and Properties', 'Moles, spectra, electron configuration, and periodic trends', 0),
  ('bonding', 'Bonding and Intermolecular Forces', 'Ionic, covalent, metallic bonding, and IMFs', 1),
  ('stoich', 'Chemical Reactions and Stoichiometry', 'Equations, limiting reactants, and solution stoichiometry', 2),
  ('kinetics', 'Kinetics', 'Rates, rate laws, mechanisms, and catalysis', 3),
  ('thermo', 'Thermodynamics', 'Enthalpy, entropy, free energy, and spontaneity', 4),
  ('eq', 'Equilibrium', 'K, Q, Le Chatelier, and solubility', 5),
  ('acids', 'Acids and Bases', 'pH, buffers, titrations, and Ka/Kb', 6),
  ('electro', 'Electrochemistry', 'Redox, galvanic and electrolytic cells', 7),
  ('apps', 'Applications of Thermodynamics and Kinetics', 'Connecting K, G, rates, and experimental design', 8),
  ('gases-solids', 'Gases, Liquids, Solids, and Solutions', 'IMFs in bulk matter and solution properties', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'ap-chem'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Atomic Structure and Properties
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'atoms'
CROSS JOIN (VALUES
  (0, 'mole', '6.022 x 10^23 particles of a substance.'),
  (1, 'molar mass', 'The mass of one mole of a substance, in grams per mole.'),
  (2, 'empirical formula', 'The simplest whole-number ratio of atoms in a compound.'),
  (3, 'molecular formula', 'The actual number of each atom in a molecule.'),
  (4, 'isotope', 'Atoms of the same element with different numbers of neutrons.'),
  (5, 'mass spectrometry', 'A method that separates ions by mass-to-charge ratio to find isotopic composition.'),
  (6, 'photoelectron spectroscopy', 'A technique that measures ionization energies of electrons in an atom.'),
  (7, 'electron configuration', 'The arrangement of electrons in orbitals of an atom or ion.'),
  (8, 'Aufbau principle', 'Electrons fill lower-energy orbitals before higher-energy orbitals.'),
  (9, 'Hund rule', 'Electrons occupy degenerate orbitals singly before pairing.'),
  (10, 'Pauli exclusion', 'No two electrons in an atom can have the same four quantum numbers.'),
  (11, 'atomic radius trend', 'Atomic radius generally decreases across a period and increases down a group.'),
  (12, 'ionization energy', 'The energy required to remove an electron from a gaseous atom or ion.'),
  (13, 'electronegativity', 'An atom''s attraction for shared electrons in a bond.'),
  (14, 'effective nuclear charge', 'The net positive charge experienced by a valence electron.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-chem';

-- =====================================================================
-- 2. Bonding and Intermolecular Forces
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'bonding'
CROSS JOIN (VALUES
  (0, 'ionic bond', 'Attraction between oppositely charged ions, typically metal and nonmetal.'),
  (1, 'covalent bond', 'A bond formed by sharing electron pairs between atoms.'),
  (2, 'metallic bond', 'Attraction between metal cations and a sea of delocalized electrons.'),
  (3, 'Lewis structure', 'A diagram showing valence electrons as dots and bonds as lines.'),
  (4, 'formal charge', 'Valence electrons minus nonbonding electrons minus half of bonding electrons.'),
  (5, 'resonance', 'Multiple valid Lewis structures that together describe electron delocalization.'),
  (6, 'VSEPR', 'A model that predicts molecular shape from electron-pair repulsion.'),
  (7, 'hybridization', 'Mixing atomic orbitals to form equivalent bonding orbitals such as sp3.'),
  (8, 'sigma bond', 'A bond with electron density along the internuclear axis.'),
  (9, 'pi bond', 'A bond with electron density above and below the internuclear axis.'),
  (10, 'London dispersion', 'Temporary dipole attractions present in all molecules.'),
  (11, 'dipole-dipole force', 'Attraction between permanent dipoles of polar molecules.'),
  (12, 'hydrogen bonding', 'A strong dipole attraction when H is bonded to N, O, or F.'),
  (13, 'ion-dipole force', 'Attraction between an ion and a polar molecule, important in solutions.'),
  (14, 'network covalent solid', 'A solid such as diamond held by a continuous network of covalent bonds.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-chem';

-- =====================================================================
-- 3. Chemical Reactions and Stoichiometry
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'stoich'
CROSS JOIN (VALUES
  (0, 'balanced equation', 'A chemical equation with equal numbers of each atom on both sides.'),
  (1, 'limiting reactant', 'The reactant that is completely consumed and limits product formation.'),
  (2, 'excess reactant', 'A reactant that remains after the limiting reactant is used up.'),
  (3, 'percent yield', 'Actual yield divided by theoretical yield, times 100.'),
  (4, 'theoretical yield', 'The maximum product amount predicted by stoichiometry.'),
  (5, 'molarity', 'Moles of solute per liter of solution.'),
  (6, 'dilution', 'M1 V1 = M2 V2 for adding solvent to a solution.'),
  (7, 'precipitation reaction', 'A reaction that forms an insoluble solid from aqueous ions.'),
  (8, 'net ionic equation', 'An equation showing only the species that actually react.'),
  (9, 'spectator ion', 'An ion present in solution that does not participate in the reaction.'),
  (10, 'acid-base titration', 'A procedure that uses a known solution to determine an unknown concentration.'),
  (11, 'equivalence point', 'The titration point at which stoichiometric amounts of reactants have mixed.'),
  (12, 'redox reaction', 'A reaction involving transfer of electrons.'),
  (13, 'oxidation number', 'A bookkeeping charge assigned to an atom in a compound.'),
  (14, 'combustion', 'A rapid reaction with oxygen that typically produces CO2 and H2O for hydrocarbons.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-chem';

-- =====================================================================
-- 4. Kinetics
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'kinetics'
CROSS JOIN (VALUES
  (0, 'reaction rate', 'The change in concentration of a reactant or product per unit time.'),
  (1, 'rate law', 'An equation relating rate to reactant concentrations, rate = k [A]^m [B]^n.'),
  (2, 'rate constant', 'The proportionality constant k in a rate law.'),
  (3, 'reaction order', 'The exponent of a concentration in the rate law.'),
  (4, 'half-life', 'The time required for a reactant concentration to fall to half its initial value.'),
  (5, 'first-order reaction', 'A reaction whose rate is proportional to one reactant concentration.'),
  (6, 'second-order reaction', 'A reaction whose rate depends on concentration squared or on two first-order terms.'),
  (7, 'zero-order reaction', 'A reaction whose rate is independent of reactant concentration.'),
  (8, 'activation energy', 'The minimum energy needed for a reaction to occur.'),
  (9, 'Arrhenius equation', 'k = A e^(-Ea/RT), relating rate constant to temperature.'),
  (10, 'elementary step', 'A single molecular event in a reaction mechanism.'),
  (11, 'rate-determining step', 'The slowest elementary step that limits the overall rate.'),
  (12, 'intermediate', 'A species produced in one step and consumed in a later step.'),
  (13, 'catalyst', 'A substance that speeds a reaction by providing a lower-energy pathway.'),
  (14, 'collision theory', 'Reactions occur when particles collide with sufficient energy and proper orientation.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-chem';

-- =====================================================================
-- 5. Thermodynamics
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'thermo'
CROSS JOIN (VALUES
  (0, 'system and surroundings', 'The system is the part studied; the surroundings are everything else.'),
  (1, 'enthalpy', 'Heat transferred at constant pressure, H.'),
  (2, 'exothermic', 'A process that releases heat to the surroundings, negative delta H.'),
  (3, 'endothermic', 'A process that absorbs heat from the surroundings, positive delta H.'),
  (4, 'Hess law', 'Enthalpy change is independent of path and can be found by adding steps.'),
  (5, 'standard enthalpy of formation', 'Enthalpy change when one mole of a compound forms from elements in standard states.'),
  (6, 'bond enthalpy', 'Energy needed to break one mole of a given bond in the gas phase.'),
  (7, 'calorimetry', 'Measuring heat transfer using temperature change, q = mc delta T.'),
  (8, 'entropy', 'A measure of energy dispersal or the number of accessible microstates.'),
  (9, 'second law', 'The entropy of the universe increases for a spontaneous process.'),
  (10, 'Gibbs free energy', 'G = H - TS; delta G < 0 indicates a spontaneous process at constant T and P.'),
  (11, 'standard free energy', 'delta G naught, free-energy change under standard conditions.'),
  (12, 'thermodynamic vs kinetic control', 'A reaction may be spontaneous yet slow if activation energy is high.'),
  (13, 'coupled reactions', 'A spontaneous process can drive a nonspontaneous one when they share an intermediate.'),
  (14, 'state function', 'A property that depends only on the current state, such as H, S, and G.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-chem';

-- =====================================================================
-- 6. Equilibrium
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'eq'
CROSS JOIN (VALUES
  (0, 'chemical equilibrium', 'A state in which forward and reverse rates are equal and concentrations are constant.'),
  (1, 'equilibrium constant K', 'The ratio of product to reactant concentrations or pressures at equilibrium, each raised to stoichiometric powers.'),
  (2, 'reaction quotient Q', 'The same ratio as K, evaluated at any moment.'),
  (3, 'Q vs K', 'If Q < K the reaction proceeds forward; if Q > K it proceeds reverse.'),
  (4, 'Kc and Kp', 'Equilibrium constants in concentration and in partial pressure.'),
  (5, 'Le Chatelier principle', 'A system at equilibrium shifts to counteract a stress.'),
  (6, 'ICE table', 'Initial, change, equilibrium bookkeeping for equilibrium calculations.'),
  (7, 'Ksp', 'The solubility product constant for a sparingly soluble salt.'),
  (8, 'common-ion effect', 'Reduced solubility of a salt when a shared ion is already present.'),
  (9, 'molar solubility', 'Moles of a solid that dissolve per liter of solution.'),
  (10, 'heterogeneous equilibrium', 'Pure solids and liquids are omitted from the K expression.'),
  (11, 'large K', 'Equilibrium lies toward products.'),
  (12, 'small K', 'Equilibrium lies toward reactants.'),
  (13, 'van''t Hoff idea', 'K changes with temperature according to whether the reaction is exo- or endothermic.'),
  (14, 'solubility and pH', 'Salts of weak acids or bases often dissolve more in acidic or basic solution.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-chem';

-- =====================================================================
-- 7. Acids and Bases
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'acids'
CROSS JOIN (VALUES
  (0, 'Bronsted-Lowry acid', 'A proton donor.'),
  (1, 'Bronsted-Lowry base', 'A proton acceptor.'),
  (2, 'conjugate pair', 'An acid and base that differ by one H+.'),
  (3, 'pH', '-log[H+].'),
  (4, 'Kw', 'The autoionization constant of water, 1.0 x 10^-14 at 25 C.'),
  (5, 'strong acid', 'An acid that ionizes essentially completely in water.'),
  (6, 'weak acid', 'An acid that ionizes only partially, described by Ka.'),
  (7, 'Ka', 'The acid dissociation constant.'),
  (8, 'Kb', 'The base dissociation constant.'),
  (9, 'percent ionization', 'The fraction of a weak acid or base that has ionized, times 100.'),
  (10, 'buffer', 'A solution of a weak acid and its conjugate base that resists pH change.'),
  (11, 'Henderson-Hasselbalch', 'pH = pKa + log([A-]/[HA]) for a buffer.'),
  (12, 'polyprotic acid', 'An acid that can donate more than one proton.'),
  (13, 'salt hydrolysis', 'Reaction of a salt ion with water that can make a solution acidic or basic.'),
  (14, 'titration curve', 'A plot of pH versus volume of titrant added.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-chem';

-- =====================================================================
-- 8. Electrochemistry
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'electro'
CROSS JOIN (VALUES
  (0, 'oxidation', 'Loss of electrons.'),
  (1, 'reduction', 'Gain of electrons.'),
  (2, 'oxidizing agent', 'The species that is reduced and causes oxidation of another species.'),
  (3, 'reducing agent', 'The species that is oxidized and causes reduction of another species.'),
  (4, 'half-reaction', 'The oxidation or reduction portion of a redox reaction.'),
  (5, 'galvanic cell', 'A spontaneous electrochemical cell that produces electrical work.'),
  (6, 'electrolytic cell', 'A cell that uses electrical work to drive a nonspontaneous reaction.'),
  (7, 'anode', 'The electrode where oxidation occurs.'),
  (8, 'cathode', 'The electrode where reduction occurs.'),
  (9, 'salt bridge', 'A connection that allows ion flow to keep charge balanced in a galvanic cell.'),
  (10, 'standard cell potential', 'E cell naught = E cathode naught - E anode naught.'),
  (11, 'Nernst equation', 'Relates cell potential to concentrations or pressures.'),
  (12, 'Faraday constant', 'Charge of one mole of electrons, about 96485 C/mol.'),
  (13, 'electroplating', 'Depositing a metal onto a surface using electrolysis.'),
  (14, 'delta G and E', 'delta G = -n F E; a positive E corresponds to a spontaneous cell reaction.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-chem';

-- =====================================================================
-- 9. Applications of Thermodynamics and Kinetics
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'apps'
CROSS JOIN (VALUES
  (0, 'delta G naught and K', 'delta G naught = -RT ln K.'),
  (1, 'coupled equilibrium', 'Adding reactions multiplies their K values.'),
  (2, 'temperature and K', 'Raising T increases K for an endothermic reaction and decreases K for an exothermic reaction.'),
  (3, 'catalyst and equilibrium', 'A catalyst speeds approach to equilibrium without changing K.'),
  (4, 'mechanism consistency', 'A proposed mechanism must add to the overall reaction and match the experimental rate law.'),
  (5, 'steady-state approximation', 'Assuming intermediate concentration changes slowly to derive a rate law.'),
  (6, 'spectroscopy for rate', 'Using absorbance versus time to follow concentration, often with Beer law.'),
  (7, 'Beer-Lambert law', 'Absorbance is proportional to concentration and path length.'),
  (8, 'chromatography', 'Separating mixture components by differential attraction to stationary and mobile phases.'),
  (9, 'distillation', 'Separating liquids by differences in boiling point.'),
  (10, 'gravimetric analysis', 'Determining amount of analyte by mass of a precipitate.'),
  (11, 'error vs uncertainty', 'Error is deviation from a true value; uncertainty is the range of a measurement.'),
  (12, 'significant figures in logs', 'For pH, digits after the decimal reflect significant figures in the concentration.'),
  (13, 'percent composition', 'Mass percent of each element in a compound.'),
  (14, 'hydrate', 'An ionic solid that contains a definite number of water molecules.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-chem';

-- =====================================================================
-- 10. Gases, Liquids, Solids, and Solutions
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'gases-solids'
CROSS JOIN (VALUES
  (0, 'ideal gas law', 'PV = nRT.'),
  (1, 'kinetic molecular theory', 'Gas particles are in constant random motion with negligible volume and no attractions.'),
  (2, 'partial pressure', 'The pressure one gas would exert if it alone occupied the container.'),
  (3, 'Dalton law', 'Total pressure is the sum of partial pressures.'),
  (4, 'effusion', 'Escape of gas through a tiny hole; lighter gases effuse faster.'),
  (5, 'real gas deviation', 'Gases deviate from ideal behavior at high pressure and low temperature.'),
  (6, 'vapor pressure', 'Pressure of vapor in equilibrium with its liquid.'),
  (7, 'boiling point', 'Temperature at which vapor pressure equals external pressure.'),
  (8, 'phase diagram', 'A plot of pressure versus temperature showing solid, liquid, and gas regions.'),
  (9, 'triple point', 'The unique T and P where solid, liquid, and gas coexist.'),
  (10, 'unit cell', 'The smallest repeating unit of a crystal lattice.'),
  (11, 'alloy', 'A mixture of metals, or a metal with another element.'),
  (12, 'Henry law', 'Gas solubility is proportional to partial pressure above the solution.'),
  (13, 'colligative property', 'A property that depends on the number of solute particles, such as boiling-point elevation.'),
  (14, 'van''t Hoff factor', 'The number of particles a solute produces in solution.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-chem';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'ap-chem';
