-- Migration 118: AP Physics C Mechanics full deck. Calculus kinematics, Newton laws, energy, momentum, rotation, oscillations, and gravity.
-- Catalog class id hs-ap:ap_phys_cm:ap26, slug ap-phys-c-m.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'hs-ap:ap_phys_cm:ap26',
  'high-school-ap',
  'AP Physics C: M',
  'AP Physics C: Mechanics',
  'ap26',
  'Physics'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'hs-ap:ap_phys_cm:ap26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'hs-ap:ap_phys_cm:ap26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'ap-phys-c-m',
  'AP Physics C: Mechanics',
  'Calculus-based kinematics, forces, energy, and rotation',
  'hs-ap:ap_phys_cm:ap26',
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
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'ap-phys-c-m');

DELETE FROM public.tidbits
WHERE category_id = 'ap-phys-c-m';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-phys-c-m');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-phys-c-m');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('ckin', 'Calculus Kinematics', 'Derivatives and integrals of motion', 0),
  ('cnewt', 'Newton Laws with Calculus', 'Variable forces, drag, and differential equations', 1),
  ('cwork', 'Work, Energy, and Power', 'Line integrals, potentials, and conservation', 2),
  ('csys', 'Systems of Particles and Momentum', 'Center of mass, impulse, and collisions', 3),
  ('crot', 'Rotation of Rigid Bodies', 'Inertia, torque, and rolling', 4),
  ('cang', 'Angular Momentum and Statics', 'Conservation, collisions with rotation, and equilibrium', 5),
  ('cosh', 'Oscillations', 'SHM differential equations and energy', 6),
  ('cgrav', 'Gravitation', 'Newton gravity, orbits, and potential', 7),
  ('cmech-apps', 'Applications and Multi-Concept Mechanics', 'Combining rotation, energy, and momentum', 8),
  ('cmech-skills', 'Experimental and Graphical Analysis', 'Labs, linearization, and uncertainty', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'ap-phys-c-m'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Calculus Kinematics
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'ckin'
CROSS JOIN (VALUES
  (0, 'position function', 'x(t), the location of a particle as a function of time.'),
  (1, 'velocity as derivative', 'v = dx/dt.'),
  (2, 'acceleration as derivative', 'a = dv/dt = d^2 x / dt^2.'),
  (3, 'displacement as integral', 'Displacement is the integral of v dt.'),
  (4, 'velocity from acceleration', 'Change in velocity is the integral of a dt.'),
  (5, 'nonuniform acceleration', 'When a depends on time or position, constant-a formulas do not apply.'),
  (6, 'a(v) problems', 'Using a = dv/dt or a = v dv/dx to relate acceleration and velocity.'),
  (7, 'vector kinematics', 'Differentiating or integrating components of r, v, and a.'),
  (8, 'projectile with calculus', 'Horizontal and vertical motions treated with derivatives and integrals.'),
  (9, 'relative motion vectors', 'v_A = v_B + v_A relative to B.'),
  (10, 'jerk', 'The derivative of acceleration with respect to time.'),
  (11, 'phase-plane idea', 'Representing motion with v versus x when a depends on x.'),
  (12, 'turning point', 'A point where velocity is zero and the particle reverses direction.'),
  (13, 'average vs instantaneous', 'Averages use finite intervals; instantaneous values use derivatives.'),
  (14, 'unit vectors', 'i, j, and k used to write vector components.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys-c-m';

-- =====================================================================
-- 2. Newton Laws with Calculus
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'cnewt'
CROSS JOIN (VALUES
  (0, 'net force', 'The vector sum of all forces on an object.'),
  (1, 'F = dp/dt', 'Newton second law in momentum form.'),
  (2, 'variable force', 'A force that depends on time, position, or velocity.'),
  (3, 'drag force linear', 'A resistive force proportional to speed, often -b v.'),
  (4, 'drag force quadratic', 'A resistive force proportional to v^2.'),
  (5, 'terminal speed with drag', 'Speed at which drag balances the driving force.'),
  (6, 'separable differential equation', 'An equation that can be rearranged so each variable is on one side.'),
  (7, 'Atwood machine', 'Two masses connected by a string over a pulley.'),
  (8, 'incline dynamics', 'Resolving weight into components parallel and perpendicular to a ramp.'),
  (9, 'static friction inequality', 'fs <= mu_s N.'),
  (10, 'banked curve', 'A tilted road that can provide centripetal force with less reliance on friction.'),
  (11, 'noninertial frame', 'An accelerating frame in which fictitious forces appear.'),
  (12, 'fictitious force', 'An apparent force observed in a noninertial frame.'),
  (13, 'pulley with mass', 'A pulley with rotational inertia that makes tensions unequal.'),
  (14, 'constraint', 'A relation among coordinates, such as equal string lengths in a connected system.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys-c-m';

-- =====================================================================
-- 3. Work, Energy, and Power
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'cwork'
CROSS JOIN (VALUES
  (0, 'work as integral', 'W = integral of F dot dr.'),
  (1, 'kinetic energy calculus', 'K = (1/2) m v^2, with dK/dt = F net dot v.'),
  (2, 'potential energy', 'Energy associated with a conservative force, F = -dU/dx in one dimension.'),
  (3, 'conservative force test', 'Work around any closed path is zero.'),
  (4, 'mechanical energy', 'K + U.'),
  (5, 'energy conservation with U(x)', 'Using U(x) graphs to find turning points and speeds.'),
  (6, 'stable equilibrium', 'A minimum of U(x), where small displacements produce restoring forces.'),
  (7, 'unstable equilibrium', 'A maximum of U(x).'),
  (8, 'power as F dot v', 'Instantaneous power delivered by a force.'),
  (9, 'spring energy', 'U = (1/2) k x^2.'),
  (10, 'gravitational U near Earth', 'U = m g y.'),
  (11, 'work by friction', 'Friction can convert mechanical energy into thermal energy.'),
  (12, 'path independence', 'Work by a conservative force depends only on endpoints.'),
  (13, 'potential well', 'A region of low potential energy that can trap a particle.'),
  (14, 'escape using energy', 'Comparing total energy with the potential at infinity.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys-c-m';

-- =====================================================================
-- 4. Systems of Particles and Momentum
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'csys'
CROSS JOIN (VALUES
  (0, 'center of mass integral', 'r_cm = (1/M) integral r dm for a continuous object.'),
  (1, 'center of mass motion', 'The center of mass accelerates as if all mass were there and net external force acted there.'),
  (2, 'momentum of a system', 'P = M v_cm.'),
  (3, 'impulse integral', 'J = integral F dt.'),
  (4, 'variable-mass system', 'A system such as a rocket whose mass changes as it ejects material.'),
  (5, 'rocket equation idea', 'Thrust arises from ejecting mass at high relative speed.'),
  (6, 'elastic collision in 1D', 'Momentum and kinetic energy conservation determine final velocities.'),
  (7, 'coefficient of restitution', 'Relative speed of separation divided by relative speed of approach.'),
  (8, 'ballistic pendulum', 'An inelastic collision followed by a swing analyzed with energy.'),
  (9, '2D collision', 'Conservation of momentum components plus an energy or angle condition.'),
  (10, 'explosion momentum', 'Fragments'' momenta sum to the original momentum.'),
  (11, 'reduced mass idea', 'A two-body problem can be recast using reduced mass.'),
  (12, 'internal kinetic energy', 'Kinetic energy relative to the center of mass.'),
  (13, 'external impulse', 'Only external impulse changes total momentum.'),
  (14, 'reference frame and energy', 'Kinetic energy depends on frame; momentum conservation still holds in inertial frames.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys-c-m';

-- =====================================================================
-- 5. Rotation of Rigid Bodies
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'crot'
CROSS JOIN (VALUES
  (0, 'angular quantities', 'theta, omega, and alpha as rotational analogs of x, v, and a.'),
  (1, 'tangential acceleration', 'a_t = r alpha.'),
  (2, 'radial acceleration', 'a_r = r omega^2 = v^2 / r.'),
  (3, 'moment of inertia integral', 'I = integral r_perp^2 dm.'),
  (4, 'parallel-axis theorem', 'I = I_cm + M d^2.'),
  (5, 'perpendicular-axis theorem', 'For a planar object, I_z = I_x + I_y.'),
  (6, 'torque as r cross F', 'The vector definition of torque.'),
  (7, 'angular momentum of a particle', 'L = r cross p.'),
  (8, 'rigid-body L', 'L = I omega about a fixed axis or principal axis.'),
  (9, 'rotational work', 'W = integral tau d theta.'),
  (10, 'rolling kinetic energy', '(1/2) M v_cm^2 + (1/2) I_cm omega^2.'),
  (11, 'static friction in rolling', 'Friction can provide torque without dissipating energy if there is no slipping.'),
  (12, 'physical pendulum', 'A rigid body oscillating about a pivot, with period depending on I and the distance to the center of mass.'),
  (13, 'precession', 'Slow rotation of the angular-momentum axis when a torque is applied, as in a gyroscope.'),
  (14, 'angular impulse', 'Integral of torque dt, equal to change in angular momentum.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys-c-m';

-- =====================================================================
-- 6. Angular Momentum and Statics
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'cang'
CROSS JOIN (VALUES
  (0, 'conservation of L', 'If net external torque is zero, total angular momentum is constant.'),
  (1, 'ice-skater spin', 'Pulling arms in decreases I and increases omega if L is conserved.'),
  (2, 'inelastic rotational collision', 'Objects may stick or pivot together while conserving angular momentum.'),
  (3, 'linear plus angular collision', 'Some collisions require both linear and angular momentum analysis.'),
  (4, 'static equilibrium conditions', 'Sum of forces = 0 and sum of torques = 0.'),
  (5, 'choosing a pivot', 'Selecting a point that eliminates unknown forces from the torque equation.'),
  (6, 'ladder problem', 'A ladder against a wall analyzed with friction and torque balance.'),
  (7, 'center of mass stability', 'An object tips when the vertical line from the center of mass falls outside the base.'),
  (8, 'couple', 'Two equal opposite forces that produce torque without net force.'),
  (9, 'right-hand rule for L', 'Curling fingers in the rotation sense gives the direction of L.'),
  (10, 'gyroscopic stability', 'A spinning wheel resists changes in the direction of its angular momentum.'),
  (11, 'torque-free precession', 'Motion of a rigid body when no external torque acts.'),
  (12, 'principal axes', 'Axes for which the inertia tensor is diagonal.'),
  (13, 'angular momentum about a moving point', 'L can be computed about the center of mass plus the orbital contribution.'),
  (14, 'rolling race', 'Objects with smaller I / (M R^2) reach the bottom of an incline sooner.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys-c-m';

-- =====================================================================
-- 7. Oscillations
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'cosh'
CROSS JOIN (VALUES
  (0, 'SHM equation', 'd^2 x / dt^2 = - omega^2 x.'),
  (1, 'SHM solution', 'x = A cos(omega t + phi).'),
  (2, 'angular frequency', 'omega = 2 pi f.'),
  (3, 'phase constant', 'phi, set by initial position and velocity.'),
  (4, 'mass-spring omega', 'omega = sqrt(k/m).'),
  (5, 'simple pendulum small-angle', 'omega = sqrt(g/L).'),
  (6, 'energy in SHM', 'Total energy is (1/2) k A^2 for a spring.'),
  (7, 'velocity in SHM', 'v_max = omega A.'),
  (8, 'acceleration in SHM', 'a = - omega^2 x.'),
  (9, 'damped oscillation', 'Oscillation whose amplitude decreases due to a resistive force.'),
  (10, 'underdamping', 'Damping weak enough that oscillation still occurs.'),
  (11, 'critical damping', 'The minimum damping that prevents oscillation.'),
  (12, 'overdamping', 'Damping so strong that the system returns slowly without oscillating.'),
  (13, 'driven oscillation', 'Oscillation maintained by a periodic external force.'),
  (14, 'resonance', 'Large amplitude response when driving frequency matches natural frequency.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys-c-m';

-- =====================================================================
-- 8. Gravitation
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'cgrav'
CROSS JOIN (VALUES
  (0, 'universal gravitation', 'F = G m1 m2 / r^2, attractive.'),
  (1, 'gravitational field of a point mass', 'g = - (GM / r^2) r-hat.'),
  (2, 'gravitational potential energy', 'U = - G m1 m2 / r, with U = 0 at infinity.'),
  (3, 'gravitational potential', 'V = - GM / r.'),
  (4, 'shell theorem', 'A uniform spherical shell attracts an outside mass as if all mass were at the center.'),
  (5, 'field inside a uniform sphere', 'g grows linearly with r inside a uniform sphere.'),
  (6, 'circular orbit speed', 'v = sqrt(GM / r).'),
  (7, 'orbital period', 'T^2 = 4 pi^2 r^3 / (GM).'),
  (8, 'elliptical orbit', 'A bound orbit with the central mass at one focus.'),
  (9, 'Kepler laws', 'Equal areas, ellipses, and T^2 proportional to a^3.'),
  (10, 'escape speed from energy', 'sqrt(2GM / r).'),
  (11, 'binding energy of an orbit', 'The energy needed to move a satellite from orbit to infinity.'),
  (12, 'effective potential', 'A radial potential that includes angular-momentum terms.'),
  (13, 'geostationary orbit', 'A circular equatorial orbit with a 24-hour period.'),
  (14, 'tidal force', 'A differential gravitational force across an extended body.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys-c-m';

-- =====================================================================
-- 9. Applications and Multi-Concept Mechanics
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'cmech-apps'
CROSS JOIN (VALUES
  (0, 'yo-yo or spool', 'An object that translates and rotates while a string unwinds.'),
  (1, 'pulley energy method', 'Using energy conservation when friction and dissipation are negligible.'),
  (2, 'loop-the-loop', 'A vertical circle requiring centripetal force from gravity and the track.'),
  (3, 'banked curve with friction', 'Combining normal force, friction, and centripetal requirements.'),
  (4, 'collision with a pivoted rod', 'Using angular momentum about the pivot if the pivot impulse has no torque.'),
  (5, 'variable gravity problem', 'Using U = -GMm/r rather than mgh far from Earth.'),
  (6, 'nonuniform density', 'Finding center of mass or I by integration.'),
  (7, 'chain or rope falling', 'A variable-mass or changing-length problem.'),
  (8, 'spring launched projectile', 'Energy to find launch speed, then projectile kinematics.'),
  (9, 'two-block spring oscillator', 'Reduced-mass oscillation of two masses connected by a spring.'),
  (10, 'physical pendulum lab', 'Measuring g from period and geometry.'),
  (11, 'Atwood with rotational inertia', 'Including pulley I in the acceleration calculation.'),
  (12, 'rolling up an incline', 'Energy conservation with translational and rotational kinetic energy.'),
  (13, 'torque and energy together', 'Using dynamics for acceleration and energy for speeds when both apply.'),
  (14, 'dimensional analysis', 'Checking that a derived expression has the expected units.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys-c-m';

-- =====================================================================
-- 10. Experimental and Graphical Analysis
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'cmech-skills'
CROSS JOIN (VALUES
  (0, 'linearize T^2 vs L', 'For a pendulum, T^2 versus L is linear with slope 4 pi^2 / g.'),
  (1, 'linearize T^2 vs m', 'For a spring, T^2 versus m is linear with slope 4 pi^2 / k.'),
  (2, 'log-log plot', 'A plot used when a power-law relation is expected.'),
  (3, 'semi-log plot', 'A plot used when an exponential relation is expected.'),
  (4, 'instantaneous velocity from data', 'Estimating dx/dt from a tangent or finite difference.'),
  (5, 'area under a-t graph', 'Equals change in velocity.'),
  (6, 'photogate', 'A sensor that times an object passing a beam.'),
  (7, 'motion detector', 'A sensor that records position versus time using sound or similar ranging.'),
  (8, 'percent uncertainty', 'Uncertainty divided by measured value, times 100.'),
  (9, 'propagation for a product', 'Relative uncertainties add approximately for multiplication.'),
  (10, 'best-fit slope uncertainty', 'A range of slopes consistent with the scatter of data.'),
  (11, 'systematic vs random in mechanics labs', 'A mis-zeroed sensor is systematic; timing scatter is random.'),
  (12, 'free-body plus torque diagram', 'Showing forces and lever arms for a rigid body.'),
  (13, 'limiting-case check', 'Testing a formula when a parameter goes to 0 or infinity.'),
  (14, 'model vs reality', 'Identifying neglected effects such as air drag or string mass.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-phys-c-m';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'ap-phys-c-m';
