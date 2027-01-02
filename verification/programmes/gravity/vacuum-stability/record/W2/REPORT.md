# W2. Single errors and signals at q = 2

Rule: X_new = (R(S) − X_old) mod 2, R(m) = floor((m+1)/3). So X_new = X_old xor [S ∈ {2,3,4}]. Nothing is changed.
Tags: [Lean], [proof] on paper, [finite] exact finite computation, [numerical], [reading].

## 1. Answer
1. **The statement is false.** There is a very simple counterexample, on all of Z³, on both sublattices, without any wall:
   **X_t(x,y,z) = (floor(t/2) + x + y) mod 2.** In time each cell runs 0,0,1,1; neighbouring z-columns are in antiphase; z does not matter.
2. Flip any one cell at any tick. After n ticks exactly two cells are wrong: z₀+n and z₀−n in the same column. The error leaves every window for ever. [Lean]
3. The background carries finite signals both ways along every z-column at one cell per tick. [Lean]
4. It is not fault-tolerant. Two errors at the same or successive slices leave too (tested range), but some groups of three grow linearly. So does one error placed right beside a passing message bit.
5. The impossibility is true for a smaller class: such a line cannot be surrounded by silent walls. The surroundings must react as well. [finite, for all of Z³]

## 2. Why it works
Take a column with side sum s and vertical sum A, S = s + A. Suppose an error in a side cell lasts. It is harmless at every tick iff
S ∈ {0,3,6}, or S = 2 with all sides 0, or S = 4 with all sides 1. [finite: 64 cases]
A line cell reacts to a single change of a z-neighbour only in the last two cases. There R(S) = 1 always, so the line must run 0,0,1,1, and its sides must be its opposite. [proof]
In the rods (s = 1, empty line) a lasting change of a side cell from 0 to 1 gives S = 2. The line then emits for ever. That is the reason for the growing wall errors.
Filling space with such lines in a checkerboard makes every cell a line cell and every side cell the opposite. S is then 2 or 4 everywhere.

## 3. Theorems
**T1** [Lean `bg_step`, `bg_period`]. The striped pattern solves the rule; period 4 in t, 2 in x and y, 1 in z.
**T2** [Lean `every_single_error_leaves`]. For every cell (x₀,y₀,z₀) and tick t₀: if X equals the background at t₀−1, and at t₀ up to this one cell, then for all n ≥ 0 the wrong cells at t₀+n are exactly (x₀,y₀,z₀±n).
**T3** [Lean `stream`]. Let A be any set of integers without two members at distance 2. Flipping the cells of one column with z − t ∈ A is an exact solution. So a free bit stream (one bit per four cells) runs unchanged; by mirror symmetry also the other way.
**T4** [Lean `prism`]. Errors inside x₁≤x≤x₂, y₁≤y≤y₂ (any z, any number) never leave this prism.
**T5** [proof from T4]. A finite error of height ℓ changes at most C·(ℓ+2t) cells after t ticks. Hence no finite error grows faster than linearly.
**T6** [finite, all 128 local cases]. Let d mark the wrong cells, n the wrong z-neighbours, k the wrong side neighbours. Then d_new = d_old xor (n > k or k ≥ n+3). This law is the same at all places and ticks.
In a single column (k = 0) it is "Rule 54", as on V4's rod. V4's Theorem 2 then says: every finite error within one column leaves.
**T7** [proof]. Two errors in different, non-adjacent columns do not influence each other: every cell sees k ≤ 2, and k > 0 only where n = 0.

**T8 (no silent walls)** [finite]. Suppose a column runs 0,0,1,1 with its four sides opposite. Then not all other cells of Z³ can have S ∈ {0,3,6}. A patch |x|+|y| ≤ 5, seven layers, 16 slices is already contradictory (SAT solver). Any period and any non-periodic background is covered.
Control: with walls {0,2,3,4,6} the same patch has a solution. No checked solver certificate was made.
So a one-column line whose side errors last and are harmless cannot sit in an inert wall. This is what is left of side B.

