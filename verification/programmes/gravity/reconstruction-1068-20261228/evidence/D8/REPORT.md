# Report D8: why should all kinds share one push?

Start 16:08 UTC. Processor time 146 of 150 s. Three sheets sealed before their runs. Proofs in `PROOFS.md`, unreviewed. Part 1 is in `CHECK-K1.md`.

## Answer
- "One carrier, same transport, interaction inside a cell" is **not enough**. It protects one speed only as far as the on-site steps are weak.
- In **one dimension** two counting rules do protect it: *each content moves exactly one whole cell per tick*, and *interactions count encounters of opposite movers, not ticks*. In my test unequal couplings then gave no visible split, even inside interacting noise.
- In **two or more dimensions** the whole number protects masslessness, not the speed.

## 1. What holds for the whole class *(proved)*
Tick = common transport W, then an on-site step exp(−iM). Any dimension, any number of kinds.
- For ‖M‖ ≪ k ≪ 1 all kinds have speed c + O(‖M‖/k + k). M may mix kinds.
- The inertial speed (d(ω²)/d(k²) at rest) agrees **only to first order** in general. For D2's walk c² = cos²θ·(1 + m tan θ + …).
- It is second order if a sign rule exists that leaves W alone and reverses M.
- *Counterexample:* turns +δ and −δ in alternate ticks. The visible mass is zero, but the speed is cos δ. **What counts is the strength of the on-site steps, not the mass.**

## 2. Never waiting *(proved, linear laws)*
**Theorem.** Suppose each kind has two components, steps of one symmetric type (all of length R), and never waits. Then in d dimensions, for all kinds, with cubic symmetry:

> cos ω = cos m · Φ(k), c² = (R²/d)·m cot m = (R²/d)(1 − m²/3 − …)

- Φ is a pure count over steps. Speeds differ only through the mass, at order (mass × cell)².
- Nothing has to be small. Equality follows from counting.
- *Both conditions are needed.* With waiting, any speed is possible. With a hidden inner clock (four components), so is cos δ.
- OI's free wave rule belongs here; *SM*'s known deviation m²/6 in c is this formula. The interaction isn't covered.

## 3. A whole number that fixes the speed
**One dimension** *(proved)*
- A single one-way content with finite reach per tick has a **whole-number speed at every k**. No small reversible local change can alter it. This is the index of the shift.
- With several components only the *sum* of speeds is whole: 1 + cos δ and 1 − cos δ add up to 2. At the largest possible index, pure shift is forced.
- *Interacting:* let the on-site step be nonlinear, of any strength, keep right and left contents separately, and respect their two phase symmetries. Then every content moves exactly one cell per tick in any state. In white noise the mean wave is e^(−ikt) times a factor that doesn't depend on k. **No speed-shifting term arises at any strength.**
- Mass is what breaks this, by turning right into left. If the interaction doesn't notice the sign of L, corrections are even in m.

**Where it fails**
- *Two or more dimensions (proved):* a single one-way content has one fixed drift direction, so no round cone. A round cone needs two components. Then c = 2 cos δ can be chosen freely, without mass, handedness unchanged. The whole number protects the lack of mass only. (My example is round only at first order in k.)
- *Continuous time:* any speed is allowed. Ticks with strict reach are essential.

## 4. Which interactions *(formal argument, then test)*
Turns and encounters between opposite movers are *events*. A stretch of one light direction and an equal shrinking of the other leaves the number of events unchanged. So boost symmetry comes out of counting, order by order, for every mass and coupling. Two contents that move together share a cell for ever; a phase per tick then adds up and breaks this.

**Test:** exactly stationary interacting noise, equal masses 0.2, couplings **0 and 0.1**.

| Carrier and coupling | Split of c² | Fading per tick |
|---|---|---|
| split step, any density (D2; with weak conversion) | 0.052 ± 0.006 | 0.085 |
| whole-cell step, any density | 0.204 ± 0.010 | 0.074 |
| **whole-cell step, opposite movers only** | **−0.0007 ± 0.0003** | 0.007 |

At mass 0.1 the last row gives −0.0006 ± 0.0004.
- *Failed prediction:* I had sealed that the whole-cell step alone would reduce the split. It made it larger. The opposite-mover rule came afterwards, under a new sheet; that prediction held.
- Fading isn't cured. Only one coupling strength was run.

## 5. Bound pairs *(numerical)*
Two carriers bound by an on-site phase; the pair is the new kind.

| Carrier mass | 0.1 | 0.05 | 0.025 |
|---|---|---|---|
| ordinary pair, 1 − c² | 0.090 | 0.045 | 0.022 |
| single carrier, 1 − c² (formula) | 0.0033 | 0.0008 | 0.0002 |

- **Bound patterns agree only to first order in mass × cell,** about 0.9 m.
- A second pair state has mass about m² and c² → 1.94, apparently towards 2. It seems to mix positive and negative frequencies *(argued)*, so I don't count it as an ordinary particle.

## 6. Independent of the wished result?
| Property | Own reason? |
|---|---|
| strict reach per tick | yes, basic to a net |
| never waiting | partly: a counting rule, tied to the two-coloured net in *SM* |
| right and left kept apart, except for mass | partly: it also keeps kinds light |
| only opposite movers interact | partly: "a meeting counts once"; still a choice |
| one component per one-way content | no: a restriction on hidden structure |

The speed is then "one cell per tick" for all, which my original question excluded as too easy. New here: masses and unequal couplings can be added without tuning.

## Known results *(from memory, provisional)*
- Index of one-dimensional walks and reversible automata: Kitaev; Gross, Nesme, Vogts and Werner; Kari.
- Counting turns: Feynman's checkerboard. Light-cone lattices: Destri and de Vega. Interacting pairs: the Thirring walk of Bisio and co-workers.
- In effective field theory unequal speeds are marginal terms. Section 4 is the known boost-weight rule in counting form.

## Level and inputs
Sections 1–3: proved for their classes. Section 4: level 2, one world, one dimension, no non-author check. Supplied: two directions, phase symmetry, masses and couplings. No metric; F9: ticks, one-to-one rules.

## Recommended question
**Does a three-dimensional net allow a rule in which interactions count meetings of light lines, so that no speed-changing term can arise?** *Shown wrong* by a proof that every isotropic, finite-reach, massless carrier in three dimensions admits a symmetric local change of its speed. Section 3 already shows this without full cubic symmetry in tick time.
