# ==============================================================================
# Lab 07: Modular Procedures — List Reversal, Statistics, Recurrences,
#         Taylor Series & Primality
# Source: worksheets/lab07-procedures-statistics-taylor-primality.mw (Maple 17.0)
# Course: Maple Programming Lab — Dr. Amir Hashemi (IUT)
# ==============================================================================

restart;

# ------------------------------------------------------------------------------
# Exercise 1: Reverse a list using negative-step seq
# ------------------------------------------------------------------------------
f1 := proc(L)
    local M;
    M := [seq(L[i], i = nops(L) .. 1, -1)];
    return(M);
end:

f1([1, 2, 3, 4]);
f1([1, 7, 8, 10]);

# ------------------------------------------------------------------------------
# Exercise 2: Arithmetic mean (f2) and population standard deviation (f3)
# ------------------------------------------------------------------------------
restart;

# 2(a): Arithmetic mean
f2 := proc(L)
    local M, sums, i;
    Digits := 3;
    M := L:
    sums := 0:
    for i from 1 to nops(L) do
        sums := sums + M[i];
    od:
    return(evalf(sums / nops(L)));
end:

f2([1, 2, 3, 4]);

# 2(b): Population standard deviation (depends on f2)
f3 := proc(L)
    local M, sumtwo, i;
    Digits := 3;
    M := L:
    sumtwo := 0:
    for i from 1 to nops(L) do
        sumtwo := sumtwo + (M[i])^2;
    od:
    return(evalf(sqrt((1/nops(L)) * (sumtwo) - (f2(L))^2)));
end:

f3([1, 1, 1, 1]);
f3([1, 2, 3, 4]);

# ------------------------------------------------------------------------------
# Exercise 3: Third-order recurrence x[i] = x[i-1] + 2*x[i-2] + 3*x[i-3]
# ------------------------------------------------------------------------------
restart;

f4 := proc(n)
    local a, b, c, s, i, zr;
    a := 1;
    b := 1;
    c := 1;
    s := 1, 1, 1;
    for i from 3 to n do
        zr := a;
        a := b;
        b := c;
        c := b + 2*a + 3*zr;
        s := s, c;
    od;
    return([s][-1]);
end:

f4(5);

# ------------------------------------------------------------------------------
# Exercise 4: Higher-order derivative at 0 (f5) & Maclaurin polynomial (f6)
# ------------------------------------------------------------------------------
restart;

# 4(a): k-th derivative of f evaluated at 0
f5 := proc(f, k)
    return(D[1$k](f)(0));
end:

f := x -> log(x + 1);
f5(f, 1);
f5(f, 2);

# 4(b): Degree-n Maclaurin polynomial of f (depends on f5)
f6 := proc(f, n)
    local k, sums;
    sums := 0;
    for k from 0 to n do
        sums := sums + (f5(f, k) / (k!)) * x^k;
    od;
    return(sums);
end:

f := x -> log(x + 1);
f6(f, 3);

# (4(c) is empty in the source worksheet)

# ------------------------------------------------------------------------------
# Exercises 5 & 6: Proper divisors (f8), perfect numbers (f9, f10),
#                  and primality testing with ERROR handling (f11)
# ------------------------------------------------------------------------------
restart;

# 5(a): Proper divisors
f8 := proc(n)
    local L, i;
    L := NULL;
    for i from 1 to n - 1 do
        if irem(n, i) = 0 then
            L := L, i;
        fi;
    od;
    return([L]);
end:

f8(12);
f8(6);
f8(23);

# 5(b): Perfect number predicate (depends on f8)
f9 := proc(n)
    local s;
    s := add(f8(n)[i], i = 1 .. nops(f8(n)));
    if s = n then
        return(true);
    else
        return(false);
    fi;
end:

f9(6);
f9(12);

# 5(c): List all perfect numbers up to n (depends on f9)
f10 := proc(n)
    local L, i;
    L := NULL;
    for i from 1 to n do
        if f9(i) then
            L := L, i;
        fi;
    od;
    return([L]);
end:

f10(1000);

# 6(a): Primality test with input validation (depends on f8)
f11 := proc(n)
    if n <= 0 then
        ERROR("wrong number");
    fi;
    if nops(f8(n)) = 1 then
        return(true);
    else
        return(false);
    fi;
end:

f11(23);
f11(25);

# Intentional error demos (uncomment to reproduce):
# f11(-5);    # Error, (in f11) wrong number
# f11(0);     # Error, (in f11) wrong number

# (6(b) is empty in the source worksheet)
