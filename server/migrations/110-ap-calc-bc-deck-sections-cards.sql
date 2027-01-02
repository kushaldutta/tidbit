-- Migration 110: AP Calculus BC full deck. AB topics plus integration techniques, series, parametric, polar, and vector-valued functions.
-- Catalog class id hs-ap:ap_calc_bc:ap26, slug ap-calc-bc.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'hs-ap:ap_calc_bc:ap26',
  'high-school-ap',
  'AP Calc BC',
  'AP Calculus BC',
  'ap26',
  'Mathematics'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'hs-ap:ap_calc_bc:ap26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'hs-ap:ap_calc_bc:ap26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'ap-calc-bc',
  'AP Calculus BC',
  'Series, parametric equations, polar coordinates, and advanced integration',
  'hs-ap:ap_calc_bc:ap26',
  'system',
  true,
  '📐',
  0
)
ON CONFLICT (slug) DO UPDATE SET
  title       = EXCLUDED.title,
  description = EXCLUDED.description,
  class_id    = EXCLUDED.class_id,
  cover_emoji = EXCLUDED.cover_emoji;

DELETE FROM public.saved_tidbits
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'ap-calc-bc');

DELETE FROM public.tidbits
WHERE category_id = 'ap-calc-bc';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-calc-bc');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-calc-bc');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('bc-limits-deriv', 'Limits, Derivatives, and Applications', 'Core differentiation skills used throughout BC', 0),
  ('bc-integrals', 'Integrals and the Fundamental Theorem', 'Antiderivatives, FTC, and accumulation', 1),
  ('techniques', 'Integration Techniques', 'Parts, partial fractions, improper integrals, and tables', 2),
  ('apps-bc', 'Applications of Integration', 'Arc length, volumes, and differential equation models', 3),
  ('parametric', 'Parametric Equations and Vectors', 'Parametric derivatives, motion, and vector-valued functions', 4),
  ('polar', 'Polar Coordinates', 'Polar graphs, derivatives, area, and conversion', 5),
  ('series-intro', 'Sequences and Series Basics', 'Convergence, geometric series, and nth-term tests', 6),
  ('series-tests', 'Convergence Tests', 'Integral, comparison, ratio, root, and alternating series tests', 7),
  ('taylor', 'Taylor and Maclaurin Series', 'Power series, Taylor polynomials, and error bounds', 8),
  ('de-bc', 'Differential Equations and BC Skills', 'Euler, logistic models, and exam reasoning', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'ap-calc-bc'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Limits, Derivatives, and Applications
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'bc-limits-deriv'
CROSS JOIN (VALUES
  (0, 'limit', 'The value a function approaches as the input approaches a given number.'),
  (1, 'continuity', 'A function is continuous at a if the limit equals f(a).'),
  (2, 'derivative', 'Instantaneous rate of change, or slope of the tangent line.'),
  (3, 'chain rule', 'The derivative of f(g(x)) is f''(g(x)) g''(x).'),
  (4, 'implicit differentiation', 'Differentiating a relation F(x, y) = 0 without solving for y.'),
  (5, 'related rates', 'Using the chain rule to connect rates of related quantities.'),
  (6, 'Mean Value Theorem', 'Some c in (a, b) has f''(c) equal to the average rate of change on [a, b].'),
  (7, 'L''Hopital rule', 'For 0/0 or inf/inf, the limit of f/g equals the limit of f''/g'' when that limit exists.'),
  (8, 'optimization', 'Finding max or min values under constraints using derivatives.'),
  (9, 'concavity', 'Bending of a graph, determined by the sign of the second derivative.'),
  (10, 'linearization', 'Tangent-line approximation L(x) = f(a) + f''(a)(x - a).'),
  (11, 'particle motion', 'Velocity is the derivative of position; acceleration is the derivative of velocity.'),
  (12, 'inverse function derivative', 'g''(x) = 1 / f''(g(x)) if g is the inverse of f.'),
  (13, 'logarithmic differentiation', 'Differentiating after taking logarithms, useful for variable exponents.'),
  (14, 'Extreme Value Theorem', 'A continuous function on a closed interval attains absolute max and min.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-calc-bc';

-- =====================================================================
-- 2. Integrals and the Fundamental Theorem
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'bc-integrals'
CROSS JOIN (VALUES
  (0, 'antiderivative', 'A function whose derivative is the given function.'),
  (1, 'definite integral', 'Signed area, defined as a limit of Riemann sums.'),
  (2, 'Fundamental Theorem of Calculus', 'Integration and differentiation are inverse processes.'),
  (3, 'u-substitution', 'Reverse chain rule for integration.'),
  (4, 'average value', '1/(b-a) times the integral of f from a to b.'),
  (5, 'net change theorem', 'The integral of a rate equals net change.'),
  (6, 'Riemann sum', 'A rectangle-sum approximation of a definite integral.'),
  (7, 'trapezoidal rule', 'An approximation using trapezoids.'),
  (8, 'accumulation function', 'An integral with a variable upper limit.'),
  (9, 'displacement', 'The integral of velocity.'),
  (10, 'total distance', 'The integral of speed.'),
  (11, 'area between curves', 'Integral of upper minus lower.'),
  (12, 'properties of integrals', 'Linearity, additivity over intervals, and sign change when limits reverse.'),
  (13, 'integral of 1/x', 'ln|x| + C.'),
  (14, 'chain rule with FTC', 'd/dx of integral from a to g(x) of f is f(g(x)) g''(x).')
) AS c(pos, front, back)
WHERE d.slug = 'ap-calc-bc';

-- =====================================================================
-- 3. Integration Techniques
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'techniques'
CROSS JOIN (VALUES
  (0, 'integration by parts', 'Integral of u dv = u v - integral of v du.'),
  (1, 'LIATE', 'A common priority order for choosing u in integration by parts: log, inverse trig, algebraic, trig, exponential.'),
  (2, 'partial fractions', 'Decomposing a rational function into simpler fractions before integrating.'),
  (3, 'improper integral', 'An integral with an infinite limit or an unbounded integrand, defined as a limit.'),
  (4, 'convergent improper integral', 'An improper integral whose defining limit exists and is finite.'),
  (5, 'divergent improper integral', 'An improper integral whose defining limit does not exist as a finite number.'),
  (6, 'p-integral test idea', 'Integral from 1 to infinity of 1/x^p converges for p > 1.'),
  (7, 'trigonometric integral', 'An integral involving powers of sine, cosine, or other trig functions.'),
  (8, 'trig substitution', 'A substitution such as x = a sin theta used for integrands with sqrt(a squared - x squared).'),
  (9, 'completing the square', 'Rewriting a quadratic to match a standard inverse-trig or log form.'),
  (10, 'long division of rationals', 'Dividing polynomials when the numerator degree is at least the denominator degree.'),
  (11, 'tabular integration', 'A shortcut for repeated integration by parts.'),
  (12, 'integral of tan x', 'ln|sec x| + C, or -ln|cos x| + C.'),
  (13, 'integral of sec x', 'ln|sec x + tan x| + C.'),
  (14, 'comparison for improper integrals', 'If 0 <= f <= g and the integral of g converges, then the integral of f converges.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-calc-bc';

-- =====================================================================
-- 4. Applications of Integration
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'apps-bc'
CROSS JOIN (VALUES
  (0, 'disk method', 'Volume by integrating pi R squared.'),
  (1, 'washer method', 'Volume by integrating pi (R outer squared - R inner squared).'),
  (2, 'shell method', 'Volume by integrating 2 pi x f(x) for rotation about the y-axis.'),
  (3, 'arc length', 'Integral of sqrt(1 + (dy/dx) squared) dx for a function y = f(x).'),
  (4, 'volume by cross sections', 'Integral of A(x) dx.'),
  (5, 'separable differential equation', 'An equation that can be written g(y) dy = f(x) dx.'),
  (6, 'slope field', 'A graphical display of dy/dx at sample points.'),
  (7, 'Euler method', 'A numerical tangent-line stepping method for differential equations.'),
  (8, 'logistic model', 'dy/dt = k y (1 - y/L).'),
  (9, 'exponential model', 'dy/dt = k y.'),
  (10, 'initial value problem', 'A differential equation together with an initial condition.'),
  (11, 'area in polar coordinates', 'Integral of (1/2) r squared d theta.'),
  (12, 'parametric arc length', 'Integral of sqrt((dx/dt) squared + (dy/dt) squared) dt.'),
  (13, 'work integral', 'Integral of force over distance, used in some applied BC problems.'),
  (14, 'density and mass', 'Integral of density times thickness or length for a variable-density object.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-calc-bc';

-- =====================================================================
-- 5. Parametric Equations and Vectors
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'parametric'
CROSS JOIN (VALUES
  (0, 'parametric equations', 'A curve given by x = f(t) and y = g(t).'),
  (1, 'parameter', 'The independent variable t in a parametric representation.'),
  (2, 'parametric derivative', 'dy/dx = (dy/dt) / (dx/dt) when dx/dt is not zero.'),
  (3, 'second derivative parametric', 'd squared y / dx squared = [d/dt (dy/dx)] / (dx/dt).'),
  (4, 'parametric tangent', 'A tangent line found from dy/dx at a given t.'),
  (5, 'vector-valued function', 'A function r(t) = <x(t), y(t)> that traces a plane curve.'),
  (6, 'velocity vector', 'The derivative r''(t) = <x''(t), y''(t)>.'),
  (7, 'speed', 'The magnitude of the velocity vector.'),
  (8, 'acceleration vector', 'The derivative of velocity.'),
  (9, 'position from velocity', 'r(t) = r(t0) + integral of v from t0 to t.'),
  (10, 'eliminating the parameter', 'Rewriting a parametric curve as a Cartesian equation when possible.'),
  (11, 'orientation', 'The direction of travel along a parametric curve as t increases.'),
  (12, 'horizontal tangent', 'A point where dy/dt = 0 and dx/dt is not zero.'),
  (13, 'vertical tangent', 'A point where dx/dt = 0 and dy/dt is not zero.'),
  (14, 'parametric motion problem', 'Using x(t) and y(t) to answer questions about path, speed, and distance.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-calc-bc';

-- =====================================================================
-- 6. Polar Coordinates
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'polar'
CROSS JOIN (VALUES
  (0, 'polar coordinates', 'A point described by radius r and angle theta.'),
  (1, 'polar to Cartesian', 'x = r cos theta, y = r sin theta.'),
  (2, 'Cartesian to polar', 'r squared = x squared + y squared, tan theta = y/x with quadrant care.'),
  (3, 'polar graph', 'A curve defined by r = f(theta).'),
  (4, 'cardioid', 'A heart-shaped polar curve such as r = a(1 + cos theta).'),
  (5, 'limacon', 'A polar curve r = a + b cos theta or r = a + b sin theta.'),
  (6, 'rose curve', 'A polar curve r = a cos(n theta) or r = a sin(n theta).'),
  (7, 'polar area', 'Integral of (1/2) r squared d theta between two angles.'),
  (8, 'area between polar curves', 'Integral of (1/2)(r_outer squared - r_inner squared) d theta.'),
  (9, 'polar slope', 'dy/dx found from parametric forms x = r cos theta and y = r sin theta.'),
  (10, 'pole', 'The origin in polar coordinates.'),
  (11, 'symmetry of polar graphs', 'Tests involving theta, -theta, or pi - theta that reveal symmetry.'),
  (12, 'intersection of polar curves', 'Points found by solving r1(theta) = r2(theta), plus checking the pole.'),
  (13, 'negative r', 'A polar point with r < 0, plotted opposite the given angle.'),
  (14, 'circle in polar form', 'Equations such as r = a, r = 2a cos theta, or r = 2a sin theta.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-calc-bc';

-- =====================================================================
-- 7. Sequences and Series Basics
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'series-intro'
CROSS JOIN (VALUES
  (0, 'sequence', 'An ordered list of numbers a_n.'),
  (1, 'series', 'The sum of the terms of a sequence.'),
  (2, 'partial sum', 'The sum of the first n terms of a series.'),
  (3, 'convergence of a series', 'The partial sums approach a finite limit.'),
  (4, 'divergence of a series', 'The partial sums do not approach a finite limit.'),
  (5, 'geometric series', 'A series sum a r^n, which converges to a/(1-r) when |r| < 1.'),
  (6, 'nth-term test', 'If a_n does not approach 0, the series diverges.'),
  (7, 'harmonic series', 'The series sum 1/n, which diverges.'),
  (8, 'p-series', 'The series sum 1/n^p, which converges for p > 1.'),
  (9, 'telescoping series', 'A series whose partial sums collapse after cancellation.'),
  (10, 'remainder', 'The difference between the sum of a series and a partial sum.'),
  (11, 'absolute convergence', 'Convergence of the series of absolute values.'),
  (12, 'conditional convergence', 'A series that converges but does not converge absolutely.'),
  (13, 'alternating series', 'A series whose terms alternate in sign.'),
  (14, 'geometric remainder', 'For a convergent geometric series, the tail can be summed exactly.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-calc-bc';

-- =====================================================================
-- 8. Convergence Tests
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'series-tests'
CROSS JOIN (VALUES
  (0, 'integral test', 'A positive decreasing series converges if and only if the corresponding improper integral converges.'),
  (1, 'comparison test', 'If 0 <= a_n <= b_n and sum b_n converges, then sum a_n converges.'),
  (2, 'limit comparison test', 'If a_n / b_n approaches a positive finite limit, the two series both converge or both diverge.'),
  (3, 'ratio test', 'If lim |a_{n+1}/a_n| < 1, the series converges absolutely; if greater than 1, it diverges.'),
  (4, 'root test', 'If lim |a_n|^(1/n) < 1, the series converges absolutely.'),
  (5, 'alternating series test', 'An alternating series converges if term magnitudes decrease to 0.'),
  (6, 'alternating series remainder', 'The remainder is at most the magnitude of the first omitted term.'),
  (7, 'divergence test', 'Another name for the nth-term test for divergence.'),
  (8, 'direct comparison', 'Comparing term by term with a known series.'),
  (9, 'ratio test inconclusive', 'The case lim |a_{n+1}/a_n| = 1, which requires another test.'),
  (10, 'absolute vs conditional', 'Absolute convergence implies convergence; the converse is false.'),
  (11, 'rearrangement caution', 'Conditionally convergent series can change sum if rearranged.'),
  (12, 'integral test conditions', 'The function must be positive, continuous, and eventually decreasing.'),
  (13, 'p-series with ratio test', 'The ratio test is inconclusive for p-series, so another test is needed.'),
  (14, 'choosing a test', 'Matching series form to geometric, p-series, alternating, ratio, or comparison tests.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-calc-bc';

-- =====================================================================
-- 9. Taylor and Maclaurin Series
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'taylor'
CROSS JOIN (VALUES
  (0, 'power series', 'A series sum c_n (x - a)^n.'),
  (1, 'radius of convergence', 'The distance R such that the series converges for |x - a| < R.'),
  (2, 'interval of convergence', 'The set of x where a power series converges, including endpoint checks.'),
  (3, 'Taylor series', 'The series sum f^(n)(a)/n! (x - a)^n.'),
  (4, 'Maclaurin series', 'A Taylor series centered at 0.'),
  (5, 'Taylor polynomial', 'A partial sum of a Taylor series, used to approximate a function.'),
  (6, 'Lagrange error bound', 'The remainder after degree n is at most M |x-a|^(n+1) / (n+1)!, where M bounds |f^(n+1)|.'),
  (7, 'geometric series expansion', '1/(1-x) = sum x^n for |x| < 1.'),
  (8, 'series for e^x', 'sum x^n / n!.'),
  (9, 'series for sin x', 'sum (-1)^n x^(2n+1) / (2n+1)!.'),
  (10, 'series for cos x', 'sum (-1)^n x^(2n) / (2n)!.'),
  (11, 'term-by-term differentiation', 'A power series can be differentiated inside its radius of convergence.'),
  (12, 'term-by-term integration', 'A power series can be integrated inside its radius of convergence.'),
  (13, 'endpoint test', 'Checking convergence at x = a - R and x = a + R separately.'),
  (14, 'binomial series', 'The expansion of (1+x)^k for |x| < 1.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-calc-bc';

-- =====================================================================
-- 10. Differential Equations and BC Skills
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'de-bc'
CROSS JOIN (VALUES
  (0, 'Euler method step', 'y_{n+1} = y_n + h f(x_n, y_n).'),
  (1, 'logistic differential equation', 'dP/dt = k P (1 - P/L).'),
  (2, 'logistic solution', 'P(t) = L / (1 + A e^(-k t)).'),
  (3, 'carrying capacity', 'The limiting value L in a logistic model.'),
  (4, 'slope field matching', 'Choosing a differential equation that matches a given slope field.'),
  (5, 'separable solution with logs', 'Solving dy/dx = ky by separating and exponentiating.'),
  (6, 'restricted domain of a DE solution', 'A solution may be valid only on an interval containing the initial point.'),
  (7, 'verifying a series solution', 'Checking that a power series satisfies a differential equation.'),
  (8, 'units in BC applications', 'Tracking units when interpreting derivatives and integrals in context.'),
  (9, 'justifying convergence', 'Naming a test and checking its hypotheses.'),
  (10, 'Lagrange error in practice', 'Choosing M and n so the remainder is smaller than a required tolerance.'),
  (11, 'alternating error in practice', 'Using the next-term bound for an alternating Taylor remainder.'),
  (12, 'parametric distance', 'Integrating speed along a parametric path.'),
  (13, 'polar area setup', 'Choosing theta bounds from intersection points or graph features.'),
  (14, 'improper integral evaluation', 'Computing an improper integral as a limit of proper integrals.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-calc-bc';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'ap-calc-bc';
