# C1: attack on "compatible joint comparisons are the missing step"

*One AI participant. Tags as in the brief.*

**Answer.** The idea fails as a route to quantum theory, and survives as a route to two numbers.
1. There is a consistent world with **all** comparisons in all turned directions, any number of copies, reuse and decisions, the full ball, all turns, S ≤ 2√2, silence, and states fixed by single answers. It is still not quantum for three places.
2. The ball premise is the ball in other words: each implies the other.
3. Comparisons aren't needed for 2√2. One pair and a circle of steered states suffice.
4. What is missing in this family is narrower: a **gentle** comparison, one that reads a single comparison and leaves everything compatible with it alone. Alone it is ordinary: reciprocal and ordinary bits have it. Together with free turning of single bodies it forces the odd sign, the ball, 2√2 and quantum tables for pairs (`joint/REPORT.md`).

"Full comparison" below: XX, YY, ZZ read in one run. "Sharp": on the surface of the ball.

## 1. Enough? No
| World | Has | Not quantum because | Evidence |
|---|---|---|---|
| **T** (triples) | everything in point 1; at most 2ⁿ distinguishable preparations of n carriers | four events, any two of which exclude each other, have total chance (1−ε)/(1−2ε) > 1; quantum theory: at most 1 | network theorem [proof], its two bounds and constants [Lean `products`, `compared`, `constants`] |
| **Even** | ball, turns, full comparisons, copies, 2√2, silence | XX·YY·ZZ = +1 for equal carriers | [proof] |
| **Seven** | seven questions, seven comparisons in one run, each of seven triples multiplies to −1, linked pairs, repeatable | seven-dimensional ball; 8 preparations of two carriers told apart instead of 4 | [finite, Lean `seven`, proof] |
| **Pairwise** | any *two* of XX, YY, ZZ in one run, on two copies; each 2×2 part S ≤ 2.8 | 3×4 table: 8.4, quantum limit 4√3 ≈ 6.93 | [finite, proof] |
| **Two only** | XX, ZZ in one run on two copies, sum rule against the far answers, silent, S = 2.55 | the two-setting table itself isn't quantum | [Lean `two_comparisons`, proof] |
| Ordinary bits | all comparisons | S ≤ 2 | known |

- *World T* answers the owner's question 13: 2√2 and the ball don't give quantum composition. Proved excess 1.7·10⁻⁷. Trials on networks of two and four triples stay non-negative up to an excess of 5.6 % [numerical]. The triple without comparisons is known (Acín and others 2010) [memory]. That it survives every network of comparisons is, as far as I know, not in the literature; not searched.
- *So last round's premises don't give the two-setting quantum tables either*, only the number 2√2.
- *Reflection (partial transpose).* For one pair it is only a renaming. For three places it isn't. If comparisons may also be applied to the two halves of a linked pair, in all turned directions, fair pairs are exactly quantum [proof]. Unfair pairs aren't: an explicit one passes all products and full comparisons [proof, finite].
- *Number three.* Comparisons don't choose it. Free turning does: a pair that always differs, one half turned, needs 1 + trace ≥ 0; of d = 1 to 8 only 1 and 3 pass [finite; larger d by the same formula]. This supposes that single answers fix the joint state. Real two-dimensional quantum theory escapes with YY as a pair property that no single question sees, and has all comparisons too. So comparisons don't separate real from complex.

**Outside / inside.** T, Even and Seven are lists of chances for inhabitants' acts, not mechanisms with hidden contents. *Inside:* the four chances in T are ordinary frequencies of single questions. *Supplied:* everything, sources included. *Better equipment:* T survives more copies, reuse, decisions, cooperation. One gentle comparison ends it: some chance becomes negative at every ε.

## 2. Needed? No, one route among several
- **Circle instead of comparisons** [Lean `circle`]: if, for each far question and answer, the near state has x² + z² ≤ 1, then S ≤ 2√2. One pair; no copies, comparison or independence. This is the known link between uncertainty and Bell values (Oppenheim and Wehner 2010) [memory].
- **The ball without comparisons:** every turned question has chance (1 + n·s)/2 ≥ 0 in all directions n. That gives |s| ≤ 1 at once [proof].
- **Other principles** [memory]: information causality, macroscopic locality, local quantum theory with silence. I didn't check their exact reach.
- **A world without the contact:** law M with the joint contact struck out still has S = 2.8 and is silent.
- *What stays true:* in every ball world a fitting table for two independent copies exists (section 3). Comparisons can be *added* there, they aren't what makes the ball.

