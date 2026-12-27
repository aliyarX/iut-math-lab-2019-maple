# ==============================================================================
# Lab 05: while Loops, Legendre Polynomials, Armstrong Numbers & Partitions
# Source: worksheets/lab05-while-loops-legendre-partitions.mw (Maple 17.0)
# Course: Maple Programming Lab — Dr. Amir Hashemi (IUT)
# ==============================================================================

restart;

# ------------------------------------------------------------------------------
# Exercise 1: First n where sum((1/2)^k, k = 0 .. n) > 1.9
# ------------------------------------------------------------------------------
n := 1:
while evalf(sum((1/2)^k, k = 0 .. n)) <= 1.9 do
    n := 1 + n;
od:
n;

# ------------------------------------------------------------------------------
# Exercise 2: Factorial remainder threshold and approximation of exp(1)
# ------------------------------------------------------------------------------
restart;

n := 2:
Digits := 20:
while evalf(2/(n - 2)!) > 10^(-13) do
    n := 1 + n;
od:
n;

evalf(sum(1/k!, k = 0 .. 18));
evalf(exp(1));

# ------------------------------------------------------------------------------
# Exercise 3: Legendre polynomials (Rodrigues' formula & Bonnet's recurrence)
# ------------------------------------------------------------------------------
restart;

# 3(a): Direct computation for n = 1 .. 10
n := 1:
L := NULL:
for n from 1 to 10 do
    Loj := expand((1/(2^n * n!)) . diff((x^2 - 1)^n, [x$n])):
    L := L, Loj:
od:
L := [L];

# 3(b): Recursive definition via piecewise
Loj := m -> piecewise(m = 1, L[1],
                      m = 2, L[2],
                      ((2*m - 1)*x*Loj(m - 1) - (m - 1)*Loj(m - 2)) / m);

expand(Loj(10));
L[10];

# ------------------------------------------------------------------------------
# Exercise 4: Digit extraction with irem & Armstrong numbers
# ------------------------------------------------------------------------------
restart;

# 4(a): Extract base-10 digits of 153
n := 153;
L := NULL:
while n > 0 do
    a := irem(n, 10, 'b'):
    L := L, a;
    n := b;
od:
L := [L];

# 4(b): Verify 153 as a sum-of-cubes Armstrong number
if 153 = L[1]^3 + L[2]^3 + L[3]^3 then
    print("It's Armesterang");
else
    print("It's NOT Armesterang");
fi;

# 4(c): Find all integers in 1 .. 1000 equal to the sum of cubes of their digits
L1 := NULL:
for i from 1 to 1000 do
    L := NULL:
    n := i:
    while n > 0 do
        a := irem(n, 10, 'b'):
        L := L, a:
        n := b:
    od:
    L := [L]:
    if i = sum((L[k])^3, k = 1 .. nops(L)) then
        L1 := L1, i:
    fi:
od:
L1;

# ------------------------------------------------------------------------------
# Exercise 5: Integer partitions (combinat package & recursive procedure)
# ------------------------------------------------------------------------------
restart;

with(combinat):
partition(5);
partition(5, 4);
partition(5, 3);
numbpart(5);

partitions := proc(s, l)
    if l = 0 then
        return 0;
    elif s = 0 then
        return 1;
    elif s < 0 then
        return 0;
    end if;
    return partitions(s, l - 1) + partitions(s - l, l);
end proc:

partitions(5, 5);
partitions(5, 4);
