# Lab 01: Evaluation Levels, Data Types, Variable Swapping, Names & Functions

- **Source Worksheet:** `worksheets/lab01-evaluation-unapply-apply.mw`
- **Companion Script:** `scripts/lab01-evaluation-unapply-apply.mpl`
- **Course:** Maple Programming Lab (Instructor: Dr. Amir Hashemi, IUT)
- **Topics:** Assignment & evaluation levels (`eval`, `evaln`), expression types (`whattype`, `expand`, `factor`), common syntax/case-sensitivity pitfalls, variable swapping methods, valid Maple names (single quotes vs. backticks), and `unapply` / `apply`.

## Instructions
1. Read each question and predict Maple's output conceptually before running commands.
2. Start independent sections with `restart;` to avoid variable collisions across exercises.
3. Record exact Maple commands and outputs; for error-producing statements, explain *why* Maple rejects them and how to fix them.

## Section 1: Evaluation Levels & `evaln` (20 pts)

Consider the following sequence of Maple statements:
```maple
a := v;
b := a;
v := 5;
a; b; eval(b, 1); eval(b, 2);
v := b + 1;
a; b; eval(b, 1); eval(b, 2);
v := `b`;
a;
```

1. **(5 pts)** Trace the values of `a`, `b`, `eval(b, 1)`, and `eval(b, 2)` after `v := 5;` and again after `v := b + 1;`. What is the final value of `a`?
2. **(5 pts)** Run `eval(a, 1); eval(a, 2); eval(a, 3);` at the end of the sequence. Explain why `eval(a, 1)` differs from `eval(a, 2)`.
3. **(5 pts)** Use `eval` for substitution:
* Define $p = x^2 + 3x + 1$ and evaluate $p$ at $x = 2$.
* Define $q = xy + 3z + 2$ and evaluate $q$ at $x = 1, y = 2, z = 3$ in a single call.
4. **(5 pts)** Assign `i := 1;` and call `evaln(i);`. Explain what `evaln` does compared to ordinary evaluation.

## Section 2: Expression Structure, `whattype`, `expand`, and `factor` (10 pts)

1. Assign $p := (x - y + 1)^3$ and determine its top-level Maple data type using `whattype(p)`.
2. Assign `q := expand(p);` and determine `whattype(q)`.
3. Assign `r := factor(q);` and verify that the original factored form is recovered.
4. Briefly describe the roles of `whattype`, `expand`, and `factor`.

## Section 3: Syntax, Type, and Case-Sensitivity Triage (15 pts)

Start with a clean kernel (`restart;`) and predict the result (or error) of each group of commands, then verify in Maple:

1. `y := 3; x = 1; y := 3*x + 1; y;` — Why does `y` not evaluate to `4`?
2. `i^2 + 1;` vs. `I^2 + 1;` — Explain the difference between lowercase `i` and uppercase `I`.
3. `"3" + 3;` vs. `"3";` — Why does the first command raise an error?
4. `sin(Pi);` vs. `sin(pi);` — Explain why only one simplifies to `0`.

## Section 4: Compound Symbolic Expression Entry (10 pts)

Enter the following mathematical expression into Maple and assign it to `p`:

$$p := \frac{\dfrac{3x + 1}{x^2 - 1} - e^{x^y}}{\sqrt{\dfrac{x^3 + 4}{x^y + xy} + 13xy}}$$

*(Use `exp(1)` for $e$ and `^(1/2)` or `sqrt(...)` for the square root.)*

## Section 5: Swapping Two Variables (15 pts)

Suppose `a := 42;` and `b := 511;`.

1. **(3 pts)** Explain why executing `a := b; b := a;` fails to swap the values of `a` and `b`.
2. **(4 pts)** Swap `a` and `b` using a temporary variable `t`.
3. **(4 pts)** Swap `a` and `b` in one line using Maple's multiple (simultaneous) assignment.
4. **(4 pts)** Swap `a` and `b` without introducing any third variable, using only addition and subtraction.

## Section 6: Quoting & Valid Variable Names (15 pts)

Start with `restart;` and test the following statements. For each error, explain why it occurs and compare it with the working version:

1. `'toto' := 32;` vs. ``toto` := 3.3;`
2. `file name := 5;` vs. ``file name` := 6;` (then inspect ``file name`;`)

## Section 7: Creating & Calling Functions with `unapply` and `apply` (15 pts)

