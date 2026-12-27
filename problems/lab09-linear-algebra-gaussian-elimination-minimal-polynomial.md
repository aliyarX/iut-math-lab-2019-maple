# Lab 09: `LinearAlgebra` Package, Custom Gaussian Elimination & Minimal Polynomials

- **Source Worksheet:** `worksheets/lab09-linear-algebra-gaussian-elimination-minimal-polynomial.mw`
- **Companion Script:** `scripts/lab09-linear-algebra-gaussian-elimination-minimal-polynomial.mpl`
- **Course:** Maple Programming Lab (Instructor: Dr. Amir Hashemi, IUT)
- **Topics:** `LinearAlgebra` (`Matrix`, `IdentityMatrix`, `Determinant`, `MinimalPolynomial`, `CharacteristicMatrix`, `GaussianElimination`, `ReducedRowEchelonForm`, `RowOperation`), `inplace = true` mutation vs. `copy`, extracting matrix dimensions with `op(1, B)`, implementing Gaussian elimination with partial row-swap pivoting, and computing minimal polynomials via matrix powers and linear systems (`solve`, `subs`).

## Instructions
1. Load `with(LinearAlgebra):` before running any section.
2. Pay close attention to whether `RowOperation` mutates a matrix in-place (`inplace = true`) or returns a modified copy.
3. Verify your custom procedures (`Gelimination` and `MiniPoly`) directly against Maple's built-in `GaussianElimination` and `MinimalPolynomial` across all test matrices.

## Section 1: Built-In `LinearAlgebra` Operations (20 pts)

Load `with(LinearAlgebra):` and construct the $3 \times 3$ matrix:
$`A = \begin{bmatrix} 1 & 2 & 3 \\ 4 & 5 & 6 \\ 7 & 8 & 9 \end{bmatrix}`$

Compute and record the exact output of each command:
1. **(4 pts)** `Determinant(A);`
2. **(4 pts)** `MinimalPolynomial(A, x);`
3. **(4 pts)** `CharacteristicMatrix(A, lambda);`
4. **(4 pts)** `GaussianElimination(A);`
5. **(4 pts)** `ReducedRowEchelonForm(A);`

## Section 2: Elementary Row Operations & Custom Gaussian Elimination (`Gelimination`) (40 pts)

### Part (a): Exploring `RowOperation` and `inplace = true` (15 pts)
Starting from `A := Matrix(3, 3, [[1, 2, 3], [4, 5, 6], [7, 8, 9]]);`, run the following sequence and record the resulting matrix after each step:
1. `RowOperation(A, [1, 3], inplace = true)` followed by `A;`
2. `RowOperation(A, 3, 2)`
3. `RowOperation(A, [1, 3], -1)` *(explain which row is replaced and by what linear combination)*
4. `RowOperation(A, [1, 3], inplace = true)` followed by `A;`

### Part (b): Implementing `Gelimination(A)` (25 pts)
Write a procedure `Gelimination(A)` that converts a matrix $A$ (with $m \ge n$) into upper-triangular row-echelon form without mutating `A`:
1. Copy `A` into `B := copy(A):` and extract dimensions via `m, n := op(1, B):`.
2. For each column `i` from `1` to `n` and each row `j` from `i + 1` to `m`:
   - If `B[i, i] = 0`, scan downward (`while B[k, i] = 0 and k < m`) to locate a nonzero pivot row `k` and swap rows `[i, k]` via `RowOperation(B, [i, k], inplace = true)`.
   - If `B[i, i] <> 0`, eliminate `B[j, i]` using `B := RowOperation(B, [j, i], -B[j, i]/B[i, i])`.
3. Compare `Gelimination(A)` against `GaussianElimination(A)` on all five test cases:
   - Singular $3 \times 3$: `[[1, 2, 3], [4, 5, 6], [7, 8, 9]]`
   - Zero-pivot $3 \times 3$: `[[1, 2, 3], [4, 8, 6], [7, 8, 9]]`
   - Tall rectangular $4 \times 3$: `[[1, 2, 3], [4, 8, 6], [7, 8, 9], [10, 11, 12]]`
   - Rank-1 $3 \times 3$: `[[1, 1, 1], [2, 2, 2], [3, 3, 3]]`
   - Random $10 \times 10$ matrix with integer entries in `-5 .. 5`

## Section 3: Computing Minimal Polynomials via Matrix Powers (`MiniPoly`) (40 pts)

For an $n \times n$ matrix $A$, a monic annihilating polynomial of degree $n$,
$$p(x) = x^n + x_n x^{n-1} + \dots + x_2 x + x_1,$$
satisfies the matrix equation:
$$x_1 I + x_2 A + \dots + x_n A^{n-1} = -A^n.$$

