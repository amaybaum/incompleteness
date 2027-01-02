# W2. Sustainable observation at fixed imperfection density
Rounded rule, q = 2, unchanged, no noise added. Unknown = the two start slices only. ρ = share of wrong cells per slice, also inside device and helpers unless stated.
Tags: [Lean], [proof], [finite], [numerical], [reading]. (U) universal, (T) typical, (C) construction, (O) open. Stripes = (⌊t/2⌋+x+y) mod 2.

## 1. Answer
1. **Sideways, protection is free of upkeep.** A ring of exact columns around the device keeps out *any* surroundings, for as long as the ring is exact [Lean]. Nothing is absorbed. The disorder simply stays outside.
2. **The danger comes only through the two ends, where information enters too.** With exact rods of half-length H all works for at least about H ticks. Cost is linear in the lifetime, not cubic.
3. **A device that takes in, keeps and uses exists**: one signal and one wrong cell beside it. It counts all signals that arrive. Its position is the count [finite]. No limit in time was found for clean signal words.
4. With a clean ring but dirty inner columns it lived about 85/ρ ticks, against 0.15 to 0.8/ρ with only the device clean [numerical]. This is no lasting life at fixed ρ: the ring still has to be prepared in proportion to the time.
5. Surroundings that stay quiet by themselves protect far longer, exp(c/√ρ), but then nothing new arrives [proof]. In this construction lasting safety and lasting news exclude each other.

## 2. Results
| # | Result | Kind, tag | Weakest point |
|---|---|---|---|
| 1 | Armour: a region whose outer cells see two pairs of opposite neighbours inside the region evolves as prepared, for ever, whatever is outside. The outside need not even obey the rule | (U) [Lean] `armour` | the region is exact at the start and infinite (3.2) |
| 2 | The repeated AND of U2 is right for all endless words and all even spacings from 4 on, in *every* world outside its rod of 35 columns | (C) [Lean] `and_in_any_world` | endless exact rod; keeps nothing |
| 3 | No finite region is protected in this way. For T ticks at least T+1 prepared cells are needed; the rod uses 70 per tick and direction (two slices) | (U for this mechanism) [proof], counting part [Lean] `peel_bound` | says nothing about protection by other means |
| 4 | Counter. Source E = {(0,0,0)} on slice 0, {(0,0,1),(0,1,0)} on slice 1. Signals come up on column (0,1) and down on (0,0). At the end E stands at height (number from above) − (number from below) | (C) [finite]: all 16,777,216 words with 12 places per side, gap 2; 786,432 with gaps 4, 6, 10; random words 60+60 | no proof for endless words |
| 5 | One parity half of the two columns is one line with u(t+2,z) = u(t,z) xor [u(z−1)+u(z+1) > u(z)]; every solution solves the raw rule in space | (U) [Lean] `two_columns` | – |
| 6 | Raw rule in 3-D: rod of only 12 columns, outside *and* beyond both ends random (one half). Counter right in all 10 runs | [finite], second program | small sample |
| 7 | Quiet space (zeros) with wrong cells: a closed box with a clean margin of about 1/√ρ is not reached before exp(c/√ρ) ticks, except with small probability | (T, independent cells) [proof], steps in [Lean] `confined`, `sealed` | small c |
| 8 | Lifetimes in dirty stripes, table below | (T) [numerical] | detection of the source may miss it |

**Lifetimes, median ticks**
| | ρ = 0.01 | 0.003 | 0.001 | 0.0003 |
|---|---|---|---|---|
| AND gate, only the device clean (one reading per 20 ticks) | 25 | 25 | 47 | 91 |
| Source E, only the device clean | 43 | 217 | 761 | 2,473 |

The gate fails early, roughly like ρ^(−1/2): its signals themselves cross dirt. The source lives like 1/ρ (ρL = 0.43 to 0.76).
| AND gate, ρ = 0.01, clean zone D | 20 | 40 | 80 | 160 | 320 |
|---|---|---|---|---|---|
| cube of half-side D | 31 | 51 | 93 | – | – |
| rod of 35 columns, half-length D | – | 51 | 93 | 181 | 355 |

The rod gives the same life as the cube for 35·(2D+1) instead of (2D+1)³ cells. At ρ = 0.5 and D = 160 the gate lives 162 ticks.
| Source E, ring of 10 columns clean | ρ = 0.05 | ρ = 0.02 |
|---|---|---|
| nothing clean but the device | 3 | 14 |
| ring clean over ±300 | – | 1,606 |
| ring clean everywhere, inner columns dirty | 1,705 | 4,261 |

About 85/ρ at both densities. The end comes when new sources form inside the tube (0.2 on average up to ±400 at ρ = 0.05, 4.5 up to ±1,700). At early times the loss is much rarer, near 0.14ρ² per tick for ρ·t = 20. Only two densities; the law is not settled. All values are for one box width and one seed.

