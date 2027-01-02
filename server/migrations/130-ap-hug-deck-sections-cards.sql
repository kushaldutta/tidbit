-- Migration 130: AP Human Geography full deck. Spatial thinking, population, culture, politics, agriculture, cities, and development.
-- Catalog class id hs-ap:ap_hug:ap26, slug ap-hug.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'hs-ap:ap_hug:ap26',
  'high-school-ap',
  'AP Human Geo',
  'AP Human Geography',
  'ap26',
  'Geography'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'hs-ap:ap_hug:ap26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'hs-ap:ap_hug:ap26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'ap-hug',
  'AP Human Geography',
  'Population, culture, political organization, and land use',
  'hs-ap:ap_hug:ap26',
  'system',
  true,
  '🌎',
  0
)
ON CONFLICT (slug) DO UPDATE SET
  title       = EXCLUDED.title,
  description = EXCLUDED.description,
  class_id    = EXCLUDED.class_id,
  cover_emoji = EXCLUDED.cover_emoji;

DELETE FROM public.saved_tidbits
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'ap-hug');

DELETE FROM public.tidbits
WHERE category_id = 'ap-hug';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-hug');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-hug');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('thinking', 'Thinking Geographically', 'Maps, scale, and spatial concepts', 0),
  ('pop', 'Population and Migration', 'Distribution, growth, and movement', 1),
  ('culture', 'Cultural Patterns and Processes', 'Language, religion, ethnicity, and diffusion', 2),
  ('political', 'Political Patterns and Processes', 'States, boundaries, and geopolitics', 3),
  ('agri', 'Agriculture and Rural Land Use', 'Origins, practices, and food systems', 4),
  ('cities', 'Cities and Urban Land Use', 'Urbanization, models, and urban challenges', 5),
  ('develop', 'Industrialization and Economic Development', 'Sectors, models, and global inequality', 6),
  ('spatial-int', 'Spatial Interaction and Globalization', 'Distance decay, networks, and cultural change', 7),
  ('env-geo', 'Human-Environment Interaction', 'Resources, hazards, and sustainability', 8),
  ('hug-skills', 'Geographic Skills and Models', 'Scale of analysis, data, and FRQ reasoning', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'ap-hug'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Thinking Geographically
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'thinking'
CROSS JOIN (VALUES
  (0, 'geography', 'The study of where things are and why they are there.'),
  (1, 'map', 'A two-dimensional representation of Earth''s surface.'),
  (2, 'scale', 'The relationship between map distance and Earth distance, or the level of analysis.'),
  (3, 'projection', 'A method of transferring the spherical Earth onto a flat map, which always distorts something.'),
  (4, 'Mercator projection', 'A projection that preserves direction but distorts size at high latitudes.'),
  (5, 'GIS', 'A geographic information system that layers spatial data.'),
  (6, 'remote sensing', 'Collecting Earth data from satellites or aircraft.'),
  (7, 'GPS', 'A satellite system that determines location.'),
  (8, 'absolute location', 'A precise position, often given by latitude and longitude.'),
  (9, 'relative location', 'Position described in relation to other places.'),
  (10, 'place', 'The unique physical and human characteristics of a location.'),
  (11, 'region', 'An area defined by shared characteristics.'),
  (12, 'formal region', 'A region with a unifying measurable trait, such as a climate zone.'),
  (13, 'functional region', 'A region organized around a node, such as a metropolitan commuting area.'),
  (14, 'vernacular region', 'A region defined by people''s perceptions, such as the South.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-hug';

-- =====================================================================
-- 2. Population and Migration
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'pop'
CROSS JOIN (VALUES
  (0, 'population distribution', 'Where people live across Earth''s surface.'),
  (1, 'ecumene', 'The portion of Earth permanently inhabited by humans.'),
  (2, 'arithmetic density', 'Total population divided by total land area.'),
  (3, 'physiological density', 'Population divided by arable land.'),
  (4, 'agricultural density', 'Farmers divided by arable land.'),
  (5, 'crude birth rate', 'Live births per 1000 people per year.'),
  (6, 'crude death rate', 'Deaths per 1000 people per year.'),
  (7, 'natural increase rate', 'CBR minus CDR, excluding migration.'),
  (8, 'total fertility rate', 'Average number of children a woman would have.'),
  (9, 'infant mortality rate', 'Deaths of infants under 1 per 1000 live births.'),
  (10, 'demographic transition model', 'A model of changing birth and death rates as countries develop.'),
  (11, 'population pyramid', 'A graph of population by age and sex.'),
  (12, 'Malthus', 'A thinker who argued population could outgrow food supply.'),
  (13, 'migration', 'A permanent or semi-permanent move to a new location.'),
  (14, 'push and pull factors', 'Reasons people leave a place and reasons they are attracted to a destination.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-hug';

-- =====================================================================
-- 3. Cultural Patterns and Processes
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'culture'
CROSS JOIN (VALUES
  (0, 'culture', 'The shared beliefs, practices, and material traits of a group.'),
  (1, 'folk culture', 'Culture traditionally practiced by small, homogeneous groups.'),
  (2, 'popular culture', 'Culture found in large, heterogeneous societies and spread rapidly.'),
  (3, 'cultural landscape', 'The visible imprint of human activity on the land.'),
  (4, 'relocation diffusion', 'Spread of a trait by physical movement of people.'),
  (5, 'expansion diffusion', 'Spread of a trait while remaining strong at the hearth.'),
  (6, 'contagious diffusion', 'Rapid, widespread diffusion like a wave.'),
  (7, 'hierarchical diffusion', 'Spread from important people or places to others.'),
  (8, 'stimulus diffusion', 'Spread of an underlying idea even if the specific trait changes.'),
  (9, 'language family', 'A group of related languages with a common ancestor.'),
  (10, 'lingua franca', 'A language used for communication among speakers of different languages.'),
  (11, 'universalizing religion', 'A religion that seeks converts globally, such as Christianity or Islam.'),
  (12, 'ethnic religion', 'A religion closely tied to a particular people and place, such as Hinduism.'),
  (13, 'ethnicity', 'Identity based on shared cultural heritage.'),
  (14, 'race as social construct', 'A categorization of people based on perceived physical differences, shaped by society.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-hug';

-- =====================================================================
-- 4. Political Patterns and Processes
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'political'
CROSS JOIN (VALUES
  (0, 'state', 'A politically organized territory with a permanent population, government, and sovereignty.'),
  (1, 'nation', 'A group with a shared culture and identity, often seeking self-rule.'),
  (2, 'nation-state', 'A state whose territory corresponds to a nation.'),
  (3, 'stateless nation', 'A nation without its own sovereign state, such as the Kurds.'),
  (4, 'sovereignty', 'Supreme authority over a territory.'),
  (5, 'self-determination', 'The right of a people to choose their political status.'),
  (6, 'colonialism', 'Control of a territory and its people by an outside power.'),
  (7, 'boundary', 'A line marking the limits of a state''s territory.'),
  (8, 'geometric boundary', 'A boundary drawn along latitude, longitude, or straight lines.'),
  (9, 'antecedent boundary', 'A boundary drawn before major settlement.'),
  (10, 'subsequent boundary', 'A boundary drawn after settlement, often reflecting cultural patterns.'),
  (11, 'gerrymandering geo', 'Drawing electoral districts to favor a party or group.'),
  (12, 'unitary state', 'A state in which power is concentrated in the central government.'),
  (13, 'federal state', 'A state in which power is shared between central and regional governments.'),
  (14, 'supranational organization', 'An organization of states that yields some sovereignty, such as the EU.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-hug';

-- =====================================================================
-- 5. Agriculture and Rural Land Use
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'agri'
CROSS JOIN (VALUES
  (0, 'agriculture', 'Deliberate modification of Earth''s surface to raise crops or livestock.'),
  (1, 'First Agricultural Revolution', 'The Neolithic shift from hunting and gathering to farming.'),
  (2, 'Second Agricultural Revolution', 'Improvements in tools, crop rotation, and enclosure that raised yields.'),
  (3, 'Green Revolution', '20th-century high-yield seeds, fertilizers, and irrigation.'),
  (4, 'subsistence agriculture', 'Farming primarily to feed the farmer''s household.'),
  (5, 'commercial agriculture', 'Farming primarily for sale.'),
  (6, 'shifting cultivation', 'Clearing land, farming it briefly, then moving on.'),
  (7, 'pastoral nomadism', 'Herding animals and moving with them in dry regions.'),
  (8, 'intensive subsistence', 'High labor input on small plots, common in wet-rice regions.'),
  (9, 'plantation', 'A large commercial farm specializing in one cash crop, historically in tropical colonies.'),
  (10, 'agribusiness', 'Large-scale commercial agriculture integrated with processing and marketing.'),
  (11, 'Von Thunen model', 'A model of agricultural land use in rings around a market city.'),
  (12, 'organic farming', 'Farming without synthetic pesticides or fertilizers.'),
  (13, 'food desert', 'An area with limited access to affordable healthy food.'),
  (14, 'genetically modified organism', 'An organism whose DNA has been altered using biotechnology.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-hug';

-- =====================================================================
-- 6. Cities and Urban Land Use
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'cities'
CROSS JOIN (VALUES
  (0, 'urbanization', 'The growth of cities and the share of people living in them.'),
  (1, 'urban hierarchy', 'A ranking of settlements from hamlet to megalopolis by size and services.'),
  (2, 'rank-size rule', 'The nth largest city is about 1/n the size of the largest city.'),
  (3, 'primate city', 'A city more than twice as large as the next largest city in a country.'),
  (4, 'central place theory', 'Christaller''s model of settlements as market centers serving surrounding areas.'),
  (5, 'threshold', 'The minimum market needed to support a service.'),
  (6, 'range', 'The maximum distance people will travel for a service.'),
  (7, 'concentric zone model', 'Burgess''s model of urban rings around a CBD.'),
  (8, 'sector model', 'Hoyt''s model of urban sectors along transportation corridors.'),
  (9, 'multiple nuclei model', 'Harris and Ullman''s model of cities with several centers.'),
  (10, 'galactic city model', 'A model of decentralized edge cities and suburban nodes.'),
  (11, 'CBD', 'The central business district, often the commercial core.'),
  (12, 'gentrification', 'Renovation of older urban neighborhoods that often raises costs and displaces residents.'),
  (13, 'suburbanization', 'Movement of people and activities from the central city to suburbs.'),
  (14, 'sprawl', 'Low-density, automobile-oriented urban expansion.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-hug';

-- =====================================================================
-- 7. Industrialization and Economic Development
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'develop'
CROSS JOIN (VALUES
  (0, 'development', 'Improvement in material conditions and quality of life.'),
  (1, 'HDI', 'Human Development Index, combining income, education, and life expectancy.'),
  (2, 'GDP per capita', 'Economic output per person.'),
  (3, 'primary sector', 'Extractive activities such as farming, fishing, and mining.'),
  (4, 'secondary sector', 'Manufacturing and construction.'),
  (5, 'tertiary sector', 'Services such as retail, education, and health care.'),
  (6, 'quaternary sector', 'Knowledge and information services.'),
  (7, 'Rostow stages', 'A modernization model of traditional society through high mass consumption.'),
  (8, 'Wallerstein world-systems', 'A model of core, semi-periphery, and periphery in the global economy.'),
  (9, 'dependency theory', 'The idea that poorer countries remain dependent on richer ones.'),
  (10, 'core country', 'A wealthy, technologically advanced country that dominates the world economy.'),
  (11, 'periphery country', 'A less developed country that supplies raw materials and cheap labor.'),
  (12, 'industrial location', 'Where factories locate, influenced by labor, markets, materials, and transport.'),
  (13, 'Weber least-cost theory', 'A model locating industry to minimize transportation and labor costs.'),
  (14, 'maquiladora', 'A factory in Mexico near the U.S. border using lower-cost labor.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-hug';

-- =====================================================================
-- 8. Spatial Interaction and Globalization
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'spatial-int'
CROSS JOIN (VALUES
  (0, 'spatial interaction', 'Movement of people, goods, or ideas between places.'),
  (1, 'distance decay', 'Interaction decreases as distance increases.'),
  (2, 'friction of distance', 'The inhibiting effect of distance on interaction.'),
  (3, 'time-space compression', 'The sense that distant places feel closer because of technology.'),
  (4, 'gravity model', 'Interaction is greater between larger and closer places.'),
  (5, 'network', 'A set of interconnected nodes and links, such as airline routes.'),
  (6, 'globalization', 'Increasing worldwide integration of economies, cultures, and politics.'),
  (7, 'transnational corporation', 'A company that operates in multiple countries.'),
  (8, 'outsourcing geo', 'Hiring an outside firm, often abroad, to perform a business function.'),
  (9, 'special economic zone', 'An area with different business laws to attract investment.'),
  (10, 'cultural homogenization', 'Places becoming more similar as popular culture spreads.'),
  (11, 'glocalization', 'Adapting a global product or idea to local culture.'),
  (12, 'sustainable development', 'Development that meets present needs without compromising the future.'),
  (13, 'ecotourism', 'Tourism that aims to conserve environments and benefit local communities.'),
  (14, 'digital divide geo', 'Unequal access to information technology across places and groups.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-hug';

-- =====================================================================
-- 9. Human-Environment Interaction
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'env-geo'
CROSS JOIN (VALUES
  (0, 'environmental determinism', 'The outdated idea that environment strictly determines culture.'),
  (1, 'possibilism', 'The view that environment limits options but people choose among them.'),
  (2, 'cultural ecology', 'The study of human-environment relationships.'),
  (3, 'renewable resource', 'A resource that can be replenished, such as timber if managed well.'),
  (4, 'nonrenewable resource', 'A resource used faster than it forms, such as petroleum.'),
  (5, 'carrying capacity geo', 'The maximum population an environment can support.'),
  (6, 'overpopulation', 'A situation in which population exceeds carrying capacity.'),
  (7, 'deforestation geo', 'Clearing forests, often for agriculture or settlement.'),
  (8, 'desertification geo', 'Degradation of drylands into desert-like conditions.'),
  (9, 'water stress', 'Demand for water exceeding available supply.'),
  (10, 'air pollution geo', 'Harmful substances in the atmosphere from industry, vehicles, and other sources.'),
  (11, 'climate change geo', 'Long-term shifts in temperature and weather patterns.'),
  (12, 'natural hazard', 'A natural event such as an earthquake or flood that can harm people.'),
  (13, 'vulnerability', 'The degree to which a population is susceptible to harm from a hazard.'),
  (14, 'sustainable city', 'An urban area designed to reduce environmental impact and improve livability.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-hug';

-- =====================================================================
-- 10. Geographic Skills and Models
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'hug-skills'
CROSS JOIN (VALUES
  (0, 'scale of analysis', 'The level at which data are examined, such as local, national, or global.'),
  (1, 'local-global continuum', 'A pattern visible at one scale may look different at another scale.'),
  (2, 'census', 'An official count of population and related characteristics.'),
  (3, 'choropleth map', 'A map that shades areas by the value of a variable.'),
  (4, 'isoline map', 'A map with lines connecting points of equal value.'),
  (5, 'cartogram', 'A map that distorts area to show the value of a variable.'),
  (6, 'dot distribution map', 'A map using dots to show the location of a phenomenon.'),
  (7, 'qualitative data', 'Descriptive, non-numerical information.'),
  (8, 'quantitative data', 'Numerical information.'),
  (9, 'spatial pattern', 'The arrangement of a phenomenon across space, such as clustered or dispersed.'),
  (10, 'clustered pattern', 'Objects grouped close together.'),
  (11, 'dispersed pattern', 'Objects spread far apart.'),
  (12, 'model limitation geo', 'A simplified representation that omits real-world complexity.'),
  (13, 'stimulus interpretation', 'Reading a map, graph, or image to support a geographic claim.'),
  (14, 'comparative analysis', 'Explaining similarities and differences between places or regions.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-hug';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'ap-hug';
