# Lab 06: Procedures (`proc`), Perfect Numbers, Riffle Shuffles & Recursive GCD

- **Source Worksheet:** `worksheets/lab06-procedures-perfect-numbers-shuffle-gcd.mw`
- **Companion Script:** `scripts/lab06-procedures-perfect-numbers-shuffle-gcd.mpl`
- **Course:** Maple Programming Lab (Instructor: Dr. Amir Hashemi, IUT)
- **Topics:** Maple procedures (`proc ... end`), `local` variable declarations and implicit-local warnings, `piecewise` Fibonacci sequence and threshold search, proper divisors (`irem`, `add`, `nops`), perfect number predicates, list interleaving / riffle shuffles (`type(..., even)`, list slicing), random iteration (`RandomTools[Generate]`), and typed recursive procedures (`::nonnegint`).

## Instructions
1. Trace each procedure on small inputs by hand before executing it in Maple.
2. Start independent sections with `restart;` and declare local variables explicitly (`local ...;`) where appropriate to avoid Maple's implicit-local warnings.
3. Record exact Maple commands, outputs, and any warnings produced during procedure definition.

## Section 1: Fibonacci Sequence & Threshold Index Procedure (20 pts)

1. **(8 pts)** Define the Fibonacci sequence as an arrow function `fibo` using `piecewise`:
   $$F(0) = 0, \qquad F(1) = 1, \qquad F(n) = F(n - 1) + F(n - 2)$$
   Verify your definition by computing `fibo(8)`.
2. **(12 pts)** Write a procedure `fiboind(b)` with a `local n;` variable and a `while` loop that returns the smallest positive integer $n$ such that `fibo(n) >= b`. Test `fiboind(35)` and verify the boundary using `fibo(9); fibo(10);`.

## Section 2: Proper Divisors & Perfect Numbers (25 pts)

1. **(10 pts) Part (a) — Proper Divisors (`divis`):**
   Write a procedure `divis(n)` that returns the list of all proper positive divisors of $n$ (i.e., integers $1 \le i \le n - 1$ with `irem(n, i) = 0`).
   - Evaluate `divis(12)` and `nops(divis(12))`.
   - Compute the sum of the proper divisors of `12` using `add(divis(12)[i], i = 1 .. nops(divis(12)))`.
2. **(8 pts) Part (b) — Perfect Number Predicate (`perfect`):**
   Write a procedure `perfect(n)` that calls `divis(n)`, sums its entries with `add`, and returns `true` if the sum equals $n$ and `false` otherwise. Test on `6`, `28`, and `27`.
3. **(7 pts) Part (c) — Listing Perfect Numbers (`perfectlist`):**
   Write a procedure `perfectlist(n)` that collects all perfect numbers in $1 \dots n$ into a list using `perfect(i)`, and evaluate `perfectlist(100)`.
   - *(Warning check)* Explain why Maple prints `Warning, '...' is implicitly declared local to procedure '...'` when variables such as `L`, `i`, or `s` are assigned inside a `proc` without a `local` statement.

## Section 3: List Interleaving (Riffle Shuffle) & Random Iteration (35 pts)

1. **(15 pts) Part (a) — Single Interleave (`combinee`):**
   Write a procedure `combinee(L)` that splits a list `L` into an upper half `Lup` and a lower half `Ldown` using `type(nops(L), even)`:
   - If `nops(L)` is even, set `nol := nops(L)/2`, `Lup := L[1 .. nol]`, `Ldown := L[nol + 1 .. -1]`, and interleave elements in order `Ldown[1], Lup[1], Ldown[2], Lup[2], ...`.
   - If `nops(L)` is odd, set `nol := (nops(L) + 1)/2`, interleave `Ldown[i], Lup[i]` for $i = 1 \dots \text{nol} - 1$, and append `Lup[nol]` at the end.
   - Test `combinee` on `[1, 2, 3, 4, 5, 6, 7, 8, 9, 10]` and `[1, 2, 3, 4, 5, 6, 7, 8, 9]`.

