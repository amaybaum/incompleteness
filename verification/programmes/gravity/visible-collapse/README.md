# What remains predictable across a smooth horizon?

Research draft for #2168. Goal link (§A.47) — For OI physical foundations and gravity, decide what complete effective data, a microscopic state and a finite observer can each determine in the visible-collapse example. Preserve the priority of #914 and #1973.

## Experiment and scope

Use [Vacuum gravitational collapse I](https://www.alphaxiv.org/abs/2612.cosmic-censorship.pdf), 30 December 2026, as a conditional test. Sections 1.1, 1.5, 7.1 and 7.5 provide different inputs. The initial data fix the maximal globally hyperbolic region. Across a regular piece of its boundary, consider the possible early tidal records on one parallel axis of a freely falling observer. A signal here means a geometric reading. Reception with a usable error margin is a separate requirement.

## First reduction

Fix a crossing observer, axis and two labelled continuations. Write D for the difference of the readings and take crossing time zero. For positive h inside their common smooth interval and n at least one, Taylor's integral remainder gives

    sup_{0 ≤ t ≤ h} |D(t)| ≤ (h^n / n!) sup_{0 ≤ t ≤ h} |D⁽ⁿ⁾(t)|.

The common past sets every initial derivative to zero. The last supremum tends to zero by continuity. Thus even the peak contrast is o(h^n) for each fixed n. For additive errors bounded by η, a gap at most 2η admits the midpoint as a common answer. This says nothing about a uniform delay across launches, a detector that amplifies before adding noise, or a minimum spacetime scale.

## Three tests

| Starting point | Alternative to try to break it | Decisive check |
|---|---|---|
| Common effective past and different later readings | Hidden program, finite local seed, extended environment | Count physically available inputs to a fixed law before a deadline. Separate a representation from selection by gravity. |
| Repeated regeneration of waves on shrinking scales | Parallel computation, variable clocks, arbitrarily cheap stages | Identify a necessary resource that cannot be reused, or construct a bounded schedule that evades the proposed obstruction. |
| An exact trace separates futures | Noisy adaptive samples, bounded records, coarser targets | Separate exact recovery of an entire label from a guaranteed answer to one finite question. |

Compare with the finite-history discussion of Main §3.4 and the hypotheses of OIBridge.FiniteSummary, RecordFibreIdentification and RecursiveFiniteFactor. A refinement on a fixed finite list alone does not implement a detector.

Use #2031. A productive branch must change a prediction or expose a missing condition beyond this reduction. Record alternatives, numbered derivations, counterchecks and proof boundaries. A non-author tests each pushed result. Physical realization, mathematical sufficiency and empirical support are separate judgments. No postulate or manuscript changes.

## Results and how to check them

| Question | Conditional result | What remains open |
|---|---|---|
| [One underlying law](Completion.md) | Countably many finite-dimensional, locally Lipschitz preparations miss some of the selected full traces. A shift attains the finite digital capacity. | A law selecting a single continuation, or using genuinely infinite-dimensional fields, escapes that exclusion. |
| [Cost of collapse](Scales.md) | Reproducing alternating curvature signs at margin r costs at least 2r of output variation per switch. | A physical bound on the geometric output, independent of any detector. |
| [Two candidate futures](Observations.md) | Under the stated drift model, either a common report defeats all sampling or at most two readings suffice. | A realizable clock and calibrated receiver. |
| [Approximate recovery](Resolution.md) | For any fixed accuracy in the chosen metric, finitely many sample bins suffice for some positive tolerance. The final output count is sharp. | The inverse calibration, the sample cost and an invariant label metric. |

These results apply to different physical questions. The sign changes occur on the singular emitter. They do not provide unbounded information to the smooth receiver. Conversely, a receiver's uncertainty does not imply that an underlying trajectory branches. The full-trace exclusion is a demand on a theory that represents every allowed future, stronger than asking which futures an underlying theory actually permits.

The four notes here use the external result as a hypothesis. For the formal parts, use the pinned toolchain in verification/lean-mathlib. Run `lake exe cache get` and `lake --rehash build VisibleCollapse` there. Each argument states which claims the corresponding file covers. The ordinary default build includes the target, and the release gate checks declared axiom reports. The geometric inputs, analogue exclusion, label count and physical interpretations remain outside those Lean statements. No proof of cosmic censorship or of its failure is attempted here.