1. **(5 pts)** Assign $p := x^5 + 3x^4 - 12$, convert `p` into a univariate function `f` using `unapply`, and compute `f(2)`.
2. **(5 pts)** Assign $q := x^2 + y^3 + 1$, convert `q` into a bivariate function `g` using `unapply`, and compute `g(2, 3)`.
3. **(5 pts)** Explain what `apply(p, rest)` returns and evaluate `apply(sin, Pi)` and `apply(f, 2)`.

<details>
<summary><strong>Instructor Answer Key (Summary)</strong></summary>

### Section 1

* **After `v := 5;`:** `a` $\to$ `5`, `b` $\to$ `5`, `eval(b, 1)` $\to$ `v`, `eval(b, 2)` $\to$ `5` (because `b := a;` evaluated `a` to `v` at assignment time, so `b` points to `v`).
* **After `v := b + 1;`:** RHS evaluates `b` $\to$ `5`, so `v := 6`. Then `a` $\to$ `6`, `b` $\to$ `6`, `eval(b, 1)` $\to$ `v`, `eval(b, 2)` $\to$ `6`.
* **After `v := `b`;`:** Backticks quote a *name*, not delayed evaluation; ``b`` evaluates identically to `b` (`6`), so `v := 6` and final `a` is `6`. *(Note: using single quotes `v := 'b';` instead would create a circular reference `v -> b -> v` and trigger a recursion error upon evaluation.)*
* **`eval(a, 1); eval(a, 2); eval(a, 3);`:** Returns `v`, `6`, `6`. One level evaluates `a` to `v`; two or more levels follow `v` to `6`.
* **Substitutions:** `eval(p, x = 2)` $\to$ `11`; `eval(q, [x = 1, y = 2, z = 3])` $\to$ `13`.
* **`evaln(i)`:** Returns the unevaluated name `i` (an assignable object) rather than its assigned value `1`.

### Section 2

* `whattype(p)` $\to$ ``^`` (power expression).
* `q := expand(p)` $\to$ $x^3 - 3x^2y + 3x^2 + 3xy^2 - 6xy + 3x - y^3 + 3y^2 - 3y + 1$; `whattype(q)` $\to$ ``+`` (sum expression).
* `r := factor(q)` $\to$ $(x - y + 1)^3$.

### Section 3

* `x = 1;` constructs an equation rather than assigning `x`; therefore `y` remains `3*x + 1`.
* `i^2 + 1` $\to$ `i^2 + 1` (assuming `i` is unassigned; lowercase `i` is an ordinary symbol), whereas `I^2 + 1` $\to$ `0` because `I` is Maple's imaginary unit $\sqrt{-1}$.
* `"3" + 3` raises `Error, invalid terms in sum: 3` because `"3"` is a string, not a number; `"3"` alone echoes `"3"`.
* `sin(Pi)` $\to$ `0`, whereas `sin(pi)` remains unevaluated `sin(pi)` because Maple is case-sensitive (`Pi` is $\pi$; `pi` is an arbitrary symbol).

### Section 4

```maple
p := ((3*x + 1)/(x^2 - 1) - (exp(1))^(x^y)) / ((x^3 + 4)/(x^y + x*y) + 13*x*y)^(1/2);
```

### Section 5

* **Naive method:** `a := b;` overwrites `a` with `511` before `b := a;` runs, leaving both `a = 511` and `b = 511`.
* **Temporary variable:** `t := a; a := b; b := t;` $\to$ `a = 511`, `b = 42`.
* **Simultaneous assignment:** `a, b := b, a;` $\to$ `a = 511`, `b = 42`.
* **Arithmetic swap:** `a := a + b;` (`553`), `b := a - b;` (`42`), `a := a - b;` (`511`).

### Section 6

* `'toto' := 32;` raises `Error, illegal use of an object as a name` because single quotes (`'...'`) denote an unevaluated expression, not a valid LHS name. Using backticks (``toto` := 3.3;`) forms a valid Maple name and succeeds (`toto := 3.3`).
* `file name := 5;` raises `Error, illegal use of an object as a name` because the space is parsed as multiplication (`file * name := 5`). Wrapping in backticks (``file name` := 6;`) creates a single symbol containing a space; evaluating ``file name`;` returns `6`.

### Section 7

* `f := unapply(p, x);` $\to$ `x -> x^5 + 3*x^4 - 12`; `f(2)` $\to$ $32 + 48 - 12 = 68$.
* `g := unapply(q, x, y);` $\to$ `(x, y) -> x^2 + y^3 + 1`; `g(2, 3)` $\to$ $4 + 27 + 1 = 32$.
* `apply(p, rest)` constructs and evaluates `p(rest)`: `apply(sin, Pi)` $\to$ `0`, and `apply(f, 2)` $\to$ `68`.

</details>
