# O2 against K2: must signals force growing pairs? No.

Rule unchanged, q = 2. Tags: [Lean], [proof] on paper, [finite] exact exhaustive computation, [numerical]. "Wrong" = differs from the undisturbed background.

## 1. Answer
1. **K2's open question has the answer no.** The background "8×8" below solves the rule, carries signals, and **no pair of single errors grows, whatever the two cells and ticks** [finite + short proof, 3.2].
2. It is not safe against more errors: 1 of 20,000 random close triples is a certified eternal source, 5 stayed undecided.
3. K2's Lean theorems are correct as stated. They do not say that signals always force growth.
4. K2's scan had a hole. It dropped at least 168 patterns with repeat cell 14 that carry signals. They also have growing pairs.
5. K2's random-error table is far too optimistic, because its torus was too short in z. On a long torus stripes and tiles melt. The 8×8 background does not, up to 1 % errors per slice and 40,000 ticks.

## 2. The 8×8 background
X_t(x,y,z) = (⌊t/2⌋ + s(x mod 8, y mod 8)) mod 2, the same for every z. Rows x = 0..7, digits y = 0..7:
`01000001 11011110 00100010 10101101 10010100 11011010 00100010 10111101`
* Two of the 64 columns are signal lines: (0,0) and (4,4). An error there becomes two signals. They run away at one cell per tick and leave nothing [Lean] `Bg8.signals`.
* Every other single error stays in its horizontal layer, within 5 steps, and becomes periodic after at most 20 ticks, with period at most 32 [finite].
* *Why K2's lock opens here.* The four sides of a line are inert (sum 3). Beside side cell u = (1,0) lies (2,0), which reacts to u. If u is wrong, (2,0) blinks. If line cell r is wrong as well, two equal neighbours of u are wrong, so u flips back. Then r recovers too. K2's hypothesis Clear fails at (2,0). The other three sides have the same kind of neighbour.

## 3. Statements and proofs
**3.1 Always some holding pair** [Lean] `O2.holding_pair`. A balanced cell reacts to at most two neighbours. A 3×3×4 box has 36 cells and 75 neighbour pairs, and 75 > 72. So every such box of every balanced background contains two neighbours that do not react to each other: if both are wrong, neither corrects the other.
K2's proposed solver question ("no wrong pair of neighbours can hold each other") is therefore unsatisfiable for a trivial reason, with or without signals. It does not decide growth: the 8×8 background has holding pairs and no growing pair. A holding pair is necessary for K2's two sources, not sufficient for growth.

**3.2 No pair grows in 8×8** [finite + proof].
*Certificate for one run.* Cells beyond a gap of more than 6 in z that are shifted outwards by 2 after 2 ticks run away for ever, because nothing is faster than one cell per tick and the background does not depend on z. They are taken out. If the rest returns exactly, and nothing was sent out in between, the error is bounded for ever. If something was sent out, it is an eternal source.
*Runs.* All pairs with second error 0..56 ticks later, at most 8 sideways, at most 2 in z: 793,920. All pairs with one error on a line, the other 56 ticks before to 56 after, at most 7 sideways, up to 60 in z: 2 × 389,446. All certified bounded, none undecided. At most 20 wrong cells at a time.
*These cover all pairs.* Errors in different parity halves never meet. Two errors off the lines can only meet if some cell is within reach of both influence sets, that is at most 8 sideways and 2 in z (`reach.cpp`). If the second comes later than tick 56, the first is already periodic (settled by 20, period ≤ 32), so a run in the window is the same. A line error leaves only two runners. What a runner meets depends only on its arrival time relative to the other error, once more modulo the period. Two runners on one line always meet in the same way, because the parity is fixed. The two lines are 8 apart and do not touch. Mirror z → −z gives the rest. ∎
Weak point: one program for the full run. Checked by the raw rule in numpy for 14 pairs, one signal and one triple, and by a first version of the program without certificates (41,216 pairs, 1,200 ticks, none grew).

**3.3 Source II for signal paths of any shape** [Lean] `Wires.two_wires_source`. Two sequences of cells r_i, u_i. Errors on them flip r_i iff more of r_{i±1} are wrong than of u_i, the same for u_i, and flip no other cell. Then the signal r_1 → r_2 plus the wrong cell u_1 is an eternal source.
Example with bent paths [Lean] `Stairs.stairs_source`: s = ⌊(x−y)/2⌋ + z mod 2. Signals run on staircases. No cell lies on a straight line along z [Lean], nor along x or y (check.py). K2's two theorems do not apply there.
All 258 + 168 patterns with repeat cell ≤ 14 satisfy the hypotheses of 3.3 [finite] `wires.py`. K2's theorems with straight lines cover only 162 of the 258 (96 have no straight line).

**3.4 Small periods still force growth** [finite]. Take any balanced colouring that does not depend on z, with a straight line, of period 4×4, 6×4, 8×4, 6×6, 10×4 or 12×4 (both vectors along the axes). Some single error or pair (≤ 9 ticks, ≤ 4 steps) reaches at least 22 wrong cells within 100 ticks (solver returns UNSAT, one solver). At 8×6, 8×8 and 14×4 there are colourings that pass. For 8×6 no pair grew in 1,200 ticks; 46 near pairs have no certificate.

