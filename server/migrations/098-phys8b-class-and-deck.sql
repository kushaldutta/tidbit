-- Migration 098: PHYS 8B — Introductory Physics II, full deck. Catalog: electricity, magnetism, electromagnetic waves, optics, and modern physics.
-- Catalog class id uc-berkeley:phys8b:fa26, slug phys8b.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'uc-berkeley:phys8b:fa26',
  'uc-berkeley',
  'PHYS 8B',
  'Introductory Physics II',
  'fa26',
  'Physics'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'uc-berkeley:phys8b:fa26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'uc-berkeley:phys8b:fa26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'phys8b',
  'PHYS 8B',
  'Introductory Physics II — electricity, magnetism, optics, and modern physics',
  'uc-berkeley:phys8b:fa26',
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
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'phys8b');

DELETE FROM public.tidbits
WHERE category_id = 'phys8b';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'phys8b');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'phys8b');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('efield', 'Electric Charge and Fields', 'Coulomb law, field lines, and Gauss law', 0),
  ('potential', 'Electric Potential', 'Potential energy, voltage, and equipotentials', 1),
  ('capacitance', 'Capacitance and Current', 'Capacitors, dielectrics, current, and resistance', 2),
  ('circuits', 'DC Circuits', 'Kirchhoff rules, RC circuits, and meters', 3),
  ('magnetism', 'Magnetic Fields and Forces', 'Lorentz force, wires, loops, and sources of B', 4),
  ('induction', 'Electromagnetic Induction', 'Faraday law, Lenz law, inductance, and generators', 5),
  ('ac-em', 'AC Circuits and EM Waves', 'Alternating current, impedance, and the electromagnetic spectrum', 6),
  ('optics', 'Geometric and Wave Optics', 'Mirrors, lenses, interference, and diffraction', 7),
  ('modern', 'Atomic and Quantum Introduction', 'Photons, Bohr atom, and matter waves', 8),
  ('nuclear', 'Nuclear and Modern Applications', 'Nuclei, radioactivity, and energy from nuclear reactions', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'phys8b'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Electric Charge and Fields
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'efield'
CROSS JOIN (VALUES
  (0, 'electric charge', 'A property of matter that produces electric forces; SI unit is the coulomb.'),
  (1, 'conservation of charge', 'The net charge of an isolated system remains constant.'),
  (2, 'conductor', 'A material in which charge can move freely.'),
  (3, 'insulator', 'A material in which charge does not move freely.'),
  (4, 'Coulomb law', 'The force between two point charges is k q1 q2 / r squared, directed along the line joining them.'),
  (5, 'electric field', 'Force per unit charge, E = F / q, a vector field produced by charges.'),
  (6, 'field line', 'A curve tangent to the electric field; lines leave positive charge and enter negative charge.'),
  (7, 'superposition', 'The net electric field is the vector sum of fields from individual charges.'),
  (8, 'electric dipole', 'A pair of equal and opposite charges separated by a small distance.'),
  (9, 'dipole moment', 'A vector of magnitude q d pointing from negative to positive charge.'),
  (10, 'Gauss law', 'The electric flux through a closed surface equals enclosed charge divided by epsilon0.'),
  (11, 'electric flux', 'The surface integral of E dot dA, a measure of field piercing a surface.'),
  (12, 'electrostatic equilibrium', 'A conductor at rest has zero field inside the conducting material and charge on its surface.'),
  (13, 'charging by induction', 'Rearranging charge on a conductor using a nearby charged object without contact.'),
  (14, 'polarization of an insulator', 'Slight charge separation in a dielectric placed in an electric field.')
) AS c(pos, front, back)
WHERE d.slug = 'phys8b';

-- =====================================================================
-- 2. Electric Potential
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'potential'
CROSS JOIN (VALUES
  (0, 'electric potential energy', 'Stored energy of a charge configuration; for two point charges, U = k q1 q2 / r.'),
  (1, 'electric potential', 'Potential energy per unit charge, V = U / q; the SI unit is the volt.'),
  (2, 'potential difference', 'The work per unit charge needed to move a test charge between two points.'),
  (3, 'electronvolt', 'The energy gained by an elementary charge moving through one volt.'),
  (4, 'equipotential', 'A surface or line of constant potential, always perpendicular to the electric field.'),
  (5, 'field from potential', 'The electric field points in the direction of steepest decrease of potential.'),
  (6, 'potential of a point charge', 'V = k q / r, with zero chosen at infinity.'),
  (7, 'potential of a dipole', 'Falls as 1/r squared far from the dipole, faster than a point charge.'),
  (8, 'battery', 'A device that maintains a potential difference by chemical or other nonelectrostatic work.'),
  (9, 'ground', 'A reference conductor assigned zero potential.'),
  (10, 'conservative electric force', 'The electrostatic force does path-independent work, so potential can be defined.'),
  (11, 'motion of charges', 'A positive charge accelerates toward lower potential; a negative charge accelerates toward higher potential.'),
  (12, 'Van de Graaff generator', 'A machine that builds high voltage by transporting charge to a hollow conductor.'),
  (13, 'breakdown field', 'The electric field strength at which an insulator such as air begins to conduct.'),
  (14, 'potential energy of a dipole', 'U = -p dot E, minimized when the dipole aligns with the field.')
) AS c(pos, front, back)
WHERE d.slug = 'phys8b';

-- =====================================================================
-- 3. Capacitance and Current
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'capacitance'
CROSS JOIN (VALUES
  (0, 'capacitance', 'Charge stored per unit potential difference, C = Q / V.'),
  (1, 'farad', 'The SI unit of capacitance, one coulomb per volt.'),
  (2, 'parallel-plate capacitor', 'Two conducting plates with C = epsilon0 A / d in vacuum.'),
  (3, 'dielectric', 'An insulating material that increases capacitance by reducing the field for a given charge.'),
  (4, 'dielectric constant', 'The factor kappa by which a dielectric increases capacitance.'),
  (5, 'energy in a capacitor', 'U = (1/2) Q V = Q squared / (2 C) = (1/2) C V squared.'),
  (6, 'capacitors in parallel', 'Equivalent capacitance is the sum of the individual capacitances.'),
  (7, 'capacitors in series', 'The reciprocal of equivalent capacitance is the sum of reciprocals.'),
  (8, 'electric current', 'The rate of charge flow, I = dQ / dt; the SI unit is the ampere.'),
  (9, 'drift velocity', 'The slow average velocity of charge carriers superimposed on random thermal motion.'),
  (10, 'resistance', 'The ratio of voltage to current, R = V / I.'),
  (11, 'Ohm law', 'For many materials, current is proportional to voltage at constant temperature.'),
  (12, 'resistivity', 'A material property relating resistance to length and area: R = rho L / A.'),
  (13, 'Ohmic resistor', 'A device whose current-voltage graph is linear.'),
  (14, 'power in a resistor', 'P = I V = I squared R = V squared / R.')
) AS c(pos, front, back)
WHERE d.slug = 'phys8b';

-- =====================================================================
-- 4. DC Circuits
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'circuits'
CROSS JOIN (VALUES
  (0, 'direct current', 'Current that flows in one direction, as in a battery-powered resistor circuit.'),
  (1, 'Kirchhoff junction rule', 'The sum of currents into a junction equals the sum of currents out.'),
  (2, 'Kirchhoff loop rule', 'The sum of potential changes around a closed loop is zero.'),
  (3, 'resistors in series', 'Equivalent resistance is the sum of the individual resistances.'),
  (4, 'resistors in parallel', 'The reciprocal of equivalent resistance is the sum of reciprocals.'),
  (5, 'internal resistance', 'The resistance inside a real battery that reduces terminal voltage under load.'),
  (6, 'terminal voltage', 'The potential difference across a battery''s terminals, equal to emf minus I r.'),
  (7, 'RC circuit', 'A resistor-capacitor circuit whose charge and current change exponentially.'),
  (8, 'time constant', 'tau = R C, the time for capacitor charge to fall to 1/e of its initial value during discharge.'),
  (9, 'charging capacitor', 'A capacitor whose voltage approaches the battery voltage as 1 - exp(-t / RC).'),
  (10, 'ammeter', 'A low-resistance meter placed in series to measure current.'),
  (11, 'voltmeter', 'A high-resistance meter placed in parallel to measure potential difference.'),
  (12, 'short circuit', 'A low-resistance path that draws a large current.'),
  (13, 'open circuit', 'A break that stops current in a branch.'),
  (14, 'household wiring', 'Parallel connections that let each appliance receive the same voltage independently.')
) AS c(pos, front, back)
WHERE d.slug = 'phys8b';

-- =====================================================================
-- 5. Magnetic Fields and Forces
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'magnetism'
CROSS JOIN (VALUES
  (0, 'magnetic field', 'A vector field B that exerts force on moving charges and magnetic dipoles; SI unit is the tesla.'),
  (1, 'Lorentz force', 'F = q (E + v x B), the electromagnetic force on a charged particle.'),
  (2, 'magnetic force on a charge', 'F = q v B sin theta, perpendicular to both velocity and magnetic field.'),
  (3, 'cyclotron motion', 'Circular motion of a charge in a uniform magnetic field, with radius r = m v / (q B).'),
  (4, 'mass spectrometer', 'A device that separates ions by charge-to-mass ratio using electric and magnetic fields.'),
  (5, 'force on a current-carrying wire', 'F = I L x B for a straight wire in a magnetic field.'),
  (6, 'torque on a current loop', 'tau = mu x B, where mu is the magnetic moment I A.'),
  (7, 'magnetic moment', 'A vector describing the strength and orientation of a current loop or magnet.'),
  (8, 'Biot-Savart law', 'The magnetic field produced by a current element.'),
  (9, 'field of a long straight wire', 'B = mu0 I / (2 pi r), circling the wire by the right-hand rule.'),
  (10, 'Ampere law', 'The line integral of B around a closed path equals mu0 times enclosed current, in magnetostatics.'),
  (11, 'solenoid', 'A coil that produces a nearly uniform field mu0 n I inside.'),
  (12, 'ferromagnetism', 'Strong magnetic behavior from aligned domains, as in iron.'),
  (13, 'magnetic domain', 'A region in which atomic magnetic moments are aligned.'),
  (14, 'Earth magnetic field', 'A planetary field that orients compass needles and deflects charged particles.')
) AS c(pos, front, back)
WHERE d.slug = 'phys8b';

-- =====================================================================
-- 6. Electromagnetic Induction
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'induction'
CROSS JOIN (VALUES
  (0, 'magnetic flux', 'The surface integral of B dot dA.'),
  (1, 'Faraday law', 'The induced emf equals the negative rate of change of magnetic flux.'),
  (2, 'Lenz law', 'The induced current produces a field that opposes the change in flux.'),
  (3, 'motional emf', 'An emf generated when a conductor moves in a magnetic field, equal to B l v for a sliding bar.'),
  (4, 'electric generator', 'A machine that converts mechanical energy into electrical energy by rotating a coil in a magnetic field.'),
  (5, 'eddy current', 'An induced circulating current in a bulk conductor, which can cause heating or magnetic drag.'),
  (6, 'inductance', 'The ratio of flux linkage to current; the SI unit is the henry.'),
  (7, 'self-inductance', 'The property of a coil that induces an emf opposing changes in its own current.'),
  (8, 'RL circuit', 'A resistor-inductor circuit with time constant L / R.'),
  (9, 'energy in an inductor', 'U = (1/2) L I squared, stored in the magnetic field.'),
  (10, 'mutual inductance', 'Flux linkage in one circuit caused by current in another.'),
  (11, 'transformer', 'A device that changes AC voltage using two coils on a shared core, with V_s / V_p = N_s / N_p.'),
  (12, 'displacement current', 'A changing electric flux that acts as a source of magnetic field in Maxwell''s equations.'),
  (13, 'Maxwell equations', 'The four equations that unify electricity and magnetism and predict electromagnetic waves.'),
  (14, 'induced electric field', 'A nonconservative electric field produced by a changing magnetic flux.')
) AS c(pos, front, back)
WHERE d.slug = 'phys8b';

-- =====================================================================
-- 7. AC Circuits and EM Waves
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'ac-em'
CROSS JOIN (VALUES
  (0, 'alternating current', 'Current that reverses direction periodically, usually sinusoidally.'),
  (1, 'rms value', 'The root-mean-square voltage or current, equal to the peak divided by sqrt(2) for a sinusoid.'),
  (2, 'capacitive reactance', 'X_C = 1 / (omega C), the opposition of a capacitor to AC.'),
  (3, 'inductive reactance', 'X_L = omega L, the opposition of an inductor to AC.'),
  (4, 'impedance', 'The AC analog of resistance, combining resistance and reactance.'),
  (5, 'resonance in an RLC circuit', 'Maximum current when omega = 1 / sqrt(L C), where inductive and capacitive reactances cancel.'),
  (6, 'phase angle', 'The lead or lag between AC voltage and current in a reactive circuit.'),
  (7, 'power factor', 'cos phi, the fraction of apparent power that is average real power.'),
  (8, 'electromagnetic wave', 'A traveling disturbance of E and B fields that propagates at c in vacuum.'),
  (9, 'speed of light', 'c = 3.00 x 10^8 m/s in vacuum, equal to 1 / sqrt(epsilon0 mu0).'),
  (10, 'electromagnetic spectrum', 'The range of EM waves from radio to gamma rays, ordered by frequency or wavelength.'),
  (11, 'intensity of an EM wave', 'Average power per unit area, proportional to the square of the electric-field amplitude.'),
  (12, 'Poynting vector', 'The directional energy flux of an electromagnetic field.'),
  (13, 'polarization', 'The orientation of the electric field in an EM wave.'),
  (14, 'radiation pressure', 'Momentum transfer from absorbed or reflected electromagnetic waves.')
) AS c(pos, front, back)
WHERE d.slug = 'phys8b';

-- =====================================================================
-- 8. Geometric and Wave Optics
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'optics'
CROSS JOIN (VALUES
  (0, 'ray model', 'The approximation that light travels in straight lines when the wavelength is negligible.'),
  (1, 'reflection', 'The bouncing of light from a surface with equal incidence and reflection angles.'),
  (2, 'refraction', 'The bending of light when it enters a medium with a different refractive index.'),
  (3, 'Snell law', 'n1 sin theta1 = n2 sin theta2.'),
  (4, 'total internal reflection', 'Complete reflection beyond the critical angle when light tries to enter a lower-index medium.'),
  (5, 'converging lens', 'A lens that brings parallel rays to a real focus.'),
  (6, 'diverging lens', 'A lens that spreads parallel rays as if they came from a virtual focus.'),
  (7, 'thin-lens equation', '1/s + 1/s prime = 1/f.'),
  (8, 'magnification', 'The ratio of image height to object height, equal to -s prime / s for a thin lens.'),
  (9, 'interference', 'Superposition of coherent waves that produces bright and dark fringes.'),
  (10, 'double-slit experiment', 'Two slits that produce a fringe pattern demonstrating the wave nature of light.'),
  (11, 'diffraction', 'Spreading of a wave through an aperture, with minima set by wavelength and aperture size.'),
  (12, 'diffraction grating', 'Many slits that separate wavelengths into sharp spectral lines.'),
  (13, 'thin-film colors', 'Interference colors from reflections at the two surfaces of a thin layer.'),
  (14, 'resolving power', 'The ability of an optical instrument to distinguish close objects, limited by diffraction.')
) AS c(pos, front, back)
WHERE d.slug = 'phys8b';

-- =====================================================================
-- 9. Atomic and Quantum Introduction
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'modern'
CROSS JOIN (VALUES
  (0, 'photon', 'A quantum of light with energy h f.'),
  (1, 'photoelectric effect', 'Emission of electrons from a surface by light above a threshold frequency.'),
  (2, 'work function', 'The minimum energy needed to eject an electron from a metal.'),
  (3, 'de Broglie wavelength', 'lambda = h / p for a particle with momentum p.'),
  (4, 'wave-particle duality', 'Light and matter exhibit both wave and particle properties.'),
  (5, 'line spectrum', 'Discrete wavelengths emitted or absorbed by atoms.'),
  (6, 'Bohr model', 'A hydrogen model with quantized orbits and energy levels.'),
  (7, 'ground state', 'The lowest allowed energy of an atom.'),
  (8, 'ionization', 'Removal of an electron from an atom.'),
  (9, 'uncertainty principle', 'Position and momentum cannot both be known with arbitrary precision.'),
  (10, 'Pauli exclusion principle', 'No two electrons in an atom occupy the same quantum state.'),
  (11, 'X-ray', 'A high-energy photon produced by inner-shell transitions or by decelerating electrons.'),
  (12, 'fluorescence', 'Emission of light after a material absorbs higher-energy radiation.'),
  (13, 'laser', 'A source of coherent, monochromatic light produced by stimulated emission.'),
  (14, 'stimulated emission', 'Emission of a photon triggered by an incoming photon of the same energy, producing a matching photon.')
) AS c(pos, front, back)
WHERE d.slug = 'phys8b';

-- =====================================================================
-- 10. Nuclear and Modern Applications
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'nuclear'
CROSS JOIN (VALUES
  (0, 'nucleus', 'The small, dense core of an atom, made of protons and neutrons.'),
  (1, 'atomic number', 'The number of protons in a nucleus, which identifies the element.'),
  (2, 'mass number', 'The total number of protons and neutrons.'),
  (3, 'isotope', 'A nucleus with the same atomic number and a different mass number.'),
  (4, 'strong nuclear force', 'The short-range attractive force that binds nucleons together.'),
  (5, 'binding energy', 'The energy equivalent of the mass defect of a nucleus.'),
  (6, 'radioactivity', 'Spontaneous nuclear decay that emits particles or photons.'),
  (7, 'alpha particle', 'A helium-4 nucleus emitted in some nuclear decays.'),
  (8, 'beta particle', 'An electron or positron emitted in beta decay.'),
  (9, 'gamma ray', 'A high-energy photon emitted by a nucleus.'),
  (10, 'half-life', 'The time required for half of a radioactive sample to decay.'),
  (11, 'activity', 'The number of decays per second in a sample.'),
  (12, 'fission', 'Splitting of a heavy nucleus into lighter nuclei, releasing energy and neutrons.'),
  (13, 'fusion', 'Combining light nuclei to form a heavier nucleus, the energy source of stars.'),
  (14, 'radiation dose', 'A measure of energy deposited by ionizing radiation in tissue, used in medical and safety contexts.')
) AS c(pos, front, back)
WHERE d.slug = 'phys8b';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'phys8b';
