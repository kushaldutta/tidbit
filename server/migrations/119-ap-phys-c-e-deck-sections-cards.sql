-- Migration 119: AP Physics C Electricity and Magnetism full deck. Electrostatics, Gauss law, circuits, magnetism, and Maxwell equations.
-- Catalog class id hs-ap:ap_phys_ce:ap26, slug ap-phys-c-e.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'hs-ap:ap_phys_ce:ap26',
  'high-school-ap',
  'AP Physics C: E',
  'AP Physics C: Electricity & Magnetism',
  'ap26',
  'Physics'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'hs-ap:ap_phys_ce:ap26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'hs-ap:ap_phys_ce:ap26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'ap-phys-c-e',
  'AP Physics C: E&M',
  'Calculus-based electrostatics, circuits, and magnetism',
  'hs-ap:ap_phys_ce:ap26',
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
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'ap-phys-c-e');

DELETE FROM public.tidbits
WHERE category_id = 'ap-phys-c-e';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-phys-c-e');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-phys-c-e');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('charge', 'Electrostatics: Charge and Coulomb Law', 'Charge, conductors, and Coulomb force', 0),
  ('efieldc', 'Electric Field', 'Fields of point charges and continuous distributions', 1),
  ('gauss', 'Gauss Law', 'Flux and symmetric charge distributions', 2),
  ('potential', 'Electric Potential', 'Potential, potential energy, and capacitors', 3),
  ('current', 'Current, Resistance, and DC Circuits', 'Ohm law, Kirchhoff, and RC circuits', 4),
  ('magc', 'Magnetic Fields and Forces', 'B fields, forces, and sources of B', 5),
  ('induct', 'Electromagnetic Induction', 'Faraday, Lenz, inductance, and RL circuits', 6),
  ('maxwell', 'Maxwell Equations and EM Waves', 'Displacement current and wave properties', 7),
  ('em-apps', 'Applications of E&M', 'Devices, materials, and multi-concept problems', 8),
  ('em-skills', 'E&M Experimental and Graphical Skills', 'Labs, linearization, and field reasoning', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'ap-phys-c-e'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Electrostatics: Charge and Coulomb Law
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'charge'
CROSS JOIN (VALUES
  (0, 'elementary charge', 'e = 1.60 x 10^-19 C.'),
  (1, 'Coulomb constant', 'k = 8.99 x 10^9 N m^2 / C^2.'),
  (2, 'Coulomb law vector form', 'Force on q1 due to q2 is along the line joining them, attractive or repulsive by signs.'),
  (3, 'superposition of forces', 'Net electric force is the vector sum of individual Coulomb forces.'),
  (4, 'charging by conduction', 'Charge transfer by contact.'),
  (5, 'charging by induction', 'Charge redistribution without contact, often followed by grounding.'),
  (6, 'conductor electrostatics', 'Excess charge resides on the surface; E is zero inside a conductor in electrostatic equilibrium.'),
  (7, 'insulator', 'A material that does not allow free charge motion.'),
  (8, 'polarization of an insulator', 'Charge separation in a neutral insulator in an external field.'),
  (9, 'electroscope', 'A device that detects charge by deflection of leaves or a needle.'),
  (10, 'conservation of charge', 'Net charge of an isolated system remains constant.'),
  (11, 'quantization of charge', 'Charge comes in integer multiples of e.'),
  (12, 'linear charge density', 'lambda = Q / L.'),
  (13, 'surface charge density', 'sigma = Q / A.'),
  (14, 'volume charge density', 'rho = Q / V.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys-c-e';

-- =====================================================================
-- 2. Electric Field
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'efieldc'
CROSS JOIN (VALUES
  (0, 'electric field definition', 'E = F / q0 for a positive test charge.'),
  (1, 'field of a point charge', 'E = k |q| / r^2, directed away from positive charge.'),
  (2, 'field superposition', 'Net E is the vector sum of fields from all charges.'),
  (3, 'electric dipole', 'Equal and opposite charges separated by a distance.'),
  (4, 'dipole moment', 'p = q d, directed from negative to positive charge.'),
  (5, 'field on a dipole axis', 'A dipole field that falls approximately as 1/r^3 far away.'),
  (6, 'torque on a dipole', 'tau = p E sin theta.'),
  (7, 'potential energy of a dipole', 'U = - p dot E.'),
  (8, 'field of a continuous distribution', 'E = integral k dq / r^2 in vector form.'),
  (9, 'field of an infinite line', 'E = 2 k lambda / r.'),
  (10, 'field of a ring on axis', 'A field directed along the axis that is zero at the center.'),
  (11, 'field of a disk on axis', 'Obtained by integrating ring contributions.'),
  (12, 'uniform field approximation', 'Near a large charged sheet, E is approximately constant.'),
  (13, 'motion in a uniform E field', 'A charged particle has constant acceleration qE/m.'),
  (14, 'electric field lines', 'Lines tangent to E that begin on positive charge and end on negative charge.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys-c-e';

-- =====================================================================
-- 3. Gauss Law
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'gauss'
CROSS JOIN (VALUES
  (0, 'electric flux', 'integral E dot dA.'),
  (1, 'Gauss law', 'Closed-surface flux equals Q_enclosed / epsilon0.'),
  (2, 'Gaussian surface', 'A closed surface chosen to exploit symmetry.'),
  (3, 'spherical symmetry', 'A Gaussian sphere used for point charges and spherical shells.'),
  (4, 'cylindrical symmetry', 'A Gaussian cylinder used for infinite lines or cylinders.'),
  (5, 'planar symmetry', 'A Gaussian pillbox used for infinite sheets.'),
  (6, 'field of a spherical shell', 'E = kQ / r^2 outside and 0 inside for a thin conducting shell.'),
  (7, 'field inside a uniform insulating sphere', 'E grows linearly with r.'),
  (8, 'field of an infinite sheet', 'E = sigma / (2 epsilon0) on each side.'),
  (9, 'field of a conducting plate', 'E = sigma / epsilon0 just outside the surface.'),
  (10, 'epsilon0', 'The vacuum permittivity, 8.85 x 10^-12 C^2 / N m^2.'),
  (11, 'flux through a closed surface with no charge', 'Net flux is zero if no charge is enclosed.'),
  (12, 'nonuniform field flux', 'Flux must be computed with a surface integral if E is not constant.'),
  (13, 'Gauss law and Coulomb law', 'Gauss law implies Coulomb law for a point charge.'),
  (14, 'symmetry requirement', 'Gauss law always holds, but it easily gives E only when symmetry makes E constant on the surface.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys-c-e';

-- =====================================================================
-- 4. Electric Potential
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'potential'
CROSS JOIN (VALUES
  (0, 'electric potential energy', 'U = q V for a charge in a potential.'),
  (1, 'potential of a point charge', 'V = k q / r, with V = 0 at infinity.'),
  (2, 'potential difference', 'delta V = - integral E dot dl.'),
  (3, 'E from potential', 'E = - dV/dx in one dimension, or -grad V in three dimensions.'),
  (4, 'equipotential surface', 'A surface of constant V, perpendicular to E.'),
  (5, 'potential of a conductor', 'The entire conductor is an equipotential in electrostatics.'),
  (6, 'electron volt', '1 eV = 1.60 x 10^-19 J.'),
  (7, 'capacitance definition', 'C = Q / V.'),
  (8, 'parallel-plate C', 'C = epsilon0 A / d.'),
  (9, 'capacitors in parallel', 'Equivalent C is the sum of capacitances.'),
  (10, 'capacitors in series', 'Reciprocal of equivalent C is the sum of reciprocals.'),
  (11, 'energy in a capacitor', 'U = Q^2 / (2C) = (1/2) C V^2 = (1/2) Q V.'),
  (12, 'dielectric constant', 'kappa, the factor by which a dielectric increases capacitance.'),
  (13, 'energy density of E field', 'u = (1/2) epsilon0 E^2.'),
  (14, 'work to assemble charges', 'The potential energy of a charge configuration.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys-c-e';

-- =====================================================================
-- 5. Current, Resistance, and DC Circuits
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'current'
CROSS JOIN (VALUES
  (0, 'current density', 'J = I / A, related to drift speed and carrier density.'),
  (1, 'drift speed', 'Average speed of charge carriers along a conductor.'),
  (2, 'Ohm law microscopic', 'J = sigma E, with conductivity sigma.'),
  (3, 'resistance and resistivity', 'R = rho L / A.'),
  (4, 'temperature and resistivity', 'Resistivity of metals typically increases with temperature.'),
  (5, 'emf', 'Work per charge done by a source.'),
  (6, 'Kirchhoff rules', 'Junction rule for charge and loop rule for energy.'),
  (7, 'RC charging', 'q = C emf (1 - e^(-t/RC)).'),
  (8, 'RC discharging', 'q = Q0 e^(-t/RC).'),
  (9, 'time constant RC', 'tau = RC.'),
  (10, 'power in a resistor', 'P = I^2 R.'),
  (11, 'internal resistance', 'r inside a battery, so terminal voltage is emf - I r when discharging.'),
  (12, 'ammeter placement', 'In series, ideally with zero resistance.'),
  (13, 'voltmeter placement', 'In parallel, ideally with infinite resistance.'),
  (14, 'steady-state capacitor', 'After a long time in DC, a capacitor acts as an open circuit.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys-c-e';

-- =====================================================================
-- 6. Magnetic Fields and Forces
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'magc'
CROSS JOIN (VALUES
  (0, 'magnetic force on a moving charge', 'F = q v cross B.'),
  (1, 'magnetic force does no work', 'The force is perpendicular to velocity, so speed is unchanged.'),
  (2, 'cyclotron radius', 'r = m v / (|q| B) when v is perpendicular to B.'),
  (3, 'cyclotron period', 'T = 2 pi m / (|q| B).'),
  (4, 'velocity selector', 'Crossed E and B fields that pass particles with v = E/B.'),
  (5, 'mass spectrometer', 'A device that separates ions by mass-to-charge using magnetic deflection.'),
  (6, 'force on a current-carrying wire', 'F = I L cross B.'),
  (7, 'torque on a current loop', 'tau = mu cross B, with mu = N I A.'),
  (8, 'magnetic moment', 'A vector describing a loop''s magnetic strength and orientation.'),
  (9, 'Biot-Savart law', 'The magnetic field produced by a current element.'),
  (10, 'field of a long straight wire', 'B = mu0 I / (2 pi r).'),
  (11, 'field at the center of a loop', 'B = mu0 I / (2 R).'),
  (12, 'field of a solenoid', 'B = mu0 n I inside an ideal solenoid.'),
  (13, 'Ampere law', 'integral B dot dl = mu0 I_enclosed.'),
  (14, 'mu0', 'The vacuum permeability, 4 pi x 10^-7 T m / A.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys-c-e';

-- =====================================================================
-- 7. Electromagnetic Induction
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'induct'
CROSS JOIN (VALUES
  (0, 'magnetic flux', 'integral B dot dA.'),
  (1, 'Faraday law', 'emf = - d Phi_B / dt.'),
  (2, 'Lenz law', 'The induced current produces flux opposing the change.'),
  (3, 'motional emf', 'emf = B l v for a rod moving perpendicular to B.'),
  (4, 'induced electric field', 'A changing magnetic flux produces a nonconservative electric field.'),
  (5, 'eddy current', 'A circulating induced current in a bulk conductor.'),
  (6, 'generator principle', 'A rotating coil in a magnetic field produces alternating emf.'),
  (7, 'inductance', 'L = Phi_B / I for a coil, or the constant relating emf to dI/dt.'),
  (8, 'self-inductance', 'Induced emf in a circuit due to its own changing current, emf = -L dI/dt.'),
  (9, 'inductor energy', 'U = (1/2) L I^2.'),
  (10, 'RL circuit growth', 'Current approaches emf/R as I = (emf/R)(1 - e^(-t/(L/R))).'),
  (11, 'RL time constant', 'tau = L / R.'),
  (12, 'mutual inductance', 'Induced emf in one circuit due to changing current in another.'),
  (13, 'transformer equation', 'V_s / V_p = N_s / N_p for an ideal transformer.'),
  (14, 'LC oscillation', 'Charge and current oscillate with omega = 1 / sqrt(LC).')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys-c-e';

-- =====================================================================
-- 8. Maxwell Equations and EM Waves
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'maxwell'
CROSS JOIN (VALUES
  (0, 'Maxwell equations', 'The four equations that summarize classical electromagnetism.'),
  (1, 'Gauss law for magnetism', 'Magnetic flux through a closed surface is zero; no magnetic monopoles.'),
  (2, 'Faraday law in Maxwell form', 'Circulation of E equals -d Phi_B / dt.'),
  (3, 'Ampere-Maxwell law', 'Circulation of B equals mu0 (I_enc + epsilon0 d Phi_E / dt).'),
  (4, 'displacement current', 'epsilon0 d Phi_E / dt, which produces magnetic field like a real current.'),
  (5, 'EM wave speed', 'c = 1 / sqrt(mu0 epsilon0).'),
  (6, 'E and B in a wave', 'E and B are perpendicular to each other and to the propagation direction.'),
  (7, 'E/B ratio', 'E = c B in an EM wave in vacuum.'),
  (8, 'Poynting vector', 'S = (1/mu0) E cross B, giving energy flux.'),
  (9, 'intensity of an EM wave', 'Average power per unit area.'),
  (10, 'radiation pressure', 'Pressure exerted by EM radiation on a surface.'),
  (11, 'polarization of an EM wave', 'The direction of the electric field oscillation.'),
  (12, 'electromagnetic spectrum', 'Radio through gamma rays, all traveling at c in vacuum.'),
  (13, 'continuity of charge', 'Local conservation of charge is built into Maxwell equations.'),
  (14, 'light as an EM wave', 'Visible light is an electromagnetic wave.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys-c-e';

-- =====================================================================
-- 9. Applications of E&M
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'em-apps'
CROSS JOIN (VALUES
  (0, 'RC filter idea', 'A resistor-capacitor combination that preferentially passes some frequencies.'),
  (1, 'Hall effect', 'A transverse voltage that appears when a current-carrying conductor is in a magnetic field.'),
  (2, 'rail gun or sliding bar', 'A circuit whose area changes, inducing emf and magnetic force.'),
  (3, 'coaxial cable capacitance', 'Capacitance per length found from the potential difference between cylinders.'),
  (4, 'coaxial cable inductance', 'Inductance per length found from magnetic flux between conductors.'),
  (5, 'dielectric insertion', 'Inserting a dielectric changes C, and the energy change depends on whether charge or voltage is held fixed.'),
  (6, 'charged particle in E and B', 'Motion combining electric acceleration and magnetic circular deflection.'),
  (7, 'magnetic braking', 'Eddy currents that produce a drag force opposing motion.'),
  (8, 'solenoid inductor', 'L = mu0 n^2 A l for a long solenoid.'),
  (9, 'energy stored in a magnetic field', 'Magnetic energy density is B^2 / (2 mu0).'),
  (10, 'RC lab measurement', 'Finding C or R from a charging or discharging curve.'),
  (11, 'RL lab measurement', 'Finding L from the time constant of current growth.'),
  (12, 'Wheatstone bridge', 'A circuit used to measure an unknown resistance by balancing voltages.'),
  (13, 'potentiometer', 'A variable resistor used as a voltage divider.'),
  (14, 'ground and safety', 'A low-resistance path that keeps appliance cases near Earth potential.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys-c-e';

-- =====================================================================
-- 10. E&M Experimental and Graphical Skills
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'em-skills'
CROSS JOIN (VALUES
  (0, 'linearize RC discharge', 'ln V versus t is linear with slope -1/RC.'),
  (1, 'linearize RL growth', 'A log plot of remaining current versus t is linear with slope -R/L.'),
  (2, 'equipotential mapping', 'Tracing constant-voltage lines to infer the electric field.'),
  (3, 'field from slope of V', 'E_x = - dV/dx.'),
  (4, 'right-hand rules check', 'Using consistent right-hand conventions for force, field, and torque.'),
  (5, 'symmetry argument', 'Identifying which components of E or B must vanish by symmetry.'),
  (6, 'Gaussian surface choice', 'Picking a surface on which E is constant or perpendicular as needed.'),
  (7, 'Amperian loop choice', 'Picking a loop on which B is constant or perpendicular as needed.'),
  (8, 'sign of induced emf', 'Using Lenz law to determine current direction.'),
  (9, 'circuit diagram conventions', 'Standard symbols for batteries, resistors, capacitors, and inductors.'),
  (10, 'uncertainty in slope', 'Estimating how scatter affects a derived constant such as epsilon0 or mu0.'),
  (11, 'percent difference vs accepted value', 'Comparing a measured constant with a known value.'),
  (12, 'limiting case for capacitors', 'Checking series and parallel formulas when one C goes to 0 or infinity.'),
  (13, 'energy accounting in circuits', 'Battery energy equals resistor dissipation plus stored capacitor or inductor energy.'),
  (14, 'model assumptions', 'Ideal wires, ideal meters, and negligible fringing as common approximations.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys-c-e';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'ap-phys-c-e';
