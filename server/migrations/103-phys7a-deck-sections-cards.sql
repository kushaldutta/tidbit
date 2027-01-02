-- Migration 103: PHYS 7A — Physics for Scientists and Engineers I, full deck. Catalog: mechanics and wave motion.
-- Catalog class id uc-berkeley:phys7a:fa26, slug phys7a.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'uc-berkeley:phys7a:fa26',
  'uc-berkeley',
  'PHYS 7A',
  'Physics for Scientists and Engineers I',
  'fa26',
  'Physics'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'uc-berkeley:phys7a:fa26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'uc-berkeley:phys7a:fa26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'phys7a',
  'PHYS 7A',
  'Physics for Scientists and Engineers I — mechanics and wave motion',
  'uc-berkeley:phys7a:fa26',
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
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'phys7a');

DELETE FROM public.tidbits
WHERE category_id = 'phys7a';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'phys7a');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'phys7a');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('kinematics', 'Kinematics', 'Position, velocity, acceleration, and projectile motion in calculus form', 0),
  ('newton', 'Newton''s Laws and Forces', 'Inertia, free-body diagrams, friction, and circular dynamics', 1),
  ('energy', 'Work and Energy', 'Work, kinetic energy, potential energy, and conservation', 2),
  ('momentum', 'Systems and Momentum', 'Center of mass, impulse, collisions, and rockets', 3),
  ('rotation', 'Rotation of Rigid Bodies', 'Torque, moment of inertia, and rolling', 4),
  ('gravity', 'Gravitation', 'Newton''s law, orbits, and gravitational potential', 5),
  ('oscillations', 'Oscillations', 'Simple harmonic motion, pendulums, damping, and driven motion', 6),
  ('waves', 'Mechanical Waves', 'Traveling waves, wave speed, energy, and the wave equation', 7),
  ('sound-stand', 'Sound, Standing Waves, and Doppler', 'Pipes, beats, and moving sources', 8),
  ('fluids-eq', 'Statics, Elasticity, and Fluids', 'Equilibrium, stress, pressure, and Bernoulli flow', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'phys7a'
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
  (0, 'position vector', 'A vector from the origin to a particle, often written r(t).'),
  (1, 'displacement', 'The change in position, Delta r, independent of the path taken.'),
  (2, 'average velocity', 'Displacement divided by elapsed time.'),
  (3, 'instantaneous velocity', 'The derivative dr/dt, tangent to the trajectory.'),
  (4, 'acceleration', 'The derivative of velocity, dv/dt.'),
  (5, 'constant acceleration', 'Motion with a = constant, giving v = v0 + a t and x = x0 + v0 t + (1/2) a t squared.'),
  (6, 'free fall', 'Motion under gravity alone near Earth, with acceleration -g downward.'),
  (7, 'projectile motion', 'Two-dimensional motion with constant horizontal velocity and vertical acceleration -g, neglecting air resistance.'),
  (8, 'relative velocity', 'The velocity of one object measured in the frame of another.'),
  (9, 'unit vector', 'A vector of length 1 that specifies direction, such as i-hat or r-hat.'),
  (10, 'polar coordinates', 'A 2D description using radial distance r and angle theta.'),
  (11, 'tangential acceleration', 'The component of acceleration that changes speed, along the velocity.'),
  (12, 'radial acceleration', 'The inward component v squared / r for circular motion.'),
  (13, 'reference frame', 'A coordinate system used to measure positions and times.'),
  (14, 'trajectory', 'The path traced by a moving particle.')
) AS c(pos, front, back)
WHERE d.slug = 'phys7a';

-- =====================================================================
-- 2. Newton's Laws and Forces
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'newton'
CROSS JOIN (VALUES
  (0, 'Newton first law', 'A particle remains at rest or in uniform motion unless a net external force acts.'),
  (1, 'Newton second law', 'Net force equals the time derivative of momentum; for constant mass, F_net = m a.'),
  (2, 'Newton third law', 'Forces between two bodies are equal in magnitude and opposite in direction.'),
  (3, 'inertial frame', 'A frame in which Newton''s first law holds.'),
  (4, 'mass', 'A measure of inertia; the SI unit is the kilogram.'),
  (5, 'weight', 'The gravitational force on an object, approximately m g near Earth.'),
  (6, 'normal force', 'The contact force perpendicular to a surface.'),
  (7, 'tension', 'The pulling force transmitted along a rope or string.'),
  (8, 'static friction', 'A contact force opposing impending sliding, with magnitude at most mu_s N.'),
  (9, 'kinetic friction', 'A contact force opposing sliding, approximately mu_k N.'),
  (10, 'free-body diagram', 'A sketch of all forces acting on one chosen object.'),
  (11, 'drag force', 'A resistive force from a fluid that typically grows with speed.'),
  (12, 'uniform circular motion', 'Motion at constant speed on a circle, requiring a net inward force m v squared / r.'),
  (13, 'banked curve', 'A tilted roadway that lets a component of the normal force supply centripetal force.'),
  (14, 'noninertial frame', 'An accelerating frame in which fictitious forces appear.')
) AS c(pos, front, back)
WHERE d.slug = 'phys7a';

