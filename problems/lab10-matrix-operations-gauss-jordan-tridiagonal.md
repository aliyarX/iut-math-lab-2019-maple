# Lab 10: Matrix Traversal, Custom Row Operations, Gauss-Jordan Elimination & Tridiagonal Matrices

- **Source Worksheet:** `worksheets/lab10-matrix-operations-gauss-jordan-tridiagonal.mw`
- **Companion Script:** `scripts/lab10-matrix-operations-gauss-jordan-tridiagonal.mpl`
- **Course:** Maple Programming Lab (Instructor: Dr. Amir Hashemi, IUT)
- **Topics:** `LinearAlgebra` (`Matrix`, `RowDimension`, `ColumnDimension`, `RowOperation`), column-wise and reverse row-wise matrix scanning with `break`, custom elementary row operations (row addition and row swap with `copy`), matrix-to-column-vector flattening, locating the last nonzero row, full Gauss-Jordan elimination (forward elimination + back-substitution), and constructing structured tridiagonal matrices.

## Instructions
1. Load `with(LinearAlgebra):` at the start of the session so `Matrix`, `RowDimension`, `ColumnDimension`, and `RowOperation` are available.
2. Always use `copy(A)` inside procedures that modify matrix entries so the caller's matrix `A` is never mutated unexpectedly.
3. Verify each procedure on the provided test matrices and check edge cases (such as zero columns, non-square matrices, and singular matrices).

## Section 1: First Nonzero Entry per Column (`f1`) (10 pts)

1. **(7 pts)** Write a procedure `f1(A)` using `RowDimension(A)` and `ColumnDimension(A)` that scans each column `i` from top to bottom (`j = 1 .. rd`), appends the row index `j` of the **first** nonzero entry `A[j, i] <> 0` to a sequence `L`, exits the inner loop immediately with `break`, and returns `[L]`.
2. **(3 pts)** Test `f1(A)` on:

$$
A = \begin{bmatrix}
0 & 1 & 0 \\
0 & 0 & 1 \\
1 & 1 & 0
\end{bmatrix}
$$

## Section 2: Last Nonzero Entry per Column (`f2`) (10 pts)

1. **(7 pts)** Write a procedure `f2(A)` that scans each column `i` from bottom to top (`j` from `rd` to `1` `by -1`), records the row index `j` of the **last** nonzero entry `A[j, i] <> 0` using `break`, and returns `[L]`.
2. **(3 pts)** Evaluate `f2(A)` on the same $3 \times 3$ matrix $A$ from Section 1.

## Section 3: Custom Elementary Row Addition (`f3`) (12 pts)

