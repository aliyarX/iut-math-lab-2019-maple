# Lab 05: `while` Loops, Legendre Polynomials, Armstrong Numbers & Integer Partitions

- **Source Worksheet:** `worksheets/lab05-while-loops-legendre-partitions.mw`
- **Companion Script:** `scripts/lab05-while-loops-legendre-partitions.mpl`
- **Course:** Maple Programming Lab (Instructor: Dr. Amir Hashemi, IUT)
- **Topics:** `while ... do ... od` loops, geometric series and Taylor approximation of $e$ (`Digits`, `evalf`, `sum`), Legendre polynomials via Rodrigues' formula and recursive `piecewise` relations, base-10 digit extraction (`irem`), sum-of-cubes Armstrong numbers, and integer partitions (`combinat`, recursive `proc`).

## Instructions
1. Work out stopping conditions and small base cases by hand before running Maple.
2. Start independent sections with `restart;` so variables like `n`, `L`, and `Digits` do not interfere across exercises.
3. Record exact Maple commands and outputs, and verify recursive implementations against direct formulas or built-in package routines.

## Section 1: Geometric Series Threshold with a `while` Loop (15 pts)

Consider the partial sum of the geometric series:
$$S_n = \sum_{k=0}^{n} \left(\frac{1}{2}\right)^k$$

1. **(10 pts)** Initialize `n := 1:` and write a `while` loop that increments `n` as long as `evalf(sum((1/2)^k, k = 0 .. n)) <= 1.9`.
2. **(5 pts)** Report the first integer `n` for which $S_n > 1.9$, and verify the exact value of $S_n$.

## Section 2: Approximating $e$ via Factorial Error Bound (15 pts)

Set `n := 2:` and increase floating-point precision to `Digits := 20:`.

1. **(8 pts)** Use a `while` loop to find the smallest integer `n >= 2` such that
   $$\frac{2}{(n - 2)!} \le 10^{-13}.$$
2. **(7 pts)** Evaluate $\displaystyle \sum_{k=0}^{n} \frac{1}{k!}$ using `evalf` for your resulting `n`, and compare it against `evalf(exp(1))` at 20-digit precision.

## Section 3: Legendre Polynomials — Direct vs. Recursive Construction (25 pts)

1. **(12 pts) Part (a) — Rodrigues' Formula:**
   Using a `for` loop over $n = 1, \dots, 10$, build a list `L` containing the first ten Legendre polynomials via Rodrigues' formula:
   $$P_n(x) = \frac{1}{2^n\, n!} \frac{d^n}{dx^n}\left[(x^2 - 1)^n\right]$$
   Apply `expand` to each term before appending it to `L`.

2. **(13 pts) Part (b) — Bonnet's Recurrence Relation:**
   Define a recursive arrow function `Loj := m -> piecewise(...)` using $P_1(x) = \text{L}[1]$ and $P_2(x) = \text{L}[2]$ as base cases and the three-term recurrence:
   $$P_m(x) = \frac{(2m - 1)\,x\,P_{m-1}(x) - (m - 1)\,P_{m-2}(x)}{m}$$
   Compute `expand(Loj(10))` and confirm that it matches `L[10]` from Part (a).

## Section 4: Digit Extraction & Sum-of-Cubes Armstrong Numbers (25 pts)

1. **(8 pts) Part (a) — Extracting Digits with `irem`:**
   Starting from `n := 153;`, use a `while n > 0` loop together with `irem(n, 10, 'b')` to extract the base-10 digits of `n` into a list `L`.
2. **(7 pts) Part (b) — Single-Number Check:**
   Write an `if ... then ... else ... fi;` statement testing whether `153 = L[1]^3 + L[2]^3 + L[3]^3` and printing an appropriate message.
3. **(10 pts) Part (c) — Search Over $1 \dots 1000$:**
   Generalize Parts (a) and (b) inside a `for i from 1 to 1000` loop to collect all integers $i \in [1, 1000]$ that equal the sum of the cubes of their digits:
   $$i = \sum_{k=1}^{\text{nops}(L)} L[k]^3$$
   Store the matches in `L1` and print the result.

## Section 5: Integer Partitions (`combinat` & Recursive `proc`) (20 pts)

1. **(8 pts)** Load `combinat` with `with(combinat):` and run:
   - `partition(5);`
   - `partition(5, 4);`
   - `partition(5, 3);`
   - `numbpart(5);`
   Briefly state what the optional second argument in `partition(s, l)` restricts.
2. **(12 pts)** Write a recursive Maple procedure `partitions(s, l)` that counts the number of integer partitions of `s` whose parts do not exceed `l`, using base cases for `l = 0`, `s = 0`, and `s < 0`, and the recurrence:
   $$p(s, l) = p(s, l - 1) + p(s - l, l)$$
   Verify that `partitions(5, 5)` and `partitions(5, 4)` agree with the counts from `combinat`.

<details>
<summary><strong>Instructor Answer Key (Summary)</strong></summary>

### Section 1
- At $n = 3$, $S_3 = 1 + \frac{1}{2} + \frac{1}{4} + \frac{1}{8} = 1.875 \le 1.9$; at $n = 4$, $S_4 = \frac{31}{16} = 1.9375 > 1.9$.
- Loop terminates with **`n = 4`**.

### Section 2
- Since $2 / 15! \approx 1.529 \times 10^{-12} > 10^{-13}$ and $2 / 16! \approx 9.559 \times 10^{-14} \le 10^{-13}$, the loop terminates at **`n = 18`**.
- At `Digits := 20`:
  - `evalf(sum(1/k!, k = 0 .. 18));` $\to$ `2.7182818284590452267`
  - `evalf(exp(1));` $\to$ `2.7182818284590452354`
  - The truncation error is $\approx 8.65 \times 10^{-18}$, well below $10^{-13}$.

### Section 3
- **Part (a):** First few entries of `L`:
  - $P_1(x) = x$
  - $P_2(x) = \frac{3}{2}x^2 - \frac{1}{2}$
  - $P_3(x) = \frac{5}{2}x^3 - \frac{3}{2}x$
  - $P_4(x) = \frac{35}{8}x^4 - \frac{15}{4}x^2 + \frac{3}{8}$
- **Part (b):** Both `expand(Loj(10))` and `L[10]` yield:
  $$\frac{46189}{256}x^{10} - \frac{109395}{256}x^8 + \frac{45045}{128}x^6 - \frac{15015}{128}x^4 + \frac{3465}{256}x^2 - \frac{63}{256}$$

### Section 4
- **Part (a):** `L := [3, 5, 1]` (digits in least-significant-first order).
- **Part (b):** $3^3 + 5^3 + 1^3 = 27 + 125 + 1 = 153$, so the `if` branch executes and confirms `153` is an Armstrong number (printed as `"It's Armesterang"` in the original worksheet).
- **Part (c):** `L1` evaluates to **`1, 153, 370, 371, 407`**. *(Note: `1` satisfies $1^3 = 1$, and `153, 370, 371, 407` are all four 3-digit Armstrong numbers.)*

### Section 5
- `partition(s, l)` generates all partitions of `s` whose summands are at most `l`:
  - `partition(5)` (7 partitions): `[[1,1,1,1,1], [1,1,1,2], [1,2,2], [1,1,3], [2,3], [1,4], [5]]`
  - `partition(5, 4)` (6 partitions): omits `[5]`
  - `partition(5, 3)` (5 partitions): omits `[5]` and `[1, 4]`
  - `numbpart(5)` $\to$ `7`
- Recursive procedure outputs: `partitions(5, 5)` $\to$ `7` and `partitions(5, 4)` $\to$ `6`.

</details>
