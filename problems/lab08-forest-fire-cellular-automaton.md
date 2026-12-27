# Lab 08: 2D Forest-Fire Cellular Automaton, Arrays & Animated Plots

- **Source Worksheet:** `worksheets/lab08-forest-fire-cellular-automaton.mw`
- **Companion Script:** `scripts/lab08-forest-fire-cellular-automaton.mpl`
- **Course:** Maple Programming Lab (Instructor: Dr. Amir Hashemi, IUT)
- **Topics:** 2D `Array` initialization & `copy` semantics, typed procedure parameters (`::posint`, `::numeric`, `::Array`), `rand`, `interface(rtablesize = infinity)`, zero-padded boundary handling (`ArrayNumElems`), synchronous cellular automaton state transitions, tile rendering (`plots`, `plottools[rectangle]`, `display`), and frame-by-frame animation (`insequence = true`).

## Instructions
1. Read the four-state encoding below before implementing the simulation procedures:
   - `0` — Empty cell (`white`)
   - `1` — Healthy tree (`green`)
   - `2` — Burned / ash cell (`grey`)
   - `3` — Burning tree (`red`)
2. Keep all procedures (`init`, `firecheck`, `putfire`, `newconfig`, `des`, `Display`, `animation`) in the same session since later procedures call earlier ones.
3. For Sections 6–8, run inside the Maple Standard Worksheet GUI to view the rendered color grids and animation playback.

## Section 1: Random Forest Grid Initialization (`init`) (15 pts)

Write a typed procedure `init(n::posint, p::numeric)` that creates an $n \times n$ Maple `Array` filled with `0`s and then iterates over all $(i, j) \in \{1, \dots, n\}^2$:
- Draw `rando := rand(1 .. 100)() / 100`.
- Set `T[i, j] := 1` if `rando <= p`, and `T[i, j] := 0` otherwise.
- Return `T`.

## Section 2: Neighbor Fire Detection with Padded Borders (`firecheck`) (15 pts)

Write a procedure `firecheck(T, r, c)` that checks whether any of the four orthogonal (von Neumann) neighbors of cell `(r, c)` in the square `Array` `T` is currently burning (state `3`):
1. Recover `n := sqrt(ArrayNumElems(T))`.
2. Create a zero-padded $(n + 2) \times (n + 2)$ array `Texpand` and copy `T[i - 1, j - 1]` into `Texpand[i, j]` for $i, j \in \{2, \dots, n + 1\}$.
3. Check the four neighbors of `(r + 1, c + 1)` in `Texpand`: `(r + 2, c + 1)`, `(r, c + 1)`, `(r + 1, c + 2)`, and `(r + 1, c)`. Return `true` if any equals `3`, else `false`.
4. *(Conceptual check)* Why does embedding `T` inside `Texpand` simplify boundary handling at rows $1, n$ and columns $1, n$?

## Section 3: Full Array Display & Sample Grid Generation (10 pts)

1. Run `interface(rtablesize = infinity);` so Maple prints matrices/arrays larger than $10 \times 10$ without truncation.
2. Generate a $10 \times 10$ test forest with tree density $p = 0.6$ by assigning `A := init(10, 0.6)`.

## Section 4: Igniting a Cell Without Mutating the Original Grid (`putfire`) (10 pts)

1. Write a procedure `putfire(T, r, c)` that copies `T` via `B := copy(T);`, sets `B[r, c] := 3;`, and returns `B`.
2. Verify by running `A;` followed by `putfire(A, 3, 5);`. Explain why `copy(T)` is required instead of `B := T`.

## Section 5: Synchronous Cellular Automaton Update (`newconfig`) (15 pts)

Write a procedure `newconfig(T)` that computes the next time step `B` from the current grid `T` using `B := copy(T);` and `n := sqrt(ArrayNumElems(T));`:
- If `firecheck(T, i, j)` is `true` and `B[i, j] = 1`, set `B[i, j] := 3` (ignition).
- If `T[i, j] = 3`, set `B[i, j] := 2` (burning $\to$ ash).
- If `T[i, j] = 2`, set `B[i, j] := 0` (ash $\to$ empty).