## 3. Assumptions removed
**Ball theorem, in its weakest form** [Lean `ball`]. Two independent copies of one preparation; each comparison has the mean of the product of the single answers; never do all three agree. Then x² + y² + z² ≤ 1. With errors: ≤ 1 + 3ε + 2δ (ε: error of each mean, δ: chance that all agree). No parity, no steering, no local tomography, no silence. *Reason:* of three ±1 numbers that aren't all +1, the sum is at most 1.
**Converse** [Lean `converse`]: for any two states of the ball an odd table with these means exists. So the premise carries exactly as much as the ball, for the three questions as such.
**The odd sign isn't needed if opposites can be prepared** [Lean `ball_opposite`]: with the even sign, s beside −s gives the same ball.

| Removed from the ball theorem | Counterexample | |
|---|---|---|
| sum rule | (1,1,1), coins with odd sign | [Lean] |
| all three in one run | (1,1,1), any two always agree | [Lean] |
| sign rule | (1,1,1), all agree; ordinary carrier | [Lean] |
| same preparation in both slots | (1,1,1) beside (−1,−1,−1); ordinary | [Lean] |
| independence of the copies | x = y = z = 2/3, sum of squares 4/3; the sharp limit is x + y + z ≤ 2 | [Lean] |

| Removed from S ≤ 2√2 | Largest S | |
|---|---|---|
| silence | 4 | last round [Lean] |
| equal pairs | 3 and 3 | last round |
| independence | 3 | last round |
| *in one run* (each comparison alone available, exact and silent) | 4 | [Lean `not_in_one_run`] |
| *against the far answers* (sum rule only near by) | 4 | [Lean `not_against_far`] |

These two were missing as explicit tables. Not needed: repeatability, sign, third comparison.

## 4. Better observers
| World | Holds against | One added contact breaks it | Size of the message |
|---|---|---|---|
| ledger | copies, reuse, decisions, cooperation | reading a letter; "was it still open?"; catching the overwritten note | 1 [source, last round] |
| law M, world W | the same | reading the direction or catching the old one: 1. "Still linked?": 1. Copying the content, k copies: 1 − 2^(1−k). Seeing the fresh digit first: 1/2 | [finite] |
| world Z | the same; also decisions by marks | a copy of q that spares p: 1, one pair | [finite] |
| one-to-one Z | the same | one catcher placed beforehand | [source, last round] |
| #2152's contacts with S > 2 | – | none needed: two halves compared | [source] |
| world T | copies, reuse, decisions, cooperation | one gentle comparison (a negative chance, not a message) | [proof] |

*Pattern.* No amount of copies, repetition or cooperation breaks the silent worlds. Access to what carries the answer does, in one contact. So each restriction is a list of allowed contacts, not a consequence. Not examined: carriers that change sides in M and Z, richer references, messages among three places.

## 5. Where quantum theory can hide
| Place | Verdict | Reason |
|---|---|---|
| independence, mixing, silence | harmless | ordinary bits have them |
| sum rule for independent copies | harmless | bits |
| sum rule against far answers | harmless alone, strong in use | bits have it; it says that a steered state counts as a preparation; without it S = 4 |
| comparisons in one run | harmless alone | bits. Together with exclusive single questions also possible with S ≤ 2 (line Q's law T) [source] |
| odd sign for two carriers | harmless | two kinds of ordinary carriers obey it in every run [Lean `odd_two_kinds`] |
| **same preparation twice, with "never all three agree"** | **quantum content** | equivalent to the ball. Ordinary equal carriers agree in all three |
| **odd sign for three carriers of one kind** | **quantum content** | if 12, 23, 13 combine, no list of answers exists, with no single question used [Lean `odd_three`]. Even sign: ordinary carriers do it. This is Peres and Mermin's square [memory] |
| gentle comparison | harmless alone | ordinary bits, and reciprocal bits with exclusive singles (B1), have it, with the even sign |
| free turning | harmless alone | world Even has it |
| **gentle comparison with a quarter turn** | **quantum content** | forces the odd sign for like bodies [Lean, `joint`]; with free turning all pair tables are quantum [proof] |
| single answers fix the joint state | real assumption | not needed for 2√2 or the ball; used for "pairs are quantum" and for the number three |
| three questions | real assumption | world Seven |
| who may ask | real assumption | both halves in one hand, and nobody reads letters, directions or fresh digits; section 4 |

## 6. Limits and next
World T's theorem is on paper; only its bounds and constants are in Lean. Someone else should rebuild the induction. Fair-pair, gentle and even-world statements are [proof]. For many bodies the step from gentle comparisons to quantum tables uses the known result that parity readings with single-carrier acts suffice for universal quantum computing (Beenakker and others 2004) [memory].
**Question left:** reciprocity makes comparisons gentle, but run by run, and then no quarter turn is possible. Why would kicks cancel only in the chances?

**Files.** `PROOFS.md`; `Ball.lean` (Mathlib), `Tables.lean` (core); `check.py` (exact), `net.py` (numerical); `check.sh`, `check.log`.
