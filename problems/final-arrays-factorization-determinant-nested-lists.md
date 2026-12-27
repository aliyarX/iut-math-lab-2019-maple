# Final Exam: Array Bounds, Prime Factorization, Recursive Determinant, Matrix Row Ops & Nested-List Aggregations

- **Source Worksheet:** `worksheets/lab15-arrays-factorization-determinant-nested-lists.mw`
- **Companion Script:** `scripts/lab15-arrays-factorization-determinant-nested-lists.mpl`
- **Course:** Maple Programming Lab (Instructor: Dr. Amir Hashemi, IUT)
- **Topics:** `Array` index bounds (`op`, `evalb`), $p$-adic valuation (`irem`), prime divisors (`isprime`) and prime factorization, `LinearAlgebra` (`Matrix`, `SubMatrix`, `Determinant`), `subsop(... = NULL, ...)`, recursive cofactor expansion for determinants with `error` handling, custom row operations with `copy`, nested-list aggregations (`max`, `Digits`, `evalf`), and recursive integer partitions.

## Instructions
1. Keep dependent procedures loaded in the same session (`f4` calls `f2` and `f3`; `f6` calls `f5`), and load `with(LinearAlgebra):` before Section 3.
2. Check every procedure for edge cases (such as arrays of different ranks in Section 1, non-square matrices in Section 3, and self-recursion naming in Section 6).
3. Verify custom implementations (`f4`, `f6`) against Maple's built-in equivalents (`ifactors`, `Determinant`).

## Section 1: Comparing Array Index Bounds (`f1`) (15 pts)

1. **(10 pts)** Write a procedure `f1(A, B)` that inspects the index-range sequences `L := [op(2, A)]` and `M := [op(2, B)]` of two Maple `Array` objects, splits the lower bounds (`op(1, ...)`) and upper bounds (`op(2, ...)`) into sequences `L1, L2` and `M1, M2`, and returns `true` if `evalb(L1 = M1) and evalb(L2 = M2)` and `false` otherwise.
2. **(3 pts)** Test `f1(A, B)` on all three pairs:
   - `A := Array(1 .. 2, 3 .. 5): B := Array(1 .. 2, 3 .. 5):`
   - `A := Array(1 .. 2, 4 .. 5): B := Array(1 .. 2, 3 .. 5):`
   - `A := Array(1 .. 2, 4 .. 5): B := Array(1 .. 2, 1 .. 5):`
3. **(2 pts) Edge-Case Check:** What happens in the second loop (`for i to nops(L)`) if `A` is a 2D array and `B` is a 1D or 3D array?

## Section 2: Prime Valuation, Prime Divisors & Factorization (`f2`, `f3`, `f4`) (25 pts)

### Part (a): Highest Power of $p$ Dividing $n$ (`f2`) (8 pts)
1. **(6 pts)** Write a procedure `f2(n, p)` using a `while n >= p^m` loop and `irem(n, p^m) = 0` to return the largest integer $m \ge 0$ such that $p^m \mid n$ (the $p$-adic valuation $v_p(n)$).
2. **(2 pts)** Evaluate `f2(8, 2)` and `f2(8, 3)`.

### Part (b): Distinct Prime Divisors (`f3`) (8 pts)
1. **(6 pts)** Write a procedure `f3(n)` that loops `i` from `2` to `n`, checks `isprime(i)` and `irem(n, i) = 0`, and returns the list of distinct prime factors of `n`.
2. **(2 pts)** Evaluate `f3(12)`.

### Part (c): Prime Factorization List (`f4`) (9 pts)
1. **(7 pts)** Combine `f2` and `f3` in a procedure `f4(n)` that returns the prime factorization of `n` as a list of `[prime, exponent]` pairs.
2. **(2 pts)** Evaluate `f4(12)` and compare it with `ifactors(12)[2]`.

## Section 3: Submatrix Extraction & Recursive Determinant (`f5`, `f6`) (25 pts)

Load `with(LinearAlgebra):` before implementing Parts (a) and (b).

### Part (a): Deleting Row $i$ and Column $j$ (`f5`) (10 pts)
1. **(7 pts)** Write a procedure `f5(M, i, j)` that reads dimensions `m, n := op(1, M)`, builds index lists `B1 := [seq(b, b = 1 .. m)]` and `B2 := [seq(b, b = 1 .. n)]`, removes indices `i` and `j` via `subsop(i = NULL, B1)` and `subsop(j = NULL, B2)`, and returns `SubMatrix(M, B1, B2)`.
2. **(3 pts)** Test `f5` on:
   - `M := Matrix(3, 3, [[1, 2, 3], [4, 5, 6], [7, 8, 9]]);` $\to$ `f5(M, 2, 2)`
   - `M := Matrix(2, 2, [[1, 2], [4, 5]]);` $\to$ `A := f5(M, 2, 2)` and `A[1, 1]`

### Part (b): Recursive Laplace Cofactor Determinant (`f6`) (15 pts)
1. **(11 pts)** Using `f5`, implement `f6(M)` to compute $\det(M)$ recursively along the first row:
   - If `m <> n`, raise `error("invalid")`.
   - Base case: if `n = 1`, return `M[1, 1]`.
   - Recursive case: sum `M[1][i] * f6(f5(M, 1, i)) * (-1)^(i + 1)` for `i = 1 .. n`.