-- =====================================================================
-- 3. Work and Energy
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'energy'
CROSS JOIN (VALUES
  (0, 'work', 'The line integral of force along a path, W = integral F dot ds.'),
  (1, 'kinetic energy', 'The energy of motion, (1/2) m v squared for a particle.'),
  (2, 'work-energy theorem', 'Net work on a particle equals its change in kinetic energy.'),
  (3, 'power', 'The rate of doing work, P = F dot v for a force on a particle.'),
  (4, 'conservative force', 'A force whose work depends only on endpoints and can be derived from a potential.'),
  (5, 'potential energy', 'Stored energy associated with configuration, defined for conservative forces.'),
  (6, 'gravitational potential energy', 'm g h near Earth, or -G M m / r for Newtonian gravity with zero at infinity.'),
  (7, 'spring potential energy', '(1/2) k x squared for an ideal spring.'),
  (8, 'Hooke law', 'The restoring force of an ideal spring, F = -k x.'),
  (9, 'mechanical energy', 'The sum of kinetic and potential energy.'),
  (10, 'conservation of mechanical energy', 'Mechanical energy is constant when only conservative forces do work.'),
  (11, 'nonconservative work', 'Work by forces such as friction that can change mechanical energy.'),
  (12, 'energy diagram', 'A plot of U(x) used to read turning points, equilibrium, and allowed motion.'),
  (13, 'stable equilibrium', 'A potential minimum, where a small displacement produces a restoring force.'),
  (14, 'force from potential', 'For a conservative force in one dimension, F = -dU/dx.')
) AS c(pos, front, back)
WHERE d.slug = 'phys7a';

-- =====================================================================
-- 4. Systems and Momentum
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'momentum'
CROSS JOIN (VALUES
  (0, 'momentum', 'Mass times velocity, p = m v.'),
  (1, 'impulse', 'The integral of force over time, equal to the change in momentum.'),
  (2, 'conservation of momentum', 'Total momentum of an isolated system remains constant.'),
  (3, 'center of mass', 'The mass-weighted average position of a system.'),
  (4, 'center-of-mass motion', 'The center of mass accelerates as if the net external force acted on the total mass.'),
  (5, 'elastic collision', 'A collision that conserves both momentum and kinetic energy.'),
  (6, 'inelastic collision', 'A collision that conserves momentum but not kinetic energy.'),
  (7, 'perfectly inelastic collision', 'A collision in which the objects stick and move with a common velocity.'),
  (8, 'coefficient of restitution', 'The ratio of relative speed of separation to relative speed of approach.'),
  (9, 'ballistic pendulum', 'A device that uses an inelastic collision and subsequent energy conservation to find a projectile speed.'),
  (10, 'rocket equation', 'The relation that a rocket gains speed by expelling mass, Delta v = v_ex ln(m0 / m).'),
  (11, 'variable-mass system', 'A system whose mass changes, such as a rocket or conveyor, requiring care in applying F = dp/dt.'),
  (12, 'two-dimensional collision', 'A collision analyzed by conserving momentum separately along x and y.'),
  (13, 'reduced mass', 'mu = m1 m2 / (m1 + m2), useful in two-body problems.'),
  (14, 'isolated system', 'A system with no net external force, so internal forces cancel in pairs.')
) AS c(pos, front, back)
WHERE d.slug = 'phys7a';

