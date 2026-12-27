# Lab 04: `for` Loops, Nested Loops, String Iteration & Caesar Cipher

- **Source Worksheet:** `worksheets/lab04-loops-strings-caesar-cipher.mw`
- **Companion Script:** `scripts/lab04-loops-strings-caesar-cipher.mpl`
- **Course:** Maple Programming Lab (Instructor: Dr. Amir Hashemi, IUT)
- **Topics:** `for ... from ... to ... do ... od` loops, indexed recurrence sequences, nested loops and set construction (`NULL`), `for ... in ...` string iteration, `member`, `cat`, modular wrap-around (`mod`, `if ... then ... else ... fi`), and Caesar cipher encryption/decryption.

## Instructions
1. Trace each loop by hand for the first 2–3 iterations before running Maple.
2. Start independent sections with `restart;` so loop variables (`i`, `j`, `K`, `L`, `M`, `s`) do not carry stale values across exercises.
3. Record exact Maple commands and outputs, and pay careful attention to 1-based list indexing when working modulo $26$.

## Section 1: Iterative Recurrence Sequence (15 pts)

Consider the recurrence relation:
$$u_0 = 2, \qquad u_i = 2u_{i-1} + 5 \quad (i = 1, 2, \dots, 10)$$

1. **(10 pts)** Write a Maple `for` loop to compute and display $u_0, u_1, \dots, u_{10}$ as indexed entries `u[i]`.
2. **(5 pts)** Report the value of $u_{10}$.

## Section 2: Nested Loops & Distinct Products (15 pts)

1. **(10 pts)** Initialize an empty sequence `A := NULL;` and use nested `for` loops over $i \in \{2, 3, 4, 5\}$ and $j \in \{3, 4, 5, 6, 7\}$ to append all products $i \cdot j$ to `A`.
2. **(5 pts)** Convert `A` into a set `{A}` to eliminate duplicates and list all resulting elements.

## Section 3: Alphabet Construction & Caesar Cipher (50 pts)

1. **(10 pts) Building the Alphabet List:**
   Use a `for` loop (`for i from "a" to "z" do ... od:`) to construct the 26-element list of lowercase letters `K := ["a", "b", ..., "z"]`.

2. **(15 pts) Part (a) — Shift Cipher Without Wrap-Around:**
   Encrypt the string `s := "chocolate"` by shifting each letter forward by $+2$ positions in `K`:
   - Split `s` into a list of single-character strings `L` using `for x in s do ... od:`.
   - Find the 1-based position of each character in `K` using `member(L[i], K, 'w')` and store `w + 2` in `M`.
   - Map the shifted indices back to letters in `K`, then recombine them into a single ciphertext string using `cat`.

3. **(10 pts) Part (b) & (c) — Splitting a Word & Alphabet Setup:**
   Split `word := "attack"` into a character list `Letterlist`, and ensure the alphabet list `K` is defined.

4. **(15 pts) Part (d) — Shift Cipher With Modular Wrap-Around:**
   Encrypt `word := "attack"` using a shift of $+18$:
   - Compute the raw shifted indices `M := [w + 18, ...]`.
   - Reduce each index modulo $26$ (`M[i] mod 26`) into `V`.
   - Map `V` back to letters in `K` and concatenate them into `newword` using `cat`.
   - *(Conceptual check)* What happens if `(w + 18) mod 26` evaluates to `0` (i.e., when the shifted letter should be `"z"`)?

## Section 4: Bonus — Brute-Force Caesar Decryption (20 pts)

You are given the 22-character ciphertext:
```maple
word := "jyresvjrrkvyrjykrqrdri";
```

1. **(5 pts)** Split `word` into `Letterlist` and convert each character to its 1-based position in `K`, storing the list in `M`.
2. **(10 pts)** Write nested `for` loops (`i` from `1` to `25`, `j` from `1` to `22`) that test every possible Caesar shift $i$ using:

```maple
if M[j] + i > 26 then
    R := R, (M[j] + i) mod 26;
else
    R := R, (M[j] + i);
fi;
```

Map each shifted list `R` back to characters via `K[R[k]]` and print the candidate plaintext for every shift `i`. Explain why this `if ... else` branch avoids the `K[0]` indexing bug.
3. **(5 pts)** Identify the readable plaintext (`Ramz`) and state which decryption shift `i` reveals it.

<details>
<summary><strong>Instructor Answer Key (Summary)</strong></summary>

### Section 1

* `u[0] := 2; for i from 1 to 10 do u[i] := 2*u[i - 1] + 5; od;`
* Sequence values: $u_0 = 2,\; u_1 = 9,\; u_2 = 23,\; u_3 = 51,\; u_4 = 107,\; u_5 = 219,\; u_6 = 443,\; u_7 = 891,\; u_8 = 1787,\; u_9 = 3579,\; u_{10} = 7163$ (closed form $u_n = 7 \cdot 2^n - 5$).

### Section 2

* `A := NULL; for i from 2 to 5 do for j from 3 to 7 do A := A, i . j; od; od; {A};` *(Note: `.` is Maple's dot operator, which multiplies scalars identically to `*`.)*
* Output set (16 distinct products): `{6, 8, 9, 10, 12, 14, 15, 16, 18, 20, 21, 24, 25, 28, 30, 35}`.

### Section 3

* **Alphabet `K`:** `["a", "b", "c", ..., "z"]` (26 single-character strings).
* **Part (a) (`"chocolate"`, shift $+2$):**
* `L := ["c", "h", "o", "c", "o", "l", "a", "t", "e"]`
* Shifted indices `[M]`: `[5, 10, 17, 5, 17, 14, 3, 22, 7]`
* `F := ["e", "j", "q", "e", "q", "n", "c", "v", "g"]`
* Ciphertext `s`: `"ejqeqncvg"`.

* **Part (b)–(d) (`"attack"`, shift $+18 \pmod{26}$):**
* `Letterlist := ["a", "t", "t", "a", "c", "k"]`
* Raw shifted indices `M := [19, 38, 38, 19, 21, 29]`
* Modulo 26 indices `[V]`: `[19, 12, 12, 19, 21, 3]`
* `F := ["s", "l", "l", "s", "u", "c"]`
* Ciphertext `newword`: `"sllsuc"`.
* **Edge case:** Because Maple lists are 1-indexed, `K[0]` is invalid (it returns `NULL` or raises an indexing error if out of bounds); if `w + shift` is a multiple of $26$ (e.g., `"h"` at index $8$ with shift $+18$ gives $26 \equiv 0 \pmod{26}$), plain `mod 26` fails unless wrapped as `((w + shift - 1) mod 26) + 1` or guarded with an `if ... > 26` branch.

### Section 4 (Bonus)

* **Ciphertext indices `M`:** `[10, 25, 18, 5, 19, 22, 10, 18, 18, 11, 22, 25, 18, 10, 25, 11, 18, 17, 18, 4, 18, 9]`.
* **Why the `if ... else` works:** For $1 \le M[j] \le 26$ and $1 \le i \le 25$, we have $2 \le M[j] + i \le 51$. When $M[j] + i = 26$, the `else` branch preserves `26` (`"z"`); when $27 \le M[j] + i \le 51$, `(M[j] + i) mod 26` always lies in $1 \dots 25$, never `0`.
* **Decoded message (`i = 9`, original encryption shift $+17$):**
`"s", "h", "a", "n", "b", "e", "s", "a", "a", "t", "e", "h", "a", "s", "h", "t", "a", "z", "a", "m", "a", "r"` $\longrightarrow$ **`"shanbesaatehashtazamar"`** (*"shanbe saate hasht az amar"*).

</details>
