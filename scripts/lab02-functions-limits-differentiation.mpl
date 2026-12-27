# ==============================================================================
# Lab 02: Functions, Plotting, Limits, Recursive Sequences & Differentiation
# Source: worksheets/lab02-functions-limits-differentiation.mw (Maple 15.1)
# Course: Maple Programming Lab — Dr. Amir Hashemi (IUT)
# ==============================================================================

restart;

# ------------------------------------------------------------------------------
# Exercise 1: Arrow functions and 2D plotting
# ------------------------------------------------------------------------------
# 1(a)
f := x -> 2*x - x/(3*x + 3);

# 1(b)
g := x -> x/sqrt(x^2 + 1);
plot({f(x), g(x)}, x = 0 .. 3);

# ------------------------------------------------------------------------------
# Exercise 2: Limits (finite, infinite, and one-sided)
# ------------------------------------------------------------------------------
restart;

limit((x^2 - 9)/(x^2 - 3*x), x = 3);
limit((cos(x) - 1)/(exp(x) - 1), x = 0);
limit(x*exp(-x^2), x = -infinity);
limit(tan(2*x)/sin(x), x = 0);
limit(x^(x^2), x = 0, right);
limit(x^(x^x), x = 0, right);

# ------------------------------------------------------------------------------
# Exercise 3: Recursive sequence via piecewise
# ------------------------------------------------------------------------------
restart;

a := n -> piecewise(n = 0, 1, n = 1, 5, n = 2, 3,
                    3*a(n - 1) - a(n - 2) + a(n - 3));
a(20);

# ------------------------------------------------------------------------------
# Exercise 4: First and higher-order differentiation
# ------------------------------------------------------------------------------
restart;

diff(log(cos(x)), x);
diff(log(sec(x) + tan(x)), x);
diff(exp(2*x), [x$101]);

# ------------------------------------------------------------------------------
# Exercise 5: Curve analysis with Student[Calculus1]
# ------------------------------------------------------------------------------
restart;

f := x -> exp(x*cos(x)) + x;

# 5(a): Interactive GUI tutor (uncomment inside Maple Standard Worksheet;
#       commented out here so headless CLI execution does not block on GUI)
# Student[Calculus1][CurveAnalysisTutor]();

# Headless verification command for curve analysis on a sample interval:
# Student[Calculus1][CriticalPoints](f(x), x = -5 .. 5, numeric);
