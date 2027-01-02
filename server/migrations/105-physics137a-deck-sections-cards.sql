-- Migration 105: PHYSICS 137A — Quantum Mechanics, full deck. Catalog: postulates, Hilbert space, Schrodinger equation, spin, wells, oscillator, hydrogen, and entanglement.
-- Catalog class id uc-berkeley:physics137a:fa26, slug physics137a.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'uc-berkeley:physics137a:fa26',
  'uc-berkeley',
  'PHYSICS 137A',
  'Quantum Mechanics',
  'fa26',
  'Physics'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'uc-berkeley:physics137a:fa26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'uc-berkeley:physics137a:fa26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'physics137a',
  'PHYSICS 137A',
  'Quantum Mechanics — wave functions, operators, spin, and the hydrogen atom',
  'uc-berkeley:physics137a:fa26',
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
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'physics137a');

DELETE FROM public.tidbits
WHERE category_id = 'physics137a';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'physics137a');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'physics137a');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('wavefn', 'Wave Functions and Probability', 'Born rule, normalization, and expectation values', 0),
  ('schrodinger', 'The Schrodinger Equation', 'Time evolution, separation of variables, and energy eigenstates', 1),
  ('wells', 'Wells, Barriers, and Tunneling', 'Infinite and finite wells, steps, and barrier penetration', 2),
  ('oscillator', 'The Harmonic Oscillator', 'Ladder operators, Hermite polynomials, and coherent states', 3),
  ('formalism', 'Hilbert Space and Dirac Notation', 'Kets, bras, operators, and representations', 4),
  ('measure', 'Measurement and Uncertainty', 'Postulates, compatible observables, and uncertainty relations', 5),
  ('angular', 'Angular Momentum and Spin', 'Orbital angular momentum, spin-1/2, and addition', 6),
  ('hydrogen', 'Central Potentials and Hydrogen', 'Radial equation, hydrogen spectrum, and degeneracy', 7),
  ('3d', 'Three-Dimensional Systems', 'Cartesian wells, free motion, and angular separation', 8),
  ('entangle', 'Bipartite Systems and Interpretation', 'Tensor products, density matrices, and entanglement', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'physics137a'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Wave Functions and Probability
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'wavefn'
CROSS JOIN (VALUES
  (0, 'wave function', 'A complex amplitude Psi(x, t) whose squared modulus is a probability density.'),
  (1, 'Born rule', 'The probability of finding a particle in dx is |Psi| squared dx.'),
  (2, 'normalization', 'The requirement that the integral of |Psi| squared over all space equals 1.'),
  (3, 'square-integrable function', 'A function whose modulus squared has a finite integral, the usual condition for a physical wave function.'),
  (4, 'probability current', 'The flux of probability, used with the continuity equation for |Psi| squared.'),
  (5, 'expectation value', 'The average of an observable, integral Psi* Q-hat Psi dx in position space.'),
  (6, 'standard deviation', 'The square root of <Q squared> - <Q> squared, a measure of quantum uncertainty.'),
  (7, 'stationary state', 'A state whose probability density is time independent, typically an energy eigenstate.'),
  (8, 'phase factor', 'A global complex phase that does not change probabilities.'),
  (9, 'superposition', 'A linear combination of allowed wave functions, itself an allowed state.'),
  (10, 'interference of amplitudes', 'Addition of complex amplitudes, which can cancel or reinforce probabilities.'),
  (11, 'momentum-space wave function', 'The Fourier transform of the position-space wave function.'),
  (12, 'free particle', 'A particle with V = 0, whose energy eigenstates are plane waves that are not normalizable in the usual sense.'),
  (13, 'wave packet', 'A localized superposition of plane waves with a spread of momenta.'),
  (14, 'group velocity', 'The velocity of the envelope of a wave packet, equal to the classical particle velocity for a free packet.')
) AS c(pos, front, back)
WHERE d.slug = 'physics137a';

-- =====================================================================
-- 2. The Schrodinger Equation
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'schrodinger'
CROSS JOIN (VALUES
  (0, 'time-dependent Schrodinger equation', 'i h-bar d Psi / dt = H-hat Psi, the dynamical law of nonrelativistic quantum mechanics.'),
  (1, 'Hamiltonian', 'The operator for total energy, typically kinetic plus potential.'),
  (2, 'time-independent Schrodinger equation', 'H-hat psi = E psi, the eigenvalue equation for energy.'),
  (3, 'separation of variables', 'Writing Psi(x, t) = psi(x) exp(-i E t / h-bar) for a time-independent Hamiltonian.'),
  (4, 'energy eigenvalue', 'An allowed energy E in H-hat psi = E psi.'),
  (5, 'boundary condition', 'A requirement such as continuity or vanishing at a wall that selects allowed solutions.'),
  (6, 'continuity of psi', 'The wave function is continuous even where the potential jumps, except for infinite walls.'),
  (7, 'continuity of psi prime', 'The derivative is continuous unless the potential has a delta-function spike or infinite wall.'),
  (8, 'parity', 'Even or odd behavior under x to -x; energy eigenstates of a symmetric potential can be chosen with definite parity.'),
  (9, 'node', 'A point where a bound-state wave function vanishes; higher-energy states have more nodes.'),
  (10, 'bound state', 'A normalizable state with energy below the asymptotic potential.'),
  (11, 'scattering state', 'An unbound state with energy above the asymptotic potential.'),
  (12, 'degeneracy', 'Two or more independent eigenstates sharing the same eigenvalue.'),
  (13, 'propagator', 'The kernel that evolves a wave function from one time to another.'),
  (14, 'Ehrenfest theorem', 'Expectation values obey classical-looking equations, such as d<x>/dt = <p>/m.')
) AS c(pos, front, back)
WHERE d.slug = 'physics137a';

-- =====================================================================
-- 3. Wells, Barriers, and Tunneling
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'wells'
CROSS JOIN (VALUES
  (0, 'infinite square well', 'A particle confined between rigid walls, with E_n proportional to n squared.'),
  (1, 'infinite-well wave function', 'A sine standing wave that vanishes at the walls.'),
  (2, 'finite square well', 'A well of finite depth, with bound states that leak into the classically forbidden region.'),
  (3, 'finite-well matching', 'Continuity of psi and psi prime at the well edges, which quantizes the bound energies.'),
  (4, 'potential step', 'A sudden rise in potential that can reflect and transmit a quantum particle.'),
  (5, 'reflection coefficient', 'The probability that an incident particle is reflected from a barrier or step.'),
  (6, 'transmission coefficient', 'The probability that an incident particle is transmitted.'),
  (7, 'tunneling', 'Penetration through a barrier where E < V, forbidden in classical mechanics.'),
  (8, 'tunneling probability', 'The transmission probability through a barrier, exponentially small for a wide high barrier.'),
  (9, 'delta-function well', 'An attractive delta potential with exactly one bound state in one dimension.'),
  (10, 'delta-function barrier', 'A repulsive delta potential that transmits with a calculable probability.'),
  (11, 'scattering resonance', 'A sharp peak in transmission at certain energies, as in a finite well or double barrier.'),
  (12, 'quantum corral intuition', 'Bound-state wavelengths must fit the confining region, producing discrete energies.'),
  (13, 'penetration depth', 'The characteristic distance a wave function decays into a classically forbidden region.'),
  (14, 'Ramsauer-Townsend effect', 'Near-perfect transmission at certain energies, a wave interference effect in scattering.')
) AS c(pos, front, back)
WHERE d.slug = 'physics137a';

-- =====================================================================
-- 4. The Harmonic Oscillator
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'oscillator'
CROSS JOIN (VALUES
  (0, 'quantum harmonic oscillator', 'A particle in V = (1/2) m omega squared x squared, with equally spaced energies.'),
  (1, 'oscillator energy', 'E_n = (n + 1/2) h-bar omega.'),
  (2, 'zero-point energy', 'The nonzero ground-state energy (1/2) h-bar omega.'),
  (3, 'Hermite polynomial', 'The polynomial factor in the oscillator energy eigenfunctions.'),
  (4, 'Gaussian ground state', 'The oscillator ground state, a Gaussian with no nodes.'),
  (5, 'ladder operator', 'Raising and lowering operators a-dagger and a that change the oscillator quantum number by one.'),
  (6, 'number operator', 'a-dagger a, whose eigenvalues are the oscillator quantum numbers n.'),
  (7, 'creation operator', 'a-dagger, which maps |n> to sqrt(n+1) |n+1>.'),
  (8, 'annihilation operator', 'a, which maps |n> to sqrt(n) |n-1> and annihilates the ground state.'),
  (9, 'algebraic method', 'Solving the oscillator from commutation relations rather than differential equations.'),
  (10, 'virial theorem for the oscillator', 'Average kinetic and potential energies are equal in an oscillator energy eigenstate.'),
  (11, 'coherent state', 'An eigenstate of the annihilation operator that oscillates like a classical packet with minimal uncertainty.'),
  (12, 'classical turning point', 'A point where E = V(x); oscillator wave functions oscillate inside and decay outside.'),
  (13, 'selection rule preview', 'For a charged oscillator, dipole transitions change n by one.'),
  (14, 'three-dimensional oscillator', 'An isotropic 3D oscillator with degeneracy from different combinations of n_x, n_y, and n_z.')
) AS c(pos, front, back)
WHERE d.slug = 'physics137a';

-- =====================================================================
-- 5. Hilbert Space and Dirac Notation
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'formalism'
CROSS JOIN (VALUES
  (0, 'Hilbert space', 'A complete inner-product vector space of quantum states.'),
  (1, 'ket', 'A state vector |psi> in Dirac notation.'),
  (2, 'bra', 'The dual vector <psi| corresponding to a ket.'),
  (3, 'inner product', '<phi|psi>, a complex number whose squared modulus gives a transition probability.'),
  (4, 'orthonormal basis', 'A set of vectors that are mutually orthogonal and normalized, spanning the space.'),
  (5, 'completeness', 'The identity can be written as a sum or integral of outer products of a basis.'),
  (6, 'operator', 'A linear map that acts on kets, representing an observable or a transformation.'),
  (7, 'Hermitian operator', 'An operator equal to its adjoint, with real eigenvalues and orthogonal eigenvectors.'),
  (8, 'eigenvalue equation', 'A-hat |a> = a |a>, defining possible measurement outcomes.'),
  (9, 'spectral decomposition', 'Writing a Hermitian operator as a sum of eigenvalues times projectors onto its eigenstates.'),
  (10, 'projection operator', 'An operator |a><a| that projects onto a state or subspace.'),
  (11, 'unitary operator', 'An operator whose adjoint is its inverse, preserving inner products.'),
  (12, 'position representation', 'Expressing states as wave functions psi(x) = <x|psi>.'),
  (13, 'momentum operator', 'p-hat = -i h-bar d/dx in the position representation.'),
  (14, 'commutator', '[A, B] = A B - B A, which vanishes if A and B can share a complete eigenbasis.')
) AS c(pos, front, back)
WHERE d.slug = 'physics137a';

-- =====================================================================
-- 6. Measurement and Uncertainty
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'measure'
CROSS JOIN (VALUES
  (0, 'measurement postulate', 'A measurement of A yields an eigenvalue, and the state collapses to the corresponding eigenstate.'),
  (1, 'Born rule for discrete spectra', 'The probability of outcome a is |<a|psi>|^2 for a normalized state.'),
  (2, 'collapse', 'The update of the state to the measured eigenstate after an ideal measurement.'),
  (3, 'compatible observables', 'Observables with commuting operators, which can be measured simultaneously with definite values.'),
  (4, 'complete set of commuting observables', 'A set whose shared eigenvalues uniquely label a basis state.'),
  (5, 'generalized uncertainty principle', 'sigma_A sigma_B is at least (1/2) |<[A, B]>|.'),
  (6, 'position-momentum uncertainty', 'sigma_x sigma_p is at least h-bar / 2.'),
  (7, 'canonical commutator', '[x, p] = i h-bar.'),
  (8, 'minimum-uncertainty state', 'A state that saturates the uncertainty bound, such as a Gaussian.'),
  (9, 'energy-time uncertainty', 'A relation between energy spread and the time for a state to change appreciably.'),
  (10, 'consecutive measurements', 'Repeating a measurement of the same observable immediately yields the same result.'),
  (11, 'incompatible measurements', 'Measurements of noncommuting observables that disturb each other.'),
  (12, 'expectation-value dynamics', 'The time derivative of <Q> involves the commutator of Q with H, plus any explicit time dependence.'),
  (13, 'conserved observable', 'An observable whose operator commutes with H and has no explicit time dependence, so its expectation value is constant.'),
  (14, 'decoherence preview', 'Interaction with an environment that suppresses interference and makes outcomes look classical.')
) AS c(pos, front, back)
WHERE d.slug = 'physics137a';

-- =====================================================================
-- 7. Angular Momentum and Spin
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'angular'
CROSS JOIN (VALUES
  (0, 'orbital angular momentum', 'L = r cross p, with operators L_x, L_y, and L_z.'),
  (1, 'L squared', 'The operator for the square of orbital angular momentum, with eigenvalues h-bar squared l(l+1).'),
  (2, 'magnetic quantum number', 'm, the eigenvalue label of L_z, ranging from -l to l.'),
  (3, 'spherical harmonic', 'Y_lm, the angular wave function of orbital angular momentum.'),
  (4, 'spin', 'Intrinsic angular momentum with no classical orbital analog.'),
  (5, 'spin-1/2', 'A two-state spin with S_z eigenvalues plus or minus h-bar / 2.'),
  (6, 'Pauli matrices', 'The 2-by-2 matrices that represent spin-1/2 operators.'),
  (7, 'Stern-Gerlach experiment', 'A measurement of spin projection using an inhomogeneous magnetic field.'),
  (8, 'spinor', 'A two-component state vector for a spin-1/2 particle.'),
  (9, 'Larmor precession', 'Precession of a magnetic moment in a magnetic field.'),
  (10, 'addition of angular momenta', 'Combining two angular momenta into total J = J1 + J2.'),
  (11, 'Clebsch-Gordan coefficient', 'An expansion coefficient relating product states to total-angular-momentum states.'),
  (12, 'singlet state', 'The total-spin-zero combination of two spin-1/2 particles.'),
  (13, 'triplet state', 'A total-spin-one combination of two spin-1/2 particles.'),
  (14, 'identical particles', 'Particles that cannot be distinguished; bosons have symmetric states and fermions antisymmetric states.')
) AS c(pos, front, back)
WHERE d.slug = 'physics137a';

-- =====================================================================
-- 8. Central Potentials and Hydrogen
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'hydrogen'
CROSS JOIN (VALUES
  (0, 'central potential', 'A potential that depends only on r, so angular momentum is conserved.'),
  (1, 'radial wave function', 'The function u(r) or R(r) that solves the radial Schrodinger equation.'),
  (2, 'effective potential', 'V(r) plus the centrifugal term h-bar squared l(l+1) / (2 m r squared).'),
  (3, 'hydrogen Hamiltonian', 'Kinetic energy plus the Coulomb potential -e squared / (4 pi epsilon0 r).'),
  (4, 'principal quantum number', 'n, which labels hydrogen energies E_n = -13.6 eV / n squared.'),
  (5, 'Bohr radius', 'The characteristic hydrogen length a0, about 0.0529 nm.'),
  (6, 'hydrogen degeneracy', 'For a given n, l runs from 0 to n-1 and m from -l to l, giving n squared degenerate states without spin.'),
  (7, 'radial probability density', 'r squared |R(r)| squared, the probability density for finding the electron at radius r.'),
  (8, 's orbital', 'An l = 0 state, spherically symmetric with no angular nodes.'),
  (9, 'p orbital', 'An l = 1 state with a nodal plane through the nucleus.'),
  (10, 'Zeeman effect', 'Splitting of magnetic sublevels in an external magnetic field.'),
  (11, 'fine structure preview', 'Small corrections from relativity and spin-orbit coupling that split hydrogen levels.'),
  (12, 'spin-orbit coupling', 'An interaction between spin and orbital angular momentum.'),
  (13, 'reduced mass', 'The two-body mass mu that replaces the electron mass in the hydrogen problem.'),
  (14, 'Rydberg formula', 'The spectroscopic formula for hydrogen wavelengths, recovered from the Bohr energies.')
) AS c(pos, front, back)
WHERE d.slug = 'physics137a';

-- =====================================================================
-- 9. Three-Dimensional Systems
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = '3d'
CROSS JOIN (VALUES
  (0, 'three-dimensional Schrodinger equation', 'The energy eigenvalue equation with the Laplacian in three dimensions.'),
  (1, 'infinite cubic well', 'A particle confined to a cube, with energies set by three quantum numbers.'),
  (2, 'degeneracy in a cubic well', 'Different triples of quantum numbers can share the same energy by symmetry.'),
  (3, 'separation in Cartesian coordinates', 'Writing psi(x, y, z) as a product when the potential is a sum of one-dimensional pieces.'),
  (4, 'separation in spherical coordinates', 'Writing psi = R(r) Y(theta, phi) for a central potential.'),
  (5, 'Laplacian in spherical coordinates', 'The differential operator that splits into radial and angular parts.'),
  (6, 'free particle in 3D', 'Plane-wave or spherical-wave solutions of the free Schrodinger equation.'),
  (7, 'spherical Bessel function', 'A radial free-particle solution that appears in spherical coordinates.'),
  (8, 'rigid rotor', 'A model with fixed moment of inertia whose energies are h-bar squared l(l+1) / (2 I).'),
  (9, 'particle on a sphere', 'A constrained particle whose states are spherical harmonics.'),
  (10, 'Landau level preview', 'Quantized cyclotron energies of a charged particle in a magnetic field.'),
  (11, 'periodic boundary condition', 'A condition that identifies opposite faces of a box, used for free-particle counting.'),
  (12, 'density of states', 'The number of quantum states per unit energy, important in statistical applications.'),
  (13, 'parity in 3D', 'Inversion through the origin, with spherical harmonics carrying parity (-1)^l.'),
  (14, 'accidental degeneracy', 'Extra degeneracy not required by rotational symmetry alone, as in hydrogen and the isotropic oscillator.')
) AS c(pos, front, back)
WHERE d.slug = 'physics137a';

-- =====================================================================
-- 10. Bipartite Systems and Interpretation
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'entangle'
CROSS JOIN (VALUES
  (0, 'tensor product', 'The composition of Hilbert spaces for a composite system.'),
  (1, 'product state', 'A composite state that factors into independent states of each subsystem.'),
  (2, 'entangled state', 'A composite state that cannot be written as a product of subsystem states.'),
  (3, 'EPR pair', 'A classic entangled two-particle state used in discussions of nonlocal correlations.'),
  (4, 'Bell inequality', 'A bound on correlations that local hidden-variable theories must satisfy and quantum mechanics can violate.'),
  (5, 'density operator', 'An operator describing a pure or mixed state, rho = sum p_i |psi_i><psi_i|.'),
  (6, 'pure state', 'A state represented by a single ket, with rho squared = rho.'),
  (7, 'mixed state', 'A statistical mixture of states, with Tr(rho squared) < 1.'),
  (8, 'partial trace', 'The operation that yields the reduced density matrix of a subsystem.'),
  (9, 'reduced density matrix', 'The state of one subsystem after tracing out the other, mixed if the whole state is entangled.'),
  (10, 'qubit', 'A two-level quantum system, the basic unit of quantum information.'),
  (11, 'no-cloning theorem', 'An unknown quantum state cannot be copied perfectly.'),
  (12, 'Copenhagen interpretation', 'A traditional view emphasizing measurement outcomes and the Born rule.'),
  (13, 'hidden-variable theory', 'A proposed underlying deterministic description, constrained by Bell tests.'),
  (14, 'measurement problem', 'The conceptual difficulty of reconciling unitary evolution with definite measurement outcomes.')
) AS c(pos, front, back)
WHERE d.slug = 'physics137a';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'physics137a';
