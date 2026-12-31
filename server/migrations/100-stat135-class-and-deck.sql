-- Migration 100: STAT 135 — Concepts of Statistics, full deck. Catalog: descriptive statistics, MLE, nonparametric methods, optimality, goodness of fit, ANOVA, bootstrap, and least squares.
-- Catalog class id uc-berkeley:stat135:fa26, slug stat135.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'uc-berkeley:stat135:fa26',
  'uc-berkeley',
  'STAT 135',
  'Concepts of Statistics',
  'fa26',
  'Statistics'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'uc-berkeley:stat135:fa26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'uc-berkeley:stat135:fa26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'stat135',
  'STAT 135',
  'Concepts of Statistics — estimation, testing, ANOVA, and bootstrap',
  'uc-berkeley:stat135:fa26',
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
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'stat135');

DELETE FROM public.tidbits
WHERE category_id = 'stat135';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'stat135');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'stat135');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('descriptive', 'Descriptive Statistics and Sampling', 'Summaries, sampling designs, and sampling distributions', 0),
  ('estimation', 'Point Estimation', 'Estimators, bias, variance, MSE, and method of moments', 1),
  ('mle', 'Maximum Likelihood', 'Likelihood, score, Fisher information, and large-sample MLE behavior', 2),
  ('intervals', 'Confidence Intervals', 'Pivots, coverage, and common interval constructions', 3),
  ('testing', 'Hypothesis Testing', 'Nulls, errors, p-values, power, and likelihood-ratio tests', 4),
  ('two-sample', 'Two-Sample and Paired Comparisons', 'Independent samples, paired data, and variance comparisons', 5),
  ('gof', 'Goodness of Fit and Contingency Tables', 'Chi-squared tests, independence, and multinomial models', 6),
  ('nonparametric', 'Nonparametric Methods', 'Ranks, signs, Wilcoxon, and distribution-free tests', 7),
  ('anova', 'Analysis of Variance', 'One-way and two-way ANOVA, contrasts, and assumptions', 8),
  ('regression-boot', 'Least Squares, Bootstrap, and Model Checking', 'Linear models, residual diagnostics, and computer-intensive inference', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'stat135'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Descriptive Statistics and Sampling
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'descriptive'
CROSS JOIN (VALUES
  (0, 'population', 'The complete set of units about which a study wants to draw conclusions.'),
  (1, 'sample', 'The subset of the population that is actually observed.'),
  (2, 'parameter', 'A numerical characteristic of a population, such as a mean or proportion.'),
  (3, 'statistic', 'A numerical summary computed from a sample.'),
  (4, 'simple random sample', 'A sample in which every subset of a given size is equally likely.'),
  (5, 'stratified sample', 'A sample drawn separately within subgroups and then combined.'),
  (6, 'bias', 'A systematic tendency of a sampling or measurement process to miss the target.'),
  (7, 'sample mean', 'The arithmetic average of observed values, x-bar.'),
  (8, 'sample variance', 'The average squared deviation from the sample mean, usually with divisor n-1.'),
  (9, 'median', 'The middle value of an ordered sample, resistant to outliers.'),
  (10, 'interquartile range', 'The difference between the third and first quartiles.'),
  (11, 'histogram', 'A binned display of a numeric sample used to inspect shape, center, and spread.'),
  (12, 'sampling distribution', 'The distribution of a statistic over repeated samples from the same population.'),
  (13, 'standard error', 'The standard deviation of a sampling distribution.'),
  (14, 'central limit theorem', 'For large n, the sample mean is approximately normal even if the population is not.')
) AS c(pos, front, back)
WHERE d.slug = 'stat135';

-- =====================================================================
-- 2. Point Estimation
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'estimation'
CROSS JOIN (VALUES
  (0, 'estimator', 'A rule that maps sample data to an estimate of a parameter.'),
  (1, 'estimate', 'The numerical value produced by an estimator on a particular sample.'),
  (2, 'unbiased estimator', 'An estimator whose expected value equals the parameter for all parameter values.'),
  (3, 'bias of an estimator', 'The expected value of the estimator minus the parameter.'),
  (4, 'variance of an estimator', 'The spread of the estimator''s sampling distribution.'),
  (5, 'mean squared error', 'Variance plus squared bias, a combined measure of estimator accuracy.'),
  (6, 'consistency', 'The property that an estimator converges in probability to the parameter as n grows.'),
  (7, 'method of moments', 'Estimating parameters by equating sample moments to population moments.'),
  (8, 'plug-in estimator', 'An estimator formed by replacing population quantities with their sample counterparts.'),
  (9, 'standard error estimate', 'A data-based estimate of the standard deviation of an estimator.'),
  (10, 'efficiency', 'A comparison of estimator variances; a more efficient unbiased estimator has smaller variance.'),
  (11, 'sufficient statistic', 'A statistic that contains all sample information about a parameter.'),
  (12, 'Cramer-Rao idea', 'A lower bound on the variance of unbiased estimators under regularity conditions.'),
  (13, 'robust estimator', 'An estimator that remains stable when a few observations are extreme or the model is slightly wrong.'),
  (14, 'trimmed mean', 'An average computed after discarding a fraction of the smallest and largest observations.')
) AS c(pos, front, back)
WHERE d.slug = 'stat135';

-- =====================================================================
-- 3. Maximum Likelihood
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'mle'
CROSS JOIN (VALUES
  (0, 'likelihood function', 'The joint density or mass of the observed data, viewed as a function of the parameter.'),
  (1, 'log-likelihood', 'The logarithm of the likelihood, often easier to maximize.'),
  (2, 'maximum likelihood estimator', 'The parameter value that maximizes the likelihood of the observed sample.'),
  (3, 'score function', 'The derivative of the log-likelihood with respect to the parameter.'),
  (4, 'Fisher information', 'The expected curvature of the log-likelihood, measuring how sharply the data identify the parameter.'),
  (5, 'invariance of MLE', 'If theta-hat is the MLE of theta, then g(theta-hat) is the MLE of g(theta).'),
  (6, 'asymptotic normality of MLE', 'Under regularity conditions, the MLE is approximately normal with variance 1/(n I(theta)).'),
  (7, 'likelihood ratio', 'The ratio of maximized likelihoods under nested models, used for testing and intervals.'),
  (8, 'iid sample', 'Observations that are independent and identically distributed.'),
  (9, 'Bernoulli MLE', 'For n independent Bernoulli trials, the MLE of p is the sample proportion.'),
  (10, 'normal MLE', 'For a normal sample with known variance, the MLE of the mean is the sample mean.'),
  (11, 'support depending on parameter', 'A case such as Uniform(0, theta) where the MLE is the sample maximum, not a score root.'),
  (12, 'regularity conditions', 'Smoothness and support assumptions that justify standard MLE asymptotics.'),
  (13, 'observed information', 'The negative second derivative of the log-likelihood at the MLE, used to estimate standard error.'),
  (14, 'profile likelihood', 'A likelihood maximized over nuisance parameters so that inference can focus on a parameter of interest.')
) AS c(pos, front, back)
WHERE d.slug = 'stat135';

-- =====================================================================
-- 4. Confidence Intervals
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'intervals'
CROSS JOIN (VALUES
  (0, 'confidence interval', 'A random interval that covers the parameter with a stated long-run frequency.'),
  (1, 'coverage probability', 'The probability that a confidence procedure includes the true parameter.'),
  (2, 'confidence level', 'The target coverage, such as 95 percent.'),
  (3, 'pivot', 'A quantity depending on data and parameter whose distribution does not depend on unknown parameters.'),
  (4, 'z interval', 'An interval for a mean using a normal critical value, appropriate when sigma is known or n is large.'),
  (5, 't interval', 'An interval for a normal mean with unknown variance, using a Student t critical value.'),
  (6, 'degrees of freedom', 'The parameter of a t or chi-squared distribution, often n-1 for a single normal sample.'),
  (7, 'margin of error', 'The half-width of a symmetric confidence interval.'),
  (8, 'interval for a proportion', 'An interval for p based on the sample proportion and its standard error, with several variants.'),
  (9, 'chi-squared interval for variance', 'An interval for a normal variance based on (n-1) s squared / sigma squared.'),
  (10, 'one-sided interval', 'A confidence bound that limits a parameter from only one direction.'),
  (11, 'interpretation of 95 percent', 'In repeated sampling, about 95 percent of such intervals contain the parameter; a realized interval either does or does not.'),
  (12, 'sample size for a mean', 'The n needed to achieve a target margin of error, growing with variance and confidence level.'),
  (13, 'bootstrap percentile interval', 'An interval formed from the empirical quantiles of bootstrap replicates.'),
  (14, 'duality with tests', 'A two-sided level-alpha test rejects exactly when the corresponding 1-alpha interval excludes the hypothesized value.')
) AS c(pos, front, back)
WHERE d.slug = 'stat135';

-- =====================================================================
-- 5. Hypothesis Testing
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'testing'
CROSS JOIN (VALUES
  (0, 'null hypothesis', 'A precise claim, often of no effect, that a test attempts to reject.'),
  (1, 'alternative hypothesis', 'The claim accepted if the null is rejected.'),
  (2, 'test statistic', 'A sample quantity whose null distribution is used to judge evidence.'),
  (3, 'significance level', 'The chosen Type I error probability, alpha.'),
  (4, 'Type I error', 'Rejecting a true null hypothesis.'),
  (5, 'Type II error', 'Failing to reject a false null hypothesis.'),
  (6, 'power', 'The probability of rejecting the null when a specified alternative is true.'),
  (7, 'p-value', 'The probability, under the null, of a test statistic at least as extreme as the one observed.'),
  (8, 'rejection region', 'The set of test-statistic values that lead to rejecting the null.'),
  (9, 'one-sample z test', 'A test of a mean using a normal statistic when the standard deviation is known.'),
  (10, 'one-sample t test', 'A test of a normal mean with unknown variance.'),
  (11, 'Neyman-Pearson lemma', 'For simple hypotheses, the most powerful test rejects for large values of the likelihood ratio.'),
  (12, 'likelihood-ratio test', 'A test that compares the maximum likelihood under the null with the unrestricted maximum.'),
  (13, 'multiple testing', 'The inflation of false positives when many hypotheses are tested without adjustment.'),
  (14, 'effect size', 'The magnitude of a departure from the null, distinct from statistical significance.')
) AS c(pos, front, back)
WHERE d.slug = 'stat135';

-- =====================================================================
-- 6. Two-Sample and Paired Comparisons
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'two-sample'
CROSS JOIN (VALUES
  (0, 'independent samples', 'Two groups whose observations are not matched or paired.'),
  (1, 'two-sample t test', 'A test of equality of two normal means, with pooled or unpooled variance estimates.'),
  (2, 'Welch test', 'A two-sample t test that does not assume equal variances.'),
  (3, 'pooled variance', 'A weighted average of two sample variances used when equal population variances are assumed.'),
  (4, 'paired sample', 'Observations linked in pairs, such as before-and-after measurements on the same unit.'),
  (5, 'paired t test', 'A one-sample t test applied to within-pair differences.'),
  (6, 'two-sample proportion test', 'A test comparing two binomial proportions using a pooled or unpooled standard error.'),
  (7, 'F test for variances', 'A test of equality of two normal variances based on the ratio of sample variances.'),
  (8, 'confidence interval for a difference', 'An interval for mu1 - mu2 or p1 - p2 that shows both magnitude and uncertainty.'),
  (9, 'blocking', 'Pairing or grouping similar units to reduce nuisance variation.'),
  (10, 'randomization', 'Assigning treatments by chance so that unmeasured confounders are balanced in expectation.'),
  (11, 'observational comparison', 'A comparison of groups that were not randomly assigned, so confounding is a threat.'),
  (12, 'confounder', 'A variable associated with both group membership and outcome that can distort a comparison.'),
  (13, 'matched pairs', 'Units paired on covariates before treatment or measurement to improve precision.'),
  (14, 'practical vs statistical significance', 'A tiny difference can be statistically detectable in a large sample without being scientifically important.')
) AS c(pos, front, back)
WHERE d.slug = 'stat135';

-- =====================================================================
-- 7. Goodness of Fit and Contingency Tables
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'gof'
CROSS JOIN (VALUES
  (0, 'multinomial distribution', 'A distribution for counts in k categories with fixed n and category probabilities.'),
  (1, 'goodness-of-fit test', 'A test of whether observed category counts match a hypothesized distribution.'),
  (2, 'Pearson chi-squared statistic', 'The sum of (observed - expected) squared divided by expected.'),
  (3, 'expected count', 'The count predicted in a cell if the null model is true.'),
  (4, 'chi-squared approximation', 'The large-sample approximation of Pearson''s statistic by a chi-squared distribution.'),
  (5, 'degrees of freedom for GOF', 'k - 1 - r, where r is the number of parameters estimated from the data.'),
  (6, 'contingency table', 'A cross-classification of counts by two or more categorical variables.'),
  (7, 'test of independence', 'A chi-squared test of whether row and column classifications are independent.'),
  (8, 'test of homogeneity', 'A chi-squared test of whether several populations share the same category probabilities.'),
  (9, 'expected count under independence', 'Row total times column total divided by the grand total.'),
  (10, 'standardized residual', 'A cell residual scaled by its estimated standard error, used to locate lack of fit.'),
  (11, 'Fisher exact test', 'A test for a 2-by-2 table based on the hypergeometric distribution, useful when counts are small.'),
  (12, 'Yates correction', 'A continuity correction sometimes applied to 2-by-2 chi-squared tests.'),
  (13, 'sparse table', 'A contingency table with small expected counts, where chi-squared approximations can fail.'),
  (14, 'likelihood-ratio GOF statistic', 'G squared, twice the sum of observed times log(observed/expected).')
) AS c(pos, front, back)
WHERE d.slug = 'stat135';

-- =====================================================================
-- 8. Nonparametric Methods
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'nonparametric'
CROSS JOIN (VALUES
  (0, 'nonparametric method', 'A procedure that does not assume a fully specified parametric family such as the normal.'),
  (1, 'rank', 'The position of an observation in the ordered sample.'),
  (2, 'sign test', 'A test of a median based on the number of observations above a hypothesized value.'),
  (3, 'Wilcoxon signed-rank test', 'A paired or one-sample test that uses signed ranks of differences.'),
  (4, 'Wilcoxon rank-sum test', 'A two-sample test based on the ranks of the combined samples, also called Mann-Whitney.'),
  (5, 'Mann-Whitney statistic', 'A count of pairwise comparisons between two samples, equivalent to the rank-sum statistic.'),
  (6, 'Kruskal-Wallis test', 'A rank-based extension of one-way ANOVA to more than two groups.'),
  (7, 'Spearman correlation', 'A correlation computed from ranks rather than raw values.'),
  (8, 'Kendall tau', 'A rank correlation based on concordant and discordant pairs.'),
  (9, 'Kolmogorov-Smirnov test', 'A goodness-of-fit test based on the maximum distance between empirical and hypothesized CDFs.'),
  (10, 'empirical distribution function', 'The step function that jumps by 1/n at each observed value.'),
  (11, 'distribution-free test', 'A test whose null distribution does not depend on the unknown continuous distribution of the data.'),
  (12, 'ties', 'Equal observations that require midranks or a correction in rank procedures.'),
  (13, 'efficiency of rank tests', 'Rank tests can be nearly as powerful as t tests under normality and more powerful under heavy tails.'),
  (14, 'median confidence interval', 'An interval for a population median constructed from order statistics or signs.')
) AS c(pos, front, back)
WHERE d.slug = 'stat135';

-- =====================================================================
-- 9. Analysis of Variance
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'anova'
CROSS JOIN (VALUES
  (0, 'analysis of variance', 'A method that partitions total variation into between-group and within-group components.'),
  (1, 'one-way ANOVA', 'A comparison of means across levels of a single factor.'),
  (2, 'factor', 'A categorical explanatory variable whose levels define groups.'),
  (3, 'treatment', 'A level of a factor applied to experimental units.'),
  (4, 'between-group sum of squares', 'Variation of group means around the grand mean.'),
  (5, 'within-group sum of squares', 'Variation of observations around their own group means.'),
  (6, 'mean square', 'A sum of squares divided by its degrees of freedom.'),
  (7, 'ANOVA F statistic', 'The ratio of between-group mean square to within-group mean square.'),
  (8, 'ANOVA assumptions', 'Independent observations, equal variances, and approximately normal errors within groups.'),
  (9, 'multiple comparisons', 'Follow-up tests of specific mean differences after a significant ANOVA, with error-rate control.'),
  (10, 'Bonferroni correction', 'Dividing alpha by the number of tests to control the familywise error rate.'),
  (11, 'contrast', 'A linear combination of group means whose coefficients sum to zero.'),
  (12, 'two-way ANOVA', 'A model with two factors, including main effects and possibly an interaction.'),
  (13, 'interaction', 'A situation in which the effect of one factor depends on the level of another.'),
  (14, 'randomized block design', 'An ANOVA design that groups similar units into blocks to reduce error variance.')
) AS c(pos, front, back)
WHERE d.slug = 'stat135';

-- =====================================================================
-- 10. Least Squares, Bootstrap, and Model Checking
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'regression-boot'
CROSS JOIN (VALUES
  (0, 'least squares', 'Fitting a line or plane by minimizing the sum of squared residuals.'),
  (1, 'simple linear regression', 'A model Y = beta0 + beta1 x + error with one predictor.'),
  (2, 'slope estimator', 'The least-squares estimate of beta1, equal to the sample covariance of x and y divided by the variance of x.'),
  (3, 'intercept estimator', 'The least-squares estimate of beta0, equal to y-bar minus slope times x-bar.'),
  (4, 'residual', 'Observed response minus fitted response.'),
  (5, 'residual plot', 'A graph of residuals versus fitted values or a predictor, used to check linearity and constant variance.'),
  (6, 'R squared', 'The fraction of response variation explained by the linear fit.'),
  (7, 'standard error of regression', 'The residual standard deviation, estimating the noise scale sigma.'),
  (8, 't test for slope', 'A test of H0: beta1 = 0 using the slope estimate divided by its standard error.'),
  (9, 'confidence band', 'An interval estimate for the mean response at a given x.'),
  (10, 'prediction interval', 'An interval for a new observation at a given x, wider than the confidence band for the mean.'),
  (11, 'leverage', 'A measure of how far a predictor value is from the mean, indicating potential influence on the fit.'),
  (12, 'bootstrap for regression', 'Resampling residuals or cases to estimate sampling variability of regression coefficients.'),
  (13, 'heteroscedasticity', 'Nonconstant error variance, which invalidates ordinary least-squares standard errors.'),
  (14, 'model checking', 'Examining residuals, influence, and out-of-sample error before interpreting a fitted model.')
) AS c(pos, front, back)
WHERE d.slug = 'stat135';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'stat135';
