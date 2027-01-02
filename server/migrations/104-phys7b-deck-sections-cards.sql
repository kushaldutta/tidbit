-- Migration 104: PHYS 7B — Physics for Scientists and Engineers II, full deck. Catalog: heat, electricity, and magnetism.
-- Catalog class id uc-berkeley:phys7b:fa26, slug phys7b.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'uc-berkeley:phys7b:fa26',
  'uc-berkeley',
  'PHYS 7B',
  'Physics for Scientists and Engineers II',
  'fa26',
  'Physics'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'uc-berkeley:phys7b:fa26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'uc-berkeley:phys7b:fa26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'phys7b',
  'PHYS 7B',
  'Physics for Scientists and Engineers II — heat, electricity, and magnetism',
  'uc-berkeley:phys7b:fa26',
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
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'phys7b');

DELETE FROM public.tidbits
WHERE category_id = 'phys7b';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'phys7b');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'phys7b');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('thermal', 'Temperature and Kinetic Theory', 'Thermal equilibrium, ideal gases, and microscopic energy', 0),
  ('first-law', 'First Law and Heat Engines', 'Thermodynamic processes, work, and engine efficiency', 1),
  ('second-law', 'Second Law and Entropy', 'Irreversibility, entropy, and the arrow of time', 2),
  ('efield', 'Electric Charge and Field', 'Coulomb law, field lines, and continuous charge distributions', 3),
  ('gauss-v', 'Gauss''s Law and Potential', 'Flux, symmetry, potential, and equipotentials', 4),
  ('cap-current', 'Capacitance, Current, and Resistance', 'Capacitors, dielectrics, drift, and Ohm''s law', 5),
  ('circuits', 'DC Circuits', 'Kirchhoff rules, RC circuits, and meters', 6),
  ('magnetism', 'Magnetic Fields and Forces', 'Lorentz force, sources of B, and magnetic materials', 7),
  ('induction', 'Electromagnetic Induction', 'Faraday, Lenz, inductance, and Maxwell''s correction', 8),
  ('ac-em', 'AC Circuits and Electromagnetic Waves', 'Impedance, resonance, and the EM spectrum', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'phys7b'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Temperature and Kinetic Theory
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'thermal'
CROSS JOIN (VALUES
  (0, 'temperature', 'A measure of thermal state; in kinetic theory it tracks average molecular kinetic energy.'),
  (1, 'thermal equilibrium', 'The state in which systems in contact have the same temperature and no net heat flow.'),
  (2, 'zeroth law', 'If A is in equilibrium with B and with C, then B and C are in equilibrium with each other.'),
  (3, 'kelvin scale', 'An absolute temperature scale with zero at absolute zero; T_K = T_C + 273.15.'),
  (4, 'thermal expansion', 'The change in size of a material when its temperature changes.'),
  (5, 'ideal gas law', 'P V = n R T, relating pressure, volume, amount, and absolute temperature.'),
  (6, 'Boltzmann constant', 'k_B = R / N_A, the gas constant per molecule.'),
  (7, 'kinetic theory', 'A microscopic model that derives gas pressure and temperature from molecular motion.'),
  (8, 'rms speed', 'The square root of the average squared molecular speed, sqrt(3 R T / M) for an ideal gas.'),
  (9, 'Maxwell-Boltzmann distribution', 'The distribution of molecular speeds in an ideal gas at a given temperature.'),
  (10, 'equipartition theorem', 'Each quadratic energy degree of freedom contributes (1/2) k_B T per molecule.'),
  (11, 'mean free path', 'The average distance a molecule travels between collisions.'),
  (12, 'internal energy of an ideal gas', 'A function of temperature only, U = (f/2) n R T for f degrees of freedom.'),
  (13, 'heat', 'Energy transferred because of a temperature difference.'),
  (14, 'specific heat', 'The heat needed to raise the temperature of one kilogram of a substance by one kelvin.')
) AS c(pos, front, back)
WHERE d.slug = 'phys7b';

-- =====================================================================
-- 2. First Law and Heat Engines
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'first-law'
CROSS JOIN (VALUES
  (0, 'first law of thermodynamics', 'Delta U = Q - W, energy conservation including heat and work.'),
  (1, 'quasi-static process', 'A process slow enough that the system remains nearly in equilibrium throughout.'),
  (2, 'isothermal process', 'A process at constant temperature; for an ideal gas, Delta U = 0.'),
  (3, 'isobaric process', 'A process at constant pressure.'),
  (4, 'isochoric process', 'A process at constant volume, so the gas does no PV work.'),
  (5, 'adiabatic process', 'A process with no heat exchange, Q = 0.'),
  (6, 'PV work', 'Work done by a gas, integral P dV.'),
  (7, 'heat capacity at constant volume', 'C_V, the heat needed per kelvin when volume is fixed.'),
  (8, 'heat capacity at constant pressure', 'C_P, larger than C_V for an ideal gas by n R.'),
  (9, 'heat engine', 'A cyclic device that converts heat into work.'),
  (10, 'thermal efficiency', 'Work output divided by heat absorbed from the hot reservoir.'),
  (11, 'Carnot engine', 'A reversible engine operating between two temperatures, with efficiency 1 - T_C / T_H.'),
  (12, 'refrigerator', 'A device that uses work to move heat from cold to hot.'),
  (13, 'coefficient of performance', 'A measure of refrigerator or heat-pump effectiveness, heat moved divided by work input.'),
  (14, 'Otto cycle', 'An idealized four-stroke engine cycle with isochoric heat addition.')
) AS c(pos, front, back)
WHERE d.slug = 'phys7b';

-- =====================================================================
-- 3. Second Law and Entropy
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'second-law'
CROSS JOIN (VALUES
  (0, 'second law of thermodynamics', 'The entropy of an isolated system never decreases; heat does not spontaneously flow from cold to hot.'),
  (1, 'reversible process', 'An idealized process that can be reversed with no net change in the universe.'),
  (2, 'irreversible process', 'A real process that increases the entropy of the universe.'),
  (3, 'entropy', 'A state function whose change for a reversible path is integral dQ_rev / T.'),
  (4, 'entropy of the universe', 'The sum of entropy changes of system and surroundings, which increases for irreversible processes.'),
  (5, 'Clausius statement', 'Heat cannot flow spontaneously from a colder body to a hotter body.'),
  (6, 'Kelvin-Planck statement', 'No cyclic engine can convert heat entirely into work with no other effect.'),
  (7, 'Carnot theorem', 'No engine between two temperatures is more efficient than a Carnot engine.'),
  (8, 'microstate', 'A specific microscopic configuration of a system.'),
  (9, 'macrostate', 'A description by macroscopic variables such as P, V, and T.'),
  (10, 'Boltzmann entropy', 'S = k_B ln Omega, where Omega is the number of microstates of a macrostate.'),
  (11, 'free expansion', 'An irreversible expansion into vacuum, with no work and, for an ideal gas, no temperature change.'),
  (12, 'heat reservoir', 'A large body whose temperature stays essentially constant during heat exchange.'),
  (13, 'third law', 'The entropy of a perfect crystal approaches a constant as temperature approaches absolute zero.'),
  (14, 'arrow of time', 'The direction of increasing entropy that distinguishes past from future in macroscopic processes.')
) AS c(pos, front, back)
WHERE d.slug = 'phys7b';

-- =====================================================================
-- 4. Electric Charge and Field
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'efield'
CROSS JOIN (VALUES
  (0, 'electric charge', 'A property of matter that produces electric forces; SI unit is the coulomb.'),
  (1, 'conservation of charge', 'The net charge of an isolated system remains constant.'),
  (2, 'Coulomb law', 'The force between two point charges is k q1 q2 / r squared.'),
  (3, 'electric field', 'Force per unit charge, E = F / q.'),
  (4, 'field line', 'A curve tangent to the electric field; lines leave positive charge and enter negative charge.'),
  (5, 'superposition', 'The net electric field is the vector sum of fields from individual charges.'),
  (6, 'electric dipole', 'A pair of equal and opposite charges separated by a small distance.'),
  (7, 'dipole moment', 'A vector of magnitude q d pointing from negative to positive charge.'),
  (8, 'linear charge density', 'Charge per unit length, lambda.'),
  (9, 'surface charge density', 'Charge per unit area, sigma.'),
  (10, 'volume charge density', 'Charge per unit volume, rho.'),
  (11, 'field of a continuous distribution', 'The integral of dE from each charge element dq.'),
  (12, 'conductor', 'A material in which charge can move freely.'),
  (13, 'electrostatic equilibrium', 'A conductor at rest has zero field inside the conducting material and charge on its surface.'),
  (14, 'dielectric polarization', 'Slight charge separation in a dielectric placed in an electric field.')
) AS c(pos, front, back)
WHERE d.slug = 'phys7b';

-- =====================================================================
-- 5. Gauss's Law and Potential
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'gauss-v'
CROSS JOIN (VALUES
  (0, 'electric flux', 'The surface integral of E dot dA.'),
  (1, 'Gauss law', 'The electric flux through a closed surface equals enclosed charge divided by epsilon0.'),
  (2, 'Gaussian surface', 'A closed surface chosen so that symmetry makes Gauss''s law easy to apply.'),
  (3, 'field of an infinite line', 'E = lambda / (2 pi epsilon0 r), directed radially.'),
  (4, 'field of an infinite sheet', 'E = sigma / (2 epsilon0), independent of distance for an ideal infinite sheet.'),
  (5, 'electric potential energy', 'Stored energy of a charge configuration.'),
  (6, 'electric potential', 'Potential energy per unit charge; SI unit is the volt.'),
  (7, 'potential difference', 'The work per unit charge needed to move a test charge between two points.'),
  (8, 'potential of a point charge', 'V = k q / r, with zero chosen at infinity.'),
  (9, 'field from potential', 'E is the negative gradient of V.'),
  (10, 'equipotential', 'A surface of constant potential, perpendicular to the electric field.'),
  (11, 'electronvolt', 'The energy gained by an elementary charge moving through one volt.'),
  (12, 'potential energy of a dipole', 'U = -p dot E.'),
  (13, 'conservative electrostatic force', 'Electrostatic work is path independent, so potential can be defined.'),
  (14, 'ground', 'A reference conductor assigned zero potential.')
) AS c(pos, front, back)
WHERE d.slug = 'phys7b';

-- =====================================================================
-- 6. Capacitance, Current, and Resistance
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'cap-current'
CROSS JOIN (VALUES
  (0, 'capacitance', 'Charge stored per unit potential difference, C = Q / V.'),
  (1, 'parallel-plate capacitor', 'Two plates with C = epsilon0 A / d in vacuum.'),
  (2, 'dielectric constant', 'The factor kappa by which a dielectric increases capacitance.'),
  (3, 'energy in a capacitor', '(1/2) Q V = Q squared / (2 C) = (1/2) C V squared.'),
  (4, 'capacitors in series', 'The reciprocal of equivalent capacitance is the sum of reciprocals.'),
  (5, 'capacitors in parallel', 'Equivalent capacitance is the sum of the individual capacitances.'),
  (6, 'electric current', 'The rate of charge flow, I = dQ / dt.'),
  (7, 'current density', 'Current per unit area, J = I / A for uniform flow.'),
  (8, 'drift velocity', 'The slow average velocity of charge carriers in a conductor.'),
  (9, 'resistance', 'The ratio of voltage to current, R = V / I.'),
  (10, 'resistivity', 'A material property relating resistance to geometry: R = rho L / A.'),
  (11, 'Ohm law', 'For many materials, current is proportional to voltage at constant temperature.'),
  (12, 'conductivity', 'The reciprocal of resistivity.'),
  (13, 'power in a resistor', 'P = I V = I squared R = V squared / R.'),
  (14, 'temperature dependence of resistivity', 'For metals, resistivity typically increases with temperature.')
) AS c(pos, front, back)
WHERE d.slug = 'phys7b';

-- =====================================================================
-- 7. DC Circuits
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'circuits'
CROSS JOIN (VALUES
  (0, 'electromotive force', 'The energy per unit charge supplied by a source such as a battery.'),
  (1, 'internal resistance', 'The resistance inside a real battery that reduces terminal voltage under load.'),
  (2, 'Kirchhoff junction rule', 'The sum of currents into a junction equals the sum out.'),
  (3, 'Kirchhoff loop rule', 'The sum of potential changes around a closed loop is zero.'),
  (4, 'resistors in series', 'Equivalent resistance is the sum of the individual resistances.'),
  (5, 'resistors in parallel', 'The reciprocal of equivalent resistance is the sum of reciprocals.'),
  (6, 'RC circuit', 'A resistor-capacitor circuit whose charge and current change exponentially.'),
  (7, 'time constant', 'tau = R C, the characteristic time of an RC circuit.'),
  (8, 'charging capacitor', 'A capacitor whose voltage approaches the battery voltage as 1 - exp(-t / RC).'),
  (9, 'discharging capacitor', 'A capacitor whose charge decays as exp(-t / RC).'),
  (10, 'ammeter', 'A low-resistance meter placed in series to measure current.'),
  (11, 'voltmeter', 'A high-resistance meter placed in parallel to measure potential difference.'),
  (12, 'Wheatstone bridge', 'A circuit used to measure an unknown resistance by balancing two voltage dividers.'),
  (13, 'short circuit', 'A low-resistance path that draws a large current.'),
  (14, 'RC discharge energy', 'The stored capacitor energy dissipated as heat in the resistor during discharge.')
) AS c(pos, front, back)
WHERE d.slug = 'phys7b';

-- =====================================================================
-- 8. Magnetic Fields and Forces
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'magnetism'
CROSS JOIN (VALUES
  (0, 'magnetic field', 'A vector field B that exerts force on moving charges; SI unit is the tesla.'),
  (1, 'Lorentz force', 'F = q (E + v cross B).'),
  (2, 'cyclotron motion', 'Circular motion of a charge in a uniform magnetic field, with radius m v / (q B).'),
  (3, 'velocity selector', 'A device that passes particles with speed E / B using crossed electric and magnetic fields.'),
  (4, 'force on a current-carrying wire', 'F = I L cross B.'),
  (5, 'magnetic moment', 'A vector describing a current loop, mu = I A.'),
  (6, 'torque on a current loop', 'tau = mu cross B.'),
  (7, 'Biot-Savart law', 'The magnetic field produced by a current element.'),
  (8, 'field of a long straight wire', 'B = mu0 I / (2 pi r), circling the wire.'),
  (9, 'Ampere law', 'The line integral of B around a closed path equals mu0 times enclosed current, in magnetostatics.'),
  (10, 'solenoid', 'A coil that produces a nearly uniform field mu0 n I inside.'),
  (11, 'toroid', 'A doughnut-shaped coil whose field is confined mainly inside the winding.'),
  (12, 'Hall effect', 'A transverse voltage that appears when a current-carrying conductor sits in a magnetic field.'),
  (13, 'ferromagnetism', 'Strong magnetic behavior from aligned domains, as in iron.'),
  (14, 'magnetic domain', 'A region in which atomic magnetic moments are aligned.')
) AS c(pos, front, back)
WHERE d.slug = 'phys7b';

-- =====================================================================
-- 9. Electromagnetic Induction
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'induction'
CROSS JOIN (VALUES
  (0, 'magnetic flux', 'The surface integral of B dot dA.'),
  (1, 'Faraday law', 'The induced emf equals the negative rate of change of magnetic flux.'),
  (2, 'Lenz law', 'The induced current produces a field that opposes the change in flux.'),
  (3, 'motional emf', 'An emf generated when a conductor moves in a magnetic field.'),
  (4, 'electric generator', 'A machine that converts mechanical energy into electrical energy by changing flux through a coil.'),
  (5, 'eddy current', 'An induced circulating current in a bulk conductor.'),
  (6, 'self-inductance', 'The property of a coil that induces an emf opposing changes in its own current.'),
  (7, 'mutual inductance', 'Flux linkage in one circuit caused by current in another.'),
  (8, 'energy in an inductor', '(1/2) L I squared.'),
  (9, 'RL circuit', 'A resistor-inductor circuit with time constant L / R.'),
  (10, 'LC oscillation', 'Energy sloshing between a capacitor and an inductor at angular frequency 1 / sqrt(L C).'),
  (11, 'transformer', 'A device that changes AC voltage using two coils, with V_s / V_p = N_s / N_p.'),
  (12, 'displacement current', 'A changing electric flux that acts as a source of magnetic field.'),
  (13, 'Maxwell equations', 'The four equations that unify electricity and magnetism.'),
  (14, 'induced electric field', 'A nonconservative electric field produced by a changing magnetic flux.')
) AS c(pos, front, back)
WHERE d.slug = 'phys7b';

-- =====================================================================
-- 10. AC Circuits and Electromagnetic Waves
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'ac-em'
CROSS JOIN (VALUES
  (0, 'alternating current', 'Current that reverses direction periodically.'),
  (1, 'rms value', 'The root-mean-square voltage or current, peak divided by sqrt(2) for a sinusoid.'),
  (2, 'capacitive reactance', 'X_C = 1 / (omega C).'),
  (3, 'inductive reactance', 'X_L = omega L.'),
  (4, 'impedance', 'The AC analog of resistance, combining resistance and reactance.'),
  (5, 'RLC resonance', 'Maximum current when omega = 1 / sqrt(L C).'),
  (6, 'phase angle', 'The lead or lag between AC voltage and current.'),
  (7, 'power factor', 'cos phi, the fraction of apparent power that is average real power.'),
  (8, 'electromagnetic wave', 'A traveling disturbance of E and B fields that propagates at c in vacuum.'),
  (9, 'speed of light', 'c = 1 / sqrt(epsilon0 mu0), about 3.00 x 10^8 m/s in vacuum.'),
  (10, 'Poynting vector', 'The directional energy flux of an electromagnetic field.'),
  (11, 'intensity of an EM wave', 'Average power per unit area, proportional to E0 squared.'),
  (12, 'radiation pressure', 'Force per unit area exerted by absorbed or reflected electromagnetic waves.'),
  (13, 'polarization', 'The orientation of the electric field in an EM wave.'),
  (14, 'electromagnetic spectrum', 'The range of EM waves from radio to gamma rays.')
) AS c(pos, front, back)
WHERE d.slug = 'phys7b';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'phys7b';