1. **(9 pts)** Without calling `RowOperation`, write a procedure `f3(A, i, j, k)` that copies `A` into `B` and replaces row `j` with $R_j + k R_i$ using a `for m from 1 to cd` loop:
   ```maple
   B[j, m] := k * B[i, m] + B[j, m];

2. **(3 pts)** Evaluate `f3(A, 1, 3, 2)` on the matrix $A$ from Section 1.

## Section 4: Custom Elementary Row Swap (`f4`) (10 pts)

1. **(7 pts)** Without calling `RowOperation`, write a procedure `f4(A, i, j)` that copies `A` into `B` and swaps rows `i` and `j` element-by-element by reading from the unmodified original `A`.
2. **(3 pts)** Test `f4(A, 1, 2)` and `f4(A, 1, 1)` on the matrix $A$ from Section 1.

## Section 5: Flattening a Matrix into a Column Vector (`f5`) (12 pts)

1. **(8 pts)** Write a procedure `f5(A)` that allocates a zero matrix `B := Matrix(rd * cd, 1, 0)` and fills it sequentially with entries of `A` using nested loops and a counter `str`.
2. **(4 pts)** Test `f5(A)` on `A := Matrix(3, 3, [[1, 2, 3], [4, 5, 6], [7, 8, 9]]);`.
* *(Edge-case check)* If `i` loops over `1 .. cd` and `j` loops over `1 .. rd` while accessing `A[i, j]`, what happens when `A` is non-square (`rd <> cd`)?

## Section 6: Index of the Last Nonzero Row (`f6`) (12 pts)

1. **(9 pts)** Write a procedure `f6(A)` that scans rows from bottom to top (`i` from `rd` to `1` `by -1`) and columns from `1` to `cd`, returning `i` as soon as it encounters any nonzero entry `A[i, j] <> 0`, or returning `0` if every entry of `A` is zero.
2. **(3 pts)** Evaluate `f6(A)` on:

$$
A = \begin{bmatrix}
1 & 2 & 3 \\
4 & 5 & 6 \\
0 & 0 & 0
\end{bmatrix}
$$

## Section 7: Full Gauss-Jordan Elimination (`f7`) (22 pts)

Extend the Gaussian elimination procedure from Lab 09 into a Gauss-Jordan elimination procedure `f7(A)`:

1. **(10 pts) Forward Pass:** Copy `A` to `B`, read `m, n := op(1, B)`, and eliminate entries below each diagonal pivot `B[i, i]` (swapping with a lower nonzero row `k` via `RowOperation(B, [i, k], inplace = true)` whenever `B[i, i] = 0`).
2. **(8 pts) Backward Pass:** Loop `i` from `n` down to `1` (`by -1`):
* If `B[i, i] <> 1`, scale row `i` by `1 / B[i, i]`.
* For `j` from `i - 1` down to `1` (`by -1`), if `B[i, i] <> 0`, eliminate `B[j, i]` via `RowOperation(B, [j, i], -B[j, i] / B[i, i])`.
3. **(4 pts) Conceptual Check:** Why does the backward normalization step `if B[i, i] <> 1 then B := RowOperation(B, i, 1/B[i, i])` fail on singular matrices where a diagonal entry `B[i, i]` is `0`, and how should the condition be guarded?

## Section 8: Symmetric Tridiagonal Matrix of Ones (`f8`) (12 pts)

1. **(9 pts)** Write a procedure `f8(n)` that creates an $n \times n$ zero matrix `B`, sets all main-diagonal entries `B[i, i] := 1` for $i = 1 \dots n$, and sets all superdiagonal and subdiagonal entries `B[j, j + 1] := 1` and `B[j + 1, j] := 1` for $j = 1 \dots n - 1$.
2. **(3 pts)** Evaluate `f8(5);` and write out the resulting $5 \times 5$ matrix.

<details>
<summary><strong>Instructor Answer Key (Summary)</strong></summary>

### Section 1

* For $`A = \begin{bmatrix} 0 & 1 & 0 \\ 0 & 0 & 1 \\ 1 & 1 & 0 \end{bmatrix}`$, `f1(A)` returns **`[3, 1, 2]`**. *(Note: The source worksheet defines `f1` and `A` without evaluating `f1(A)` explicitly.)*

### Section 2

* `f2(A);` $\to$ **`[3, 3, 2]`**.

### Section 3

* `f3(A, 1, 3, 2)` $\to$ $`\begin{bmatrix}0&1&0\\0&0&1\\1&3&0\end{bmatrix}`$ (row 3 becomes $[1, 1, 0] + 2[0, 1, 0] = [1, 3, 0]$).

### Section 4

* `f4(A, 1, 2)` $\to$ $`\begin{bmatrix}0&0&1\\0&1&0\\1&1&0\end{bmatrix}`$.
* `f4(A, 1, 1)` $\to$ $`\begin{bmatrix}0&1&0\\0&0&1\\1&1&0\end{bmatrix}`$ (identity swap).

### Section 5

* `f5(A);` $\to$ $`\begin{bmatrix}1&2&3&4&5&6&7&8&9\end{bmatrix}^T`$ (a $9 \times 1$ column matrix).
* **Edge case:** Because the worksheet loops `i from 1 to cd` and `j from 1 to rd` while reading `A[i, j]`, passing a non-square matrix (`rd <> cd`) raises an index-out-of-bounds error. Swapping the loop bounds to `i from 1 to rd` and `j from 1 to cd` (or indexing `A[j, i]` for column-major order) fixes it for all rectangular matrices.

### Section 6

* `f6(A)` $\to$ **`2`** (row 3 is all zeros; row 2 contains nonzero entries). For any matrix already in row-echelon form, `f6(A)` equals its rank.

### Section 7

* On any invertible $n \times n$ matrix, `f7(A)` returns the $n \times n$ identity matrix $I_n$ (matching `ReducedRowEchelonForm(A)`).
* **Singular-matrix guard:** If `B[i, i] = 0`, the condition `B[i, i] <> 1` evaluates to `true` and triggers `Error, numeric exception: division by zero` on `1/B[i, i]`. Guarding with `if B[i, i] <> 0 and B[i, i] <> 1 then ...` prevents division by zero (full general RREF also tracks pivot columns independently of row indices).

### Section 8

* `f8(5);` $\to$

$`\begin{bmatrix} 1 & 1 & 0 & 0 & 0 \\ 1 & 1 & 1 & 0 & 0 \\ 0 & 1 & 1 & 1 & 0 \\ 0 & 0 & 1 & 1 & 1 \\ 0 & 0 & 0 & 1 & 1 \end{bmatrix}`$

</details>