Explain why evaluating `firecheck` and state conditions against `T` while writing to `B` is essential for synchronous updates.

## Section 6: Single-Tile Graphics Primitive (`des`) (10 pts)

1. Load the packages `plots`, `geometry`, and `plottools`.
2. Write `des(l::posint, c::posint, col)` returning `rectangle([l, c], [l + 1, c + 1], color = col)`.
3. Render a $2 \times 2$ color-legend test grid using:
   ```maple
   display([des(1, 1, red), des(2, 1, green), des(1, 2, grey), des(2, 2, white)], axes = none);

## Section 7: Full Forest Renderer (`Display`) (10 pts)

1. Write `Display(T::Array)` that loops over all cells `(i, j)` of `T`, maps each state (`0 -> white`, `1 -> green`, `2 -> grey`, `3 -> red`) to `des(i, j, ...)`, and displays the assembled list with `scaling = constrained, axes = none`.
2. Inspect `A;` and `Display(A)`, then ignite the center via `A := putfire(A, 5, 5)` and call `Display(A)` again.

## Section 8: Multi-Step Forest-Fire Animation (`animation`) (15 pts)

1. Write `animation(n::posint, nb::posint, p::numeric)` that:
* Initializes `config := init(n, p)` and appends `Display(config)` to `anime`.
* Ignites the center cell at `(floor((n + 1)/2), floor((n + 1)/2))` using `putfire` and appends `Display(config)`.
* Loops `nb` times, updating `config := newconfig(config)` and appending each frame `Display(config)`.
* Renders the animation via `display([anime], insequence = true, scaling = constrained)`.


2. Run `animation(15, 40, 0.65);` and state how many total frames the animation contains.

<details>
<summary><strong>Instructor Answer Key (Summary)</strong></summary>
### Section 1

* `init(n, p)` returns an $n \times n$ `Array` of `0`s and `1`s where each cell independently takes value `1` with probability $\lfloor 100p \rfloor / 100$ (exactly $p$ for two-decimal probabilities like `0.6` or `0.65`).

### Section 2

* Embedding `T` inside an $(n + 2) \times (n + 2)$ array padded with `0`s shifts index `(r, c)` to `(r + 1, c + 1)` so all four neighbor lookups (`r + 2`, `r`, `c + 2`, `c`) remain strictly within `1 .. n + 2` without separate edge-case `if` checks.

### Section 3

* `interface(rtablesize = infinity);` returns the previous setting (`10`) and disables compact rtable elision for subsequent outputs.
* `A := init(10, 0.6)` returns a random $10 \times 10$ binary `Array` (output varies across runs unless `randomize(seed)` is set).

### Section 4

* Maple `Array`s are mutable rtables passed by reference. Writing `B := T` makes `B` an alias for `T`, so `B[r, c] := 3` would mutate `A` in-place. Using `B := copy(T)` allocates an independent copy, leaving `A` unchanged until explicitly reassigned (`A := putfire(A, 5, 5)`).

### Section 5

* Reading neighbor states from `T` (`firecheck(T, i, j)`) and writing transitions to `B` guarantees **synchronous** updating: a tree ignited during step $t$ cannot immediately ignite its own neighbors within the same step $t$, and a burning tree turning to `2` does not prevent its neighbors from detecting its fire during step $t$.

### Section 6

* `display([des(1, 1, red), des(2, 1, green), des(1, 2, grey), des(2, 2, white)], axes = none);` displays a $2 \times 2$ square composed of red (bottom-left), green (bottom-right), grey (top-left), and white (top-right) unit tiles.

### Section 7

* `Display(A)` renders the $10 \times 10$ forest with green trees (`1`) and white empty cells (`0`); after `A := putfire(A, 5, 5)`, the cell at `(5, 5)` appears red (`3`).

### Section 8

* For `n = 15`, `floor((15 + 1)/2) = 8`, so fire starts at cell `(8, 8)`.
* `animation(15, 40, 0.65);` generates **`42` frames** in total (`1` initial grid + `1` ignition frame + `40` `newconfig` evolution frames). At density $p = 0.65$ (above the 2D site-percolation threshold $p_c \approx 0.5927$), the fire typically propagates across a large connected cluster before burning out.

</details>
