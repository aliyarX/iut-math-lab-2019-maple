# ==============================================================================
# Lab 11: 2D Graphics with plottools & plots — Concentric Circles & RGB Colors
# Source: worksheets/lab11-plots-concentric-circles-rgb.mw (Maple 17.0)
# Course: Maple Programming Lab — Dr. Amir Hashemi (IUT)
# ==============================================================================

restart;

# ------------------------------------------------------------------------------
# Exercise 1(a): Single blue unit circle
# ------------------------------------------------------------------------------
with(plottools):
with(plots):

c1 := circle([0, 0], 1, color = blue):
display(c1);

# ------------------------------------------------------------------------------
# Exercise 1(b): 30 concentric circles cycling through [blue, red, green]
# ------------------------------------------------------------------------------
L := NULL:
M := [blue, red, green]:
for i from 1 to 30 do
    c := circle([0, 0], i, color = M[(i mod 3) + 1], axes = none):
    L := L, c:
od:
display(L, axes = none);

# ------------------------------------------------------------------------------
# Exercise 1(c): 30 concentric circles with random RGB colors
# ------------------------------------------------------------------------------
L := NULL:
for i from 1 to 30 do
    c := circle([0, 0], i,
                color = COLOR(RGB, rand()/10^12, rand()/10^12, rand()/10^12),
                axes = none):
    L := L, c:
od:
display(L, axes = none);
