# Lab 03: Equation Solving, Integer Linear Programming, Sequences & Recursion

- **Source Worksheet:** `worksheets/lab03-solve-optimization-sequences.mw`
- **Companion Script:** `scripts/lab03-solve-optimization-sequences.mpl`
- **Course:** Maple Programming Lab (Instructor: Dr. Amir Hashemi, IUT)
- **Topics:** Sequences (`seq`), symbolic vs. numeric root finding (`solve`, `fsolve`, `complex`, `RootOf`, `Digits`), linear systems, integer linear programming (`Optimization[LPSolve]`), list/set operations (`nops`, `member`, slicing, `sum`, `mul`), and the McCarthy 91 recursive function (`piecewise`, discrete `plot`).

## Instructions
1. Predict the behavior of `solve` vs. `fsolve`, set vs. list deduplication, and `sum` vs. `mul` before running Maple.
2. Use `restart;` between independent sections so settings such as `Digits` and variable names (`sys`, `L`, `m`) do not leak across exercises.
3. Record exact Maple commands and outputs.

## Section 1: Reverse Integer Sequence (10 pts)

Use a single `seq` command to generate the integers from $100$ down to $1$ in descending order.

## Section 2: Symbolic vs. Numeric Root Finding (`solve`, `fsolve`, `Digits`) (25 pts)

Set `Digits := 5;` (or observe the effect before and after changing `Digits`) and solve each equation using both `solve` and `fsolve` (with and without the `complex` option where relevant):

1. **(5 pts)** $x^2 + 4 = 0$ — Explain what `fsolve` returns by default vs. with the `complex` option.
2. **(5 pts)** $x^2 - 4 = 0$
3. **(5 pts)** $x^5 - 3x^2 + 42x - 1 = 0$ — Compare the output of `solve` (`RootOf`) with `fsolve(..., complex)`.
4. **(10 pts)** $x^3 - 2x^2 + 3x - 4 = 0$ — Compare `solve` and `fsolve`, summarize the general trade-off between the two commands, and state whether changing `Digits` affects the answers.

## Section 3: Solving Systems of Linear Equations (15 pts)

Use `restart;` before each system, store the equations in a set `sys`, and compute the exact rational solution with `solve(sys)`:

1. **(5 pts)**
   $$\begin{cases} x + y + z = 3 \\ 3z + 2y = 7 \\ x + 2y = 5 \end{cases}$$
2. **(5 pts)**
   $$\begin{cases} 5x + 2y - 4z = -1 \\ 3x + y + z = \frac{27}{20} \\ x - 2y + z = -\frac{1}{20} \end{cases}$$
3. **(5 pts)**
   $$\begin{cases} 8x + y + z = 27 \\ y + z = 7 \\ 2x - y + z = 6 \end{cases}$$

## Section 4: Integer Linear Programming with `Optimization[LPSolve]` (15 pts)

Load the `Optimization` package using `with(Optimization);`.

1. **(8 pts)** Minimize $x + y$ subject to:
   $$5x + y - 2z = 1, \quad -3x + 6y + z = 2, \quad x \ge 0, \quad y \ge 0$$
   with integer decision variables (`assume = integer`). Verify that your solution satisfies $-3x + 6y + z = 2$ using `eval`.
2. **(7 pts)** Repeat the minimization with the sign constraint on $x$ flipped to $x \le 0$ (keeping $y \ge 0$ and `assume = integer`), and verify the second constraint with `eval`.

## Section 5: Lists, Sets, Membership Search & Aggregation (20 pts)

Set `Digits := 4;` and construct the sequence and list (suppressing printed output with `:`):
```maple
s := seq(evalf(sin(i)), i = 1 .. 1000):
L := [s]:
```

1. **(4 pts)** Find the number of unique values in `{s}` and the total number of elements in `L` using `nops`.
2. **(4 pts)** Check whether `0.9995` appears in `L` and find its first index using `member(0.9995, L, 'w');`.
3. **(4 pts)** By repeatedly slicing `L` after each match (e.g., `M := L[78 .. -1]:`, then `M := M[...]:`), determine how many times `0.9995` occurs in `L` and record all matching positions.
4. **(4 pts)** Assign `A := {s}:` and extract the minimum and maximum values via `A[1];` and `A[-1];`.
5. **(4 pts)** Compute:
* `m := sum(evalf(sin(k)), k = 0 .. 1000);` followed by `evalf(m);`
* `m := mul(evalf(sin(k)), k = 0 .. 1000);`
Explain why `sum` returns a symbolic formula while `mul` evaluates immediately to `0.`.

## Section 6: McCarthy 91 Recursive Function & Discrete Plotting (15 pts)

Define the recursive function:

$$f(n) = \begin{cases} n - 10, & n > 100, \\ f(f(n + 11)), & \text{otherwise.} \end{cases}$$

1. **(5 pts)** Implement `f` using `piecewise` and evaluate `f(10)`.
2. **(5 pts)** Generate the sequence `seq(f(i), i = 1 .. 100);` and describe the pattern.
3. **(5 pts)** Build the list of coordinate pairs `L := [seq([i, f(i)], i = 1 .. 200)];` and visualize it with `plot(L);`.

