# W1. Physical origin of errors: does an unknown start act like noise?

Raw rounded rule, q = 2, no noise added. "Wrong" = differs from the undisturbed background. "Mark" = wrong cell in the two start slices. ρ = chance that a start cell is wrong.
Tags [Lean] [proof] [finite] [numerical] [estimate]. (U) any preparation of the stated kind, (T) typical for a named law, (C) construction, (O) open.

## 1. Answer
1. Yes, on some backgrounds and for some time. On stripes, independent marks reach a fixed site like independent errors with chance 4ρ per tick, up to about tick 0.1/ρ. Later they are no longer independent, and the stripes melt.
2. The rule only transports and mixes. Rate, bias, correlation and entropy of the arrivals come from the preparation.
3. Noise at a device is not forced. A closed ring of stripe columns shuts out every outside for ever [Lean]. Two other backgrounds hold independent marks in place for a time of at least exp(c/√ρ).
4. A reversible world never cleans itself: the mean share of wrong cells, taken over two successive slices, never falls below ρ (independent marks, ρ ≤ ½) [Lean].

## 2. Results
| | Statement | Kind, support | Weakest point |
|---|---|---|---|
| A | A row of movers in one stripe column runs unchanged if no two are two cells apart. The record of a site is the row read backwards. Every law of such rows is therefore a possible "noise" | U [Lean `copied`] | one direction only; several columns: `train_iff` in U5 |
| B | Stripes, independent marks: up to a failure chance C(ρt)² a site record equals independent errors, 4ρ − O(ρ²) per tick | T [proof 3.2], [numerical] | constant C not computed |
| C | Stripes stay ordered up to c/ρ at least: chance wrong at tick t ≤ p + Cp³, p = (2t+1)ρ | T [proof 3.2], step in [Lean `columns`] | c small and not computed |
| D | Melting time of stripes: T ~ ρ^−a, a between 1.26 and 1.36 | T [numerical, 6 densities, 2 widths] | a depends on the level chosen |
| E | A ring of stripe columns (each has two side neighbours in the ring) stays exact, and the inside never learns what is outside | U [Lean `wall`, `sealed`] | ring must be exact over the whole length; same principle as U1's `Shield` |
| F | Calm backgrounds (every cell has 0, 3 or 6 ones around it: empty space, diagonal layers). Differences stay in the closure "two wrong neighbours" | U [Lean `calm`, `empty_calm`, `diag_calm`] | lone signals do not run there |
| G | F with independent marks: chance that a cell is wrong at any tick up to exp(c/√ρ) is ≤ 2ρ + Cρ² | T [proof 3.3] | constants |
| H | Mean number of wrong cells after t ticks ≥ mean number at the start, ρ ≤ ½, any background, any second-order rule | T [Lean `world_never_cleaner`], exact check | independent marks; finite torus, then 3.1 |
| I | Independent marks: the chance that a box of side R contains a cell that is wrong at infinitely many ticks → 1 as R → ∞ | T [proof 3.1] | in F this is a mark that never moves, not an arrival |
| J | The record of any region holds at most the entropy of the start within reach, and at most b ln 2 per tick (b = its cells) | U [counting] | – |

**When is "independent errors" a good description?** For arrivals at different columns, yes. For single cells, no: a mover passes all cells of a column one after another, so neighbouring cells along z show the same error. "Error with probability d on every cell and tick, independently" is never right for a region. Right is: each column gets a mover from below and one from above, each with chance 2ρ per tick. This is a surface law (cross-section, not volume).

**Window on stripes** [numerical, L = 64] (rate/ρ; autocorrelation at lag 4):
| ρt | 0.02–0.05 | 0.05–0.1 | 0.1–0.2 | 0.2–0.3 | 0.4–0.5 |
|---|---|---|---|---|---|
| ρ = 0.001 | 4.01; 0.015 | 4.04; 0.017 | 4.55; 0.07 | 6.6; 0.22 | 17; 0.46 |
| ρ = 0.00025 | 4.13; 0.004 | 4.01; 0.007 | 4.85; 0.10 | 7.3; 0.26 | 21; 0.51 |

First hit of a 3×3×3 region: predicted rate 36ρ (9 columns). Found, −ln(chance of no hit)/(ρt) at ρ = 0.00025: 35 at ρt = 0.02, 34 at 0.05, 32 at 0.1. My rule R3 (all three measures) is met up to ρt ≈ 0.1 at ρ = 0.00025. At ρ = 0.001 it narrowly fails: the autocorrelation at even lags is 0.012 to 0.017, limit 0.01.

