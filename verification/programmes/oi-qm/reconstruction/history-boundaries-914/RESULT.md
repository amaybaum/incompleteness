# Which history rule limits an outside observer?

**A positive prediction error first appears at R among the three conditions tested.** For the exact [#1934 table](https://github.com/amaybaum/incompleteness/blob/edeb9824bfb6243752ea4d58294f3a2244b2c0d5/verification/programmes/oi-qm/reconstruction/five-sectors-914-20261213/RESULT.md#L11) and [#1937 exterior record](https://github.com/amaybaum/incompleteness/blob/edeb9824bfb6243752ea4d58294f3a2244b2c0d5/verification/programmes/oi-qm/reconstruction/outside-record-914-20261213/RESULT.md#L15), a perfect earlier guess survives conditional no-signalling and even a common strongly positive description of the histories. Requiring that the same description respect the specified outcome-controlled choices in both orders gives

$$
1-G\ \ge\ \frac{2}{105}\ \approx 1.90476\%,\qquad G\le\frac{103}{105}.
$$

This is a guaranteed error on the **scored events**. Its sharpness is open. The finite-dimensional quantum realizations of #1937 meet R, so the same guarantee applies there and improves the earlier sufficient floor of about 0.0744%. No new data or selected preparation probabilities enter this comparison.

**Goal link (§A.47).** As an embedded observer changes through its own observations, what necessary restrictions govern which distinctions it can acquire, retain, combine and use together in subsequent physical actions?

[Owner scope](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7712851922) · [Plan](PLAN.md) · [Plan review](PLAN-REVIEW.md) · [Admission and controls](ADMISSION.md) · [Lean evidence](BUILD.md)

## One calibration, three tests

An exterior observer pools all available fragments and privately commits a guess 3 or 1. Only then are the two independent settings drawn, independently of the preceding state. On Alice's old setting 3 or 1, use the event B to score the guess of that setting. Average the two conditional success rates with equal weight. Each B denominator is 2/5. The two events are tested on separate runs. The residual sector stays in the experiment. There is no early measurement of a label, no feedback, no missing wing returns and no selection by successful guesses. [Complete counts and scoring](E3.md) specify the interface.

| Requirement on the same earlier record | Decision | What establishes it |
|---|---|---|
| N · Each wing together with the guess has a marginal independent of the remote choice | $G=1$ attainable | [E3](E3.md) gives two nonnegative tables whose sum is exactly the calibration. |
| H · In each guess sector, assign additive vectors on common alternatives with orthogonal outcomes within every measured setting pair | $G=1$ attainable | [E2](E2.md) constructs a common vector assignment and checks the calibration including both mixed menus. |
| R · Keep H and require orthogonality of measured outcomes with opposite answers on a shared local setting across different remote choices | $1-G\ge2/105$ | [E2 proof](R.md) turns the common outcome spans into two nonnegative quadratic forms. The argument applies to every lift, including zero-mass components. |

The N and H constructions use different extensions of the same wing statistics. Neither gives a Bell-local explanation. Holding the other 24 laws fixed, the local ceiling for the new correlation is 1/5 against the required 2/5. The dephased example gives −1/5. A word copy in these controls permits perfection at the cost of losing that calibration. A fair independent guess preserves all 25 and scores 1/2.

**Why R changes the answer.** If opposite answers to the same setting remain orthogonal across the other side's choices, the old zero-probability cells force a specific decomposition of Alice's old event vectors. The mixed pairs then fix how strongly the two new signs can differ on the correctly guessed part. Their observed agreement on 7/10 of the new-pair runs limits that difference. The [two-form certificate](R.md#4-two-nonnegative-forms) shows that the two probabilities of B together with a wrong guess, each conditional only on the tested setting, must sum to at least 8/525. Rescaling by the combined 4/5 denominator gives the floor. The argument retains the residual space throughout. It requires no compactness or global commutation argument.

R is the weakest sufficient **tested** condition. The bound uses fewer structural requirements than a tensor-product measurement model. We establish no globally minimal premise, no characterization of the quantum set and no requirement to implement both time orders in the separated experiment. A real transfer of one description between these situations needs independent physical justification.

## E1 · A native dependency with a different scope

For each cut $T\ge2$ in the reversible rounded cubic rule there exist legal complete histories differing at only one entry of the two later slices. All other entries together fail to fix equality of two earlier values. In [E1](E1.md) the varying entry is a bit $l$, and a second front carries $r$. The earlier values are $l$ and $\max(l,r)$. Taking $r=1$ changes their equality as $l$ varies. With $r=0$ both values change together and equality survives. The same witnesses allow the differing lag to affect a later current after one tick and an adjacent current after two.

This identifies an influence that a uniformly correct procedure on the full domain must be able to use, possibly indirectly. It matters whether a user can gain access before commitment. The witnesses can change the earlier preparation. They supply no law on starts, common ready apparatus, working pair of solo services or impossible joint operation. There is no identification of the lattice bit with a five-setting sector.

## What is still missing

| Implication | Disposition and removal control |
|---|---|
| Native evolution → unavoidable physical input | Established as a dependence of equality over all two-slice backgrounds. A restricted ready ensemble may remove the witness. A later returning signal may restore access. |
| Loss of access → a positive error in an observation ensemble | Open. A support collision has no guaranteed probability mass. [#1059](https://github.com/amaybaum/incompleteness/blob/edeb9824bfb6243752ea4d58294f3a2244b2c0d5/verification/programmes/oi-qm/reconstruction/born-sel-measure-1059-20261130/REPORT.md#L30) still requires a physical selection law. |
| Native rule → N, H or R for the calibration | Blocked at the [common update and pair preparer](https://github.com/amaybaum/incompleteness/blob/edeb9824bfb6243752ea4d58294f3a2244b2c0d5/verification/programmes/oi-qm/reconstruction/oi-qm-ext-1/pair-operation-source.md#L162). A working comparison would also need the same read and write operations, controllers and complete accessible record map. [#1602](https://github.com/amaybaum/incompleteness/blob/edeb9824bfb6243752ea4d58294f3a2244b2c0d5/verification/programmes/oi-qm/reconstruction/repeatable-control-limits-914-20261208/OI-RELATIONAL-HORIZONS-1602-RESULT.md#L5) requires tracing actual inputs, including helpers and returns. |
| H → error, or N → error | Both implications fail by explicit models. Removing the extra cross-context requirement allows perfection. |
| R → error | Established conditionally. Justifying R from accessible interventions is a separate obligation. |

The [prior literature assessment](https://github.com/amaybaum/incompleteness/blob/edeb9824bfb6243752ea4d58294f3a2244b2c0d5/verification/programmes/oi-qm/reconstruction/history-consistency-914/ASSESSMENT.md#L21) and [#1558 addendum](https://github.com/amaybaum/incompleteness/issues/1558#issuecomment-7710097350) delimit this result. Ordinary probabilities add on disjoint histories in a fixed space. H supplies a vector sum with a squared norm and potentially nonzero cross terms. Within a measured context orthogonality cancels those terms. R extends that cancellation to specified pairs needed for branching. We have not derived the Dirac–Feynman action phase, coherent propagation through intermediate times, decoherence for all histories, a Sorkin measure or an Everett state from coarse-graining. A classification by accessible records does not supply Born probabilities.

**Evidence and status.** All three branches passed the novelty gate within the first three minutes. The native inference stopped at admission. [Eleven reported Lean results](BUILD.md) cover the explicit native witnesses, the scaled N tables, the H inner products and the R scalar conclusion. The history lift, projection argument, physical interpretation and cross-branch conclusions are analytical. Neither the planning review nor the author checkpoint constitutes owner scientific acceptance. No new premise, detector refinement, integration or merge. Preserve OI-superset. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. Claude remains suspended.
