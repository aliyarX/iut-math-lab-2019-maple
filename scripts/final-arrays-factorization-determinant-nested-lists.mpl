# ==============================================================================
# Final Exam: Array Bounds, Prime Factorization, Recursive Determinant, Matrix Row
#         Operations & Nested-List Aggregations
# Source: worksheets/lab15-arrays-factorization-determinant-nested-lists.mw
#         (Maple 17.0)
# Course: Maple Programming Lab — Dr. Amir Hashemi (IUT)
# ==============================================================================

restart;

# ------------------------------------------------------------------------------
# Exercise 1: Check whether two Arrays have identical index bounds (f1)
# ------------------------------------------------------------------------------
f1 := proc(A, B)
    local i, L, L1, L2, M, M1, M2:
    L := [op(2, A)]:
    L1 := NULL:
    L2 := NULL:
    for i from 1 to nops(L) do
        L1 := L1, op(1, L[i]):
        L2 := L2, op(2, L[i]):
    od:
    M := [op(2, B)]:
    M1 := NULL:
    M2 := NULL:
    for i from 1 to nops(L) do
        M1 := M1, op(1, M[i]):
        M2 := M2, op(2, M[i]):
    od:
    if evalb(L1 = M1) and evalb(L2 = M2) then
        return(true):
    else
        return(false):
    fi:
end:

A := Array(1 .. 2, 3 .. 5): B := Array(1 .. 2, 3 .. 5):
f1(A, B);

A := Array(1 .. 2, 4 .. 5): B := Array(1 .. 2, 3 .. 5):
f1(A, B);

A := Array(1 .. 2, 4 .. 5): B := Array(1 .. 2, 1 .. 5):
f1(A, B);

# ------------------------------------------------------------------------------
# Exercise 2: p-adic valuation (f2), prime divisors (f3) & factorization (f4)
# ------------------------------------------------------------------------------
restart;

# Part (a): Highest power m of p dividing n
f2 := proc(n, p)
    local answer, m:
    answer := 0:
    m := 1:
    while n >= p^m do
        if irem(n, p^m) = 0 then
            answer := m:
        fi:
        m := m + 1:
    od:
    return(answer):
end:

f2(8, 2);
f2(8, 3);

# Part (b): Distinct prime divisors of n
f3 := proc(n)
    local L, i:
    L := NULL:
    for i from 2 to n do
        if isprime(i) then
            if irem(n, i) = 0 then
                L := L, i:
            fi:
        fi:
    od:
    return([L]):
end:

f3(12);

# Part (c): Prime factorization as [prime, exponent] pairs
f4 := proc(n)
    local L, M, i, S:
    L := NULL:
    M := f3(n):
    for i from 1 to nops(M) do
        L := L, f2(n, M[i]):
    od:
    L := [L]:
    S := NULL:
    for i from 1 to nops(M) do
        S := S, [M[i], L[i]]:
    od:
    return([S]):
end:

f4(12);

# ------------------------------------------------------------------------------
# Exercise 3: Minor submatrix (f5) & recursive cofactor determinant (f6)
# ------------------------------------------------------------------------------
restart;

with(LinearAlgebra):

# Part (a): Delete row i and column j using SubMatrix
f5 := proc(M, i, j)
    local m, n, B1, B2, new:
    m, n := op(1, M):
    B1 := [seq(b, b = 1 .. m)]:
    B1 := subsop(i = NULL, B1):
    B2 := [seq(b, b = 1 .. n)]:
    B2 := subsop(j = NULL, B2):
    new := SubMatrix(M, B1, B2):
    return(new):
end:

M := Matrix(3, 3, [[1, 2, 3], [4, 5, 6], [7, 8, 9]]);
f5(M, 2, 2);

M := Matrix(2, 2, [[1, 2], [4, 5]]);
A := f5(M, 2, 2);
A[1, 1];

# Part (b): Recursive determinant via cofactor expansion along row 1
f6 := proc(M)
    local m, n, s, i, new:
    m, n := op(1, M):
    if m <> n then
        error("invalid"):
    fi:
    if n = 1 then
        return(M[1, 1]):
    else
        s := 0:
        for i from 1 to n do
            new := f5(M, 1, i):
            s := s + M[1][i] * f6(new) * (-1)^(i + 1):
        od:
        return(s):
    fi:
end:

f6(Matrix(3, 3, [[1, 2, 3], [9, 5, 6], [111, 8, 9]]));
Determinant(Matrix(3, 3, [[1, 2, 3], [9, 5, 6], [111, 8, 9]]));

# ------------------------------------------------------------------------------
# Exercise 4: Row m <- Row m + a * Row 1, then swap Row 1 <-> Row m (f7)
# ------------------------------------------------------------------------------
f7 := proc(M, a)
    local m, n, new, i, c:
    m, n := op(1, M):
    new := copy(M):
    for i from 1 to n do
        new[m, i] := new[m, i] + a * new[1, i]:
    od:
    for i from 1 to n do
        c := new[m, i]:
        new[m, i] := new[1, i]:
        new[1, i] := c:
    od:
    return(new):
end:

M := Matrix(3, 3, [[1, 2, 3], [4, 5, 6], [7, 8, 9]]);
f7(M, 2);

# ------------------------------------------------------------------------------
# Exercise 5: Row-wise maximum (f8) & average with Digits := 4 (f9)
# ------------------------------------------------------------------------------
restart;

# Part (a): Maximum of each sublist
f8 := proc(L)
    local M, i:
    M := NULL:
    for i from 1 to nops(L) do
        M := M, max(L[i]):
    od:
    return([M]):
end:

f8([[12, 16, 13], [17, 14, 15, 10], [12, 15, 18]]);

# Part (b): Arithmetic mean of each sublist rounded to 4 significant digits
f9 := proc(L)
    local M, i, s, j:
    Digits := 4:
    M := NULL:
    for i from 1 to nops(L) do
        s := 0:
        for j from 1 to nops(L[i]) do
            s := s + L[i][j]:
        od:
        M := M, evalf(s / nops(L[i]));
    od:
    return([M]):
end:

A := [[12, 16, 13], [17, 14, 15, 10], [12, 15, 18]]:
f9(A);

# ------------------------------------------------------------------------------
# Exercise 6: Recursive integer-partition enumeration (f10)
# Note: The source worksheet called `partition(n - 1)` from an earlier session;
#       updated to `f10(n - 1)` here so this script runs standalone after restart.
# ------------------------------------------------------------------------------
restart;

f10 := proc(n)
    local nps, L, K, i, M, j, U;
    if n = 2 then
        return([[1, 1], [2]]);
    else
        nps := nops(f10(n - 1));
        L := f10(n - 1);
        K := L;
        for i from 1 to nps do
            L[i] := sort([op(L[i]), 1]);
        od:
        M := NULL;
        for i from 1 to nps do
            for j from 1 to nops(K[i]) do
                U := K[i];
                U[j] := U[j] + 1;
                M := M, sort(U);
            od;
        od:
        L := op({op(L)});
        M := op({M});
        return([op({L, M})]);
    fi;
end:

f10(4);
