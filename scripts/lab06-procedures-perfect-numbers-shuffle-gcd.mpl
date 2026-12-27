# ==============================================================================
# Lab 06: Procedures (proc), Perfect Numbers, Riffle Shuffles & Recursive GCD
# Source: worksheets/lab06-procedures-perfect-numbers-shuffle-gcd.mw (Maple 17.0)
# Course: Maple Programming Lab — Dr. Amir Hashemi (IUT)
# ==============================================================================

restart;

# ------------------------------------------------------------------------------
# Exercise 1: Fibonacci function and threshold-index procedure
# ------------------------------------------------------------------------------
fibo := n -> piecewise(n = 0, 0, n = 1, 1, fibo(n - 1) + fibo(n - 2));
fibo(8);

fiboind := proc(b)
    local n;
    n := 1;
    while fibo(n) < b do
        n := 1 + n;
    od;
    return(n);
end:

fiboind(35);
fibo(9);
fibo(10);

# ------------------------------------------------------------------------------
# Exercise 2: Proper divisors and perfect numbers
# ------------------------------------------------------------------------------
restart;

# 2(a): Proper divisors procedure
divis := proc(n)
    local L, i;
    L := NULL;
    for i from 1 to n - 1 do
        if irem(n, i) = 0 then
            L := L, i;
        fi;
    od;
    return([L]);
end:

divis(12);
nops(divis(12));
s := add(divis(12)[i], i = 1 .. nops(divis(12)));

# 2(b): Perfect number predicate
perfect := proc(n)
    local s, i;
    s := add(divis(n)[i], i = 1 .. nops(divis(n)));
    if s = n then
        return(true);
    else
        return(false);
    fi;
end:

perfect(6);
perfect(28);
perfect(27);

# 2(c): List all perfect numbers up to n
perfectlist := proc(n)
    local L, i;
    L := NULL;
    for i from 1 to n do
        if perfect(i) then
            L := L, i;
        fi;
    od;
    return([L]);
end:

perfectlist(100);

# ------------------------------------------------------------------------------
# Exercise 3: Riffle-shuffle list interleaving and random iteration
# ------------------------------------------------------------------------------
restart;

# 3(a): Single interleave (in-shuffle)
combinee := proc(L)
    local nol, Lup, Ldown, Lnew, i;
    if type(nops(L), even) then
        nol := nops(L)/2;
        Lup := L[1 .. nol];
        Ldown := L[nol + 1 .. -1];
    else
        nol := (nops(L) + 1)/2;
        Lup := L[1 .. nol];
        Ldown := L[nol + 1 .. -1];
    fi;

    Lnew := NULL;
    if type(nops(L), even) then
        for i from 1 to nol do
            Lnew := Lnew, Ldown[i];
            Lnew := Lnew, Lup[i];
        od;
    else
        for i from 1 to nol - 1 do
            Lnew := Lnew, Ldown[i];
            Lnew := Lnew, Lup[i];
        od;
        Lnew := Lnew, Lup[nol];
    fi;
    return([Lnew]);
end:

combinee([1, 2, 3, 4, 5, 6, 7, 8, 9, 10]);
combinee([1, 2, 3, 4, 5, 6, 7, 8, 9]);

# 3(b): Repeated interleaving n times
combineen := proc(L, n)
    local M, m;
    M := L;
    m := n;
    while m > 0 do
        M := combinee(M);
        m := m - 1;
    od;
    return(M);
end:

combineen([1, 2, 3, 4, 5, 6, 7, 8, 9, 10], 3);

# Step-by-step verification of 3 shuffles
combinee([1, 2, 3, 4, 5, 6, 7, 8, 9, 10]);
combinee([6, 1, 7, 2, 8, 3, 9, 4, 10, 5]);
combinee([3, 6, 9, 1, 4, 7, 10, 2, 5, 8]);

# 3(c): Random number of shuffles (1 .. 20)
combineeR := proc(L)
    local M, roll;
    M := NULL;
    roll := RandomTools[Generate](integer(range = 1 .. 20));
    M := combineen(L, roll);
    return(M, roll);
end:

combineeR([1, 2, 3, 4, 5, 6, 7, 8, 9, 10]);

# ------------------------------------------------------------------------------
# Exercise 4: Typed recursive subtraction-based GCD
# ------------------------------------------------------------------------------
restart;

newgcd := proc(a::nonnegint, b::nonnegint)
    if b = 0 then
        a;
    elif a < b then
        newgcd(b, a);
    else
        newgcd(a - b, b);
    end if;
end proc:

newgcd(12, 6);
newgcd(10, 2);
