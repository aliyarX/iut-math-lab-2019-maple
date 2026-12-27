# ==============================================================================
# Lab 12: Stirling Numbers, Bell Numbers, Set Partitions, Generating Functions
#         & Integer Partitions
# Source: worksheets/lab12-stirling-bell-set-and-integer-partitions.mw
#         (Maple 17.0)
# Course: Maple Programming Lab — Dr. Amir Hashemi (IUT)
# ==============================================================================

restart;

# ------------------------------------------------------------------------------
# Exercise 1(a): Stirling numbers of the second kind (stirnum) & Bell numbers
# ------------------------------------------------------------------------------
stirnum := proc(n, k)
    if n < 1 then
        return(0);
    elif n = 1 and k = 1 then
        return(1);
    elif n = 1 and k <> 1 then
        return(0);
    else
        return(stirnum(n - 1, k - 1) + k * stirnum(n - 1, k));
    fi;
end:

stirnum(4, 2);

bellnum := proc(n)
    return(add(stirnum(n, k), k = 1 .. n));
end:

bellnum(4);

# ------------------------------------------------------------------------------
# Exercise 1(b): Explicit set partitions (stirset) and Bell set (bellset)
# ------------------------------------------------------------------------------
stirset := proc(n, k)
    local A, B, C, E, U, i, j;
    if n < 1 then
        return({});
    elif n = 1 and k = 1 then
        return({{{n}}});
    elif n = 1 and k <> 1 then
        return({});
    else
        A := stirset(n - 1, k - 1);
        C := NULL:
        for i from 1 to nops(A) do
            C := C, A[i] union {{n}};
        od:

        B := stirset(n - 1, k):
        U := NULL;
        for i from 1 to nops(B) do
            for j from 1 to nops(B[i]) do
                E := (B[i] minus {B[i][j]}) union {B[i][j] union {n}}:
                U := U, E;
            od:
        od:

        return({U} union {C});
    fi;
end:

stirset(4, 2);
stirset(4, 4);
nops(stirset(4, 2));

bellset := proc(n)
    local U, i;
    U := {}:
    for i from 1 to n do
        U := U union stirset(n, i):
    od;
    return(U);
end:

bellset(3);
bellset(4);
nops(%);

# ------------------------------------------------------------------------------
# Exercise 1(c): Generating function for Stirling numbers of the second kind
#   f_k(x) := x^k / ((1 - x)*(1 - 2*x)*...*(1 - k*x))
#           = Sum_{n=k..infinity} stirnum(n, k) * x^n   (k >= 1)
#   For k = 4: x^4*S(4,4) + x^5*S(5,4) + x^6*S(6,4) + x^7*S(7,4) + ...
# ------------------------------------------------------------------------------
f := x^4 / expand((1 - x)*(1 - 2*x)*(1 - 3*x)*(1 - 4*x));
taylor(f, x = 0, 8);

# ------------------------------------------------------------------------------
# Exercise 2(a): Recursive integer-partition enumeration without combinat
# ------------------------------------------------------------------------------
restart;

sort([2, 1, 3]);

partition := proc(n)
    local nps, L, K, i, M, j, U;
    if n = 2 then
        return([[1, 1], [2]]);
    else
        nps := nops(partition(n - 1));
        L := partition(n - 1);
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

partition(4);
