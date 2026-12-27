# Lab 12: Stirling Numbers, Bell Numbers, Set Partitions, Generating Functions & Integer Partitions

- **Source Worksheet:** `worksheets/lab12-stirling-bell-set-and-integer-partitions.mw`
- **Companion Script:** `scripts/lab12-stirling-bell-set-and-integer-partitions.mpl`
- **Course:** Maple Programming Lab (Instructor: Dr. Amir Hashemi, IUT)
- **Topics:** Recursive procedures (`proc`), Stirling numbers of the second kind $S(n, k)$, Bell numbers $B_n$ (`add`), constructive set-partition enumeration (`union`, `minus`, `nops`), ordinary generating functions (`expand`, `taylor`), and recursive integer-partition generation (`sort`, `op`, set deduplication).

## Instructions
1. Trace the recurrences for $S(n, k)$, $B_n$, and integer partitions $p(n)$ on $n = 1, 2, 3, 4$ by hand before running Maple.
2. Keep dependent procedures loaded in the same session (`bellnum` calls `stirnum`, `bellset` calls `stirset`), and use `restart;` between Sections 1 and 2.
3. Record exact Maple commands, outputs, and any implicit-local warnings emitted during procedure definitions.

## Section 1: Stirling Numbers, Bell Numbers, Set Partitions & Generating Functions (65 pts)

### Part (a): Recursive Stirling & Bell Numbers (`stirnum`, `bellnum`) (20 pts)
1. **(12 pts)** Implement `stirnum(n, k)` to compute Stirling numbers of the second kind $S(n, k)$ using the base cases (`n < 1 -> 0`, `n = 1 and k = 1 -> 1`, `n = 1 and k <> 1 -> 0`) and the recurrence:
   $$S(n, k) = S(n - 1, k - 1) + k\, S(n - 1, k)$$
   Evaluate `stirnum(4, 2);`.
2. **(8 pts)** Implement `bellnum(n)` using `add(stirnum(n, k), k = 1 .. n)` to compute the $n$-th Bell number:
   $$B_n = \sum_{k=1}^{n} S(n, k)$$
   Evaluate `bellnum(4)`.

### Part (b): Constructive Set Partitions (`stirset`, `bellset`) (25 pts)
1. **(15 pts)** Lift the recurrence from Part (a) from counts to explicit collections of set partitions in a procedure `stirset(n, k)`:
   - Base cases: return `{}` if `n < 1` or (`n = 1 and k <> 1`); return `{{{n}}}` if `n = 1 and k = 1`.
   - Recursive step:
     - For each partition `A[i]` in `A := stirset(n - 1, k - 1)`, add a new singleton block `{n}` via `A[i] union {{n}}` (collect into `C`).
     - For each partition `B[i]` in `B := stirset(n - 1, k)` and each block `B[i][j]` inside `B[i]`, insert `n` into `B[i][j]` via `(B[i] minus {B[i][j]}) union {B[i][j] union {n}}` (collect into `U`).
     - Return `{U} union {C}`.
   - Test `stirset(4, 2)`, `stirset(4, 4)`, and `nops(stirset(4, 2))`.
2. **(10 pts)** Implement `bellset(n)` as the union of `stirset(n, i)` for $i = 1, \dots, n$. Evaluate `bellset(3);`, `bellset(4);`, and `nops(%);` to confirm that `nops(bellset(4)) = bellnum(4)`.

### Part (c): Ordinary Generating Function via `taylor` (20 pts)
For a fixed $k \ge 1$, the ordinary generating function of Stirling numbers of the second kind is:
$$f_k(x) = \frac{x^k}{(1 - x)(1 - 2x)\cdots(1 - kx)} = \sum_{n=k}^{\infty} S(n, k)\, x^n$$