1. **(25 pts)** Write a procedure `MiniPoly(A)` that:
   - Extracts `m, n := op(1, A):` and raises `error("oh, can't do!")` if `m <> n`.
   - Computes `mat[0] := IdentityMatrix(n)` and `mat[i] := A^i` for $i = 1, \dots, n$.
   - Vectorizes each $n \times n$ matrix `mat[k]` ($k = 0, \dots, n$) into column `k + 1` of an $n^2 \times (n + 1)$ matrix `M`, then reduces `M` with `GaussianElimination(M)`.
   - Extracts the top $n \times n$ coefficient block `B` and top $n \times 1$ column `C` (from column `n + 1`), defines the column vector `X` with entries `x[1], ..., x[n]`, computes `newM := B . X`, and solves `{seq(newM[j, 1] = -C[j, 1], j = 1 .. n)}` for `{seq(x[i], i = 1 .. n)}`.
   - Assembles and returns the monic polynomial $x^n + \sum_{i=1}^{n} x_{n+1-i}\, x^{n-i}$ using `subs`.

2. **(10 pts)** Verify `MiniPoly(A)` against `MinimalPolynomial(A, x)` on:
   - $2 \times 2$: `[[-32, -4], [-74, 27]]`
   - Non-square $3 \times 2$: `[[-32, -4], [-74, 27], [12, 13]]`
   - $3 \times 3$: `[[-32, -4, 1], [-74, 27, 2], [12, 13, 3]]`

3. **(5 pts) Conceptual Check:** Under what condition on $A$ does `MiniPoly(A)` match `MinimalPolynomial(A, x)`, and what happens if $A$ is derogatory (e.g., $A = I_3$, whose minimal polynomial has degree $< n$)?

<details>
<summary><strong>Instructor Answer Key (Summary)</strong></summary>

### Section 1
- `Determinant(A);` $\to$ `0`
- `MinimalPolynomial(A, x);` $\to$ $x^3 - 15x^2 - 18x$
- `CharacteristicMatrix(A, lambda);` $\to$ $`\begin{bmatrix}\lambda - 1 & -2 & -3 \\ -4 & \lambda - 5 & -6 \\ -7 & -8 & \lambda - 9\end{bmatrix}`$
- `GaussianElimination(A);` $\to$ $`\begin{bmatrix}1 & 2 & 3 \\ 0 & -3 & -6 \\ 0 & 0 & 0\end{bmatrix}`$
- `ReducedRowEchelonForm(A);` $\to$ $`\begin{bmatrix}1 & 0 & -1 \\ 0 & 1 & 2 \\ 0 & 0 & 0\end{bmatrix}`$

### Section 2
- **Part (a):**
  - `RowOperation(A, [1, 3], inplace = true)` swaps rows 1 and 3 **in-place**, mutating `A` to $`\begin{bmatrix}7&8&9\\4&5&6\\1&2&3\end{bmatrix}`$.
  - `RowOperation(A, 3, 2)` scales row 3 by $2$, returning $`\begin{bmatrix}7&8&9\\4&5&6\\2&4&6\end{bmatrix}`$ without altering `A`.
  - `RowOperation(A, [1, 3], -1)` replaces row 1 with $\text{Row}_1 + (-1)\cdot\text{Row}_3$, returning $`\begin{bmatrix}6&6&6\\4&5&6\\1&2&3\end{bmatrix}`$ without altering `A`.
  - Calling `RowOperation(A, [1, 3], inplace = true)` a second time restores `A` to $`\begin{bmatrix}1&2&3\\4&5&6\\7&8&9\end{bmatrix}`$.
- **Part (b):** Both `GaussianElimination(A)` and `Gelimination(A)` produce identical results on all five cases:
  - Singular $3 \times 3$: $`\begin{bmatrix}1&2&3\\0&-3&-6\\0&0&0\end{bmatrix}`$
  - Zero-pivot $3 \times 3$: $`\begin{bmatrix}1&2&3\\0&-6&-12\\0&0&-6\end{bmatrix}`$
  - Tall $4 \times 3$: $`\begin{bmatrix}1&2&3\\0&-6&-12\\0&0&-6\\0&0&0\end{bmatrix}`$
  - Rank-1 $3 \times 3$: $`\begin{bmatrix}1&1&1\\0&0&0\\0&0&0\end{bmatrix}`$
  - Random $10 \times 10$: identical upper-triangular exact-rational matrices on every realization.

### Section 3
- **$2 \times 2$ matrix:** Both `MinimalPolynomial(A, x)` and `MiniPoly(A)` return $x^2 + 5x - 1160$.
- **Non-square $3 \times 2$ matrix:** `MiniPoly(A)` aborts with `Error, (in MiniPoly) oh, can't do!`.
- **$3 \times 3$ matrix:** Both `MinimalPolynomial(A, x)` and `MiniPoly(A)` return $x^3 + 2x^2 - 1213x + 4030$.
- **Conceptual Check:** `MiniPoly(A)` assumes $\{I, A, \dots, A^{n-1}\}$ are linearly independent, so it recovers the exact minimal polynomial whenever $A$ is **non-derogatory** (i.e., $\deg(\mu_A) = n$, where the minimal and characteristic polynomials coincide). If $A$ is derogatory ($\deg(\mu_A) = d < n$), columns $1 \dots n$ of `M` are linearly dependent, making `B` singular and causing `solve` to return free parameters rather than a degree-$d$ polynomial.

</details>
