# X12. Opponent of W1 (origin of errors) and W2 (sustainable observation)
Raw rounded rule, q = 2, no noise added. ρ = share of wrong start cells per slice. (U) universal, (T) typical, (C) construction, (O) open. RULES.txt was written before the runs.
## 1. Verdict
1. The Lean theorems are right as stated. Several sentences around them say more than they prove (section 2).
2. Two lifetime laws of W2 are wrong. The AND gate lives about 0.035/ρ, not ρ^(−1/2). The counter in a clean ring with dirty inside lives far longer than 85/ρ: that number came from the tracker.
3. I did not refute "lasting safety and lasting news exclude each other". My best counterexample failed. It stays a statement about the tested constructions, not a theorem.
4. "Linear preparation" is partly trivial: N fresh bits need N bits in the start. The ring adds a constant number of cells per tick. The real price at fixed ρ is that this ring must be *free of errors*.
5. Survival restricts the surroundings only weakly. Surviving T ticks is an event of chance S(T), and it tells exactly −ln S(T) nats. For the counter this is about 1.25 ρT, for a reach that holds about T³ cells.
## 2. Lean statements against wording
| Statement | What it proves | Correct the wording |
|---|---|---|
| `copied` | one column, movers in one direction, no two at distance two | "Every law of such rows is a possible record", not "every law" |
| `wall`, `sealed` | ring columns exact at *all* heights on both slices | add "endless and exact" to W1 answer 3. W1 itself notes this only in the table |
| `calm` | background with 0, 3 or 6 ones at every cell; differences stay in a closed set | no density in it; exp(c/√ρ) is the proof on paper |
| `world_never_cleaner` | independent marks, ρ ≤ ½, sum over all cells *and* both slices, finite cell set, any fixed background | "never cleans itself" is false as a general sentence; see below |
| `armour` | region exact at the start, skin cells have two opposite pairs | fair; the region must be infinite (3.2 of W2) |
| `and_in_any_world` | the rod is exact at every height on both slices, words included; the law holds in the rod | "in any world *beside* an endless exact rod". The clean ends are hidden in "endless"; nothing is said about dirt inside or beyond an end |
| `peel_bound` | a list that shrinks at each step has length ≥ T | the geometry (some cell is lost each tick) is on paper, for this criterion only |

**Local cleaning exists** [finite, local.py] (C). On a 6×6×6 torus a background was found in which no single wrong start cell makes a certain cell wrong at slices 3 and 4. At ρ = 0.01 this cell is wrong with chance 0.75(3)ρ (mean of both slices), while the box average is 7.4ρ. So one place can be cleaned at the cost of others. **Whole-box cleaning exists for dependent marks** (C). Stripes with ρ = 0.01 have 15 % wrong after 120 ticks. The same history read backwards also obeys the rule and goes from 15 % to 1 %. Correct sentence: "independent wrong cells are never cleaned on average over the whole world."
**W1 answer 2 contradicts W1 section 6.** "The rule only transports and mixes; rate and correlation come from the preparation" cannot stand beside a rate that grows from 4ρ to 24ρ and an autocorrelation that grows from 0.01 to 0.5 by the rule alone. Only the *entropy* is bounded by the preparation. Say: early arrivals are a copy of the preparation; later the rule multiplies and correlates them.
## 3. Attack on "safety and news exclude each other"
**Construction** (C) [Lean, Mix.lean]. A rod of 3×4 stripe columns inside diagonal layers is an exact solution (`rod_in_layers`). The layers stay exact for ever, whatever happens in the rod (`outside_safe`). It holds for every set of columns such that each outside cell has its two x neighbours or its two y neighbours outside. So a signal-carrying rod and a calm world coexist and do not leak into each other. Control: two columns that touch along an edge do leak.
**What it does for a wrong ring cell** [finite, trap.log]. In stripes everywhere it splits and runs away (80 cells in 80 ticks). In the layers it stays within 5 cells for the 80 ticks run.
**Why it fails anyway** [numerical]. These trapped cells stand beside the signal line. For the three ring columns next to the line every tested position destroys or changes the signal of one parity class. For three more some positions do.
| all cells dirty, also the rod | life of the counter, ρ = 0.005 | ρ = 0.002 | flip at 100 cells noticed, ρ = 0.01 / 0.005 | flip at 301 cells |
|---|---|---|---|---|
| stripes everywhere | 78, 78, 98 | 357, 315, 341 | 0.98 / 1.00 | 1.00 / 0.94 |
| rod in layers | 74, 41, 62 | 238, 176, 278 | 0.55 / 0.64 | 0.06 / 0.20 |

