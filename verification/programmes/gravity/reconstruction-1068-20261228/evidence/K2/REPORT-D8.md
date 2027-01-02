# Critic K2 on direction 8
Programs: `h1.py` (own simulation), `h2.py` (search in three dimensions); 61 s.

## Verdicts
| Claim | Verdict |
|---|---|
| P1 | CORRECT |
| P2 never waiting | formula CORRECT; **for two-component carriers in d = 3 the class is empty** for the usual step sets |
| P3(a), (b) | CORRECT |
| P3(c) | CORRECT for what it needs |
| P4 | CORRECT, but nearly the assumption itself |
| P5 event counting | UNDECIDED as a proof; survives my tests to about half a per cent of c² (gn ≤ 0.35) |
| "Split 0.204" for the ordinary coupling | **WRONG as a speed**: depends on the time window |

## 1. P2
The steps hold: the determinant is a single power, symmetry removes it, the trace is real and equal on the orbit, so cos ω = cos m·Φ. Unitarity must be stated; "trace condition below" is unclear.

**What carries the equality.** That all kinds use the *same* step set, so the same R. A kind with steps of length 1 and one with steps of length √3 both "never wait", and their c² differ by a factor 3. The common speed R/√d is supplied. The theorem's content is that mass changes it only by m cot m.

**In three dimensions the two-component class is empty.** Write U = α Φ + i n·σ; unitarity needs |n|² = 1 − α²Φ².
*Proof for the six steps ±e_i.* n = Σ(a_i cos k_i + b_i sin k_i). Comparing terms gives, for i ≠ j: b_i·b_j = 0, a_i·b_j = 0, a_i·a_j = −α²/9; for each i: a_i·b_i = 0 and |b_i|² = |a_i|² + α²/9. If α ≠ 0, the three b_i are non-zero and orthogonal, so they span space and every a_i = 0. Then α = 0: contradiction. ∎
For the eight steps (±1,±1,±1) the same kind of comparison on the corners of a cube forces α = 0. With twelve steps a numerical search finds no solution (misfit 0.05 or more; in two dimensions it finds one to 10⁻¹³). Only α = 0 remains, a flat band without motion. This fits known no-go results *(from memory)*.
So in d = 3 the formula covers only the real second-order rule x″ + x_before = 2cos m·Φx. "In d dimensions" must say so.

## 2. P4
(i) says: R moves one cell per tick, and nothing on site changes |R|². So |R|² moves one cell per tick. That is the definition. (ii) adds a little: the mean *wave*, not only the content, has no k-dependent factor. It needs white noise. Any speed below one cell per tick is excluded by hypothesis, not by the result.

**A stronger exact statement that isn't a definition** (mine, unreviewed):
> *Let a linear wave of any mass m meet white (Gaussian) noise of strength n per cell, of other contents that don't turn, by any phase g|L|² on R and g|R|² on L. Then its mean response is exactly the free response times (1+ign)^(−t).*

*Proof.* Sum over zigzag paths. A noise L-line is labelled by v = x+t, an R-line by u = x−t. Along a path v grows on every R-step and stays fixed on L-steps; u falls on every L-step and stays fixed on R-steps. So each noise line is met at most once. Every tick contributes one independent factor ⟨e^(−ig|·|²)⟩ = 1/(1+ign), whichever way the path moves. ∎
Speed and mass are untouched at any strength, for every k. For same movers the wave stays on one line; its phases add up, and the proof fails. This is the true core of "count meetings, not ticks". Test at gn = 0.6, m = 0.4: fading 0.1529 (theory 0.1537), mass 0.3996(9), speed factor 1.002(4).

## 3. P5
**Not a proof.** Scaling covers convergent terms only.
- *The leading terms already diverge.* The mean density n per cell gives a frequency shift gn; its square gives fading ½ln(1+g²n²) per tick. Both single out the rest frame. They spare the speed only because R and L are hit equally.
- *Dangerous term:* R*∂ₓR has a pure number as coefficient. P4(ii) excludes it at m = 0, in white noise only. With a filled sea and an ordinary band cut-off, opposite-mover coupling does change the speed at second order *(from memory, one-dimensional electron models)*. Other states aren't covered.
- *"Even in m" isn't "second order".* |m| is even. The report's own bound pairs, also with opposite movers only, give 1 − c² ≈ 0.9 m.

**Own simulation.** Different code and estimator: whole response matrix, fitted mass, speed factor s (s = 1 means c² = M cot M). Control g = 0: exact.

| Opposite movers only | m | s − 1 |
|---|---|---|
| two kinds, unequal densities 1.5/0.5, cross-coupling 0.15, own coupling 0.2 / 0 | 0.3 | +0.0024 ± 0.0006 |
| same run, second kind | 0.1 | +0.0012 ± 0.0003 |
| gn = 0.2 | 0.3; 0.15 | +0.0006(4); +0.0004(2) |
| gn = 0.3 | 0.6; 0.3 | −0.0012(16); +0.0018(4) |
| gn = 0.35 | 0.4 | +0.0024(10) |
| gn = 0.7 | 0.4; 0.2 | +0.007(3); +0.001(3) |

**The rule survives where the author didn't test it.** But "no visible split" is too strong: small positive values of up to 4 standard deviations appear. I can't tell a cell correction from a fit error.

**The control.** Same world as the author's (m = 0.2, g = 0.1, phase from any density), phase-slope estimator:

| Window (ticks) | 3–18 | 6–30 | 6–39 |
|---|---|---|---|
| shift of c² | −0.060(7) | −0.125(14) | −0.181(28) |

My whole-matrix fit gives −0.010(3). So the control does fail, but not by having another speed: there is **no wave with a definite speed**, since the fading isn't exponential. "Split 0.204" must go.

**Fading ruins the limit.** The rate ½ln(1+g²n²) per tick doesn't fall with m. For fixed noise per cell and m → 0 a wave dies long before one oscillation. Speeds are then protected for waves that don't live.

## 4. P3(c)
Correct: c = 2cos δ, checked numerically (1.5297 at δ = 0.7). First order is enough to show that finite reach, no mass and handedness don't fix the speed. It isn't enough for "no symmetric rule does": here directions differ by over 4% at k = 0.1, falling only like k. State that a cubic-symmetric example is missing.

## 5. Issue 2030
**It doesn't explain a common speed.** "One cell per tick for every kind" *is* the common speed. What is new is protection: in one dimension, masses and unequal couplings needn't be tuned, if only opposite movers interact. No three-dimensional version is known, and the two-component one is excluded for the usual steps. Bound patterns agree only to first order.

**The one sentence that survives:**
> *In one dimension, if every content is given one cell per tick and phases arise only when opposite movers meet, then unequal masses and couplings leave the common speed unchanged: exactly for a test wave in non-turning white noise, and within about half a per cent of c² in simulations of interacting noise (gn ≤ 0.35).*

New: modest (checkerboard and light-cone lattices are known). Important as a guide, not as an answer.

## Required changes
1. P2: say "same steps for all kinds" is supplied; restrict d = 3.
2. Withdraw 0.204 as a split.
3. P4: call it a consequence of the definition; add the path theorem.
4. P5: "heuristic"; name the divergent terms and the |m| point.
5. Say that fading doesn't vanish with the cell size.