<details>
<summary><strong>Instructor Answer Key (Summary)</strong></summary>

### Section 1

* `seq(101 - i, i = 1 .. 100);` $\to$ `100, 99, 98, ..., 2, 1`.

### Section 2 *(floating-point values shown at `Digits := 5`)*

1. `fsolve(x^2 + 4 = 0, complex);` $\to$ `-2.0000*I, 2.0000*I`; `solve(x^2 + 4 = 0);` $\to$ `2*I, -2*I`. Without `complex`, `fsolve` searches only for real roots and returns nothing (unevaluated/empty).
2. `fsolve(x^2 - 4 = 0, complex);` $\to$ `-2.0000, 2.0000`; `solve(x^2 - 4 = 0);` $\to$ `2, -2`.
3. `fsolve(x^5 - 3*x^2 + 42*x - 1 = 0);` $\to$ `0.023850` (unique real root).
* With `complex`: `-1.8073 - 1.9135*I, -1.8073 + 1.9135*I, 0.023850, 1.7954 - 1.6819*I, 1.7954 + 1.6819*I`.
* `solve(...)` returns five `RootOf(_Z^5 - 3*_Z^2 + 42*_Z - 1, index = k)` expressions ($k = 1, \dots, 5$) because general quintics cannot be expressed in radicals.
4. `fsolve(x^3 - 2*x^2 + 3*x - 4 = 0);` $\to$ `1.6506`; with `complex`: `0.17469 - 1.5469*I, 0.17469 + 1.5469*I, 1.6506`.
* `solve(...)` returns exact Cardano radical forms (real root $\frac{1}{3}(35+15\sqrt{6})^{1/3} - \frac{5}{3(35+15\sqrt{6})^{1/3}} + \frac{2}{3}$ plus two complex conjugates).
* **Trade-off & `Digits`:** `solve` seeks exact symbolic solutions (real and complex) but falls back to `RootOf` for degree $\ge 5$ (and some degree-4 or transcendental equations), whereas `fsolve` returns floating-point approximations whose precision is governed by `Digits` (yes, changing `Digits` changes the rounded decimal outputs of `fsolve`).

### Section 3

1. `{x = -1/5, y = 13/5, z = 3/5}`
2. `{x = 8/65, y = 5/13, z = 31/52}`
3. `{x = 5/2, y = 3, z = 4}`

### Section 4

1. `LPSolve(...)` with $x \ge 0, y \ge 0$ $\to$ `[9, [x = 8, y = 1, z = 20]]`; `eval(-3*x + 6*y + z = 2, [x = 8, y = 1, z = 20])` $\to$ `2 = 2`.
2. `LPSolve(...)` with $x \le 0, y \ge 0$ $\to$ `[-5, [x = -5, y = 0, z = -13]]`; `eval(-3*x + 6*y + z = 2, [x = -5, y = 0, z = -13])` $\to$ `2 = 2`.
*(Eliminating $z$ gives $x = 13y - 5$, so minimizing $x + y = 14y - 5$ over integers yields $y = 1$ for $x \ge 0$ and $y = 0$ for $x \le 0$.)*

### Section 5 *(with `Digits := 4`)*

1. `nops({s});` $\to$ `625` distinct rounded values; `nops(L);` $\to$ `1000`.
2. `member(0.9995, L, 'w');` $\to$ `true`, with `w = 77`.
3. Iterative slicing offsets: `77`, `+201` (index `278`), `+509` (index `787`), `+201` (index `988`), then `false` on the remaining tail $\implies$ **`0.9995` appears 4 times** (at $i \in \{77, 278, 787, 988\}$).
4. Because Maple stores numeric sets in sorted order, `A[1];` $\to$ `-1.000` and `A[-1];` $\to$ `1.000`.
5. `m := sum(evalf(sin(k)), k = 0 .. 1000);` returns the symbolic closed form $\frac{1}{2}\frac{\sin(1)\cos(1001)}{\cos(1)-1} - \frac{1}{2}\sin(1001) - \frac{1}{2}\frac{\sin(1)}{\cos(1)-1}$ (because `sum` evaluates its summand symbolically before plugging in bounds); `evalf(m);` $\to$ `0.8143` at `Digits := 4`. By contrast, `mul` evaluates terms explicitly over $k = 0, \dots, 1000$, immediately multiplying by $\sin(0) = 0.$ to yield `0.`.

### Section 6

1. `f := n -> piecewise(n > 100, n - 10, f(f(n + 11)));` $\implies$ `f(10);` $\to$ `91`.
2. `seq(f(i), i = 1 .. 100);` produces $100$ consecutive copies of `91`.
3. `plot(L);` plots a constant horizontal segment $y = 91$ for $1 \le x \le 101$, followed by the linear ramp $y = x - 10$ for $101 \le x \le 200$ (ending at $(200, 190)$).

</details>
