-- Migration 122: AP European History full deck. Renaissance through contemporary Europe, including religion, politics, industry, and war.
-- Catalog class id hs-ap:ap_euro:ap26, slug ap-euro.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'hs-ap:ap_euro:ap26',
  'high-school-ap',
  'AP Euro',
  'AP European History',
  'ap26',
  'History'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'hs-ap:ap_euro:ap26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'hs-ap:ap_euro:ap26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'ap-euro',
  'AP European History',
  'European history from 1450 to the present',
  'hs-ap:ap_euro:ap26',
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
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'ap-euro');

DELETE FROM public.tidbits
WHERE category_id = 'ap-euro';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-euro');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-euro');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('ren-ref', 'Renaissance and Reformation', 'Humanism, religious reform, and the wars of religion', 0),
  ('age-exp', 'Age of Exploration and Commercial Revolution', 'Overseas expansion, prices, and new elites', 1),
  ('absolutism', 'Absolutism and Constitutionalism', 'State building, divine right, and parliamentary limits', 2),
  ('sci-enl', 'Scientific Revolution and Enlightenment', 'New science, reason, and reform ideas', 3),
  ('fr-rev', 'French Revolution and Napoleon', 'Revolution, terror, and Napoleonic Europe', 4),
  ('ind-ideo', 'Industrialization and Ideologies', 'Industry, liberalism, socialism, and nationalism', 5),
  ('mass-pol', 'Mass Politics and Imperialism', 'Nation-states, democracy, and empire', 6),
  ('wwi-interwar', 'World War I and the Interwar Years', 'Total war, revolutions, and fragile peace', 7),
  ('wwii-cold', 'World War II and the Cold War', 'Global war, Holocaust, and divided Europe', 8),
  ('contemp', 'Contemporary Europe', 'Welfare states, integration, 1989, and new challenges', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'ap-euro'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Renaissance and Reformation
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'ren-ref'
CROSS JOIN (VALUES
  (0, 'Renaissance', 'A cultural rebirth of classical learning and artistic innovation beginning in Italy.'),
  (1, 'humanism', 'A focus on classical texts, human potential, and civic life.'),
  (2, 'Petrarch', 'A poet often called the father of humanism.'),
  (3, 'printing press', 'Gutenberg''s invention that spread books and ideas rapidly.'),
  (4, 'Machiavelli', 'The author of The Prince, which analyzed power in practical terms.'),
  (5, 'Christian humanism', 'Northern humanism that applied classical learning to Christian reform.'),
  (6, 'Erasmus', 'A Christian humanist who criticized church abuses.'),
  (7, 'indulgence', 'A grant of remission of punishment for sin, sold in ways that sparked Luther''s protest.'),
  (8, 'Ninety-Five Theses', 'Luther''s 1517 critique of indulgences and church practice.'),
  (9, 'justification by faith', 'Luther''s doctrine that salvation comes through faith, not works.'),
  (10, 'Calvinism', 'A Protestant tradition emphasizing predestination and disciplined communities.'),
  (11, 'Peace of Augsburg', 'A 1555 settlement allowing German princes to choose Lutheranism or Catholicism.'),
  (12, 'Council of Trent', 'The Catholic council that defined doctrine and reformed abuses.'),
  (13, 'Jesuits', 'A Catholic order founded by Ignatius of Loyola, active in education and missions.'),
  (14, 'St. Bartholomew Day Massacre', 'A 1572 massacre of French Protestants during the wars of religion.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-euro';

-- =====================================================================
-- 2. Age of Exploration and Commercial Revolution
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'age-exp'
CROSS JOIN (VALUES
  (0, 'Prince Henry the Navigator', 'A Portuguese patron of Atlantic exploration.'),
  (1, 'caravel ship', 'A Portuguese vessel suited to Atlantic winds and coastal exploration.'),
  (2, 'Columbian Exchange in Europe', 'New World crops such as potatoes and maize that later transformed European diets.'),
  (3, 'price revolution', '16th-century inflation linked to population growth and American silver.'),
  (4, 'commercial revolution', 'Expansion of trade, banking, and joint-stock enterprise in early modern Europe.'),
  (5, 'mercantilism in Europe', 'State policies seeking bullion, favorable trade balances, and colonial monopolies.'),
  (6, 'Dutch Golden Age', '17th-century Dutch commercial and cultural flourishing.'),
  (7, 'Amsterdam exchange', 'A financial center that pioneered modern banking and stock trading.'),
  (8, 'putting-out system', 'Merchant-organized cottage production before factories.'),
  (9, 'enclosure', 'Consolidating common lands into private holdings, displacing many peasants.'),
  (10, 'gentry', 'Landed elites below the nobility who gained influence in England.'),
  (11, 'Atlantic economy', 'Trade linking Europe, Africa, and the Americas, including the slave trade.'),
  (12, 'Little Ice Age', 'A period of cooler climate that stressed agriculture in early modern Europe.'),
  (13, 'witch hunts', 'Persecutions, often of women, peaking in the 16th and 17th centuries.'),
  (14, 'sovereign state', 'A centralized territorial state with a monopoly of legitimate force.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-euro';

-- =====================================================================
-- 3. Absolutism and Constitutionalism
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'absolutism'
CROSS JOIN (VALUES
  (0, 'absolutism', 'A system in which the monarch claimed unchecked authority.'),
  (1, 'Louis XIV', 'The French king who epitomized absolutism and built Versailles.'),
  (2, 'Versailles', 'Louis XIV''s palace, used to display power and control nobles.'),
  (3, 'intendants', 'Royal officials who administered French provinces.'),
  (4, 'mercantilism of Colbert', 'French policies promoting manufacturing, tariffs, and colonial trade.'),
  (5, 'Peter the Great', 'The Russian tsar who westernized the state and built St. Petersburg.'),
  (6, 'window on the West', 'St. Petersburg as Peter''s outlet to Europe.'),
  (7, 'English Civil War', 'The 1640s conflict between Parliament and Charles I.'),
  (8, 'Oliver Cromwell', 'The Puritan leader of the Commonwealth after Charles I''s execution.'),
  (9, 'Glorious Revolution', 'The 1688-89 replacement of James II by William and Mary.'),
  (10, 'English Bill of Rights', 'A 1689 document limiting royal power and affirming parliamentary rights.'),
  (11, 'constitutional monarchy', 'A monarchy limited by law and representative institutions.'),
  (12, 'Dutch Republic', 'A decentralized commercial republic with provincial estates.'),
  (13, 'War of Spanish Succession', 'A conflict that checked French hegemony and confirmed the balance of power.'),
  (14, 'balance of power', 'The principle that no single state should dominate Europe.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-euro';

-- =====================================================================
-- 4. Scientific Revolution and Enlightenment
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'sci-enl'
CROSS JOIN (VALUES
  (0, 'Scientific Revolution', 'The 16th-17th century transformation of natural philosophy.'),
  (1, 'Copernicus', 'The astronomer who proposed a heliocentric model.'),
  (2, 'Galileo', 'A scientist who used the telescope and defended heliocentrism.'),
  (3, 'Newton', 'The scientist who formulated laws of motion and universal gravitation.'),
  (4, 'scientific method', 'Inquiry based on observation, experiment, and mathematical description.'),
  (5, 'Royal Society', 'An English scientific society chartered in 1662.'),
  (6, 'Enlightenment', 'An 18th-century movement applying reason to society, politics, and religion.'),
  (7, 'philosophe', 'An Enlightenment writer or thinker, such as Voltaire or Diderot.'),
  (8, 'Voltaire', 'A critic of religious intolerance and advocate of civil liberties.'),
  (9, 'Diderot Encyclopedia', 'A compendium that spread Enlightenment knowledge.'),
  (10, 'Rousseau', 'A thinker who wrote on the social contract and popular sovereignty.'),
  (11, 'Montesquieu', 'A theorist of separation of powers.'),
  (12, 'salons', 'Gatherings, often hosted by women, where Enlightenment ideas circulated.'),
  (13, 'enlightened absolutism', 'Monarchs such as Frederick the Great who adopted some reform rhetoric.'),
  (14, 'public sphere', 'Spaces such as coffeehouses and print where private people debated public issues.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-euro';

-- =====================================================================
-- 5. French Revolution and Napoleon
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'fr-rev'
CROSS JOIN (VALUES
  (0, 'Old Regime', 'The French social order of three estates before 1789.'),
  (1, 'Estates-General', 'The representative body summoned in 1789 after decades without meeting.'),
  (2, 'Tennis Court Oath', 'The National Assembly''s vow not to disband until France had a constitution.'),
  (3, 'storming of the Bastille', 'The July 14, 1789 uprising that became a symbol of revolution.'),
  (4, 'Great Fear', 'Peasant revolts in the countryside in 1789.'),
  (5, 'Declaration of the Rights of Man and Citizen', 'The revolutionary statement of liberty and equality before the law.'),
  (6, 'civil constitution of the clergy', 'A 1790 law that subordinated the church to the state.'),
  (7, 'Jacobins', 'A radical revolutionary club that dominated during the Terror.'),
  (8, 'Reign of Terror', 'The 1793-94 period of mass executions under the Committee of Public Safety.'),
  (9, 'Robespierre', 'A leading Jacobin associated with the Terror.'),
  (10, 'Thermidorian Reaction', 'The 1794 overthrow of Robespierre and turn toward more moderate rule.'),
  (11, 'Directory', 'The unstable government that ruled France from 1795 to 1799.'),
  (12, 'Napoleon Bonaparte', 'The general who seized power in 1799 and later became emperor.'),
  (13, 'Napoleonic Code', 'A civil code that spread legal equality and property rights, while restricting some liberties.'),
  (14, 'Congress of Vienna', 'The 1814-15 settlement that restored conservative order after Napoleon.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-euro';

-- =====================================================================
-- 6. Industrialization and Ideologies
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'ind-ideo'
CROSS JOIN (VALUES
  (0, 'British industrial lead', 'Britain''s early advantages in coal, capital, colonies, and political stability.'),
  (1, 'Crystal Palace Exhibition', 'The 1851 London fair that showcased industrial progress.'),
  (2, 'urban squalor', 'Crowded, unsanitary industrial cities described by reformers.'),
  (3, 'Factory Act', 'British laws that limited child labor and hours.'),
  (4, 'Chartism', 'A British working-class movement for political rights.'),
  (5, 'conservatism', 'An ideology defending tradition, monarchy, and social hierarchy after 1815.'),
  (6, 'Metternich', 'The Austrian statesman who led the conservative order after Vienna.'),
  (7, 'liberalism', 'An ideology favoring constitutional government, civil liberties, and free markets.'),
  (8, 'nationalism in Europe', 'Movements seeking unity or independence based on nationhood.'),
  (9, 'romanticism', 'A cultural movement emphasizing emotion, nature, and national folklore.'),
  (10, 'utopian socialism', 'Early socialist visions of cooperative communities.'),
  (11, 'Marx and Engels', 'Authors of the Communist Manifesto, calling for proletarian revolution.'),
  (12, 'Revolutions of 1848', 'A wave of liberal and national uprisings across Europe.'),
  (13, 'Crimean War', 'An 1853-56 war that weakened the Concert of Europe.'),
  (14, 'realpolitik', 'Practical power politics, associated with Bismarck.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-euro';

-- =====================================================================
-- 7. Mass Politics and Imperialism
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'mass-pol'
CROSS JOIN (VALUES
  (0, 'German Empire 1871', 'The unified German state proclaimed after the Franco-Prussian War.'),
  (1, 'Kulturkampf', 'Bismarck''s campaign against Catholic political influence.'),
  (2, 'Paris Commune', 'A radical 1871 uprising crushed by the French government.'),
  (3, 'Dreyfus affair', 'A French scandal that exposed antisemitism and divided the Third Republic.'),
  (4, 'Zionism', 'A movement for a Jewish homeland, associated with Theodor Herzl.'),
  (5, 'mass politics', 'Broad electoral participation, parties, and popular newspapers.'),
  (6, 'suffrage expansion', 'Gradual extension of voting rights, first to more men and later to women.'),
  (7, 'Second Industrial Revolution', 'Steel, electricity, chemicals, and new consumer goods.'),
  (8, 'socialist parties', 'Mass parties such as the German SPD that sought workers'' political power.'),
  (9, 'revisionism', 'The socialist argument for gradual reform rather than revolution.'),
  (10, 'new imperialism motives', 'Economic competition, nationalism, strategic rivalry, and racial ideology.'),
  (11, 'scramble for Africa', 'European partition of Africa in the late 19th century.'),
  (12, 'Berlin Conference 1884', 'A meeting that regulated European claims in Africa.'),
  (13, 'social Darwinism', 'Applying evolutionary competition to races and nations.'),
  (14, 'fin de siecle anxiety', 'Cultural unease and experimentation at the end of the 19th century.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-euro';

-- =====================================================================
-- 8. World War I and the Interwar Years
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'wwi-interwar'
CROSS JOIN (VALUES
  (0, 'July Crisis', 'The 1914 diplomatic breakdown after the assassination of Franz Ferdinand.'),
  (1, 'Schlieffen Plan', 'Germany''s plan to defeat France quickly before turning east.'),
  (2, 'Western Front stalemate', 'Trench warfare that produced enormous casualties for little movement.'),
  (3, 'home front', 'Civilian mobilization, rationing, and propaganda during total war.'),
  (4, 'Armenian Genocide', 'The Ottoman mass killing and deportation of Armenians during World War I.'),
  (5, 'Russian Revolution 1917', 'The fall of the tsar and the Bolshevik seizure of power.'),
  (6, 'Treaty of Brest-Litovsk', 'The 1918 treaty by which Soviet Russia exited the war.'),
  (7, 'Fourteen Points', 'Wilson''s program including self-determination and a League of Nations.'),
  (8, 'war guilt clause', 'Article 231 of Versailles, blaming Germany for the war.'),
  (9, 'League of Nations', 'The postwar organization that lacked U.S. membership and enforcement power.'),
  (10, 'Weimar Republic', 'Germany''s democratic government after 1919, weakened by crises.'),
  (11, 'hyperinflation 1923', 'The collapse of the German mark after the Ruhr occupation.'),
  (12, 'Great Depression in Europe', 'Mass unemployment that radicalized politics in the 1930s.'),
  (13, 'fascism in Italy', 'Mussolini''s dictatorship, built on nationalism, violence, and corporatism.'),
  (14, 'Nazi seizure of power', 'Hitler''s appointment in 1933 and rapid destruction of democracy.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-euro';

-- =====================================================================
-- 9. World War II and the Cold War
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'wwii-cold'
CROSS JOIN (VALUES
  (0, 'appeasement at Munich', 'The 1938 agreement that ceded the Sudetenland to Germany.'),
  (1, 'Nazi-Soviet Pact', 'The 1939 nonaggression agreement that enabled the invasion of Poland.'),
  (2, 'blitzkrieg', 'Lightning war using coordinated armor, infantry, and air power.'),
  (3, 'Battle of Britain', 'The 1940 air campaign in which Britain resisted German attack.'),
  (4, 'Operation Barbarossa', 'The 1941 German invasion of the Soviet Union.'),
  (5, 'Holocaust', 'The Nazi genocide of European Jews.'),
  (6, 'Final Solution', 'The Nazi plan to murder Europe''s Jewish population.'),
  (7, 'D-Day invasion', 'The 1944 Allied landing in Normandy.'),
  (8, 'Yalta and Potsdam', 'Wartime conferences that shaped postwar Europe.'),
  (9, 'iron curtain speech', 'Churchill''s 1946 warning about Soviet domination of Eastern Europe.'),
  (10, 'Marshall Plan', 'U.S. aid to rebuild Western Europe and resist communism.'),
  (11, 'Berlin blockade', 'The 1948-49 Soviet blockade answered by the Western airlift.'),
  (12, 'NATO founding', 'The 1949 Western alliance.'),
  (13, 'Warsaw Pact founding', 'The 1955 Eastern alliance.'),
  (14, 'de-Stalinization', 'Khrushchev''s partial repudiation of Stalin''s terror.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-euro';

-- =====================================================================
-- 10. Contemporary Europe
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'contemp'
CROSS JOIN (VALUES
  (0, 'welfare state', 'Postwar systems of social insurance, health care, and public services.'),
  (1, 'economic miracle', 'Rapid postwar growth in West Germany and elsewhere.'),
  (2, 'European Coal and Steel Community', 'A 1951 organization that began European integration.'),
  (3, 'Treaty of Rome', 'The 1957 treaty creating the European Economic Community.'),
  (4, 'decolonization of Europe''s empires', 'Independence of Asian and African colonies after 1945.'),
  (5, 'Algerian War', 'A brutal independence war that ended French rule in Algeria in 1962.'),
  (6, '1968 protests', 'Student and worker unrest in France, Czechoslovakia, and elsewhere.'),
  (7, 'Prague Spring', 'The 1968 Czechoslovak reform movement crushed by Warsaw Pact invasion.'),
  (8, 'detente in Europe', '1970s easing of East-West tension, including Ostpolitik.'),
  (9, 'Solidarity', 'The Polish independent trade union that challenged communist rule.'),
  (10, 'Gorbachev reforms', 'Glasnost and perestroika, which loosened Soviet control.'),
  (11, 'fall of the Berlin Wall', 'The 1989 opening that symbolized the end of the Cold War in Europe.'),
  (12, 'German reunification', 'The 1990 merger of East and West Germany.'),
  (13, 'Maastricht Treaty', 'The 1992 treaty that created the European Union.'),
  (14, 'European Union challenges', 'Issues such as migration, nationalism, Brexit, and economic crises.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-euro';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'ap-euro';
