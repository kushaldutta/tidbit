-- Migration 109: AP Calculus AB full deck. Limits, derivatives, integrals, and differential equations.
-- Catalog class id hs-ap:ap_calc_ab:ap26, slug ap-calc-ab.
-- Cards are term / definition. Fronts and backs stand alone as flashcards.

INSERT INTO public.classes (id, school_id, code, title, term, subject)
VALUES (
  'hs-ap:ap_calc_ab:ap26',
  'high-school-ap',
  'AP Calc AB',
  'AP Calculus AB',
  'ap26',
  'Mathematics'
)
ON CONFLICT (id) DO UPDATE SET
  code    = EXCLUDED.code,
  title   = EXCLUDED.title,
  subject = EXCLUDED.subject;

INSERT INTO public.groups (class_id)
SELECT 'hs-ap:ap_calc_ab:ap26'
WHERE NOT EXISTS (
  SELECT 1 FROM public.groups g WHERE g.class_id = 'hs-ap:ap_calc_ab:ap26' AND g.parent_group_id IS NULL
);

INSERT INTO public.decks (owner_id, slug, title, description, class_id, source, is_public, cover_emoji, card_count)
VALUES (
  NULL,
  'ap-calc-ab',
  'AP Calculus AB',
  'Limits, derivatives, integrals, and the Fundamental Theorem of Calculus',
  'hs-ap:ap_calc_ab:ap26',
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
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'ap-calc-ab');

DELETE FROM public.tidbits
WHERE category_id = 'ap-calc-ab';

DELETE FROM public.cards
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-calc-ab');

DELETE FROM public.deck_sections
WHERE deck_id = (SELECT id FROM public.decks WHERE slug = 'ap-calc-ab');

INSERT INTO public.deck_sections (deck_id, slug, title, description, position, kind)
SELECT d.id, v.slug, v.title, v.description, v.pos, 'topic'
FROM   public.decks d
CROSS JOIN (VALUES
  ('limits', 'Limits and Continuity', 'Limit laws, one-sided limits, and continuity', 0),
  ('deriv-def', 'Definition and Basic Rules', 'Derivative as a limit, power rule, and basic derivatives', 1),
  ('deriv-rules', 'Chain Rule and Implicit Differentiation', 'Composite functions, inverse functions, and related rates setup', 2),
  ('deriv-app', 'Applications of Derivatives', 'Extrema, concavity, optimization, and motion', 3),
  ('integrals', 'Integrals and Antiderivatives', 'Riemann sums, definite integrals, and antiderivative rules', 4),
  ('ftc', 'Fundamental Theorem and Substitution', 'FTC, accumulation functions, and u-substitution', 5),
  ('apps-int', 'Applications of Integration', 'Area, volume, and accumulation in context', 6),
  ('de', 'Differential Equations', 'Slope fields, separable equations, and exponential models', 7),
  ('exp-log', 'Exponential, Log, and Inverse Trig', 'Growth models, log properties, and inverse trig calculus', 8),
  ('review-ab', 'AB Exam Skills', 'Calculator and no-calculator reasoning used on the AB exam', 9)
) AS v(slug, title, description, pos)
WHERE d.slug = 'ap-calc-ab'
ON CONFLICT (deck_id, slug) DO UPDATE SET
  title = EXCLUDED.title, description = EXCLUDED.description, position = EXCLUDED.position;

