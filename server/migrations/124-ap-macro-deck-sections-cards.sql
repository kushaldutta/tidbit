-- Migration 124: AP Macroeconomics full deck. Measurement, AD-AS, fiscal and monetary policy, and open-economy macro.
-- Catalog class id hs-ap:ap_macro:ap26, slug ap-macro.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'hs-ap:ap_macro:ap26',
  'high-school-ap',
  'AP Macro',
  'AP Macroeconomics',
  'ap26',
  'Economics'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'hs-ap:ap_macro:ap26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'hs-ap:ap_macro:ap26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'ap-macro',
  'AP Macroeconomics',
  'National income, inflation, unemployment, and fiscal policy',
  'hs-ap:ap_macro:ap26',
  'system',
  true,
  '📈',
  0
)
ON CONFLICT (slug) DO UPDATE SET
  title       = EXCLUDED.title,
  description = EXCLUDED.description,
  class_id    = EXCLUDED.class_id,
  cover_emoji = EXCLUDED.cover_emoji;

DELETE FROM public.saved_tidbits
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'ap-macro');

DELETE FROM public.tidbits
WHERE category_id = 'ap-macro';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-macro');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-macro');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('basic-macro', 'Basic Economic Concepts', 'Scarcity, PPC, and comparative advantage', 0),
  ('measure', 'Economic Indicators and the Business Cycle', 'GDP, unemployment, inflation, and cycles', 1),
  ('adas', 'National Income and Price Determination', 'AD, AS, and equilibrium output', 2),
  ('fiscal', 'Fiscal Policy', 'Taxes, spending, deficits, and automatic stabilizers', 3),
  ('money', 'Financial Sector', 'Money, banks, and the money market', 4),
  ('fed', 'Monetary Policy', 'Central bank tools and transmission', 5),
  ('phillips', 'Inflation, Unemployment, and Stabilization', 'Phillips curve and long-run adjustment', 6),
  ('growth', 'Economic Growth', 'Productivity, capital, and long-run living standards', 7),
  ('open', 'Open Economy: International Trade and Finance', 'Balance of payments, exchange rates, and net exports', 8),
  ('macro-skills', 'Graphs, Calculations, and Policy Analysis', 'AD-AS graphs, multipliers, and real vs nominal', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'ap-macro'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Basic Economic Concepts
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'basic-macro'
CROSS JOIN (VALUES
  (0, 'scarcity', 'Unlimited wants and limited resources.'),
  (1, 'opportunity cost', 'The value of the next-best alternative forgone.'),
  (2, 'production possibilities curve', 'A graph of maximum output combinations of two goods.'),
  (3, 'PPC efficiency', 'Points on the curve are efficient; points inside are inefficient.'),
  (4, 'economic growth on PPC', 'An outward shift of the PPC.'),
  (5, 'comparative advantage', 'The ability to produce a good at a lower opportunity cost.'),
  (6, 'absolute advantage', 'The ability to produce more of a good with the same resources.'),
  (7, 'gains from trade', 'Both parties can benefit by specializing according to comparative advantage.'),
  (8, 'terms of trade', 'The rate at which goods are exchanged.'),
  (9, 'circular flow', 'A model of households and firms exchanging in product and factor markets.'),
  (10, 'product market', 'The market where goods and services are bought and sold.'),
  (11, 'factor market', 'The market where labor, land, and capital are bought and sold.'),
  (12, 'positive statement', 'A claim about how the world is, which can be tested.'),
  (13, 'normative statement', 'A claim about how the world ought to be.'),
  (14, 'ceteris paribus', 'Holding other factors constant.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-macro';

-- =====================================================================
-- 2. Economic Indicators and the Business Cycle
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'measure'
CROSS JOIN (VALUES
  (0, 'GDP', 'The market value of all final goods and services produced in a country in a period.'),
  (1, 'expenditure approach', 'GDP = C + I + G + (X - M).'),
  (2, 'income approach', 'GDP as the sum of wages, rent, interest, and profit.'),
  (3, 'real GDP', 'GDP adjusted for price changes.'),
  (4, 'nominal GDP', 'GDP measured at current prices.'),
  (5, 'GDP deflator', 'Nominal GDP divided by real GDP, times 100.'),
  (6, 'CPI', 'A consumer price index measuring a basket of goods.'),
  (7, 'inflation', 'A sustained increase in the overall price level.'),
  (8, 'deflation', 'A sustained decrease in the overall price level.'),
  (9, 'unemployment rate', 'Unemployed people seeking work divided by the labor force.'),
  (10, 'frictional unemployment', 'Unemployment from job search and matching.'),
  (11, 'structural unemployment', 'Unemployment from a mismatch of skills or locations.'),
  (12, 'cyclical unemployment', 'Unemployment caused by a downturn in the business cycle.'),
  (13, 'natural rate of unemployment', 'Frictional plus structural unemployment.'),
  (14, 'business cycle', 'Fluctuations of output around the long-run trend, including recession and expansion.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-macro';

-- =====================================================================
-- 3. National Income and Price Determination
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'adas'
CROSS JOIN (VALUES
  (0, 'aggregate demand', 'Total planned spending on domestic output at each price level.'),
  (1, 'AD downward slope', 'Wealth, interest-rate, and exchange-rate effects make AD slope down.'),
  (2, 'consumption', 'Household spending on goods and services.'),
  (3, 'investment', 'Business spending on capital, plus inventory changes and new housing.'),
  (4, 'government spending', 'Public purchases of goods and services, excluding transfer payments.'),
  (5, 'net exports', 'Exports minus imports.'),
  (6, 'MPC', 'Marginal propensity to consume, the fraction of extra income spent.'),
  (7, 'MPS', 'Marginal propensity to save, 1 - MPC.'),
  (8, 'spending multiplier', '1 / MPS, the factor by which autonomous spending changes real GDP.'),
  (9, 'tax multiplier', '-MPC / MPS.'),
  (10, 'short-run aggregate supply', 'The SRAS curve, upward sloping because some input prices are sticky.'),
  (11, 'long-run aggregate supply', 'A vertical curve at full-employment output.'),
  (12, 'sticky wages', 'Wages that adjust slowly, helping explain an upward-sloping SRAS.'),
  (13, 'recessionary gap', 'Actual output below full-employment output.'),
  (14, 'inflationary gap', 'Actual output above full-employment output.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-macro';

-- =====================================================================
-- 4. Fiscal Policy
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'fiscal'
CROSS JOIN (VALUES
  (0, 'fiscal policy', 'Government changes in spending or taxes to influence the economy.'),
  (1, 'expansionary fiscal policy', 'Increasing G or cutting taxes to raise AD.'),
  (2, 'contractionary fiscal policy', 'Decreasing G or raising taxes to reduce AD.'),
  (3, 'automatic stabilizer', 'A tax or transfer that automatically cushions the business cycle.'),
  (4, 'discretionary fiscal policy', 'Deliberate changes in spending or tax laws.'),
  (5, 'budget deficit', 'Government spending exceeding tax revenue.'),
  (6, 'budget surplus', 'Tax revenue exceeding government spending.'),
  (7, 'national debt', 'The accumulation of past deficits.'),
  (8, 'crowding out', 'Government borrowing that raises interest rates and reduces private investment.'),
  (9, 'supply-side fiscal policy', 'Policies aimed at shifting LRAS, such as incentives to work or invest.'),
  (10, 'transfer payment', 'A payment such as Social Security that is not for current production and is excluded from G.'),
  (11, 'progressive tax', 'A tax whose average rate rises with income.'),
  (12, 'proportional tax', 'A tax with a constant average rate.'),
  (13, 'regressive tax', 'A tax whose average rate falls as income rises.'),
  (14, 'Ricardian equivalence idea', 'The claim that households save tax cuts in anticipation of future taxes.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-macro';

-- =====================================================================
-- 5. Financial Sector
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'money'
CROSS JOIN (VALUES
  (0, 'money', 'Anything widely accepted as a medium of exchange.'),
  (1, 'functions of money', 'Medium of exchange, unit of account, and store of value.'),
  (2, 'fiat money', 'Money with value because of government decree, not intrinsic worth.'),
  (3, 'M1', 'Currency plus checkable deposits and similar liquid balances.'),
  (4, 'fractional reserve banking', 'Banks keep a fraction of deposits as reserves and lend the rest.'),
  (5, 'required reserve ratio', 'The fraction of deposits banks must hold as reserves.'),
  (6, 'money multiplier', '1 / reserve ratio in the simple model.'),
  (7, 'excess reserves', 'Reserves above the required amount, which can support new loans.'),
  (8, 'money demand', 'The desire to hold money, decreasing as the interest rate rises.'),
  (9, 'money supply', 'The quantity of money, treated as vertical if set by the central bank.'),
  (10, 'nominal interest rate', 'The stated interest rate, not adjusted for inflation.'),
  (11, 'real interest rate', 'Nominal interest rate minus expected inflation.'),
  (12, 'Fisher effect', 'Nominal rates adjust one-for-one with expected inflation in the long run.'),
  (13, 'loanable funds market', 'The market for saving and borrowing, determining the real interest rate.'),
  (14, 'demand for loanable funds', 'Borrowing by firms, households, and government.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-macro';

-- =====================================================================
-- 6. Monetary Policy
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'fed'
CROSS JOIN (VALUES
  (0, 'central bank', 'The institution that conducts monetary policy; in the U.S., the Federal Reserve.'),
  (1, 'monetary policy', 'Actions that change the money supply or interest rates.'),
  (2, 'open-market operations', 'Buying or selling government securities to change reserves.'),
  (3, 'discount rate', 'The interest rate the Fed charges on loans to banks.'),
  (4, 'reserve requirement', 'A tool that changes the fraction of deposits banks must hold.'),
  (5, 'federal funds rate', 'The interest rate banks charge each other for overnight loans of reserves.'),
  (6, 'interest on reserves', 'Interest paid on bank reserves held at the Fed, a modern policy tool.'),
  (7, 'expansionary monetary policy', 'Increasing the money supply or lowering target rates to raise AD.'),
  (8, 'contractionary monetary policy', 'Decreasing the money supply or raising target rates to reduce AD.'),
  (9, 'monetary transmission', 'Lower rates encourage investment and interest-sensitive spending.'),
  (10, 'liquidity trap', 'A situation in which rates are so low that more money does not easily boost spending.'),
  (11, 'quantitative easing', 'Large-scale asset purchases when short-term rates are near zero.'),
  (12, 'inflation targeting', 'A policy of aiming for a stated inflation rate.'),
  (13, 'dual mandate', 'The Fed''s goals of maximum employment and stable prices.'),
  (14, 'policy lag', 'Delays in recognizing, implementing, and seeing the effects of policy.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-macro';

-- =====================================================================
-- 7. Inflation, Unemployment, and Stabilization
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'phillips'
CROSS JOIN (VALUES
  (0, 'Phillips curve', 'A short-run inverse relationship between inflation and unemployment.'),
  (1, 'short-run Phillips curve', 'A downward-sloping curve for a given expected inflation rate.'),
  (2, 'long-run Phillips curve', 'A vertical curve at the natural rate of unemployment.'),
  (3, 'expected inflation', 'The inflation people anticipate, which shifts the short-run Phillips curve.'),
  (4, 'demand-pull inflation', 'Inflation caused by AD increasing faster than AS.'),
  (5, 'cost-push inflation', 'Inflation caused by rising input costs that shift SRAS left.'),
  (6, 'stagflation', 'High inflation combined with high unemployment, often from a negative supply shock.'),
  (7, 'supply shock', 'A sudden change in input costs or productivity that shifts SRAS.'),
  (8, 'disinflation', 'A reduction in the inflation rate.'),
  (9, 'sacrifice ratio', 'The output or unemployment cost of reducing inflation.'),
  (10, 'rational expectations', 'The idea that people use all available information, including policy, to form expectations.'),
  (11, 'menu costs', 'Costs of changing prices, one reason prices can be sticky.'),
  (12, 'wage-price spiral', 'Wages and prices chasing each other upward.'),
  (13, 'hysteresis', 'The possibility that a recession permanently raises the natural rate.'),
  (14, 'policy mix', 'Combining fiscal and monetary policy to achieve stabilization goals.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-macro';

-- =====================================================================
-- 8. Economic Growth
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'growth'
CROSS JOIN (VALUES
  (0, 'economic growth', 'An increase in real GDP or real GDP per capita over time.'),
  (1, 'productivity', 'Output per worker or per hour.'),
  (2, 'physical capital', 'Tools, machines, and buildings used in production.'),
  (3, 'human capital', 'Skills, education, and health of workers.'),
  (4, 'technology', 'Knowledge that improves how inputs become outputs.'),
  (5, 'rule of 70 for growth', 'Years to double is about 70 divided by the annual growth rate.'),
  (6, 'investment and growth', 'Saving that funds capital accumulation can raise future output.'),
  (7, 'infrastructure', 'Public capital such as roads and ports that supports production.'),
  (8, 'property rights', 'Legal protection of ownership that encourages investment.'),
  (9, 'research and development', 'Spending that can generate technological progress.'),
  (10, 'catch-up effect', 'Poorer countries can grow faster by adopting existing technology.'),
  (11, 'diminishing returns to capital', 'Adding capital raises output by less when capital is already abundant.'),
  (12, 'LRAS shift', 'Growth shifts long-run aggregate supply to the right.'),
  (13, 'PPC and growth', 'Growth is shown as an outward shift of the production possibilities curve.'),
  (14, 'crowding out of growth', 'Large deficits that reduce private investment can slow capital accumulation.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-macro';

-- =====================================================================
-- 9. Open Economy: International Trade and Finance
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'open'
CROSS JOIN (VALUES
  (0, 'open economy', 'An economy that trades goods, services, and assets with other countries.'),
  (1, 'balance of payments', 'A record of transactions with the rest of the world.'),
  (2, 'current account', 'Trade in goods and services, plus income and transfers.'),
  (3, 'capital and financial account', 'Purchases and sales of assets across borders.'),
  (4, 'exchange rate', 'The price of one currency in terms of another.'),
  (5, 'appreciation', 'An increase in a currency''s value relative to another currency.'),
  (6, 'depreciation', 'A decrease in a currency''s value relative to another currency.'),
  (7, 'floating exchange rate', 'A rate determined by supply and demand in the foreign-exchange market.'),
  (8, 'fixed exchange rate', 'A rate pegged by government or central-bank intervention.'),
  (9, 'net export effect', 'A higher domestic interest rate can appreciate the currency and reduce net exports.'),
  (10, 'purchasing power parity', 'The idea that exchange rates adjust so identical goods cost the same across countries.'),
  (11, 'tariff', 'A tax on imports.'),
  (12, 'quota', 'A limit on the quantity of an imported good.'),
  (13, 'trade deficit', 'Imports exceeding exports.'),
  (14, 'capital inflow', 'Foreign purchases of domestic assets, which can finance a current-account deficit.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-macro';

-- =====================================================================
-- 10. Graphs, Calculations, and Policy Analysis
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'macro-skills'
CROSS JOIN (VALUES
  (0, 'AD-AS graph', 'A graph with price level on the vertical axis and real GDP on the horizontal axis.'),
  (1, 'self-correction', 'In the long run, wages and prices adjust to close output gaps.'),
  (2, 'calculating real GDP', 'Nominal GDP divided by the price index, times 100.'),
  (3, 'calculating inflation rate', 'Percent change in a price index.'),
  (4, 'calculating unemployment rate', 'Unemployed divided by labor force, times 100.'),
  (5, 'labor force', 'Employed plus unemployed people actively seeking work.'),
  (6, 'discouraged worker', 'A person who wants a job but has stopped looking, and is not counted as unemployed.'),
  (7, 'GDP per capita', 'GDP divided by population, a rough measure of average living standards.'),
  (8, 'real vs nominal interest', 'Use real rates when analyzing purchasing power of interest.'),
  (9, 'multiplier calculation', 'Change in GDP equals multiplier times the initial spending change.'),
  (10, 'balanced-budget multiplier', 'Equal increases in G and taxes raise GDP by the amount of the spending increase in the simple model.'),
  (11, 'money-market graph', 'Interest rate versus quantity of money, with money demand sloping down.'),
  (12, 'loanable-funds graph', 'Real interest rate versus quantity of loanable funds.'),
  (13, 'foreign-exchange graph', 'Exchange rate versus quantity of a currency.'),
  (14, 'policy recommendation', 'Matching expansionary or contractionary policy to a recessionary or inflationary gap.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-macro';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'ap-macro';