-- =====================================================================
-- 5. Rotation of Rigid Bodies
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'rotation'
CROSS JOIN (VALUES
  (0, 'radian', 'The SI unit of angle, arc length divided by radius.'),
  (1, 'angular velocity', 'The rate of change of angular position, omega = d theta / dt.'),
  (2, 'angular acceleration', 'The rate of change of angular velocity, alpha = d omega / dt.'),
  (3, 'torque', 'The rotational analog of force, tau = r cross F.'),
  (4, 'moment of inertia', 'The rotational analog of mass, I = integral r_perp squared dm.'),
  (5, 'parallel-axis theorem', 'I = I_cm + M d squared for axes that are parallel.'),
  (6, 'perpendicular-axis theorem', 'For a planar lamina, I_z = I_x + I_y.'),
  (7, 'rotational kinetic energy', '(1/2) I omega squared about a fixed axis.'),
  (8, 'Newton second law for rotation', 'Net torque equals I alpha for a rigid body about a principal axis.'),
  (9, 'rolling without slipping', 'Motion with v_cm = R omega, combining translation and rotation.'),
  (10, 'static friction in rolling', 'The force that can provide torque for rolling without doing mechanical work if there is no slipping.'),
  (11, 'angular momentum of a particle', 'L = r cross p.'),
  (12, 'angular momentum of a rigid body', 'L = I omega about a principal axis.'),
  (13, 'conservation of angular momentum', 'Angular momentum is constant when net external torque is zero.'),
  (14, 'precession', 'The slow sweep of a spinning gyroscope axis caused by gravitational torque.')
) AS c(pos, front, back)
WHERE d.slug = 'phys7a';

-- =====================================================================
-- 6. Gravitation
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'gravity'
CROSS JOIN (VALUES
  (0, 'Newton law of gravitation', 'Two point masses attract with force G m1 m2 / r squared.'),
  (1, 'gravitational constant', 'G, about 6.67 x 10^-11 N m squared / kg squared.'),
  (2, 'gravitational field', 'Force per unit mass, g = F / m.'),
  (3, 'shell theorem', 'A uniform spherical shell attracts an outside mass as if all mass were at the center, and exerts no net force inside.'),
  (4, 'Kepler first law', 'Planets move on ellipses with the Sun at one focus.'),
  (5, 'Kepler second law', 'A line from the Sun to a planet sweeps equal areas in equal times.'),
  (6, 'Kepler third law', 'The square of the orbital period is proportional to the cube of the semi-major axis.'),
  (7, 'circular orbit speed', 'v = sqrt(G M / r) for a circular orbit around mass M.'),
  (8, 'escape speed', 'The minimum launch speed to reach infinity, sqrt(2 G M / R) from a spherical body.'),
  (9, 'binding energy of an orbit', 'The energy needed to free a satellite; for a circular orbit it is G M m / (2 r).'),
  (10, 'geosynchronous orbit', 'An orbit whose period matches Earth''s rotation.'),
  (11, 'gravitational potential', 'Potential energy per unit mass.'),
  (12, 'tidal force', 'A differential gravitational force across an extended body.'),
  (13, 'effective gravity', 'The apparent gravitational acceleration including effects of Earth''s rotation.'),
  (14, 'weightlessness', 'The sensation of free fall, when gravity is the only force and there is no supporting normal force.')
) AS c(pos, front, back)
WHERE d.slug = 'phys7a';

-- =====================================================================
-- 7. Oscillations
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'oscillations'
CROSS JOIN (VALUES
  (0, 'simple harmonic motion', 'Oscillation with restoring force proportional to displacement, producing sinusoidal motion.'),
  (1, 'amplitude', 'The maximum displacement from equilibrium.'),
  (2, 'period', 'The time for one complete oscillation.'),
  (3, 'angular frequency', 'omega = 2 pi / T, appearing in x = A cos(omega t + phi).'),
  (4, 'phase constant', 'The angle that sets the initial conditions of an oscillator.'),
  (5, 'mass-spring frequency', 'omega = sqrt(k / m) for an ideal spring.'),
  (6, 'simple pendulum', 'A mass on a light string; for small angles omega = sqrt(g / L).'),
  (7, 'physical pendulum', 'An extended object oscillating about a pivot, with period set by I, m g, and pivot distance.'),
  (8, 'torsional oscillator', 'A system restored by a torque proportional to angular displacement.'),
  (9, 'energy in SHM', 'Total energy (1/2) k A squared, trading between kinetic and potential forms.'),
  (10, 'damped oscillator', 'An oscillator losing energy to friction or drag, with amplitude decaying in time.'),
  (11, 'underdamping', 'Damped motion that still oscillates while the amplitude decays.'),
  (12, 'critical damping', 'The fastest return to equilibrium without oscillation.'),
  (13, 'overdamping', 'Slow non-oscillatory return when damping is stronger than critical.'),
  (14, 'resonance', 'A large amplitude response when a driving frequency matches a natural frequency.')
) AS c(pos, front, back)
WHERE d.slug = 'phys7a';

