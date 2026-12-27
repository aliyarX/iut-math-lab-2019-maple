# ==============================================================================
# Lab 13: Numerical Integration (Riemann Sums, Midpoint & Trapezoidal Rules) &
#         Monte Carlo Estimation of Pi
# Source: worksheets/lab13-numerical-integration-monte-carlo-pi.mw (Maple 17.0)
# Course: Maple Programming Lab — Dr. Amir Hashemi (IUT)
# ==============================================================================

restart;

# ------------------------------------------------------------------------------
# Exercise 1(a): Uniform partition of [a, b] into n subintervals
# ------------------------------------------------------------------------------
partition := proc(a, b, n)
    return([seq(a + (i * (b - a)) / n, i = 0 .. n)]);
end:

partition(1, 10, 3);

# ------------------------------------------------------------------------------
# Exercise 1(b): Numerical integration methods on f(x) = 1 / (x + 1) over [0, 1]
# ------------------------------------------------------------------------------
int(1 / (x + 1), x = 0 .. 1, numeric);
f := x -> 1 / (x + 1):

# Left Riemann sum
method1 := proc(a, b, n, f)
    local L, deltax;
    L := NULL;
    L := partition(a, b, n);
    deltax := (b - a) / n;
    return(evalf(add(deltax * f(L[i]), i = 1 .. n)));
end:

method1(0, 1, 2, f);
method1(0, 1, 20, f);
method1(0, 1, 100, f);

# Right Riemann sum
method2 := proc(a, b, n, f)
    local L, deltax;
    L := NULL;
    L := partition(a, b, n);
    deltax := (b - a) / n;
    return(evalf(add(deltax * f(L[i]), i = 2 .. n + 1)));
end:

method2(0, 1, 2, f);
method2(0, 1, 20, f);
method2(0, 1, 100, f);

# Midpoint rule
method3 := proc(a, b, n, f)
    local L, deltax;
    L := NULL;
    L := partition(a, b, n);
    deltax := (b - a) / n;
    return(evalf(add(deltax * f((L[i + 1] + L[i]) / 2), i = 1 .. n)));
end:

method3(0, 1, 2, f);
method3(0, 1, 20, f);
method3(0, 1, 100, f);

# Trapezoidal rule
method4 := proc(a, b, n, f)
    local L, deltax;
    L := NULL;
    L := partition(a, b, n);
    deltax := (b - a) / n;
    return(evalf(add(deltax * ((f(L[i + 1]) + f(L[i])) / 2), i = 1 .. n)));
end:

method4(0, 1, 2, f);
method4(0, 1, 20, f);
method4(0, 1, 100, f);

# ------------------------------------------------------------------------------
# Exercise 2(a): Unit square and unit circle overlay
# ------------------------------------------------------------------------------
restart;

with(plottools):
with(plots):

p1 := plot([[0, 0], [0, 1], [1, 1], [1, 0]]):
c2 := circle([0, 0], 1):
display(p1, c2);

# ------------------------------------------------------------------------------
# Exercise 2(b): Uniform random points in [0, 1]^2 and scatter plot
# ------------------------------------------------------------------------------
with(stats);

randpoints := proc(n)
    local L, M, i;
    L := [stats[random, uniform](2 * n)];
    M := NULL;
    for i from 1 to n do
        M := M, [L[2 * i - 1], L[2 * i]];
    od;
    return([M]);
end:

randpoints(2);

rep := proc(n)
    local p1, c2, pr;
    p1 := plot([[0, 0], [0, 1], [1, 1], [1, 0]]):
    c2 := circle([0, 0], 1):
    pr := pointplot(randpoints(n)):
    return(display(p1, c2, pr));
end:

rep(1000);

# ------------------------------------------------------------------------------
# Exercise 2(d): Monte Carlo approximation of Pi
# ------------------------------------------------------------------------------
computipi := proc(n)
    local M, con, i;
    M := randpoints(n);
    con := 0;
    for i from 1 to n do
        if ((M[i][1])^2 + (M[i][2])^2) < 1 then
            con := con + 1;
        fi:
    od;
    return(evalf(4 * con / n));
end:

computipi(10000);
