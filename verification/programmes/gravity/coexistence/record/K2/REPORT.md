# K2. Interacting errors: can the background itself make them harmless?

Rule, unchanged unless named: X(t+1,r) = (R(S) − X(t−1,r)) mod 2, S = sum of six neighbours. Everything below is q = 2 except one line.
Tags: [Lean], [proof] on paper, [finite], [numerical], [reading]. "Wrong" = differs from the undisturbed background.

## 1. Answer
1. **Not found, and excluded for two natural classes.** If a straight signal line has beside it another parallel signal line, or an inert cell that stands clear, then two single errors at two ticks make an eternal source [Lean].
2. The cause is simple: **two neighbouring wrong cells hold each other wrong.** The fixed wrong cell then sends out a new wrong cell every few ticks.
3. All 2,090 periodic patterns with signals tested (repeat cell up to 16 sites, symmetric copies counted) that survive every single error have a growing pair [finite].
4. This is a fact about this rule. Signals, interaction, reversibility and periodicity alone do not force it [proof, other rule].
5. Harm can be made rarer. Walls between the signal lines cut growing pairs from 3.9 % to 1.3 % and 0.6 % and hold back random errors much better than the stripes or flat space.

## 2. Definitions
* *Harmless* error: the number of wrong cells stays bounded for all time. *Leaves*: every fixed window is finally right for ever.
* Classes: single; pair (two cells, each flipped once, at any two ticks); finite (any changes on two successive slices in a finite box).
* *Growing* in a computation: more wrong cells in the last fifth of 75 to 96 ticks than in the second quarter, by more than 4. This is not a proof of endless growth.

## 3. Results
| Statement | Tag |
|---|---|
| **Family.** Colour ℤ³ with 0/1 so that every cell has 2, 3 or 4 ones among its neighbours, once for even and once for odd ticks. Run every cell 0,0,1,1 from there. This solves the rule, period 4. No periodicity in space is needed | [Lean] `balanced_background` |
| Error law in this family: a cell changes state iff its perturbed neighbour sum leaves 2..4. Cells with sum 3 are inert: one wrong neighbour never moves them | [Lean] `law_rule` |
| **Source I.** Line, inert clear side cell u: one error on the line, u flipped two ticks later → (0,0,1) wrong at every even tick, at least (t+1)/4 wrong cells at tick t | [Lean] `inert_pair_grows` |
| **Source II.** Two adjacent parallel lines: one signal, one wrong cell beside it → two neighbours hold each other wrong for ever, new wrong cell every 6 ticks | [Lean] `signal_and_error_grow` |
| Both occur: stripes (II), sheets (I) | [Lean] `stripes_source`, `sheets_source` |
| Every finite error on a *closed* set of lines leaves (3.3) | [proof] + check |
| Sheets and tiles: no finite error leaves its rectangle of columns, or its tubes. Growth at most linear | [proof] + check |
| Balanced background with a straight line: all cells within 3 steps of it can be inert (patch), within 4 steps not | [finite], one solver |
| Repeat cells ≤ 14 (all), 16 (94 of 155 lattices): 258 + 1,832 patterns with signals and harmless singles, each has a growing pair | [finite] |
| q = 3 (repeat cell ≤ 8), q = 4 (≤ 6): no pattern in which single errors travel and all stay harmless | [finite] |

### 3.1 Two new backgrounds, uniform along z
* **Sheets.** X = 1 iff exactly one of "3 divides x", "y odd" holds; complement every two ticks. Layers x ≡ 0 are stripes. Layers x ≡ 1, 2 are inert.
* **Tiles.** X = 1 iff both or neither of x, y are divisible by 3. Each 3×3 tube has one signal line in its middle, four inert cells beside it and four reacting corner cells.
* In general: stripes with straight walls, at which neighbours are equal. Walls may be irregular; no two may be adjacent.
* Every single error is harmless in both. On a line it splits and leaves. Elsewhere it stays, with at most two blinking companions.

### 3.2 Why two errors suffice
On a line let n = number of wrong z-neighbours, k = number of wrong side neighbours. A line cell flips iff n > k (k ≤ 2).
Let a signal pass cell r while its side cell u is wrong. Then n = k = 1, and r stays wrong. Later the wrong cells r−1 and r+1 come in turn, never together. So n ≤ 1 = k for ever, and r never recovers. Its z-neighbours always see a wrong cell and flip again and again. That is the source.
The Lean theorems start from the two slices on which the runner is already beside u. That one earlier single error gives this runner is the line rule, and check.py starts from the two single errors.
If u is inert it stays wrong by itself. If u lies on a parallel line, r holds u in the same way.
*Hypotheses of Source I in full:* the four sides of the line are opposite to the two z-neighbours at every height, on both slices; and no cell off the line loses balance when u alone, or u with any line cells, is wrong. If all cells within two steps of the line are inert, this holds [proof: a cell above u sees u and a line cell of opposite colours, which cancel].
In tiles this fails: the corner cells react to u. Pairs grow there too [finite].