-- =====================================================================
-- 8. Mechanical Waves
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'waves'
CROSS JOIN (VALUES
  (0, 'mechanical wave', 'A disturbance that travels through a medium by particle oscillations.'),
  (1, 'transverse wave', 'A wave whose medium oscillates perpendicular to the direction of travel.'),
  (2, 'longitudinal wave', 'A wave whose medium oscillates parallel to the direction of travel.'),
  (3, 'wavelength', 'The spatial period of a periodic wave.'),
  (4, 'wave speed', 'v = f lambda for a periodic wave.'),
  (5, 'string wave speed', 'sqrt(T / mu), set by tension and linear mass density.'),
  (6, 'wave function', 'y(x, t), the displacement of the medium as a function of position and time.'),
  (7, 'wave equation', 'The partial differential equation relating second derivatives in space and time for a linear wave.'),
  (8, 'sinusoidal wave', 'A wave of the form A cos(k x - omega t + phi).'),
  (9, 'wave number', 'k = 2 pi / lambda.'),
  (10, 'power of a wave', 'The rate at which a wave transmits energy, proportional to amplitude squared for a string wave.'),
  (11, 'intensity', 'Power per unit area carried by a wave.'),
  (12, 'superposition', 'The net displacement is the sum of overlapping wave displacements.'),
  (13, 'interference', 'Superposition that produces enhanced or reduced amplitude depending on phase.'),
  (14, 'reflection at a boundary', 'A wave reflects inverted from a fixed end and without inversion from a free end.')
) AS c(pos, front, back)
WHERE d.slug = 'phys7a';

-- =====================================================================
-- 9. Sound, Standing Waves, and Doppler
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'sound-stand'
CROSS JOIN (VALUES
  (0, 'sound wave', 'A longitudinal pressure wave in a medium.'),
  (1, 'speed of sound', 'About 343 m/s in air at room temperature, depending on the medium and temperature.'),
  (2, 'standing wave', 'A pattern of nodes and antinodes formed by two identical waves traveling in opposite directions.'),
  (3, 'node', 'A point of zero amplitude on a standing wave.'),
  (4, 'antinode', 'A point of maximum amplitude on a standing wave.'),
  (5, 'fundamental frequency', 'The lowest standing-wave frequency of a string or pipe.'),
  (6, 'harmonic', 'An integer multiple of the fundamental frequency.'),
  (7, 'open pipe', 'A pipe open at both ends, supporting all harmonics of the fundamental.'),
  (8, 'closed pipe', 'A pipe closed at one end, supporting odd harmonics of the fundamental.'),
  (9, 'beat', 'A slow amplitude modulation heard when two close frequencies interfere.'),
  (10, 'beat frequency', 'The absolute difference of the two interfering frequencies.'),
  (11, 'Doppler effect', 'A frequency shift caused by relative motion of source and observer.'),
  (12, 'shock wave', 'A conical wave formed when a source moves faster than the wave speed in the medium.'),
  (13, 'Mach number', 'The ratio of source speed to the speed of sound.'),
  (14, 'sound intensity level', 'A logarithmic measure of intensity, expressed in decibels.')
) AS c(pos, front, back)
WHERE d.slug = 'phys7a';

-- =====================================================================
-- 10. Statics, Elasticity, and Fluids
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'fluids-eq'
CROSS JOIN (VALUES
  (0, 'static equilibrium', 'A state in which net force and net torque are both zero.'),
  (1, 'center of gravity', 'The point where the total weight can be taken to act.'),
  (2, 'stress', 'Force per unit area applied to a material.'),
  (3, 'strain', 'Fractional deformation produced by stress.'),
  (4, 'Young modulus', 'Tensile stress divided by tensile strain in the linear elastic range.'),
  (5, 'pressure', 'Force per unit area in a fluid; the SI unit is the pascal.'),
  (6, 'hydrostatic pressure', 'Pressure that increases with depth as p = p0 + rho g h in a static liquid.'),
  (7, 'Pascal principle', 'A pressure change in an enclosed fluid is transmitted throughout the fluid.'),
  (8, 'buoyant force', 'The upward force on an immersed object equal to the weight of displaced fluid.'),
  (9, 'Archimedes principle', 'The buoyant force equals the weight of the fluid displaced.'),
  (10, 'continuity equation', 'For incompressible flow, A v is constant along a streamline.'),
  (11, 'Bernoulli equation', 'Along a streamline, p + rho g h + (1/2) rho v squared is constant for ideal flow.'),
  (12, 'viscosity', 'A fluid''s resistance to shear flow.'),
  (13, 'laminar flow', 'Smooth layered flow at sufficiently low speed.'),
  (14, 'surface tension', 'The energy cost of a liquid surface, caused by molecular cohesion.')
) AS c(pos, front, back)
WHERE d.slug = 'phys7a';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'phys7a';
