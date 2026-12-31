# W7. Does a finite shield exist in the rounded rule?
Tags: [Lean], [proof], [finite], [numerical], [reading]. (U) universal, (T) typical, (C) construction, (O) open. Rule raw, q = 2, no noise. "Reached" = some choice of the cells outside changes the history of the cell. "Protected" = not reached, ever.

## 1. Answer
1. **Not decided.** No finite shield was found, and none is excluded in general. No constant C for all sizes is proved.
2. **Corner cells of every finite box, with every content, are reached at every tick from 2 on** [Lean, U].
3. **The edge is weak too:** in every box, with every content, a cell on an edge at distance 1, 2 or 3 from a corner is reached by tick 3, 4, 5 [finite; distance 3 and its partner by SAT solver only; U in size and content]. So no box with sides ≤ 2, 2, 8 holds a protected cell.
4. **The crux is real:** protection by correlation exists for ever against an infinite family. A line of three cells withstands all plane waves from all eight directions [Lean]. Richer outsides reach it at once. So a proof cannot use waves only.
5. If a shield exists, it is periodic and protects the past as well as the future [proof].

## 2. Results
| # | Result | Kind, tag | Weakest point |
|---|---|---|---|
| 1 | X(t,r) = f(t+x+y+z) obeys the rule for every sequence f; likewise with other signs | U [Lean] `wave_rule`; other signs by reflection | – |
| 2 | Such a wave stays exact for ever around any finite box, whatever the box contains or does | U [Lean] `blind` | only for sets where each outer cell touches at most one inner cell |
| 3 | For every box, content and tick t+2: two real worlds with this content whose corner histories agree before and differ at t+2 | U [Lean] `corner_open` | corners only |
| 4 | Stacks of slabs, each ≥ 2 cells thick, each with its own wave and direction, are exact | U [proof; check] | not robust where a slab face cuts a box |
| 5 | Line of three, ends opposite to the wave: the middle toggles for ever, for every f | C [Lean] `line_resists`; the fixed content 1?1 for later waves [check] | reached by 139 of 200 random outsides within 10 ticks |
| 6 | Depth table, section 4 | U [finite] | depth ≤ 3 on edges only |
| 7 | A shield is two-sided and periodic | U [proof] | conditional statement |
| 8 | Larger boxes: hardest content found for the centre of an n-box | [numerical] | search, no bound |
| 9 | Eight 2-D relatives with the same corner property: no content of a 3-, 4- or 5-box protects its centre beyond tick 8 | [finite] | centre cell, small boxes |

## 3. Proofs
**Waves.** Three neighbours show f(a), three show f(b), with a = t+k, b = a+2. The sum is 0, 3 or 6. A toggle happens iff f(a) ≠ f(b), which turns f(a) into f(b). One wrong neighbour gives 0–1, 2–4 or 5–6: the same decision. So the wave corrects every single error. Outside a box each cell touches at most one box cell. ∎
**Corner.** Take the quiet outside f = 0 and the pulse f = 1 at one place only. Before the front t+x+y+z = const nothing differs. At the front the three outer neighbours of the corner are 111 instead of 000. Three more ones always reverse the step. ∎
**Slabs.** Each cell has at most one neighbour in another slab. ∎
**Line.** Each end has one foreign neighbour, so it follows the wave and stays opposite to it. The middle sees 2f+2f′+(1−f)+(1−f′) = 2+f+f′, that is 2, 3 or 4. It always toggles. ∎ The two ends are both unprotected. Their sum with the four side cells is what is protected.
**Two-sided.** Let content x fix the history h(t), t ≥ 0, of cell c. The uniform measure is preserved. Almost every world with content x has x again at a later tick n (Poincaré), so h(t+n) = h(t): h is periodic. Backwards in time the same holds: x stood there at infinitely many earlier ticks, so the past of c is the periodic continuation of h. This holds almost surely, hence for all worlds with x, since both conditions are closed and x is an open condition. ∎ *Assumptions:* infinite space, reversible rule. It also follows that a uniform random start contains protected cells with positive density if a shield exists.