### 3.3 Largest class that clears
Call a set C of columns *closed* if each is a signal line, no two are adjacent, and no other cell leaves 2..4 when any of its neighbours in C are wrong.
**Then any errors in all columns of C at once leave**, and no other cell is ever wrong. *Proof.* Cells outside C never move. So k = 0 on C, and each column runs its own line rule, for which `Line.clears_explicit` gives the window L..N after 3(L+N)+12 ticks. ∎
This contains the "separated columns" of the stripes. In tiles C is every line (1/9 of the columns), in sheets every second line. No density bound is needed.

### 3.4 No general principle
Changed rule, for comparison only: Y(t+1) = Y(t−1) xor (Y above or Y below), on each z-column of ℤ³ separately. It is reversible, its zero state is periodic, signals run both ways and delay each other. Every finite error leaves (`Line.clears_explicit`), and the number of movers is conserved (V4, Theorem 2). So an argument from counting, reversibility or "read a collision backwards" cannot prove that signals force growth. The rule itself must enter. In this rule it enters through the side neighbours.

## 4. Numbers
**Share of growing pairs** [finite]. Second error up to 11 ticks later, within 5 steps; 96 ticks.
| stripes | sheets | walls every 4 / 5 columns | tiles 3×3 | tiles 4×4 | tiles 5×5 |
|---|---|---|---|---|---|
| 3.87 % | 1.29 % | 1.94 / 2.32 % | 0.63 % | 0.97 % | 1.39 % |

Lowest of all found, window of 6 steps: 0.12 % (stripes 1.91 %) for a pattern with repeat cell 40 (`cand_sheathed.txt`, "4 0 10 0 5 1"). Part of this comes from the lower density of lines.
**Random errors in the two start slices** [numerical; one seed, torus 48³, so signals come round again]. Per cent of cells wrong after 50 / 400 ticks:
| density per slice | flat 0 | stripes | sheets | tiles |
|---|---|---|---|---|
| 0.002 | 0.21 / 0.20 | 0.75 / 0.94 | 0.45 / 0.51 | 0.50 / 0.54 |
| 0.005 | 0.54 / 0.52 | 2.6 / 5.8 | 1.3 / 2.1 | 1.4 / 1.7 |
| 0.01 | 1.3 / 25.6 | 7.9 / 19.7 | 3.2 / 5.2 | 3.3 / 4.7 |
| 0.02 | 38 / 49.9 | 19 / 41.5 | 6.4 / 10.0 | 7.8 / 24.0 |

At low density flat space is best: nothing moves there. From about 0.01 on the sheets are best, and they carry signals. Flat space melts at that density.

## 5. Controls and negative results
* check.py uses the raw rule and its own code. It compares both formulas cell by cell for about 100 ticks. The same pair at another height stays small.
* First scans rejected straight signals because they reached the edge of the box. Corrected, box enlarged, all scans repeated.
* A first check called single errors in tiles "cleared", because it looked at one slice only. Corrected: they stay.
* One pattern seemed to pass all pairs. Its pairs never travel, so it has no signals in the tested class. There are several such patterns: they react, and all tested singles and pairs stay local.
* Lines in walls of sum 3 only: no periodic example up to repeat cell 38, one solver. The walls need some reacting cells.
* An attempt with sheathed lines and isolated reacting cells (`cand_isolated.txt`) still had growing pairs. This led to Source I.
* Larger patterns found by the solver are a biased sample. None of about 90 was free of growing pairs.

## 6. Prepared, maintained, where errors go
* Prepared: all of space, two slices. Maintained: the period-4 run; clearing of closed lines; confinement to tubes (tiles).
* Errors on lines leave along z. Errors in inert cells stay for ever and act as mirrors for later signals. Sources emit for ever.
* Information: an error on a line shifts a later signal (delay of 2 cells, earlier record). A mirror sends it back. So harmless for the background does not mean harmless for a message.

## 7. Meaning for the central question [reading]
* A line that carries signals needs cells that react to one neighbour. The same reaction lets a cell held wrong work as a source. In the two proved classes, clearing singles and carrying signals already gives growing pairs.
* What the dynamics can do: confine all damage to tubes and clear whole classes of errors, at finite line density.
* Nothing here concerns isotropic waves. All backgrounds are strongly directional.

## 8. Limits and next step
* Not excluded: side cells that react but lie on no line, or lines in different directions that touch; signals that are not one-column lines; larger repeat cells; q ≥ 3 beyond the small scans.
* Crossing lines seem open to the same lock: two signals that pass touching cells one tick apart. Not proved, not tested.
* **Next:** ask the solver directly for a background in which no wrong pair of neighbours can hold each other. That is a finite local condition. If it is unsatisfiable on a patch, "signals force growing pairs" becomes a theorem for the whole balanced family.

Files: Freeze.lean (uses Line.lean, copy from record/W1), lean.sh, lean.log, check.py, check.log, dens.py, blocks.py, core.h, scan2.cpp (exhaustive scan; compile with -DBX=180), sc2.txt, sc3.txt, pool.cpp (pair shares), pairs.cpp, sat1.py, hnf.py, h3.py, h4.py, h6.py, h7.py (solver searches), why.py, bg.py, sp.py, fit.py, cand_*.txt.
