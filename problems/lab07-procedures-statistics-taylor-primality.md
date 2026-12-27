# Lab 07: Modular Procedures — List Reversal, Statistics, Recurrences, Taylor Series & Primality

- **Source Worksheet:** `worksheets/lab07-procedures-statistics-taylor-primality.mw`
- **Companion Script:** `scripts/lab07-procedures-statistics-taylor-primality.mpl`
- **Course:** Maple Programming Lab (Instructor: Dr. Amir Hashemi, IUT)
- **Topics:** Procedures with explicit `local` variables, negative-step `seq`, descriptive statistics (mean & population standard deviation, `Digits`), 3rd-order linear recurrences, higher-order derivatives with `D[1$k]`, Maclaurin polynomials, proper divisors, perfect numbers, and primality testing with `ERROR` validation.

## Instructions
1. Trace each procedure on the provided test cases by hand before executing it in Maple.
2. Keep dependent procedures loaded in the same session (`f3` calls `f2`, `f6` calls `f5`, `f9` calls `f8`, `f10` calls `f9`, and `f11` calls `f8`); use `restart;` only between independent groups.
3. Record exact Maple commands, outputs, and any runtime error messages raised by invalid inputs.

## Section 1: Reversing a List (`f1`) (10 pts)

Write a procedure `f1(L)` using `local M;` and a single negative-step `seq` call (`i = nops(L) .. 1, -1`) that returns `L` in reverse order. Test on:
- `f1([1, 2, 3, 4])`
- `f1([1, 7, 8, 10])`

## Section 2: Mean & Population Standard Deviation (`f2`, `f3`) (20 pts)

1. **(10 pts) Part (a) — Arithmetic Mean (`f2`):**
   Write a procedure `f2(L)` that sets `Digits := 3;`, sums the elements of `L` in a `for` loop, and returns `evalf(sums / nops(L))`. Test `f2([1, 2, 3, 4])`.
2. **(10 pts) Part (b) — Population Standard Deviation (`f3`):**
   Write a procedure `f3(L)` that sets `Digits := 3;`, accumulates `sumtwo := sumtwo + (M[i])^2`, and returns:
   $$\sigma = \sqrt{\frac{1}{N}\sum_{i=1}^{N} L_i^2 - \big(\text{f2}(L)\big)^2}$$
   Test `f3([1, 1, 1, 1])` and `f3([1, 2, 3, 4])`.

## Section 3: Third-Order Linear Recurrence (`f4`) (15 pts)

Consider the sequence defined by $x_0 = 1$, $x_1 = 1$, $x_2 = 1$, and:
$$x_i = x_{i-1} + 2x_{i-2} + 3x_{i-3} \qquad (i \ge 3)$$

1. **(10 pts)** Write a procedure `f4(n)` using three sliding variables `a, b, c` (plus a temporary variable `zr`) and a sequence `s` to compute terms up to index `n` and return `[s][-1]`.
2. **(5 pts)** Evaluate `f4(5)` and verify the terms $x_0, \dots, x_5$ by hand.

## Section 4: Differential Operator `D` & Maclaurin Polynomials (`f5`, `f6`) (20 pts)

1. **(10 pts) Part (a) — $`k`$-th Derivative at Zero (`f5`):**
   Write a procedure `f5(f, k)` that returns `D[1$k](f)(0)`.
   - Define `f := x -> log(x + 1);` and evaluate `f5(f, 1)` and `f5(f, 2)`.
2. **(10 pts) Part (b) — Degree-$n$ Maclaurin Polynomial (`f6`):**
   Write a procedure `f6(f, n)` that calls `f5(f, k)` in a loop from `k = 0` to `n` to construct:
   $$T_n(x) = \sum_{k=0}^{n} \frac{f^{(k)}(0)}{k!} x^k$$
   Evaluate `f6(f, 3)` for $f(x) = \ln(x + 1)$.

*(Note: Subsection `4(c)` is an empty placeholder in the source worksheet.)*

## Section 5: Cleanly Scoped Divisors & Perfect Numbers (`f8`, `f9`, `f10`) (20 pts)