-- =====================================================================
-- 1. Limits and Continuity
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'limits'
CROSS JOIN (VALUES
  (0, 'limit', 'The value a function approaches as the input approaches a given number.'),
  (1, 'one-sided limit', 'A limit taken only from the left or only from the right.'),
  (2, 'limit laws', 'Rules that let sums, products, and quotients of limits be computed from individual limits.'),
  (3, 'squeeze theorem', 'If g(x) <= f(x) <= h(x) and g and h share a limit L, then f also approaches L.'),
  (4, 'infinite limit', 'A limit in which function values grow without bound.'),
  (5, 'limit at infinity', 'The value a function approaches as x goes to positive or negative infinity.'),
  (6, 'horizontal asymptote', 'A horizontal line that a graph approaches as x goes to infinity.'),
  (7, 'vertical asymptote', 'A vertical line x = a where a function grows without bound as x approaches a.'),
  (8, 'continuity', 'A function is continuous at a if the limit equals the function value there.'),
  (9, 'removable discontinuity', 'A hole in a graph that can be fixed by redefining one point.'),
  (10, 'jump discontinuity', 'A break where left and right limits exist but are unequal.'),
  (11, 'Intermediate Value Theorem', 'A continuous function on [a, b] hits every value between f(a) and f(b).'),
  (12, 'indeterminate form', 'An expression such as 0/0 whose limit is not determined by substitution alone.'),
  (13, 'rationalizing a limit', 'An algebra technique that removes a 0/0 form in a radical expression.'),
  (14, 'limit definition of continuity', 'lim x->a f(x) = f(a).')
) AS c(pos, front, back)
WHERE d.slug = 'ap-calc-ab';

