# Lab 02: Functions, Plotting, Limits, Recursive Sequences & Differentiation

- **Source Worksheet:** `worksheets/lab02-functions-limits-differentiation.mw`
- **Companion Script:** `scripts/lab02-functions-limits-differentiation.mpl`
- **Course:** Maple Programming Lab (Instructor: Dr. Amir Hashemi, IUT)
- **Topics:** Arrow function definitions (`->`), multi-curve 2D plotting (`plot`), two-sided/infinite/one-sided limits (`limit`), recursive `piecewise` definitions, symbolic and higher-order differentiation (`diff`, `$`), and `Student[Calculus1][CurveAnalysisTutor]`.

## Instructions
1. Work out each limit, derivative, and early sequence term conceptually before running Maple.
2. Begin independent sections with `restart;` so function names such as `f` do not collide across exercises.
3. Record exact Maple commands and outputs. For GUI-only tutors (Section 5), run inside the Maple Standard Worksheet interface.

## Section 1: Defining & Plotting Functions (15 pts)

1. **(5 pts)** Define the function $f(x) = 2x - \dfrac{x}{3x + 3}$ using Maple's arrow (`->`) notation.
2. **(5 pts)** Define the function $g(x) = \dfrac{x}{\sqrt{x^2 + 1}}$ using arrow notation.
3. **(5 pts)** Plot both $f(x)$ and $g(x)$ on the same axes over the interval $x \in [0, 3]$ in a single `plot` call.

## Section 2: Symbolic, Infinite & One-Sided Limits (30 pts)

Evaluate each of the following limits in Maple using `limit`:

1. **(5 pts)** $\displaystyle \lim_{x \to 3} \frac{x^2 - 9}{x^2 - 3x}$
2. **(5 pts)** $\displaystyle \lim_{x \to 0} \frac{\cos(x) - 1}{e^x - 1}$
3. **(5 pts)** $\displaystyle \lim_{x \to -\infty} x e^{-x^2}$
4. **(5 pts)** $\displaystyle \lim_{x \to 0} \frac{\tan(2x)}{\sin(x)}$
5. **(5 pts)** $\displaystyle \lim_{x \to 0^+} x^{(x^2)}$
6. **(5 pts)** $\displaystyle \lim_{x \to 0^+} x^{(x^x)}$ *(Compare this result with Question 5 and explain why the two limits differ.)*

## Section 3: Recursive Sequence via `piecewise` (20 pts)

Define the recursive sequence $a(n)$ as a Maple function using `piecewise`:

$$a(n) = \begin{cases} 1, & n = 0, \\ 5, & n = 1, \\ 3, & n = 2, \\ 3a(n-1) - a(n-2) + a(n-3), & \text{otherwise.} \end{cases}$$

1. **(10 pts)** Implement `a := n -> piecewise(...)` in Maple.
2. **(10 pts)** Compute the exact value of `a(20)`.

## Section 4: First & Higher-Order Differentiation (20 pts)

Use Maple's `diff` command to compute each derivative:

1. **(5 pts)** $\dfrac{d}{dx} \ln(\cos(x))$
2. **(5 pts)** $\dfrac{d}{dx} \ln(\sec(x) + \tan(x))$ *(Bonus check: apply `simplify` to Maple's unsimplified output.)*
3. **(10 pts)** $\dfrac{d^{101}}{dx^{101}} \left(e^{2x}\right)$ using Maple's sequence operator `$`.

## Section 5: Curve Analysis with `Student[Calculus1]` (15 pts)

Define the function:

$$f(x) = e^{x\cos(x)} + x$$

1. **(15 pts)** Launch Maple's interactive Curve Analysis Tutor via `Student[Calculus1][CurveAnalysisTutor]()` to inspect the behavior, critical points, and concavity of $f(x)$.

*(Note: Source XML was truncated inside the Plot output of 5(a); verify whether additional subparts exist in the original `.mw` file.)*

<details>
<summary><strong>Instructor Answer Key (Summary)</strong></summary>

### Section 1
- `f := x -> 2*x - x/(3*x + 3);` (note: $f(0) = 0$, $f(3) = 5.75$).
- `g := x -> x/sqrt(x^2 + 1);` (note: $g(0) = 0$, $g(3) = 3/\sqrt{10} \approx 0.9487$).
- `plot({f(x), g(x)}, x = 0 .. 3);` displays both curves on $[0, 3]$ (with $f$ rising nearly linearly to $5.75$ and $g$ flattening toward $1$).

### Section 2
1. `limit((x^2 - 9)/(x^2 - 3*x), x = 3);` $\to$ `2` *(factors to $\frac{x+3}{x}$ for $x \neq 3$)*.
2. `limit((cos(x) - 1)/(exp(x) - 1), x = 0);` $\to$ `0` *(since $\cos(x)-1 \sim -x^2/2$ and $e^x-1 \sim x$)*.
3. `limit(x*exp(-x^2), x = -infinity);` $\to$ `0` *($e^{-x^2}$ decays faster than $|x|$ grows as $x \to -\infty$)*.
4. `limit(tan(2*x)/sin(x), x = 0);` $\to$ `2`.
5. `limit(x^(x^2), x = 0, right);` $\to$ `1` *(since $x^2 \ln x \to 0$ as $x \to 0^+$, so $e^{x^2\ln x} \to e^0 = 1$)*.
6. `limit(x^(x^x), x = 0, right);` $\to$ `0` *(since $x^x \to 1$ as $x \to 0^+$, so $x^{(x^x)} \to 0^1 = 0$)*.

### Section 3
- `a := n -> piecewise(n = 0, 1, n = 1, 5, n = 2, 3, 3*a(n - 1) - a(n - 2) + a(n - 3));`
- `a(20);` $\to$ `210172289`.
- *(Note: Early terms are $a(0..6) = 1, 5, 3, 5, 17, 49, 135$. Because this arrow function does not use `option remember`, larger values of $n$ grow exponentially slow unless rewritten as a `proc` with `option remember` or solved via `rsolve`.)*

### Section 4
1. `diff(log(cos(x)), x);` $\to$ $-\dfrac{\sin(x)}{\cos(x)}$.
2. `diff(log(sec(x) + tan(x)), x);` $\to$ $\dfrac{\sec(x)\tan(x) + 1 + \tan(x)^2}{\sec(x) + \tan(x)}$ *(simplifies to $\sec(x)$ since $1 + \tan^2 x = \sec^2 x$)*.
3. `diff(exp(2*x), [x$101]);` $\to$ $2535301200456458802993406410752\, e^{2x}$ (i.e., $2^{101} e^{2x}$).

### Section 5
- `f := x -> exp(x*cos(x)) + x;`
- `Student[Calculus1][CurveAnalysisTutor]();` launches the interactive tutor and returns the annotated curve-analysis plot upon closing.

</details>
