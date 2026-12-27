### `scripts/lab01-evaluation-unapply-apply.mpl`

```maple
# ==============================================================================
# Lab 01: Evaluation Levels, Data Types, Variable Swapping, Names & Functions
# Source: worksheets/lab01-evaluation-unapply-apply.mw (Maple 15.1)
# Course: Maple Programming Lab — Dr. Amir Hashemi (IUT)
# ==============================================================================

restart;

# ------------------------------------------------------------------------------
# Exercise 1: Evaluation levels, eval, and evaln
# ------------------------------------------------------------------------------
a := v;
b := a;
v := 5;
a; b; eval(b, 1); eval(b, 2);

v := b + 1;
a; b; eval(b, 1); eval(b, 2);

v := `b`;
a;

# 1(a): Final value of a is 6.

# 1(b): Evaluating a to successive levels
eval(a, 1); eval(a, 2); eval(a, 3);

# 1(c): Substitution with eval
p := x^2 + 3*x + 1;
eval(p, x = 2);

q := x*y + 3*z + 2;
eval(q, [x = 1, y = 2, z = 3]);

# 1(d): Evaluate to a name (assignable object)
i := 1;
evaln(i);

# ------------------------------------------------------------------------------
# Exercise 2: whattype, expand, and factor
# ------------------------------------------------------------------------------
restart;

p := (x - y + 1)^3;
whattype(p);

q := expand(p);
whattype(q);

r := factor(q);

# ------------------------------------------------------------------------------
# Exercise 3: Assignment vs. equation, case sensitivity, and string types
# ------------------------------------------------------------------------------
restart;

y := 3;
x = 1;          # Equation, NOT assignment
y := 3*x + 1;
y;
3*x + 1;

i^2 + 1;        # Lowercase i is an unassigned variable
I^2 + 1;        # Uppercase I is the imaginary unit sqrt(-1)

# Intentional error demo (uncomment to reproduce):
# "3" + 3;      # Error, invalid terms in sum: 3
"3";

sin(Pi);        # Evaluates to 0
sin(pi);        # Remains unevaluated (case-sensitive)

# ------------------------------------------------------------------------------
# Exercise 4: Compound symbolic expression
# ------------------------------------------------------------------------------
restart;

p := ((3*x + 1)/(x^2 - 1) - (exp(1))^(x^y)) / ((x^3 + 4)/(x^y + x*y) + 13*x*y)^(1/2);

# ------------------------------------------------------------------------------
# Exercise 5: Swapping two variables
# ------------------------------------------------------------------------------
restart;

# Naive attempt (fails: both become 511)
a := 42;
b := 511;
a := b;
b := a;

# 5(a): Swap using a temporary variable
a := 42;
b := 511;
t := a;
a := b;
b := t;

# 5(b): Swap using simultaneous (multiple) assignment
a := 42;
b := 511;
a, b := b, a;
a;
b;

# 5(c): In-place arithmetic swap (no temporary variable)
a := 42;
b := 511;
a := a + b;
b := a - b;
a := a - b;

# ------------------------------------------------------------------------------
# Exercise 6: Valid variable names (single quotes vs. backticks)
# ------------------------------------------------------------------------------
restart;

# Intentional error demos (uncomment to reproduce):
# 'toto' := 32;        # Error, illegal use of an object as a name
`toto` := 3.3;

# file name := 5;      # Error, illegal use of an object as a name
`file name` := 6;
`file name`;

# ------------------------------------------------------------------------------
# Exercise 7: unapply and apply
# ------------------------------------------------------------------------------
restart;

p := x^5 + 3*x^4 - 12;
f := unapply(p, x);
f(2);

q := x^2 + y^3 + 1;
g := unapply(q, x, y);
g(2, 3);

apply(sin, Pi);
apply(f, 2);
```
