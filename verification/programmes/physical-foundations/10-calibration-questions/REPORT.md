# Three calibration questions in *GR*: combined report

27 December 2026. Report only: no manuscript, premise, count or GitHub record has changed. Numbers in brackets are lines of `papers/GR.md` at the current main.

## Short answer

| Question | Answer | Effect on *GR* |
|---|---|---|
| A. Is the thermal slope at zero frequency exact on a lattice? | Not in general. It is exact only in a special case. | H-slope stays an assumption. The correction is tiny, but its size depends on how short-wavelength modes start. |
| B. Why one ratio of energy to frequency for the horizon probe and laboratory matter? | It doesn't follow from *GR*'s listed calibration conditions. It would follow from one further condition, now identified. | [104] is right to call it assumed. |
| C. Is there a lattice count that depends on area alone? | Not if the count has finite range and reads only which sites are inside. Spheres are the exception that works. | The de Sitter calibration is unaffected. The patch-by-patch gravity argument is not supported by such a count. |

The formula for ħ and the 1/4 stay conditional, as *GR* now says. No numerical prediction changes. No new premise is needed to keep the present text; stronger claims would need one.

## A. The thermal slope

Model used: a free massless field in one space dimension, with lattice-type dispersion, ε the spacing, κ the surface gravity, c = 1.

**Exact case (proved in the model).** If the flow into the horizon is exactly linear and only one direction of travel is kept, the slope is 2π/κ at every frequency and spacing.

**General smooth flow (formal expansion, confirmed numerically; no error bound).** The relative shift at zero frequency is

ε²(κ²v⁗ − 4κv″v‴ + 3v″³)/(144κ⁴), with derivatives of the flow v taken at the horizon.

It can have either sign. Two separate derivations and my own control gave the same formula, and the critic reproduced it with a different solver.

**Exact de Sitter, which is where *GR* calibrates [56].** The result depends on how modes near the lattice cutoff start:

| Start | Far-region ratio | Detector at rest at the centre |
|---|---|---|
| Sharp ground state at the edge of the lattice's range | −(κε)²/32 | first order: up to about ±κε/4, sign varies |
| Adiabatic (gentle) start | −(κε)⁴/4608 | no order-(κε)² shift seen; below 3·10⁻⁷ at κε = 0.025 |

The critic argued for the first-order effect. I then computed it. That computation was made after the review and no one else has checked it. The adiabatic entry is numerical evidence, not a proof.

**Consequences.**
- [674] calls it open whether the departure vanishes at zero frequency. In this model it generally does not vanish. For the actual substratum the question stays open.
- [672] is an estimate, not a bound. For this one-dimensional dispersion the same reasoning gives 1/6 rather than 1/9, and one test flow gave 1/3.
- The size 10⁻¹²² in [56], [176] and [674] needs an adiabatic start. A sharp start gives about 10⁻⁶¹. Conditions (ii) and (iii) of H-Hawking don't say which start is meant.

**Literature (one search, after both derivations were fixed).**
- Published work on dispersive horizons finds deviations controlled by the width of the near-horizon region (arXiv:1108.1821, 1202.6015).
- A falling-lattice calculation reproduces the thermal result to within 0.5% (arXiv:hep-th/9908099).
- For de Sitter space (arXiv:1207.5961), the central detector's deviation is exponentially small and the far-region deviation goes as the fourth power. That paper uses dispersion of the opposite sign to a lattice, so it supports the pattern but doesn't settle our case.
- I didn't find our ε² formula. I read only selected passages, so this is no evidence of novelty.

**Still open:** three dimensions, interactions, and a lattice that must add sites as space stretches.

## B. One ratio of energy to frequency

**It does not follow (proved, at the level of the listed conditions).** The conditions constrain only the probe's transitions. An example with two different ratios satisfies all the rate and counting conditions. Whether a microscopic OI update can realise it was not tested.

