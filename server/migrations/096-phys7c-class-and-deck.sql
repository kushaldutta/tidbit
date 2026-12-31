-- Migration 096: PHYS 7C — Physics for Scientists and Engineers III, full deck. Catalog: electromagnetic waves, optics, relativity, and quantum physics.
-- Catalog class id uc-berkeley:phys7c:fa26, slug phys7c.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'uc-berkeley:phys7c:fa26',
  'uc-berkeley',
  'PHYS 7C',
  'Physics for Scientists and Engineers III',
  'fa26',
  'Physics'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'uc-berkeley:phys7c:fa26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'uc-berkeley:phys7c:fa26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'phys7c',
  'PHYS 7C',
  'Physics for Scientists and Engineers III — waves, optics, relativity, and quantum physics',
  'uc-berkeley:phys7c:fa26',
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
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'phys7c');

DELETE FROM public.tidbits
WHERE category_id = 'phys7c';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'phys7c');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'phys7c');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('em-waves', 'Electromagnetic Waves', 'Maxwell waves, the spectrum, intensity, and radiation pressure', 0),
  ('interference', 'Polarization and Interference', 'Malus law, thin films, and two-source interference', 1),
  ('diffraction', 'Diffraction', 'Single slits, circular apertures, gratings, and resolution', 2),
  ('geom-optics', 'Geometric Optics', 'Reflection, refraction, mirrors, and thin lenses', 3),
  ('instruments', 'Optical Instruments', 'Cameras, the eye, microscopes, and telescopes', 4),
  ('sr-kin', 'Special Relativity Kinematics', 'Postulates, time dilation, length contraction, and simultaneity', 5),
  ('sr-dyn', 'Relativistic Dynamics', 'Momentum, energy, and velocity addition', 6),
  ('photons', 'Photons and Matter Waves', 'Photoelectric effect, Compton scattering, and de Broglie waves', 7),
  ('atoms', 'Atomic Models and Spectra', 'Bohr model, hydrogen lines, and quantum numbers', 8),
  ('quantum-nuclear', 'Quantum Mechanics and Nuclear Basics', 'Wave functions, tunneling, nuclei, and radioactivity', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'phys7c'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Electromagnetic Waves
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'em-waves'
CROSS JOIN (VALUES
  (0, 'electromagnetic wave', 'A self-propagating disturbance of electric and magnetic fields that travels at c in vacuum.'),
  (1, 'speed of light', 'c = 1/sqrt(epsilon0 mu0), about 3.00 x 10^8 m/s in vacuum.'),
  (2, 'transverse wave', 'A wave whose oscillations are perpendicular to the direction of propagation; EM waves in free space are transverse.'),
  (3, 'plane wave', 'An idealized wave whose fronts are infinite planes and whose fields depend on one spatial coordinate and time.'),
  (4, 'wavelength', 'The spatial period of a wave, related to frequency by c = f lambda in vacuum.'),
  (5, 'frequency', 'The number of oscillations per second; color of visible light is set mainly by frequency.'),
  (6, 'electromagnetic spectrum', 'The range of EM waves from radio through microwave, infrared, visible, ultraviolet, X-ray, and gamma.'),
  (7, 'Poynting vector', 'S = (1/mu0) E x B, the directional energy flux of an electromagnetic field.'),
  (8, 'intensity', 'Average power per unit area carried by a wave; for a sinusoidal EM wave it is proportional to E0 squared.'),
  (9, 'inverse-square law', 'Intensity from a point source falls as 1/r squared because power spreads over a sphere.'),
  (10, 'radiation pressure', 'Force per unit area exerted by absorbed or reflected electromagnetic waves.'),
  (11, 'polarization direction', 'The direction of the electric field oscillation in a linearly polarized EM wave.'),
  (12, 'wave number', 'k = 2 pi / lambda, the spatial frequency of a wave.'),
  (13, 'angular frequency', 'omega = 2 pi f, the temporal frequency in radians per second.'),
  (14, 'Maxwell correction', 'The displacement-current term that allows electromagnetic waves in vacuum.')
) AS c(pos, front, back)
WHERE d.slug = 'phys7c';

-- =====================================================================
-- 2. Polarization and Interference
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'interference'
CROSS JOIN (VALUES
  (0, 'linear polarization', 'A state in which the electric field oscillates along one fixed transverse direction.'),
  (1, 'polarizer', 'A filter that transmits the field component along its transmission axis.'),
  (2, 'Malus law', 'I = I0 cos squared theta for linearly polarized light incident on a polarizer.'),
  (3, 'unpolarized light', 'Light whose electric field direction fluctuates randomly; an ideal polarizer transmits half its intensity.'),
  (4, 'Brewster angle', 'The incidence angle at which reflected light is completely polarized parallel to the interface.'),
  (5, 'birefringence', 'A material property in which refractive index depends on polarization and propagation direction.'),
  (6, 'constructive interference', 'Superposition that increases amplitude when waves arrive in phase.'),
  (7, 'destructive interference', 'Superposition that decreases amplitude when waves arrive out of phase.'),
  (8, 'path-length difference', 'The extra distance traveled by one wave; a difference of m lambda gives constructive interference for identical sources.'),
  (9, 'Young double-slit', 'Two coherent slits that produce a fringe pattern with bright positions at d sin theta = m lambda.'),
  (10, 'coherence', 'A stable phase relationship between waves, required for a steady interference pattern.'),
  (11, 'thin-film interference', 'Interference of reflections from the two surfaces of a film, with phase shifts that depend on refractive indices.'),
  (12, 'phase shift on reflection', 'A pi phase change that occurs when light reflects from a medium with higher refractive index.'),
  (13, 'Michelson interferometer', 'A split-beam instrument that measures tiny path differences from fringe shifts.'),
  (14, 'fringe spacing', 'The distance between adjacent bright or dark bands, set by wavelength, slit separation, and screen distance.')
) AS c(pos, front, back)
WHERE d.slug = 'phys7c';

-- =====================================================================
-- 3. Diffraction
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'diffraction'
CROSS JOIN (VALUES
  (0, 'diffraction', 'The spreading and interference of a wave after it encounters an aperture or obstacle.'),
  (1, 'Huygens principle', 'Every point on a wavefront acts as a source of secondary spherical wavelets.'),
  (2, 'single-slit diffraction', 'A pattern with a broad central maximum and minima at a sin theta = m lambda.'),
  (3, 'central maximum', 'The brightest diffraction peak, twice as wide as the side maxima for a single slit.'),
  (4, 'diffraction grating', 'Many equally spaced slits that produce sharp principal maxima at d sin theta = m lambda.'),
  (5, 'order number', 'The integer m labeling a grating or interference maximum.'),
  (6, 'resolving power of a grating', 'R = m N, the ability to separate nearby wavelengths, increasing with order and number of lines.'),
  (7, 'Rayleigh criterion', 'Two sources are just resolved when the central maximum of one falls on the first minimum of the other.'),
  (8, 'circular aperture diffraction', 'A pattern with an Airy disk whose first minimum is at sin theta = 1.22 lambda / D.'),
  (9, 'Airy disk', 'The bright central spot in the diffraction pattern of a circular aperture.'),
  (10, 'X-ray diffraction', 'Scattering from crystal planes that satisfies Bragg''s law, 2 d sin theta = m lambda.'),
  (11, 'Bragg law', 'The condition for constructive interference of waves reflected from successive crystal planes.'),
  (12, 'Babinet principle', 'Complementary screens produce similar diffraction patterns away from the forward beam.'),
  (13, 'Fresnel diffraction', 'Near-field diffraction in which the source or screen is close to the aperture.'),
  (14, 'Fraunhofer diffraction', 'Far-field diffraction treated with parallel rays or a focusing lens.')
) AS c(pos, front, back)
WHERE d.slug = 'phys7c';

-- =====================================================================
-- 4. Geometric Optics
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'geom-optics'
CROSS JOIN (VALUES
  (0, 'ray optics', 'The approximation that light travels in straight rays when wavelengths are much smaller than obstacles.'),
  (1, 'law of reflection', 'The angle of incidence equals the angle of reflection, measured from the normal.'),
  (2, 'index of refraction', 'n = c / v, the ratio of light speed in vacuum to light speed in a medium.'),
  (3, 'Snell law', 'n1 sin theta1 = n2 sin theta2 at an interface.'),
  (4, 'total internal reflection', 'Complete reflection when light in a higher-index medium strikes an interface beyond the critical angle.'),
  (5, 'critical angle', 'theta_c = arcsin(n2 / n1) for light going from n1 to a lower index n2.'),
  (6, 'dispersion', 'The dependence of refractive index on wavelength, which splits white light in a prism.'),
  (7, 'focal length', 'The distance from a mirror or lens to the point where parallel rays converge or appear to diverge.'),
  (8, 'mirror equation', '1/s + 1/s prime = 1/f for spherical mirrors in the paraxial approximation.'),
  (9, 'thin-lens equation', '1/s + 1/s prime = 1/f, with sign conventions for real and virtual images.'),
  (10, 'magnification', 'm = -s prime / s for a thin lens; the sign indicates image orientation.'),
  (11, 'real image', 'An image formed where rays actually converge, which can be projected on a screen.'),
  (12, 'virtual image', 'An image formed where rays only appear to diverge from, as in a plane mirror.'),
  (13, 'lensmaker equation', 'A formula relating focal length to refractive index and the two surface radii of a thin lens.'),
  (14, 'paraxial ray', 'A ray close to the optical axis, for which small-angle approximations hold.')
) AS c(pos, front, back)
WHERE d.slug = 'phys7c';

-- =====================================================================
-- 5. Optical Instruments
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'instruments'
CROSS JOIN (VALUES
  (0, 'camera', 'An instrument that uses a lens to form a real image on a sensor or film.'),
  (1, 'f-number', 'The ratio of focal length to aperture diameter; a smaller f-number admits more light.'),
  (2, 'depth of field', 'The range of object distances that appear acceptably sharp in an image.'),
  (3, 'human eye', 'An optical system in which the cornea and lens form a real image on the retina.'),
  (4, 'accommodation', 'The change in lens shape that focuses the eye on objects at different distances.'),
  (5, 'near point', 'The closest distance at which the eye can focus comfortably, often taken as 25 cm.'),
  (6, 'myopia', 'Nearsightedness, corrected by a diverging lens.'),
  (7, 'hyperopia', 'Farsightedness, corrected by a converging lens.'),
  (8, 'magnifying glass', 'A converging lens that produces an enlarged virtual image when the object is inside the focal length.'),
  (9, 'angular magnification', 'The ratio of the angular size of the image to the angular size of the object seen by the unaided eye.'),
  (10, 'compound microscope', 'An objective that forms a real intermediate image and an eyepiece that magnifies it.'),
  (11, 'refracting telescope', 'A long-focal-length objective and a short-focal-length eyepiece used to view distant objects.'),
  (12, 'reflecting telescope', 'A telescope that uses a concave mirror as the objective.'),
  (13, 'resolving power of a telescope', 'Limited by diffraction at the aperture; larger diameter improves angular resolution.'),
  (14, 'chromatic aberration', 'Color fringing caused by dispersion in a lens, reduced by using an achromatic doublet.')
) AS c(pos, front, back)
WHERE d.slug = 'phys7c';

-- =====================================================================
-- 6. Special Relativity Kinematics
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'sr-kin'
CROSS JOIN (VALUES
  (0, 'inertial frame', 'A reference frame in which a free particle moves with constant velocity.'),
  (1, 'principle of relativity', 'The laws of physics are the same in all inertial frames.'),
  (2, 'constancy of light speed', 'The speed of light in vacuum is c in every inertial frame, independent of source motion.'),
  (3, 'event', 'A happening specified by a place and a time.'),
  (4, 'simultaneity', 'Events simultaneous in one inertial frame need not be simultaneous in another.'),
  (5, 'proper time', 'The time interval measured in a frame where the two events occur at the same place.'),
  (6, 'time dilation', 'A moving clock runs slow: delta t = gamma delta tau.'),
  (7, 'Lorentz factor', 'gamma = 1 / sqrt(1 - v squared / c squared), always at least 1.'),
  (8, 'proper length', 'The length of an object measured in its rest frame.'),
  (9, 'length contraction', 'A moving object is shorter along the direction of motion: L = L0 / gamma.'),
  (10, 'Lorentz transformation', 'The linear map that relates space and time coordinates between inertial frames in special relativity.'),
  (11, 'Galilean transformation', 'The low-speed coordinate change x prime = x - v t, which fails for light.'),
  (12, 'spacetime interval', 'The invariant combination c squared delta t squared minus delta x squared.'),
  (13, 'lightlike interval', 'An interval of zero, connecting events that can be joined by a light signal.'),
  (14, 'twin paradox', 'The traveling twin ages less because the outbound and return paths are not symmetric inertial histories.')
) AS c(pos, front, back)
WHERE d.slug = 'phys7c';

-- =====================================================================
-- 7. Relativistic Dynamics
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'sr-dyn'
CROSS JOIN (VALUES
  (0, 'relativistic momentum', 'p = gamma m v, which grows without bound as v approaches c.'),
  (1, 'rest energy', 'E0 = m c squared, the energy of a particle at rest.'),
  (2, 'total energy', 'E = gamma m c squared, equal to rest energy plus kinetic energy.'),
  (3, 'kinetic energy', 'K = (gamma - 1) m c squared, which reduces to one-half m v squared at low speed.'),
  (4, 'energy-momentum relation', 'E squared = (p c) squared + (m c squared) squared.'),
  (5, 'massless particle', 'A particle such as a photon with E = p c and no rest frame.'),
  (6, 'relativistic velocity addition', 'u = (u prime + v) / (1 + u prime v / c squared) for collinear velocities.'),
  (7, 'invariant mass', 'The rest mass computed from total energy and momentum of a system, conserved in isolated decays.'),
  (8, 'pair production threshold', 'The minimum photon energy needed to create a particle-antiparticle pair, set by rest energy.'),
  (9, 'binding energy', 'The energy equivalent of a mass defect, released when a bound system forms.'),
  (10, 'four-vector', 'A set of four components that transforms by the Lorentz transformation, such as spacetime position or energy-momentum.'),
  (11, 'proper velocity', 'dx / d tau, which can exceed c even though ordinary velocity cannot.'),
  (12, 'relativistic Doppler effect', 'The frequency shift of light from a moving source, including a transverse redshift from time dilation.'),
  (13, 'correspondence principle', 'Relativistic formulas reduce to Newtonian ones when speeds are much less than c.'),
  (14, 'conservation of four-momentum', 'Energy and momentum are conserved together as one four-vector in isolated collisions.')
) AS c(pos, front, back)
WHERE d.slug = 'phys7c';

-- =====================================================================
-- 8. Photons and Matter Waves
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'photons'
CROSS JOIN (VALUES
  (0, 'photon', 'A quantum of electromagnetic radiation with energy E = h f and momentum p = h / lambda.'),
  (1, 'Planck constant', 'h, the constant relating photon energy to frequency; h-bar is h / 2 pi.'),
  (2, 'photoelectric effect', 'Ejection of electrons from a metal by light, with a threshold frequency independent of intensity.'),
  (3, 'work function', 'The minimum energy needed to free an electron from a metal surface.'),
  (4, 'stopping potential', 'The reverse voltage that just prevents the most energetic photoelectrons from reaching the collector.'),
  (5, 'Compton scattering', 'Collision of a photon with an electron that increases the photon wavelength.'),
  (6, 'Compton wavelength', 'h / (m_e c), the characteristic wavelength shift scale for electron scattering.'),
  (7, 'de Broglie wavelength', 'lambda = h / p for a particle with momentum p.'),
  (8, 'matter wave', 'The wave associated with a particle, whose interference reveals quantum behavior.'),
  (9, 'Davisson-Germer experiment', 'Electron diffraction from a crystal, confirming de Broglie''s hypothesis.'),
  (10, 'wave-particle duality', 'Light and matter show wave or particle behavior depending on the experiment.'),
  (11, 'blackbody radiation', 'Thermal electromagnetic emission whose spectrum depends on temperature and is explained by quantized oscillators.'),
  (12, 'Wien displacement law', 'The peak wavelength of a blackbody spectrum is inversely proportional to temperature.'),
  (13, 'Stefan-Boltzmann law', 'Radiated power per unit area of a blackbody is proportional to T to the fourth.'),
  (14, 'Heisenberg uncertainty', 'delta x delta p is at least h-bar / 2; position and momentum cannot both be arbitrarily sharp.')
) AS c(pos, front, back)
WHERE d.slug = 'phys7c';

-- =====================================================================
-- 9. Atomic Models and Spectra
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'atoms'
CROSS JOIN (VALUES
  (0, 'Rutherford model', 'A nuclear atom with a tiny positive nucleus and orbiting electrons, which classical physics cannot keep stable.'),
  (1, 'line spectrum', 'Discrete emission or absorption wavelengths characteristic of an element.'),
  (2, 'Balmer series', 'Visible hydrogen lines ending on n = 2.'),
  (3, 'Lyman series', 'Ultraviolet hydrogen lines ending on n = 1.'),
  (4, 'Rydberg formula', '1/lambda = R (1/n_f squared - 1/n_i squared) for hydrogen spectral lines.'),
  (5, 'Bohr model', 'A hydrogen model with quantized angular momentum m v r = n h-bar and discrete energies.'),
  (6, 'Bohr radius', 'The ground-state orbital radius of hydrogen, about 0.0529 nm.'),
  (7, 'ground state', 'The lowest-energy state of an atom, n = 1 for hydrogen.'),
  (8, 'excited state', 'Any atomic state above the ground state.'),
  (9, 'ionization energy', 'The energy needed to remove an electron from an atom, 13.6 eV for ground-state hydrogen.'),
  (10, 'principal quantum number', 'n, which sets the main energy level in hydrogen.'),
  (11, 'orbital quantum number', 'l, which sets orbital angular momentum magnitude and ranges from 0 to n-1.'),
  (12, 'magnetic quantum number', 'm_l, which sets the z component of orbital angular momentum.'),
  (13, 'spin', 'Intrinsic angular momentum of an electron, with quantum number s = 1/2.'),
  (14, 'Pauli exclusion principle', 'No two electrons in an atom can share the same set of four quantum numbers.')
) AS c(pos, front, back)
WHERE d.slug = 'phys7c';

-- =====================================================================
-- 10. Quantum Mechanics and Nuclear Basics
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'quantum-nuclear'
CROSS JOIN (VALUES
  (0, 'wave function', 'Psi, a complex amplitude whose squared modulus gives the probability density for a measurement.'),
  (1, 'Schrodinger equation', 'The wave equation that governs the time evolution of a quantum state.'),
  (2, 'infinite square well', 'A particle confined between rigid walls, with energies proportional to n squared.'),
  (3, 'finite well', 'A well with finite depth, whose wave function penetrates into the classically forbidden region.'),
  (4, 'tunneling', 'A quantum particle passing through a barrier that classical physics would forbid.'),
  (5, 'harmonic oscillator', 'A quantum system with equally spaced energies (n + 1/2) h-bar omega.'),
  (6, 'zero-point energy', 'The nonzero ground-state energy of a confined quantum system.'),
  (7, 'nucleus', 'The dense core of protons and neutrons at the center of an atom.'),
  (8, 'isotope', 'A nuclide with the same proton number and a different neutron number.'),
  (9, 'binding energy per nucleon', 'Nuclear binding energy divided by mass number, a measure of nuclear stability.'),
  (10, 'alpha decay', 'Emission of a helium-4 nucleus, decreasing atomic number by 2 and mass number by 4.'),
  (11, 'beta decay', 'A weak-interaction process that changes a neutron to a proton or the reverse, emitting an electron or positron and a neutrino.'),
  (12, 'gamma decay', 'Emission of a high-energy photon as a nucleus drops to a lower energy state.'),
  (13, 'half-life', 'The time for half of a radioactive sample to decay.'),
  (14, 'activity', 'The decay rate of a radioactive sample, often measured in becquerels.')
) AS c(pos, front, back)
WHERE d.slug = 'phys7c';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'phys7c';