-- =====================================================================
-- 2. Definition and Basic Rules
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'deriv-def'
CROSS JOIN (VALUES
  (0, 'derivative', 'The instantaneous rate of change of a function, or the slope of the tangent line.'),
  (1, 'difference quotient', '[f(x+h) - f(x)] / h, whose limit as h approaches 0 is the derivative.'),
  (2, 'differentiability', 'Existence of the derivative; differentiability implies continuity.'),
  (3, 'power rule', 'The derivative of x^n is n x^(n-1).'),
  (4, 'constant rule', 'The derivative of a constant is 0.'),
  (5, 'constant multiple rule', 'The derivative of c f(x) is c f''(x).'),
  (6, 'sum rule', 'The derivative of a sum is the sum of the derivatives.'),
  (7, 'product rule', 'The derivative of f g is f'' g + f g''.'),
  (8, 'quotient rule', 'The derivative of f/g is (f'' g - f g'') / g squared.'),
  (9, 'derivative of sine', 'The derivative of sin x is cos x.'),
  (10, 'derivative of cosine', 'The derivative of cos x is -sin x.'),
  (11, 'derivative of e^x', 'The derivative of e^x is e^x.'),
  (12, 'derivative of ln x', 'The derivative of ln x is 1/x.'),
  (13, 'higher-order derivative', 'A derivative of a derivative, such as the second derivative.'),
  (14, 'tangent line', 'The line through a point with slope equal to the derivative at that point.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-calc-ab';

-- =====================================================================
-- 3. Chain Rule and Implicit Differentiation
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'deriv-rules'
CROSS JOIN (VALUES
  (0, 'chain rule', 'The derivative of f(g(x)) is f''(g(x)) g''(x).'),
  (1, 'implicit differentiation', 'Differentiating an equation in x and y without solving for y first.'),
  (2, 'derivative of inverse', 'If g is the inverse of f, then g''(x) = 1 / f''(g(x)).'),
  (3, 'derivative of arcsin', 'The derivative of arcsin x is 1 / sqrt(1 - x squared).'),
  (4, 'derivative of arctan', 'The derivative of arctan x is 1 / (1 + x squared).'),
  (5, 'logarithmic differentiation', 'Taking ln of both sides before differentiating, useful for variable exponents.'),
  (6, 'derivative of a^x', 'The derivative of a^x is a^x ln a.'),
  (7, 'derivative of log_a x', 'The derivative of log base a of x is 1 / (x ln a).'),
  (8, 'related rates', 'A problem that uses the chain rule to connect rates of change of related quantities.'),
  (9, 'linearization', 'The tangent-line approximation L(x) = f(a) + f''(a)(x - a).'),
  (10, 'differential', 'dy = f''(x) dx, used to estimate small changes.'),
  (11, 'Newton method', 'An iterative root finder that uses tangent lines: x_{n+1} = x_n - f(x_n)/f''(x_n).'),
  (12, 'implicit curve', 'A curve defined by an equation F(x, y) = 0 rather than y = f(x).'),
  (13, 'derivative of tan x', 'The derivative of tan x is sec squared x.'),
  (14, 'derivative of sec x', 'The derivative of sec x is sec x tan x.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-calc-ab';

-- =====================================================================
-- 4. Applications of Derivatives
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'deriv-app'
CROSS JOIN (VALUES
  (0, 'critical point', 'A point where f'' is zero or undefined.'),
  (1, 'Extreme Value Theorem', 'A continuous function on a closed interval attains absolute max and min values.'),
  (2, 'Fermat theorem', 'If f has a local extremum at c and f''(c) exists, then f''(c) = 0.'),
  (3, 'first derivative test', 'A sign change of f'' from positive to negative indicates a local maximum.'),
  (4, 'second derivative test', 'If f''(c) = 0 and f''''(c) > 0, then c is a local minimum.'),
  (5, 'concavity', 'The direction a graph bends, determined by the sign of the second derivative.'),
  (6, 'inflection point', 'A point where concavity changes.'),
  (7, 'Mean Value Theorem', 'If f is continuous on [a, b] and differentiable on (a, b), some c has f''(c) equal to the average rate of change.'),
  (8, 'Rolle theorem', 'If f(a) = f(b), some c in (a, b) has f''(c) = 0.'),
  (9, 'optimization', 'Finding a maximum or minimum of a quantity under given constraints.'),
  (10, 'particle motion', 'Using derivatives of position to find velocity and acceleration.'),
  (11, 'speed', 'The absolute value of velocity.'),
  (12, 'increasing function', 'A function with f'' > 0 on an interval.'),
  (13, 'absolute extremum', 'The highest or lowest value of a function on a given domain.'),
  (14, 'L''Hopital rule', 'For 0/0 or inf/inf forms, the limit of f/g equals the limit of f''/g'' when that limit exists.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-calc-ab';

-- =====================================================================
-- 5. Integrals and Antiderivatives
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'integrals'
CROSS JOIN (VALUES
  (0, 'antiderivative', 'A function F whose derivative is f.'),
  (1, 'indefinite integral', 'The family of all antiderivatives of a function, written with + C.'),
  (2, 'definite integral', 'The signed area under a curve from a to b, defined as a limit of Riemann sums.'),
  (3, 'Riemann sum', 'A sum of rectangle areas that approximates a definite integral.'),
  (4, 'left Riemann sum', 'A Riemann sum that uses the left endpoint of each subinterval.'),
  (5, 'right Riemann sum', 'A Riemann sum that uses the right endpoint of each subinterval.'),
  (6, 'midpoint rule', 'A Riemann sum that uses the midpoint of each subinterval.'),
  (7, 'trapezoidal rule', 'An approximation that uses trapezoids instead of rectangles.'),
  (8, 'partition', 'A division of an interval into subintervals.'),
  (9, 'net signed area', 'Area above the x-axis minus area below the x-axis.'),
  (10, 'integral of x^n', 'The antiderivative of x^n is x^(n+1)/(n+1) + C for n not equal to -1.'),
  (11, 'integral of 1/x', 'The antiderivative of 1/x is ln|x| + C.'),
  (12, 'integral of e^x', 'The antiderivative of e^x is e^x + C.'),
  (13, 'properties of definite integrals', 'Rules such as reversing limits changing sign and splitting intervals.'),
  (14, 'average value of a function', '1/(b-a) times the integral of f from a to b.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-calc-ab';

-- =====================================================================
-- 6. Fundamental Theorem and Substitution
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'ftc'
CROSS JOIN (VALUES
  (0, 'Fundamental Theorem of Calculus', 'Differentiation and integration are inverse processes; the definite integral equals F(b) - F(a).'),
  (1, 'FTC part 1', 'If F(x) is the integral of f from a to x, then F''(x) = f(x).'),
  (2, 'FTC part 2', 'The integral of f from a to b equals F(b) - F(a) for an antiderivative F.'),
  (3, 'accumulation function', 'A function defined as an integral from a constant to a variable upper limit.'),
  (4, 'u-substitution', 'A reverse chain rule that rewrites an integral in terms of u = g(x).'),
  (5, 'changing limits with substitution', 'When using u-substitution on a definite integral, convert the bounds to u-values.'),
  (6, 'integral of cos x', 'The antiderivative of cos x is sin x + C.'),
  (7, 'integral of sin x', 'The antiderivative of sin x is -cos x + C.'),
  (8, 'integral of sec squared x', 'The antiderivative of sec squared x is tan x + C.'),
  (9, 'integral of 1/(1+x squared)', 'The antiderivative of 1/(1+x squared) is arctan x + C.'),
  (10, 'integral of 1/sqrt(1-x squared)', 'The antiderivative of 1/sqrt(1-x squared) is arcsin x + C.'),
  (11, 'net change theorem', 'The integral of a rate of change equals the net change of the quantity.'),
  (12, 'displacement from velocity', 'The integral of velocity is displacement.'),
  (13, 'total distance', 'The integral of speed, or the integral of the absolute value of velocity.'),
  (14, 'chain rule with FTC', 'The derivative of the integral from a to g(x) of f is f(g(x)) g''(x).')
) AS c(pos, front, back)
WHERE d.slug = 'ap-calc-ab';

-- =====================================================================
-- 7. Applications of Integration
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'apps-int'
CROSS JOIN (VALUES
  (0, 'area between curves', 'The integral of upper function minus lower function.'),
  (1, 'disk method', 'A volume method that integrates pi [R(x)] squared.'),
  (2, 'washer method', 'A volume method that integrates pi (R_outer squared - R_inner squared).'),
  (3, 'cross-sectional volume', 'Volume found by integrating the area of known cross sections.'),
  (4, 'volume by known cross sections', 'Integral of A(x) dx when slices perpendicular to an axis have area A(x).'),
  (5, 'average value application', 'Using the average-value integral to find a mean quantity over an interval.'),
  (6, 'position from velocity', 'x(t) = x(t0) + integral of v from t0 to t.'),
  (7, 'accumulation of a rate', 'Integrating a rate function to find total change.'),
  (8, 'area as accumulation', 'Interpreting a definite integral as accumulated area.'),
  (9, 'units in applied integrals', 'The integral of a rate times time, or similar products, carries the units of the accumulated quantity.'),
  (10, 'intersection points', 'Points where two curves meet, used as bounds for area between curves.'),
  (11, 'solid of revolution', 'A solid formed by rotating a region about an axis.'),
  (12, 'radius in disk method', 'The distance from the axis of rotation to the curve being rotated.'),
  (13, 'washer inner radius', 'The distance from the axis of rotation to the nearer curve.'),
  (14, 'slicing axis', 'The axis perpendicular to the cross sections used in a volume integral.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-calc-ab';

-- =====================================================================
-- 8. Differential Equations
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'de'
CROSS JOIN (VALUES
  (0, 'differential equation', 'An equation that involves a derivative of an unknown function.'),
  (1, 'slope field', 'A picture of short tangent segments showing the slope given by dy/dx at sample points.'),
  (2, 'separable equation', 'A differential equation that can be written as g(y) dy = f(x) dx.'),
  (3, 'separation of variables', 'The method of isolating y terms on one side and x terms on the other, then integrating.'),
  (4, 'initial condition', 'A given value of the solution at a specified input, used to find C.'),
  (5, 'particular solution', 'A solution of a differential equation that satisfies an initial condition.'),
  (6, 'general solution', 'The family of all solutions, usually including an arbitrary constant.'),
  (7, 'exponential growth', 'A model dy/dt = k y with k > 0, solved by y = y0 e^(k t).'),
  (8, 'exponential decay', 'A model dy/dt = k y with k < 0.'),
  (9, 'logistic growth', 'A model dy/dt = k y (1 - y/L) with carrying capacity L.'),
  (10, 'carrying capacity', 'The limiting population in a logistic model.'),
  (11, 'Euler method', 'A numerical method that steps along tangent lines to approximate a solution curve.'),
  (12, 'equilibrium solution', 'A constant solution of a differential equation.'),
  (13, 'verifying a solution', 'Substituting a proposed function into a differential equation to check it works.'),
  (14, 'half-life model', 'An exponential decay model in which a quantity halves in a fixed time.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-calc-ab';

-- =====================================================================
-- 9. Exponential, Log, and Inverse Trig
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'exp-log'
CROSS JOIN (VALUES
  (0, 'natural exponential', 'The function e^x, whose derivative is itself.'),
  (1, 'natural logarithm', 'The inverse of e^x, written ln x.'),
  (2, 'change of base', 'log_a x = ln x / ln a.'),
  (3, 'log properties', 'Rules such as ln(xy) = ln x + ln y and ln(x^r) = r ln x.'),
  (4, 'exponential growth rate', 'The constant k in y = y0 e^(k t).'),
  (5, 'doubling time', 'The time for an exponentially growing quantity to double, ln 2 / k.'),
  (6, 'inverse sine', 'The inverse of sine restricted to [-pi/2, pi/2].'),
  (7, 'inverse cosine', 'The inverse of cosine restricted to [0, pi].'),
  (8, 'inverse tangent', 'The inverse of tangent restricted to (-pi/2, pi/2).'),
  (9, 'domain of ln x', 'x > 0.'),
  (10, 'range of e^x', 'y > 0.'),
  (11, 'continuous compounding', 'A = P e^(r t).'),
  (12, 'derivative of inverse trig', 'Standard formulas such as d/dx arctan x = 1/(1+x squared).'),
  (13, 'solving exponential equations', 'Taking logarithms to isolate a variable in an exponent.'),
  (14, 'logarithmic differentiation use', 'A technique for differentiating products, quotients, and variable powers.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-calc-ab';

-- =====================================================================
-- 10. AB Exam Skills
-- =====================================================================
INSERT INTO public.cards (deck_id, section_id, front, back, card_type, position)
SELECT d.id, s.id, c.front, c.back, 'basic', c.pos
FROM   public.decks d
JOIN   public.deck_sections s ON s.deck_id = d.id AND s.slug = 'review-ab'
CROSS JOIN (VALUES
  (0, 'justifying a limit', 'Using algebra, graphs, or theorems rather than a calculator table alone.'),
  (1, 'interpreting a derivative', 'Reading f'' as a rate of change with units in context.'),
  (2, 'interpreting an integral', 'Reading a definite integral as accumulated change with units in context.'),
  (3, 'table of values', 'Estimating derivatives or integrals from discrete data.'),
  (4, 'graph of f''', 'Using the graph of the derivative to infer increase, decrease, and extrema of f.'),
  (5, 'graph of f''''', 'Using the second-derivative graph to infer concavity of f.'),
  (6, 'particle on a line', 'Analyzing position, velocity, and acceleration from formulas or graphs.'),
  (7, 'units of a derivative', 'Output units divided by input units.'),
  (8, 'units of an integral', 'The product of the integrand units and the differential units.'),
  (9, 'overestimate vs underestimate', 'Comparing a Riemann sum or tangent-line approximation with the true value using concavity or monotonicity.'),
  (10, 'calculator integral', 'Evaluating a definite integral numerically when an antiderivative is hard to find.'),
  (11, 'calculator intersection', 'Finding bounds for area between curves by solving f(x) = g(x) numerically.'),
  (12, 'justifying an extremum', 'Using a sign chart of f'' or the Extreme Value Theorem.'),
  (13, 'related rates setup', 'Drawing a diagram, writing a relation, differentiating, then substituting known values.'),
  (14, 'differential equation solution check', 'Confirming a proposed solution by differentiation and an initial condition.')
) AS c(pos, front, back)
WHERE d.slug = 'ap-calc-ab';

UPDATE public.decks
SET card_count = (SELECT COUNT(*) FROM public.cards WHERE deck_id = decks.id)
WHERE slug = 'ap-calc-ab';
