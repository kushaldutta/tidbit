-- Migration 131: AP Environmental Science full deck. Ecosystems, populations, resources, pollution, and global change.
-- Catalog class id hs-ap:ap_enviro:ap26, slug ap-enviro.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'hs-ap:ap_enviro:ap26',
  'high-school-ap',
  'AP Enviro',
  'AP Environmental Science',
  'ap26',
  'Science'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'hs-ap:ap_enviro:ap26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'hs-ap:ap_enviro:ap26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'ap-enviro',
  'AP Environmental Science',
  'Ecosystems, biodiversity, pollution, and sustainability',
  'hs-ap:ap_enviro:ap26',
  'system',
  true,
  '🌿',
  0
)
ON CONFLICT (slug) DO UPDATE SET
  title       = EXCLUDED.title,
  description = EXCLUDED.description,
  class_id    = EXCLUDED.class_id,
  cover_emoji = EXCLUDED.cover_emoji;

DELETE FROM public.saved_tidbits
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'ap-enviro');

DELETE FROM public.tidbits
WHERE category_id = 'ap-enviro';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-enviro');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-enviro');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('eco-env', 'The Living World: Ecosystems', 'Energy flow, cycles, and biomes', 0),
  ('bio-div', 'The Living World: Biodiversity', 'Species interactions, succession, and island biogeography', 1),
  ('pops', 'Populations', 'Growth, age structure, and human demography', 2),
  ('earth', 'Earth Systems and Resources', 'Geology, atmosphere, soils, and climate patterns', 3),
  ('land', 'Land and Water Use', 'Agriculture, forestry, mining, and fisheries', 4),
  ('energy-env', 'Energy Resources and Consumption', 'Fossil fuels, nuclear, and renewables', 5),
  ('pollution', 'Atmospheric Pollution', 'Smog, acid deposition, and indoor air', 6),
  ('water-waste', 'Aquatic Pollution and Solid Waste', 'Water quality, treatment, and waste management', 7),
  ('global', 'Global Change', 'Climate, ozone, and biodiversity loss', 8),
  ('sustain', 'Sustainability and Policy', 'Conservation, economics, and human health', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'ap-enviro'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. The Living World: Ecosystems
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'eco-env'
CROSS JOIN (VALUES
  (0, 'ecosystem', 'A community of organisms interacting with their physical environment.'),
  (1, 'producer', 'An organism that makes its own food, usually by photosynthesis.'),
  (2, 'consumer', 'An organism that obtains energy by eating other organisms.'),
  (3, 'decomposer', 'An organism that breaks down dead organic matter.'),
  (4, 'food web', 'Interconnected food chains in an ecosystem.'),
  (5, '10 percent rule', 'Roughly 10 percent of energy transfers from one trophic level to the next.'),
  (6, 'GPP', 'Gross primary productivity, the total energy captured by producers.'),
  (7, 'NPP', 'Net primary productivity, GPP minus producer respiration.'),
  (8, 'carbon cycle', 'Movement of carbon among atmosphere, organisms, oceans, and rocks.'),
  (9, 'nitrogen cycle', 'Movement of nitrogen through fixation, nitrification, assimilation, and denitrification.'),
  (10, 'phosphorus cycle', 'A sedimentary cycle with no significant atmospheric phase.'),
  (11, 'hydrologic cycle', 'The cycling of water by evaporation, condensation, precipitation, and runoff.'),
  (12, 'biome', 'A large region with characteristic climate and vegetation.'),
  (13, 'climatogram', 'A graph of monthly temperature and precipitation for a location.'),
  (14, 'estuary', 'A productive coastal zone where freshwater meets saltwater.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-enviro';

-- =====================================================================
-- 2. The Living World: Biodiversity
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'bio-div'
CROSS JOIN (VALUES
  (0, 'biodiversity', 'Variety of genes, species, and ecosystems.'),
  (1, 'species richness', 'The number of species in a community.'),
  (2, 'species evenness', 'How equally abundant the species in a community are.'),
  (3, 'ecosystem service', 'A benefit people obtain from ecosystems, such as pollination or water filtration.'),
  (4, 'provisioning service', 'A product obtained from ecosystems, such as food or timber.'),
  (5, 'regulating service', 'A benefit from ecosystem processes, such as climate regulation.'),
  (6, 'cultural service', 'A nonmaterial benefit, such as recreation or spiritual value.'),
  (7, 'supporting service', 'A process that enables other services, such as nutrient cycling.'),
  (8, 'ecological succession', 'Gradual change in community composition over time.'),
  (9, 'primary succession', 'Succession on newly exposed substrate with no soil.'),
  (10, 'secondary succession', 'Succession after a disturbance that leaves soil in place.'),
  (11, 'pioneer species', 'Early colonizers such as lichens or grasses.'),
  (12, 'island biogeography', 'Species richness on islands depends on island size and distance from the mainland.'),
  (13, 'habitat fragmentation', 'Breaking habitat into smaller, isolated patches.'),
  (14, 'specialist species', 'A species with a narrow niche that is often vulnerable to change.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-enviro';

-- =====================================================================
-- 3. Populations
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'pops'
CROSS JOIN (VALUES
  (0, 'population density', 'Number of individuals per unit area.'),
  (1, 'biotic potential', 'Maximum reproductive rate of a population under ideal conditions.'),
  (2, 'r-selected species', 'Species with many offspring, little parental care, and boom-bust dynamics.'),
  (3, 'K-selected species', 'Species with few offspring, high parental care, and populations near K.'),
  (4, 'survivorship curve', 'A graph of survival versus age.'),
  (5, 'type I survivorship', 'High survival until old age, typical of many large mammals.'),
  (6, 'type III survivorship', 'High early mortality, typical of many fish and plants.'),
  (7, 'crude birth rate', 'Births per 1000 people per year.'),
  (8, 'total fertility rate', 'Average number of children a woman would have over her lifetime.'),
  (9, 'replacement-level fertility', 'The TFR needed to keep population size stable, about 2.1 in many countries.'),
  (10, 'infant mortality rate', 'Deaths of infants under age 1 per 1000 live births.'),
  (11, 'age-structure diagram', 'A graph of population by age and sex.'),
  (12, 'demographic transition', 'A model of falling death rates followed by falling birth rates as a country develops.'),
  (13, 'rule of 70', 'Doubling time in years is about 70 divided by the percent growth rate.'),
  (14, 'Malthusian idea', 'Population can grow faster than food supply unless checked.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-enviro';

-- =====================================================================
-- 4. Earth Systems and Resources
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'earth'
CROSS JOIN (VALUES
  (0, 'plate tectonics', 'Movement of lithospheric plates that causes earthquakes, volcanoes, and mountain building.'),
  (1, 'convergent boundary', 'A boundary where plates collide.'),
  (2, 'divergent boundary', 'A boundary where plates move apart.'),
  (3, 'transform boundary', 'A boundary where plates slide past each other.'),
  (4, 'soil horizon', 'A layer of soil with distinct properties, such as O, A, B, and C.'),
  (5, 'humus', 'Decomposed organic matter in soil.'),
  (6, 'porosity', 'The fraction of soil volume that is pore space.'),
  (7, 'permeability', 'How easily water moves through soil or rock.'),
  (8, 'troposphere', 'The lowest atmospheric layer, where weather occurs.'),
  (9, 'stratosphere', 'The layer above the troposphere that contains the ozone layer.'),
  (10, 'Coriolis effect', 'Deflection of moving air and water due to Earth''s rotation.'),
  (11, 'rain shadow', 'A dry region on the leeward side of a mountain range.'),
  (12, 'El Nino', 'A periodic warming of the eastern tropical Pacific that shifts global weather.'),
  (13, 'watershed', 'Land area that drains to a common water body.'),
  (14, 'aquifer', 'An underground layer that stores and transmits groundwater.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-enviro';

-- =====================================================================
-- 5. Land and Water Use
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'land'
CROSS JOIN (VALUES
  (0, 'tragedy of the commons', 'Overuse of a shared resource when individuals act in self-interest.'),
  (1, 'clear-cutting', 'Removing all trees in an area, which can increase erosion and runoff.'),
  (2, 'selective cutting', 'Removing some trees while leaving others, reducing habitat damage.'),
  (3, 'Green Revolution', 'Mid-20th-century spread of high-yield crops, irrigation, and fertilizers.'),
  (4, 'monoculture', 'Growing a single crop over a large area.'),
  (5, 'GM crop', 'A crop whose DNA has been altered using genetic engineering.'),
  (6, 'integrated pest management', 'A combination of biological, cultural, and chemical pest controls.'),
  (7, 'CAFO', 'A concentrated animal feeding operation with high animal density.'),
  (8, 'overgrazing', 'Livestock consuming vegetation faster than it can recover.'),
  (9, 'desertification', 'Degradation of drylands into desert-like conditions.'),
  (10, 'surface mining', 'Removing overburden to extract resources near the surface.'),
  (11, 'subsurface mining', 'Extracting resources through shafts and tunnels.'),
  (12, 'urban sprawl', 'Low-density expansion of cities into surrounding land.'),
  (13, 'impervious surface', 'A surface such as pavement that water cannot soak through.'),
  (14, 'aquaculture', 'Farming aquatic organisms.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-enviro';

-- =====================================================================
-- 6. Energy Resources and Consumption
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'energy-env'
CROSS JOIN (VALUES
  (0, 'fossil fuel', 'Coal, oil, or natural gas formed from ancient organic matter.'),
  (1, 'coal', 'A solid fossil fuel that is abundant but produces high CO2 and pollutants when burned.'),
  (2, 'petroleum', 'Liquid fossil fuel refined into gasoline, diesel, and other products.'),
  (3, 'natural gas', 'A fossil fuel, mostly methane, that burns cleaner than coal.'),
  (4, 'fracking', 'Hydraulic fracturing used to extract oil or gas from shale.'),
  (5, 'nuclear fission', 'Splitting heavy nuclei to release energy for electricity.'),
  (6, 'radioactive waste', 'Spent fuel and other materials that remain hazardous for long periods.'),
  (7, 'biomass energy', 'Energy from burning or converting plant or animal material.'),
  (8, 'photovoltaic cell', 'A device that converts sunlight directly into electricity.'),
  (9, 'concentrated solar', 'Mirrors that focus sunlight to heat a fluid and generate power.'),
  (10, 'wind turbine', 'A machine that converts kinetic energy of wind into electricity.'),
  (11, 'hydroelectric power', 'Electricity generated from flowing or falling water.'),
  (12, 'geothermal energy', 'Heat from Earth''s interior used for heating or electricity.'),
  (13, 'hydrogen fuel cell', 'A device that combines hydrogen and oxygen to produce electricity and water.'),
  (14, 'energy conservation', 'Using less energy through efficiency and behavior change.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-enviro';

-- =====================================================================
-- 7. Atmospheric Pollution
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'pollution'
CROSS JOIN (VALUES
  (0, 'primary pollutant', 'A pollutant emitted directly from a source.'),
  (1, 'secondary pollutant', 'A pollutant formed by reactions of primary pollutants in the atmosphere.'),
  (2, 'photochemical smog', 'A mix of ozone and other oxidants formed from NOx and VOCs in sunlight.'),
  (3, 'NOx', 'Nitrogen oxides that contribute to smog and acid rain.'),
  (4, 'VOC', 'Volatile organic compound that can form smog and harm health.'),
  (5, 'tropospheric ozone', 'A harmful secondary pollutant at ground level.'),
  (6, 'industrial smog', 'Sulfur-rich smog from burning coal.'),
  (7, 'thermal inversion', 'A warm air layer trapping cooler air and pollutants near the ground.'),
  (8, 'acid deposition', 'Acid rain, snow, or dry particles formed from SO2 and NOx.'),
  (9, 'scrubber', 'A device that removes pollutants from industrial exhaust.'),
  (10, 'catalytic converter', 'A vehicle device that converts CO, NOx, and hydrocarbons into less harmful gases.'),
  (11, 'particulate matter', 'Tiny solid or liquid particles that can enter the lungs.'),
  (12, 'asbestos', 'A fibrous mineral that can cause lung disease when inhaled.'),
  (13, 'radon', 'A radioactive gas that can accumulate indoors and increase lung cancer risk.'),
  (14, 'Clean Air Act', 'A U.S. law that sets standards for ambient air pollutants.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-enviro';

-- =====================================================================
-- 8. Aquatic Pollution and Solid Waste
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'water-waste'
CROSS JOIN (VALUES
  (0, 'point source', 'Pollution from a single identifiable location, such as a pipe.'),
  (1, 'nonpoint source', 'Pollution from a broad area, such as agricultural runoff.'),
  (2, 'eutrophication', 'Nutrient enrichment that can cause algal blooms and oxygen depletion.'),
  (3, 'dead zone', 'A hypoxic area where dissolved oxygen is too low for most marine life.'),
  (4, 'BOD', 'Biochemical oxygen demand, a measure of organic pollution.'),
  (5, 'dissolved oxygen', 'Oxygen available in water for aquatic organisms.'),
  (6, 'thermal pollution', 'Harm from heated water discharged into a water body.'),
  (7, 'sediment pollution', 'Excess soil particles that cloud water and smother habitats.'),
  (8, 'primary sewage treatment', 'Physical removal of solids from wastewater.'),
  (9, 'secondary sewage treatment', 'Biological breakdown of organic matter in wastewater.'),
  (10, 'tertiary treatment', 'Advanced removal of nutrients and remaining contaminants.'),
  (11, 'landfill', 'A lined site where solid waste is buried.'),
  (12, 'leachate', 'Liquid that percolates through waste and can contaminate groundwater.'),
  (13, 'incineration', 'Burning waste to reduce volume, which can produce ash and air pollutants.'),
  (14, 'e-waste', 'Discarded electronics that may contain toxic metals.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-enviro';

-- =====================================================================
-- 9. Global Change
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'global'
CROSS JOIN (VALUES
  (0, 'greenhouse effect', 'Trapping of infrared radiation by atmospheric gases that warms Earth.'),
  (1, 'greenhouse gas', 'A gas such as CO2, methane, or water vapor that absorbs infrared radiation.'),
  (2, 'global warming potential', 'A measure of how much a gas warms the planet relative to CO2.'),
  (3, 'anthropogenic climate change', 'Climate change driven by human activities, especially fossil-fuel emissions.'),
  (4, 'ocean acidification', 'Decrease in ocean pH as seawater absorbs CO2.'),
  (5, 'coral bleaching', 'Loss of symbiotic algae by corals under stress, often from warming.'),
  (6, 'sea-level rise', 'Increase in ocean height from thermal expansion and melting ice.'),
  (7, 'stratospheric ozone depletion', 'Thinning of the ozone layer, historically driven by CFCs.'),
  (8, 'Montreal Protocol', 'An international agreement to phase out ozone-depleting substances.'),
  (9, 'invasive species', 'A nonnative species that spreads and harms ecosystems or economies.'),
  (10, 'endangered species', 'A species at high risk of extinction.'),
  (11, 'HIPPCO', 'Habitat loss, invasive species, population growth, pollution, climate change, and overharvesting.'),
  (12, 'Endangered Species Act', 'A U.S. law that protects listed species and their habitats.'),
  (13, 'CITES', 'An international treaty regulating trade in threatened species.'),
  (14, 'positive feedback in climate', 'A process that amplifies warming, such as ice-albedo loss.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-enviro';

-- =====================================================================
-- 10. Sustainability and Policy
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'sustain'
CROSS JOIN (VALUES
  (0, 'sustainability', 'Meeting present needs without compromising future generations.'),
  (1, 'ecological footprint', 'The land and water area needed to support a person''s resource use and waste.'),
  (2, 'maximum sustainable yield', 'The largest harvest that can be taken without depleting a renewable resource.'),
  (3, 'external cost', 'A cost of production or consumption borne by third parties, such as pollution damage.'),
  (4, 'mitigation', 'Reducing the severity of a problem, such as cutting greenhouse-gas emissions.'),
  (5, 'adaptation to climate change', 'Adjusting systems to reduce harm from climate impacts already underway.'),
  (6, 'precautionary principle', 'Taking protective action when harm is possible even if science is incomplete.'),
  (7, 'dose-response curve', 'A graph relating the amount of a toxin to its effect.'),
  (8, 'LD50', 'The dose that kills 50 percent of a test population.'),
  (9, 'bioaccumulation', 'Buildup of a toxin in an organism over time.'),
  (10, 'biomagnification', 'Increasing toxin concentration at higher trophic levels.'),
  (11, 'endocrine disruptor', 'A chemical that interferes with hormone signaling.'),
  (12, 'infectious disease', 'Illness caused by a pathogen such as a virus, bacterium, or parasite.'),
  (13, 'vector', 'An organism that transmits a pathogen, such as a mosquito.'),
  (14, 'environmental justice', 'Fair treatment of all people in environmental decision-making and protection.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-enviro';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'ap-enviro';
