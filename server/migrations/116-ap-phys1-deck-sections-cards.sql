-- Migration 116: AP Physics 1 full deck. Kinematics, forces, energy, momentum, rotation, oscillations, fluids, and circuits.
-- Catalog class id hs-ap:ap_phys1:ap26, slug ap-phys1.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'hs-ap:ap_phys1:ap26',
  'high-school-ap',
  'AP Physics 1',
  'AP Physics 1: Algebra-Based',
  'ap26',
  'Physics'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'hs-ap:ap_phys1:ap26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'hs-ap:ap_phys1:ap26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'ap-phys1',
  'AP Physics 1',
  'Algebra-based mechanics, waves, and introductory physics',
  'hs-ap:ap_phys1:ap26',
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
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'ap-phys1');

DELETE FROM public.tidbits
WHERE category_id = 'ap-phys1';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-phys1');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-phys1');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('kin1', 'Kinematics', 'Motion in one and two dimensions', 0),
  ('dyn1', 'Dynamics', 'Newton laws, friction, and circular motion', 1),
  ('energy1', 'Energy', 'Work, kinetic and potential energy, and power', 2),
  ('mom1', 'Linear Momentum', 'Impulse, collisions, and center of mass', 3),
  ('rot1', 'Torque and Rotational Motion', 'Angular kinematics, torque, and angular momentum', 4),
  ('osc1', 'Oscillations and Gravitation', 'SHM, pendulums, and universal gravitation', 5),
  ('waves1', 'Waves and Sound', 'Traveling waves, standing waves, and Doppler effect', 6),
  ('fluids1', 'Fluids', 'Density, pressure, buoyancy, and fluid flow', 7),
  ('elec1', 'Electric Charge, Force, and Circuits', 'Coulomb law, current, resistance, and simple circuits', 8),
  ('phys1-skills', 'Experimental Design and Representations', 'Graphs, uncertainty, and lab reasoning', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'ap-phys1'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Kinematics
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'kin1'
CROSS JOIN (VALUES
  (0, 'displacement', 'Change in position, a vector.'),
  (1, 'velocity', 'Rate of change of position.'),
  (2, 'acceleration', 'Rate of change of velocity.'),
  (3, 'average velocity', 'Displacement divided by elapsed time.'),
  (4, 'instantaneous velocity', 'Velocity at a single moment, the slope of a position-time graph.'),
  (5, 'kinematic equation', 'A constant-acceleration relation such as v = v0 + at.'),
  (6, 'free fall', 'Motion under gravity alone, with acceleration g downward.'),
  (7, 'projectile motion', 'Two-dimensional motion with constant horizontal velocity and vertical acceleration -g.'),
  (8, 'range of a projectile', 'Horizontal distance traveled before landing.'),
  (9, 'position-time graph', 'A graph whose slope is velocity.'),
  (10, 'velocity-time graph', 'A graph whose slope is acceleration and whose area is displacement.'),
  (11, 'scalar', 'A quantity with magnitude only, such as speed.'),
  (12, 'vector', 'A quantity with magnitude and direction, such as velocity.'),
  (13, 'relative velocity', 'Velocity of one object as measured from another moving frame.'),
  (14, 'uniform motion', 'Motion at constant velocity.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys1';

-- =====================================================================
-- 2. Dynamics
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'dyn1'
CROSS JOIN (VALUES
  (0, 'Newton first law', 'An object remains at rest or in uniform motion unless a net force acts.'),
  (1, 'Newton second law', 'Net force equals mass times acceleration.'),
  (2, 'Newton third law', 'Forces between two objects are equal in magnitude and opposite in direction.'),
  (3, 'inertia', 'Resistance of an object to a change in motion, related to mass.'),
  (4, 'weight', 'The gravitational force on an object, mg near Earth.'),
  (5, 'normal force', 'The perpendicular contact force from a surface.'),
  (6, 'friction', 'A contact force that opposes relative sliding or the tendency to slide.'),
  (7, 'static friction', 'Friction that prevents sliding; its maximum is mu_s N.'),
  (8, 'kinetic friction', 'Friction on a sliding object, mu_k N.'),
  (9, 'free-body diagram', 'A sketch showing all forces acting on one object.'),
  (10, 'tension', 'The pulling force transmitted by a string or rope.'),
  (11, 'centripetal acceleration', 'Inward acceleration in circular motion, v^2 / r.'),
  (12, 'centripetal force', 'The net inward force that keeps an object moving in a circle.'),
  (13, 'apparent weight', 'The normal force felt in an accelerating elevator or similar situation.'),
  (14, 'terminal velocity', 'Constant speed reached when drag balances weight.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys1';

-- =====================================================================
-- 3. Energy
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'energy1'
CROSS JOIN (VALUES
  (0, 'work', 'Force times displacement along the force, W = F d cos theta.'),
  (1, 'kinetic energy', 'Energy of motion, (1/2) m v^2.'),
  (2, 'gravitational potential energy', 'Energy stored by height, m g h near Earth.'),
  (3, 'spring potential energy', 'Energy stored in a spring, (1/2) k x^2.'),
  (4, 'work-energy theorem', 'Net work equals the change in kinetic energy.'),
  (5, 'conservation of mechanical energy', 'K + U stays constant when only conservative forces do work.'),
  (6, 'conservative force', 'A force whose work depends only on endpoints, such as gravity.'),
  (7, 'nonconservative force', 'A force such as friction that can change mechanical energy.'),
  (8, 'power', 'Rate of doing work or transferring energy.'),
  (9, 'Hooke law', 'Spring force F = -k x.'),
  (10, 'elastic collision energy', 'Kinetic energy is conserved in an elastic collision.'),
  (11, 'inelastic collision energy', 'Some kinetic energy is converted to other forms.'),
  (12, 'energy bar chart', 'A diagram showing energy stores before and after a process.'),
  (13, 'mechanical advantage', 'The factor by which a machine multiplies force.'),
  (14, 'efficiency', 'Useful energy output divided by energy input.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys1';

-- =====================================================================
-- 4. Linear Momentum
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'mom1'
CROSS JOIN (VALUES
  (0, 'momentum', 'Mass times velocity, a vector.'),
  (1, 'impulse', 'Force times time interval, equal to change in momentum.'),
  (2, 'conservation of momentum', 'Total momentum stays constant if net external force is zero.'),
  (3, 'elastic collision', 'A collision that conserves both momentum and kinetic energy.'),
  (4, 'perfectly inelastic collision', 'A collision in which objects stick together.'),
  (5, 'explosion', 'A process in which internal forces push objects apart, conserving momentum if external impulse is negligible.'),
  (6, 'center of mass', 'The mass-weighted average position of a system.'),
  (7, 'recoil', 'Backward motion of one object when another is launched forward.'),
  (8, 'impulse-momentum theorem', 'The impulse on an object equals its change in momentum.'),
  (9, 'isolated system', 'A system with no net external force, so momentum is conserved.'),
  (10, 'two-dimensional collision', 'A collision analyzed with separate x and y momentum conservation.'),
  (11, 'ballistic pendulum idea', 'Using a perfectly inelastic collision plus energy conservation after impact.'),
  (12, 'momentum of a photon idea', 'Light carries momentum even though photons have no rest mass; used qualitatively.'),
  (13, 'internal force', 'A force between parts of a system that cancels in pairs by the third law.'),
  (14, 'external force', 'A force from outside the system that can change total momentum.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys1';

-- =====================================================================
-- 5. Torque and Rotational Motion
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'rot1'
CROSS JOIN (VALUES
  (0, 'angular displacement', 'Change in angle, in radians.'),
  (1, 'angular velocity', 'Rate of change of angular displacement.'),
  (2, 'angular acceleration', 'Rate of change of angular velocity.'),
  (3, 'radian', 'An angle whose arc length equals the radius.'),
  (4, 'torque', 'The rotational analog of force, r F sin theta.'),
  (5, 'lever arm', 'The perpendicular distance from the axis to the line of force.'),
  (6, 'moment of inertia', 'Rotational inertia, depending on mass and its distribution.'),
  (7, 'Newton second law for rotation', 'Net torque equals I alpha.'),
  (8, 'rotational kinetic energy', '(1/2) I omega^2.'),
  (9, 'rolling without slipping', 'v = r omega for a wheel rolling on a surface.'),
  (10, 'angular momentum', 'L = I omega for a rigid body about a fixed axis.'),
  (11, 'conservation of angular momentum', 'Angular momentum stays constant if net external torque is zero.'),
  (12, 'static equilibrium', 'Net force and net torque are both zero.'),
  (13, 'center of gravity', 'The point where the total weight can be treated as acting.'),
  (14, 'right-hand rule for torque', 'A convention for the direction of the torque vector.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys1';

-- =====================================================================
-- 6. Oscillations and Gravitation
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'osc1'
CROSS JOIN (VALUES
  (0, 'simple harmonic motion', 'Oscillation with restoring force proportional to displacement.'),
  (1, 'period', 'Time for one complete cycle.'),
  (2, 'frequency', 'Cycles per second, f = 1/T.'),
  (3, 'amplitude', 'Maximum displacement from equilibrium.'),
  (4, 'mass-spring period', 'T = 2 pi sqrt(m/k).'),
  (5, 'simple pendulum period', 'T = 2 pi sqrt(L/g) for small angles.'),
  (6, 'restoring force', 'A force that pushes a system back toward equilibrium.'),
  (7, 'phase', 'The stage of an oscillation within its cycle.'),
  (8, 'Newton law of gravitation', 'F = G m1 m2 / r^2.'),
  (9, 'gravitational field', 'Force per unit mass, g = GM / r^2.'),
  (10, 'orbit', 'A closed path of one body around another under gravity.'),
  (11, 'Kepler third law', 'T^2 is proportional to r^3 for orbits around the same central mass.'),
  (12, 'escape speed', 'The minimum speed needed to leave a gravitational field, sqrt(2GM/r).'),
  (13, 'geosynchronous orbit', 'An orbit with period equal to Earth''s rotation period.'),
  (14, 'weightlessness', 'The sensation of zero apparent weight in free fall, including orbit.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys1';

-- =====================================================================
-- 7. Waves and Sound
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'waves1'
CROSS JOIN (VALUES
  (0, 'mechanical wave', 'A disturbance that travels through a medium.'),
  (1, 'transverse wave', 'A wave whose oscillation is perpendicular to propagation.'),
  (2, 'longitudinal wave', 'A wave whose oscillation is parallel to propagation.'),
  (3, 'wavelength', 'Distance between consecutive identical points on a wave.'),
  (4, 'wave speed', 'v = f lambda.'),
  (5, 'superposition', 'When waves overlap, displacements add.'),
  (6, 'constructive interference', 'Overlap that produces a larger amplitude.'),
  (7, 'destructive interference', 'Overlap that produces a smaller amplitude.'),
  (8, 'standing wave', 'A wave pattern with nodes and antinodes formed by interference.'),
  (9, 'node', 'A point of zero amplitude on a standing wave.'),
  (10, 'antinode', 'A point of maximum amplitude on a standing wave.'),
  (11, 'fundamental frequency', 'The lowest standing-wave frequency of a string or pipe.'),
  (12, 'harmonic', 'An integer multiple of the fundamental frequency.'),
  (13, 'Doppler effect', 'A change in observed frequency due to relative motion of source and observer.'),
  (14, 'beat frequency', 'The difference of two close frequencies heard as a pulsing loudness.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys1';

-- =====================================================================
-- 8. Fluids
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'fluids1'
CROSS JOIN (VALUES
  (0, 'density', 'Mass per unit volume.'),
  (1, 'pressure', 'Force per unit area.'),
  (2, 'hydrostatic pressure', 'Pressure in a fluid at rest increases with depth, P = P0 + rho g h.'),
  (3, 'Pascal principle', 'A pressure change in an enclosed fluid is transmitted throughout the fluid.'),
  (4, 'buoyant force', 'The upward force on an immersed object, equal to the weight of displaced fluid.'),
  (5, 'Archimedes principle', 'Buoyant force equals the weight of the fluid displaced.'),
  (6, 'floating', 'An object floats when its average density is less than the fluid density.'),
  (7, 'continuity equation', 'A1 v1 = A2 v2 for incompressible flow.'),
  (8, 'Bernoulli equation', 'P + rho g h + (1/2) rho v^2 is constant along a streamline for ideal flow.'),
  (9, 'streamline', 'A path followed by a fluid particle in steady flow.'),
  (10, 'gauge pressure', 'Pressure relative to atmospheric pressure.'),
  (11, 'absolute pressure', 'Gauge pressure plus atmospheric pressure.'),
  (12, 'barometer', 'A device that measures atmospheric pressure.'),
  (13, 'laminar flow', 'Smooth, layered fluid flow.'),
  (14, 'turbulent flow', 'Irregular, mixing fluid flow.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys1';

-- =====================================================================
-- 9. Electric Charge, Force, and Circuits
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'elec1'
CROSS JOIN (VALUES
  (0, 'electric charge', 'A property of matter that causes electric forces; measured in coulombs.'),
  (1, 'conservation of charge', 'Charge is neither created nor destroyed in ordinary processes.'),
  (2, 'Coulomb law', 'F = k |q1 q2| / r^2.'),
  (3, 'conductor', 'A material in which charges move freely.'),
  (4, 'insulator', 'A material in which charges do not move freely.'),
  (5, 'current', 'Rate of charge flow, I = delta Q / delta t.'),
  (6, 'voltage', 'Electric potential difference that can drive current.'),
  (7, 'resistance', 'Opposition to current, R = V / I for ohmic devices.'),
  (8, 'Ohm law', 'V = I R for ohmic resistors.'),
  (9, 'resistivity', 'A material property relating resistance to length and area, R = rho L / A.'),
  (10, 'series circuit', 'Components connected so the same current passes through each.'),
  (11, 'parallel circuit', 'Components connected across the same potential difference.'),
  (12, 'equivalent resistance', 'A single resistance that draws the same current as a combination.'),
  (13, 'electric power', 'P = I V = I^2 R = V^2 / R.'),
  (14, 'Kirchhoff junction rule', 'Current into a junction equals current out.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys1';

-- =====================================================================
-- 10. Experimental Design and Representations
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'phys1-skills'
CROSS JOIN (VALUES
  (0, 'independent variable in a lab', 'The quantity the experimenter changes.'),
  (1, 'dependent variable in a lab', 'The quantity measured in response.'),
  (2, 'linearization', 'Plotting transformed variables so a relationship appears as a straight line.'),
  (3, 'slope interpretation', 'The slope of a best-fit line often equals a physical constant or derived quantity.'),
  (4, 'percent difference', 'A comparison of an experimental value with an accepted value.'),
  (5, 'random error', 'Unpredictable scatter in measurements.'),
  (6, 'systematic error', 'A consistent bias in one direction.'),
  (7, 'precision', 'How close repeated measurements are to each other.'),
  (8, 'accuracy', 'How close a measurement is to the true or accepted value.'),
  (9, 'significant figures', 'Digits that reflect the precision of a measurement.'),
  (10, 'free-body diagram check', 'Every force should have an identified source and direction.'),
  (11, 'energy vs force method', 'Energy methods are often simpler when only speeds or heights are needed.'),
  (12, 'system choice', 'Choosing which objects to include can make conservation laws easier to apply.'),
  (13, 'limiting case', 'Checking a formula in an extreme situation to test reasonableness.'),
  (14, 'units check', 'Verifying that both sides of an equation have the same units.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys1';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'ap-phys1';