**Four families on stripes, ρ = 0.001** [numerical, 4 starts each] (rate/ρ early = ρt 0.03–0.2, late = 0.45–0.6; region not hit by ρt = 0.2; variance/mean of the number of hits per site)
| Start | early | late | not hit | var/mean |
|---|---|---|---|---|
| independent | 4.4 | 24 | 0.004 | 3.7 |
| close pairs in neighbouring columns | 4.8 | 24 | 0.018 | 4.7 |
| clumps of 8 | 14.4 (sources from the start; lag 6: 0.68) | 65 | 0.23 | 23 |
| marks only in every tenth column on average | 4.1 | 9 | 0.42 | 10 |
| one random word 8×8×64, repeated | 2.8 ± 0.7 | 2.7 | 0.31 | 5 |
| lattice, unknown phase | 3.7 | 3.6 | 0 (all hit early) | 9.5 |
| density falling like r^−0.5 | 1.8 | 1.4 | 0.035 | 3.4 |
| density falling like r^−1.5 | 0.37 | 0.03 | 0.26 | 1.1 |

So equal density does not mean equal noise. Clumps give more hits in fewer places. Repeated words and lattices did not melt in this window.

**Melting of stripes** (tick at which the wrong share passes the level, L = 64):
| ρ | 0.004 | 0.002 | 0.001 | 0.0005 | 0.00025 | 0.000125 |
|---|---|---|---|---|---|---|
| 3 % | 78 | 220 | 584 | 1,498 | 3,734 | 9,450 |
| 10 % | 171 | 420 | 1,041 | 2,551 | 6,216 | 14,940 |

Local exponents, low densities: 1.36, 1.32, 1.34 (±0.04) at 3 %; 1.29, 1.28, 1.27 (±0.03) at 10 %. Width 32 agrees.
*Mechanism.* Two movers that meet pass each other, and no close pair of marks among 168 tested becomes a source [finite]. Three marks can (U5, Lean). A source sends a mover every six ticks and turns further columns into sources at a rate proportional to ρ (2 active columns grow to about 4 by ρt = 0.5, for three densities) [numerical]. Counting triple meetings (rate ρ³) and this sideways spread gives T ~ ρ^−5/4 [estimate]. I had written down 4/3 before the run; that derivation counted sources as present from the start and was wrong. The data do not decide between 5/4 and 4/3.

**Other backgrounds** [numerical, one or two starts]:
| | behaviour |
|---|---|
| empty space | ρ = 0.003: 0.0031 wrong, constant to tick 20,000. ρ = 0.005: 10 % at about 10,000. ρ = 0.01: 10 % at about 110 |
| diagonal layers | ρ ≤ 0.007: constant to tick 20,000. ρ = 0.03: constant to 3,000. ρ = 0.05: 16 % at 2,000 |
| 8×8 (carries signals; one start each) | 10 % wrong at about 500, 2,400, 6,900, 12,200 for ρ = 0.03, 0.02, 0.016, 0.014, roughly ρ^−4 to ρ^−5. Slower than stripes, not absent |

