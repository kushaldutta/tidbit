-- Migration 117: AP Physics 2 full deck. Fluids, thermodynamics, electrostatics, magnetism, optics, and modern physics.
-- Catalog class id hs-ap:ap_phys2:ap26, slug ap-phys2.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'hs-ap:ap_phys2:ap26',
  'high-school-ap',
  'AP Physics 2',
  'AP Physics 2: Algebra-Based',
  'ap26',
  'Physics'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'hs-ap:ap_phys2:ap26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'hs-ap:ap_phys2:ap26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'ap-phys2',
  'AP Physics 2',
  'Fluid mechanics, thermodynamics, optics, and modern physics',
  'hs-ap:ap_phys2:ap26',
  'system',
  true,
  '⚛️',
  0
)
ON CONFLICT (slug) DO UPDATE SET
  title       = EXCLUDED.title,
  description = EXCLUDED.description,
  class_id    = EXCLUDED.class_id,
  cover_emoji = EXCLUDED.cover_emoji;

DELETE FROM public.saved_tidbits
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'ap-phys2');

DELETE FROM public.tidbits
WHERE category_id = 'ap-phys2';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-phys2');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-phys2');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('fluids2', 'Fluids', 'Statics, dynamics, and applications', 0),
  ('thermo2', 'Thermodynamics', 'Temperature, heat, laws, and engines', 1),
  ('efield', 'Electric Force, Field, and Potential', 'Charges, fields, potential, and capacitors', 2),
  ('circuits2', 'Electric Circuits', 'RC circuits, power, and Kirchhoff laws', 3),
  ('mag2', 'Magnetism and Electromagnetic Induction', 'Magnetic forces, fields, and Faraday law', 4),
  ('optics2', 'Geometric and Physical Optics', 'Reflection, refraction, lenses, and interference', 5),
  ('modern2', 'Quantum, Atomic, and Nuclear Physics', 'Photons, atoms, and nuclei', 6),
  ('kinetic2', 'Kinetic Theory and Ideal Gases', 'Microscopic models of gases', 7),
  ('waves-em', 'Electromagnetic Waves and Polarization', 'Spectrum, intensity, and polarization', 8),
  ('phys2-skills', 'Labs, Graphs, and Model Reasoning', 'Experimental skills for fluids, circuits, and optics', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'ap-phys2'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Fluids
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'fluids2'
CROSS JOIN (VALUES
  (0, 'fluid', 'A substance that flows, including liquids and gases.'),
  (1, 'specific gravity', 'Density of a substance divided by the density of water.'),
  (2, 'Pascal unit', 'The SI unit of pressure, one newton per square meter.'),
  (3, 'hydraulic lift', 'A device that uses Pascal principle to multiply force.'),
  (4, 'buoyancy of a submerged object', 'If average density exceeds fluid density, the object sinks.'),
  (5, 'continuity in a pipe', 'Fluid speeds up when a pipe narrows if density is constant.'),
  (6, 'Bernoulli lift idea', 'Faster flow is associated with lower pressure in ideal flow.'),
  (7, 'Torricelli speed', 'Efflux speed from a hole a depth h below the surface is sqrt(2 g h).'),
  (8, 'viscosity', 'A fluid''s resistance to flow.'),
  (9, 'Poiseuille idea', 'Flow rate in a tube depends strongly on radius.'),
  (10, 'surface tension', 'Energy or force associated with a liquid surface.'),
  (11, 'capillary action', 'Rise or fall of liquid in a narrow tube due to adhesion and cohesion.'),
  (12, 'manometer', 'A device that measures pressure using a liquid column.'),
  (13, 'ideal fluid assumptions', 'Incompressible, nonviscous, and irrotational steady flow.'),
  (14, 'volume flow rate', 'Volume passing a point per unit time, A v.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys2';

-- =====================================================================
-- 2. Thermodynamics
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'thermo2'
CROSS JOIN (VALUES
  (0, 'temperature', 'A measure related to average kinetic energy of particles.'),
  (1, 'thermal equilibrium', 'A state in which objects in contact have the same temperature.'),
  (2, 'zeroth law', 'If A is in equilibrium with B and B with C, then A is in equilibrium with C.'),
  (3, 'heat', 'Energy transferred because of a temperature difference.'),
  (4, 'internal energy', 'The total microscopic kinetic and potential energy of a system.'),
  (5, 'first law of thermodynamics', 'delta U = Q + W, with sign conventions specified by the course.'),
  (6, 'isothermal process', 'A process at constant temperature.'),
  (7, 'isobaric process', 'A process at constant pressure.'),
  (8, 'isochoric process', 'A process at constant volume, so PV work is zero.'),
  (9, 'adiabatic process', 'A process with no heat transfer.'),
  (10, 'PV diagram', 'A graph of pressure versus volume; area under the curve relates to work.'),
  (11, 'heat engine', 'A device that converts heat into work while exhausting some heat.'),
  (12, 'efficiency of a heat engine', 'Work output divided by heat input.'),
  (13, 'Carnot efficiency', 'Maximum efficiency 1 - Tc/Th between two reservoirs.'),
  (14, 'second law statement', 'Heat does not spontaneously flow from cold to hot, and entropy of an isolated system does not decrease.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys2';

-- =====================================================================
-- 3. Electric Force, Field, and Potential
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'efield'
CROSS JOIN (VALUES
  (0, 'electric field', 'Force per unit positive charge, E = F / q.'),
  (1, 'field lines', 'Lines that show field direction; density indicates field strength.'),
  (2, 'electric potential', 'Potential energy per unit charge.'),
  (3, 'potential difference', 'Change in electric potential between two points, also called voltage.'),
  (4, 'equipotential', 'A surface or line of constant potential, perpendicular to the electric field.'),
  (5, 'electron volt', 'Energy gained by an electron moving through 1 volt.'),
  (6, 'capacitor', 'A device that stores charge and energy in an electric field.'),
  (7, 'capacitance', 'C = Q / V.'),
  (8, 'parallel-plate capacitor', 'C = epsilon0 A / d in vacuum.'),
  (9, 'dielectric', 'An insulating material that increases capacitance when placed between plates.'),
  (10, 'energy stored in a capacitor', '(1/2) C V^2.'),
  (11, 'charging by induction', 'Rearranging charge without contact by bringing a charged object nearby.'),
  (12, 'grounding', 'Connecting an object to Earth so charge can flow to neutralize it.'),
  (13, 'electric flux', 'A measure of field passing through a surface.'),
  (14, 'Gauss law idea', 'Electric flux through a closed surface is proportional to enclosed charge.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys2';

-- =====================================================================
-- 4. Electric Circuits
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'circuits2'
CROSS JOIN (VALUES
  (0, 'emf', 'Energy per charge supplied by a source such as a battery.'),
  (1, 'internal resistance', 'Resistance inside a battery that reduces terminal voltage under load.'),
  (2, 'terminal voltage', 'The potential difference across a battery''s terminals.'),
  (3, 'Kirchhoff loop rule', 'The sum of potential changes around a closed loop is zero.'),
  (4, 'ammeter', 'A low-resistance meter placed in series to measure current.'),
  (5, 'voltmeter', 'A high-resistance meter placed in parallel to measure voltage.'),
  (6, 'RC circuit', 'A circuit with a resistor and capacitor.'),
  (7, 'time constant', 'tau = R C, the characteristic charging or discharging time.'),
  (8, 'charging capacitor', 'Charge and voltage rise toward maximum while current falls toward zero.'),
  (9, 'discharging capacitor', 'Charge, voltage, and current decay exponentially.'),
  (10, 'junction rule', 'Conservation of charge at a circuit junction.'),
  (11, 'loop rule', 'Conservation of energy around a circuit loop.'),
  (12, 'short circuit', 'A low-resistance path that can draw a dangerously large current.'),
  (13, 'open circuit', 'A break that stops current in that path.'),
  (14, 'resistors in series', 'Equivalent resistance is the sum of the individual resistances.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys2';

-- =====================================================================
-- 5. Magnetism and Electromagnetic Induction
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'mag2'
CROSS JOIN (VALUES
  (0, 'magnetic field', 'A field that exerts force on moving charges and magnetic materials.'),
  (1, 'magnetic force on a charge', 'F = q v B sin theta.'),
  (2, 'right-hand rule for force', 'A convention giving the direction of magnetic force on a positive charge.'),
  (3, 'magnetic force on a wire', 'F = I L B sin theta.'),
  (4, 'cyclotron motion', 'A charged particle in a uniform B field moves in a circle if v is perpendicular to B.'),
  (5, 'solenoid', 'A coil that produces a nearly uniform magnetic field inside.'),
  (6, 'magnetic flux', 'B A cos theta through a loop.'),
  (7, 'Faraday law', 'Induced emf equals the negative rate of change of magnetic flux.'),
  (8, 'Lenz law', 'Induced current opposes the change in flux that caused it.'),
  (9, 'motional emf', 'Emf induced when a conductor moves in a magnetic field.'),
  (10, 'generator', 'A device that converts mechanical energy into electrical energy by induction.'),
  (11, 'transformer', 'A device that changes AC voltage using mutual induction.'),
  (12, 'diamagnetism', 'Weak repulsion from a magnetic field.'),
  (13, 'ferromagnetism', 'Strong magnetic behavior due to aligned domains.'),
  (14, 'electromagnetic wave', 'A self-propagating wave of oscillating electric and magnetic fields.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys2';

-- =====================================================================
-- 6. Geometric and Physical Optics
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'optics2'
CROSS JOIN (VALUES
  (0, 'reflection', 'Bouncing of light from a surface; angle of incidence equals angle of reflection.'),
  (1, 'refraction', 'Bending of light when it changes media.'),
  (2, 'index of refraction', 'n = c / v.'),
  (3, 'Snell law', 'n1 sin theta1 = n2 sin theta2.'),
  (4, 'total internal reflection', 'Complete reflection when light in a denser medium hits a boundary beyond the critical angle.'),
  (5, 'critical angle', 'The incidence angle at which the refraction angle is 90 degrees.'),
  (6, 'converging lens', 'A lens that brings parallel rays to a focus.'),
  (7, 'diverging lens', 'A lens that spreads parallel rays as if from a virtual focus.'),
  (8, 'focal length', 'Distance from a lens or mirror to its focal point.'),
  (9, 'thin-lens equation', '1/f = 1/do + 1/di.'),
  (10, 'magnification', 'm = -di / do for a thin lens.'),
  (11, 'real image', 'An image formed by actual ray convergence, which can be projected on a screen.'),
  (12, 'virtual image', 'An image formed by diverging rays that only appear to come from a point.'),
  (13, 'Young double-slit', 'Interference of light producing bright and dark fringes.'),
  (14, 'diffraction', 'Spreading of waves around obstacles or through openings.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys2';

-- =====================================================================
-- 7. Quantum, Atomic, and Nuclear Physics
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'modern2'
CROSS JOIN (VALUES
  (0, 'photon', 'A quantum of electromagnetic radiation with energy E = h f.'),
  (1, 'photoelectric effect', 'Emission of electrons from a metal when light above a threshold frequency shines on it.'),
  (2, 'work function', 'The minimum energy needed to eject an electron from a metal.'),
  (3, 'de Broglie wavelength', 'lambda = h / p for a particle.'),
  (4, 'wave-particle duality', 'Light and matter exhibit both wave and particle behavior.'),
  (5, 'Bohr model', 'Electrons occupy discrete orbits; transitions emit or absorb photons.'),
  (6, 'energy level', 'A discrete allowed energy of an atom.'),
  (7, 'emission spectrum', 'Bright lines produced when excited atoms emit photons.'),
  (8, 'absorption spectrum', 'Dark lines produced when atoms absorb specific wavelengths.'),
  (9, 'radioactive decay', 'Spontaneous transformation of an unstable nucleus.'),
  (10, 'alpha decay', 'Emission of a helium nucleus.'),
  (11, 'beta decay', 'Emission of an electron or positron from a nucleus.'),
  (12, 'gamma decay', 'Emission of a high-energy photon from a nucleus.'),
  (13, 'half-life of a nucleus', 'Time for half of a radioactive sample to decay.'),
  (14, 'mass-energy equivalence', 'E = m c^2, relating mass and energy.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys2';

-- =====================================================================
-- 8. Kinetic Theory and Ideal Gases
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'kinetic2'
CROSS JOIN (VALUES
  (0, 'ideal gas', 'A model gas with point particles and no intermolecular forces except collisions.'),
  (1, 'absolute temperature', 'Temperature on the kelvin scale, proportional to average kinetic energy in the ideal-gas model.'),
  (2, 'rms speed', 'Root-mean-square molecular speed, related to temperature and molar mass.'),
  (3, 'Maxwell distribution', 'The spread of molecular speeds in a gas at a given temperature.'),
  (4, 'pressure from collisions', 'Gas pressure arises from momentum transfer in wall collisions.'),
  (5, 'molar heat capacity', 'Heat needed to raise one mole by one kelvin.'),
  (6, 'degrees of freedom', 'Independent ways a molecule can store energy.'),
  (7, 'equipartition', 'Each quadratic degree of freedom contributes (1/2) kT per molecule on average.'),
  (8, 'mean free path', 'Average distance a molecule travels between collisions.'),
  (9, 'Avogadro law', 'Equal volumes of ideal gases at the same T and P contain equal numbers of molecules.'),
  (10, 'Boyle law', 'At constant T, P V is constant.'),
  (11, 'Charles law', 'At constant P, V / T is constant.'),
  (12, 'Gay-Lussac law', 'At constant V, P / T is constant.'),
  (13, 'combined gas law', 'P1 V1 / T1 = P2 V2 / T2.'),
  (14, 'internal energy of a monatomic ideal gas', 'U = (3/2) n R T.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys2';

-- =====================================================================
-- 9. Electromagnetic Waves and Polarization
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'waves-em'
CROSS JOIN (VALUES
  (0, 'electromagnetic spectrum', 'The range of EM waves from radio to gamma rays.'),
  (1, 'speed of light', 'c = 3.00 x 10^8 m/s in vacuum.'),
  (2, 'wavelength-frequency relation', 'c = f lambda for EM waves in vacuum.'),
  (3, 'intensity', 'Power per unit area carried by a wave.'),
  (4, 'inverse-square law for intensity', 'Intensity from a point source falls as 1/r^2.'),
  (5, 'polarization', 'Restriction of the electric-field oscillation to one plane.'),
  (6, 'Malus law', 'Intensity after a polarizer is I0 cos^2 theta.'),
  (7, 'unpolarized light', 'Light whose electric field oscillates in random directions.'),
  (8, 'radio wave', 'A long-wavelength EM wave used in communication.'),
  (9, 'infrared', 'EM radiation just beyond visible red, associated with thermal emission.'),
  (10, 'ultraviolet', 'EM radiation just beyond visible violet, able to cause chemical damage.'),
  (11, 'x-ray', 'High-energy EM radiation used in imaging and produced by energetic electrons.'),
  (12, 'gamma ray', 'The highest-energy EM radiation, often from nuclear processes.'),
  (13, 'Doppler for light', 'A shift in observed wavelength due to relative motion of source and observer.'),
  (14, 'radiation pressure', 'A small force exerted by EM waves on a surface.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys2';

-- =====================================================================
-- 10. Labs, Graphs, and Model Reasoning
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'phys2-skills'
CROSS JOIN (VALUES
  (0, 'ray diagram', 'A drawing that locates an image using principal rays.'),
  (1, 'sign convention', 'A consistent choice of positive directions for object and image distances.'),
  (2, 'circuit schematic', 'A standardized drawing of circuit components and connections.'),
  (3, 'best-fit line', 'A line that represents the trend of scattered data.'),
  (4, 'residual', 'The difference between a measured value and the value predicted by a fit.'),
  (5, 'propagation of uncertainty', 'Estimating uncertainty in a calculated result from measurement uncertainties.'),
  (6, 'control of variables', 'Keeping other factors fixed while testing one relationship.'),
  (7, 'model limitation', 'A simplifying assumption that may fail in real situations, such as ignoring air resistance.'),
  (8, 'conservation argument', 'Using charge, energy, or momentum conservation to predict an outcome.'),
  (9, 'field sketch', 'Drawing field lines or vectors to represent electric or magnetic fields.'),
  (10, 'energy diagram for atoms', 'A vertical scale of atomic energy levels with transition arrows.'),
  (11, 'half-life graph', 'An exponential decay curve of remaining nuclei versus time.'),
  (12, 'thin-film idea', 'Interference in a thin layer depends on thickness, index, and phase shifts.'),
  (13, 'polarization lab', 'Using polarizers to test Malus law or identify polarized light.'),
  (14, 'claim-evidence-reasoning', 'A structure for justifying a scientific conclusion.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys2';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'ap-phys2';