Re-implement the proper-divisor and perfect-number workflow with explicit `local` declarations so Maple emits no implicit-local warnings:

1. **(6 pts) Part (a) — Proper Divisors (`f8`):**
   Implement `f8(n)` returning the list of proper divisors of `n` (`local L, i;`). Test `f8(12)`, `f8(6)`, and `f8(23)`.
2. **(7 pts) Part (b) — Perfect Number Predicate (`f9`):**
   Implement `f9(n)` using `local s;` and `add(f8(n)[i], i = 1 .. nops(f8(n)))` to return `true` if `s = n` and `false` otherwise. Test `f9(6)` and `f9(12)`.
3. **(7 pts) Part (c) — Perfect Numbers up to `n` (`f10`):**
   Implement `f10(n)` returning the list of all perfect numbers in $1 \dots n$, and evaluate `f10(1000)`.

## Section 6: Primality Testing & Input Error Handling (`f11`) (15 pts)

1. **(10 pts)** Write a procedure `f11(n)` that:
   - Calls `ERROR("wrong number");` if `n <= 0`.
   - Uses `f8(n)` to return `true` if `nops(f8(n)) = 1` (i.e., $1$ is the unique proper divisor) and `false` otherwise.
2. **(5 pts)** Test `f11(23)`, `f11(25)`, `f11(-5)`, and `f11(0)`. Also explain what `f11(1)` returns and why.

*(Note: Subsection `6(b)` is an empty placeholder in the source worksheet.)*

<details>
<summary><strong>Instructor Answer Key (Summary)</strong></summary>

### Section 1
- `f1([1, 2, 3, 4])` $\to$ `[4, 3, 2, 1]`
- `f1([1, 7, 8, 10])` $\to$ `[10, 8, 7, 1]`

### Section 2 *(at `Digits := 3` inside `f2` and `f3`)*
- **Part (a):** `f2([1, 2, 3, 4])` $\to$ `2.50` ($\frac{10}{4}$).
- **Part (b):**
  - `f3([1, 1, 1, 1])` $\to$ `0.` ($\sqrt{1 - 1^2}$).
  - `f3([1, 2, 3, 4])` $\to$ `1.12` ($\sqrt{\frac{30}{4} - 2.5^2} = \sqrt{1.25} \approx 1.118 \to 1.12$).
- *(Note: Because `Digits` is a Maple environment variable, assigning `Digits := 3` inside `f2`/`f3` stays scoped to the procedure call and automatically reverts upon return.)*

### Section 3
- Sequence values: $x_0 = 1$, $x_1 = 1$, $x_2 = 1$, $x_3 = 1 + 2(1) + 3(1) = 6$, $x_4 = 6 + 2(1) + 3(1) = 11$, $x_5 = 11 + 2(6) + 3(1) = 26$.
- `f4(5)` $\to$ `26`.

### Section 4
- **Part (a):** For $f(x) = \ln(x + 1)$: `f5(f, 1)` $\to$ `1`; `f5(f, 2)` $\to$ `-1`.
- **Part (b):** `f6(f, 3)` $\to$ $x - \dfrac{1}{2}x^2 + \dfrac{1}{3}x^3$ *(note `f5(f, 0)` evaluates `D[](f)(0) = f(0) = 0`)*.

### Section 5
- **Part (a):** `f8(12)` $\to$ `[1, 2, 3, 4, 6]`; `f8(6)` $\to$ `[1, 2, 3]`; `f8(23)` $\to$ `[1]`.
- **Part (b):** `f9(6)` $\to$ `true`; `f9(12)` $\to$ `false` ($1 + 2 + 3 + 4 + 6 = 16 \neq 12$).
- **Part (c):** `f10(1000)` $\to$ `[6, 28, 496]`.

### Section 6
- `f11(23)` $\to$ `true`; `f11(25)` $\to$ `false`.
- `f11(-5)` and `f11(0)` both abort with `Error, (in f11) wrong number`.
- For `n = 1`, `f8(1)` returns `[]` (`nops = 0`), so `f11(1)` returns `false`, correctly classifying $1$ as non-prime.

</details>