## 3. Statements and proofs
**3.1 Armour.** Each skin cell has, inside R, two disjoint pairs of neighbours that always show opposite values. These give exactly two ones, the other two neighbours give 0 to 2. The sum is 2, 3 or 4, so the cell toggles, whatever the others do. Cells with all neighbours in R follow by induction. ∎ In stripes any closed ring of columns works: the cells above and below are like, the two ring neighbours unlike. The smallest ring around two columns has 10 columns. *Assumptions:* exact start in R: needed (control, 5 % wrong ring cells: spoiled at ticks 2 to 5). Law outside R: not needed.
**3.2 No finite shell, and a price.** In a finite set the last cell in the order (x, y, z) has at most 3 neighbours in the set. The criterion needs 4. So a finite protected set S₀ ⊃ S₁ ⊃ … loses at least one cell per tick, and |S₀| ≥ T + 1 if anything is still protected after T ticks. ∎ It concerns worst-case protection by this criterion. A lucky outside may be milder: a ring end in random surroundings decays by only 0.1 to 0.2 cells per tick [numerical, ring.py], in cleaner stripes faster, since signals run along the ring.
**3.3 Counter, use.** Every arrival moves E by one cell towards it. The trains that E sends out are shifted by the same amount, so any later train shows the count mod 3 [finite, check.py]. The whole count is in the position. Thus: taken in (each signal), kept (count), used (output depends on it). Order and content of the word are not kept. With independent dirt in the inner columns the height follows (cells above − cells below) only roughly: exact in 47 of 150 runs, within 2 in 131 [numerical, ρ = 0.02].
**3.4 Quiet space.** Outside a set C such that no outside cell has two neighbours in C, zeros stay zeros. So all change is confined to the closure of the wrong cells under "add a cell with two neighbours in the set". That is a union of separate boxes. Joining two boxes adds their sums of sides, minus at least 1. A box with sum of sides φ therefore holds at least (φ−1)/2 wrong cells of the start. If a box with φ ≥ m appears, one with m ≤ φ ≤ 2m appeared too. With density r = 2ρ of either slice its chance at a given place is at most (4e·m²r/9)^(m/3) ≤ e^(−m/3) for m ≤ 0.55/√r. There are at most (2T+1)³(2m)⁶ places within reach of T ticks. So for T ≤ exp(c/√ρ), c small, no such box exists. ∎ The method is that of Aizenman and Lebowitz for two-neighbour growth. *Then* a closed device box is never touched. Its evolution does not depend on the rest [Lean `sealed`], so it learns nothing about it. A connected box of V cells can give its device at most 2V bits, ever: counting.

## 4. Routes, controls, negative results
| Route | Verdict |
|---|---|
| Absorbing walls | impossible as absorption (reversible); not needed, the ring blocks without filling up |
| Finite closed shell | impossible with this mechanism (3.2) |
| Quiet zero space | very long safety, no news |
| Balanced patterns (sheets, tiles, 8×8) as natural shield | not driven deep; wrong cells beside a line stay and reflect signals (K2), so the reach for news should be about 1/ρ [reading] |
| Clean only the columns above and below | insufficient alone; ring needed too. Rod: works, linear cost |
| Device that turns arrivals into data | works: source E |
- Controls: signals of the other class break the counting law; without E no core appears; damaged ring fails; ρ = 0 never fails.
- My first tracker looked only 6 cells and 200 ticks around the last sighting and gave 392 instead of 1,705. Corrected; the numbers remain lower estimates.
- An attempt to prove the counting law by a closed list of local patterns failed: at widths 4 and 6 all patterns occur, at 8 I stopped.
- Down signals on column (0,1), or signals on a neighbour column, also shift E by one each, but the first one by two. With mixed signals on side columns the source was sometimes not found at the end.

## 5. Resource account per tick of life
| | AND gate in rod | Counter in ring |
|---|---|---|
| Preparation | 35 columns × 2 slices × 2 directions = 140 cells per tick | 48 cells per tick; 40 with dirty inner columns (then finite life) |
| Protection of helpers | the ring is itself part of the exact cells; it consumes nothing while inside the exact length | same |
| Repair | none; errors inside the rod are not repaired | arrivals are absorbed into the count, not repaired |
| Renewal | exact cells arrive from both ends at one layer per tick | same |
| Exported | words, echoes, trains | passing signals, trains that show the count mod 3 |
| News | two bits per 4 ticks at most, plus 2 per answer 1 | one signal per 2 ticks and side at most; keeps the count only |

## 6. Dynamics, preparation, assumption
Dynamics: ring blocks everything, counting, confinement in quiet space. Preparation: exact ring as long as the working time; source; clean words; independence of wrong cells for 3.4 and all tables. Assumption: none on the outside for results 1, 2 and 6.
**On the owner's question** [reading]: the disorder does not have to pass through the device. Sideways it is kept out for ever. What must keep arriving is order, one exact layer per tick from each end, along the same channel that brings the news. This holds for the constructions here. A universal statement for all devices is not proved.

## 7. Open, next step
(O) 1. Counting law for endless words; the line of result 5 is the place to prove it. 2. A device that needs no prepared ring in proportion to its life, or a proof that none exists. The bound 3.2 covers one mechanism only. 3. True law of the life with dirty inner columns at smaller ρ. 4. Join counter and AND: a gate whose answer depends on the kept count.

Files: check.py + check.log (60 s with LEAN set, 8 s without), lang.py (line rule; its main is the failed pattern search), raw3d.py (second program), words.cpp, inner2.cpp, dirt.cpp, ring.py, batch.sh and logs; lean/ (Armour, AndSafe, Line2 new; the others copied unchanged from U2 and #2145), lean.sh; search/ (exploration; needs lang.py on the path). Compile: g++ -std=c++17 -O3 -march=native.