1. **(10 pts)** For $k = 4$, define `f := x^4 / expand((1 - x)*(1 - 2*x)*(1 - 3*x)*(1 - 4*x));` and compute `taylor(f, x = 0, 8);`.
2. **(10 pts)** Read off the values of $S(4, 4)$, $S(5, 4)$, $S(6, 4)$, and $S(7, 4)$ from the Taylor coefficients and verify them against `stirnum(n, 4)`.

## Section 2: Recursive Integer-Partition Enumeration (`partition`) (35 pts)

### Part (a): Generating All Integer Partitions of $n$
1. **(5 pts)** Verify Maple's list sorting behavior with `sort([2, 1, 3]);`.
2. **(22 pts)** Write a recursive procedure `partition(n)` (without loading `combinat`) that generates all integer partitions of $n$ as sorted lists:
   - Base case: for `n = 2`, return `[[1, 1], [2]]`.
   - Recursive step from `L := partition(n - 1)` and `K := L`:
     - Append `1` to each partition in `L` and sort: `L[i] := sort([op(L[i]), 1])`.
     - For each partition `K[i]` and each part index `j = 1 .. nops(K[i])`, copy `U := K[i]`, increment `U[j] := U[j] + 1`, and append `sort(U)` to `M`.
     - Deduplicate using sets (`{op(L)}`, `{M}`, `{L, M}`) and return the combined list `[op({L, M})]`.
3. **(4 pts)** Evaluate `partition(4)` and confirm that it yields all $p(4) = 5$ partitions.
4. **(4 pts) Edge-Case Check:** What happens if `partition(1)` is called on this implementation, and how would you fix the base case?

<details>
<summary><strong>Instructor Answer Key (Summary)</strong></summary>

### Section 1
- **Part (a):**
  - `stirnum(4, 2);` $\to$ `7`
  - `bellnum(4)` $\to$ `15` ($S(4,1) + S(4,2) + S(4,3) + S(4,4) = 1 + 7 + 6 + 1$)
- **Part (b):**
  - In the original worksheet, omitting `j` from `local A, B, C, E, U, i;` triggers `Warning, 'j' is implicitly declared local to procedure 'stirset'`.
  - `stirset(4, 2)` $\to$ `{{{1}, {2, 3, 4}}, {{2}, {1, 3, 4}}, {{3}, {1, 2, 4}}, {{4}, {1, 2, 3}}, {{1, 2}, {3, 4}}, {{1, 3}, {2, 4}}, {{1, 4}, {2, 3}}}` (`nops` = `7`).
  - `stirset(4, 4)` $\to$ `{{{1}, {2}, {3}, {4}}}`.
  - `bellset(3);` $\to$ `{{{1, 2, 3}}, {{1}, {2, 3}}, {{2}, {1, 3}}, {{3}, {1, 2}}, {{1}, {2}, {3}}}` (5 partitions).
  - `bellset(4);` returns all 15 set partitions of $\{1, 2, 3, 4\}$, and `nops(%);` $\to$ `15`.
- **Part (c):**
  - `f` $\to$ $\dfrac{x^4}{24x^4 - 50x^3 + 35x^2 - 10x + 1}$
  - `taylor(f, x = 0, 8);` $\to$ $x^4 + 10x^5 + 65x^6 + 350x^7 + O(x^8)$, yielding $S(4, 4) = 1$, $S(5, 4) = 10$, $S(6, 4) = 65$, and $S(7, 4) = 350$.

### Section 2
- `sort([2, 1, 3]);` $\to$ `[1, 2, 3]`.
- `partition(4)` $\to$ `[[4], [1, 3], [2, 2], [1, 1, 2], [1, 1, 1, 1]]` (5 partitions).
- **Edge case:** Because the only base case checks `n = 2`, calling `partition(1)` recurses through `0, -1, -2, ...` until hitting Maple's recursion depth limit (`Error, (in partition) too many levels of recursion`). Replacing the base case with `if n = 1 then return([[1]]);` (or adding an `elif n = 1` branch and a `::posint` type check) handles all positive integers cleanly.

</details>
