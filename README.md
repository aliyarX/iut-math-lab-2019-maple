# Mathematics Laboratory Course, Maple Solutions & Problem Archive (IUT)

<p align="center">
  <img src="assets/banner.png" alt="IUT Maple TA Course 2019 Banner" width="40%">
</p>

A structured archive of Maple worksheets, standalone `.mpl` scripts, and English problem sets from the undergraduate **Mathematics Laboratory** course at **Isfahan University of Technology (IUT)**.

## Course & Teaching Context

- **Role:** Teaching Assistant, Mathematics Laboratory Course, Isfahan University of Technology (IUT)
- **Term:** September 2019 – February 2020
- **Responsibilities:** Tutored undergraduate students in linear algebra, symbolic and numerical computation, combinatorics, and algorithmic problem-solving using Maple.
- **Course Instructor:** Prof. Amir Hashemi, Department of Mathematical Sciences, IUT — [Faculty Profile](https://people.iut.ac.ir/en/amirhashemi)
- **Maintainer:** Ali Yarahmadi
- **Environment:** Maple 17.0

## About the Problem Statements (Farsi to English via LLM)

The original laboratory handouts and exam sheets were distributed in **Persian (Farsi)**. To make this archive accessible, readable, and version-control friendly on GitHub:

1. **Original Worksheets (`https://raw.githubusercontent.com/aliyarX/iut-math-lab-2019-maple/main/worksheets/*.mw`):** The original Maple 17.0 `.mw` worksheets are preserved unmodified (XML intact, standardized filenames only).
2. **Extracted Scripts (`scripts/*.mpl`):** Executable plain-text Maple scripts were extracted from each worksheet so code can be inspected, diffed, and run directly from the command line without opening the Maple GUI.
3. **English Problem Sheets (`problems/*.md`):** Using AI assistance, the original Farsi exercises were reconstructed, translated into English, and formatted as clean Markdown (`.md`) problem sets complete with point rubrics, mathematical notation, edge-case checks, and summary answer keys.

## Repository Structure

```text
.
├── problems/     # English Markdown (.md) problem statements & answer keys (translated from Farsi)
├── scripts/      # Clean, runnable plain-text Maple (.mpl) scripts extracted from the worksheets
├── https://raw.githubusercontent.com/aliyarX/iut-math-lab-2019-maple/main/worksheets/   # Original unmodified Maple 17.0 (.mw) worksheets
├── .gitattributes
├── .gitignore
└── README.md
```

## Course Index

| Unit | Topics Covered | Problem (`.md`) | Script (`.mpl`) | Worksheet (`.mw`) |
| --- | --- | --- | --- | --- |
| **Lab 01** | Assignment & evaluation levels (`eval`, `evaln`), expression types (`whattype`, `expand`, `factor`), common syntax/case-sensitivity pitfalls, variable swapping methods, valid Maple names (single quotes vs. backticks), and `unapply` / `apply` | [md](problems/lab01-evaluation-unapply-apply.md) | [mpl](scripts/lab01-evaluation-unapply-apply.mpl) | [mw](https://raw.githubusercontent.com/aliyarX/iut-math-lab-2019-maple/main/worksheets/lab01-evaluation-unapply-apply.mw) |
| **Lab 02** | Arrow function definitions (`->`), multi-curve 2D plotting (`plot`), two-sided/infinite/one-sided limits (`limit`), recursive `piecewise` definitions, symbolic and higher-order differentiation (`diff`, `$`), and `Student[Calculus1][CurveAnalysisTutor]` | [md](problems/lab02-functions-limits-differentiation.md) | [mpl](scripts/lab02-functions-limits-differentiation.mpl) | [mw](https://raw.githubusercontent.com/aliyarX/iut-math-lab-2019-maple/main/worksheets/lab02-functions-limits-differentiation.mw) |
| **Lab 03** | Sequences (`seq`), symbolic vs. numeric root finding (`solve`, `fsolve`, `complex`, `RootOf`, `Digits`), linear systems, integer linear programming (`Optimization[LPSolve]`), list/set operations (`nops`, `member`, slicing, `sum`, `mul`), and the McCarthy 91 recursive function (`piecewise`, discrete `plot`) | [md](problems/lab03-solve-optimization-sequences.md) | [mpl](scripts/lab03-solve-optimization-sequences.mpl) | [mw](https://raw.githubusercontent.com/aliyarX/iut-math-lab-2019-maple/main/worksheets/lab03-solve-optimization-sequences.mw) |
| **Lab 04** | `for ... from ... to ... do ... od` loops, indexed recurrence sequences, nested loops and set construction (`NULL`), `for ... in ...` string iteration, `member`, `cat`, modular wrap-around (`mod`, `if ... then ... else ... fi`), and Caesar cipher encryption/decryption | [md](problems/lab04-loops-strings-caesar-cipher.md) | [mpl](scripts/lab04-loops-strings-caesar-cipher.mpl) | [mw](https://raw.githubusercontent.com/aliyarX/iut-math-lab-2019-maple/main/worksheets/lab04-loops-strings-caesar-cipher.mw) |
| **Lab 05** | `while ... do ... od` loops, geometric series and Taylor approximation of $e$ (`Digits`, `evalf`, `sum`), Legendre polynomials via Rodrigues' formula and recursive `piecewise` relations, base-10 digit extraction (`irem`), sum-of-cubes Armstrong numbers, and integer partitions (`combinat`, recursive `proc`) | [md](problems/lab05-while-loops-legendre-partitions.md) | [mpl](scripts/lab05-while-loops-legendre-partitions.mpl) | [mw](https://raw.githubusercontent.com/aliyarX/iut-math-lab-2019-maple/main/worksheets/lab05-while-loops-legendre-partitions.mw) |
| **Lab 06** | Maple procedures (`proc ... end`), `local` variable declarations and implicit-local warnings, `piecewise` Fibonacci sequence and threshold search, proper divisors (`irem`, `add`, `nops`), perfect number predicates, list interleaving / riffle shuffles (`type(..., even)`, list slicing), random iteration (`RandomTools[Generate]`), and typed recursive procedures (`::nonnegint`) | [md](problems/lab06-procedures-perfect-numbers-shuffle-gcd.md) | [mpl](scripts/lab06-procedures-perfect-numbers-shuffle-gcd.mpl) | [mw](https://raw.githubusercontent.com/aliyarX/iut-math-lab-2019-maple/main/worksheets/lab06-procedures-perfect-numbers-shuffle-gcd.mw) |
| **Lab 07** | Procedures with explicit `local` variables, negative-step `seq`, descriptive statistics (mean & population standard deviation, `Digits`), 3rd-order linear recurrences, higher-order derivatives with `D[1$k]`, Maclaurin polynomials, proper divisors, perfect numbers, and primality testing with `ERROR` validation | [md](problems/lab07-procedures-statistics-taylor-primality.md) | [mpl](scripts/lab07-procedures-statistics-taylor-primality.mpl) | [mw](https://raw.githubusercontent.com/aliyarX/iut-math-lab-2019-maple/main/worksheets/lab07-procedures-statistics-taylor-primality.mw) |
| **Midterm** | Iterative 3rd-order recurrences & threshold search, `while` loops with flag control (`irem`), perfect-cube predicates (`iroot`), base-10 digit extraction & monotonic-digit counting, univariate polynomial coefficient/degree extraction (`indets`, `degree`, `coeff`, `ERROR`), and element-wise addition of variable-length lists with zero-padding (`op`, `$`) | [md](problems/midterm-recurrences-number-theory-polynomials.md) | [mpl](scripts/midterm-recurrences-number-theory-polynomials.mpl) | [mw](https://raw.githubusercontent.com/aliyarX/iut-math-lab-2019-maple/main/worksheets/midterm-recurrences-number-theory-polynomials.mw) |
| **Lab 08** | 2D `Array` initialization & `copy` semantics, typed procedure parameters (`::posint`, `::numeric`, `::Array`), `rand`, `interface(rtablesize = infinity)`, zero-padded boundary handling (`ArrayNumElems`), synchronous cellular automaton state transitions, tile rendering (`plots`, `plottools[rectangle]`, `display`), and frame-by-frame animation (`insequence = true`) | [md](problems/lab08-forest-fire-cellular-automaton.md) | [mpl](scripts/lab08-forest-fire-cellular-automaton.mpl) | [mw](https://raw.githubusercontent.com/aliyarX/iut-math-lab-2019-maple/main/worksheets/lab08-forest-fire-cellular-automaton.mw) |
| **Lab 09** | `LinearAlgebra` (`Matrix`, `IdentityMatrix`, `Determinant`, `MinimalPolynomial`, `CharacteristicMatrix`, `GaussianElimination`, `ReducedRowEchelonForm`, `RowOperation`), `inplace = true` mutation vs. `copy`, extracting matrix dimensions with `op(1, B)`, implementing Gaussian elimination with partial row-swap pivoting, and computing minimal polynomials via matrix powers and linear systems (`solve`, `subs`) | [md](problems/lab09-linear-algebra-gaussian-elimination-minimal-polynomial.md) | [mpl](scripts/lab09-linear-algebra-gaussian-elimination-minimal-polynomial.mpl) | [mw](https://raw.githubusercontent.com/aliyarX/iut-math-lab-2019-maple/main/worksheets/lab09-linear-algebra-gaussian-elimination-minimal-polynomial.mw) |
| **Lab 10** | Matrix traversal, custom row addition & swap, matrix flattening, last nonzero row, Gauss-Jordan elimination, tridiagonal matrices | [md](problems/lab10-matrix-operations-gauss-jordan-tridiagonal.md) | [mpl](scripts/lab10-matrix-operations-gauss-jordan-tridiagonal.mpl) | [mw](https://raw.githubusercontent.com/aliyarX/iut-math-lab-2019-maple/main/worksheets/lab10-matrix-operations-gauss-jordan-tridiagonal.mw) |
| **Lab 11** | 2D graphics with `plottools` & `plots`, concentric circles, cyclic color indexing, random RGB colors | [md](problems/lab11-plots-concentric-circles-rgb.md) | [mpl](scripts/lab11-plots-concentric-circles-rgb.mpl) | [mw](https://raw.githubusercontent.com/aliyarX/iut-math-lab-2019-maple/main/worksheets/lab11-plots-concentric-circles-rgb.mw) |
| **Lab 12** | Stirling numbers of the second kind, Bell numbers, explicit set partitions, generating functions (`taylor`), integer partitions | [md](problems/lab12-stirling-bell-set-and-integer-partitions.md) | [mpl](scripts/lab12-stirling-bell-set-and-integer-partitions.mpl) | [mw](https://raw.githubusercontent.com/aliyarX/iut-math-lab-2019-maple/main/worksheets/lab12-stirling-bell-set-and-integer-partitions.mw) |
| **Lab 13** | Uniform partitions, Left/Right Riemann sums, Midpoint & Trapezoidal rules, geometric overlays, Monte Carlo estimation of $\pi$ | [md](problems/lab13-numerical-integration-monte-carlo-pi.md) | [mpl](scripts/lab13-numerical-integration-monte-carlo-pi.mpl) | [mw](https://raw.githubusercontent.com/aliyarX/iut-math-lab-2019-maple/main/worksheets/lab13-numerical-integration-monte-carlo-pi.mw) |
| **Lab 14** | Linear independence (`solve`), span dimension, RREF matrix rank, binary/decimal conversion, Ackermann function, sums of cubes, primes & perfect powers | [md](problems/lab14-linear-independence-binary-ackermann-number-theory.md) | [mpl](scripts/lab14-linear-independence-binary-ackermann-number-theory.mpl) | [mw](https://raw.githubusercontent.com/aliyarX/iut-math-lab-2019-maple/main/worksheets/lab14-linear-independence-binary-ackermann-number-theory.mw) |
| **Final** | `Array` index bounds, $p$-adic valuation & prime factorization, minor submatrices, recursive cofactor determinant, row ops, nested-list aggregations, integer partitions | [md](problems/final-arrays-factorization-determinant-nested-lists.md) | [mpl](scripts/final-arrays-factorization-determinant-nested-lists.mpl) | [mw](https://raw.githubusercontent.com/aliyarX/iut-math-lab-2019-maple/main/worksheets/final-arrays-factorization-determinant-nested-lists.mw) |

## How to Run

### Option 1: Maple Standard Worksheet (GUI)

Open any `.mw` file in `https://raw.githubusercontent.com/aliyarX/iut-math-lab-2019-maple/main/worksheets/` with Maple 17 or newer and execute the worksheet (`Edit -> Execute -> Worksheet`). This is recommended for plotting labs (such as Lab 11 and Lab 13).

### Option 2: Maple Command-Line Interface (CLI)

Run any plain-text `.mpl` script directly:

```bash
# Linux / macOS
maple scripts/lab10-matrix-operations-gauss-jordan-tridiagonal.mpl

# Windows (Maple CLI)
cmaple.exe scripts\lab10-matrix-operations-gauss-jordan-tridiagonal.mpl
```

Or load a script inside an interactive Maple session:

```maple
read "scripts/lab10-matrix-operations-gauss-jordan-tridiagonal.mpl";
```

## Notes on Original Artifacts

* Original `.mw` files reflect authentic coursework written in Maple 17.0. Minor pedagogical quirks or edge cases (e.g., implicit local variables, non-square matrix bounds, or session-dependent calls) are documented in each unit's Markdown answer key.
* Where a standalone `.mpl` script needed a minor hygiene fix to run cleanly after `restart;` (such as declaring an implicit loop variable or fixing a self-recursive procedure name in the Final Exam), the change is explicitly noted in comments while leaving the original `.mw` untouched.

## Directory Tree

```text
iut-math-lab-maple/
├── .gitattributes
├── .gitignore
├── README.md
├── problems/
│   ├── lab01-evaluation-unapply-apply.md
│   ├── ...
│   ├── lab14-linear-independence-binary-ackermann-number-theory.md
│   ├── midterm-recurrences-number-theory-polynomials.md
│   └── final-arrays-factorization-determinant-nested-lists.md
├── scripts/
│   ├── lab01-evaluation-unapply-apply.mpl
│   ├── ...
│   ├── lab14-linear-independence-binary-ackermann-number-theory.mpl
│   ├── midterm-recurrences-number-theory-polynomials.mpl
│   └── final-arrays-factorization-determinant-nested-lists.mpl
└── https://raw.githubusercontent.com/aliyarX/iut-math-lab-2019-maple/main/worksheets/
    ├── lab01-evaluation-unapply-apply.mw
    ├── ...
    ├── lab14-linear-independence-binary-ackermann-number-theory.mw
    ├── midterm-recurrences-number-theory-polynomials.mw
    └── final-arrays-factorization-determinant-nested-lists.mw
```
