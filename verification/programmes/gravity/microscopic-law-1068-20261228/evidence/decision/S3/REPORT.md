# Report S3: other microscopic laws
36.6 of 140 s used. Proofs: `PROOFS.md` (no critic yet).

## Answer
**No law was found that passes criteria 2 and 3 as written.** Linear laws are excluded. For nonlinear laws the natural way to beat sound is excluded too, but one gap stays open. One new law fades like sound, but as weakly as one likes. The wave is built into its table.

## Results
**A. Linear laws, even count** *(proved on paper; core checked by Lean)*. For every additive law on finite cells, local quantities at two moments are linked, after some time, only through patterns that slide exactly. There are finitely many velocities. So no wave has one speed in all directions, whatever the number of values.
- Also covered: even counts on closed invariant groups. Not covered: three or more moments, other starts.

**B. Exactly closed wave laws** *(proved on paper)*. If local quantities with finitely many values obey a closed linear law exactly, all their waves slide with finitely many rational velocities. This holds for every one-to-one law, linear or not. The exact wave rule is impossible for any local quantity.
- *Lead corrected:* the number of cells involved is bounded, not the number of coefficients.

**C. Nearly closed laws** *(proved on paper)*. Suppose flows are linear in bounded densities, except for local, bounded differences in time or space. In d ≥ 2 no non-zero speed is then shared by an open set of directions.
- It needs neither the even count nor a one-to-one law. It excludes loss of order k⁴ from such differences.
- *Reason:* focused waves would exceed any finite capacity.

**D. The proposed criterion for "loss smaller than k²"**
- *Proved:* such a loss requires the troublesome part of the flow to be a time-difference G∘F − G plus a space-difference, with G square-integrable.
- *Refuted:* that G must be local. Counterexample: particles turning round at frozen walls.
- *Open:* whether the condition suffices, and **whether an unbounded, non-local G allows an isotropic wave with less loss than sound.**

**E. Best counterexample attempt.** Each cell holds one number per neighbour, as in the transmission-line form of the wave rule (report 4.11). Now the numbers are bounded, and hidden labels make the even count look like a bell curve of width s. The law is one-to-one and local, keeps sum and momentum exactly, and leaves the even count unchanged.
- *Proved:* the spreading of waves stays bounded up to any chosen time, if s is large enough.
- *Simulated* (loss rate = ν k²/2):

| Dimension | s = 1 | s = 2 | s = 4 |
|---|---|---|---|
| 2 (better table) | 0.037 to 0.040 | 0.010 | 0.0024 to 0.0029 |
| 3 (simple table) | 0.19 | 0.10 | 0.055 |

- The exponent stays 2 (wavelengths 16 to 64 in d = 2, 16 and 32 in d = 3). Speed is within 0.4 % of the wave rule. d = 3: one run each.
- *Extrapolated, not tested:* in d = 2 the loss falls like 1/s². A 1 TeV photon's range would need s ≈ 6·10¹², about 43 binary digits per number, plus labels.
- **The exponent 3.5 assumes a loss strength near 1.** The criterion as written is still missed.

**F. Higher-order carrying** *(one-to-one: proved, tested)*. Every order m works on unbounded whole numbers. Long waves are heated like ω^(2m) *(simulated)*.
- *Price:* total heat rises: 0.074, 0.148, 0.35, 0.89 for m = 0 to 3.
- With values mod q, order 2 usually died **sooner**: half the wave was gone after 209, 335, 1,250 ticks (q = 64, 128, 256). Without carrying it lasted over 6,000, over 6,000, and 3,405.
- It needs a cold start: in the even count the wave was gone after one tick.

## Criteria
| | E: many-valued gas | F: carrying |
|---|---|---|
| 1 no answer by hand | **missed**: table copies the wave rule | **missed** |
| 2 one speed | met for long waves (exact target law; simulated along axes only) | met on unbounded numbers |
| 3 range | **missed** (exponent 2), strength adjustable | on finite values missed |
| 4 usable energy | partly: the kept sum; the squares aren't kept exactly | missed |
| 5 forms by itself | background yes; waves untested | missed: cold start |
| 8 robust | **missed**: another table faded about 14 times faster | missed |
| 9 close to OI | wave rule yes; basic rule no | partly |
| 6, 7 | untested | untested |
| 10 checkable | good | good |

**Selection:** no OI principle picks s, the labels or the table. Infinitely many are equally good.

## Failed attempts and predictions
- Carrying: the first run had a sign error, in the second an end effect hid the slopes. The third gave exponents 1.05/1.03, 2.03/1.77, 3.01/2.77 (predicted 1, 2, 3; limit 0.15 missed twice) and −0.36/−0.11 for the control (predicted 0).
- Lifetime ∝ q² failed.
- Gas, s = 4: 48 % above prediction (limit 35 %). With finer labels: 9 to 24 % above the corrected one.
- Gas control: 14 to 15 times faster, not 30.

## Strongest objection
E is the wave rule in disguise, tuned to about 40 digits. It shows that finite capacity doesn't forbid long-lived waves, not that OI produces them. It also has a state of rest.

## Second round
1. Close the gap in D: exclude unbounded G, or construct it.
2. Decide whether criterion 3 should state range instead of exponent.
3. Ask whether any principle selects a table with tiny loss. **Without one, stop approach 3 as a derivation from OI.**