## 3. Proofs
**3.1 (H, I).** *H.* A pattern with k wrong cells of n has weight ρ^k(1−ρ)^(n−k), which falls with k. A one-to-one map permutes the patterns. By rearrangement the identity gives the smallest mean of k. "Wrong" = world xor background is again a one-to-one map of the pattern. ∎ For a law that is not independent but invariant under shifts, with entropy s per cell, the wrong share d obeys H₂(d) ≥ s, because a local reversible law keeps the entropy per cell [proof, standard].
*Infinite space.* Up to tick t a site sees only a finite torus. On stripes all sites are alike (a shift exchanges 0 and 1, and the rule respects that). So P(wrong at t) + P(wrong at t+1) ≥ 2ρ for every t. *I.* Hence P(site wrong at infinitely many ticks) ≥ limsup ≥ ρ. The set of such sites is a shift-covariant function of independent marks, so it is non-empty with probability 1. Boxes exhaust space. ∎ On other periodic backgrounds take the mean over one repeat cell.
**3.2 (B, C).** Only marks within t of the site matter. In one parity half a column holds at most 2t+1 of them, so it is hit with chance ≤ p. By `columns` errors stay in the closure K of hit columns under "three side neighbours". Let c lie in K without being hit. In its connected part each added column uses three new edges, and a part of n columns has at most 2n edges, so at least n/3 are hit, and at least 3. Connected sets of n columns through c number at most (4e)^n. Summing gives Cp³ for small p. ∎ For B: with chance ≥ 1 − Cp² the column has at most one mark, and none if a neighbour column is hit. Then the record is that of a lone mark. The site is wrong at tick u ≥ 3 iff the mark sits in one of four cells (distance u−1 in slice 1, u−2 in slice 0). Different ticks use different cells. ∎
**3.3 (G).** By `calm` errors stay in the closure of marks under "two neighbours". The closure is a union of boxes. Two boxes at distance ≤ 2 merge, and the sum of sides of the new box is less than the sum of both. So a box of largest side m needs at least (m+1)/2 marks. If a cell lies in a closure box of side ≥ ℓ, some box with side between ℓ and 2ℓ is filled from inside. The chance for this within reach t is ≤ (2t+1)³(2ℓ)³(Cℓ²ρ)^(ℓ/2). With ℓ = c'/√ρ this is small up to t = exp(c/√ρ). Smaller boxes add 2ρ + Cρ². ∎ (Known method for this kind of growth; not claimed as new.)
**3.4 (E).** A cell with two clean side neighbours and two clean z neighbours counts 2, 3 or 4 ones whatever the other two are. So it always toggles. ∎
**3.5 (J).** The record is a function of the start. Independent marks: reach holds about (8/3)t³H₂(ρ), a region of b cells takes in ≤ b t ln 2, a share that goes to 0. One unknown word of 8×8×64×2 cells at ρ = 0.001 gives at most 65 nats for all time, whatever the record looks like: its entropy rate is 0. In class A the entropy rate of the record equals that of the row.

## 4. Controls and negative results
- check.py: own numpy program on the raw rule. Failing controls: an irreversible majority rule does clean (0.80 → 0.22); one wrong cell in the wall lets the outside in; ones two apart break copying.
- Torus length ≥ 2T + 64 in all melting and window runs. In "other backgrounds" too.
- First test of the source used a wrong parity and showed nothing. Corrected, repeated.
- The run "random slabs along z" had too few slabs and was discarded.
- Not proved: that every *fixed* finite region is disturbed again and again with probability 1 (stripes), or an upper bound for the melting time. The attempt by changing marks far away fails: one mover need not get through.
- No background with signals was found on which melting is absent. 8×8 is only slower.

## 5. Resource account
| | |
|---|---|
| Preparation | stripes in all of space, or: a ring of 8 to 16 columns exact over length 2t for a life of t ticks (grows like t, not t³). It is still endless for an endless life |
| Incoming | 4ρ per column and tick on stripes; nothing through a ring; nothing new on calm backgrounds up to exp(c/√ρ) |
| Finite / indefinite | stripes: finite, between c/ρ and the measured ρ^−1.3. Ring: indefinite if endless and exact. Calm: long, not endless |
| Not solved | a ring with wrong cells in itself, and its open ends |

## 6. Dynamics, preparation, assumption
- **Dynamics:** speed ≤ 1, splitting of marks, copying, trapping in calm order, sources every six ticks, the bound "never cleaner", at most b ln 2 per tick. Late in time also clustering of the hits: even independent marks give correlated ones.
- **Preparation:** ρ, bias, independence, correlation, entropy rate, the background (hence whether marks travel at all), any exact ring.
- **Assumption:** independence of the marks in B, C, G, H, I. H needs ρ ≤ ½. The rule has no source of its own: a start of entropy 0 gives "noise" of entropy 0.

## 7. Next step
1. A ring built in calm order with a density of marks: how long does it hold? This joins E and G. 2. Proof or counterexample for the fixed region. 3. An upper bound for the melting time of stripes.

Files: Quiet.lean, Wall.lean (core), Never.lean (Mathlib), lean.sh, lean.log; check.py, check.log; RULES.txt (fixed before; R2, R3 apply); sim.cpp (g++ -O3 -march=native -o sim), melt.sh, melt_all.log, melt.py, melt.out; window.py/.log; fam.py/.log; other.sh/.log; drop.sh/.log; pairs.py, mech2.py/.log; spread.py/.log.
