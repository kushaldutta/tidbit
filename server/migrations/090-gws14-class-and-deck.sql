-- Migration 090: GWS 14 — Gender, Sexuality, and Race in Global Political Issues, full deck.
-- Catalog class id uc-berkeley:gws14:fa26, slug gws14.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'uc-berkeley:gws14:fa26',
  'uc-berkeley',
  'GWS 14',
  'Gender, Sexuality, and Race in Global Political Issues',
  'fa26',
  'Gender and Women''s Studies'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'uc-berkeley:gws14:fa26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'uc-berkeley:gws14:fa26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'gws14',
  'GWS 14',
  'Gender, Sexuality, and Race in Global Political Issues',
  'uc-berkeley:gws14:fa26',
  'system',
  true,
  '🌐',
  0
)
ON CONFLICT (slug) DO UPDATE SET
  title       = EXCLUDED.title,
  description = EXCLUDED.description,
  class_id    = EXCLUDED.class_id,
  cover_emoji = EXCLUDED.cover_emoji;

DELETE FROM public.saved_tidbits
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'gws14');

DELETE FROM public.tidbits
WHERE category_id = 'gws14';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'gws14');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'gws14');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('gender', 'Gender, Sex, and Social Construction', 'Sex categories, gender norms, performativity, and embodiment', 0),
  ('sexuality', 'Sexuality and Heteronormativity', 'Sexual identities, norms, regulation, and stigma', 1),
  ('race', 'Racialization and Racism', 'Race as process, colonial categories, and structural racism', 2),
  ('intersectionality', 'Intersectionality and Power', 'Overlapping systems, standpoint, privilege, and coalition', 3),
  ('nation', 'Nation, Empire, and Borders', 'Nationalism, colonialism, citizenship, and gendered borders', 4),
  ('war', 'War, Security, and Militarism', 'Gendered war, securitization, occupation, and sexual violence', 5),
  ('religion', 'Religion, Communal Conflict, and the State', 'Communalism, secularism, religious nationalism, and gendered piety', 6),
  ('migration', 'Migration, Diaspora, and Citizenship', 'Displacement, labor migration, asylum, and gendered mobility', 7),
  ('movements', 'Social Movements and Resistance', 'Feminist, queer, anti-racist, and transnational organizing', 8),
  ('rights', 'Human Rights, Humanitarianism, and NGOs', 'Rights claims, aid politics, CEDAW, and the politics of rescue', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'gws14'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Gender, Sex, and Social Construction
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'gender'
CROSS JOIN (VALUES
  (0, 'sex assigned at birth', 'A legal and medical classification, usually male or female, based on observed anatomy and recorded on documents.'),
  (1, 'gender', 'A social system of meanings, roles, and power attached to bodies, not a simple synonym for biological sex.'),
  (2, 'gender identity', 'A person''s internal sense of being a woman, man, both, neither, or another gender.'),
  (3, 'gender expression', 'How a person presents gender through clothing, speech, movement, and other social cues.'),
  (4, 'social construction', 'The idea that categories treated as natural are made and maintained through institutions, language, and repeated practice.'),
  (5, 'gender binary', 'The classification of people as only women or only men, which erases intersex, trans, and nonbinary lives.'),
  (6, 'intersex', 'A person born with sex traits that do not fit typical medical definitions of male or female.'),
  (7, 'cisgender', 'A person whose gender identity matches the sex they were assigned at birth.'),
  (8, 'transgender', 'A person whose gender identity differs from the sex they were assigned at birth.'),
  (9, 'nonbinary', 'A gender identity outside the exclusive categories of woman and man.'),
  (10, 'gender performativity', 'The theory that gender is produced through repeated acts, speech, and norms rather than expressing a fixed inner essence.'),
  (11, 'hegemonic masculinity', 'The culturally exalted form of manhood that legitimates hierarchy among men and dominance over women and gender minorities.'),
  (12, 'emphasized femininity', 'A form of femininity organized around compliance with patriarchal ideals of attractiveness, care, and deference.'),
  (13, 'patriarchy', 'A social order in which men as a group hold disproportionate political, economic, and household power.'),
  (14, 'misgendering', 'Referring to someone with gendered language or categories that conflict with their gender identity.')
) AS c(pos, front, back)
WHERE d.slug = 'gws14';

-- =====================================================================
-- 2. Sexuality and Heteronormativity
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'sexuality'
CROSS JOIN (VALUES
  (0, 'sexuality', 'The domain of desire, identity, practice, and social regulation related to erotic life.'),
  (1, 'sexual orientation', 'A lasting pattern of emotional, romantic, or sexual attraction, such as lesbian, gay, bisexual, queer, or heterosexual.'),
  (2, 'heteronormativity', 'The assumption that heterosexuality is the default, natural, and preferred organization of intimacy and kinship.'),
  (3, 'heterosexism', 'Prejudice or institutional bias that treats heterosexuality as superior and other sexualities as deviant.'),
  (4, 'homophobia', 'Fear, hostility, or discrimination directed at people perceived as gay, lesbian, or otherwise nonheterosexual.'),
  (5, 'compulsory heterosexuality', 'The social pressure that channels people, especially women, into heterosexual relationships as if no other path were legitimate.'),
  (6, 'queer', 'A reclaimed umbrella term for nonnormative genders and sexualities, and a critique of fixed identity categories.'),
  (7, 'coming out', 'The process of disclosing a stigmatized sexual or gender identity, which can be ongoing rather than a single event.'),
  (8, 'respectability politics', 'A strategy of seeking acceptance by conforming to dominant norms of gender, sexuality, and family.'),
  (9, 'sexual citizenship', 'The idea that rights, recognition, and belonging depend partly on whether one''s sexuality is treated as legitimate.'),
  (10, 'sodomy law', 'A criminal statute that historically punished same-sex or nonprocreative sex and marked those acts as deviant.'),
  (11, 'HIV stigma', 'Social blame and exclusion attached to HIV, often fused with homophobia, racism, and moral judgments about sex.'),
  (12, 'reproductive sexuality', 'A normative frame that treats sex as legitimate mainly when it can produce children inside marriage.'),
  (13, 'asexuality', 'A sexual orientation characterized by little or no sexual attraction to others.'),
  (14, 'sexual script', 'A culturally learned sequence of expected behaviors that tells people how a sexual encounter is supposed to unfold.')
) AS c(pos, front, back)
WHERE d.slug = 'gws14';

-- =====================================================================
-- 3. Racialization and Racism
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'race'
CROSS JOIN (VALUES
  (0, 'race', 'A social and political category that groups people by imputed ancestry and appearance, not a biological essence.'),
  (1, 'racialization', 'The process of assigning racial meaning to bodies, places, religions, or practices and ranking them.'),
  (2, 'racism', 'A system of advantage and harm organized by racial hierarchy, operating through institutions as well as individual prejudice.'),
  (3, 'structural racism', 'Durable inequalities produced by laws, markets, schools, policing, and other institutions even without explicit hatred.'),
  (4, 'colonial racial order', 'A hierarchy built by empires that classified colonized peoples as inferior to justify rule, labor extraction, and land seizure.'),
  (5, 'scientific racism', 'The discredited use of biology and measurement to claim that racial inequality is natural.'),
  (6, 'one-drop rule', 'A U.S. classification practice that treated any African ancestry as making a person Black.'),
  (7, 'model minority myth', 'A stereotype that some Asian groups succeed by culture alone, used to deny racism and divide communities of color.'),
  (8, 'Islamophobia', 'Hostility or discrimination directed at Muslims or people racialized as Muslim, often fused with security politics.'),
  (9, 'antisemitism', 'Prejudice, conspiracy thinking, or violence directed at Jews as a racialized religious people.'),
  (10, 'colorblind racism', 'A claim that race no longer matters, which can hide ongoing unequal outcomes.'),
  (11, 'white supremacy', 'A political and cultural order that treats whiteness as the unmarked norm and source of legitimate authority.'),
  (12, 'ethnicity', 'A shared sense of peoplehood based on language, history, religion, or culture, which can overlap with or diverge from race.'),
  (13, 'passing', 'Being perceived as a member of a dominant racial or gender category despite another lived identity.'),
  (14, 'stereotype threat', 'The performance cost that can appear when people fear confirming a negative group stereotype.')
) AS c(pos, front, back)
WHERE d.slug = 'gws14';

-- =====================================================================
-- 4. Intersectionality and Power
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'intersectionality'
CROSS JOIN (VALUES
  (0, 'intersectionality', 'An analytic that treats race, gender, class, sexuality, and nation as mutually constituting systems of power, not separate add-ons.'),
  (1, 'matrix of domination', 'The interlocking institutions and ideologies that organize oppression across several axes at once.'),
  (2, 'standpoint', 'The claim that social location shapes what people can see about power, so marginalized knowledge can reveal hidden structures.'),
  (3, 'privilege', 'Unearned advantages that attach to dominant identities and often remain invisible to those who hold them.'),
  (4, 'double jeopardy', 'The compounded disadvantage of occupying more than one marginalized position, such as being a Black woman in a racist and sexist order.'),
  (5, 'coalition', 'A political alliance among groups that keep distinct interests while acting together against a shared structure.'),
  (6, 'identity politics', 'Organizing around shared social location and experience, often criticized when it ignores internal difference.'),
  (7, 'essentialism', 'Treating a group as if it had one fixed nature, which erases internal diversity and historical change.'),
  (8, 'strategic essentialism', 'Temporarily presenting a group as unified in order to make a political claim, while knowing the unity is constructed.'),
  (9, 'tokenism', 'Including a few members of a marginalized group as symbols of inclusion without shifting power.'),
  (10, 'microaggression', 'A brief, often everyday slight that communicates a stereotype or exclusion based on identity.'),
  (11, 'allyship', 'Ongoing support by people with relative privilege that follows the leadership of those most affected.'),
  (12, 'kyriarchy', 'A term for interconnected systems of domination that extend beyond a single patriarch-versus-woman model.'),
  (13, 'situated knowledge', 'The idea that all knowledge comes from a particular social and historical position rather than a view from nowhere.'),
  (14, 'redistribution and recognition', 'Two justice claims: changing material inequality, and changing cultural status and respect.')
) AS c(pos, front, back)
WHERE d.slug = 'gws14';

-- =====================================================================
-- 5. Nation, Empire, and Borders
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'nation'
CROSS JOIN (VALUES
  (0, 'nation', 'An imagined political community that claims shared history, culture, or destiny and often seeks a state.'),
  (1, 'nationalism', 'A political project that treats the nation as the primary unit of loyalty and sovereignty.'),
  (2, 'imagined community', 'Benedict Anderson''s idea that nations are socially constructed because members never meet most fellow members yet feel kinship.'),
  (3, 'colonialism', 'The seizure of land and rule over peoples by an external power, usually for extraction and settlement.'),
  (4, 'settler colonialism', 'A colonial formation that seeks to replace Indigenous peoples on the land rather than only extract labor or tribute.'),
  (5, 'postcolonial', 'A condition and critique after formal empire, in which colonial hierarchies often persist in new forms.'),
  (6, 'Orientalism', 'Edward Said''s term for Western representations that construct the East as exotic, backward, and available for rule.'),
  (7, 'border', 'A political line that sorts people into citizens and outsiders and is enforced through documents, policing, and violence.'),
  (8, 'citizenship', 'Legal membership in a state, which distributes rights and is often gendered and racialized in practice.'),
  (9, 'national honor', 'A gendered political language that treats women''s bodies as symbols of the nation that men must protect or avenge.'),
  (10, 'militarized masculinity', 'A gender ideal that links manhood to combat, protection, and willingness to use force for the nation.'),
  (11, 'reproductive nationalism', 'Policies and discourses that treat women''s fertility as a resource for the nation''s demographic future.'),
  (12, 'partition', 'Division of a territory into new states, often along religious or ethnic lines, with mass displacement and gendered violence.'),
  (13, 'diaspora', 'A dispersed people that maintains ties of memory, kinship, or politics to a real or imagined homeland.'),
  (14, 'banal nationalism', 'Everyday flags, maps, sports, and language that reproduce national belonging without dramatic ceremony.')
) AS c(pos, front, back)
WHERE d.slug = 'gws14';

-- =====================================================================
-- 6. War, Security, and Militarism
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'war'
CROSS JOIN (VALUES
  (0, 'securitization', 'The process of framing an issue as an existential threat so extraordinary measures become politically acceptable.'),
  (1, 'militarism', 'A social order that valorizes military solutions, institutions, and values in civilian life.'),
  (2, 'just war narrative', 'A moral story that presents some wars as necessary protection, often hiding civilian harm and gendered costs.'),
  (3, 'civilian', 'A person not taking direct part in hostilities; in modern wars civilians, including women and children, make up a large share of casualties.'),
  (4, 'sexual violence in war', 'Rape and other sexual harm used as a weapon, a spoil, or a byproduct of militarized power, not only as private crime.'),
  (5, 'rape as a weapon of war', 'Organized sexual violence intended to terrorize, humiliate, or destroy a community''s social fabric.'),
  (6, 'comfort women', 'Women and girls forced into sexual slavery by the Japanese military in the 1930s and 1940s, a still-contested historical injustice.'),
  (7, 'occupation', 'Military control of a territory and population, which reshapes daily gendered labor, movement, and risk.'),
  (8, 'checkpoint', 'A security barrier that regulates movement and often exposes women and gender minorities to delay, humiliation, or assault.'),
  (9, 'drone warfare', 'Remote lethal force that distances operators from targets and raises questions about civilian harm and accountability.'),
  (10, 'war on terror', 'A post-2001 security frame that expanded surveillance, detention, and war while racializing Muslims and Arabs as threats.'),
  (11, 'security feminism', 'A contested politics that uses women''s rights language to justify military intervention.'),
  (12, 'refugee warrior discourse', 'A narrative that treats displaced men as security threats while treating women and children as the only legitimate victims.'),
  (13, 'demobilization', 'The return of fighters to civilian life, which often reimposes patriarchal household roles and sidelines women combatants.'),
  (14, 'peacekeeping', 'International deployment meant to stabilize a conflict, which can still reproduce gendered hierarchies and abuse.')
) AS c(pos, front, back)
WHERE d.slug = 'gws14';

-- =====================================================================
-- 7. Religion, Communal Conflict, and the State
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'religion'
CROSS JOIN (VALUES
  (0, 'communalism', 'Politics that organizes conflict around religious communities and treats those communities as rival political blocs.'),
  (1, 'religious nationalism', 'A fusion of faith and nation that claims the state should embody one religious people.'),
  (2, 'secularism', 'A principle of separating religious authority from state power, applied unevenly across countries and often gendered in practice.'),
  (3, 'Hindu-Muslim conflict', 'A South Asian political history in which religious identity, colonial classification, and party mobilization have produced riots, partition memory, and electoral polarization.'),
  (4, 'pogrom', 'An organized massacre or riot targeting a religious or ethnic minority, often with state neglect or complicity.'),
  (5, 'blasphemy law', 'A statute that criminalizes insult to religion and can be used to police minorities, women, and dissenters.'),
  (6, 'personal status law', 'Family law administered through religious authorities, often governing marriage, divorce, and inheritance in gendered ways.'),
  (7, 'veiling politics', 'Public conflict over women''s dress that treats cloth as a symbol of piety, modernity, honor, or state identity.'),
  (8, 'piety movement', 'A religious revival in which women cultivate devout practice, sometimes expanding agency inside conservative norms.'),
  (9, 'fundamentalism', 'A modern project that claims to restore an authentic religious past, often by regulating gender and sexuality.'),
  (10, 'sectarianism', 'Political division among religious subgroups, such as Sunni and Shia, that can be intensified by states and wars.'),
  (11, 'minority protection', 'Legal or international claims that a religious community needs safeguards against majority rule.'),
  (12, 'conversion politics', 'Conflict over changing religion, often tied to marriage, caste, and fears of demographic threat.'),
  (13, 'sacred space conflict', 'Disputes over holy sites that fuse archaeology, worship, and national sovereignty.'),
  (14, 'religious freedom claim', 'A rights argument that can protect worship and also be used to deny equality in gender and sexuality.')
) AS c(pos, front, back)
WHERE d.slug = 'gws14';

-- =====================================================================
-- 8. Migration, Diaspora, and Citizenship
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'migration'
CROSS JOIN (VALUES
  (0, 'forced migration', 'Movement compelled by war, persecution, disaster, or dispossession rather than freely chosen opportunity.'),
  (1, 'refugee', 'A person outside their country with a well-founded fear of persecution on protected grounds, as defined in international law.'),
  (2, 'asylum seeker', 'A person who has requested refugee protection and is waiting for a legal decision.'),
  (3, 'internally displaced person', 'Someone forced from home who remains inside their own country and therefore falls outside the refugee convention.'),
  (4, 'labor migrant', 'A person who moves primarily to work, often under temporary visas that limit rights and family unity.'),
  (5, 'feminization of migration', 'The growing share of women moving independently for work, especially in care, domestic labor, and factories.'),
  (6, 'global care chain', 'A transnational series of care jobs in which migrant women care for children or elders abroad while others care for their own families at home.'),
  (7, 'remittance', 'Money sent home by migrants, which can sustain households and also create new gendered obligations.'),
  (8, 'undocumented status', 'Lack of legal authorization to reside or work, which increases exploitability and fear of reporting abuse.'),
  (9, 'family reunification', 'A legal path that lets citizens or residents sponsor relatives, often structured around a male breadwinner model.'),
  (10, 'detention', 'Confinement of migrants or asylum seekers, which can separate families and expose people to gendered violence.'),
  (11, 'deportation', 'Forced removal by the state, used as both immigration control and a political performance of sovereignty.'),
  (12, 'sanctuary', 'A local practice of limiting cooperation with deportation authorities to protect residents.'),
  (13, 'second generation', 'Children of migrants who grow up in the destination country and negotiate belonging across two national frames.'),
  (14, 'brain drain', 'The emigration of trained workers, which can deplete origin countries of nurses, teachers, and other skilled labor.')
) AS c(pos, front, back)
WHERE d.slug = 'gws14';

-- =====================================================================
-- 9. Social Movements and Resistance
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'movements'
CROSS JOIN (VALUES
  (0, 'social movement', 'Sustained collective action that challenges authorities, culture, or institutions outside routine electoral politics.'),
  (1, 'feminist movement', 'Organizing that seeks to end gender hierarchy and expand freedom for women and gender minorities.'),
  (2, 'first-wave feminism', 'Nineteenth- and early twentieth-century campaigns centered on suffrage, property, and legal personhood.'),
  (3, 'second-wave feminism', 'Mid- to late-twentieth-century organizing around workplace equality, reproduction, sexuality, and consciousness-raising.'),
  (4, 'third-wave feminism', 'A later current that emphasized intersectionality, sex positivity, and critique of a single universal womanhood.'),
  (5, 'womanism', 'A Black feminist tradition that centers the survival and flourishing of Black women and communities, not only gender alone.'),
  (6, 'queer liberation', 'Movements that reject assimilation to heterosexual norms and demand transformation of sexual and gender order.'),
  (7, 'Stonewall uprising', 'The 1969 New York protests after a police raid on a gay bar, a landmark in modern LGBTQ organizing.'),
  (8, 'consciousness-raising', 'A small-group practice of sharing personal experience to reveal shared political structures.'),
  (9, 'NGO-ization', 'The shift of movement energy into professional nongovernmental organizations, which can win resources and also tame dissent.'),
  (10, 'transnational feminism', 'Feminist politics that links local struggles across borders without assuming one Western model of emancipation.'),
  (11, 'solidarity', 'Political support across difference that does not require sameness of identity or experience.'),
  (12, 'backlash', 'Organized reaction against movement gains, often targeting gender, sexuality, and racial justice together.'),
  (13, 'direct action', 'Tactics such as sit-ins, strikes, or blockades that confront power outside official channels.'),
  (14, 'memory activism', 'Efforts to keep past atrocities and resistance visible so they shape present politics.')
) AS c(pos, front, back)
WHERE d.slug = 'gws14';

-- =====================================================================
-- 10. Human Rights, Humanitarianism, and NGOs
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'rights'
CROSS JOIN (VALUES
  (0, 'human rights', 'Universal claims to dignity and protection that individuals can assert against states and other powerful actors.'),
  (1, 'Universal Declaration of Human Rights', 'The 1948 United Nations statement of civil, political, economic, social, and cultural rights.'),
  (2, 'CEDAW', 'The Convention on the Elimination of All Forms of Discrimination against Women, a core international women''s rights treaty.'),
  (3, 'cultural relativism debate', 'The argument over whether universal rights override local custom, often focused on gender and family practices.'),
  (4, 'humanitarian intervention', 'Military or emergency action justified as rescue, which can save lives and also serve geopolitical interests.'),
  (5, 'white savior narrative', 'A rescue story that centers outsiders as heroes and reduces local people, especially women of color, to helpless victims.'),
  (6, 'NGO', 'A nongovernmental organization that delivers services, advocacy, or monitoring, with uneven accountability to the people it claims to help.'),
  (7, 'gender mainstreaming', 'A strategy of assessing how every policy affects gender relations rather than isolating women''s issues in a side office.'),
  (8, 'VAW', 'Violence against women, a human-rights frame that includes domestic abuse, sexual assault, trafficking, and harmful practices.'),
  (9, 'trafficking', 'Recruitment or transport of people through force, fraud, or coercion for exploitation, including sexual and labor exploitation.'),
  (10, 'carceral feminism', 'A politics that relies on police, prisons, and prosecution as the main response to gender violence.'),
  (11, 'restorative justice', 'An approach that focuses on harm, accountability, and repair rather than only punishment.'),
  (12, 'humanitarian aid', 'Emergency assistance after war or disaster, which can save lives and also create dependency or gendered distribution gaps.'),
  (13, 'witnessing', 'Documenting atrocity so that distant publics and courts can be pressed to respond.'),
  (14, 'rights vernacularization', 'The translation of global rights language into local idioms, institutions, and struggles.')
) AS c(pos, front, back)
WHERE d.slug = 'gws14';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'gws14';