## 4. Several errors on the striped background
| Case | Result |
|---|---|
| 1 error, all cells, all ticks | leaves, 2 cells [Lean] |
| 2 errors, same or neighbouring column, distance < 24, two slices: 4,560 | all leave [finite, 120 ticks] |
| 2 errors, the second up to 15 ticks later: 1,183 | 1,155 leave, 28 do not: the second hits the neighbouring column one cell behind the first one's runner |
| 3 errors in 3×3×3 × two slices: 2,925 | 2,669 leave, 256 grow (80 ticks) |
| random filling of 2×2×2 / 3×3×3 × two slices | 167 / 200 of 200 grow, linearly |
| noise in the start only, 64³, 400 ticks, density per slice 0.001 / 0.005 / 0.01 | 0.5 / 10 / 27 % wrong; flat background 0.1 / 0.55 / 50 % [numerical] |
So at low density the striped background is *worse* than the flat one: errors run and meet. It carries signals; the flat one does not.

**Signals and errors.** [finite]
* Two signals meeting head-on in one column are each set back by 2 cells if they are on the same sublattice.
* Signals in neighbouring columns also act on each other: running side by side at offset 1 they become a steady emitter (55 cells after 80 ticks). At offset 0 or ≥ 2 they pass.
* Three signals running together around an empty column switch that column on. A signal can thus act sideways inside its prism. No gate was built.
* An error far ahead delays the whole message by 2 cells. The spacing stays.
* An error among the bits can move or add a bit. For one bit and 100 error places near it, 2 places start an emitter. The message is not corrected.

## 5. rod2, honest numbers
All single errors of one period, both sublattices, up to two layers outside the rod: 1,296 cases, 400 ticks. [finite; "grows" is an observation up to 400 ticks]
| Place | cases | stays near | leaves | grows linearly along the tube |
|---|---|---|---|---|
| on the line | 16 | 0 | 16 | 0 |
| four cells beside the line | 64 | 0 | 0 | **64** |
| four diagonal cells | 64 | 16 | 0 | 48 |
| outer ring of the rod | 256 | 80 | 16 | 160 |
| first empty layer | 384 | 256 | 0 | 128 |
| second empty layer | 512 | 448 | 0 | 64 |
| all | 1,296 | 800 | 32 | 464 (36 %) |
After 400 ticks the growing ones have 396 to 2,460 wrong cells, with a front speed near 1 both ways.
V4's own program on rod2 (one sublattice, one empty layer) gives 392 cases, 192 bounded. That is half of my first five rows (784, 384). ✓

One message bit sent past the error:
* growing, 464 cases: in 160 the bit arrives alone, in 240 the output is changed or mixed with emitted cells, in 64 the output is as if no bit had been sent.
* bounded, 800 cases: in 760 it arrives, in 40 the output is changed.
* leaving, 32 cases: it always arrives.
For an error in one of the four cells beside the line the bit never arrives alone (0 of 64).
rod2 repairs the opponent's missing sublattice. It does not touch the wall problem.

## 6. What it means
* V4 §8's conjecture is refuted. V4's line "not found and not excluded" can be replaced by T1–T5.
* For q ≥ 5 the question was already settled the same way by V1: single errors stay on their site and gliders are signals. q = 3 and 4 were not studied here.
* At q = 2 one background now has: signals, interaction of signals, recovery from every single error, and confinement of every finite error to a prism with at most linear growth. [reading]
* "Recovery" is export: the two wrong cells run off for ever. The background is prepared and infinite. Signals go along z only.
* Lasting noise is not beaten. Runners meet and make emitters.

## 7. Weak points and next step
* The pair result is finite (distance < 24). Pairs at two different times can grow.
* T8 rests on one solver and one encoder. T8 covers one-column lines only.
* Open: a background with signals in which every *pair*, also at different times, or one error beside a message bit, stays bounded. T6 makes this a small question: look for backgrounds whose neighbouring lines do not touch. By T8 the cells between them must react, for example lines in x or y direction.

Files: Stripe.lean, lean.log, check.py (25 s, "all as expected"), check.log, striped.txt (pattern), raw.py (raw rule), sparse.py (second program), dev.cpp, multi.cpp (several errors), msg.py (messages), melt.py (noise), find.py, patch.py (SAT), rod.cpp, rod400.txt (rod2).
