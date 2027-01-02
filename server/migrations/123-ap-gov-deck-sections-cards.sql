-- Migration 123: AP US Government full deck. Constitutional foundations, branches, civil liberties, parties, and public policy.
-- Catalog class id hs-ap:ap_gov:ap26, slug ap-gov.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'hs-ap:ap_gov:ap26',
  'high-school-ap',
  'AP Gov',
  'AP US Government and Politics',
  'ap26',
  'Social Studies'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'hs-ap:ap_gov:ap26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'hs-ap:ap_gov:ap26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'ap-gov',
  'AP US Government',
  'Constitutional foundations, institutions, and political participation',
  'hs-ap:ap_gov:ap26',
  'system',
  true,
  '🏛️',
  0
)
ON CONFLICT (slug) DO UPDATE SET
  title       = EXCLUDED.title,
  description = EXCLUDED.description,
  class_id    = EXCLUDED.class_id,
  cover_emoji = EXCLUDED.cover_emoji;

DELETE FROM public.saved_tidbits
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'ap-gov');

DELETE FROM public.tidbits
WHERE category_id = 'ap-gov';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-gov');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-gov');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('foundations', 'Foundations of American Democracy', 'Ideals, Constitution, and federalism', 0),
  ('const', 'The Constitution and Federalism in Practice', 'Compromises, amendment, and national-state relations', 1),
  ('branches-cong', 'Congress', 'Structure, powers, and lawmaking', 2),
  ('presidency', 'The Presidency and Bureaucracy', 'Executive power, agencies, and accountability', 3),
  ('courts', 'The Federal Judiciary', 'Courts, judicial review, and decision making', 4),
  ('civil-lib', 'Civil Liberties', 'Bill of Rights, incorporation, and due process', 5),
  ('civil-rights', 'Civil Rights', 'Equal protection and social movements', 6),
  ('participation', 'Political Participation', 'Ideology, parties, elections, and media', 7),
  ('elections', 'Campaigns, Elections, and Voting', 'Nominations, money, and participation', 8),
  ('policy', 'Public Policy and Civil Discourse', 'Policymaking, economy, and foreign policy', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'ap-gov'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Foundations of American Democracy
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'foundations'
CROSS JOIN (VALUES
  (0, 'natural rights', 'Rights inherent to people, such as life, liberty, and property.'),
  (1, 'popular sovereignty', 'The principle that government authority comes from the people.'),
  (2, 'republicanism', 'Government by elected representatives.'),
  (3, 'social contract', 'An agreement in which people consent to government to protect rights.'),
  (4, 'Declaration of Independence ideals', 'Equality, unalienable rights, and consent of the governed.'),
  (5, 'participatory democracy', 'A model emphasizing broad citizen involvement.'),
  (6, 'pluralist democracy', 'A model in which organized groups compete to influence policy.'),
  (7, 'elite democracy', 'A model in which a small number of powerful people dominate decisions.'),
  (8, 'Articles weaknesses', 'No power to tax, no executive, and difficulty amending.'),
  (9, 'separation of powers', 'Dividing legislative, executive, and judicial authority.'),
  (10, 'checks and balances', 'Each branch can limit the others.'),
  (11, 'federalism', 'Division of power between national and state governments.'),
  (12, 'enumerated powers', 'Powers explicitly listed for Congress, such as taxing and declaring war.'),
  (13, 'implied powers', 'Powers inferred from the necessary and proper clause.'),
  (14, 'Tenth Amendment', 'Powers not delegated to the United States are reserved to the states or the people.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-gov';

-- =====================================================================
-- 2. The Constitution and Federalism in Practice
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'const'
CROSS JOIN (VALUES
  (0, 'Great Compromise', 'A bicameral Congress with equal state representation in the Senate and population-based House seats.'),
  (1, 'Electoral College', 'The body that formally elects the president, based on state electors.'),
  (2, 'Three-Fifths Compromise', 'A slavery-related compromise on representation and taxation.'),
  (3, 'amendment process', 'Proposal by two-thirds of Congress or a convention, ratification by three-fourths of states.'),
  (4, 'supremacy clause', 'The Constitution and federal laws are the supreme law of the land.'),
  (5, 'commerce clause', 'Congress''s power to regulate interstate commerce, a basis for much federal authority.'),
  (6, 'necessary and proper clause', 'The elastic clause that supports implied powers.'),
  (7, 'McCulloch v. Maryland', 'A ruling upholding implied powers and federal supremacy.'),
  (8, 'United States v. Lopez', 'A ruling limiting the commerce clause in a gun-free school zones case.'),
  (9, 'dual federalism', 'A model of separate national and state spheres.'),
  (10, 'cooperative federalism', 'A model of shared and overlapping authority.'),
  (11, 'categorical grant', 'Federal money for a specific purpose with conditions.'),
  (12, 'block grant', 'Federal money for a broad purpose with fewer conditions.'),
  (13, 'mandate', 'A federal requirement imposed on states.'),
  (14, 'devolution', 'Transferring authority from the national government to the states.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-gov';

-- =====================================================================
-- 3. Congress
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'branches-cong'
CROSS JOIN (VALUES
  (0, 'bicameral legislature', 'A two-chamber Congress: House and Senate.'),
  (1, 'House of Representatives', 'The chamber apportioned by population, with two-year terms.'),
  (2, 'Senate', 'The chamber with two members per state and six-year terms.'),
  (3, 'Speaker of the House', 'The presiding officer and majority-party leader of the House.'),
  (4, 'Senate majority leader', 'The chief scheduler and spokesperson of the Senate majority.'),
  (5, 'standing committee', 'A permanent committee that considers bills in a policy area.'),
  (6, 'conference committee', 'A temporary committee that reconciles House and Senate versions of a bill.'),
  (7, 'filibuster', 'A Senate tactic of extended debate to delay or block a vote.'),
  (8, 'cloture', 'A vote to end a filibuster, requiring 60 senators.'),
  (9, 'discharge petition', 'A House procedure to force a bill out of committee.'),
  (10, 'pork-barrel spending', 'Funding for local projects that helps a member''s district.'),
  (11, 'logrolling', 'Trading votes to pass legislation.'),
  (12, 'oversight', 'Congressional review of executive agencies and programs.'),
  (13, 'impeachment', 'The House charges an official; the Senate tries the case.'),
  (14, 'power of the purse', 'Congress''s control over taxing and spending.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-gov';

-- =====================================================================
-- 4. The Presidency and Bureaucracy
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'presidency'
CROSS JOIN (VALUES
  (0, 'formal presidential powers', 'Powers listed in the Constitution, such as veto and commander in chief.'),
  (1, 'informal presidential powers', 'Powers such as executive orders, bargaining, and going public.'),
  (2, 'veto', 'The president''s rejection of a bill, which Congress can override by two-thirds.'),
  (3, 'pocket veto', 'A bill dies if Congress adjourns within ten days and the president does not sign it.'),
  (4, 'executive order', 'A presidential directive with the force of law, subject to legal limits.'),
  (5, 'executive agreement', 'An international agreement made by the president without Senate ratification.'),
  (6, 'signing statement', 'A president''s written interpretation of a bill being signed.'),
  (7, 'bully pulpit', 'The president''s ability to shape public opinion from the office.'),
  (8, 'War Powers Resolution', 'A 1973 law limiting unauthorized presidential military action.'),
  (9, 'cabinet', 'The heads of executive departments who advise the president.'),
  (10, 'Executive Office of the President', 'Staff agencies such as the OMB and NSC that support the president.'),
  (11, 'bureaucracy', 'The agencies and civil servants who implement policy.'),
  (12, 'iron triangle', 'A mutually beneficial relationship among a congressional committee, agency, and interest group.'),
  (13, 'issue network', 'A looser coalition of actors involved in a policy area.'),
  (14, 'civil service', 'Government employment based on merit rather than patronage.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-gov';

-- =====================================================================
-- 5. The Federal Judiciary
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'courts'
CROSS JOIN (VALUES
  (0, 'judicial review', 'The power of courts to declare laws or actions unconstitutional.'),
  (1, 'Marbury v. Madison', 'The case that established judicial review.'),
  (2, 'Article III', 'The constitutional article establishing the judicial branch.'),
  (3, 'original jurisdiction', 'Authority to hear a case first, as the Supreme Court does in some disputes.'),
  (4, 'appellate jurisdiction', 'Authority to review decisions of lower courts.'),
  (5, 'writ of certiorari', 'An order accepting a case for Supreme Court review.'),
  (6, 'rule of four', 'Four justices must agree to hear a case.'),
  (7, 'amicus curiae brief', 'A friend-of-the-court brief filed by a nonparty.'),
  (8, 'stare decisis', 'The principle of following precedent.'),
  (9, 'judicial activism', 'A philosophy favoring a more assertive judicial role in shaping policy.'),
  (10, 'judicial restraint', 'A philosophy favoring deference to elected branches and precedent.'),
  (11, 'majority opinion', 'The Court''s official ruling and reasoning.'),
  (12, 'dissenting opinion', 'An opinion disagreeing with the majority.'),
  (13, 'senatorial courtesy', 'Deferring to home-state senators on some lower-court nominations.'),
  (14, 'life tenure', 'Federal judges serve during good behavior, insulating them from electoral pressure.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-gov';

-- =====================================================================
-- 6. Civil Liberties
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'civil-lib'
CROSS JOIN (VALUES
  (0, 'civil liberties', 'Protections from government infringement on individual freedoms.'),
  (1, 'Bill of Rights', 'The first ten amendments.'),
  (2, 'selective incorporation', 'Applying Bill of Rights protections to the states through the Fourteenth Amendment.'),
  (3, 'establishment clause', 'Government may not establish an official religion.'),
  (4, 'free exercise clause', 'Government may not prohibit the free exercise of religion.'),
  (5, 'Engel v. Vitale', 'A ruling against school-sponsored prayer.'),
  (6, 'Wisconsin v. Yoder', 'A ruling protecting Amish families from compulsory high-school attendance.'),
  (7, 'Schenck v. United States', 'A speech case associated with the clear and present danger test.'),
  (8, 'Tinker v. Des Moines', 'A ruling protecting students'' symbolic speech.'),
  (9, 'New York Times v. United States', 'A Pentagon Papers case limiting prior restraint.'),
  (10, 'Second Amendment debate', 'Disputes over individual gun rights versus collective militia interpretations.'),
  (11, 'exclusionary rule', 'Illegally obtained evidence generally cannot be used in court.'),
  (12, 'Miranda rule', 'Suspects must be informed of rights before custodial interrogation.'),
  (13, 'Gideon v. Wainwright', 'A ruling guaranteeing counsel for indigent felony defendants.'),
  (14, 'Roe and Dobbs', 'Cases that first recognized and later overturned a federal constitutional abortion right.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-gov';

-- =====================================================================
-- 7. Civil Rights
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'civil-rights'
CROSS JOIN (VALUES
  (0, 'civil rights', 'Protections against discrimination and for equal treatment.'),
  (1, 'equal protection clause', 'The Fourteenth Amendment guarantee that states cannot deny equal protection of the laws.'),
  (2, 'Plessy v. Ferguson', 'The 1896 ruling that upheld separate but equal segregation.'),
  (3, 'Brown v. Board', 'The 1954 ruling that school segregation is unconstitutional.'),
  (4, 'Letter from Birmingham Jail', 'King''s defense of nonviolent direct action.'),
  (5, 'Civil Rights Act of 1964', 'A law banning discrimination in public accommodations and employment.'),
  (6, 'Voting Rights Act of 1965', 'A law attacking literacy tests and other barriers to voting.'),
  (7, 'Title IX', 'A 1972 law banning sex discrimination in federally funded education.'),
  (8, 'Americans with Disabilities Act', 'A 1990 law requiring reasonable accommodations and access.'),
  (9, 'affirmative action', 'Policies intended to remedy past discrimination, subject to constitutional limits.'),
  (10, 'strict scrutiny', 'The highest standard of review, used for race classifications.'),
  (11, 'intermediate scrutiny', 'A standard often applied to sex classifications.'),
  (12, 'rational basis', 'The lowest standard of review, used for most economic regulations.'),
  (13, 'NOW', 'The National Organization for Women, a leading feminist group.'),
  (14, 'Obergefell decision', 'The 2015 ruling recognizing a constitutional right to same-sex marriage.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-gov';

-- =====================================================================
-- 8. Political Participation
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'participation'
CROSS JOIN (VALUES
  (0, 'political ideology', 'A consistent set of beliefs about the role of government.'),
  (1, 'liberal ideology', 'Generally favors a more active government in the economy and social welfare.'),
  (2, 'conservative ideology', 'Generally favors limited government, traditional values, and free markets.'),
  (3, 'libertarian ideology', 'Favors minimal government in both economic and personal spheres.'),
  (4, 'political socialization', 'The process by which people form political beliefs, especially through family and school.'),
  (5, 'public opinion poll', 'A survey measuring attitudes, whose quality depends on sampling and wording.'),
  (6, 'linkage institution', 'A channel such as parties, elections, media, or interest groups that connects people to government.'),
  (7, 'political party', 'An organization that seeks to win elections and control government.'),
  (8, 'party realignment', 'A lasting shift in party coalitions and voter loyalties.'),
  (9, 'critical election', 'An election that produces a durable realignment.'),
  (10, 'third party', 'A party other than the two major parties, often hindered by winner-take-all rules.'),
  (11, 'interest group', 'An organization that seeks to influence policy without running candidates as its main purpose.'),
  (12, 'lobbying', 'Direct efforts to persuade policymakers.'),
  (13, 'free rider problem', 'People benefiting from a group''s work without contributing.'),
  (14, 'media horse race coverage', 'Reporting that focuses on who is winning rather than policy.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-gov';

-- =====================================================================
-- 9. Campaigns, Elections, and Voting
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'elections'
CROSS JOIN (VALUES
  (0, 'primary election', 'An election that selects a party''s nominee.'),
  (1, 'caucus', 'A local meeting that selects delegates or nominees.'),
  (2, 'open primary', 'A primary in which voters may choose which party''s ballot to take.'),
  (3, 'closed primary', 'A primary limited to registered party members.'),
  (4, 'national convention', 'A party meeting that formally nominates candidates and adopts a platform.'),
  (5, 'Electoral College math', 'A candidate needs 270 electoral votes to win the presidency.'),
  (6, 'winner-take-all', 'The candidate who wins a state''s popular vote usually gets all of that state''s electors.'),
  (7, 'incumbency advantage', 'The electoral benefits of already holding office.'),
  (8, 'gerrymandering', 'Drawing district lines to favor a party or group.'),
  (9, 'Baker v. Carr', 'A ruling that opened legislative apportionment to judicial review.'),
  (10, 'Shaw v. Reno', 'A ruling limiting racial gerrymandering.'),
  (11, 'Citizens United', 'A ruling that corporations and unions may spend independently in elections.'),
  (12, 'PAC', 'A political action committee that raises and spends money to influence elections.'),
  (13, 'super PAC', 'An independent-expenditure committee that can raise unlimited funds but cannot coordinate with candidates.'),
  (14, 'voter turnout', 'The share of eligible voters who cast ballots, often lower in the U.S. than in many democracies.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-gov';

-- =====================================================================
-- 10. Public Policy and Civil Discourse
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'policy'
CROSS JOIN (VALUES
  (0, 'policy agenda', 'The set of issues that officials and the public are actively considering.'),
  (1, 'fiscal policy', 'Taxing and spending decisions that affect the economy.'),
  (2, 'monetary policy', 'Federal Reserve actions that influence money supply and interest rates.'),
  (3, 'mandatory spending', 'Spending required by existing law, such as Social Security.'),
  (4, 'discretionary spending', 'Spending set annually through appropriations, including defense.'),
  (5, 'budget deficit', 'When federal spending exceeds revenue in a year.'),
  (6, 'national debt', 'The accumulated total of past deficits minus surpluses.'),
  (7, 'entitlement program', 'A program such as Medicare that provides benefits to eligible people by law.'),
  (8, 'social welfare policy', 'Government programs addressing poverty, health, and economic security.'),
  (9, 'environmental policy', 'Laws and regulations addressing pollution and resource use.'),
  (10, 'foreign policy', 'A government''s strategies toward other countries and international issues.'),
  (11, 'soft power', 'Influence through culture, values, and diplomacy rather than force.'),
  (12, 'hard power', 'Influence through military or economic coercion.'),
  (13, 'civil discourse', 'Respectful debate that allows disagreement without dehumanizing opponents.'),
  (14, 'constitutional democracy', 'Majority rule limited by constitutional protections for rights and minorities.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-gov';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'ap-gov';
