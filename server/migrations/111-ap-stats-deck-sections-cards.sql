-- Migration 111: AP Statistics full deck. Exploring data, sampling, probability, and inference.
-- Catalog class id hs-ap:ap_stats:ap26, slug ap-stats.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'hs-ap:ap_stats:ap26',
  'high-school-ap',
  'AP Stats',
  'AP Statistics',
  'ap26',
  'Mathematics'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'hs-ap:ap_stats:ap26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'hs-ap:ap_stats:ap26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'ap-stats',
  'AP Statistics',
  'Data analysis, probability, inference, and experimental design',
  'hs-ap:ap_stats:ap26',
  'system',
  true,
  '📊',
  0
)
ON CONFLICT (slug) DO UPDATE SET
  title       = EXCLUDED.title,
  description = EXCLUDED.description,
  class_id    = EXCLUDED.class_id,
  cover_emoji = EXCLUDED.cover_emoji;

DELETE FROM public.saved_tidbits
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'ap-stats');

DELETE FROM public.tidbits
WHERE category_id = 'ap-stats';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-stats');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-stats');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('one-var', 'Exploring One-Variable Data', 'Displays, center, spread, and outliers', 0),
  ('two-var', 'Exploring Two-Variable Data', 'Scatterplots, correlation, and least-squares regression', 1),
  ('collect', 'Collecting Data', 'Sampling, experiments, bias, and scope of inference', 2),
  ('prob', 'Probability and Random Variables', 'Rules, independence, and discrete distributions', 3),
  ('normal', 'Normal and Sampling Distributions', 'Normal models, CLT, and sampling variability', 4),
  ('ci', 'Confidence Intervals', 'Interval estimation for means and proportions', 5),
  ('tests', 'Significance Tests', 'Hypotheses, p-values, errors, and common tests', 6),
  ('chi', 'Chi-Squared Tests', 'Goodness of fit, homogeneity, and independence', 7),
  ('slope', 'Inference for Regression', 't procedures for slope and residual conditions', 8),
  ('stats-skills', 'Inference Skills and Study Design', 'Choosing procedures and writing conclusions', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'ap-stats'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Exploring One-Variable Data
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'one-var'
CROSS JOIN (VALUES
  (0, 'categorical variable', 'A variable that records group membership rather than a numerical measurement.'),
  (1, 'quantitative variable', 'A variable that takes numerical values with units.'),
  (2, 'bar chart', 'A display of counts or proportions for categories.'),
  (3, 'histogram', 'A display of a quantitative variable binned into intervals.'),
  (4, 'dotplot', 'A display that stacks dots for each observed value.'),
  (5, 'stemplot', 'A display that splits each value into a stem and a leaf.'),
  (6, 'SOCS', 'Shape, outliers, center, and spread: a checklist for describing a distribution.'),
  (7, 'mean', 'The arithmetic average, sensitive to outliers.'),
  (8, 'median', 'The middle value of an ordered list, resistant to outliers.'),
  (9, 'standard deviation', 'A typical distance of observations from the mean.'),
  (10, 'IQR', 'The interquartile range, Q3 - Q1.'),
  (11, 'five-number summary', 'Minimum, Q1, median, Q3, and maximum.'),
  (12, 'boxplot', 'A display of the five-number summary that flags outliers.'),
  (13, 'outlier rule', 'A common rule flags values more than 1.5 IQR below Q1 or above Q3.'),
  (14, 'skew', 'A distribution with a longer tail on one side.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-stats';

-- =====================================================================
-- 2. Exploring Two-Variable Data
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'two-var'
CROSS JOIN (VALUES
  (0, 'scatterplot', 'A plot of two quantitative variables as points.'),
  (1, 'response variable', 'The outcome variable, usually placed on the y-axis.'),
  (2, 'explanatory variable', 'The predictor variable, usually placed on the x-axis.'),
  (3, 'correlation', 'A measure of the strength and direction of a linear association, r.'),
  (4, 'correlation properties', 'r is unitless, between -1 and 1, and unchanged by linear rescaling.'),
  (5, 'least-squares regression', 'The line that minimizes the sum of squared residuals.'),
  (6, 'slope interpretation', 'The predicted change in y for a one-unit increase in x.'),
  (7, 'intercept interpretation', 'The predicted y when x is 0, meaningful only if x = 0 is in range.'),
  (8, 'residual', 'Observed y minus predicted y.'),
  (9, 'residual plot', 'A plot of residuals versus x or predicted y, used to check linearity.'),
  (10, 'coefficient of determination', 'r squared, the fraction of variation in y explained by the linear fit.'),
  (11, 'extrapolation', 'Predicting outside the range of observed x values.'),
  (12, 'influential point', 'A point that strongly affects the slope or correlation.'),
  (13, 'outlier in regression', 'A point with a large residual.'),
  (14, 'high leverage', 'An x-value far from the mean of x.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-stats';

-- =====================================================================
-- 3. Collecting Data
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'collect'
CROSS JOIN (VALUES
  (0, 'population', 'The entire group about which a study wants to draw conclusions.'),
  (1, 'sample', 'The subset of the population that is actually observed.'),
  (2, 'census', 'A study that attempts to measure every unit in the population.'),
  (3, 'simple random sample', 'A sample in which every subset of a given size is equally likely.'),
  (4, 'stratified sample', 'A sample drawn separately within homogeneous subgroups.'),
  (5, 'cluster sample', 'A sample that randomly selects groups and then studies units in those groups.'),
  (6, 'convenience sample', 'A sample chosen by ease of access, usually biased.'),
  (7, 'voluntary response sample', 'A sample of people who choose to participate, often biased.'),
  (8, 'undercoverage', 'Bias from leaving part of the population out of the sampling frame.'),
  (9, 'nonresponse', 'Bias that occurs when selected people do not participate.'),
  (10, 'observational study', 'A study that records variables without imposing treatments.'),
  (11, 'experiment', 'A study that imposes treatments and measures responses.'),
  (12, 'random assignment', 'Assigning treatments by chance so groups are comparable.'),
  (13, 'blinding', 'Keeping subjects or evaluators unaware of treatment assignment.'),
  (14, 'confounding', 'Mixing the effect of a treatment with the effect of another variable.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-stats';

-- =====================================================================
-- 4. Probability and Random Variables
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'prob'
CROSS JOIN (VALUES
  (0, 'probability', 'A number between 0 and 1 measuring how likely an event is.'),
  (1, 'complement rule', 'P(A^c) = 1 - P(A).'),
  (2, 'addition rule', 'P(A or B) = P(A) + P(B) - P(A and B).'),
  (3, 'multiplication rule', 'P(A and B) = P(A) P(B|A).'),
  (4, 'conditional probability', 'P(B|A) = P(A and B) / P(A).'),
  (5, 'independence', 'Events are independent if P(A and B) = P(A) P(B).'),
  (6, 'mutually exclusive', 'Events that cannot occur together.'),
  (7, 'random variable', 'A variable whose value is a numerical outcome of a chance process.'),
  (8, 'discrete random variable', 'A random variable with a countable set of possible values.'),
  (9, 'expected value', 'The mean of a random variable, a probability-weighted average.'),
  (10, 'variance of a random variable', 'The expected squared deviation from the mean.'),
  (11, 'linear transformation', 'Rules for how mean and standard deviation change under aX + b.'),
  (12, 'sum of independent random variables', 'Means add; variances add if the variables are independent.'),
  (13, 'binomial setting', 'Fixed n, independent trials, two outcomes, constant success probability.'),
  (14, 'geometric setting', 'Independent trials until the first success, with constant success probability.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-stats';

-- =====================================================================
-- 5. Normal and Sampling Distributions
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'normal'
CROSS JOIN (VALUES
  (0, 'density curve', 'A curve whose area represents probability for a continuous random variable.'),
  (1, 'normal distribution', 'A symmetric bell-shaped distribution described by mean and standard deviation.'),
  (2, '68-95-99.7 rule', 'Approximate percentages within 1, 2, and 3 standard deviations of the mean of a normal distribution.'),
  (3, 'z-score', 'The number of standard deviations a value is from the mean.'),
  (4, 'standard normal', 'The normal distribution with mean 0 and standard deviation 1.'),
  (5, 'parameter', 'A numerical characteristic of a population.'),
  (6, 'statistic', 'A numerical summary computed from a sample.'),
  (7, 'sampling distribution', 'The distribution of a statistic over repeated samples.'),
  (8, 'unbiased estimator', 'A statistic whose sampling distribution is centered at the parameter.'),
  (9, 'sample proportion', 'p-hat, the fraction of successes in a sample.'),
  (10, 'sample mean', 'x-bar, the average of sample values.'),
  (11, 'central limit theorem', 'For large n, the sampling distribution of x-bar is approximately normal.'),
  (12, 'standard error', 'The standard deviation of a sampling distribution, often estimated from data.'),
  (13, '10 percent condition', 'A guideline that the sample be at most 10 percent of the population when sampling without replacement.'),
  (14, 'large counts condition', 'A guideline that expected successes and failures be at least 10 for normal approximations to proportions.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-stats';

-- =====================================================================
-- 6. Confidence Intervals
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'ci'
CROSS JOIN (VALUES
  (0, 'confidence interval', 'An interval estimate computed from a sample, with a stated confidence level.'),
  (1, 'confidence level', 'The long-run capture rate of a confidence procedure, such as 95 percent.'),
  (2, 'margin of error', 'The half-width of a typical two-sided confidence interval.'),
  (3, 'one-sample z interval for p', 'p-hat plus or minus z-star times the standard error of p-hat.'),
  (4, 'one-sample t interval for mu', 'x-bar plus or minus t-star times s / sqrt(n).'),
  (5, 't distribution', 'A family of distributions used when sigma is unknown, indexed by degrees of freedom.'),
  (6, 'degrees of freedom', 'For a one-sample t procedure, n - 1.'),
  (7, 'critical value', 'The z-star or t-star multiplier corresponding to a confidence level.'),
  (8, 'interpreting a confidence interval', 'We are C percent confident that the interval captures the parameter.'),
  (9, 'interpreting confidence level', 'In repeated sampling, C percent of such intervals capture the parameter.'),
  (10, 'sample size for a proportion', 'n grows with confidence level and desired precision, and is largest near p = 0.5.'),
  (11, 'sample size for a mean', 'n grows with sigma, confidence level, and desired precision.'),
  (12, 'two-sample z interval for p1 - p2', 'An interval for the difference of two proportions.'),
  (13, 'two-sample t interval for mu1 - mu2', 'An interval for the difference of two means.'),
  (14, 'paired t interval', 'A one-sample t interval applied to differences within pairs.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-stats';

-- =====================================================================
-- 7. Significance Tests
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'tests'
CROSS JOIN (VALUES
  (0, 'null hypothesis', 'A claim of no effect or no difference, written H0.'),
  (1, 'alternative hypothesis', 'The claim a test is designed to detect, written Ha.'),
  (2, 'p-value', 'The probability, assuming H0 is true, of a result at least as extreme as the one observed.'),
  (3, 'significance level', 'The cutoff alpha used to decide whether a p-value is small enough to reject H0.'),
  (4, 'Type I error', 'Rejecting a true null hypothesis.'),
  (5, 'Type II error', 'Failing to reject a false null hypothesis.'),
  (6, 'power', 'The probability of correctly rejecting a false null hypothesis.'),
  (7, 'one-sample z test for p', 'A test of a population proportion using a normal statistic.'),
  (8, 'one-sample t test for mu', 'A test of a population mean when sigma is unknown.'),
  (9, 'two-sample t test', 'A test comparing two means from independent samples.'),
  (10, 'paired t test', 'A one-sample t test on differences within pairs.'),
  (11, 'test statistic', 'A standardized measure of how far a sample result is from the null value.'),
  (12, 'statistically significant', 'A result whose p-value is less than the chosen alpha.'),
  (13, 'practical significance', 'Whether an effect is large enough to matter in context.'),
  (14, 'multiple analyses caution', 'Running many tests inflates the chance of a Type I error.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-stats';

-- =====================================================================
-- 8. Chi-Squared Tests
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'chi'
CROSS JOIN (VALUES
  (0, 'chi-squared statistic', 'The sum of (observed - expected) squared divided by expected.'),
  (1, 'goodness-of-fit test', 'A test of whether one categorical variable matches a hypothesized distribution.'),
  (2, 'test of homogeneity', 'A test of whether several populations share the same category distribution.'),
  (3, 'test of independence', 'A test of whether two categorical variables are associated in one sample.'),
  (4, 'expected count', 'The count predicted in a cell if the null model is true.'),
  (5, 'chi-squared degrees of freedom', 'For a two-way table, (rows - 1)(columns - 1).'),
  (6, 'chi-squared conditions', 'Random data, and expected counts large enough, often at least 5.'),
  (7, 'two-way table', 'A table of counts classified by two categorical variables.'),
  (8, 'observed count', 'The actual count in a cell of a table.'),
  (9, 'large chi-squared', 'A large statistic gives a small p-value and evidence against the null.'),
  (10, 'follow-up comparison', 'Examining which cells contribute most after a significant chi-squared test.'),
  (11, 'GOF expected count', 'Sample size times hypothesized category probability.'),
  (12, 'independence expected count', 'Row total times column total divided by table total.'),
  (13, 'chi-squared distribution', 'A right-skewed family used for chi-squared tests, indexed by degrees of freedom.'),
  (14, 'association vs causation', 'A significant chi-squared test shows association, not necessarily causation.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-stats';

-- =====================================================================
-- 9. Inference for Regression
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'slope'
CROSS JOIN (VALUES
  (0, 'population regression line', 'The true linear model mu_y = alpha + beta x.'),
  (1, 'sample regression line', 'The least-squares line y-hat = a + b x.'),
  (2, 'slope parameter', 'beta, the true change in mean y per unit increase in x.'),
  (3, 't interval for slope', 'b plus or minus t-star times SE_b.'),
  (4, 't test for slope', 'A test of H0: beta = 0 using t = b / SE_b.'),
  (5, 'standard error of the slope', 'A measure of how much the sample slope varies from sample to sample.'),
  (6, 'residual standard deviation', 's, the typical size of a residual.'),
  (7, 'LINER conditions', 'Linear, independent, normal, equal SD, random: a checklist for regression inference.'),
  (8, 'residual plot check', 'A leftover pattern suggests the linear model is inappropriate.'),
  (9, 'normal probability plot', 'A plot used to check whether residuals look approximately normal.'),
  (10, 'equal SD condition', 'The spread of y should be similar across x values.'),
  (11, 'confidence interval for mean response', 'An interval for the mean y at a given x.'),
  (12, 'prediction interval', 'An interval for an individual y at a given x, wider than the interval for the mean.'),
  (13, 'computer output', 'Regression tables that report slope, intercept, SE, t, and p-value.'),
  (14, 'transforming to achieve linearity', 'Using logs or powers when a residual plot shows curvature.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-stats';

-- =====================================================================
-- 10. Inference Skills and Study Design
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'stats-skills'
CROSS JOIN (VALUES
  (0, 'choosing a procedure', 'Matching the parameter, data type, and design to a z, t, or chi-squared method.'),
  (1, 'random sample vs random assignment', 'Random sampling supports generalization; random assignment supports causal claims.'),
  (2, 'scope of inference', 'What a study can conclude, based on how data were collected.'),
  (3, 'blocking', 'Grouping similar experimental units before random assignment to reduce variability.'),
  (4, 'matched pairs design', 'A design that pairs similar units or uses each unit twice.'),
  (5, 'placebo', 'A dummy treatment used to control for the placebo effect.'),
  (6, 'control group', 'A comparison group that receives no treatment or a standard treatment.'),
  (7, 'four-step inference', 'State, plan, do, conclude: a common structure for inference problems.'),
  (8, 'checking conditions', 'Verifying random, 10 percent, and large counts or normality before computing.'),
  (9, 'conclusion in context', 'A sentence that links the statistical result to the real variables.'),
  (10, 'fail to reject H0', 'The data do not provide convincing evidence against the null.'),
  (11, 'reject H0', 'The data provide convincing evidence for the alternative.'),
  (12, 'confidence interval vs test', 'A two-sided test rejects H0 at level alpha exactly when the 1-alpha interval excludes the null value.'),
  (13, 'outlier sensitivity', 'Means, standard deviations, correlation, and regression are not resistant.'),
  (14, 'simulation', 'Using repeated chance processes to approximate a sampling distribution or p-value.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-stats';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'ap-stats';
