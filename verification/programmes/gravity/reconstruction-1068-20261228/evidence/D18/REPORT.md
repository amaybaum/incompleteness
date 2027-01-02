# Report D18: which rule would keep an exact energy?

Processor time 0.2 of 15 s. One sealed sheet; predictions held. Proofs in `PROOFS.md`, unreviewed. Test worlds only.

## Answer
On whole numbers in d ≥ 2:
- **Wave rules of the form "sum over links minus the past" can't do it** if each link push can take every whole-number value.
- **Block rules can, for strong waves:** exact non-negative energy, one-to-one, local, and as close to a chosen linear wave as wanted.
- **Weak disturbances always stay few particles.** They can't spread as waves.

On real numbers an exact non-linear wave rule exists.

## 1. One function per link *(proved on paper)*
Rule: x″ = g(x) + Σ_links G(x, x_m) − x_before. *Hypothesis:* for each own content, G takes every whole number as x_m varies.
> **Theorem 1.** If an additive finite-range E is kept and couples cells, then G is linear in the neighbour's content, with slope ±1.
> **Corollary.** If the empty state is kept, no kept E is at least κ > 0 per non-empty cell.

- *Reason:* direction 13's argument carries over. With slope ±1 a single unit grows without limit, as critic K1 remarked.
- *Leapfrog* is included.
- *Obstacle:* clipped, bounded or steeper pushes: open.

## 2. Real numbers: an exact non-linear law *(proved; computed)*
> x″ = (S − μx)/(K + γx²) − x_before keeps
> E = Σ [K(x² + x_b²) + γx²x_b² + μ x x_b − x_b·S], x_b = x_before, in every dimension.

- E ≥ 0 if γ ≥ 0 and 2K ≥ 2d + |μ|. For K = d, μ = 0 weak long waves have speed 1/√d in all directions; γ = 0 is OI's rule without rounding.
- Drift in 300 ticks: 5·10⁻¹³ (d = 2, 3). Control with γ|x|: hundreds.
- No conflict with direction 13: the own content enters separately.
- *Whole numbers:* only slope 1/K = ±1 survives, and then E is indefinite for d ≥ 2.

## 3. Does exact energy force scattering?
**For weak disturbances, yes** *(proved)*. If each non-empty cell costs at least κ, a state of energy e never has more than e/κ non-empty cells. A linear whole-number law of this kind has only finitely many speed vectors (direction 11). Whole-number maps that keep Σx² are permutations with signs.

**For strong waves, no** *(proved, using a known theorem recalled from memory)*:
> **Theorem 2.** For every rotation or reflection O of n ≥ 5 numbers there is a one-to-one map of whole-number vectors that keeps the length exactly and deviates from O by a share that goes to 0 as the length grows.
> **Theorem 3.** So any linear wave law built from such on-site maps and shifts is the strong-wave limit of a local one-to-one whole-number law with exact energy Σx².

- *Reason:* large shells hold many evenly spread vectors.
- *Example:* two copies of the Weyl walk, eight numbers per cell, d = 3.
- *Check, five numbers, 1 − (2/5)J:* mean distance to the nearest vector of the same length.

| Length² | 1 | 3 | 10 | 30 | 60 | 120 |
|---|---|---|---|---|---|---|
| relative error | 0.89 | 0.52 | 0.25 | 0.16 | 0.14 | 0.10 |

- *Objections:* existence only. The map isn't explicit, has no proved error rate, and may lack cubic symmetry. The energy sits on the cells; coupling enters through the motion. The table shows nearest vectors, not a finished map. A finite-alphabet version is missing.

## 4. Is k² fading forced?
**Not as a general theorem.** By Theorem 3, for each wavelength and duration a strong enough wave loses as little as wanted.

**Open:** one law, fixed strength, unlimited time. *Argued:* the shell error then feeds noise at a rate that doesn't vanish for long waves, so content waves do *worse* than k². Only kept sums keep long waves; for these k² is expected, not proved.

## 5. What OI would have to change (neutral)
Any of these gives an exact energy:
- **Unlimited precision:** drop the rounding. Price: infinitely many states per cell, or a growing memory.
- **Another rule on whole numbers:** a reshuffling at fixed energy, then motion. Price: at least five numbers per cell in this construction, a chosen table, coherent waves only at large contents, noise.
- **A gas:** explicit and finite. Price: only sound in a filled background, fading like k².

The present form with rounding has no exact additive energy. None of the changes follows from OI's present premises.

## Known results *(from memory, provisional)*
Section 2 is the many-cell form of the McMillan and QRT maps. Even spreading of whole-number vectors: Pommerenke. I can't check novelty.

## Level and inputs
Section 1: impossibility for a class. Sections 2–3: existence. Supplied: the wave law to be imitated, the form Σx²; F9. No metric, no gravity.

## Recommended question
**How large must contents be for coherence over T ticks, and does a table with full cubic symmetry exist?** *Shown wrong as a way out* by a proof that the best one-to-one map keeps a relative error of order one at contents OI can afford.

**First for the critic:** `PROOFS.md` 1B, then Theorem 2.
