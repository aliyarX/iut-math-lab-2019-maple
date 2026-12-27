# ==============================================================================
# Lab 14: Linear Independence, Rank, Binary Conversion, Ackermann Function &
#         Number Theory
# Source: worksheets/lab14-linear-independence-binary-ackermann-number-theory.mw
#         (Maple 17.0)
# Course: Maple Programming Lab — Dr. Amir Hashemi (IUT)
# ==============================================================================

restart;

# ------------------------------------------------------------------------------
# Exercises 1 & 2: Linear independence predicate (f1) & span dimension (f2)
# ------------------------------------------------------------------------------
f1 := proc(L)
    local m, i, j, u, S;
    m := nops(L[1]):
    for i from 1 to m do
        u[i] := 0:
        for j from 1 to nops(L) do
            u[i] := u[i] + L[j][i] * a[j]:
        od;
    od;
    S := solve({seq(u[i] = 0, i = 1 .. m)}, {seq(a[i], i = 1 .. nops(L))}):
    if S = {seq(a[i] = 0, i = 1 .. nops(L))} then
        return(true)
    fi:
    return(false):
end:

f1([[1, 2], [3, 4]]);
f1([[1, 2], [2, 4]]);
f1([[1, 2, 3], [0, -1, 0]]);
f1([[7, 0, 0], [0, 4, 0], [11, 2, 0]]);
f1([[7, 0, 0], [0, 4, 0]]);

# Exercise 2: Greedy span dimension (depends on f1)
f2 := proc(L)
    local A, i:
    A := {L[1]}:
    for i from 2 to nops(L) do
        if f1([op(A union {L[i]})]) then
            A := A union {L[i]}:
        fi:
    od:
    A := [op(A)]:
    return(nops(A)):
end:

f2([[1, 2, 3], [2, 4, 6], [3, 6, 9]]);
f2([[1, 2, 3], [2, 4, 6], [0, -1, 6]]);

# ------------------------------------------------------------------------------
# Exercise 3: Matrix rank via ReducedRowEchelonForm & Transpose
# ------------------------------------------------------------------------------
restart;

with(LinearAlgebra):

f3 := proc(A)
    local rea, reaT, M, csd, i, j:
    rea := ReducedRowEchelonForm(A):
    reaT := Transpose(rea):
    M := NULL:
    csd := 0:
    for i from 1 to ColumnDimension(A) do
        for j from 1 to RowDimension(A) do
            if reaT[i][j] <> 0 then
                M := M, reaT[i][j]:
            fi:
        od:
        if nops([M]) = 1 and [M] = [1] then
            csd := csd + 1:
        fi:
        M := NULL:
    od:
    return(csd):
end:

A := <<1, 5, 9, 3, 7> | <2, 10, 18, 6, 14> | <3, 7, 1, 5, 9> | <4, 8, 2, 6, 0>>:
f3(A);
Rank(A);

A := <<1, 5, 9, 3, 7> | <2, 10, 17, 6, 14> | <3, 7, 1, 5, 9> | <4, 8, 2, 6, 0>>:
f3(A);
Rank(A);

A := <<0, 0> | <0, 0>>:
f3(A);
Rank(A);

# ------------------------------------------------------------------------------
# Exercise 4: Decimal to binary conversion (f4)
# ------------------------------------------------------------------------------
restart;

f4 := proc(n)
    local L, r, m, q;
    L := NULL;
    m := n;
    while m > 0 do
        r := irem(m, 2, 'q');
        L := L, r;
        m := q;
    od;
    L := [L];
    return([seq(L[i], i = nops(L) .. 1, -1)]);
end:

f4(12);

# ------------------------------------------------------------------------------
# Exercise 5: Binary to decimal conversion (f5)
# ------------------------------------------------------------------------------
restart;

f5 := proc(L)
    local a, i;
    a := 0;
    for i from 1 to nops(L) do
        if L[i] = 1 then
            # Note: Source worksheet has 2^(nops(L) - 1), yielding 16 for [1,1,0,0].
            # Corrected exponent is 2^(nops(L) - i), yielding 12 for [1,1,0,0].
            a := a + 2^(nops(L) - 1);
        fi;
    od;
    return(a);
end:

f5([1, 1, 0, 0]);

# ------------------------------------------------------------------------------
# Exercise 6: Recursive Ackermann function (f6)
# ------------------------------------------------------------------------------
restart;

f6 := proc(m, n)
    if m = 0 then
        return(n + 1);
    fi;
    if n = 0 and m > 0 then
        return(f6(m - 1, 1));
    fi;
    if n > 0 and m > 0 then
        return(f6(m - 1, f6(m, n - 1)));
    fi;
end:

f6(1, 2);

# ------------------------------------------------------------------------------
# Exercise 7: Integers in 1..100 expressible as i^3 + j^3 + k^3 (1 <= i,j,k <= 5)
# ------------------------------------------------------------------------------
restart;

n := 100:
L := NULL:
while n > 0 do
    for i from 1 to 5 do
        for j from 1 to 5 do
            for k from 1 to 5 do
                if i^3 + j^3 + k^3 = n then
                    L := L, n:
                fi:
            od:
        od:
    od:
    n := n - 1:
od:
{L};

# ------------------------------------------------------------------------------
# Exercises 8 & 9: Primality predicate (f8) & nearest prime(s) (f9)
# ------------------------------------------------------------------------------
restart;

f8 := proc(n)
    local i:
    if n = 2 then
        return(true):
    fi:
    for i from 2 to n - 1 do
        if irem(n, i) = 0 then
            return(false):
        fi:
    od:
    return(true):
end:

f8(11);
f8(10);

f9 := proc(n)
    local mr, ml, flag:
    if f8(n) then
        return([n]):
    else
        flag := true:
        mr := n:
        while flag do
            mr := mr + 1:
            if f8(mr) then
                flag := false:
            fi:
        od:

        flag := true:
        ml := n:
        while flag do
            ml := ml - 1:
            if f8(ml) then
                flag := false:
            fi:
        od:

        if abs(mr - n) > abs(ml - n) then
            return([ml]):
        fi:
        if abs(mr - n) < abs(ml - n) then
            return([mr]):
        fi:
        if abs(mr - n) = abs(ml - n) then
            return([ml, mr]):
        fi:
    fi:
end:

f9(7);
f9(8);
f9(9);
f9(10);

# ------------------------------------------------------------------------------
# Exercise 10: Perfect powers a^(b + 1) in 1..100 (1 <= a <= 10, 1 <= b <= 6)
# ------------------------------------------------------------------------------
restart;

n := 1:
A := NULL:
while n < 101 do
    for a from 1 to 10 do
        for b from 1 to 6 do
            if n = a^(b + 1) then
                A := A, n:
            fi:
        od:
    od:
    n := n + 1:
od:
A := {A}:
A;
