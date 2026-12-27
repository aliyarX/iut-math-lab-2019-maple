<p align="center">
  <img src="assets/banner.png" alt="IUT Maple TA Course 2019 Banner" width="40%">
</p>

# Mathematics Laboratory Course — Maple Solutions & Problem Archive (IUT)

A structured archive of Maple worksheets, standalone `.mpl` scripts, and English problem sets from the undergraduate **Mathematics Laboratory** course at **Isfahan University of Technology (IUT)**.

## Course & Teaching Context

- **Role:** Teaching Assistant, Mathematics Laboratory Course, Isfahan University of Technology (IUT)
- **Term:** September 2019 – February 2020
- **Responsibilities:** Tutored undergraduate students in linear algebra, symbolic and numerical computation, combinatorics, and algorithmic problem-solving using Maple.
- **Course Instructor:** Prof. Amir Hashemi, Department of Mathematical Sciences, IUT — [Faculty Profile](https://people.iut.ac.ir/en/amirhashemi)
- **Maintainer:** Ali Yarahmadi
- **Environment:** Maple 17.0

## About the Problem Statements (Farsi to English via AI)

The original laboratory handouts and exam sheets were distributed in **Persian (Farsi)**. To make this archive accessible, readable, and version-control friendly on GitHub:

1. **Original Worksheets (`worksheets/*.mw`):** The original Maple 17.0 `.mw` worksheets are preserved unmodified (XML intact, standardized filenames only).
2. **Extracted Scripts (`scripts/*.mpl`):** Executable plain-text Maple scripts were extracted from each worksheet so code can be inspected, diffed, and run directly from the command line without opening the Maple GUI.
3. **English Problem Sheets (`problems/*.md`):** Using AI assistance, the original Farsi exercises were reconstructed, translated into English, and formatted as clean Markdown (`.md`) problem sets complete with point rubrics, mathematical notation, edge-case checks, and summary answer keys.

---

## Course Index

| Unit | Topics Covered | Problem (`.md`) | Script (`.mpl`) | Worksheet (`.mw`) |
| :--- | :--- | :---: | :---: | :---: |
| **Lab 01** | *(...)* | [md](problems/lab01-<slug>.md) | [mpl](scripts/lab01-<slug>.mpl) | [mw](worksheets/lab01-<slug>.mw) |
| **Lab 02** | *(...)* | [md](problems/lab02-<slug>.md) | [mpl](scripts/lab02-<slug>.mpl) | [mw](worksheets/lab02-<slug>.mw) |
| **Lab 03** | *(...)* | [md](problems/lab03-<slug>.md) | [mpl](scripts/lab03-<slug>.mpl) | [mw](worksheets/lab03-<slug>.mw) |
| **Lab 04** | *(...)* | [md](problems/lab04-<slug>.md) | [mpl](scripts/lab04-<slug>.mpl) | [mw](worksheets/lab04-<slug>.mw) |
| **Lab 05** | *(...)* | [md](problems/lab05-<slug>.md) | [mpl](scripts/lab05-<slug>.mpl) | [mw](worksheets/lab05-<slug>.mw) |
| **Lab 06** | *(...)* | [md](problems/lab06-<slug>.md) | [mpl](scripts/lab06-<slug>.mpl) | [mw](worksheets/lab06-<slug>.mw) |
| **Lab 07** | *(...)* | [md](problems/lab07-<slug>.md) | [mpl](scripts/lab07-<slug>.mpl) | [mw](worksheets/lab07-<slug>.mw) |
| **Lab 08** | *(...)* | [md](problems/lab08-<slug>.md) | [mpl](scripts/lab08-<slug>.mpl) | [mw](worksheets/lab08-<slug>.mw) |
| **Lab 09** | *(...)* | [md](problems/lab09-<slug>.md) | [mpl](scripts/lab09-<slug>.mpl) | [mw](worksheets/lab09-<slug>.mw) |
| **Lab 10** | `LinearAlgebra` traversal, first/last nonzero column entries, custom row addition & swap, matrix flattening, last nonzero row, Gauss-Jordan elimination, tridiagonal matrices | [md](problems/lab10-matrix-operations-gauss-jordan-tridiagonal.md) | [mpl](scripts/lab10-matrix-operations-gauss-jordan-tridiagonal.mpl) | [mw](worksheets/lab10-matrix-operations-gauss-jordan-tridiagonal.mw) |
| **Lab 11** | `plottools[circle]`, `plots[display]`, concentric circles, cyclic color indexing (`mod`), random RGB colors (`rand()/10^12`) *(partial through 1(c) in archive)* | [md](problems/lab11-plots-concentric-circles-rgb.md) | [mpl](scripts/lab11-plots-concentric-circles-rgb.mpl) | [mw](worksheets/lab11-plots-concentric-circles-rgb.mw) |
| **Lab 12** | Stirling numbers of the second kind, Bell numbers, explicit set partitions, ordinary generating functions (`taylor`), recursive integer partitions | [md](problems/lab12-stirling-bell-set-and-integer-partitions.md) | [mpl](scripts/lab12-stirling-bell-set-and-integer-partitions.mpl) | [mw](worksheets/lab12-stirling-bell-set-and-integer-partitions.mw) |
| **Lab 13** | Uniform partitions (`seq`), Left/Right Riemann sums, Midpoint & Trapezoidal rules, unit square/circle overlays, `stats[random, uniform]`, Monte Carlo $\pi$ | [md](problems/lab13-numerical-integration-monte-carlo-pi.md) | [mpl](scripts/lab13-numerical-integration-monte-carlo-pi.mpl) | [mw](worksheets/lab13-numerical-integration-monte-carlo-pi.mw) |
| **Lab 14** | Linear independence (`solve`), greedy span dimension, RREF rank vs. `Rank`, decimal/binary conversion, Ackermann function, sums of three cubes, primality, nearest primes, perfect powers | [md](problems/lab14-linear-independence-binary-ackermann-number-theory.md) | [mpl](scripts/lab14-linear-independence-binary-ackermann-number-theory.mpl) | [mw](worksheets/lab14-linear-independence-binary-ackermann-number-theory.mw) |
| **Final** | `Array` bound comparison, $p$-adic valuation & prime factorization, `SubMatrix` deletion, recursive cofactor determinant, row addition & swap, nested-list max/mean, recursive partitions | [md](problems/final-arrays-factorization-determinant-nested-lists.md) | [mpl](scripts/final-arrays-factorization-determinant-nested-lists.mpl) | [mw](worksheets/final-arrays-factorization-determinant-nested-lists.mw) |

---

## Repository Structure

```text
.
├── problems/     # English Markdown (.md) problem statements & answer keys (translated from Farsi)
├── scripts/      # Clean, runnable plain-text Maple (.mpl) scripts extracted from the worksheets
├── worksheets/   # Original unmodified Maple 17.0 (.mw) worksheets
├── .gitattributes
├── .gitignore
└── README.md