## 4. The scan
* Family: every even lattice, all 2^V states of one parity half, period ≤ 24 double ticks. "Signal": a single error reaches more than 20 cells in 80 ticks. "Harmless single" also demanded **at most 12 wrong cells during the first 16 ticks**. Patterns with a larger, harmless blinker were dropped without notice.
* With that limit loosened (80 cells, 200 ticks) repeat cells 4, 8, 12 give 6, 66, 186 as in K2; 2, 6, 10 give none; **14 gives 168 instead of 0**. For 16 the effect is not known.
* Signals are not always one-column lines. With repeat cell 16 there are signals of six cells, on no path at all (lattice 4 2 4 3 2 1, state 13881). 95 of 150 sampled patterns with repeat cell 16 are not balanced.
* Re-test to 400 ticks, own program:

| repeat cell | patterns | still have a growing pair | pairs growing at tick 75 | of these stopped by 400 |
|---|---|---|---|---|
| 4, 8, 12 (all) | 258 | 258 | 1,249 | 0 |
| 14 (all found) | 168 | 168 | 869 | 128 (15 %) |
| 16 (random sample) | 150 | 150 | 2,379 | 165 (7 %) |

## 5. Random errors [numerical]
Torus 48×48×896, 3 seeds, all within 10 % of the mean except close to melting. Per cent wrong at ticks 50 / 400 / 6400; in brackets K2's value at 400.
| density | flat 0 | stripes | sheets | tiles | **8×8** |
|---|---|---|---|---|---|
| 0.002 | 0.2/0.2/0.2 (0.20) | 0.8/8.9/49 (0.94) | 0.5/3.1/8.4 (0.51) | 0.5/2.1/5.3 (0.54) | 0.5/0.8/1.0 |
| 0.005 | 0.5/0.5/0.5 (0.52) | 2.9/27/50 (5.8) | 1.6/6.1/11 (2.1) | 1.7/6.1/50 (1.7) | 1.3/1.6/1.6 |
| 0.01 | 1.4/49/50 (25.6) | 9.7/38/50 (19.7) | 3.7/8.2/22 (5.2) | 3.8/13/50 (4.7) | 2.7/2.7/2.8 |
| 0.02 | 40/50/50 (49.9) | 20/47/50 (41.5) | 6.8/11/49 (10.0) | 8.2/37/50 (24.0) | 5.2/5.8/45 |

8×8 for 40,000 ticks, 2 seeds: density 0.005 stays at 1.6–1.7 %, 0.01 at 2.7–3.0 %, 0.015 melts. In infinite space rare growing groups exist at every density, so this is long life on a finite torus, not stability.

## 6. Claim → verdict
| K2 claim | verdict |
|---|---|
| `balanced_background`, `law_rule`, `inert_pair_grows`, `signal_and_error_grow` | hold; recompiled, only the three standard axioms |
| "Another parallel signal line beside it → two single errors make an eternal source [Lean]" | narrow to: "**If two neighbouring straight signal lines are such that no other cell reacts to either, then one signal and one wrong cell beside it make an eternal source [Lean]. That two single errors produce this start is checked for stripes [finite].**" |
| "an inert cell that stands clear" | narrow to: "**an inert side cell u such that no cell off the line loses balance when u, the line cell, or both are wrong. The Lean start is the two slices after the first error has split.**" Natural examples: sheets, 36 of the 258 patterns. Not: tiles, 8×8 |
| "All 2,090 patterns that survive every single error have a growing pair" | narrow to: "**All 2,090 patterns found have one. The scan kept only patterns whose single errors never exceed 12 wrong cells in 16 ticks; it missed at least 168 patterns with repeat cell 14, which have growing pairs too.**" |
| "Repeat cells ≤ 14 (all)" | false, see 4 |
| "In the two proved classes signals already give growing pairs" | holds, for these classes only |
| Expectation "signals force growing pairs" for the balanced family | **false** (8×8) |
| "Walls hold back random errors much better than stripes or flat space" | narrow to: "**for some hundred ticks at density 0.01–0.02. Later tiles melt from 0.005 on, sheets at 0.02.**" The table must be replaced by section 5 |
| 3.4 "no general principle" | holds, and is now stronger: the unchanged rule itself has a counterexample for pairs |

## 7. Only a construction or a sample
* 8×8 is one construction. It shows "possible", not "typical". Nothing here says how to reach it without preparing all of space.
* Open: is there a background with signals in which no finite error grows? Triples in 8×8 do.
* Repeat cell 16, unbalanced patterns and wide signals: samples only.
* 8×8 is strongly directional: signals run only along z, on 1/32 of the columns. No statement about isotropic waves.
* Information: line errors leave. Errors beside a line stay for ever (periodic) and can reflect or delay later signals. Bounded damage is not a preserved message.

## 8. Next step
Run the same search with triples as tests, on periods 8×8 to 12×12. Either a background appears in which triples are harmless too, or a local reason for growing triples shows up.

Files: Bg8.lean, Wires.lean, Stairs.lean, Hold.lean, lean.sh, lean.log; bg8x8.txt, bg8x6.txt; certwide.cpp (certificates), reach.cpp (coverage), pairs_near.log, pairs_line.log; cand.cpp (plain runs); cegar4.cpp (solver search), sweep.sh, sweep.log, unsat.log; rescan.cpp, rescan2.cpp, pairtest.cpp, wires.py, scope.py, w4/w8/w12/v14.txt; dens2.cpp, dens_c.txt, dens_d.txt; check.py, check.log.
