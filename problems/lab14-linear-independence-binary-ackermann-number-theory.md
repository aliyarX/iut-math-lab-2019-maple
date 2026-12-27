# Lab 14: Linear Independence, Rank, Binary Conversion, Ackermann Function & Number Theory

- **Source Worksheet:** `worksheets/lab14-linear-independence-binary-ackermann-number-theory.mw`
- **Companion Script:** `scripts/lab14-linear-independence-binary-ackermann-number-theory.mpl`
- **Course:** Maple Programming Lab (Instructor: Dr. Amir Hashemi, IUT)
- **Topics:** Linear independence testing via `solve`, greedy basis / span-dimension counting, matrix rank via `ReducedRowEchelonForm` and `Transpose` (`LinearAlgebra`), decimal-to-binary and binary-to-decimal conversion (`irem`, negative-step `seq`), the recursive Ackermann function, sums of three cubes, primality testing, nearest-prime search (`abs`), and perfect powers.

## Instructions
1. Keep dependent procedures loaded in the same session (`f2` calls `f1`; `f9` calls `f8`), and load `with(LinearAlgebra):` before running Section 3.
2. Start independent sections with `restart;` when variables such as `n`, `L`, or `A` are reused.
3. Verify edge cases carefully (such as a leading zero vector in Section 2, repeated non-pivot unit columns in Section 3, index bugs in Section 5, and `n = 1` in Section 8).

## Section 1: Linear Independence Predicate (`f1`) (12 pts)

1. **(8 pts)** Write a procedure `f1(L)` that accepts a list `L` of vectors in $\mathbb{R}^m$ (each given as a list of length $`m = \text{nops}(L[1])`$) and tests whether $L$ is linearly independent:
   - Build the $m$ scalar equations $u_i = \sum_{j=1}^{\text{nops}(L)} L_{j, i}\, a_j = 0$ ($i = 1, \dots, m$).
   - Solve `{seq(u[i] = 0, i = 1 .. m)}` for `{seq(a[i], i = 1 .. nops(L))}` using `solve`.
   - Return `true` if the solution set is strictly the trivial solution `{seq(a[i] = 0, i = 1 .. nops(L))}`, and `false` otherwise.
2. **(4 pts)** Test `f1` on all five cases:
   - `f1([[1, 2], [3, 4]])`
   - `f1([[1, 2], [2, 4]])`
   - `f1([[1, 2, 3], [0, -1, 0]])`
   - `f1([[7, 0, 0], [0, 4, 0], [11, 2, 0]])`
   - `f1([[7, 0, 0], [0, 4, 0]])`

## Section 2: Dimension of Vector Span (`f2`) (10 pts)

1. **(7 pts)** Using `f1`, write a procedure `f2(L)` that initializes `A := {L[1]}`, loops `i` from `2` to `nops(L)`, adds `L[i]` to `A` whenever `f1([op(A union {L[i]})])` is `true`, and returns `nops([op(A)])`.
2. **(3 pts)** Test `f2` on:
   - `f2([[1, 2, 3], [2, 4, 6], [3, 6, 9]])`
   - `f2([[1, 2, 3], [2, 4, 6], [0, -1, 6]])`

## Section 3: Matrix Rank via Reduced Row Echelon Form (`f3`) (12 pts)

1. **(7 pts)** Load `with(LinearAlgebra):` and write a procedure `f3(A)` that computes `rea := ReducedRowEchelonForm(A)` and `reaT := Transpose(rea)`, collects the nonzero entries of each column of `rea` into `M`, and increments a counter `csd` whenever `nops([M]) = 1 and [M] = [1]`.
2. **(3 pts)** Compare `f3(A)` against `Rank(A)` on three matrices:
   - `A := <<1, 5, 9, 3, 7> | <2, 10, 18, 6, 14> | <3, 7, 1, 5, 9> | <4, 8, 2, 6, 0>>:`
   - `A := <<1, 5, 9, 3, 7> | <2, 10, 17, 6, 14> | <3, 7, 1, 5, 9> | <4, 8, 2, 6, 0>>:`
   - `A := <<0, 0> | <0, 0>>:`
3. **(2 pts) Edge-Case Check:** Give a $2 \times 2$ matrix for which `f3(A)` disagrees with `Rank(A)`, and explain why.

## Section 4: Decimal to Binary Conversion (`f4`) (8 pts)

1. **(6 pts)** Write a procedure `f4(n)` using a `while m > 0` loop and `irem(m, 2, 'q')` to collect base-2 remainders into `L`, then return the reversed list `[seq(L[i], i = nops(L) .. 1, -1)]`.
2. **(2 pts)** Evaluate `f4(12);`.

## Section 5: Binary to Decimal Conversion & Debugging (`f5`) (10 pts)

1. **(6 pts)** Write a procedure `f5(L)` that converts a binary digit list `L` (most-significant bit first) into its base-10 integer value by summing $2^{\text{nops}(L) - i}$ over all indices $i$ where `L[i] = 1`.
2. **(4 pts) Debugging Check:** In the source worksheet, the body uses `a := a + 2^(nops(L) - 1)` instead of `2^(nops(L) - i)`, and evaluates `f5([1, 1, 0, 0])`. Report both the buggy output from the worksheet and the corrected output.

## Section 6: Recursive Ackermann Function (`f6`) (10 pts)

Implement the Ackermann function `f6(m, n)`:

$`A(m, n) = \begin{cases} n + 1, & m = 0, \\ A(m - 1, 1), & m > 0,\; n = 0, \\ A\big(m - 1,\, A(m, n - 1)\big), & m > 0,\; n > 0. \end{cases}`$

Evaluate `f6(1, 2);` and trace the recursive calls by hand.

## Section 7: Sums of Three Positive Cubes $\le 100$ (8 pts)

Starting from `n := 100:` and `L := NULL:`, use a `while n > 0` loop wrapping triple nested loops `i, j, k` from `1` to `5` to append `n` to `L` whenever $i^3 + j^3 + k^3 = n$. Convert `L` to a set `{L}` and list all distinct integers found.

## Section 8: Trial-Division Primality Predicate (`f8`) (8 pts)

1. **(5 pts)** Write a procedure `f8(n)` that returns `true` for `n = 2`, checks `irem(n, i) = 0` for `i` from `2` to `n - 1` (returning `false` immediately upon finding a divisor), and returns `true` otherwise.
2. **(3 pts)** Test `f8(11)` and `f8(10)`. What does `f8(1)` return, and why?

## Section 9: Nearest Prime Number(s) (`f9`) (12 pts)

1. **(8 pts)** Using `f8`, write a procedure `f9(n)` that:
   - Returns `[n]` if `n` is prime.
   - Otherwise uses two `while flag` loops to find the smallest prime `mr > n` and largest prime `ml < n`.
   - Compares `abs(mr - n)` and `abs(ml - n)`, returning `[ml]`, `[mr]`, or `[ml, mr]` if tied.
2. **(4 pts)** Evaluate `f9(7)`, `f9(8)`, `f9(9)`, and `f9(10)`.

## Section 10: Perfect Powers in $[1, 100]$ (10 pts)

Starting from `n := 1:` and `A := NULL:`, loop `while n < 101` and test nested loops `a` from `1` to `10` and `b` from `1` to `6` for $n = a^{b + 1}$, collecting matches into `A := {A}:`. Print `A` and count how many perfect powers lie in $[1, 100]$.

<details>
<summary><strong>Instructor Answer Key (Summary)</strong></summary>

### Section 1
- `f1([[1, 2], [3, 4]])` $\to$ `true`
- `f1([[1, 2], [2, 4]])` $\to$ `false`
- `f1([[1, 2, 3], [0, -1, 0]])` $\to$ `true`
- `f1([[7, 0, 0], [0, 4, 0], [11, 2, 0]])` $\to$ `false` ($[11, 2, 0] = \frac{11}{7}[7, 0, 0] + \frac{1}{2}[0, 4, 0]$)
- `f1([[7, 0, 0], [0, 4, 0]])` $\to$ `true`

### Section 2
- `f2([[1, 2, 3], [2, 4, 6], [3, 6, 9]])` $\to$ `1`
- `f2([[1, 2, 3], [2, 4, 6], [0, -1, 6]])` $\to$ `2`

### Section 3
- Test 1: `f3(A) = 3`, `Rank(A) = 3` (column 2 is $2 \times$ column 1).
- Test 2: `f3(A) = 4`, `Rank(A) = 4` (full column rank).
- Test 3 (`2 x 2` zero matrix): `f3(A) = 0`, `Rank(A) = 0`.
- **Edge case:** For $`A = \begin{bmatrix}1 & 1 \\ 0 & 0\end{bmatrix}`$, `ReducedRowEchelonForm(A)` is still $`\begin{bmatrix}1 & 1 \\ 0 & 0\end{bmatrix}`$; both columns have `M = [1]`, so `f3(A)` returns `2` while `Rank(A) = 1`. Counting nonzero **rows** of `rea` (or checking distinct pivot positions) avoids overcounting non-pivot columns.

### Section 4
- `f4(12);` $\to$ `[1, 1, 0, 0]`.

### Section 5
- **Source worksheet (buggy exponent `2^(nops(L) - 1)`):** `f5([1, 1, 0, 0])` $\to$ `16` ($2^3 + 2^3$).
- **Corrected exponent (`2^(nops(L) - i)`):** `f5([1, 1, 0, 0])` $\to$ `12` ($2^3 + 2^2$).

### Section 6
- `f6(1, 2);` $\to$ `4` ($A(1, 2) = A(0, A(1, 1)) = A(0, A(0, A(1, 0))) = A(0, A(0, A(0, 1))) = A(0, A(0, 2)) = A(0, 3) = 4$).

### Section 7
- `{L}` $\to$ **`{3, 10, 17, 24, 29, 36, 43, 55, 62, 66, 73, 80, 81, 92, 99}`** (15 distinct integers).

### Section 8
- `f8(11)` $\to$ `true`; `f8(10)` $\to$ `false`.
- For `n = 1`, the loop `for i from 2 to 0` executes zero iterations, so `f8(1)` erroneously returns `true`; adding `if n < 2 then return(false); fi;` fixes it.

### Section 9
- `f9(7)` $\to$ `[7]`
- `f9(8)` $\to$ `[7]`
- `f9(9)` $\to$ `[7, 11]`
- `f9(10)` $\to$ `[11]`

### Section 10
- `A` $\to$ **`{1, 4, 8, 9, 16, 25, 27, 32, 36, 49, 64, 81, 100}`** (13 perfect powers in $[1, 100]$).

</details>
