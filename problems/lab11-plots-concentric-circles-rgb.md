# Lab 11: 2D Graphics with `plottools` & `plots` — Concentric Circles & RGB Colors

- **Source Worksheet:** `worksheets/lab11-plots-concentric-circles-rgb.mw`
- **Companion Script:** `scripts/lab11-plots-concentric-circles-rgb.mpl`
- **Course:** Maple Programming Lab (Instructor: Dr. Amir Hashemi, IUT)
- **Topics:** `plottools[circle]`, `plots[display]`, accumulating plot structures in an expression sequence (`NULL`), cyclic color indexing with `mod`, hiding axes (`axes = none`), and generating random RGB colors via `COLOR(RGB, ...)` and `rand()/10^12`.

## Instructions
1. Load both `plottools` and `plots` before running any drawing commands.
2. Run inside the Maple Standard Worksheet GUI to inspect the rendered 2D figures.
3. Pay attention to Maple's 1-based list indexing when mapping `i mod 3` onto a color list.

## Section 1: Drawing & Coloring Concentric Circles (Partial — Parts a–c)

### Part (a): Single Unit Circle
1. Load the packages `with(plottools):` and `with(plots):`.
2. Construct a blue unit circle centered at the origin:
   c1 := circle([0, 0], 1, color = blue):
3. Render it with `display(c1)`.

### Part (b): 30 Concentric Circles with Cyclic Colors

1. Initialize `L := NULL:` and a 3-color palette `M := [blue, red, green]:`.
2. Write a `for i from 1 to 30` loop that constructs a circle of radius `i` centered at `[0, 0]` with `color = M[(i mod 3) + 1]` and `axes = none`, appending each plot structure `c` to `L`.
3. Render the combined figure with `display(L, axes = none)`.
4. *(Check)* Which color is assigned to the innermost circle ($r = 1$), the second circle ($r = 2$), and the third circle ($r = 3$)?

### Part (c): 30 Concentric Circles with Random RGB Colors

1. Repeat Part (b) without the fixed palette `M`, assigning each circle a random RGB color using:

```maple
color = COLOR(RGB, rand()/10^12, rand()/10^12, rand()/10^12)
```

2. Render all 30 circles with `display(L, axes = none)`.
3. *(Conceptual check)* Why is `rand()` divided by `10^12`?

<details>
<summary><strong>Instructor Answer Key (Summary)</strong></summary>

### Section 1

* **Part (a):** Displays a single blue circle of radius $1$ centered at $(0, 0)$ with default coordinate axes.
* **Part (b):** Displays 30 concentric circles of radii $1, 2, \dots, 30$ with no axes. Because `M := [blue, red, green]`, evaluating `(i mod 3) + 1` gives:
* $r = 1 \implies (1 \bmod 3) + 1 = 2 \implies$ `red`
* $r = 2 \implies (2 \bmod 3) + 1 = 3 \implies$ `green`
* $r = 3 \implies (3 \bmod 3) + 1 = 1 \implies$ `blue`
* The pattern repeats `red, green, blue` outward for 10 full cycles (30 circles total).
* **Part (c):** Calling `rand()` with no arguments returns a random 12-digit non-negative integer in $[0, 10^{12} - 1]$. Dividing by `10^12` normalizes each channel into $[0, 1)$, matching the unit interval expected by `COLOR(RGB, r, g, b)` so every circle receives an independent random color.

</details>
