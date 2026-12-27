# ==============================================================================
# Lab 04: for Loops, Nested Loops, String Iteration & Caesar Cipher
# Source: worksheets/lab04-loops-strings-caesar-cipher.mw (Maple 17.0)
# Course: Maple Programming Lab — Dr. Amir Hashemi (IUT)
# ==============================================================================

restart;

# ------------------------------------------------------------------------------
# Exercise 1: Iterative recurrence u[0] = 2, u[i] = 2*u[i-1] + 5
# ------------------------------------------------------------------------------
u[0] := 2;
for i from 1 to 10 do
    u[i] := 2 * u[i - 1] + 5;
od;

# ------------------------------------------------------------------------------
# Exercise 2: Nested loops and set of distinct products
# ------------------------------------------------------------------------------
restart;

A := NULL;
for i from 2 to 5 do
    for j from 3 to 7 do
        A := A, i . j;
    od;
od;
{A};

# ------------------------------------------------------------------------------
# Exercise 3: Alphabet list and Caesar cipher
# ------------------------------------------------------------------------------
restart;

K := NULL;
for i from "a" to "z" do
    K := K, i;
od:
K := [K];

# 3(a): Encrypt "chocolate" with shift +2
s := "chocolate";
L := NULL:
for x in s do
    L := L, x:
od:
L := [L];

M := NULL;
for i from 1 to 9 do
    member(L[i], K, 'w');
    M := M, w + 2;
od:
[M];

N := NULL;
for i from 1 to 9 do
    N := N, K[M[i]]:
od:
F := [N];

s := "":
for x in F do
    s := cat(s, x):
od:
s;

# 3(b): Split "attack" into character list
word := "attack";
Letterlist := NULL:
for x in word do
    Letterlist := Letterlist, x:
od:
Letterlist := [Letterlist];

# 3(c): Alphabet list K
K := NULL;
for i from "a" to "z" do
    K := K, i;
od:
K := [K];

# 3(d): Encrypt "attack" with shift +18 (mod 26)
K := NULL;
for i from "a" to "z" do
    K := K, i;
od:
K := [K];

word := "attack";
Letterlist := NULL:
for x in word do
    Letterlist := Letterlist, x:
od:
Letterlist := [Letterlist];

M := NULL:
for i from 1 to 6 do
    member(Letterlist[i], K, 'w');
    M := M, w + 18;
od:
M := [M];

V := NULL:
for i from 1 to 6 do
    V := V, M[i] mod 26;
od:
[V];

N := NULL;
for i from 1 to 6 do
    N := N, K[V[i]]:
od:
F := [N];

newword := "":
for x in F do
    newword := cat(newword, x):
od:
newword;

# ------------------------------------------------------------------------------
# Exercise 3 (Bonus / Score): Brute-force Caesar decryption
# ------------------------------------------------------------------------------
restart;

K := NULL;
for i from "a" to "z" do
    K := K, i;
od:
K := [K];

word := "jyresvjrrkvyrjykrqrdri";
Letterlist := NULL:
for x in word do
    Letterlist := Letterlist, x:
od:
Letterlist := [Letterlist];

M := NULL:
for i from 1 to 22 do
    member(Letterlist[i], K, 'w');
    M := M, w;
od:
M := [M];

R := NULL;
for i from 1 to 25 do
    R := NULL:
    for j from 1 to 22 do
        if M[j] + i > 26 then
            R := R, (M[j] + i) mod 26:
        else
            R := R, (M[j] + i):
        fi:
    od:
    R := [R]:
    Y := NULL:
    for k from 1 to nops(R) do
        Y := Y, K[R[k]]:
    od:
    print(Y);
od;
# Shift i = 9 yields:
# "s","h","a","n","b","e","s","a","a","t","e","h","a","s","h","t","a","z","a","m","a","r"
