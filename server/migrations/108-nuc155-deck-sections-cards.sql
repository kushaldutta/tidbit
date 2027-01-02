-- Migration 108: NUCENG 155 — Introduction to Numerical Simulations in Radiation Transport, full deck. Catalog: finite difference, finite elements, discrete ordinates, and Monte Carlo for neutron and photon transport.
-- Catalog class id uc-berkeley:nuc155:fa26, slug nuc155.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'uc-berkeley:nuc155:fa26',
  'uc-berkeley',
  'NUCENG 155',
  'Introduction to Numerical Simulations in Radiation Transport',
  'fa26',
  'Nuclear Engineering'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'uc-berkeley:nuc155:fa26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'uc-berkeley:nuc155:fa26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'nuc155',
  'NUCENG 155',
  'Numerical Simulations in Radiation Transport — diffusion, discrete ordinates, and Monte Carlo',
  'uc-berkeley:nuc155:fa26',
  'system',
  true,
  '☢️',
  0
)
ON CONFLICT (slug) DO UPDATE SET
  title       = EXCLUDED.title,
  description = EXCLUDED.description,
  class_id    = EXCLUDED.class_id,
  cover_emoji = EXCLUDED.cover_emoji;

DELETE FROM public.saved_tidbits
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'nuc155');

DELETE FROM public.tidbits
WHERE category_id = 'nuc155';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'nuc155');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'nuc155');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('transport-eq', 'The Transport Equation', 'Phase space, streaming, collision, and boundary conditions', 0),
  ('diffusion-num', 'Numerical Diffusion', 'Finite differences for the diffusion equation', 1),
  ('fem', 'Finite Elements', 'Weak form, basis functions, and assembly', 2),
  ('sn', 'Discrete Ordinates', 'Angular discretization, sweeps, and ray effects', 3),
  ('multigroup', 'Multigroup Energy Treatment', 'Group collapse, transfer matrices, and spectra', 4),
  ('mc-basics', 'Monte Carlo Basics', 'Random sampling, histories, and estimators', 5),
  ('variance', 'Variance and Statistics', 'Uncertainty, confidence, and convergence checks', 6),
  ('vr', 'Variance Reduction', 'Biasing, weights, and splitting', 7),
  ('geometry', 'Geometry, Cross Sections, and Tracking', 'Constructive solids, libraries, and particle tracking', 8),
  ('verify', 'Verification, Parallelism, and Criticality Monte Carlo', 'Benchmarks, k-eff tallies, and high-performance computing', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'nuc155'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. The Transport Equation
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'transport-eq'
CROSS JOIN (VALUES
  (0, 'radiation transport', 'The movement and interaction of particles such as neutrons or photons through matter.'),
  (1, 'Boltzmann transport equation', 'The integro-differential balance for angular flux, including streaming, collision, scattering, and sources.'),
  (2, 'angular flux', 'Particle flux per unit solid angle, psi(r, Omega, E, t).'),
  (3, 'scalar flux', 'The integral of angular flux over all directions.'),
  (4, 'phase space', 'The set of position, direction, energy, and time variables that describe a particle state.'),
  (5, 'streaming term', 'Omega dot grad psi, the change in angular flux due to particle motion.'),
  (6, 'total cross section', 'The probability per unit path of any interaction.'),
  (7, 'scattering kernel', 'The probability density for changing energy and direction in a scatter.'),
  (8, 'fixed source', 'An external source term, such as a beam or spontaneous emission.'),
  (9, 'fission source', 'Neutrons born from fission, proportional to fission rate and the fission spectrum.'),
  (10, 'k-eigenvalue problem', 'A criticality problem that scales the fission source so a steady solution exists.'),
  (11, 'vacuum boundary', 'No incoming angular flux from outside the domain.'),
  (12, 'reflective boundary', 'Incoming angular flux equals outgoing flux in the reflected direction.'),
  (13, 'periodic boundary', 'Outgoing flux on one face becomes incoming flux on the opposite face.'),
  (14, 'adjoint flux', 'The solution of the adjoint transport equation, measuring importance to a detector response.')
) AS c(pos, front, back)
WHERE d.slug = 'nuc155';

-- =====================================================================
-- 2. Numerical Diffusion
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'diffusion-num'
CROSS JOIN (VALUES
  (0, 'neutron diffusion equation', 'A second-order PDE for scalar flux used when diffusion theory is valid.'),
  (1, 'finite difference method', 'Approximating derivatives by differences on a mesh.'),
  (2, 'mesh', 'A set of discrete points or cells covering the computational domain.'),
  (3, 'central difference', 'A derivative approximation using neighboring points on both sides, second-order accurate.'),
  (4, 'truncation error', 'The error from replacing a derivative by a finite difference.'),
  (5, 'consistency', 'The property that truncation error goes to zero as the mesh is refined.'),
  (6, 'stability', 'The property that numerical errors do not grow without bound.'),
  (7, 'convergence', 'Approach of the numerical solution to the true solution as the mesh is refined.'),
  (8, 'tridiagonal system', 'A linear system from one-dimensional diffusion differencing, solvable by the Thomas algorithm.'),
  (9, 'five-point stencil', 'The 2D finite-difference pattern that couples a cell to its four neighbors.'),
  (10, 'Dirichlet condition', 'A boundary condition that specifies the unknown itself.'),
  (11, 'Neumann condition', 'A boundary condition that specifies a derivative or current.'),
  (12, 'Robin condition', 'A mixed boundary condition combining flux and current, used for extrapolated vacuum boundaries.'),
  (13, 'source iteration', 'Repeatedly solving a fixed-source problem while updating the fission source.'),
  (14, 'power iteration', 'An eigenvalue method that repeatedly applies the fission operator and normalizes.')
) AS c(pos, front, back)
WHERE d.slug = 'nuc155';

-- =====================================================================
-- 3. Finite Elements
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'fem'
CROSS JOIN (VALUES
  (0, 'finite element method', 'A numerical method that expands the solution in local basis functions on a mesh of elements.'),
  (1, 'weak form', 'An integral statement of a PDE obtained by multiplying by a test function and integrating by parts.'),
  (2, 'basis function', 'A local shape function used to represent the solution inside an element.'),
  (3, 'linear element', 'An element whose basis functions vary linearly between nodes.'),
  (4, 'Galerkin method', 'A weighted-residual method that uses the same functions for trial and test spaces.'),
  (5, 'stiffness matrix', 'The matrix of integrals of basis-function derivatives, analogous to a diffusion operator.'),
  (6, 'mass matrix', 'The matrix of integrals of products of basis functions.'),
  (7, 'assembly', 'Combining element matrices into a global system.'),
  (8, 'isoparametric element', 'An element that uses the same interpolation for geometry and the unknown.'),
  (9, 'quadrature', 'Numerical integration used to evaluate element integrals.'),
  (10, 'h-refinement', 'Improving accuracy by reducing element size.'),
  (11, 'p-refinement', 'Improving accuracy by raising the polynomial order of the basis.'),
  (12, 'sparse matrix', 'A matrix with mostly zero entries, typical of finite-element and finite-difference systems.'),
  (13, 'boundary integral term', 'The surface term that appears after integrating the weak form by parts.'),
  (14, 'finite-element diffusion', 'Application of finite elements to the neutron diffusion equation on unstructured meshes.')
) AS c(pos, front, back)
WHERE d.slug = 'nuc155';

-- =====================================================================
-- 4. Discrete Ordinates
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'sn'
CROSS JOIN (VALUES
  (0, 'discrete ordinates method', 'An SN method that solves transport along a finite set of directions.'),
  (1, 'quadrature set', 'The discrete directions and weights used to integrate over angle.'),
  (2, 'level-symmetric quadrature', 'A common SN angular quadrature with directions arranged in levels.'),
  (3, 'angular weight', 'The quadrature weight assigned to a discrete direction.'),
  (4, 'diamond difference', 'A spatial scheme that relates cell-edge and cell-average angular fluxes.'),
  (5, 'step characteristic', 'A spatial scheme that integrates the transport equation along a characteristic in a cell.'),
  (6, 'transport sweep', 'Solving the SN equations cell by cell in the direction of particle travel.'),
  (7, 'scattering source iteration', 'Iterating on the scattering source until the angular flux converges.'),
  (8, 'ray effect', 'An SN artifact in which flux is concentrated along discrete directions in weakly scattering media.'),
  (9, 'negative flux fixup', 'A correction that replaces unphysical negative angular fluxes from a spatial scheme.'),
  (10, 'anisotropic scattering', 'Scattering whose outgoing direction depends on the incoming direction, often expanded in Legendre polynomials.'),
  (11, 'Legendre expansion', 'A series representation of the scattering kernel in the cosine of the scattering angle.'),
  (12, 'within-group scattering', 'Scattering that stays in the same energy group.'),
  (13, 'convergence criterion', 'A tolerance on flux or source change used to stop an iteration.'),
  (14, 'acceleration', 'A method such as diffusion synthetic acceleration that speeds SN source iteration.')
) AS c(pos, front, back)
WHERE d.slug = 'nuc155';

-- =====================================================================
-- 5. Multigroup Energy Treatment
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'multigroup'
CROSS JOIN (VALUES
  (0, 'multigroup method', 'Dividing energy into groups and solving for group fluxes.'),
  (1, 'energy group', 'An interval of energy treated as one discrete bin.'),
  (2, 'group flux', 'The scalar or angular flux integrated over an energy group.'),
  (3, 'group cross section', 'A flux-weighted average cross section over a group.'),
  (4, 'group collapse', 'Reducing a fine-group set to fewer groups using a weighting spectrum.'),
  (5, 'scattering transfer matrix', 'The set of cross sections for scattering from one group to another.'),
  (6, 'downscatter', 'Scattering from a higher-energy group to a lower-energy group.'),
  (7, 'upscatter', 'Scattering from a lower-energy group to a higher-energy group, important in the thermal range.'),
  (8, 'fission spectrum', 'The energy distribution of neutrons born in fission, chi(E).'),
  (9, 'thermal group', 'The lowest energy group, containing neutrons near thermal equilibrium.'),
  (10, 'fast group', 'A high-energy group above the resonance or thermal range.'),
  (11, 'resonance self-shielding calculation', 'A calculation that produces effective resonance-group cross sections for a lattice.'),
  (12, 'Bondarenko method', 'A self-shielding method using background cross sections and f-factors.'),
  (13, 'weighting spectrum', 'The flux spectrum used to average continuous-energy data into group constants.'),
  (14, 'group-to-group iteration', 'Solving multigroup equations by sweeping energy groups and updating scattering sources.')
) AS c(pos, front, back)
WHERE d.slug = 'nuc155';

-- =====================================================================
-- 6. Monte Carlo Basics
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'mc-basics'
CROSS JOIN (VALUES
  (0, 'Monte Carlo method', 'A simulation that estimates transport quantities by sampling many random particle histories.'),
  (1, 'history', 'The simulated life of one particle from birth to absorption, escape, or cutoff.'),
  (2, 'pseudorandom number', 'A deterministic sequence that mimics randomness, started from a seed.'),
  (3, 'inverse transform sampling', 'Sampling a random variable by inverting its cumulative distribution.'),
  (4, 'free-flight sampling', 'Sampling distance to collision from x = -ln(xi) / Sigma_t.'),
  (5, 'reaction sampling', 'Choosing scatter, capture, or fission in proportion to partial cross sections.'),
  (6, 'isotropic direction sampling', 'Choosing a random direction uniformly on the unit sphere.'),
  (7, 'particle weight', 'A statistical weight carried by a simulated particle.'),
  (8, 'analog Monte Carlo', 'A simulation that follows physical probabilities without biasing.'),
  (9, 'collision estimator', 'A flux estimator that scores 1 / Sigma_t at collisions, or a related collision tally.'),
  (10, 'track-length estimator', 'A flux estimator that accumulates path length in a volume.'),
  (11, 'absorption estimator', 'An estimator that scores contributions when particles are absorbed.'),
  (12, 'tally', 'A Monte Carlo accumulator for a requested quantity such as flux or reaction rate.'),
  (13, 'batch', 'A group of histories used to estimate variance from independent means.'),
  (14, 'figure of merit', 'A Monte Carlo efficiency measure, typically 1 / (variance times computer time).')
) AS c(pos, front, back)
WHERE d.slug = 'nuc155';

-- =====================================================================
-- 7. Variance and Statistics
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'variance'
CROSS JOIN (VALUES
  (0, 'sample mean', 'The average of Monte Carlo scores or batch results.'),
  (1, 'sample variance', 'A measure of spread of Monte Carlo scores, used to estimate statistical uncertainty.'),
  (2, 'standard error', 'The estimated standard deviation of the sample mean, decreasing as 1 / sqrt(N).'),
  (3, 'confidence interval', 'A range that covers the true mean with a stated long-run frequency if the estimate is unbiased and normal.'),
  (4, 'central limit theorem', 'The sample mean of many independent histories is approximately normal for large N.'),
  (5, 'relative error', 'Standard error divided by the mean, a common Monte Carlo reporting metric.'),
  (6, 'undersampling', 'Too few particles reaching a region, which can make a tally look precise while missing the true contribution.'),
  (7, 'history score distribution', 'The distribution of per-history contributions to a tally.'),
  (8, 'variance of the variance', 'A diagnostic of whether the estimated uncertainty itself is reliable.'),
  (9, 'normality check', 'A test of whether tally means are consistent with the central-limit assumption.'),
  (10, 'statistical test suite', 'A set of checks, such as those in production Monte Carlo codes, that flag unreliable tallies.'),
  (11, 'correlation between batches', 'Dependence that can bias variance estimates if batches are not independent.'),
  (12, 'bias', 'A systematic difference between the expected Monte Carlo result and the true value.'),
  (13, 'precision vs accuracy', 'Precision is statistical scatter; accuracy is closeness to the true physical result.'),
  (14, 'run-time tradeoff', 'Reducing variance by running more histories, at linear cost in computer time.')
) AS c(pos, front, back)
WHERE d.slug = 'nuc155';

-- =====================================================================
-- 8. Variance Reduction
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'vr'
CROSS JOIN (VALUES
  (0, 'variance reduction', 'Techniques that lower statistical uncertainty for a given computer time by biasing sampling.'),
  (1, 'importance sampling', 'Biasing sampling toward events that contribute most to the tally.'),
  (2, 'splitting', 'Replacing one particle with several lower-weight particles in an important region.'),
  (3, 'Russian roulette', 'Probabilistically killing low-weight particles while increasing the weight of survivors.'),
  (4, 'weight window', 'A spatially dependent weight range that triggers splitting or roulette.'),
  (5, 'implicit capture', 'Reducing weight at collision instead of killing the particle, then continuing the history.'),
  (6, 'survival biasing', 'Forcing a particle to survive absorption while adjusting its weight.'),
  (7, 'exponential transform', 'A path-length bias that stretches flights toward a detector.'),
  (8, 'source biasing', 'Sampling source particles preferentially in important positions, directions, or energies.'),
  (9, 'forced collision', 'Forcing a collision inside a thin region so that rare interactions are sampled.'),
  (10, 'DXTRAN sphere', 'A Monte Carlo device that deterministically transports particles toward a small detector region.'),
  (11, 'adjoint importance', 'Using adjoint flux as a map of where particles contribute most to a response.'),
  (12, 'weight cutoff', 'A threshold below which roulette or termination is applied.'),
  (13, 'unbiased estimator', 'An estimator whose expected value equals the true quantity, even after biasing if weights are corrected.'),
  (14, 'overbiasing', 'Excessive biasing that increases variance or produces unreliable tallies.')
) AS c(pos, front, back)
WHERE d.slug = 'nuc155';

-- =====================================================================
-- 9. Geometry, Cross Sections, and Tracking
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'geometry'
CROSS JOIN (VALUES
  (0, 'constructive solid geometry', 'Building complex regions from unions, intersections, and complements of simple surfaces.'),
  (1, 'surface', 'A mathematical boundary such as a plane, cylinder, or sphere used to define cells.'),
  (2, 'cell', 'A geometry region with a material and a set of bounding surfaces.'),
  (3, 'universe', 'A reusable geometry block that can be nested or latticed.'),
  (4, 'lattice', 'A repeated arrangement of universes, such as fuel pins in a core.'),
  (5, 'ray tracing', 'Finding the next surface intersection along a particle direction.'),
  (6, 'distance to boundary', 'The path length from the current point to the next surface along the flight direction.'),
  (7, 'material assignment', 'Associating a cell with number densities and a cross-section set.'),
  (8, 'continuous-energy data', 'Cross sections tabulated or represented as functions of energy, often from evaluated libraries.'),
  (9, 'ACE format', 'A processed nuclear data format used by several Monte Carlo codes.'),
  (10, 'Doppler broadening of data', 'Adjusting cross sections for target thermal motion at a specified temperature.'),
  (11, 'thermal scattering law', 'S(alpha, beta) data that describe scattering from bound atoms in a moderator.'),
  (12, 'photon transport', 'Tracking photons with photoelectric absorption, Compton scattering, and pair production.'),
  (13, 'coupled neutron-photon transport', 'A simulation that creates photons from neutron reactions and tracks both particles.'),
  (14, 'geometry plot', 'A visual check that cells, materials, and lattices are defined as intended.')
) AS c(pos, front, back)
WHERE d.slug = 'nuc155';

-- =====================================================================
-- 10. Verification, Parallelism, and Criticality Monte Carlo
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'verify'
CROSS JOIN (VALUES
  (0, 'verification', 'Checking that a code solves its equations correctly, often against analytic benchmarks.'),
  (1, 'validation', 'Checking that a model matches experimental measurements.'),
  (2, 'analytic benchmark', 'A problem with a known exact solution, such as a one-speed infinite medium or a simple slab.'),
  (3, 'method of manufactured solutions', 'Inventing a solution, deriving the source that produces it, and testing the code against that source.'),
  (4, 'mesh refinement study', 'Repeating a deterministic calculation on finer meshes to check convergence.'),
  (5, 'criticality Monte Carlo', 'A generation-based simulation that estimates k_eff from fission-source ratios.'),
  (6, 'inactive cycles', 'Initial criticality cycles discarded so the fission source can converge before tallies begin.'),
  (7, 'Shannon entropy', 'A diagnostic of fission-source convergence in criticality Monte Carlo.'),
  (8, 'k_eff estimator', 'A collision, absorption, or track-length estimator of the effective multiplication factor.'),
  (9, 'source convergence', 'The settling of the spatial fission source distribution over successive generations.'),
  (10, 'parallel Monte Carlo', 'Distributing histories or generations across processors.'),
  (11, 'domain decomposition', 'Splitting the spatial domain across processors in a deterministic transport code.'),
  (12, 'load imbalance', 'Uneven work among processors, which reduces parallel efficiency.'),
  (13, 'reproducibility', 'Obtaining the same result from the same inputs, seed, and code version.'),
  (14, 'optimization of discrete equations', 'Using sparse solvers, vectorization, or parallel algorithms to solve the large linear systems from transport discretizations.')
) AS c(pos, front, back)
WHERE d.slug = 'nuc155';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'nuc155';
