-- Migration 091: SLAVIC 50 — Introduction to Russian/East European/Eurasian Cultures, full deck.
-- Catalog class id uc-berkeley:slavic50:fa26, slug slavic50.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'uc-berkeley:slavic50:fa26',
  'uc-berkeley',
  'SLAVIC 50',
  'Introduction to Russian/East European/Eurasian Cultures',
  'fa26',
  'Slavic Languages and Literatures'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'uc-berkeley:slavic50:fa26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'uc-berkeley:slavic50:fa26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'slavic50',
  'SLAVIC 50',
  'Introduction to Russian/East European/Eurasian Cultures',
  'uc-berkeley:slavic50:fa26',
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
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'slavic50');

DELETE FROM public.tidbits
WHERE category_id = 'slavic50';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'slavic50');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'slavic50');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('origins', 'Origins and Early Slavic Worlds', 'Slavic languages, ethnogenesis, pagan religion, and early polities', 0),
  ('rus', 'Christianization and Medieval Rus', 'Kyivan Rus, Orthodoxy, Mongol rule, and northern principalities', 1),
  ('empire', 'Empire, Orthodoxy, and Early Modern Russia', 'Tsardom, Third Rome, serfdom, and imperial expansion', 2),
  ('romantic', 'Romantic Nationalism and Nineteenth-Century Cultures', 'National awakenings, literature, serf emancipation, and empire', 3),
  ('soviet', 'Revolution, Soviet State, and Daily Life', '1917, Stalinism, war, thaw, and everyday Soviet culture', 4),
  ('jews', 'Jews in Slavic Lands', 'Shtetl life, empire, pogroms, Holocaust, and memory', 5),
  ('east-central', 'Eastern and Central Europe', 'Poland, Czech lands, Hungary, Baltics, and imperial borderlands', 6),
  ('yugoslavia', 'Former Yugoslavia', 'South Slav unity, Tito, wars of the 1990s, and memory', 7),
  ('eurasia', 'Caucasus and Central Asia', 'Imperial conquest, Soviet nationalities, Islam, and post-Soviet states', 8),
  ('postsoviet', 'Post-Soviet Identities and Memory', '1991 collapse, nationalism, nostalgia, and cultural afterlives', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'slavic50'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Origins and Early Slavic Worlds
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'origins'
CROSS JOIN (VALUES
  (0, 'Slavic languages', 'A branch of Indo-European that includes East, West, and South Slavic tongues such as Russian, Polish, and Serbian.'),
  (1, 'Proto-Slavic', 'The reconstructed common ancestor of the Slavic languages, spoken before the medieval dispersal of Slavic-speaking groups.'),
  (2, 'ethnogenesis', 'The historical process by which a people comes to see itself, and to be seen, as a distinct group.'),
  (3, 'East Slavs', 'The grouping that later formed the cores of Rus, and eventually Russian, Ukrainian, and Belarusian cultural worlds.'),
  (4, 'West Slavs', 'The grouping associated with Poles, Czechs, Slovaks, and related peoples of Central Europe.'),
  (5, 'South Slavs', 'The grouping associated with Slovenes, Croats, Serbs, Bosnians, Macedonians, and Bulgarians in the Balkans.'),
  (6, 'Great Moravia', 'A ninth-century Central European polity that became an early stage for Slavic Christianization and literacy.'),
  (7, 'Cyril and Methodius', 'Byzantine missionaries who created a Slavic liturgical language and script for Moravian and later Slavic churches.'),
  (8, 'Glagolitic', 'The first Slavic alphabet, associated with the mission of Cyril and Methodius.'),
  (9, 'Cyrillic', 'The alphabet developed in the First Bulgarian Empire and later used for Russian, Ukrainian, Bulgarian, Serbian, and other languages.'),
  (10, 'Old Church Slavonic', 'The earliest Slavic literary language, used in liturgy and writing across much of the Slavic Christian world.'),
  (11, 'pagan Slavic religion', 'A reconstructed set of cults of gods such as Perun, household spirits, and seasonal rites that persisted after official conversion.'),
  (12, 'Perun', 'A thunder god in East Slavic pagan tradition, often compared with other Indo-European sky deities.'),
  (13, 'veche', 'A town assembly in medieval Rus cities such as Novgorod, a civic institution distinct from princely rule.'),
  (14, 'primary chronicle', 'A medieval East Slavic annalistic compilation that narrates the origins of Rus and its conversion.')
) AS c(pos, front, back)
WHERE d.slug = 'slavic50';

-- =====================================================================
-- 2. Christianization and Medieval Rus
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'rus'
CROSS JOIN (VALUES
  (0, 'Kyivan Rus', 'A medieval East Slavic polity centered on Kyiv that linked Baltic-to-Black Sea trade with Byzantine Christianity.'),
  (1, 'Volodymyr / Vladimir', 'The Rus ruler whose conversion around 988 made Orthodox Christianity the official faith of the realm.'),
  (2, 'Christianization of Rus', 'The adoption of Byzantine Orthodoxy, which tied liturgy, art, and law to Constantinople rather than Rome.'),
  (3, 'Orthodox Christianity', 'The Eastern Christian tradition that became foundational for Russian, Ukrainian, Belarusian, Bulgarian, and Serbian church cultures.'),
  (4, 'icon', 'A sacred image venerated in Orthodox practice as a window to the holy, central to Slavic visual culture.'),
  (5, 'boyar', 'A high-ranking noble in Rus and later Muscovite society.'),
  (6, 'druzhina', 'The prince''s retinue of armed followers, a core of early Rus political power.'),
  (7, 'Mongol invasion', 'The thirteenth-century conquest that shattered Kyivan political unity and placed Rus lands under Golden Horde overlordship.'),
  (8, 'Golden Horde', 'The western Mongol successor state that collected tribute from Rus principalities for centuries.'),
  (9, 'Novgorod Republic', 'A northern Rus city-state with a powerful veche, boyar elite, and Baltic trade ties.'),
  (10, 'Muscovy', 'The northeastern principality that rose under Mongol overlordship and later claimed leadership of Rus lands.'),
  (11, 'appanage principality', 'A hereditary subdivision of Rus lands ruled by a prince of the Riurikid dynasty.'),
  (12, 'Riurikid dynasty', 'The ruling house of medieval Rus, tracing legendary descent from Riurik.'),
  (13, 'Tale of Igor''s Campaign', 'A late twelfth-century epic about a failed raid against the Cumans, a landmark of early East Slavic literature.'),
  (14, 'dual faith', 'The long coexistence of official Christianity with older Slavic folk rites and beliefs.')
) AS c(pos, front, back)
WHERE d.slug = 'slavic50';

-- =====================================================================
-- 3. Empire, Orthodoxy, and Early Modern Russia
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'empire'
CROSS JOIN (VALUES
  (0, 'tsar', 'The Russian imperial title derived from Caesar, claiming a sovereign rank above ordinary kings.'),
  (1, 'Third Rome', 'The idea that Moscow inherited the Orthodox imperial mission after the fall of Constantinople in 1453.'),
  (2, 'autocracy', 'A political ideal in which the ruler''s authority is unlimited by estates, parliament, or independent church power.'),
  (3, 'Time of Troubles', 'The dynastic crisis, famine, and foreign intervention in Muscovy between 1598 and 1613.'),
  (4, 'Romanov dynasty', 'The ruling house that began in 1613 and lasted until the 1917 revolutions.'),
  (5, 'serfdom', 'A system binding peasants to land and lords, entrenched in Russia long after it had weakened in much of Western Europe.'),
  (6, 'Old Believers', 'Communities that rejected Patriarch Nikon''s seventeenth-century church reforms and preserved older ritual.'),
  (7, 'church schism of 1666-67', 'The split that condemned Old Belief and aligned official Russian Orthodoxy with revised rites.'),
  (8, 'Peter the Great', 'The reforming tsar who built St. Petersburg, expanded the army and navy, and forced Western administrative and cultural change.'),
  (9, 'Table of Ranks', 'Peter''s 1722 hierarchy that tied noble status to state service rather than birth alone.'),
  (10, 'Westernization', 'A state-driven adoption of European dress, bureaucracy, science, and court culture, often imposed from above.'),
  (11, 'Catherine the Great', 'The eighteenth-century empress who expanded empire, corresponded with Enlightenment writers, and presided over noble privilege.'),
  (12, 'Pale of Settlement', 'The western imperial region where most Jews were legally required to live under the Russian Empire.'),
  (13, 'Cossacks', 'Frontier warrior communities of the steppe borderlands who served, rebelled against, and were later co-opted by empire.'),
  (14, 'imperial expansion', 'The growth of Muscovy and then Russia across Siberia, the steppe, the Caucasus, and parts of Eastern Europe.')
) AS c(pos, front, back)
WHERE d.slug = 'slavic50';

-- =====================================================================
-- 4. Romantic Nationalism and Nineteenth-Century Cultures
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'romantic'
CROSS JOIN (VALUES
  (0, 'Romantic nationalism', 'A nineteenth-century movement that treated language, folklore, and folk custom as the soul of a nation.'),
  (1, 'national awakening', 'A cultural and political revival in which intellectuals standardized languages and claimed historical nations under imperial rule.'),
  (2, 'intelligentsia', 'A socially conscious educated stratum that saw itself as morally responsible for the nation and the people.'),
  (3, 'Slavophiles', 'Russian thinkers who argued that Orthodox community and native tradition, not Western liberalism, should guide Russia''s future.'),
  (4, 'Westernizers', 'Russian thinkers who argued that Russia should adopt European legal, scientific, and political models.'),
  (5, 'Golden Age of Russian literature', 'The nineteenth-century flowering of poetry and prose associated with Pushkin, Gogol, Turgenev, Dostoevsky, and Tolstoy.'),
  (6, 'Alexander Pushkin', 'The poet whose verse novel Eugene Onegin and lyric work became a foundation of modern Russian literary language.'),
  (7, 'serf emancipation of 1861', 'Alexander II''s reform that legally freed serfs while leaving many peasants burdened by redemption payments and land hunger.'),
  (8, 'Great Reforms', 'Alexander II''s package of changes that included emancipation, local self-government, judicial reform, and military reform.'),
  (9, 'populism / narodnichestvo', 'A Russian radical current that idealized the peasant commune and sought revolution through the people.'),
  (10, 'mir', 'The peasant commune that periodically redistributed land and became a symbol in debates about Russia''s path.'),
  (11, 'Pan-Slavism', 'The idea of cultural or political unity among Slavic peoples, used both as cultural solidarity and imperial rhetoric.'),
  (12, 'Austro-Hungarian Compromise of 1867', 'The deal that created a dual monarchy and reshaped the political field for Czechs, Poles, Croats, and other subject peoples.'),
  (13, 'folklore collection', 'The Romantic project of recording songs, tales, and customs as evidence of national spirit.'),
  (14, 'realism', 'A literary mode that depicted social life, poverty, and institutions with documentary ambition, strong in later nineteenth-century Slavic writing.')
) AS c(pos, front, back)
WHERE d.slug = 'slavic50';

-- =====================================================================
-- 5. Revolution, Soviet State, and Daily Life
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'soviet'
CROSS JOIN (VALUES
  (0, 'February Revolution', 'The 1917 uprising that overthrew the tsar and created a Provisional Government alongside soviets.'),
  (1, 'October Revolution', 'The Bolshevik seizure of power in 1917 that began the Soviet political order.'),
  (2, 'soviet', 'A council of workers, soldiers, or peasants that became both a revolutionary organ and the namesake of the new state.'),
  (3, 'Bolsheviks', 'Lenin''s faction of Russian Marxists who claimed a vanguard party should lead the revolution.'),
  (4, 'civil war', 'The 1918-1921 struggle among Reds, Whites, national movements, and peasant armies after the Bolshevik takeover.'),
  (5, 'New Economic Policy', 'The 1920s retreat that restored limited markets after war communism while the party kept political monopoly.'),
  (6, 'Stalinism', 'The system of forced industrialization, collectivization, terror, and cult of the leader built under Joseph Stalin.'),
  (7, 'collectivization', 'The forced merger of peasant farms into collective farms, accompanied by famine and mass deportation.'),
  (8, 'Great Terror', 'The late-1930s wave of arrests, show trials, and executions that struck party, military, and ordinary citizens.'),
  (9, 'socialist realism', 'The official aesthetic that demanded optimistic, party-minded representation of socialist life.'),
  (10, 'Great Patriotic War', 'The Soviet name for the 1941-1945 war against Nazi Germany, a central memory of sacrifice and victory.'),
  (11, 'thaw', 'The post-Stalin easing under Khrushchev that allowed some cultural criticism without ending one-party rule.'),
  (12, 'samizdat', 'Self-published underground texts that circulated despite censorship.'),
  (13, 'kommunalka', 'A communal apartment in which several families shared kitchen and bath, a defining space of Soviet urban daily life.'),
  (14, 'blat', 'The informal exchange of favors and access that helped people navigate shortage in the planned economy.')
) AS c(pos, front, back)
WHERE d.slug = 'slavic50';

-- =====================================================================
-- 6. Jews in Slavic Lands
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'jews'
CROSS JOIN (VALUES
  (0, 'Ashkenazi Jews', 'The Jewish communities of Central and Eastern Europe whose everyday language was historically Yiddish.'),
  (1, 'Yiddish', 'A Germanic Jewish language with Hebrew and Slavic elements, long the vernacular of East European Jewish life.'),
  (2, 'shtetl', 'A small market town in Eastern Europe with a substantial Jewish population and distinctive communal institutions.'),
  (3, 'kahal', 'The Jewish communal self-government that collected taxes and regulated religious and civic life under imperial rule.'),
  (4, 'Pale of Settlement', 'The restricted western zone of the Russian Empire where most Jews were required to reside.'),
  (5, 'pogrom', 'A violent riot targeting Jews, often with local participation and weak or complicit policing.'),
  (6, 'May Laws', 'The 1882 Russian restrictions that further limited Jewish residence, occupations, and rights after pogroms.'),
  (7, 'Bund', 'The Jewish Labor Bund, a socialist party that organized Yiddish-speaking workers and defended Jewish cultural autonomy.'),
  (8, 'Zionism', 'The movement for a Jewish national home, which drew many adherents from Eastern Europe after pogroms and exclusion.'),
  (9, 'emigration wave', 'The late nineteenth- and early twentieth-century departure of millions of East European Jews, especially to the Americas.'),
  (10, 'Holocaust in the East', 'The Nazi genocide of Jews across Poland, the Baltics, Ukraine, Belarus, and Russia, often by mass shooting as well as camps.'),
  (11, 'shtetl destruction', 'The wartime annihilation of small-town Jewish worlds that had structured East European Jewish culture for centuries.'),
  (12, 'Babi Yar', 'The ravine near Kyiv where Nazi forces and collaborators murdered tens of thousands of Jews in 1941.'),
  (13, 'Soviet Jewish identity', 'A twentieth-century condition in which religious institutions were suppressed while antisemitism and official nationality categories persisted.'),
  (14, 'memory politics', 'Later struggles over how pogroms, collaboration, rescue, and the Holocaust are commemorated in the region.')
) AS c(pos, front, back)
WHERE d.slug = 'slavic50';

-- =====================================================================
-- 7. Eastern and Central Europe
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'east-central'
CROSS JOIN (VALUES
  (0, 'Polish-Lithuanian Commonwealth', 'A vast early modern republic of nobles that joined the Polish Crown and the Grand Duchy of Lithuania.'),
  (1, 'liberum veto', 'The right of a single Commonwealth deputy to block legislation, a symbol of noble liberty and later state paralysis.'),
  (2, 'partitions of Poland', 'The late eighteenth-century division of the Commonwealth among Russia, Prussia, and Austria, ending its independence until 1918.'),
  (3, 'szlachta', 'The Polish-Lithuanian noble estate, unusually numerous and legally privileged compared with many European nobilities.'),
  (4, 'Habsburg Empire', 'The Central European monarchy that ruled Czech, Slovak, Polish, Ukrainian, Slovene, Croat, and other lands into 1918.'),
  (5, 'Czech National Revival', 'The nineteenth-century movement that rebuilt Czech language, scholarship, and national institutions under Habsburg rule.'),
  (6, 'Magyarization', 'Hungarian state efforts to assimilate non-Magyar peoples through language and schooling in the dual monarchy.'),
  (7, 'Baltic Germans', 'A long-dominant German-speaking elite in Estonia and Latvia whose power declined with nationalism and war.'),
  (8, 'interwar independence', 'The 1918-1939 period when Poland, Czechoslovakia, the Baltic states, and others existed as sovereign states between empires.'),
  (9, 'Sanacja', 'The authoritarian Polish regime associated with Jozef Pilsudski after the 1926 coup.'),
  (10, 'Munich Agreement', 'The 1938 deal that ceded Czechoslovakia''s Sudetenland to Nazi Germany without Czechoslovak consent.'),
  (11, 'Molotov-Ribbentrop Pact', 'The 1939 Nazi-Soviet nonaggression agreement with secret protocols that divided Eastern Europe into spheres.'),
  (12, 'Home Army', 'The main Polish underground resistance during World War II, loyal to the government-in-exile.'),
  (13, 'Warsaw Uprising', 'The 1944 Polish revolt against German occupation, crushed as Soviet forces waited across the Vistula.'),
  (14, 'people''s democracy', 'The postwar communist regimes installed in Eastern Europe under Soviet dominance, distinct in form from the USSR yet aligned with it.')
) AS c(pos, front, back)
WHERE d.slug = 'slavic50';

-- =====================================================================
-- 8. Former Yugoslavia
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'yugoslavia'
CROSS JOIN (VALUES
  (0, 'Yugoslavia', 'The twentieth-century South Slav state, first as a kingdom and later as a socialist federation.'),
  (1, 'Kingdom of Serbs, Croats, and Slovenes', 'The first Yugoslav state, formed in 1918 and renamed Yugoslavia in 1929.'),
  (2, 'South Slav idea', 'The nineteenth-century cultural-political hope that related Balkan peoples could form a shared state.'),
  (3, 'Tito', 'Josip Broz Tito, the partisan leader who headed socialist Yugoslavia and broke with Stalin in 1948.'),
  (4, 'Non-Aligned Movement', 'The Cold War grouping of states that refused formal alliance with either superpower, with Yugoslavia as a founder.'),
  (5, 'brotherhood and unity', 'The official Yugoslav slogan that promoted coexistence among the federation''s nations and nationalities.'),
  (6, 'self-management', 'The Yugoslav socialist model that claimed workers'' councils, not only central planners, directed enterprises.'),
  (7, 'Chetniks', 'Serbian royalist guerrillas in World War II, rivals of the communist Partisans and later a contested memory.'),
  (8, 'Ustasa', 'The fascist movement that ran the wartime Independent State of Croatia and carried out mass murder of Serbs, Jews, and Roma.'),
  (9, 'Partisans', 'The communist-led multiethnic resistance that defeated rivals and founded socialist Yugoslavia.'),
  (10, '1990s wars', 'The violent breakup of Yugoslavia, including wars in Slovenia, Croatia, Bosnia, and later Kosovo.'),
  (11, 'ethnic cleansing', 'The forced removal of a population from a territory through terror, expulsion, and murder, widely used in the 1990s wars.'),
  (12, 'Srebrenica', 'The 1995 massacre of Bosniak men and boys after the fall of a UN safe area, later adjudicated as genocide.'),
  (13, 'Dayton Agreement', 'The 1995 settlement that ended the Bosnian war and created a complex two-entity state.'),
  (14, 'Kosovo war', 'The 1998-1999 conflict between Serbian forces and the Kosovo Liberation Army, followed by NATO intervention and later independence claims.')
) AS c(pos, front, back)
WHERE d.slug = 'slavic50';

-- =====================================================================
-- 9. Caucasus and Central Asia
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'eurasia'
CROSS JOIN (VALUES
  (0, 'Caucasus', 'The mountain region between the Black and Caspian Seas, home to many languages and a long history of imperial contest.'),
  (1, 'Central Asia', 'The largely Turkic and Persianate region of steppes, oases, and mountains incorporated into the Russian and Soviet empires.'),
  (2, 'Russian conquest of the Caucasus', 'The nineteenth-century wars that subdued highland resistance and annexed Georgia, Armenia, Azerbaijan, and neighboring lands.'),
  (3, 'Imam Shamil', 'The Dagestani and Chechen leader of Caucasian resistance to Russian conquest in the mid-nineteenth century.'),
  (4, 'Great Game', 'The nineteenth-century rivalry between the Russian and British empires over Central and South Asia.'),
  (5, 'jadidism', 'A Muslim reform movement in the Russian Empire that promoted modern schools, print, and cultural renewal.'),
  (6, 'Soviet nationalities policy', 'The project of drawing republic borders, promoting titular languages, and also enforcing Moscow''s political control.'),
  (7, 'korenizatsiya', 'The early Soviet policy of promoting native cadres and languages in non-Russian republics, later reversed under Stalin.'),
  (8, 'titular nation', 'The nationality after which a Soviet republic was named, such as Kazakhs in Kazakhstan, even when they were not a majority.'),
  (9, 'deportation of peoples', 'Stalin-era forced removals of Chechens, Crimean Tatars, and other groups accused collectively of disloyalty.'),
  (10, 'Virgin Lands campaign', 'Khrushchev''s plan to plow Kazakh and Siberian steppe for grain, which transformed demography and ecology.'),
  (11, 'Aral Sea crisis', 'The ecological collapse caused by Soviet irrigation diversions, a lasting environmental legacy in Central Asia.'),
  (12, 'Islam in Soviet Eurasia', 'A religious tradition that survived official atheism through family practice, unofficial clergy, and later revival.'),
  (13, 'post-Soviet independence', 'The 1991 emergence of new states in the Caucasus and Central Asia after the USSR dissolved.'),
  (14, 'frozen conflict', 'A ceasefire without a political settlement, as in several Caucasus disputes after 1991.')
) AS c(pos, front, back)
WHERE d.slug = 'slavic50';

-- =====================================================================
-- 10. Post-Soviet Identities and Memory
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'postsoviet'
CROSS JOIN (VALUES
  (0, 'dissolution of the USSR', 'The 1991 collapse of the Soviet Union into fifteen independent states.'),
  (1, 'perestroika', 'Gorbachev''s restructuring reforms that loosened planning and censorship and unintentionally accelerated collapse.'),
  (2, 'glasnost', 'The late-Soviet policy of openness that allowed public criticism, historical debate, and a freer press.'),
  (3, 'shock therapy', 'Rapid market reforms of the 1990s that produced inflation, inequality, and oligarchic wealth alongside new consumer freedoms.'),
  (4, 'oligarch', 'A business magnate who acquired vast assets and political influence during post-Soviet privatization.'),
  (5, 'near abroad', 'A Russian political term for former Soviet republics, implying a special sphere of interest.'),
  (6, 'color revolution', 'A wave of post-Soviet protest movements, such as Georgia''s Rose Revolution and Ukraine''s Orange Revolution, that contested fraudulent elections.'),
  (7, 'Euromaidan', 'The 2013-2014 Ukrainian protests that began over European association and became a broader revolt against the Yanukovych government.'),
  (8, 'memory law', 'A statute that regulates how the past may be narrated, often protecting a national story of victimhood or heroism.'),
  (9, 'Soviet nostalgia', 'Longing for perceived stability, status, or everyday rituals of the USSR, mixed with silence about repression.'),
  (10, 'decommunization', 'Policies that remove communist symbols, rename places, and recast the Soviet past as occupation or crime.'),
  (11, 'language law', 'Legislation that elevates a state language in schools, media, and public life after imperial or Soviet bilingual hierarchies.'),
  (12, 'diaspora return', 'The movement or imagined homecoming of emigre communities to postcommunist homelands.'),
  (13, 'postsocialist city', 'An urban landscape where socialist housing, monuments, and factories coexist with malls, churches, and new inequality.'),
  (14, 'cultural identity after empire', 'The ongoing work of deciding which language, church, history, and Europe-or-Eurasia story a society claims as its own.')
) AS c(pos, front, back)
WHERE d.slug = 'slavic50';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'slavic50';
