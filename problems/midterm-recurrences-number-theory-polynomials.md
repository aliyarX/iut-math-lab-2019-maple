# Midterm Exam: Recurrences, Modular Arithmetic, Number Theory & Polynomial Procedures

- **Source Worksheet:** `worksheets/midterm-recurrences-number-theory-polynomials.mw`
- **Companion Script:** `scripts/midterm-recurrences-number-theory-polynomials.mpl`
- **Course:** Maple Programming Lab (Instructor: Dr. Amir Hashemi, IUT)
- **Topics:** Iterative 3rd-order recurrences & threshold search, `while` loops with flag control (`irem`), perfect-cube predicates (`iroot`), base-10 digit extraction & monotonic-digit counting, univariate polynomial coefficient/degree extraction (`indets`, `degree`, `coeff`, `ERROR`), and element-wise addition of variable-length lists with zero-padding (`op`, `$`).

## Instructions
1. Trace each algorithm on small inputs by hand before writing or running Maple code.
2. Keep dependent procedures loaded in the same session (`f2` calls `f1`; `f6(f5(i))` combines Section 4 parts; `f9` calls `f8`), and use `restart;` between independent exam problems.
3. Record exact Maple commands and outputs, and verify edge cases (such as multi-variable input in Problem 5 and mismatched list lengths in Problem 6).

## Problem 1: Third-Order Recurrence & Threshold Index (15 pts)

Consider the sequence defined by $x_1 = 1$, $x_2 = 2$, $x_3 = 3$, and:
$$x_n = -x_{n-1} + 2x_{n-2} + 3x_{n-3} \qquad (n \ge 4)$$

1. **(8 pts) Part (a) — Sequence Evaluator (`f1`):**
   Write a procedure `f1(n)` using sliding local variables (`a, b, c, zr`) and a sequence `s` to compute and return $x_n$. Verify your procedure on `f1(1)`, `f1(2)`, `f1(3)`, `f1(4)`, and `f1(5)`.
2. **(7 pts) Part (b) — Threshold Search (`f2`):**
   Write a procedure `f2(b)` using a `while` loop that returns the smallest positive integer $i$ such that `f1(i) >= b`. Evaluate `f2(10000)`.

## Problem 2: Modular Divisibility Search (15 pts)

Use a `while` loop with a sentinel variable `flag` and `irem` to find the smallest positive integer $n$ satisfying all three divisibility conditions simultaneously:
$$3 \mid n, \qquad 5 \mid (n + 3), \qquad 11 \mid (n + 5)$$

Report the exact value of `n` and verify all three remainders.

## Problem 3: Perfect Cube Predicate (10 pts)

Write a procedure `f4(n)` using `iroot(n, 3, 'exact')` that returns `true` if $n$ is a perfect cube and `false` otherwise. Test your procedure on `3`, `7`, `8`, and `27`.

## Problem 4: Base-10 Digits & Non-Decreasing Digit Numbers (20 pts)

1. **(7 pts) Part (a) — Ordered Digit List (`f5`):**
   Write a procedure `f5(n)` that extracts the base-10 digits of $n$ via `irem(m, 10, 'q')` and reverses them using a `for i from nops(L) to 1 by -1` loop so they appear in standard left-to-right order. Test `f5(153)` and `f5(2046)`.
2. **(6 pts) Part (b) — Non-Decreasing Order Check (`f6`):**
   Write a procedure `f6(L)` that returns `true` if $L_1 \le L_2 \le \dots \le L_k$ and `false` otherwise. Test on `[1, 5, 3]`, `[1, 3, 5]`, and `[4, 4, 4, 4]`.
3. **(7 pts) Part (c) — Counting Over $1 \dots 9999$:**
   Using `f5` and `f6` inside a `for` loop from `1` to `9999`, collect all integers whose decimal digits are in non-decreasing order. Report the total count `nops([L])`.