(Medians of 64 worlds each, three seeds; flips within 900 ticks.) My rule R1 asked for five times longer life. It is shorter. News now comes from about 1/ρ only. Verdict: calm surroundings do not replace a clean ring (T, this rod).
**A reason, for one class** [proof]. A cell of a z-uniform, always toggling column passes on a single wrong z neighbour only if its four side neighbours are all opposite to it (side sum 0 or 4). So each line needs four side columns in stripe order. Their own wrong cells cannot be avoided at ρ > 0. Other signal carriers are open.
**Sideways entry** (U, for exact calm surroundings): impossible, by `calm`. News enters only through a prepared channel. Lines along x or y are possible by symmetry; each needs its own ring. **Moving device** [proof, ring of fixed cross-section]. For a life T the base of the light cone holds 2T+1 layers, wherever the device goes. No gain.
**Cost, three separate items**
| Item | Amount | Kind |
|---|---|---|
| the news itself | at least N bits of start entropy within reach for N fresh bits | U, counting |
| protection | counter 48 cells per tick (40 if the inside may be dirty), AND 140; with at most 1 bit per tick for each this is a bounded number of cells per *arriving* bit | C |
| freedom from errors of the ring | chance (1−ρ)^(40T) if left to luck | C |

So the ring is not expensive in cells. It is expensive because at fixed ρ it has an error about every 1/(20ρ) cells of length.
**Is linear protection necessary for any device?** (O). Only the first step is general [proof]: in any finite prepared region of any pattern, the last cell in the order (x, y, z) has three neighbours outside. By filling these the outside can change its number of ones by 0, 1, 2 or 3, and so decide whether it toggles. Hence at least one cell is exposed at once. That one cell is lost at *every* tick is not proved for arbitrary patterns. Stored news in a compact calm block (surface instead of length) is not excluded either.
## 4. Lifetimes, own programs (raw rule; line rule only where Lean `two_columns` allows)
| AND gate, only the device clean | ρ = 0.001 | 0.0003 | 0.0001 | 0.00003 |
|---|---|---|---|---|
| median tick (5–95 % bootstrap) | 47 | 135 (113–157) | 311, 355 (289–399) | 1,169 (971–1,279) |
| median × ρ | 0.047 | 0.041 | 0.031, 0.036 | 0.035 |

This is a 1/ρ law. W2's root law came from the first reading at tick 25, which sets a floor. Cause: the gate is hit from about nine columns, roughly 36ρ per tick (ln 2/36 = 0.02).
**Counter, only the device clean:** 0.3 to 0.7 per ρ, as in W2 (0.4 to 0.8). Confirmed; in the 3-D runs I kept fewer cells clean than W2. **Counter, clean ring, dirty inside.** W2: 1,705 at ρ = 0.05 and 4,261 at 0.02, "about 85/ρ". W2's tracker also demands that the *other* parity half is quiet at the source, although that half never interacts with it. With this extra demand my program gives 1,291 and 4,722. Without it:
| ρ | 0.05 | 0.03 | 0.02 |
|---|---|---|---|
| median tick | 7,200 and 10,700 (two seeds) | about 34,000 | about 60,000 or more (end of run) |

