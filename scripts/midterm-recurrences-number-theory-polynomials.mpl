# ==============================================================================
# Midterm Exam: Recurrences, Modular Arithmetic, Number Theory & Polynomials
# Source: worksheets/midterm-recurrences-number-theory-polynomials.mw (Maple 15.1)
# Course: Maple Programming Lab — Dr. Amir Hashemi (IUT)
# ==============================================================================

restart;

# ------------------------------------------------------------------------------
# Problem 1: 3rd-order recurrence (f1) and threshold index search (f2)
# ------------------------------------------------------------------------------
# 1(a)
f1 := proc(n)
    local a, b, c, s, i, zr;
    a := 1;
    b := 2;
    c := 3;
    s := 1, 2, 3;
    for i from 4 to n do
        zr := a;
        a := b;
        b := c;
        c := -b + 2*a + 3*zr;
        s := s, c;
    end do;
    return [s][n];
end proc:

f1(1); f1(2); f1(3); f1(4); f1(5);

# 1(b)
f2 := proc(b)
    local i;
    i := 1;
    while f1(i) < b do
        i := i + 1;
    end do;
    return i;
end proc:

f2(10000);

# ------------------------------------------------------------------------------
# Problem 2: Smallest positive integer n with 3|n, 5|(n+3), 11|(n+5)
# ------------------------------------------------------------------------------
restart;

n := 1:
flag := 1:
while flag = 1 do
    if irem(n, 3) = 0 and irem(n + 3, 5) = 0 and irem(n + 5, 11) = 0 then
        flag := -1;
    else
        n := n + 1;
    fi;
od:
n;

# ------------------------------------------------------------------------------
# Problem 3: Perfect cube check using iroot
# ------------------------------------------------------------------------------
restart;

f4 := proc(n)
    local cube, exact;
    cube := iroot(n, 3, 'exact');
    return exact;
end proc:

f4(3);
f4(7);
f4(8);
f4(27);

# ------------------------------------------------------------------------------
# Problem 4: Base-10 digits (f5), monotonic check (f6), and count over 1..9999
# ------------------------------------------------------------------------------
restart;

# 4(a)
f5 := proc(n)
    local L, m, r, M, i, q;
    L := NULL;
    m := n;
    while m <> 0 do
        r := irem(m, 10, 'q');
        L := L, r;
        m := q;
    end do;
    L := [L];
    M := NULL;
    for i from nops(L) by -1 to 1 do
        M := M, L[i];
    end do;
    return [M];
end proc:

f5(153);
f5(2046);

# 4(b)
f6 := proc(L)
    local i;
    for i from 1 to nops(L) - 1 do
        if L[i] > L[i + 1] then
            return false;
        end if;
    end do;
    return true;
end proc:

f6([1, 5, 3]);
f6([1, 3, 5]);
f6([4, 4, 4, 4]);

# 4(c)
L := NULL:
for i from 1 to 9999 do
    if f6(f5(i)) then
        L := L, i;
    fi;
od;
nops([L]);
[L];

# ------------------------------------------------------------------------------
# Problem 5: Univariate polynomial coefficients (f8) and [deg, coeff] pairs (f9)
# ------------------------------------------------------------------------------
restart;

# 5(a)
f8 := proc(seqs)
    local L, d, i, c;
    L := NULL;
    if nops(indets(seqs)) > 1 then
        ERROR("More Than One Variables Were Found");
    else
        d := degree(seqs, op(indets(seqs)));
        for i from d by -1 to 0 do
            c := coeff(seqs, op(indets(seqs)), i);
            L := L, c;
        end do;
    end if;
    return [L];
end proc:

f8(2*x^5 - x + 3);

# 5(b)
f9 := proc(seqs)
    local L, d, i;
    L := NULL;
    L := f8(seqs);
    d := degree(seqs, op(indets(seqs)));
    return [seq([d + 1 - i, L[i]], i = 1 .. d + 1)];
end proc:

f9(2*x^5 - x + 3);

# ------------------------------------------------------------------------------
# Problem 6: Element-wise addition of lists with right zero-padding (f10)
# ------------------------------------------------------------------------------
restart;

f10 := proc(L, M)
    local N, O, P, np, i;
    N := NULL;
    O := NULL;
    P := NULL;
    np := nops(L);
    if nops(L) <> nops(M) then
        if nops(L) > nops(M) then
            O := [op(M), 0$(nops(L) - nops(M))];
            np := nops(O);
            for i from 1 to np do
                N := N, O[i] + L[i];
            end do;
        else
            P := [op(L), 0$(nops(M) - nops(L))];
            np := nops(P);
            for i from 1 to np do
                N := N, M[i] + P[i];
            end do;
        end if;
    else
        for i from 1 to np do
            N := N, M[i] + L[i];
        end do;
    end if;
    return [N];
end proc:

f10([1, 2, 3], [4, 5, 6]);
f10([1, 2], [4, 5, 6]);
f10([1, 2, 3], [4, 5]);
f10([1, 2, 3, 1, 1, 1, 1, 1, 1, 1, 1], [4, 5, 6, 7, 8]);
