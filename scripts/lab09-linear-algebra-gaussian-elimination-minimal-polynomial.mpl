# ==============================================================================
# Lab 09: LinearAlgebra Package, Custom Gaussian Elimination & Minimal Polynomials
# Source: worksheets/lab09-linear-algebra-gaussian-elimination-minimal-polynomial.mw
#         (Maple 17.0)
# Course: Maple Programming Lab — Dr. Amir Hashemi (IUT)
# ==============================================================================

restart;

# ------------------------------------------------------------------------------
# Exercise 1: Built-in LinearAlgebra commands
# ------------------------------------------------------------------------------
with(LinearAlgebra):

A := Matrix(3, 3, [[1, 2, 3], [4, 5, 6], [7, 8, 9]]):
A;
Determinant(A);
MinimalPolynomial(A, x);
CharacteristicMatrix(A, lambda);
GaussianElimination(A);
ReducedRowEchelonForm(A);

# ------------------------------------------------------------------------------
# Exercise 2: RowOperation demos and custom Gelimination procedure
# ------------------------------------------------------------------------------
A := Matrix(3, 3, [[1, 2, 3], [4, 5, 6], [7, 8, 9]]);

RowOperation(A, [1, 3], inplace = true);
A; # A will change after inplace

RowOperation(A, 3, 2);
RowOperation(A, [1, 3], -1);
# RowOperation(A, [1, 3], -1): Row 1 replaced by -1 * Row 3 + Row 1

RowOperation(A, [1, 3], inplace = true);
A;

Gelimination := proc(A)
    local B, m, n, i, j, k:
    B := copy(A):
    m, n := op(1, B):
    for i from 1 to n do
        for j from i + 1 to m do
            if B[i, i] = 0 then
                k := i:
                while B[k, i] = 0 and k < m do
                    k := k + 1:
                od:
                RowOperation(B, [i, k], inplace = true):
            fi:
            if B[i, i] <> 0 then
                B := RowOperation(B, [j, i], -B[j, i]/B[i, i]):
            fi:
        od:
    od:
    return(B):
end:

# Test 1: Singular 3x3 matrix
A := Matrix(3, 3, [[1, 2, 3], [4, 5, 6], [7, 8, 9]]):
GaussianElimination(A);
Gelimination(A);

# Test 2: 3x3 matrix requiring a row swap (zero pivot in column 2)
A := Matrix(3, 3, [[1, 2, 3], [4, 8, 6], [7, 8, 9]]);
GaussianElimination(A);
Gelimination(A);

# Test 3: Tall rectangular 4x3 matrix
A := Matrix(4, 3, [[1, 2, 3], [4, 8, 6], [7, 8, 9], [10, 11, 12]]);
GaussianElimination(A);
Gelimination(A);

# Test 4: Rank-1 3x3 matrix
A := Matrix(3, 3, [[1, 1, 1], [2, 2, 2], [3, 3, 3]]);
GaussianElimination(A);
Gelimination(A);

# Test 5: Random 10x10 integer matrix with entries in -5 .. 5
A := Matrix(10, 10, 0):
for i from 1 to 10 do
    for j from 1 to 10 do
        A[i, j] := (rand(-5 .. 5))():
    od:
od:
GaussianElimination(A);
Gelimination(A);

# ------------------------------------------------------------------------------
# Exercise 3: Minimal polynomial via powers of A and linear system solve
# ------------------------------------------------------------------------------
MiniPoly := proc(A)
    local m, n, r, s, i, j, k, mat, B, C, M, newM, X, L:
    m, n := op(1, A):
    if m <> n then
        error("oh, can't do!"):
    fi:
    mat[0] := IdentityMatrix(n):
    for i from 1 to n do
        mat[i] := A^i:
    od:
    M := Matrix(n^2, n + 1, 0):
    for k from 0 to n do
        r := 1:
        for i from 1 to n do
            for j from 1 to n do
                M[r, k + 1] := mat[k][i][j]:
                r := r + 1:
            od:
        od:
    od:
    M := GaussianElimination(M):
    B := Matrix(n, n, 0):
    for i from 1 to n do
        for j from 1 to n do
            B[i, j] := M[i, j]:
        od:
    od:
    C := Matrix(n, 1, 0):
    for i from 1 to n do
        C[i, 1] := M[i, n + 1]:
    od:
    X := Matrix(n, 1, 0):
    for i from 1 to n do
        X[i, 1] := x[i]:
    od:
    newM := B . X:
    L := solve({seq(newM[j, 1] = -C[j, 1], j = 1 .. n)},
               {seq(x[i], i = 1 .. n)}):
    s := x^n:
    for i from 1 to n do
        s := s + x^(n - i) * (subs(L, x[n + 1 - i])):
    od:
    return(s):
end:

# Test 1: 2x2 matrix
A := Matrix(2, 2, [[-32, -4], [-74, 27]]);
MinimalPolynomial(A, x);
MiniPoly(A);

# Test 2: Non-square 3x2 matrix (intentional error demo; uncomment to reproduce)
A := Matrix(3, 2, [[-32, -4], [-74, 27], [12, 13]]);
# MiniPoly(A);   # Error, (in MiniPoly) oh, can't do!

# Test 3: 3x3 matrix
A := Matrix(3, 3, [[-32, -4, 1], [-74, 27, 2], [12, 13, 3]]);
MinimalPolynomial(A, x);
MiniPoly(A);