2. **(10 pts) Part (b) — Repeated Shuffling (`combineen`):**
   Write a procedure `combineen(L, n)` that applies `combinee` to `L` exactly `n` times using a `while` loop.
   - Evaluate `combineen([1, 2, 3, 4, 5, 6, 7, 8, 9, 10], 3)`.
   - Verify the result by applying `combinee` step-by-step three times manually.

3. **(10 pts) Part (c) — Random Shuffle Count (`combineeR`):**
   Write a procedure `combineeR(L)` that draws a random integer `roll` from $1 \dots 20$ via `RandomTools[Generate](integer(range = 1 .. 20))`, computes `M := combineen(L, roll)`, and returns `(M, roll)`. Test it on `[1, 2, 3, 4, 5, 6, 7, 8, 9, 10]`.

## Section 4: Typed Recursive Subtraction GCD (20 pts)

Write a recursive procedure `newgcd(a::nonnegint, b::nonnegint)` implementing the subtraction-based Euclidean algorithm:
$$\gcd(a, b) = \begin{cases} a, & b = 0, \\ \gcd(b, a), & a < b, \\ \gcd(a - b, b), & \text{otherwise.} \end{cases}$$

1. **(12 pts)** Implement `newgcd` with `::nonnegint` parameter type assertions.
2. **(4 pts)** Evaluate `newgcd(12, 6)` and `newgcd(10, 2)`.
3. **(4 pts)** Explain what happens if `newgcd` is called with a negative integer (e.g., `newgcd(-4, 6)`).

<details>
<summary><strong>Instructor Answer Key (Summary)</strong></summary>

### Section 1
- `fibo(8);` $\to$ `21`.
- `fiboind(35);` $\to$ `10`, verified by `fibo(9) = 34` ($< 35$) and `fibo(10) = 55` ($\ge 35$).

### Section 2
- **Part (a):** `divis(12)` $\to$ `[1, 2, 3, 4, 6]`; `nops(divis(12))` $\to$ `5`; `s` $\to$ `16` ($1 + 2 + 3 + 4 + 6$).
- **Part (b):** `perfect(6)` $\to$ `true`, `perfect(28)` $\to$ `true`, `perfect(27)` $\to$ `false` (proper divisors $1 + 3 + 9 = 13 \neq 27$).
- **Part (c):** `perfectlist(100)` $\to$ `[6, 28]`.
- **Implicit-local warnings:** Any variable assigned inside a `proc` that is not declared `local` or `global` is automatically treated as local by Maple with a warning; adding `local L, i;` silences the warning and prevents accidental scoping bugs.

### Section 3
- **Part (a):**
  - `combinee([1, 2, 3, 4, 5, 6, 7, 8, 9, 10])` $\to$ `[6, 1, 7, 2, 8, 3, 9, 4, 10, 5]` (a perfect in-shuffle).
  - `combinee([1, 2, 3, 4, 5, 6, 7, 8, 9])` $\to$ `[6, 1, 7, 2, 8, 3, 9, 4, 5]`.
- **Part (b):**
  - Step 1: `[6, 1, 7, 2, 8, 3, 9, 4, 10, 5]`
  - Step 2: `[3, 6, 9, 1, 4, 7, 10, 2, 5, 8]`
  - Step 3: `[7, 3, 10, 6, 2, 9, 5, 1, 8, 4]`
  - `combineen([1, 2, 3, 4, 5, 6, 7, 8, 9, 10], 3)` $\to$ `[7, 3, 10, 6, 2, 9, 5, 1, 8, 4]`.
- **Part (c):** Output varies per run because `roll` is sampled uniformly from `1 .. 20` (for example, `roll = 2` returns `[3, 6, 9, 1, 4, 7, 10, 2, 5, 8], 2`).

### Section 4
- `newgcd(12, 6)` $\to$ `6`; `newgcd(10, 2)` $\to$ `2`.
- Passing a negative integer triggers an immediate Maple type-checking error (`Error, invalid input: newgcd expects its 1st argument, a, to be of type nonnegint, but received ...`), preventing non-terminating recursion.

</details>
