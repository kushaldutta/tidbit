-- Migration 107: NUCENG 150 — Introduction to Nuclear Reactor Theory, full deck. Catalog: neutron interactions, fission, chain reactions, diffusion, criticality, dynamics, and radionuclide production.
-- Catalog class id uc-berkeley:nuc150:fa26, slug nuc150.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'uc-berkeley:nuc150:fa26',
  'uc-berkeley',
  'NUCENG 150',
  'Introduction to Nuclear Reactor Theory',
  'fa26',
  'Nuclear Engineering'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'uc-berkeley:nuc150:fa26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'uc-berkeley:nuc150:fa26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'nuc150',
  'NUCENG 150',
  'Introduction to Nuclear Reactor Theory — neutrons, criticality, and kinetics',
  'uc-berkeley:nuc150:fa26',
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
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'nuc150');

DELETE FROM public.tidbits
WHERE category_id = 'nuc150';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'nuc150');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'nuc150');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('nuclear', 'Nuclear Structure and Radioactivity', 'Nuclides, binding, decay, and reaction energetics', 0),
  ('neutrons', 'Neutron Interactions', 'Cross sections, flux, reaction rates, and mean free path', 1),
  ('fission', 'Fission and Chain Reactions', 'Fission products, neutron yield, and multiplication', 2),
  ('moderation', 'Moderation and Slowing Down', 'Elastic scattering, lethargy, and thermalization', 3),
  ('diffusion', 'Neutron Diffusion', 'Fick''s law, diffusion equation, and boundary conditions', 4),
  ('criticality', 'Criticality and the Four-Factor Formula', 'k-infinity, leakage, and core multiplication', 5),
  ('kinetics', 'Reactor Kinetics and Dynamics', 'Point kinetics, reactivity, and delayed neutrons', 6),
  ('feedback', 'Feedback, Poisons, and Burnup', 'Temperature coefficients, xenon, and fuel depletion', 7),
  ('heat', 'Heat Removal and Reactor Types', 'Power distribution, thermal hydraulics, and common plant designs', 8),
  ('safety', 'Safety, Shielding, and Radionuclide Production', 'Defense in depth, dose, and isotope generation', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'nuc150'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Nuclear Structure and Radioactivity
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'nuclear'
CROSS JOIN (VALUES
  (0, 'nuclide', 'A nuclear species specified by proton number and mass number.'),
  (1, 'isotope', 'A nuclide with the same atomic number and a different neutron number.'),
  (2, 'mass defect', 'The difference between the mass of separated nucleons and the mass of the bound nucleus.'),
  (3, 'binding energy', 'The energy equivalent of the mass defect, released when a nucleus forms.'),
  (4, 'binding energy per nucleon', 'Binding energy divided by mass number, a measure of nuclear stability.'),
  (5, 'radioactivity', 'Spontaneous nuclear decay that emits particles or photons.'),
  (6, 'decay constant', 'The probability per unit time that a nucleus will decay.'),
  (7, 'half-life', 'The time for half of a radioactive sample to decay.'),
  (8, 'activity', 'The decay rate of a sample, often measured in becquerels.'),
  (9, 'alpha decay', 'Emission of a helium-4 nucleus.'),
  (10, 'beta decay', 'A weak-interaction process that changes a neutron to a proton or the reverse.'),
  (11, 'gamma decay', 'Emission of a photon as a nucleus drops to a lower energy state.'),
  (12, 'Q value', 'The energy released or absorbed in a nuclear reaction, from the mass difference.'),
  (13, 'excitation energy', 'Energy stored in a nucleus above its ground state.'),
  (14, 'chart of the nuclides', 'A map of known nuclei by proton and neutron number.')
) AS c(pos, front, back)
WHERE d.slug = 'nuc150';

-- =====================================================================
-- 2. Neutron Interactions
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'neutrons'
CROSS JOIN (VALUES
  (0, 'neutron', 'A neutral nucleon that can induce fission and other nuclear reactions.'),
  (1, 'cross section', 'An effective area measuring the probability of a specified neutron interaction.'),
  (2, 'microscopic cross section', 'The cross section of a single nucleus, usually in barns.'),
  (3, 'macroscopic cross section', 'Sigma = N sigma, the probability of interaction per unit path length.'),
  (4, 'barn', 'A unit of microscopic cross section equal to 10^-24 cm squared.'),
  (5, 'scattering', 'A collision that changes a neutron''s energy or direction without absorption.'),
  (6, 'radiative capture', 'Absorption of a neutron followed by gamma emission, without fission.'),
  (7, 'absorption', 'Any interaction that removes a neutron, including capture and fission.'),
  (8, 'fission cross section', 'The cross section for neutron-induced fission.'),
  (9, 'neutron flux', 'Neutron density times speed, used so that reaction rate equals Sigma times flux.'),
  (10, 'reaction rate', 'The number of interactions per unit volume per unit time, R = Sigma phi.'),
  (11, 'mean free path', 'The average distance between interactions, 1 / Sigma_t.'),
  (12, '1/v absorber', 'A nuclide whose absorption cross section is inversely proportional to neutron speed.'),
  (13, 'resonance', 'A sharp peak in cross section at a particular neutron energy.'),
  (14, 'Doppler broadening', 'Widening of resonances as temperature rises, important for reactor feedback.')
) AS c(pos, front, back)
WHERE d.slug = 'nuc150';

-- =====================================================================
-- 3. Fission and Chain Reactions
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'fission'
CROSS JOIN (VALUES
  (0, 'nuclear fission', 'Splitting of a heavy nucleus into lighter fragments, releasing energy and neutrons.'),
  (1, 'fissile nuclide', 'A nuclide that can fission with thermal neutrons, such as U-235 or Pu-239.'),
  (2, 'fissionable nuclide', 'A nuclide that can fission, possibly only with fast neutrons, such as U-238.'),
  (3, 'fertile nuclide', 'A nuclide that can capture a neutron and become fissile, such as U-238 or Th-232.'),
  (4, 'fission fragment', 'One of the two main nuclei produced immediately after fission.'),
  (5, 'fission product', 'A nucleus produced by fission, often radioactive.'),
  (6, 'prompt neutron', 'A neutron emitted essentially immediately at fission.'),
  (7, 'delayed neutron', 'A neutron emitted later by a fission-product precursor, essential for reactor control.'),
  (8, 'delayed neutron fraction', 'beta, the fraction of fission neutrons that are delayed.'),
  (9, 'nu-bar', 'The average number of neutrons released per fission.'),
  (10, 'recoverable fission energy', 'About 200 MeV per fission, mostly kinetic energy of fragments.'),
  (11, 'chain reaction', 'A sequence in which neutrons from one fission induce further fissions.'),
  (12, 'multiplication factor', 'k, the ratio of neutrons in one generation to the previous generation.'),
  (13, 'criticality', 'The condition k = 1, when the chain reaction is steady.'),
  (14, 'supercritical', 'The condition k > 1, when neutron population and power rise.')
) AS c(pos, front, back)
WHERE d.slug = 'nuc150';

-- =====================================================================
-- 4. Moderation and Slowing Down
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'moderation'
CROSS JOIN (VALUES
  (0, 'moderator', 'A light material that slows neutrons by elastic collisions.'),
  (1, 'elastic scattering', 'A collision that conserves kinetic energy in the center-of-mass frame and can transfer energy to the target.'),
  (2, 'average logarithmic energy decrement', 'xi, the average loss in lethargy per collision.'),
  (3, 'lethargy', 'u = ln(E0 / E), a logarithmic measure of neutron slowing.'),
  (4, 'moderating ratio', 'xi Sigma_s / Sigma_a, a figure of merit for a moderator.'),
  (5, 'hydrogen moderation', 'Slowing by hydrogen, which can transfer a large fraction of neutron energy in one collision.'),
  (6, 'heavy water', 'D2O, a weakly absorbing moderator used in some reactors.'),
  (7, 'graphite', 'A carbon moderator used in several reactor types.'),
  (8, 'slowing-down density', 'The number of neutrons per unit volume per unit time slowing past a given energy.'),
  (9, 'Fermi age', 'A measure of the mean squared distance a neutron travels while slowing to a given energy.'),
  (10, 'resonance escape probability', 'p, the probability that a neutron slows through resonances without being captured.'),
  (11, 'thermal neutron', 'A neutron in thermal equilibrium with the surrounding medium, around 0.025 eV at room temperature.'),
  (12, 'thermalization', 'The process by which neutrons reach the thermal energy range.'),
  (13, 'Maxwellian spectrum', 'The thermal neutron energy distribution in a weakly absorbing moderator.'),
  (14, 'epithermal neutron', 'A neutron with energy above thermal and below the fast range.')
) AS c(pos, front, back)
WHERE d.slug = 'nuc150';

-- =====================================================================
-- 5. Neutron Diffusion
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'diffusion'
CROSS JOIN (VALUES
  (0, 'diffusion theory', 'An approximation that treats neutron transport as diffusion driven by flux gradients.'),
  (1, 'Fick law', 'Neutron current is proportional to the negative gradient of flux, J = -D grad phi.'),
  (2, 'diffusion coefficient', 'D, approximately 1 / (3 Sigma_tr) in simple diffusion theory.'),
  (3, 'transport cross section', 'A scattering-corrected cross section used in diffusion theory.'),
  (4, 'diffusion length', 'L = sqrt(D / Sigma_a), the characteristic distance a thermal neutron diffuses before absorption.'),
  (5, 'one-speed diffusion equation', 'D nabla squared phi - Sigma_a phi + S = 0 in steady state.'),
  (6, 'neutron current', 'The net flow of neutrons across a surface.'),
  (7, 'vacuum boundary', 'A boundary condition that neutrons leaving a surface do not return.'),
  (8, 'extrapolation distance', 'The distance beyond a surface where the extrapolated flux would vanish.'),
  (9, 'reflector', 'A surrounding material that scatters neutrons back into the core.'),
  (10, 'albedo', 'The probability that a neutron leaving a region is reflected back.'),
  (11, 'buckling', 'B squared, the eigenvalue of the Helmholtz equation for flux shape.'),
  (12, 'geometric buckling', 'Buckling set by core size and shape.'),
  (13, 'material buckling', 'Buckling set by material properties, equal to geometric buckling at criticality.'),
  (14, 'flux shape', 'The spatial distribution of neutron flux in a reactor, such as a cosine in a bare slab.')
) AS c(pos, front, back)
WHERE d.slug = 'nuc150';

-- =====================================================================
-- 6. Criticality and the Four-Factor Formula
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'criticality'
CROSS JOIN (VALUES
  (0, 'infinite multiplication factor', 'k_inf, the multiplication factor of an infinite lattice with no leakage.'),
  (1, 'effective multiplication factor', 'k_eff, the multiplication factor including leakage from a finite core.'),
  (2, 'four-factor formula', 'k_inf = eta f p epsilon.'),
  (3, 'reproduction factor', 'eta, fission neutrons produced per neutron absorbed in fuel.'),
  (4, 'thermal utilization', 'f, the fraction of thermal neutrons absorbed in fuel.'),
  (5, 'fast fission factor', 'epsilon, the increase in neutrons due to fast fission.'),
  (6, 'six-factor formula', 'k_eff = eta f p epsilon P_FNL P_TNL, including fast and thermal nonleakage.'),
  (7, 'fast nonleakage probability', 'The probability that a fast neutron does not leak before slowing down.'),
  (8, 'thermal nonleakage probability', 'The probability that a thermal neutron does not leak before absorption.'),
  (9, 'critical size', 'The core size at which k_eff = 1 for a given composition.'),
  (10, 'critical mass', 'The fuel mass corresponding to critical size for a given geometry and composition.'),
  (11, 'enrichment', 'The fraction of uranium that is U-235.'),
  (12, 'heterogeneous lattice', 'A core with discrete fuel rods in moderator, which improves resonance escape.'),
  (13, 'self-shielding', 'Depression of flux inside fuel or absorber, reducing effective absorption.'),
  (14, 'conversion ratio', 'Fissile atoms produced per fissile atom consumed.')
) AS c(pos, front, back)
WHERE d.slug = 'nuc150';

-- =====================================================================
-- 7. Reactor Kinetics and Dynamics
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'kinetics'
CROSS JOIN (VALUES
  (0, 'reactivity', 'rho = (k - 1) / k, a measure of departure from criticality.'),
  (1, 'pcm', 'A reactivity unit equal to 10^-5.'),
  (2, 'dollar', 'A reactivity unit equal to the delayed neutron fraction beta.'),
  (3, 'prompt critical', 'The condition rho = beta, where the reactor is critical on prompt neutrons alone.'),
  (4, 'point kinetics', 'A model that treats the reactor as a point, tracking neutron population and delayed precursors.'),
  (5, 'neutron generation time', 'Lambda, the average time between neutron birth and absorption or leakage.'),
  (6, 'precursor', 'A fission product that later emits a delayed neutron.'),
  (7, 'inhour equation', 'The relation between reactivity and the asymptotic reactor period.'),
  (8, 'reactor period', 'The time for power to change by a factor of e.'),
  (9, 'prompt jump', 'The rapid power change immediately after a reactivity insertion, before delayed neutrons fully respond.'),
  (10, 'scram', 'A rapid emergency shutdown by inserting control rods.'),
  (11, 'control rod', 'A movable neutron absorber used to regulate or shut down a reactor.'),
  (12, 'shutdown margin', 'The reactivity by which a reactor is subcritical with rods inserted.'),
  (13, 'source multiplication', 'The amplification of a neutron source in a subcritical reactor.'),
  (14, 'Rossi-alpha', 'A kinetics parameter describing the prompt decay or growth of the neutron population.')
) AS c(pos, front, back)
WHERE d.slug = 'nuc150';

-- =====================================================================
-- 8. Feedback, Poisons, and Burnup
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'feedback'
CROSS JOIN (VALUES
  (0, 'temperature coefficient of reactivity', 'The change in reactivity per degree of temperature change.'),
  (1, 'negative feedback', 'A reactivity decrease as power or temperature rises, which stabilizes the reactor.'),
  (2, 'fuel temperature coefficient', 'Feedback from fuel heating, often negative because of Doppler broadening.'),
  (3, 'moderator temperature coefficient', 'Feedback from moderator heating, which can be negative or positive depending on design.'),
  (4, 'void coefficient', 'Feedback from steam voids in the coolant or moderator.'),
  (5, 'xenon-135', 'A high-yield fission product with a huge thermal absorption cross section.'),
  (6, 'xenon poisoning', 'Reactivity loss from Xe-135 buildup during operation or after shutdown.'),
  (7, 'iodine pit', 'The post-shutdown xenon peak caused by iodine-135 decay.'),
  (8, 'samarium-149', 'A stable fission-product poison that builds up after operation.'),
  (9, 'burnable poison', 'An absorber loaded to compensate excess reactivity and deplete as fuel burns.'),
  (10, 'burnup', 'Energy extracted per unit mass of fuel, often in MWd/kg.'),
  (11, 'fuel depletion', 'Consumption of fissile material and buildup of fission products and actinides.'),
  (12, 'breeding', 'Producing more fissile material than is consumed.'),
  (13, 'plutonium production', 'Formation of Pu-239 after U-238 capture and two beta decays.'),
  (14, 'reactivity swing', 'The change in excess reactivity over a fuel cycle.')
) AS c(pos, front, back)
WHERE d.slug = 'nuc150';

-- =====================================================================
-- 9. Heat Removal and Reactor Types
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'heat'
CROSS JOIN (VALUES
  (0, 'volumetric heat generation', 'Heat produced per unit volume, proportional to fission rate.'),
  (1, 'power density', 'Reactor power per unit core volume.'),
  (2, 'linear heat rate', 'Power per unit length of a fuel rod.'),
  (3, 'hot channel', 'The coolant channel with the highest enthalpy rise or limiting thermal condition.'),
  (4, 'departure from nucleate boiling', 'A boiling crisis in which heat transfer deteriorates on a fuel surface.'),
  (5, 'decay heat', 'Heat from radioactive decay of fission products after shutdown.'),
  (6, 'residual heat removal', 'Systems that cool the core after shutdown when decay heat remains.'),
  (7, 'PWR', 'Pressurized water reactor: primary water stays liquid and transfers heat to a steam generator.'),
  (8, 'BWR', 'Boiling water reactor: water boils in the core and steam goes to the turbine.'),
  (9, 'CANDU', 'A heavy-water reactor that can use natural uranium and pressure tubes.'),
  (10, 'fast reactor', 'A reactor with little moderation, operating on a fast neutron spectrum.'),
  (11, 'coolant', 'The fluid that removes heat from the core.'),
  (12, 'cladding', 'The metal tube that contains fuel pellets and fission products.'),
  (13, 'fuel pellet', 'A ceramic uranium dioxide cylinder stacked inside cladding.'),
  (14, 'containment', 'The leak-tight structure that limits release of radioactivity in an accident.')
) AS c(pos, front, back)
WHERE d.slug = 'nuc150';

-- =====================================================================
-- 10. Safety, Shielding, and Radionuclide Production
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'safety'
CROSS JOIN (VALUES
  (0, 'defense in depth', 'Multiple independent barriers and systems that prevent or mitigate accidents.'),
  (1, 'reactivity insertion accident', 'An accident initiated by a sudden increase in reactivity.'),
  (2, 'loss-of-coolant accident', 'An accident in which coolant is lost from the primary system.'),
  (3, 'emergency core cooling', 'Systems that inject water to cool fuel after a loss-of-coolant accident.'),
  (4, 'shielding', 'Materials that attenuate neutrons and gamma rays to reduce dose.'),
  (5, 'half-value layer', 'The thickness of shield that reduces radiation intensity by half.'),
  (6, 'dose', 'Energy deposited by ionizing radiation in tissue.'),
  (7, 'ALARA', 'As low as reasonably achievable, a principle of radiation protection.'),
  (8, 'activation', 'Making a material radioactive by neutron capture.'),
  (9, 'radionuclide production', 'Making useful isotopes by irradiation in a reactor.'),
  (10, 'specific activity', 'Activity per unit mass of a radionuclide sample.'),
  (11, 'neutron radiography', 'Imaging that uses neutron attenuation, complementary to X-rays.'),
  (12, 'criticality safety', 'Practices that keep fissile material subcritical outside a reactor.'),
  (13, 'subcritical margin', 'The amount by which k_eff is kept below 1 in a storage or process system.'),
  (14, 'reactor siting', 'Choosing a plant location with attention to population, geology, and emergency planning.')
) AS c(pos, front, back)
WHERE d.slug = 'nuc150';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'nuc150';
