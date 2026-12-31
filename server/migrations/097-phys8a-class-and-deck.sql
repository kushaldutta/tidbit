-- Migration 097: PHYS 8A — Introductory Physics I, full deck. Catalog: forces, kinetics, equilibria, fluids, waves, and heat.
-- Catalog class id uc-berkeley:phys8a:fa26, slug phys8a.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'uc-berkeley:phys8a:fa26',
  'uc-berkeley',
  'PHYS 8A',
  'Introductory Physics I',
  'fa26',
  'Physics'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'uc-berkeley:phys8a:fa26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'uc-berkeley:phys8a:fa26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'phys8a',
  'PHYS 8A',
  'Introductory Physics I — forces, fluids, waves, and heat',
  'uc-berkeley:phys8a:fa26',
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
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'phys8a');

DELETE FROM public.tidbits
WHERE category_id = 'phys8a';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'phys8a');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'phys8a');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('kinematics', 'Kinematics', 'Position, velocity, acceleration, and projectile motion', 0),
  ('newton', 'Newton''s Laws', 'Force, mass, friction, and circular motion', 1),
  ('energy', 'Work, Energy, and Power', 'Kinetic and potential energy, conservation, and power', 2),
  ('momentum', 'Momentum and Collisions', 'Impulse, conservation, and center of mass', 3),
  ('rotation', 'Rotation and Torque', 'Angular kinematics, moment of inertia, and angular momentum', 4),
  ('equilibrium', 'Equilibrium and Elasticity', 'Static equilibrium, stress, strain, and elastic moduli', 5),
  ('fluids', 'Fluids', 'Pressure, buoyancy, continuity, and Bernoulli', 6),
  ('oscillations', 'Oscillations', 'Simple harmonic motion, pendulums, and damping', 7),
  ('waves-sound', 'Waves and Sound', 'Traveling waves, standing waves, interference, and the Doppler effect', 8),
  ('heat', 'Temperature and Heat', 'Thermal expansion, heat transfer, and the first law', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'phys8a'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Kinematics
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'kinematics'
CROSS JOIN (VALUES
  (0, 'position', 'The location of an object relative to a chosen origin.'),
  (1, 'displacement', 'The change in position, a vector from initial to final location.'),
  (2, 'average velocity', 'Displacement divided by elapsed time.'),
  (3, 'instantaneous velocity', 'The derivative of position with respect to time.'),
  (4, 'acceleration', 'The rate of change of velocity.'),
  (5, 'constant acceleration', 'Motion in which velocity changes at a steady rate, giving x = x0 + v0 t + (1/2) a t squared.'),
  (6, 'free fall', 'Motion under gravity alone, with downward acceleration g near Earth''s surface.'),
  (7, 'g', 'The magnitude of gravitational acceleration near Earth, about 9.8 m/s squared.'),
  (8, 'projectile motion', 'Two-dimensional motion with constant horizontal velocity and vertical acceleration -g, neglecting air resistance.'),
  (9, 'range', 'The horizontal distance a projectile travels before returning to launch height.'),
  (10, 'trajectory', 'The parabolic path of an ideal projectile.'),
  (11, 'relative velocity', 'The velocity of one object as measured in the frame of another.'),
  (12, 'scalar', 'A quantity with magnitude only, such as speed or mass.'),
  (13, 'vector', 'A quantity with magnitude and direction, such as displacement or force.'),
  (14, 'unit vector', 'A vector of length 1 used to specify direction.')
) AS c(pos, front, back)
WHERE d.slug = 'phys8a';

-- =====================================================================
-- 2. Newton's Laws
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'newton'
CROSS JOIN (VALUES
  (0, 'force', 'An interaction that can change an object''s momentum; the SI unit is the newton.'),
  (1, 'Newton first law', 'An object remains at rest or in uniform motion unless a net external force acts.'),
  (2, 'Newton second law', 'Net force equals mass times acceleration, F_net = m a.'),
  (3, 'Newton third law', 'Forces between two bodies are equal in magnitude and opposite in direction.'),
  (4, 'mass', 'A measure of inertia; the SI unit is the kilogram.'),
  (5, 'weight', 'The gravitational force on an object, m g near Earth''s surface.'),
  (6, 'normal force', 'The contact force perpendicular to a surface.'),
  (7, 'tension', 'The pulling force transmitted by a rope or string.'),
  (8, 'static friction', 'A contact force that opposes impending sliding and can take values up to mu_s N.'),
  (9, 'kinetic friction', 'A contact force opposing sliding, approximately mu_k N.'),
  (10, 'free-body diagram', 'A sketch showing all forces acting on one chosen object.'),
  (11, 'inertial mass', 'Mass as it appears in F = m a.'),
  (12, 'centripetal acceleration', 'The inward acceleration v squared / r of an object moving in a circle.'),
  (13, 'uniform circular motion', 'Motion at constant speed on a circular path, requiring a net inward force.'),
  (14, 'drag force', 'A resistive force from a fluid that often grows with speed.')
) AS c(pos, front, back)
WHERE d.slug = 'phys8a';

-- =====================================================================
-- 3. Work, Energy, and Power
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'energy'
CROSS JOIN (VALUES
  (0, 'work', 'The energy transferred by a force; for a constant force, W = F d cos theta.'),
  (1, 'kinetic energy', 'The energy of motion, (1/2) m v squared for a particle.'),
  (2, 'work-energy theorem', 'The net work on a particle equals its change in kinetic energy.'),
  (3, 'potential energy', 'Stored energy associated with configuration, such as gravitational or spring energy.'),
  (4, 'gravitational potential energy', 'm g h near Earth''s surface, with a chosen zero of height.'),
  (5, 'spring potential energy', ' (1/2) k x squared for an ideal spring stretched or compressed by x.'),
  (6, 'Hooke law', 'The restoring force of an ideal spring is F = -k x.'),
  (7, 'conservative force', 'A force whose work depends only on endpoints and can be associated with a potential energy.'),
  (8, 'mechanical energy', 'The sum of kinetic and potential energy.'),
  (9, 'conservation of mechanical energy', 'Mechanical energy stays constant when only conservative forces do work.'),
  (10, 'nonconservative work', 'Work by forces such as friction that can change mechanical energy.'),
  (11, 'power', 'The rate of doing work or transferring energy; average power is work over time.'),
  (12, 'watt', 'The SI unit of power, equal to one joule per second.'),
  (13, 'elastic collision preview', 'A collision that conserves kinetic energy as well as momentum.'),
  (14, 'energy diagram', 'A plot of potential energy versus position used to read turning points and equilibrium.')
) AS c(pos, front, back)
WHERE d.slug = 'phys8a';

-- =====================================================================
-- 4. Momentum and Collisions
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'momentum'
CROSS JOIN (VALUES
  (0, 'momentum', 'Mass times velocity, p = m v.'),
  (1, 'impulse', 'The change in momentum, equal to the integral of force over time.'),
  (2, 'impulse-momentum theorem', 'The impulse delivered to an object equals its change in momentum.'),
  (3, 'conservation of momentum', 'Total momentum of an isolated system stays constant.'),
  (4, 'isolated system', 'A system with no net external force, so internal forces cancel in pairs.'),
  (5, 'elastic collision', 'A collision that conserves both momentum and kinetic energy.'),
  (6, 'inelastic collision', 'A collision that conserves momentum but not kinetic energy.'),
  (7, 'perfectly inelastic collision', 'A collision in which the objects stick together and move with a common velocity.'),
  (8, 'center of mass', 'The mass-weighted average position of a system.'),
  (9, 'center-of-mass velocity', 'Total momentum divided by total mass.'),
  (10, 'recoil', 'The backward motion of one body when another is expelled, required by momentum conservation.'),
  (11, 'ballistic pendulum', 'A device that uses an inelastic collision and energy conservation after impact to find a projectile speed.'),
  (12, 'two-dimensional collision', 'A collision analyzed by conserving momentum separately along x and y.'),
  (13, 'rocket equation idea', 'A rocket accelerates by expelling mass backward, increasing the remaining rocket''s forward momentum.'),
  (14, 'coefficient of restitution', 'The ratio of relative speed after a collision to relative speed before, equal to 1 for an elastic collision.')
) AS c(pos, front, back)
WHERE d.slug = 'phys8a';

-- =====================================================================
-- 5. Rotation and Torque
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'rotation'
CROSS JOIN (VALUES
  (0, 'radian', 'The SI unit of angle, equal to arc length divided by radius.'),
  (1, 'angular velocity', 'The rate of change of angular position.'),
  (2, 'angular acceleration', 'The rate of change of angular velocity.'),
  (3, 'tangential speed', 'v = r omega for a point at radius r rotating with angular speed omega.'),
  (4, 'torque', 'The rotational analog of force, tau = r F sin theta.'),
  (5, 'moment of inertia', 'The rotational analog of mass, I = sum m r squared.'),
  (6, 'Newton second law for rotation', 'Net torque equals I alpha for a rigid body about a fixed axis.'),
  (7, 'parallel-axis theorem', 'I = I_cm + M d squared, relating moments about parallel axes.'),
  (8, 'rotational kinetic energy', ' (1/2) I omega squared.'),
  (9, 'rolling without slipping', 'Motion with v_cm = R omega, combining translation and rotation.'),
  (10, 'angular momentum', 'L = I omega for a rigid body about a principal axis.'),
  (11, 'conservation of angular momentum', 'Angular momentum stays constant when net external torque is zero.'),
  (12, 'right-hand rule', 'A convention that assigns the direction of angular velocity, torque, and angular momentum.'),
  (13, 'lever arm', 'The perpendicular distance from the axis to the line of action of a force.'),
  (14, 'precession', 'The slow sweep of a spinning gyroscope''s axis caused by gravitational torque.')
) AS c(pos, front, back)
WHERE d.slug = 'phys8a';

-- =====================================================================
-- 6. Equilibrium and Elasticity
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'equilibrium'
CROSS JOIN (VALUES
  (0, 'static equilibrium', 'A state in which net force and net torque are both zero.'),
  (1, 'first condition of equilibrium', 'The vector sum of forces on an object is zero.'),
  (2, 'second condition of equilibrium', 'The sum of torques about any axis is zero.'),
  (3, 'center of gravity', 'The point where the total weight can be taken to act.'),
  (4, 'stable equilibrium', 'A balance that restores the object after a small displacement.'),
  (5, 'unstable equilibrium', 'A balance that is lost after a small displacement.'),
  (6, 'stress', 'Force per unit area applied to a material.'),
  (7, 'strain', 'The fractional deformation produced by stress.'),
  (8, 'Young modulus', 'Tensile stress divided by tensile strain in the linear elastic range.'),
  (9, 'shear modulus', 'Shear stress divided by shear strain.'),
  (10, 'bulk modulus', 'The ratio of pressure change to fractional volume change.'),
  (11, 'elastic limit', 'The maximum stress from which a material returns to its original shape.'),
  (12, 'ultimate strength', 'The maximum stress a material can withstand before breaking.'),
  (13, 'Hooke region', 'The range in which stress is proportional to strain.'),
  (14, 'bone or beam bending', 'A deformation in which one side is compressed and the other is stretched.')
) AS c(pos, front, back)
WHERE d.slug = 'phys8a';

-- =====================================================================
-- 7. Fluids
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'fluids'
CROSS JOIN (VALUES
  (0, 'fluid', 'A substance that flows and cannot sustain a shear stress at rest, including liquids and gases.'),
  (1, 'density', 'Mass per unit volume.'),
  (2, 'pressure', 'Force per unit area; the SI unit is the pascal.'),
  (3, 'hydrostatic pressure', 'Pressure that increases with depth as p = p0 + rho g h in a static liquid.'),
  (4, 'Pascal principle', 'A pressure change applied to an enclosed fluid is transmitted undiminished throughout the fluid.'),
  (5, 'buoyant force', 'The upward force on an immersed object equal to the weight of displaced fluid.'),
  (6, 'Archimedes principle', 'The buoyant force equals the weight of the fluid displaced by the object.'),
  (7, 'floating', 'A state in which an object displaces a weight of fluid equal to its own weight.'),
  (8, 'continuity equation', 'For incompressible flow, A v is constant along a streamline.'),
  (9, 'Bernoulli equation', 'Along a streamline, p + rho g h + (1/2) rho v squared is constant for ideal flow.'),
  (10, 'streamline', 'A path tangent to the fluid velocity at every point.'),
  (11, 'viscosity', 'A fluid''s resistance to shear flow.'),
  (12, 'laminar flow', 'Smooth layered flow at sufficiently low speed.'),
  (13, 'turbulent flow', 'Irregular mixing flow that appears at higher Reynolds number.'),
  (14, 'surface tension', 'The energy cost or force associated with a liquid surface, caused by molecular cohesion.')
) AS c(pos, front, back)
WHERE d.slug = 'phys8a';

-- =====================================================================
-- 8. Oscillations
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'oscillations'
CROSS JOIN (VALUES
  (0, 'periodic motion', 'Motion that repeats at regular time intervals.'),
  (1, 'simple harmonic motion', 'Oscillation in which the restoring force is proportional to displacement and opposite in direction.'),
  (2, 'amplitude', 'The maximum displacement from equilibrium.'),
  (3, 'period', 'The time for one complete oscillation.'),
  (4, 'frequency', 'The number of oscillations per second, equal to 1/T.'),
  (5, 'angular frequency', 'omega = 2 pi f, appearing in x = A cos(omega t + phi).'),
  (6, 'phase constant', 'The angle phi that sets the initial conditions of an oscillator.'),
  (7, 'mass-spring period', 'T = 2 pi sqrt(m / k) for an ideal spring.'),
  (8, 'simple pendulum', 'A mass on a light string; for small angles T = 2 pi sqrt(L / g).'),
  (9, 'physical pendulum', 'An extended object that oscillates about a pivot, with period set by I, m, g, and pivot distance.'),
  (10, 'energy in SHM', 'Total energy is (1/2) k A squared, trading between kinetic and potential forms.'),
  (11, 'damping', 'Loss of oscillator energy, often to friction or drag, that decreases amplitude over time.'),
  (12, 'underdamping', 'Damped motion that still oscillates while the amplitude decays.'),
  (13, 'critical damping', 'The fastest return to equilibrium without oscillation.'),
  (14, 'resonance', 'A large amplitude response when a driving frequency matches a natural frequency.')
) AS c(pos, front, back)
WHERE d.slug = 'phys8a';

-- =====================================================================
-- 9. Waves and Sound
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'waves-sound'
CROSS JOIN (VALUES
  (0, 'mechanical wave', 'A disturbance that travels through a medium by particle oscillations.'),
  (1, 'transverse wave', 'A wave whose medium oscillates perpendicular to the direction of travel.'),
  (2, 'longitudinal wave', 'A wave whose medium oscillates parallel to the direction of travel, as in sound.'),
  (3, 'wave speed', 'v = f lambda for a periodic wave.'),
  (4, 'string wave speed', 'sqrt(T / mu), set by tension and linear mass density.'),
  (5, 'superposition', 'The net displacement is the sum of overlapping wave displacements.'),
  (6, 'standing wave', 'A pattern of nodes and antinodes formed by two identical waves traveling in opposite directions.'),
  (7, 'node', 'A point of zero amplitude on a standing wave.'),
  (8, 'antinode', 'A point of maximum amplitude on a standing wave.'),
  (9, 'fundamental frequency', 'The lowest standing-wave frequency of a string or pipe.'),
  (10, 'harmonic', 'An integer multiple of the fundamental frequency.'),
  (11, 'sound intensity', 'Power per unit area carried by a sound wave.'),
  (12, 'decibel', 'A logarithmic unit of sound intensity level.'),
  (13, 'beat', 'A slow amplitude modulation heard when two close frequencies interfere.'),
  (14, 'Doppler effect', 'A frequency shift caused by relative motion of source and observer.')
) AS c(pos, front, back)
WHERE d.slug = 'phys8a';

-- =====================================================================
-- 10. Temperature and Heat
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'heat'
CROSS JOIN (VALUES
  (0, 'temperature', 'A measure of thermal state; in kinetic theory it is related to average molecular kinetic energy.'),
  (1, 'thermal equilibrium', 'The state in which two systems in contact have the same temperature and no net heat flow.'),
  (2, 'zeroth law', 'If A is in thermal equilibrium with B and with C, then B and C are in thermal equilibrium with each other.'),
  (3, 'Celsius and kelvin', 'Temperature scales related by T_K = T_C + 273.15.'),
  (4, 'thermal expansion', 'The change in size of a material when its temperature changes.'),
  (5, 'heat', 'Energy transferred because of a temperature difference.'),
  (6, 'specific heat', 'The heat needed to raise the temperature of one kilogram of a substance by one kelvin.'),
  (7, 'calorimetry', 'Measurement of heat transfer by tracking temperature changes in an isolated system.'),
  (8, 'latent heat', 'Heat absorbed or released during a phase change at constant temperature.'),
  (9, 'conduction', 'Heat transfer by microscopic collisions without bulk motion of the material.'),
  (10, 'convection', 'Heat transfer by bulk movement of a fluid.'),
  (11, 'radiation', 'Heat transfer by electromagnetic waves, which can occur through vacuum.'),
  (12, 'ideal gas law', 'P V = n R T, relating pressure, volume, amount, and absolute temperature.'),
  (13, 'first law of thermodynamics', 'Delta U = Q - W, energy conservation including heat and work.'),
  (14, 'internal energy', 'The microscopic energy of a system, which for an ideal gas depends only on temperature.')
) AS c(pos, front, back)
WHERE d.slug = 'phys8a';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'phys8a';
