-- Migration 125: AP Microeconomics full deck. Supply and demand, elasticity, production, market structures, factor markets, and market failure.
-- Catalog class id hs-ap:ap_micro:ap26, slug ap-micro.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'hs-ap:ap_micro:ap26',
  'high-school-ap',
  'AP Micro',
  'AP Microeconomics',
  'ap26',
  'Economics'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'hs-ap:ap_micro:ap26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'hs-ap:ap_micro:ap26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'ap-micro',
  'AP Microeconomics',
  'Supply and demand, market structures, and factor markets',
  'hs-ap:ap_micro:ap26',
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
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'ap-micro');

DELETE FROM public.tidbits
WHERE category_id = 'ap-micro';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-micro');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-micro');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('basic-micro', 'Basic Economic Concepts', 'Scarcity, PPC, and trade', 0),
  ('sd', 'Supply and Demand', 'Markets, equilibrium, and shifts', 1),
  ('elast', 'Elasticity, Consumer Choice, and Welfare', 'Responsiveness, surplus, and taxes', 2),
  ('prod', 'Production, Costs, and Perfect Competition', 'Firms, costs, and competitive markets', 3),
  ('imperfect', 'Imperfect Competition', 'Monopoly, oligopoly, and monopolistic competition', 4),
  ('factor', 'Factor Markets', 'Labor, capital, and income distribution', 5),
  ('failure', 'Market Failure and the Role of Government', 'Externalities, public goods, and inequality', 6),
  ('trade-micro', 'International Trade in Micro', 'Tariffs, quotas, and comparative advantage', 7),
  ('micro-graphs', 'Graphs and Calculations', 'Cost curves, surplus, and market diagrams', 8),
  ('micro-policy', 'Policy Applications and Market Design', 'Regulation, taxes, and efficiency vs equity', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'ap-micro'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Basic Economic Concepts
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'basic-micro'
CROSS JOIN (VALUES
  (0, 'scarcity in micro', 'Limited resources relative to wants, forcing choices.'),
  (1, 'opportunity cost in micro', 'The next-best alternative given up when a choice is made.'),
  (2, 'marginal analysis', 'Comparing additional benefits and additional costs of a decision.'),
  (3, 'PPC micro', 'A curve showing trade-offs between two goods.'),
  (4, 'increasing opportunity cost', 'A bowed-out PPC, reflecting resources that are not equally suited to both goods.'),
  (5, 'comparative advantage micro', 'Lower opportunity cost in producing a good.'),
  (6, 'specialization', 'Focusing production on the good with comparative advantage.'),
  (7, 'terms of trade micro', 'An exchange rate between goods that benefits both traders.'),
  (8, 'productive efficiency', 'Producing on the PPC, not inside it.'),
  (9, 'allocative efficiency', 'Producing the mix of goods that society values most.'),
  (10, 'economic system', 'The institutions that answer what, how, and for whom to produce.'),
  (11, 'market economy', 'An economy coordinated mainly by prices and voluntary exchange.'),
  (12, 'command economy', 'An economy coordinated mainly by central planning.'),
  (13, 'mixed economy', 'An economy combining markets and government.'),
  (14, 'invisible hand', 'Adam Smith''s metaphor for self-interest coordinating markets.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-micro';

-- =====================================================================
-- 2. Supply and Demand
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'sd'
CROSS JOIN (VALUES
  (0, 'demand', 'The quantities buyers are willing and able to purchase at various prices.'),
  (1, 'law of demand', 'Quantity demanded falls as price rises, other things equal.'),
  (2, 'supply', 'The quantities sellers are willing and able to offer at various prices.'),
  (3, 'law of supply', 'Quantity supplied rises as price rises, other things equal.'),
  (4, 'equilibrium price', 'The price at which quantity demanded equals quantity supplied.'),
  (5, 'shortage', 'Quantity demanded exceeding quantity supplied, which puts upward pressure on price.'),
  (6, 'surplus', 'Quantity supplied exceeding quantity demanded, which puts downward pressure on price.'),
  (7, 'demand shifter', 'A factor such as income, tastes, or related-good prices that shifts demand.'),
  (8, 'supply shifter', 'A factor such as input costs, technology, or number of sellers that shifts supply.'),
  (9, 'normal good', 'A good whose demand rises when income rises.'),
  (10, 'inferior good', 'A good whose demand falls when income rises.'),
  (11, 'substitute goods', 'Goods that can replace each other; a rise in one''s price raises demand for the other.'),
  (12, 'complement goods', 'Goods used together; a rise in one''s price lowers demand for the other.'),
  (13, 'price ceiling', 'A legal maximum price, which can cause a shortage if set below equilibrium.'),
  (14, 'price floor', 'A legal minimum price, which can cause a surplus if set above equilibrium.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-micro';

-- =====================================================================
-- 3. Elasticity, Consumer Choice, and Welfare
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'elast'
CROSS JOIN (VALUES
  (0, 'price elasticity of demand', 'Percent change in quantity demanded divided by percent change in price.'),
  (1, 'elastic demand', 'Elasticity greater than 1; quantity is relatively responsive to price.'),
  (2, 'inelastic demand', 'Elasticity less than 1; quantity is relatively unresponsive to price.'),
  (3, 'unit elastic demand', 'Elasticity equal to 1.'),
  (4, 'total revenue test', 'If demand is elastic, a price cut raises total revenue.'),
  (5, 'income elasticity', 'Percent change in quantity divided by percent change in income.'),
  (6, 'cross-price elasticity', 'Percent change in quantity of one good divided by percent change in price of another.'),
  (7, 'price elasticity of supply', 'Percent change in quantity supplied divided by percent change in price.'),
  (8, 'consumer surplus', 'The difference between willingness to pay and the price paid.'),
  (9, 'producer surplus', 'The difference between price received and marginal cost.'),
  (10, 'total surplus', 'Consumer surplus plus producer surplus.'),
  (11, 'deadweight loss', 'Lost surplus from a quantity different from the efficient quantity.'),
  (12, 'tax incidence', 'Who bears the burden of a tax, depending on relative elasticities.'),
  (13, 'excise tax', 'A per-unit tax that shifts supply or demand and creates deadweight loss.'),
  (14, 'subsidy', 'A payment that encourages production or consumption of a good.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-micro';

-- =====================================================================
-- 4. Production, Costs, and Perfect Competition
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'prod'
CROSS JOIN (VALUES
  (0, 'production function', 'The relationship between inputs and output.'),
  (1, 'marginal product', 'The extra output from one more unit of an input.'),
  (2, 'diminishing marginal returns', 'Adding a variable input to fixed inputs eventually yields smaller output gains.'),
  (3, 'fixed cost', 'A cost that does not vary with output in the short run.'),
  (4, 'variable cost', 'A cost that changes with output.'),
  (5, 'marginal cost', 'The extra cost of producing one more unit.'),
  (6, 'average total cost', 'Total cost divided by quantity.'),
  (7, 'economies of scale', 'Falling long-run average cost as output rises.'),
  (8, 'diseconomies of scale', 'Rising long-run average cost as output becomes very large.'),
  (9, 'perfect competition', 'Many firms, identical products, free entry, and price-taking behavior.'),
  (10, 'MR = MC rule', 'Profit-maximizing output occurs where marginal revenue equals marginal cost.'),
  (11, 'shutdown rule', 'A firm shuts down in the short run if price is below average variable cost.'),
  (12, 'long-run competitive equilibrium', 'Firms earn zero economic profit and P = MC = minimum ATC.'),
  (13, 'economic profit', 'Total revenue minus explicit and implicit costs.'),
  (14, 'accounting profit', 'Total revenue minus explicit costs only.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-micro';

-- =====================================================================
-- 5. Imperfect Competition
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'imperfect'
CROSS JOIN (VALUES
  (0, 'monopoly', 'A single seller of a product with no close substitutes.'),
  (1, 'natural monopoly', 'A monopoly arising from economies of scale over the relevant range of demand.'),
  (2, 'monopoly demand', 'The monopolist faces the market demand curve, so MR is below price.'),
  (3, 'monopoly inefficiency', 'A monopolist produces less and charges more than the competitive outcome.'),
  (4, 'price discrimination', 'Charging different prices not justified by cost differences.'),
  (5, 'perfect price discrimination', 'Charging each buyer willingness to pay, capturing all surplus.'),
  (6, 'monopolistic competition', 'Many firms selling differentiated products with free entry.'),
  (7, 'product differentiation', 'Making a product distinct through quality, branding, or location.'),
  (8, 'excess capacity', 'Monopolistically competitive firms produce below minimum ATC in long-run equilibrium.'),
  (9, 'oligopoly', 'A market dominated by a few interdependent firms.'),
  (10, 'game theory', 'Analysis of strategic interaction among players.'),
  (11, 'Nash equilibrium', 'A situation in which no player wants to change strategy given others'' strategies.'),
  (12, 'prisoner dilemma', 'A game in which dominant strategies lead to a worse joint outcome.'),
  (13, 'cartel', 'A collusive agreement to restrict output and raise price.'),
  (14, 'kinked demand idea', 'An oligopoly model in which rivals match price cuts but not price increases.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-micro';

-- =====================================================================
-- 6. Factor Markets
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'factor'
CROSS JOIN (VALUES
  (0, 'derived demand', 'Demand for a factor that comes from demand for the product it helps produce.'),
  (1, 'marginal revenue product', 'The extra revenue from employing one more unit of a factor.'),
  (2, 'MRP = MRC rule', 'A firm hires a factor until MRP equals the marginal resource cost.'),
  (3, 'wage in a competitive labor market', 'Determined by market labor supply and demand.'),
  (4, 'least-cost rule', 'Hire inputs so that MP per dollar is equal across inputs.'),
  (5, 'profit-maximizing input combination', 'Use each input until MRP equals the input price.'),
  (6, 'monopsony', 'A single buyer of labor, which hires less and pays a lower wage than a competitive market.'),
  (7, 'minimum wage in a competitive market', 'A wage floor that can create unemployment if set above equilibrium.'),
  (8, 'minimum wage under monopsony', 'A carefully set minimum wage can raise both wage and employment.'),
  (9, 'economic rent', 'Payment to a factor above its opportunity cost.'),
  (10, 'human capital and wages', 'Education and skills can raise productivity and wages.'),
  (11, 'compensating differential', 'A wage premium for unpleasant or risky jobs.'),
  (12, 'discrimination in labor markets', 'Unequal pay or hiring based on characteristics unrelated to productivity.'),
  (13, 'Lorenz curve', 'A graph of cumulative income share versus cumulative population share.'),
  (14, 'Gini coefficient', 'A measure of income inequality derived from the Lorenz curve.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-micro';

-- =====================================================================
-- 7. Market Failure and the Role of Government
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'failure'
CROSS JOIN (VALUES
  (0, 'market failure', 'A situation in which a free market does not allocate resources efficiently.'),
  (1, 'externality', 'A cost or benefit imposed on a third party.'),
  (2, 'negative externality', 'An external cost, such as pollution, leading to overproduction.'),
  (3, 'positive externality', 'An external benefit, such as vaccination, leading to underproduction.'),
  (4, 'marginal social cost', 'Marginal private cost plus marginal external cost.'),
  (5, 'marginal social benefit', 'Marginal private benefit plus marginal external benefit.'),
  (6, 'Pigouvian tax', 'A tax intended to internalize a negative externality.'),
  (7, 'subsidy for positive externality', 'A payment that encourages a beneficial activity.'),
  (8, 'Coase theorem', 'If transaction costs are low, private bargaining can solve an externality regardless of initial rights.'),
  (9, 'public good', 'A good that is nonrival and nonexcludable.'),
  (10, 'free-rider problem', 'People consuming a public good without paying.'),
  (11, 'common resource', 'A rival but nonexcludable resource that tends to be overused.'),
  (12, 'tragedy of the commons', 'Overuse of a common resource.'),
  (13, 'antitrust policy', 'Laws and enforcement against monopolization and collusion.'),
  (14, 'regulation of natural monopoly', 'Price or profit regulation intended to improve efficiency and fairness.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-micro';

-- =====================================================================
-- 8. International Trade in Micro
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'trade-micro'
CROSS JOIN (VALUES
  (0, 'world price', 'The price of a good in international markets.'),
  (1, 'importing country', 'A country whose autarky price is above the world price.'),
  (2, 'exporting country', 'A country whose autarky price is below the world price.'),
  (3, 'gains from trade in a market', 'Trade increases total surplus even if some groups lose.'),
  (4, 'tariff effect', 'A tariff raises domestic price, reduces imports, and creates deadweight loss.'),
  (5, 'quota effect', 'A quota limits imports and raises domestic price, similar to a tariff but without tariff revenue.'),
  (6, 'tariff revenue', 'Government revenue equal to the tariff times the quantity imported.'),
  (7, 'infant industry argument', 'A claim that temporary protection helps new industries become competitive.'),
  (8, 'national security argument', 'A claim that some domestic production is needed for defense.'),
  (9, 'dumping', 'Selling exports below cost or below the home-market price.'),
  (10, 'exchange rate and trade', 'A stronger currency makes imports cheaper and exports more expensive.'),
  (11, 'outsourcing', 'Obtaining goods or services from an outside supplier, often abroad.'),
  (12, 'offshoring', 'Moving production to another country.'),
  (13, 'trade barrier', 'A tariff, quota, or regulation that restricts imports.'),
  (14, 'WTO role', 'An organization that promotes trade rules and settles disputes.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-micro';

-- =====================================================================
-- 9. Graphs and Calculations
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'micro-graphs'
CROSS JOIN (VALUES
  (0, 'demand-supply graph', 'Price on the vertical axis and quantity on the horizontal axis.'),
  (1, 'elasticity midpoint formula', 'Using average price and quantity to compute elasticity.'),
  (2, 'per-unit tax graph', 'A vertical gap between the price buyers pay and the price sellers receive.'),
  (3, 'consumer surplus triangle', 'The area below demand and above the price paid.'),
  (4, 'producer surplus triangle', 'The area above supply and below the price received.'),
  (5, 'cost-curve graph', 'MC, ATC, AVC, and AFC plotted against quantity.'),
  (6, 'MC crosses ATC at minimum', 'Marginal cost intersects average total cost at ATC''s lowest point.'),
  (7, 'perfect competition firm graph', 'A horizontal demand curve at the market price.'),
  (8, 'monopoly graph', 'Demand and MR, with price read from demand at the MR = MC quantity.'),
  (9, 'deadweight loss of monopoly', 'The surplus lost because output is below the competitive quantity.'),
  (10, 'externality graph', 'MSC or MSB diverging from private curves, showing the efficient quantity.'),
  (11, 'labor-market graph', 'Wage versus quantity of labor.'),
  (12, 'MRP calculation', 'Marginal product times marginal revenue, or times price in competitive output markets.'),
  (13, 'profit calculation', 'Total revenue minus total cost, or (P - ATC) times Q.'),
  (14, 'shutdown vs exit', 'Shutdown is a short-run decision; exit is a long-run decision.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-micro';

-- =====================================================================
-- 10. Policy Applications and Market Design
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'micro-policy'
CROSS JOIN (VALUES
  (0, 'efficiency vs equity', 'Maximizing total surplus versus distributing resources fairly.'),
  (1, 'lump-sum tax', 'A tax that does not depend on behavior, so it does not distort choices in theory.'),
  (2, 'progressive taxation micro', 'A tax structure that can reduce inequality but may affect incentives.'),
  (3, 'rent control', 'A price ceiling on housing that can cause shortages and reduced maintenance.'),
  (4, 'agricultural price support', 'A price floor that can create surpluses the government may buy.'),
  (5, 'tradable permits', 'Pollution rights that can be bought and sold to achieve a target at lower cost.'),
  (6, 'carbon tax', 'A tax on carbon emissions intended to internalize climate damages.'),
  (7, 'patent', 'A temporary exclusive right that encourages innovation but can create monopoly power.'),
  (8, 'copyright', 'Legal protection for creative works.'),
  (9, 'occupational licensing', 'A requirement that can raise quality or restrict entry and raise prices.'),
  (10, 'asymmetric information', 'One party knowing more than the other, which can cause adverse selection or moral hazard.'),
  (11, 'adverse selection', 'Hidden information that attracts higher-risk participants, as in insurance.'),
  (12, 'moral hazard', 'Hidden action after a transaction, such as taking more risk when insured.'),
  (13, 'nudge', 'A policy that steers choices without forbidding options.'),
  (14, 'cost-benefit analysis', 'Comparing the social costs and benefits of a policy.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-micro';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'ap-micro';
