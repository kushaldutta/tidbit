-- Migration 121: AP World History full deck. Global interactions from 1200 to the present, including states, trade, culture, and industrialization.
-- Catalog class id hs-ap:ap_wh:ap26, slug ap-world.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'hs-ap:ap_wh:ap26',
  'high-school-ap',
  'AP World History',
  'AP World History: Modern',
  'ap26',
  'History'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'hs-ap:ap_wh:ap26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'hs-ap:ap_wh:ap26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'ap-world',
  'AP World History',
  'Global history from 1200 CE to the present',
  'hs-ap:ap_wh:ap26',
  'system',
  true,
  '📜',
  0
)
ON CONFLICT (slug) DO UPDATE SET
  title       = EXCLUDED.title,
  description = EXCLUDED.description,
  class_id    = EXCLUDED.class_id,
  cover_emoji = EXCLUDED.cover_emoji;

DELETE FROM public.saved_tidbits
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'ap-world');

DELETE FROM public.tidbits
WHERE category_id = 'ap-world';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-world');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-world');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('1200-1450', 'The Global Tapestry, 1200-1450', 'States, religions, and networks before 1450', 0),
  ('networks', 'Networks of Exchange after 1200', 'Trade routes, travelers, and cultural diffusion', 1),
  ('land-empires', 'Land-Based Empires, 1450-1750', 'Gunpowder empires and state consolidation', 2),
  ('maritime', 'Transoceanic Interconnections', 'Exploration, empires, and the Columbian Exchange', 3),
  ('revolutions', 'Revolutions, 1750-1900', 'Enlightenment, Atlantic revolutions, and nationalism', 4),
  ('industry', 'Industrialization, 1750-1900', 'Factories, capitalism, and social change', 5),
  ('imperialism', 'Imperialism and Migration', 'New imperialism, resistance, and global labor', 6),
  ('world-wars', 'Global Conflict, 1900-1945', 'World wars, revolution, and mass violence', 7),
  ('cold-decol', 'Cold War and Decolonization', 'Superpower rivalry and independence movements', 8),
  ('globalization', 'Globalization since 1900', 'Technology, economy, environment, and culture', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'ap-world'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. The Global Tapestry, 1200-1450
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = '1200-1450'
CROSS JOIN (VALUES
  (0, 'Song Dynasty', 'A Chinese dynasty known for commercialization, gunpowder, and civil-service exams.'),
  (1, 'foot binding', 'A practice among elite Chinese women that signaled status and restricted mobility.'),
  (2, 'Dar al-Islam', 'The lands under Muslim rule, linked by faith, trade, and scholarship.'),
  (3, 'Abbasid decline', 'Fragmentation of the caliphate even as Islamic culture continued to spread.'),
  (4, 'Sufism', 'A mystical Islamic tradition that aided conversion in many regions.'),
  (5, 'Delhi Sultanate', 'A Muslim state in northern India that interacted with Hindu society.'),
  (6, 'Bhakti movement', 'A Hindu devotional tradition that emphasized personal devotion.'),
  (7, 'Mali Empire', 'A West African empire enriched by gold and salt trade; Mansa Musa was a famous ruler.'),
  (8, 'Swahili city-states', 'East African coastal trading cities linking Africa to the Indian Ocean.'),
  (9, 'Great Zimbabwe', 'A southern African stone-built state tied to gold trade.'),
  (10, 'Aztec Empire', 'A Mesoamerican empire based at Tenochtitlan with tribute and chinampa agriculture.'),
  (11, 'Inca Empire', 'An Andean empire using mit''a labor, roads, and quipu records.'),
  (12, 'feudalism in Europe', 'A decentralized system of lords, vassals, and serfs.'),
  (13, 'Crusades', 'Christian military campaigns that increased European contact with the Islamic world.'),
  (14, 'Silk Roads', 'Overland Eurasian trade routes that carried goods, ideas, and disease.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-world';

-- =====================================================================
-- 2. Networks of Exchange after 1200
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'networks'
CROSS JOIN (VALUES
  (0, 'Indian Ocean trade', 'Maritime commerce linking East Africa, the Middle East, South Asia, and East Asia.'),
  (1, 'monsoon winds', 'Seasonal winds that structured Indian Ocean sailing schedules.'),
  (2, 'trans-Saharan trade', 'Camel caravan trade in gold, salt, and enslaved people across the Sahara.'),
  (3, 'caravanserai', 'Roadside inns that supported Silk Road merchants.'),
  (4, 'Pax Mongolica', 'Relative stability under Mongol rule that facilitated Eurasian exchange.'),
  (5, 'Genghis Khan', 'The founder of the Mongol Empire.'),
  (6, 'Yuan Dynasty', 'The Mongol dynasty in China founded by Kublai Khan.'),
  (7, 'Ibn Battuta', 'A 14th-century Muslim traveler who described Dar al-Islam and beyond.'),
  (8, 'Marco Polo', 'A Venetian merchant whose travels publicized East Asia in Europe.'),
  (9, 'Zheng He', 'A Ming admiral who led large Indian Ocean voyages.'),
  (10, 'bubonic plague', 'A pandemic that spread along trade routes in the 14th century.'),
  (11, 'diasporic merchant community', 'Settlers living abroad who facilitated trade, such as Arab or Chinese merchants.'),
  (12, 'champa rice', 'A drought-resistant rice that boosted Chinese agriculture.'),
  (13, 'lateen sail', 'A triangular sail that improved maneuverability.'),
  (14, 'astrolabe', 'An instrument used to determine latitude from stars.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-world';

-- =====================================================================
-- 3. Land-Based Empires, 1450-1750
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'land-empires'
CROSS JOIN (VALUES
  (0, 'gunpowder empire', 'A state that used firearms and cannons to expand and centralize, such as the Ottomans.'),
  (1, 'Ottoman Empire', 'A Muslim empire centered in Anatolia that conquered Constantinople in 1453.'),
  (2, 'devshirme', 'An Ottoman levy of Christian boys trained for military or administrative service.'),
  (3, 'janissaries', 'Elite Ottoman infantry, originally recruited through the devshirme.'),
  (4, 'Safavid Empire', 'A Persian empire that established Twelver Shiism as the state religion.'),
  (5, 'Mughal Empire', 'A Muslim dynasty ruling much of India, known for Akbar''s relative tolerance.'),
  (6, 'Akbar', 'A Mughal emperor who expanded the empire and patronized cultural synthesis.'),
  (7, 'Taj Mahal', 'A Mughal mausoleum built by Shah Jahan.'),
  (8, 'Ming Dynasty', 'The Chinese dynasty that restored Han rule after the Yuan and sponsored Zheng He''s voyages.'),
  (9, 'Qing Dynasty', 'The Manchu dynasty that ruled China from 1644 to 1912.'),
  (10, 'Manchu', 'The people who founded the Qing and required the queue hairstyle.'),
  (11, 'Russian expansion', 'Muscovite and imperial growth across Siberia to the Pacific.'),
  (12, 'Tokugawa shogunate', 'A Japanese military government that unified Japan and limited foreign contact.'),
  (13, 'divine right', 'The claim that monarchs ruled by God''s authority.'),
  (14, 'tax farming', 'Collecting taxes through private agents who kept a share.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-world';

-- =====================================================================
-- 4. Transoceanic Interconnections
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'maritime'
CROSS JOIN (VALUES
  (0, 'caravel', 'A small, maneuverable Portuguese ship used in Atlantic exploration.'),
  (1, 'Vasco da Gama', 'The Portuguese navigator who reached India by sea in 1498.'),
  (2, 'Christopher Columbus', 'The Genoese navigator whose 1492 voyage opened sustained European contact with the Americas.'),
  (3, 'Treaty of Tordesillas', 'A 1494 agreement dividing newly encountered lands between Spain and Portugal.'),
  (4, 'conquistador', 'A Spanish conqueror in the Americas, such as Cortes or Pizarro.'),
  (5, 'encomienda system', 'A Spanish grant of Indigenous labor and tribute.'),
  (6, 'mit''a in colonial Peru', 'A coerced labor draft used in silver mines such as Potosi.'),
  (7, 'Atlantic slave trade', 'The forced transport of millions of Africans to the Americas.'),
  (8, 'triangular trade', 'Atlantic exchange of goods, enslaved people, and raw materials among Europe, Africa, and the Americas.'),
  (9, 'Columbian Exchange effects', 'New crops, animals, and devastating epidemics in the Americas.'),
  (10, 'mercantilist empire', 'Colonies expected to supply raw materials and buy manufactured goods.'),
  (11, 'joint-stock trading company', 'Companies such as the Dutch and British East India Companies that combined trade and empire.'),
  (12, 'silver trade', 'Global circulation of American silver, especially to China.'),
  (13, 'cash crop', 'A crop grown for sale, such as sugar or tobacco, often with coerced labor.'),
  (14, 'syncretic religion', 'A blended faith, such as Vodun or Sikhism''s historical development in a contact zone.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-world';

-- =====================================================================
-- 5. Revolutions, 1750-1900
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'revolutions'
CROSS JOIN (VALUES
  (0, 'Enlightenment', 'An intellectual movement emphasizing reason, natural rights, and reform.'),
  (1, 'social contract', 'The idea that government legitimacy rests on consent of the governed.'),
  (2, 'John Locke', 'A philosopher who argued for natural rights and government by consent.'),
  (3, 'American Revolution', 'The colonial war and independence movement against Britain.'),
  (4, 'French Revolution', 'The 1789 upheaval that overthrew the Bourbon monarchy and feudal privileges.'),
  (5, 'Declaration of the Rights of Man', 'A 1789 French statement of liberty, equality, and popular sovereignty.'),
  (6, 'Haitian Revolution', 'A successful slave revolution that created an independent Haiti in 1804.'),
  (7, 'Latin American independence', 'Early-19th-century wars that ended most Spanish and Portuguese rule.'),
  (8, 'Simon Bolivar', 'A leading military and political figure in South American independence.'),
  (9, 'nationalism', 'Loyalty to a nation defined by shared culture, language, or history.'),
  (10, 'unification of Italy', 'The 19th-century process that created a single Italian state.'),
  (11, 'unification of Germany', 'The 1871 creation of the German Empire under Prussian leadership.'),
  (12, 'Otto von Bismarck', 'The Prussian statesman who engineered German unification.'),
  (13, 'Mary Wollstonecraft', 'A writer who argued for women''s education and rights.'),
  (14, 'abolition of the slave trade', '19th-century bans, led in part by Britain, that ended legal transatlantic slave trading.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-world';

-- =====================================================================
-- 6. Industrialization, 1750-1900
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'industry'
CROSS JOIN (VALUES
  (0, 'Industrial Revolution', 'The shift to machine production and factory labor, beginning in Britain.'),
  (1, 'coal and iron', 'Key resources that powered steam engines and machinery.'),
  (2, 'steam engine', 'A machine that converted heat into mechanical work, improved by James Watt.'),
  (3, 'factory system', 'Production concentrated in mills with wage labor and machinery.'),
  (4, 'spinning jenny', 'An early machine that increased yarn production.'),
  (5, 'railroad', 'A transportation innovation that lowered costs and integrated markets.'),
  (6, 'second industrial revolution', 'Late-19th-century growth in steel, chemicals, electricity, and petroleum.'),
  (7, 'Adam Smith', 'The economist who described markets and the division of labor in The Wealth of Nations.'),
  (8, 'capitalism', 'An economic system based on private ownership and market exchange.'),
  (9, 'Marxism', 'A critique of capitalism that predicted class struggle and revolution.'),
  (10, 'labor union', 'An organization of workers seeking better wages and conditions.'),
  (11, 'urbanization', 'Rapid growth of cities as people moved to industrial jobs.'),
  (12, 'middle class', 'A growing social group of professionals, managers, and merchants.'),
  (13, 'Meiji Restoration', 'Japan''s 1868 transformation into a modern industrializing state.'),
  (14, 'Tanzimat reforms', 'Ottoman 19th-century reforms aimed at modernization and legal equality.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-world';

-- =====================================================================
-- 7. Imperialism and Migration
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'imperialism'
CROSS JOIN (VALUES
  (0, 'new imperialism', 'Late-19th-century European and U.S. expansion into Africa, Asia, and the Pacific.'),
  (1, 'Scramble for Africa', 'The rapid European partition of Africa after the 1880s.'),
  (2, 'Berlin Conference', 'An 1884-85 meeting that set rules for European claims in Africa.'),
  (3, 'Social Darwinism in empire', 'Using racial hierarchy ideas to justify conquest.'),
  (4, 'civilizing mission', 'The claim that imperial rule would uplift colonized peoples.'),
  (5, 'British Raj', 'Direct British rule in India after 1858.'),
  (6, 'Sepoy Rebellion', 'The 1857 uprising against East India Company rule.'),
  (7, 'Opium Wars', 'Conflicts in which Britain forced China to open trade and cede Hong Kong.'),
  (8, 'unequal treaties', 'Agreements that granted foreigners privileges in China or Japan.'),
  (9, 'Boxer Rebellion', 'An 1900 anti-foreign uprising in China.'),
  (10, 'settler colony', 'A colony with a large population of imperial settlers, such as Australia.'),
  (11, 'indentured labor migration', 'Contract labor that replaced some slave labor after abolition.'),
  (12, 'Chinese Exclusion Act', 'An 1882 U.S. law restricting Chinese immigration.'),
  (13, 'ethnic enclave', 'A neighborhood where immigrants from the same origin clustered.'),
  (14, 'resistance to empire', 'Armed and political opposition, from the Zulu wars to Indian nationalism.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-world';

-- =====================================================================
-- 8. Global Conflict, 1900-1945
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'world-wars'
CROSS JOIN (VALUES
  (0, 'MAIN causes of World War I', 'Militarism, alliances, imperialism, and nationalism.'),
  (1, 'total war', 'Mobilizing entire societies and economies for war.'),
  (2, 'trench warfare', 'Static fighting from fortified lines, especially on the Western Front.'),
  (3, 'Treaty of Versailles', 'The 1919 settlement that punished Germany and redrew maps.'),
  (4, 'mandate system', 'League of Nations supervision of former Ottoman and German territories.'),
  (5, 'Russian Revolution', 'The 1917 overthrow of the tsar and Bolshevik seizure of power.'),
  (6, 'Lenin', 'The Bolshevik leader who established a communist government in Russia.'),
  (7, 'Stalin', 'The Soviet dictator who pursued collectivization and purges.'),
  (8, 'Great Depression global impact', 'A worldwide economic collapse that undermined democracies and trade.'),
  (9, 'fascism', 'An authoritarian ultranationalist ideology that rose in Italy and Germany.'),
  (10, 'Nazi Germany', 'Hitler''s regime, which pursued expansion, dictatorship, and genocide.'),
  (11, 'appeasement', 'Concessions to Hitler in the 1930s, including the Munich Agreement.'),
  (12, 'Holocaust', 'The Nazi genocide of six million Jews and persecution of other groups.'),
  (13, 'Hiroshima and Nagasaki', 'The 1945 atomic bombings that hastened Japan''s surrender.'),
  (14, 'United Nations', 'The international organization founded in 1945 to promote peace and cooperation.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-world';

-- =====================================================================
-- 9. Cold War and Decolonization
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'cold-decol'
CROSS JOIN (VALUES
  (0, 'Cold War', 'The U.S.-Soviet rivalry after 1945, short of direct full-scale war.'),
  (1, 'iron curtain', 'Churchill''s metaphor for the division of Europe.'),
  (2, 'containment policy', 'U.S. efforts to stop the spread of communism.'),
  (3, 'NATO alliance', 'The Western military alliance formed in 1949.'),
  (4, 'Warsaw Pact', 'The Soviet-led military alliance formed in 1955.'),
  (5, 'proxy war', 'A conflict in which superpowers supported opposing sides, such as Korea or Angola.'),
  (6, 'nonaligned movement', 'Countries that sought independence from both Cold War blocs.'),
  (7, 'decolonization', 'The postwar independence of Asian and African colonies.'),
  (8, 'Indian independence', 'The 1947 end of British rule and partition into India and Pakistan.'),
  (9, 'Gandhi', 'The leader of nonviolent resistance against British rule in India.'),
  (10, 'Chinese Communist Revolution', 'The 1949 victory of Mao Zedong''s forces.'),
  (11, 'Great Leap Forward', 'Mao''s disastrous industrialization and collectivization campaign.'),
  (12, 'Cultural Revolution', 'Mao''s campaign to purge perceived enemies and reshape society.'),
  (13, 'apartheid', 'South Africa''s system of racial segregation and white minority rule.'),
  (14, 'end of the Soviet Union', 'The 1991 collapse that ended the Cold War.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-world';

-- =====================================================================
-- 10. Globalization since 1900
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'globalization'
CROSS JOIN (VALUES
  (0, 'Green Revolution', 'High-yield crops and inputs that increased food production after the 1940s.'),
  (1, 'economic liberalization', 'Reducing state control and opening markets, as in China after 1978 or India after 1991.'),
  (2, 'World Trade Organization', 'An organization that sets rules for international trade.'),
  (3, 'multinational corporation', 'A company operating in multiple countries.'),
  (4, 'NAFTA and regional trade', 'Agreements that lowered barriers among neighboring economies.'),
  (5, 'European Union', 'A political and economic union of European states.'),
  (6, 'human rights discourse', 'Global norms such as the Universal Declaration of Human Rights.'),
  (7, 'feminism in the 20th century', 'Movements for women''s political, economic, and social equality.'),
  (8, 'HIV/AIDS pandemic', 'A global health crisis that reshaped public health and activism.'),
  (9, 'climate change', 'Long-term warming linked to greenhouse-gas emissions.'),
  (10, 'deforestation', 'Clearing forests, often for agriculture or timber, with ecological costs.'),
  (11, 'consumer culture', 'Mass consumption of branded goods spread by advertising and media.'),
  (12, 'internet', 'A global communications network that transformed information and commerce.'),
  (13, 'terrorism in the 21st century', 'Political violence by nonstate actors, including the September 11 attacks.'),
  (14, 'migration in a global age', 'Large-scale movement of people for work, safety, and family, often across borders.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-world';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'ap-world';
