# ==============================================================================
# Lab 03: Equation Solving, Integer Linear Programming, Sequences & Recursion
# Source: worksheets/lab03-solve-optimization-sequences.mw (Maple 15.1)
# Course: Maple Programming Lab — Dr. Amir Hashemi (IUT)
# ==============================================================================

restart;

# ------------------------------------------------------------------------------
# Exercise 1: Reverse integer sequence (100 down to 1)
# ------------------------------------------------------------------------------
seq(101 - i, i = 1 .. 100);

# ------------------------------------------------------------------------------
# Exercise 2: solve vs. fsolve (real/complex roots, RootOf, and Digits)
# ------------------------------------------------------------------------------
restart;
Digits := 5;

# 2(a)
fsolve(x^2 + 4 = 0, complex);
solve(x^2 + 4 = 0);

# 2(b)
fsolve(x^2 - 4 = 0, complex);
solve(x^2 - 4 = 0);

# 2(c)
fsolve(x^5 - 3*x^2 + 42*x - 1 = 0);
fsolve(x^5 - 3*x^2 + 42*x - 1 = 0, complex);
solve(x^5 - 3*x^2 + 42*x - 1 = 0);

# 2(d)
fsolve(x^3 - 2*x^2 + 3*x - 4 = 0);
fsolve(x^3 - 2*x^2 + 3*x - 4 = 0, complex);
solve(x^3 - 2*x^2 + 3*x - 4 = 0);

# ------------------------------------------------------------------------------
# Exercise 3: Systems of linear equations
# ------------------------------------------------------------------------------
restart;
sys := {x + y + z = 3, 3*z + 2*y = 7, x + 2*y = 5};
solve(sys);

# 3(a)
restart;
sys := {5*x + 2*y - 4*z = -1, 3*x + y + z = 27/20, x - 2*y + z = -1/20};
solve(sys);

# 3(b)
restart;
sys := {8*x + y + z = 27, y + z = 7, 2*x - y + z = 6};
solve(sys);

# ------------------------------------------------------------------------------
# Exercise 4: Integer Linear Programming via Optimization[LPSolve]
# ------------------------------------------------------------------------------
restart;
with(Optimization);

LPSolve(x + y,
        {5*x + y - 2*z = 1, -3*x + 6*y + z = 2, x >= 0, y >= 0},
        assume = integer);
eval(-3*x + 6*y + z = 2, [x = 8, y = 1, z = 20]);

LPSolve(x + y,
        {5*x + y - 2*z = 1, -3*x + 6*y + z = 2, x <= 0, y >= 0},
        assume = integer);
eval(-3*x + 6*y + z = 2, [x = -5, y = 0, z = -13]);

# ------------------------------------------------------------------------------
# Exercise 5: Lists, sets, membership search, and sum vs. mul
# ------------------------------------------------------------------------------
restart;
Digits := 4;
s := seq(evalf(sin(i)), i = 1 .. 1000):
L := [s]:

# 5(a): Unique vs. total count
nops({s});
nops(L);

# 5(b): First occurrence of 0.9995
member(0.9995, L, 'w');
w;

# 5(c): Finding all remaining occurrences by slicing
M := L[78 .. -1]:
member(0.9995, M, 'w');
w;

M := M[202 .. -1]:
member(0.9995, M, 'w');
w;

M := M[510 .. -1]:
member(0.9995, M, 'w');
w;

M := M[202 .. -1]:
member(0.9995, M, 'w');

# 5(d): Minimum and maximum via sorted set
A := {s}:
A[1];
A[-1];

# 5(e): Symbolic sum vs. evaluated mul
m := sum(evalf(sin(k)), k = 0 .. 1000);
evalf(m);
m := mul(evalf(sin(k)), k = 0 .. 1000);

# ------------------------------------------------------------------------------
# Exercise 6: McCarthy 91 recursive function and point-list plot
# ------------------------------------------------------------------------------
restart;

f := n -> piecewise(n > 100, n - 10, f(f(n + 11)));
f(10);

# 6(b)
seq(f(i), i = 1 .. 100);
L := [seq([i, f(i)], i = 1 .. 200)];
plot(L);