**What would be enough (proved to first order in the coupling).** Suppose the probe and laboratory matter exchange quanta in a closed resonant process, and:
- the process has a nonzero amplitude;
- frequencies add;
- the counted energy is conserved.

Then the two ratios are equal. A chain of such exchanges carries the equality along. Sharing a horizon is not enough by itself, because the horizon can absorb a mismatch.

**What remains a statement about nature:** that such exchanges link the probe to ordinary matter, and that the energy counted at the horizon is the energy conserved in them.

**Different horizons.** Equality needs all the calibration conditions at each horizon, with the same c, G and entropy density. *GR* states the calibration for exact de Sitter only. For rotating holes at fixed angular momentum, the nearest-neighbour link count would change the ratio by 0.4% at spin 0.5 and 7% at spin 0.8, if the hole keeps its embedded shape in the lattice with its spin along a lattice axis. The critic and I computed this separately. It illustrates a dependence on shape and is not a prediction.

## C. What is counted

**Negative result (proved).** Take any count that has finite range, is the same everywhere on the cubic lattice, and reads only which sites are inside the surface. Its density depends on the surface's orientation. The same holds for weighted links of any length whose total weight times length is finite. Longer links reduce the variation (27%, 7.6%, 4.5%, … 0.24%) but never remove it.

**What still works.** On a sphere at rest in the lattice frame every such count is proportional to area. So the de Sitter calibration does not need a count that depends on area alone.

**What does not.**
- The slope that fixes ħ needs only the change of the count with area in the exchange.
- The formula ħ = c³ε²/(4Gσ) and the 1/4 also need that change to equal the average density. A fixed set of links gives no change at all, so this stays part of H-count, as [120] says.
- The local gravity argument [176] needs a density that is the same for every orientation and responds locally. These counts give neither.

**Ways round it, all with an added input.**
- Counting sites within a fixed Euclidean distance of the surface follows area for curved surfaces. The critic found this, and it corrected the investigator and me. It takes area from the Euclidean metric and adds a length. My check also shows that it fails on flat patches aligned with the lattice, where it ranges from 0.5 to 1.4 of the expected value.
- A specially built rule of unlimited range also works at leading order (the critic's proof, not run). Its weights are chosen to reproduce area.

## What could go into the text

These would be drafted in one round and reviewed before you decide on them.

| Place | Proposed change | New premise? |
|---|---|---|
| [90], [672], [674] | Say that the slope is exact only in the special case. Call 1/9 an estimate. Limit "open" to the actual substratum. | No |
| [56], [176], [674] | Say that the 10⁻¹²² size assumes an adiabatic start. | No, if stated as a condition of the estimate |
| [94], [104] | Keep "assumed". Add the exchange result as a conditional statement. | No |
| [114], [120], [172], [176] | Add the negative result for finite-range counts, and that spheres suffice for the calibration. | No |
| Appendix C 245 and the (FVB) simplification | Items left from the closing round. | No |

**Choices that would change premises. I recommend none of them now:**
1. Tighten H-Hawking (iii) to require an adiabatic start.
2. Replace the assumed universal ratio by the exchange condition as a named hypothesis.
3. Adopt a distance-based count.

The second is the most promising. It replaces a bare assumption with a condition that can be examined physically. I'd consider it only after a specialist has seen the argument.

## Limits

- All participants, including me, are from one AI family. The separation was procedural, not technical. This is not outside corroboration.
- The investigators and critics worked only from *GR* passages and records I selected. The closed passages stayed closed. No contact was made with Codex, #2064 or #2067, and their contents were not opened.
- My plan, expectations and control calculation were fixed by hash before I opened any answer. My expectations had missed the distance-based count.
- One of my control runs and some investigator and critic runs failed. They are recorded and were not used.
- "Proved" means argued step by step and checked by a critic. Nothing here is Lean-verified.

## Resources

Started about 13:06 UTC. Seven sessions besides this one: four investigators and three critics. Estimated cost of those seven: about $8.20. That is an estimate, not a bill, and it excludes this session.
