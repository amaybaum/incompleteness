# #914 · When must the outgoing qubit and reference be able to interact?

**Goal link (§A.47).** Determine whether a receiver reproducing the Bell violation in [#1935][b] needs a joint quantum operation on its two systems before it announces that its filter succeeded. This isolates one possible timing requirement for an embedded apparatus. Proposed paper comparison only. Freeze and execution require separate owner approval.

## One difference in access

Keep the intact input, both quantum paths and every later read. Hold the output qubit $O$ and the retained reference $R$ at separate receiver stations until the flag is irrevocably committed and both independent settings have been generated. During that interval permit arbitrary finite local quantum operations and classical communication between the two stations. Afterward permit a full joint receiver read. **Can the complete score exceed two?**

The accepted example gives a joint filter that works. Its existence alone cannot determine what every successful receiver needs. A local measurement that destroys the reference and a local operation that preserves part of it must both be allowed.

## Fixed protocol

1. Use the input Bell pair $|\Phi^+\rangle$ on input and $R$ from §1 of #1935. Leave $R$ untouched until delivery. Apply the same gain-$1/2$ isometry to the input,
$$
V=\sum_{i,j=0}^1 |ij\rangle_E\otimes\sqrt{p_i p_j}\, X^i Z^j,\qquad
p_0=(2+\sqrt3)/4,\quad p_1=(2-\sqrt3)/4 .
$$
$E$ stays coherent at the pointer. Its successful observables are $P=I\otimes X$ and $Q=X\otimes Z$ for $x=0,1$. No pointer filter or extra input. Use the physical partition of $O$ and $R$, regardless of the basis used in a calculation.
2. Allow finite-dimensional local auxiliaries, shared classical randomness independent of the prepared quantum source, arbitrary finite rounds of local instruments with finite outcomes, adaptive classical messages and retention of all surviving systems at the stations. No additional shared entanglement, correlated quantum ancilla, quantum communication between stations, advance access to $E$ or unaccounted mediator. Pad each finite protocol to a fixed flag time. Send only one agreed bit to the pointer. From delivery until both outcome commitments, this flag is the sole message between the pointer wing and either receiver station.
3. Generate independent fair $x,y$ on every start after the flag, independent of all earlier systems and records. On success the receiver may combine everything it retained and use an arbitrary joint binary measurement depending on $y$ and its transcript. On failure both wings report $+1$ at every setting. Keep all starts, settings, local timing, flags, messages, auxiliary records, failures and outcomes. Require complete local history distributions independent of the remote setting through commitment. Include no discarded trials or extra losses.
4. Use $S=E_{00}+E_{01}+E_{10}-E_{11}$ on all starts with $E_{xy}$ the conditional mean sign product. Use the fixed signs above, allowing the receiver to choose labels as part of its two measurements. For success probability $s>0$ use $S=2(1-s)+sS_{\rm pass}$. For $s=0$ use 2. An improvement on selected trials must survive this accounting.

## Decision, controls and stopping

* **Admission, 8 minutes.** Check §2–4 of #1935, [local filtering][pop], [local operations and classical communication][locc] and any direct reduction to a known criterion. Check the partition carefully. Here the split lies *inside* one Bell wing and ends before its final read. Reuse any direct solution and stop. Stop if the split or the permitted resources cannot be made unambiguous.
* **Exact analysis, up to 31 minutes.** Try a counterexample first. Test reduction to an individual product Kraus branch $A_O\otimes B_R$ of the success map by refining transcripts with each local environment index. Justify the extension to all allowed protocols, including coarse outcomes, discarded registers and local memory. Distinguish the larger class used for an upper bound from a realizable strategy. Reuse #1935's signed receiver matrices and trace norm criterion **after** applying the branch and accounting for its weight. Include arbitrary full-rank local filters, rank loss, zero weights and mixtures. Neither pure-state steering on one side nor a single diagonal family covers the problem.
* **For feasibility**, give one explicit allowed protocol, local completions, exact positive success weight, actual binary measurements and the complete all-start distribution with $S>2$. **For exclusion**, bound every permitted protocol with arbitrary joint late reads, including adaptive and transcript-dependent strategies. Keep the accessible message histories in the locality check. Failure of a particular filter gives no exclusion.
* **Controls.** Reuse the intact unfiltered bound $S\le\sqrt2$, the early joint filter with $S=2+4p_1^2(2\sqrt2-2)$, and the full classical preparation label plus $O$ bound $S\le2$. Keep the separate Bell-local control with preparation history, local memory, the prior flag, setting independence and conditional product responses. The [kernel CHSH bound][lean] applies to this last control. It does not bound the split quantum receiver. Do not infer microscopic isolation from [balanced histories][mask]. The [composite counterexample][hidden] warns against deriving joint control from single-system operations.
* **One independent non-author result review and corrections, 16 minutes.** Overall cap **55 minutes**. Stop at decision or cap. Record an unresolved inequality or resource dependency if needed. No scan, optimization of the violation, extra gains, experiment or new Lean development. The open task concerns the restricted operations on a supplied source. Existing formal results cover the classical control. Consider a reusable separability criterion for later formalization only if it proves consequential.

A violation here would permit delaying the joint access for this task. Exclusion would identify a limitation of classical coordination through the flag in this protocol. Neither outcome identifies a unique implementation or establishes that the systems are classical. Distinguish a missing operation on intact systems from the [loss of inter-sector coherence][a]. A native explanation would need [one update, preparation, independent controls, physical paths and whole instruments][native]. A signal path supplied only in the quantum calculation has no such standing.

Classify Derived, Additional premise, Unresolved or Incompatible with explicit scope. Keep the [OI-superset objective][target]. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. All stops stand.

[b]: https://github.com/amaybaum/incompleteness/blob/83c13a0ccd9f3090eb49384255f91d6d832c6795/verification/programmes/oi-qm/reconstruction/retained-reference-914-20261213/RESULT.md#L15-L117
[a]: https://github.com/amaybaum/incompleteness/blob/fc0b99d427dcd0945b3b80e00c90a7df2f78b869/verification/programmes/oi-qm/reconstruction/five-sectors-914-20261213/RESULT.md#L9-L85
[pop]: https://doi.org/10.1103/PhysRevLett.74.2619
[locc]: https://arxiv.org/abs/1210.4583
[lean]: https://github.com/amaybaum/incompleteness/blob/e90f13d479b25435ad226d4940a60bc7917c5081/verification/programmes/oi-qm/reconstruction/compose-868-20261206/lean/ClassicalComposition.lean#L285-L301
[mask]: https://github.com/amaybaum/incompleteness/blob/e90f13d479b25435ad226d4940a60bc7917c5081/verification/programmes/oi-qm/bell/postqm-s2-1060-20261207/RESULT.md#L31-L50
[hidden]: https://github.com/amaybaum/incompleteness/blob/e90f13d479b25435ad226d4940a60bc7917c5081/verification/lean-mathlib/OIBridge/HiddenCoherence.lean#L569-L590
[native]: https://github.com/amaybaum/incompleteness/blob/e90f13d479b25435ad226d4940a60bc7917c5081/verification/programmes/oi-qm/reconstruction/oi-qm-ext-1/pair-operation-source.md#L154-L178
[target]: https://github.com/amaybaum/incompleteness/issues/1169#issuecomment-6891338304
