# Lab 13: Numerical Integration (Riemann Sums, Midpoint & Trapezoidal Rules) & Monte Carlo Estimation of $\pi$

- **Source Worksheet:** `worksheets/lab13-numerical-integration-monte-carlo-pi.mw`
- **Companion Script:** `scripts/lab13-numerical-integration-monte-carlo-pi.mpl`
- **Course:** Maple Programming Lab (Instructor: Dr. Amir Hashemi, IUT)
- **Topics:** Uniform interval partitioning (`seq`), numerical integration (`int(..., numeric)`), Left/Right Riemann sums, Midpoint and Trapezoidal rules (`add`, `evalf`), 2D geometric plotting (`plots`, `plottools[circle]`, `pointplot`, `display`), uniform random sampling (`stats[random, uniform]`), and Monte Carlo approximation of $\pi$.

## Instructions
1. Keep `partition` defined in the session before running `method1` through `method4`, and keep `randpoints` defined before running `rep` and `computipi`.
2. Compare the convergence speed of all four quadrature methods against Maple's numerical reference value for $\displaystyle \int_0^1 \frac{1}{x + 1}\,dx = \ln(2)$.
3. Run Section 2 inside the Maple Standard Worksheet GUI to view the unit-square/unit-circle overlays and random scatter plots.

## Section 1: Uniform Partitions & Numerical Quadrature Rules (55 pts)

### Part (a): Uniform Interval Partition (`partition`) (10 pts)
1. **(7 pts)** Write a procedure `partition(a, b, n)` using `seq` that returns the $(n + 1)$-point uniform partition of $[a, b]$:
   $$x_i = a + \frac{i(b - a)}{n} \qquad (i = 0, 1, \dots, n)$$
2. **(3 pts)** Test your procedure with `partition(1, 10, 3)`.

### Part (b): Four Quadrature Rules (`method1` – `method4`) (45 pts)
First compute the numerical reference value of the integral and define the integrand:
```maple
int(1/(x + 1), x = 0 .. 1, numeric);
f := x -> 1/(x + 1):
```
Using `partition(a, b, n)` and `deltax := (b - a)/n`, implement the following four procedures and evaluate each on `(0, 1, 2, f)`, `(0, 1, 20, f)`, and `(0, 1, 100, f)`:

1. **(10 pts) Left Riemann Sum (`method1`):**

$$\sum_{i=1}^{n} \Delta x \cdot f(L_i)$$


2. **(10 pts) Right Riemann Sum (`method2`):**

$$\sum_{i=2}^{n+1} \Delta x \cdot f(L_i)$$


3. **(10 pts) Midpoint Rule (`method3`):**

$$\sum_{i=1}^{n} \Delta x \cdot f\!\left(\frac{L_{i+1} + L_i}{2}\right)$$


4. **(10 pts) Trapezoidal Rule (`method4`):**

$$\sum_{i=1}^{n} \Delta x \cdot \frac{f(L_{i+1}) + f(L_i)}{2}$$


5. **(5 pts) Accuracy Comparison:** Compare the error at $n = 100$ across all four methods. Which two converge at $O(1/n)$ and which two converge at $O(1/n^2)$?

## Section 2: Geometric Visualization & Monte Carlo Estimation of $\pi$ (45 pts)

### Part (a): Unit Square & Unit Circle Overlay (10 pts)

Load `with(plottools):` and `with(plots):`, construct:

* `p1 := plot([[0, 0], [0, 1], [1, 1], [1, 0]]):`
* `c2 := circle([0, 0], 1):`

and display them together with `display(p1, c2);`.

### Part (b): Uniform Random Points & Scatter Visualization (`randpoints`, `rep`) (20 pts)

1. **(3 pts)** Load the statistics package with `with(stats);`.
2. **(9 pts)** Write a procedure `randpoints(n)` that draws `2*n` independent uniform samples on $[0, 1]$ via `L := [stats[random, uniform](2*n)];` and groups consecutive entries into `n` 2D points `[L[2*i - 1], L[2*i]]`. Test `randpoints(2)`.
3. **(8 pts)** Write a procedure `rep(n)` that overlays `p1`, `c2`, and `pointplot(randpoints(n))` using `display`. Run `rep(1000);`.

### Part (d): Monte Carlo Approximation of $\pi$ (`computipi`) (15 pts)

*(Note: Subsection lettering jumps directly from `b)` to `d)` in the source worksheet.)*

1. **(10 pts)** Write a procedure `computipi(n)` that generates `M := randpoints(n);`, counts how many points satisfy

$$(M_i)_1^2 + (M_i)_2^2 < 1,$$

and returns `evalf(4 * con / n)`.
2. **(5 pts)** Run `computipi(10000)` and explain geometrically why multiplying the hit fraction `con / n` by `4` estimates $\pi$.

<details>
<summary><strong>Instructor Answer Key (Summary)</strong></summary>

### Section 1

* **Part (a):** `partition(1, 10, 3)` $\to$ `[1, 4, 7, 10]`.
* **Part (b):** Reference integral `int(1/(x + 1), x = 0 .. 1, numeric);` $\to$ `0.6931471806` ($\ln 2$).

| Method | Rule | $n = 2$ | $n = 20$ | $n = 100$ | Error at $n = 100$ |
| --- | --- | --- | --- | --- | --- |
| `method1` | Left Riemann | `0.8333333333` | `0.7058033818` | `0.6956534305` | $+2.51 \times 10^{-3}$ |
| `method2` | Right Riemann | `0.5833333333` | `0.6808033818` | `0.6906534305` | $-2.49 \times 10^{-3}$ |
| `method3` | Midpoint | `0.6857142857` | `0.6930690982` | `0.6931440556` | $-3.13 \times 10^{-6}$ |
| `method4` | Trapezoidal | `0.7083333333` | `0.6933033818` | `0.6931534305` | $+6.25 \times 10^{-6}$ |

* **Convergence:** Because $f(x) = \frac{1}{x+1}$ is strictly decreasing and convex on $[0, 1]$, `method1` overestimates and `method2` underestimates at $O(1/n)$. Both `method3` and `method4` achieve $O(1/n^2)$ accuracy, with the Midpoint Rule having roughly half the error magnitude (and opposite sign) of the Trapezoidal Rule.

### Section 2

* **Part (a):** Renders the unit circle centered at $(0, 0)$ alongside the unit square $[0, 1] \times [0, 1]$ in the first quadrant.
* **Part (b):** `with(stats);` exports `[anova, describe, fit, importdata, random, statevalf, statplots, transform]`. `randpoints(2)` returns a list of 2 random coordinate pairs in $[0, 1]^2$, and `rep(1000);` plots 1000 random points inside the unit square superimposed on the unit circle.
* **Part (d):** A uniformly random point $(x, y) \in [0, 1]^2$ lies inside the quarter unit disk $x^2 + y^2 < 1$ with probability equal to the area ratio $\frac{\pi \cdot 1^2 / 4}{1 \times 1} = \frac{\pi}{4}$. Therefore $4 \cdot (\text{con}/n)$ is an unbiased estimator of $\pi$ (in the source worksheet run, `computipi(10000)` returned `3.131200000`, corresponding to `7828` hits out of `10000`).

</details>