A raw 3-D run agrees: at ρ = 0.05, 114 of 128 sources stood at tick 3,000. The values depend on the tracker's window (6,900 to 38,900 at 0.05), so they are orders of size. The growth is steeper than 1/ρ; I claim no exponent. Weak point: a tracker can pass to another source nearby.
**But it does not count correctly then** [finite, numerical]. One wrong cell moves the source by 1 or by 2, depending on its class. With 6 random wrong cells the place is right in 47 % of 200 runs, with 12 in 26 %. "Alive" is not "counts right".
## 5. The counter as an observer: fair wording
- Kept: only the difference (signals from above) − (signals from below), for signals of one agreed class. Of N bits about ½ log₂ N remain. Order and content go.
- Kept *where*: as the place of the source on an endless line. No fixed finite device holds the count. If one side sends more, the source drifts away without bound.
- Readable at a fixed place: the count mod 3, from the phase of the outgoing train (confirmed for 0 to 7 signals).
- Only the train phase depends on the count; no second gate reads it yet. Fair name: "a moving marker that counts signals", (C), checked for finite words.
## 6. Survival as selection
**Identity** (U) [proof]. Let A be "device alive at tick T" and P the law of the start. The relative entropy of P(·|A) to P is −ln P(A). Survival tells no more than this.
**Lower bound** (T, independent cells) [proof]: S(T) ≥ (1−ρ)^(48T + const) in *any* surroundings, given the device cells. In an endless random world every such finite prepared piece occurs with positive density. So places where a device lives T ticks exist for every T, with density at least about e^(−48ρT) times that of the device pattern. An endless clean ring has chance 0. Whether endless life by other means has chance 0 is open.
**Measured** (T) [numerical], counter in stripes, ρ = 0.004:
| T | 100 | 250 | 500 | 750 | 1,000 |
|---|---|---|---|---|---|
| ρT | 0.4 | 1 | 2 | 3 | 4 |
| −ln S | 0.21 | 1.26 | 2.50 | 3.73 | 4.73 |

Survivors are lucky, not surrounded by order. Their ring had 0.88(2)ρ wrong cells up to height T/4 at T = 500, and the normal ρ beyond; columns outside the ring within 2 % of ρ. A clean ring would cost up to 48ρT nats; they paid 1.25ρT.
**Meaning.** (a) Survival does select preparations, but only by an amount linear in T, near the device's channel. (b) With an exact ring the selection of the outside is zero: the inside does not depend on it [Lean `sealed`]. The safest observer learns nothing about the world beside it. (c) This needs an ensemble with a known law. For one given world it says nothing. It does not show that ordered surroundings are physically necessary.
## 7. What may be said to the owner
| | Question 1 | Question 2 |
|---|---|---|
| Universal | no more entropy arrives than the start holds within reach; differences move at most one cell per tick; an endless exact ring lets nothing in | N fresh bits need N bits in the start; ring theorem; survival tells −ln S |
| Typical (independent marks) | on stripes arrivals look independent per column up to about 0.1/ρ, then cluster; stripes melt; calm orders hold up to exp(c/√ρ) | life ~1/ρ when device channels are dirty, on stripes and in the tested rod |
| Construction | rod in layers; local cleaning; reversed history | AND in an endless rod; moving marker; protection at constant cells per tick |
| Open | endless disturbance of a fixed region; exact melting law | a device that takes in news at fixed ρ for longer than about 1/ρ without an error-free channel, or a proof that none exists |

**Avoid:** "a reversible world never cleans itself"; "in any world" without "beside an endless exact rod"; "safety and news exclude each other" as a law; "85/ρ" and "ρ^(−1/2)"; "the observer retains the count" without "as its place"; "survival requires ordered surroundings".
## 8. Next step
A channel that tolerates errors: several lines with a majority, so that one trapped cell does not cut the news. That decides whether 1/ρ is a limit or only the result of single lines.

Files: Mix.lean, lean.log; check.py, check.log (22 s; LEAN optional); tube.cpp (3-D worlds, survivors), line.cpp, gate.cpp, trap.py, local.py, count.py, shift.py; logs news, life, surv, line, line2, gate, trap, local, count, shift. Computing: about 7 minutes.
