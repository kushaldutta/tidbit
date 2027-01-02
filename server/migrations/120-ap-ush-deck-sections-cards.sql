-- Migration 120: AP US History full deck. Colonial America through the twenty-first century, with politics, economy, culture, and foreign policy.
-- Catalog class id hs-ap:ap_ush:ap26, slug ap-ush.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'hs-ap:ap_ush:ap26',
  'high-school-ap',
  'AP US History',
  'AP United States History',
  'ap26',
  'History'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'hs-ap:ap_ush:ap26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'hs-ap:ap_ush:ap26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'ap-ush',
  'AP US History',
  'American history from pre-Columbian societies to the present',
  'hs-ap:ap_ush:ap26',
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
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'ap-ush');

DELETE FROM public.tidbits
WHERE category_id = 'ap-ush';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-ush');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-ush');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('precol-col', 'Indigenous America and Colonization', 'Pre-contact societies, exploration, and colonial regions', 0),
  ('rev', 'Revolution and the New Nation', 'Imperial crisis, independence, and the Constitution', 1),
  ('early-rep', 'Early Republic and Market Revolution', 'Party politics, expansion, and economic change', 2),
  ('antebellum', 'Antebellum Reform, Expansion, and Sectional Crisis', 'Democracy, slavery, and westward expansion', 3),
  ('civil-recon', 'Civil War and Reconstruction', 'Secession, war, emancipation, and Reconstruction politics', 4),
  ('gilded', 'Gilded Age and Progressive Era', 'Industrialization, immigration, and reform', 5),
  ('empire-wwi', 'Empire, World War I, and the 1920s', 'Imperialism, war, and cultural conflict', 6),
  ('depress-wwii', 'Depression, New Deal, and World War II', 'Economic collapse, reform, and global war', 7),
  ('cold-war', 'Cold War and Civil Rights', 'Containment, social movements, and Vietnam', 8),
  ('recent', 'Late Twentieth Century to the Present', 'Conservatism, globalization, and post-Cold War America', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'ap-ush'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Indigenous America and Colonization
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'precol-col'
CROSS JOIN (VALUES
  (0, 'three-sister farming', 'Maize, beans, and squash agriculture that supported large Indigenous populations.'),
  (1, 'Columbian Exchange', 'Transfer of plants, animals, people, and diseases between hemispheres after 1492.'),
  (2, 'encomienda', 'A Spanish labor system that granted settlers control over Indigenous communities.'),
  (3, 'Pueblo Revolt', 'A 1680 uprising that temporarily expelled Spanish colonists from New Mexico.'),
  (4, 'joint-stock company', 'An investment vehicle that financed English colonization, such as the Virginia Company.'),
  (5, 'Jamestown', 'The first permanent English settlement, founded in 1607.'),
  (6, 'House of Burgesses', 'The elected assembly in Virginia, an early representative institution.'),
  (7, 'indentured servitude', 'Labor contracted for a term of years in exchange for passage and upkeep.'),
  (8, 'Bacon Rebellion', 'A 1676 Virginia uprising that exposed tensions between elites and poorer settlers.'),
  (9, 'Puritan covenant', 'The idea that a community was bound to God and to one another.'),
  (10, 'Mayflower Compact', 'A 1620 agreement to form a civil government among Plymouth settlers.'),
  (11, 'city upon a hill', 'John Winthrop''s image of a model godly community.'),
  (12, 'mercantilism', 'An economic system in which colonies served the mother country''s wealth and power.'),
  (13, 'Navigation Acts', 'English laws that restricted colonial trade to benefit England.'),
  (14, 'Middle Passage', 'The forced voyage of enslaved Africans across the Atlantic.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-ush';

-- =====================================================================
-- 2. Revolution and the New Nation
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'rev'
CROSS JOIN (VALUES
  (0, 'French and Indian War', 'The North American theater of the Seven Years War, ending in 1763.'),
  (1, 'Proclamation of 1763', 'A British ban on colonial settlement west of the Appalachians.'),
  (2, 'Stamp Act', 'A 1765 tax on printed materials that provoked colonial protest.'),
  (3, 'virtual representation', 'The British claim that Parliament represented all subjects, including colonists.'),
  (4, 'Boston Tea Party', 'A 1773 protest against the Tea Act.'),
  (5, 'Intolerable Acts', 'Punitive British laws after the Tea Party, including closing Boston Harbor.'),
  (6, 'Common Sense', 'Thomas Paine''s 1776 pamphlet arguing for independence.'),
  (7, 'Declaration of Independence', 'The 1776 statement of natural rights and separation from Britain.'),
  (8, 'Articles of Confederation', 'The first U.S. governing framework, with a weak central government.'),
  (9, 'Northwest Ordinance', 'A 1787 law organizing western territory and banning slavery there.'),
  (10, 'Shays Rebellion', 'A 1786-87 uprising that highlighted the Confederation''s weakness.'),
  (11, 'Great Compromise', 'The Constitutional Convention deal creating a bicameral Congress.'),
  (12, 'Three-Fifths Compromise', 'Counting enslaved people as three-fifths of a person for representation and taxation.'),
  (13, 'Federalist Papers', 'Essays defending ratification of the Constitution.'),
  (14, 'Bill of Rights', 'The first ten amendments, added in 1791 to protect individual liberties.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-ush';

-- =====================================================================
-- 3. Early Republic and Market Revolution
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'early-rep'
CROSS JOIN (VALUES
  (0, 'Hamilton financial plan', 'Assumption of state debts, a national bank, and tariffs to strengthen the federal government.'),
  (1, 'Whiskey Rebellion', 'A 1794 protest against a federal excise tax, suppressed by Washington.'),
  (2, 'Farewell Address', 'Washington''s warning against permanent alliances and party spirit.'),
  (3, 'Alien and Sedition Acts', '1798 laws that restricted immigrants and criticism of the government.'),
  (4, 'Kentucky and Virginia Resolutions', 'State claims that they could judge federal laws unconstitutional.'),
  (5, 'Marbury v. Madison', 'The 1803 case that established judicial review.'),
  (6, 'Louisiana Purchase', 'The 1803 acquisition of a vast western territory from France.'),
  (7, 'War of 1812', 'A conflict with Britain that boosted nationalism and weakened Native resistance in the West.'),
  (8, 'Monroe Doctrine', 'An 1823 warning against further European colonization in the Americas.'),
  (9, 'Missouri Compromise', 'An 1820 deal admitting Missouri as a slave state and Maine as a free state.'),
  (10, 'market revolution', 'Early-19th-century growth of commercial agriculture, factories, and transportation.'),
  (11, 'Erie Canal', 'A waterway linking the Great Lakes to the Hudson River, completed in 1825.'),
  (12, 'Lowell mills', 'Textile factories that employed young women in early industrial New England.'),
  (13, 'cult of domesticity', 'An ideal that assigned middle-class women to the home and moral influence.'),
  (14, 'Second Great Awakening', 'A religious revival that inspired reform movements.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-ush';

-- =====================================================================
-- 4. Antebellum Reform, Expansion, and Sectional Crisis
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'antebellum'
CROSS JOIN (VALUES
  (0, 'Jacksonian democracy', 'Expanded white male suffrage and a stronger presidency in the 1820s-30s.'),
  (1, 'spoils system', 'Rewarding political supporters with government jobs.'),
  (2, 'Indian Removal Act', 'An 1830 law that led to forced relocation of southeastern Native nations.'),
  (3, 'Trail of Tears', 'The deadly forced march of the Cherokee and other nations to Indian Territory.'),
  (4, 'nullification crisis', 'South Carolina''s challenge to federal tariffs in 1832-33.'),
  (5, 'abolitionism', 'The movement to end slavery.'),
  (6, 'Seneca Falls Convention', 'An 1848 women''s rights meeting that issued the Declaration of Sentiments.'),
  (7, 'manifest destiny', 'The belief that the United States was destined to expand across the continent.'),
  (8, 'Mexican-American War', 'An 1846-48 war that added vast southwestern territory.'),
  (9, 'Wilmot Proviso', 'A failed proposal to ban slavery in territory taken from Mexico.'),
  (10, 'Compromise of 1850', 'A package including California statehood, a stronger Fugitive Slave Act, and popular sovereignty in Utah and New Mexico.'),
  (11, 'Kansas-Nebraska Act', 'An 1854 law that repealed the Missouri Compromise line and allowed popular sovereignty.'),
  (12, 'Bleeding Kansas', 'Violent conflict between proslavery and antislavery settlers.'),
  (13, 'Dred Scott decision', 'An 1857 ruling that African Americans were not citizens and Congress could not ban slavery in the territories.'),
  (14, 'John Brown raid', 'An 1859 attack on Harpers Ferry intended to spark a slave uprising.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-ush';

-- =====================================================================
-- 5. Civil War and Reconstruction
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'civil-recon'
CROSS JOIN (VALUES
  (0, 'secession', 'Southern states leaving the Union after Lincoln''s election.'),
  (1, 'Fort Sumter', 'The April 1861 attack that began the Civil War.'),
  (2, 'Anaconda Plan', 'The Union strategy of blockade and control of the Mississippi.'),
  (3, 'Emancipation Proclamation', 'Lincoln''s 1863 order freeing enslaved people in rebelling areas.'),
  (4, 'Gettysburg', 'A July 1863 Union victory that turned the war in the East.'),
  (5, 'Sherman March', 'The 1864 campaign of destruction through Georgia.'),
  (6, 'Appomattox', 'Lee''s surrender to Grant in April 1865.'),
  (7, 'Thirteenth Amendment', 'The amendment that abolished slavery.'),
  (8, 'Fourteenth Amendment', 'Citizenship, due process, and equal protection.'),
  (9, 'Fifteenth Amendment', 'Voting rights that could not be denied by race.'),
  (10, 'Freedmen Bureau', 'A federal agency that aided formerly enslaved people.'),
  (11, 'black codes', 'Southern laws that restricted the freedom of African Americans after the war.'),
  (12, 'Radical Reconstruction', 'Congressional Reconstruction that imposed military rule and new state constitutions in the South.'),
  (13, 'Compromise of 1877', 'The deal that ended Reconstruction and withdrew federal troops from the South.'),
  (14, 'sharecropping', 'A labor system in which tenants farmed land for a share of the crop, often trapping them in debt.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-ush';

-- =====================================================================
-- 6. Gilded Age and Progressive Era
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'gilded'
CROSS JOIN (VALUES
  (0, 'transcontinental railroad', 'The 1869 rail link that accelerated western settlement and markets.'),
  (1, 'Homestead Act', 'An 1862 law offering western land to settlers who improved it.'),
  (2, 'Dawes Act', 'An 1887 law that broke up tribal lands into individual allotments.'),
  (3, 'Wounded Knee', 'An 1890 massacre of Lakota people by U.S. troops.'),
  (4, 'vertical integration', 'Controlling every stage of production, as Carnegie did in steel.'),
  (5, 'horizontal integration', 'Buying competitors in the same industry, as Rockefeller did in oil.'),
  (6, 'Social Darwinism', 'Applying survival-of-the-fittest ideas to justify inequality.'),
  (7, 'Gospel of Wealth', 'Carnegie''s argument that the rich should use fortunes for public good.'),
  (8, 'Knights of Labor', 'A broad labor organization of the 1880s.'),
  (9, 'American Federation of Labor', 'A craft-union federation led by Samuel Gompers.'),
  (10, 'Haymarket affair', 'An 1886 Chicago bombing that damaged the labor movement''s reputation.'),
  (11, 'Pullman Strike', 'An 1894 railroad strike broken with federal troops.'),
  (12, 'Populist Party', 'A farmers'' party that sought railroad regulation, free silver, and political reform.'),
  (13, 'Progressivism', 'Early-20th-century reform targeting corruption, monopoly, and social problems.'),
  (14, 'muckrakers', 'Journalists who exposed corruption and industrial abuses.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-ush';

-- =====================================================================
-- 7. Empire, World War I, and the 1920s
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'empire-wwi'
CROSS JOIN (VALUES
  (0, 'Spanish-American War', 'An 1898 war that made the United States an overseas imperial power.'),
  (1, 'Open Door policy', 'A U.S. call for equal commercial access to China.'),
  (2, 'Roosevelt Corollary', 'A claim that the United States could intervene in Latin America.'),
  (3, 'Panama Canal', 'A canal completed in 1914 after U.S. support for Panamanian independence.'),
  (4, 'Lusitania', 'A British liner sunk in 1915, increasing U.S. anger at Germany.'),
  (5, 'Zimmermann telegram', 'A German proposal of alliance with Mexico that pushed the U.S. toward war.'),
  (6, 'Fourteen Points', 'Wilson''s program for a postwar peace, including a League of Nations.'),
  (7, 'Treaty of Versailles', 'The 1919 treaty that the U.S. Senate rejected.'),
  (8, 'Red Scare', 'Postwar fear of radicalism that led to raids and deportations.'),
  (9, 'Great Migration', 'Movement of African Americans from the South to northern and western cities.'),
  (10, 'Harlem Renaissance', 'A flowering of African American art, literature, and music in the 1920s.'),
  (11, 'Scopes trial', 'A 1925 case over teaching evolution that symbolized cultural conflict.'),
  (12, 'National Origins Act', 'A 1924 immigration law that set quotas favoring northern and western Europe.'),
  (13, 'flapper', 'A 1920s image of a young woman challenging Victorian norms.'),
  (14, 'buying on margin', 'Purchasing stocks with borrowed money, contributing to the 1929 crash.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-ush';

-- =====================================================================
-- 8. Depression, New Deal, and World War II
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'depress-wwii'
CROSS JOIN (VALUES
  (0, 'Great Depression', 'The severe economic collapse that began in 1929.'),
  (1, 'Hoovervilles', 'Shantytowns named in criticism of President Hoover.'),
  (2, 'New Deal', 'Roosevelt''s program of relief, recovery, and reform.'),
  (3, 'FDIC', 'Federal deposit insurance created to restore confidence in banks.'),
  (4, 'CCC', 'Civilian Conservation Corps, a jobs program for young men.'),
  (5, 'Social Security Act', 'A 1935 law creating old-age pensions and unemployment insurance.'),
  (6, 'Wagner Act', 'A 1935 law protecting workers'' right to organize and bargain collectively.'),
  (7, 'court-packing plan', 'Roosevelt''s failed 1937 attempt to add justices to the Supreme Court.'),
  (8, 'Dust Bowl', 'Drought and soil erosion that devastated the southern Plains in the 1930s.'),
  (9, 'neutrality acts', '1930s laws intended to keep the United States out of foreign wars.'),
  (10, 'Lend-Lease', 'A 1941 program supplying Allies while the U.S. was still officially neutral.'),
  (11, 'Pearl Harbor', 'The December 7, 1941 attack that brought the United States into World War II.'),
  (12, 'Japanese American incarceration', 'Forced removal and confinement of Japanese Americans during the war.'),
  (13, 'D-Day', 'The June 6, 1944 Allied invasion of Normandy.'),
  (14, 'Manhattan Project', 'The secret program that developed the atomic bomb.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-ush';

-- =====================================================================
-- 9. Cold War and Civil Rights
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'cold-war'
CROSS JOIN (VALUES
  (0, 'containment', 'The policy of preventing the spread of communism.'),
  (1, 'Truman Doctrine', 'Aid to countries resisting communist pressure, first Greece and Turkey.'),
  (2, 'Marshall Plan', 'U.S. economic aid to rebuild Western Europe after World War II.'),
  (3, 'NATO', 'A 1949 mutual-defense alliance of the United States, Canada, and Western European nations.'),
  (4, 'Korean War', 'A 1950-53 conflict that ended in an armistice near the 38th parallel.'),
  (5, 'McCarthyism', 'Senator Joseph McCarthy''s campaign of accusations of communist subversion.'),
  (6, 'Brown v. Board of Education', 'The 1954 ruling that school segregation was unconstitutional.'),
  (7, 'Montgomery bus boycott', 'A 1955-56 protest sparked by Rosa Parks''s arrest.'),
  (8, 'Civil Rights Act of 1964', 'A law banning discrimination in public accommodations and employment.'),
  (9, 'Voting Rights Act of 1965', 'A law that attacked barriers to African American voting.'),
  (10, 'Great Society', 'Johnson''s domestic program, including Medicare and anti-poverty measures.'),
  (11, 'Gulf of Tonkin Resolution', 'A 1964 authorization that expanded U.S. involvement in Vietnam.'),
  (12, 'Tet Offensive', 'A 1968 attack that undermined public confidence in the Vietnam War.'),
  (13, 'Watergate', 'The scandal that led to Nixon''s resignation in 1974.'),
  (14, 'detente', 'A relaxation of Cold War tensions in the 1970s.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-ush';

-- =====================================================================
-- 10. Late Twentieth Century to the Present
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'recent'
CROSS JOIN (VALUES
  (0, 'Reagan Revolution', '1980s conservatism emphasizing tax cuts, deregulation, and military buildup.'),
  (1, 'supply-side economics', 'The idea that tax cuts and incentives would spur growth.'),
  (2, 'Iran-Contra affair', 'A scandal involving secret arms sales and funding of Nicaraguan Contras.'),
  (3, 'end of the Cold War', 'The collapse of communist regimes in Eastern Europe and the Soviet Union, 1989-91.'),
  (4, 'Persian Gulf War', 'A 1991 U.S.-led war that expelled Iraq from Kuwait.'),
  (5, 'NAFTA', 'A 1994 free-trade agreement among the United States, Canada, and Mexico.'),
  (6, 'Contract with America', 'A 1994 Republican legislative agenda.'),
  (7, 'impeachment of Clinton', 'The 1998 House impeachment, followed by Senate acquittal.'),
  (8, 'September 11 attacks', 'The 2001 terrorist attacks that reshaped U.S. foreign and domestic policy.'),
  (9, 'Patriot Act', 'A 2001 law expanding surveillance and investigative powers.'),
  (10, 'Iraq War', 'The 2003 invasion that toppled Saddam Hussein.'),
  (11, 'Great Recession', 'The severe economic downturn of 2007-09.'),
  (12, 'Affordable Care Act', 'The 2010 health-care reform law.'),
  (13, 'Obergefell v. Hodges', 'The 2015 ruling that same-sex marriage is a constitutional right.'),
  (14, 'globalization', 'Increasing worldwide economic, cultural, and technological integration.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-ush';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'ap-ush';
