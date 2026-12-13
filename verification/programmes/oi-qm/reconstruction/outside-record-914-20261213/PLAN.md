# #914 · How much can an outside recorder learn while the five-setting correlations survive?

**Goal link (§A.47).** Identify a restriction, if any, that a physical mechanism reproducing [#1934][a] within quantum theory must place on records that can escape to other matter. Can an outside reader label two specified alternatives with arbitrarily small error? This is a proposed conditional benchmark. The owner decides freeze and execution separately.

## Why this record

Two disjoint groups of sectors drive the sharp Bell-local ceiling in §3 of #1934. On Alice's old settings $t=3$ and $t=1$, the event $B$ selects $J_3=\{v_0,v_1\}$ and $J_1=\{v_2,v_3\}$ respectively. Each has probability $2/5$ in its own setting. These are calibration events on separate trials. Nobody reads the word first. Resolving which group occurred is weaker than identifying all five words. An outside reader may learn nothing about the residual $u$.

The full quantum table has new-pair correlation $2/5$. A common Bell-local model matching the other 24 laws reaches at most $1/5$. Every two-by-two restriction can look local. Complete sector dephasing in the displayed example gives $-1/5$. Dephasing all sectors and guessing this one distinction are different physical tests.

## Fixed test

1. Use exactly the 25 binary joint laws in §3 of #1934, including marginals, mixed pairs and the new pair. Keep its common source, independent full-support choices, timing, isolation, total readouts and all starts. Add a separate system $E$ before the choices. Allow any finite-dimensional mixed state on the three systems and arbitrary local binary effects reproducing those laws on the first two systems after averaging over $E$. Dimension is unbounded across realizations. The source may include shared classical flags and apparatus. Absorb them into the systems. No extra announced output on either wing.
2. Give one external reader **joint access to all outside fragments**, including any stored copies or auxiliaries in $E$. One fixed binary measurement on $E$ commits a private guess $g\in\{1,3\}$ before either choice. No feedback to the wings or access to their choices or results. The external record can be compared only after both commitments. Require settings independent of the complete preceding state and of each other. Account for clocks, tags, ancillary records and all outcomes. No dropped guesses, trials, failures or lateral signals. Inconclusive readouts require a fixed binary assignment. An extra path or loss outside this model changes the test.
3. Score
$$
G=\frac12\sum_{t\in\{1,3\}}\frac{\Pr(g=t,\ A_{\rm out}=B\mid t)}{2/5}.
$$
Sum over Bob's outcomes at any fixed Bob setting. Verify independence of that choice. Use joint counts and the prescribed denominator. Keep the Bell comparison unconditional on $g$. No selection or renormalization of a success arm. Do not assign a path or a simultaneous outcome to unperformed settings.

## Decision and controls

* Determine whether $\sup G<1$ or $\sup G=1$. A positive error floor needs an explicit dimension-independent bound, with no requirement of sharpness. For the second case require an exact perfect realization or a family of valid finite realizations with exact wing laws at every step and $G\to1$. Distinguish attainment from approach. Failure to attain one at fixed dimension leaves the uniform question open.
* Start with a counterexample attempt. Use [the occupied support argument][cs] for the averaged state. Track the two subnormalized states produced by the external read. Preserve all constraints on their sum. Never assume the same calibration, word weights or locality on each branch. Allow coherences involving $u$, arbitrary degeneracies, internal entanglement and the entire mixed-pair freedom of §2. A calculation with one chosen purification, a discarded residual block or an adjustable visibility factor cannot exclude alternatives. For any witness give the normalized joint experiment with nonnegative probabilities, its marginal checks and score. A no-signalling extension alone is insufficient.
* Compare an uninformative external record in the accepted witness with a retained word in the dephased control and the sharp Bell-local construction matching the other 24 pairs. Name the changed entry. Include any jointly recoverable record even if a fragment carries no information alone. The [distributed access example][k] establishes the weaker caution that one site can fail to decode the whole answer while several sites together succeed. A conditional contrast from sorting by a later read does not change the earlier marginal. Keep [ordinary interference and sham loss][tag], [quantum erasure][erase] and an independently selectable erasing operation distinct. This test has no erasing operation.

## Admission and limits

**50 minutes maximum** including 8 for admission, 27 for exact analysis and 15 for one independent non-author result review and corrections. At admission check the archived proof, full-statistics Bell guessing methods, monogamy and [two-path duality][dual] for a direct result with this score. Reuse it and stop if decisive. Check that the accepted source with an independent reader supplies a baseline. Stop if the comparison needs a new physical assumption. Stop as soon as decided, or report the precise unresolved step at the cap. No optimization campaign, numerical search, new implementation or formalization.

Use the kernel [record criterion][read] to distinguish an exact classical decoder on a specified support from average prediction. The [extension theorem][comb] explains why diagonal preparations alone cannot decide the fate of coherences in its class. Neither supplies the tripartite bound. Exact positivity and support arguments come first. Reserve any reusable theorem on partial records for a separate Lean decision.

**Physical interpretation.** Compare the required record scope to [the existing recorder][native]. Its copies illustrate why a silent local return does not certify absence of information. The sign has no established identification with either group. A bound would constrain what a quantum implementation can export while retaining this table. A compatible record would defeat that particular necessity. Neither result selects a native source, proves that an observer can gather all fragments, establishes path identity, or derives a classical scale. Keep the [physical source gap][source] open. Distinguish Derived, Additional premise, Unresolved and Incompatible within the stated model. [OI-superset][target] retained. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. All stops stand.

[a]: https://github.com/amaybaum/incompleteness/blob/fc0b99d427dcd0945b3b80e00c90a7df2f78b869/verification/programmes/oi-qm/reconstruction/five-sectors-914-20261213/RESULT.md#L9-L85
[cs]: https://github.com/amaybaum/incompleteness/blob/e90f13d479b25435ad226d4940a60bc7917c5081/verification/programmes/oi-qm/reconstruction/causal-separation-914-20261213/RESULT.md#L46-L109
[k]: https://github.com/amaybaum/incompleteness/blob/e90f13d479b25435ad226d4940a60bc7917c5081/verification/programmes/oi-qm/reconstruction/k2-paired-read-914-20261213/RESULT.md#L99-L149
[tag]: https://github.com/amaybaum/incompleteness/blob/e90f13d479b25435ad226d4940a60bc7917c5081/verification/programmes/oi-qm/reconstruction/native-preparation-quantum-behaviour-914-20261202/2-WHICH-PATH-RESULT.md#L42-L54
[erase]: https://github.com/amaybaum/incompleteness/blob/e90f13d479b25435ad226d4940a60bc7917c5081/verification/programmes/oi-qm/reconstruction/native-preparation-quantum-behaviour-914-20261202/4-ERASURE-RESULT.md#L47-L65
[dual]: https://doi.org/10.1103/PhysRevLett.77.2154
[read]: https://github.com/amaybaum/incompleteness/blob/e90f13d479b25435ad226d4940a60bc7917c5081/verification/programmes/oi-qm/reconstruction/meas-rec-914-20261206/lean/MeasRec.lean#L21-L54
[comb]: https://github.com/amaybaum/incompleteness/blob/e90f13d479b25435ad226d4940a60bc7917c5081/verification/lean-mathlib/OIBridge/CoherentExtension.lean#L817-L827
[native]: https://github.com/amaybaum/incompleteness/blob/e90f13d479b25435ad226d4940a60bc7917c5081/verification/programmes/oi-qm/reconstruction/native-recorder-914-20261213/RESULT.md#L131-L155
[source]: https://github.com/amaybaum/incompleteness/blob/e90f13d479b25435ad226d4940a60bc7917c5081/verification/programmes/oi-qm/reconstruction/oi-qm-ext-1/pair-operation-source.md#L154-L178
[target]: https://github.com/amaybaum/incompleteness/issues/1169#issuecomment-6891338304