## Problem 5: Univariate Polynomial Representation (20 pts)

1. **(10 pts) Part (a) — Coefficient List (`f8`):**
   Write a procedure `f8(seqs)` that checks whether `seqs` contains more than one indeterminate (`nops(indets(seqs)) > 1`) and raises `ERROR("More Than One Variables Were Found")` if so; otherwise, it computes `d := degree(seqs, op(indets(seqs)))` and returns the list of coefficients from degree $d$ down to $0$ using `coeff`. Test on `2*x^5 - x + 3`.
2. **(10 pts) Part (b) — `[degree, coefficient]` Pairs (`f9`):**
   Write a procedure `f9(seqs)` that calls `f8(seqs)` and returns a list of `[power, coefficient]` pairs from degree $d$ down to $0$ using `seq`. Test on `2*x^5 - x + 3`.

## Problem 6: Element-Wise Addition of Unequal-Length Lists (20 pts)

Write a procedure `f10(L, M)` that adds two lists element-by-element. If `L` and `M` have different lengths, zero-pad the shorter list on the right using `[op(...), 0$(...)]` before summing.

Test `f10` on all four cases:
1. `f10([1, 2, 3], [4, 5, 6])`
2. `f10([1, 2], [4, 5, 6])`
3. `f10([1, 2, 3], [4, 5])`
4. `f10([1, 2, 3, 1, 1, 1, 1, 1, 1, 1, 1], [4, 5, 6, 7, 8])`

<details>
<summary><strong>Instructor Answer Key (Summary)</strong></summary>

### Problem 1
- **Part (a):** `f1(1) = 1`, `f1(2) = 2`, `f1(3) = 3`, `f1(4) = 4`, `f1(5) = 8`.
- **Part (b):** `f2(10000)` $\to$ **`22`** (boundary check: $x_{21} = 7707 < 10000$ and $x_{22} = 11191 \ge 10000$).

### Problem 2
- Loop terminates with **`n = 72`**.
- Verification: $72 = 3 \times 24$, $72 + 3 = 75 = 5 \times 15$, and $72 + 5 = 77 = 11 \times 7$.

### Problem 3
- `f4(3)` $\to$ `false`, `f4(7)` $\to$ `false`, `f4(8)` $\to$ `true`, `f4(27)` $\to$ `true`.

### Problem 4
- **Part (a):** `f5(153)` $\to$ `[1, 5, 3]`; `f5(2046)` $\to$ `[2, 0, 4, 6]`.
- **Part (b):** `f6([1, 5, 3])` $\to$ `false`; `f6([1, 3, 5])` $\to$ `true`; `f6([4, 4, 4, 4])` $\to$ `true`.
- **Part (c):** `nops([L])` $\to$ **`714`**, matching the stars-and-bars count $\binom{9}{1} + \binom{10}{2} + \binom{11}{3} + \binom{12}{4} = 9 + 45 + 165 + 495 = 714$ (since a non-zero leading digit prevents any `0` from appearing later in a non-decreasing sequence).

### Problem 5
- **Part (a):** `f8(2*x^5 - x + 3)` $\to$ `[2, 0, 0, 0, -1, 3]`.
- **Part (b):** `f9(2*x^5 - x + 3)` $\to$ `[[5, 2], [4, 0], [3, 0], [2, 0], [1, -1], [0, 3]]`.

### Problem 6
1. `f10([1, 2, 3], [4, 5, 6])` $\to$ `[5, 7, 9]`
2. `f10([1, 2], [4, 5, 6])` $\to$ `[5, 7, 6]`
3. `f10([1, 2, 3], [4, 5])` $\to$ `[5, 7, 3]`
4. `f10([1, 2, 3, 1, 1, 1, 1, 1, 1, 1, 1], [4, 5, 6, 7, 8])` $\to$ `[5, 7, 9, 8, 9, 1, 1, 1, 1, 1, 1]`

</details>