2. **(4 pts)** Test `f6` and verify it against `Determinant` on:

   $`M = \begin{bmatrix} 1 & 2 & 3 \\ 9 & 5 & 6 \\ 111 & 8 & 9 \end{bmatrix}`$

## Section 4: Combined Row Addition & First/Last Row Swap (`f7`) (12 pts)

1. **(9 pts)** Write a procedure `f7(M, a)` that copies `M` into `new := copy(M)`, updates the last row via $R_m \leftarrow R_m + a R_1$, and then swaps row `1` and row `m` using a temporary scalar `c`.
2. **(3 pts)** Evaluate `f7(M, 2)` on `M := Matrix(3, 3, [[1, 2, 3], [4, 5, 6], [7, 8, 9]]);`.

## Section 5: Row-Wise Maximum & Average of Nested Lists (`f8`, `f9`) (13 pts)

### Part (a): Sublist Maxima (`f8`) (6 pts)
Write a procedure `f8(L)` that returns a list containing `max(L[i])` for each sublist `L[i]`, and evaluate:

```maple
f8([[12, 16, 13], [17, 14, 15, 10], [12, 15, 18]]);
```

### Part (b): Sublist Arithmetic Means (`f9`) (7 pts)

Write a procedure `f9(L)` that sets `Digits := 4:` and computes `evalf(s / nops(L[i]))` for each sublist `L[i]` (where `s` is the sum of its entries). Evaluate `f9(A)` on:

```maple
A := [[12, 16, 13], [17, 14, 15, 10], [12, 15, 18]]:
```

## Section 6: Recursive Integer Partitions & Debugging (`f10`) (10 pts)

1. **(7 pts)** Implement `f10(n)` to recursively generate all integer partitions of `n` as sorted lists (base case `n = 2 -> [[1, 1], [2]]`), and evaluate `f10(4)`.
2. **(3 pts) Debugging Check:** In the source worksheet, the body of `f10` invokes `partition(n - 1)` instead of `f10(n - 1)`. Explain why `f10(4)` still succeeded in the original Maple session and what happens after a fresh `restart;`.

<details>
<summary><strong>Instructor Answer Key (Summary)</strong></summary>

### Section 1

* Test 1 (`Array(1..2, 3..5)` vs `Array(1..2, 3..5)`): `true`
* Test 2 (`Array(1..2, 4..5)` vs `Array(1..2, 3..5)`): `false`
* Test 3 (`Array(1..2, 4..5)` vs `Array(1..2, 1..5)`): `false`
* **Edge case:** If `nops(L) > nops(M)`, indexing `M[i]` raises an out-of-bounds error; if `nops(L) < nops(M)`, trailing dimensions of `B` are silently ignored. Guarding with `if nops(L) <> nops(M) then return(false); fi;` (or directly returning `evalb([op(2, A)] = [op(2, B)])`) resolves both issues.

### Section 2

* **Part (a):** `f2(8, 2)` $\to$ `3`; `f2(8, 3)` $\to$ `0`.
* **Part (b):** `f3(12)` $\to$ `[2, 3]`.
* **Part (c):** `f4(12)` $\to$ `[[2, 2], [3, 1]]` ($12 = 2^2 \cdot 3^1$).

### Section 3

* **Part (a):**
* `f5(M, 2, 2)` on the $3 \times 3$ matrix $\to$ $`\begin{bmatrix} 1 & 3 \\ 7 & 9 \end{bmatrix}`$.
* `A := f5(M, 2, 2)` on `[[1, 2], [4, 5]]` $\to$ $`\begin{bmatrix} 1 \end{bmatrix}`$, and `A[1, 1]` $\to$ `1`.


* **Part (b):** Both `f6(Matrix(3, 3, [[1, 2, 3], [9, 5, 6], [111, 8, 9]]))` and `Determinant(...)` return **`-282`** ($1(45 - 48) - 2(81 - 666) + 3(72 - 555) = -3 + 1170 - 1449 = -282$). *(Note: The source worksheet uses `.` instead of `*` before `(-1)^(i + 1)`, which still evaluates to scalar multiplication in Maple.)*

### Section 4

* `f7(M, 2)` $\to$ $`\begin{bmatrix} 9 & 12 & 15 \\ 4 & 5 & 6 \\ 1 & 2 & 3 \end{bmatrix}`$ (row 3 becomes $[7, 8, 9] + 2[1, 2, 3] = [9, 12, 15]$, then swaps with row 1).

### Section 5

* **Part (a):** `f8([[12, 16, 13], [17, 14, 15, 10], [12, 15, 18]]);` $\to$ **`[16, 17, 18]`**.
* **Part (b):** `f9(A)` $\to$ **`[13.67, 14., 15.]`** ($\frac{41}{3} \approx 13.67$, $\frac{56}{4} = 14$, $\frac{45}{3} = 15$).

### Section 6

* `f10(4)` $\to$ **`[[4], [1, 3], [2, 2], [1, 1, 2], [1, 1, 1, 1]]`**.
* **Debugging note:** In the original Maple session, `partition` remained defined in memory from Lab 12, allowing `f10` to delegate to it. After `restart;`, `partition(3)` remains an unevaluated function call so `f10(4)` fails unless the two internal calls to `partition(n - 1)` are renamed to `f10(n - 1)` (or `procname(n - 1)`).

</details>