## 4. Depth table
Setting: **arbitrary content in the whole octant** x, y, z ≤ 0, free cells elsewhere. Cell at distances (i, j, k) from the three faces. This covers every finite box, whatever else it contains. c has two histories, one per half-world: "slice 0" = even ticks, "slice 1" = odd ticks.
| (i,j,k) | slice 0 | slice 1 | how |
|---|---|---|---|
| (0,0,0) | tick 2 | tick 3 | exhaustive |
| (0,0,1) | tick 4 (not 2) | tick 3 | exhaustive, 2²⁶ contents; also SAT |
| (0,0,2) | tick 4 | tick 5 (not 3) | slice 0 exhaustive, 2²⁹, and SAT; slice 1 SAT |
| (0,0,3) | tick 6: open | tick 5 | SAT |
| (0,1,1) | not 4; tick 6: open | not 5; tick 7: open | contents that hold for 4 and 5 ticks exist; solver stopped with about 300 outsides, local search found no survivor |
For k ≤ 3 the first of the two histories is reached by tick k+2. Whether k+2 holds for all k is open (O). The method: grow a list of outsides (28 to 128 suffice) until no content is left; the last step is an exhaustive run or an UNSAT answer.
**Hardest contents found, centre of an n-box** (3,840 fixed outsides; true tick is at most this):
| n | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---|---|---|---|---|---|
| random content, usual | 4 | 4 | 6 | 6 | 8 | 8 |
| hardest found | 6 | 8 | 10 | 12 | 14 | 14 |
| zeros / stripes | 4/4 | 4/4 | 6/4 | 6/4 | 8/6 | 8/6 |

About 2n for the worst found and n for usual contents. Nothing here looks like a shield. The search space at n = 8 is 2⁵¹², so this is weak evidence. (n = 8 had the fewest trials.)

## 5. Danger per tick in uniform surroundings
- Not proved to stay bounded below. (O) Even "no finite shield" would not suffice: after a long survival the outside is no longer uniform, and an event without interior may still have positive chance.
- What is proved: the reverse. A finite shield would give protected cells with positive density.
- What the depth table gives (T): for a cell with entry tick T the chance to be reached within T ticks from a *fresh* uniform start is at least 2^(−number of outer cells in reach), for every content of the box.

## 6. Routes, controls, negative results
| Route | Verdict |
|---|---|
| Plane waves alone, one or eight directions, with switching | fails: 8 contents of 2×2×3, 32 of 2×2×4, 176 of 3×3×2 withstand all of them [finite] |
| Extreme straight ray | always *can* be opened locally (choose two outer side cells), but the choice at all steps at once is the open problem |
| Counting and recurrence | gives the two-sided theorem, no contradiction |
| T6 of LO/U5 transferred to a real outside | open: needs single outer neighbours to be driven independently of the content |
| Induction along an edge with quiet outside | open: fails when the change above has one sign and the cell itself is 1 |
- Controls: a content that is not a box is noticed by a wave; depth (0,0,1) is correctly "not always reached" at tick 2; SAT and exhaustive programs agree on both common cases; the contents left by plane waves are killed by random outsides.
- SAT without sharing equal sub-histories was about 50 times slower; earlier "open" answers came from that.

## 7. Dynamics, preparation, assumption
Dynamics: waves, blindness, corner, depth table, two-sidedness. Preparation: the outside is chosen by an opponent (worst case); nothing is said about how often this happens, except section 5. Assumption: the content sits on the two starting slices; its later behaviour is computed, not assumed.
**For the owner** [reading]: within the tested sizes no finite device is out of reach of its surroundings, whatever it is made of. Whether this is a law for all sizes is still open.

## 8. Next step
1. Prove or refute: edge cell at distance k is reached by tick k+2, for all k. Then faces, then depth. 2. (0,1,1) and (1,1,1) by SAT: they would settle all boxes with sides ≤ 4. 3. The same question in 2-D, where larger exhaustive runs are possible.

Files: lean/Waves.lean, lean.sh, lean.log; check.py + check.log (25 s); octant.py (SAT), exh.cpp (exhaustive), ls.cpp (finds outsides), o*.txt (their lists); dirs.cpp (plane waves), hard.cpp + hard.log, search/ (logs of the open cases), two.cpp + two5.log. Computing about 40 minutes, one heavy process at a time.
