# G4-SOURCE proposed observer-domain amendment

**Status.** Paper planning for #1052. This proposes one addition to the reviewed plan at `80039b6fb9830714b7856394ab2f4ba2878c489f`. The original plan and its review govern until the owner approves the amendment and the applicable execution scope. The programme objective on #914 is a planning proposal. Scientific premises and result statuses are outside this amendment. [Reviewed plan][plan] · [Planning authorization][scope]

**Goal link (§A.47).** Determine for #914 whether spectral distinctions between interpolation branches survive a common physically available observer interface. This tests which restrictions belong to one reconstruction proof and which restrictions would affect observable quantum equivalence. [Reconstruction obligations][equiv]

## Question and objects

For a fixed native reversible update, can two admissible interpolations be distinguished by a sourced observer protocol? What inference about operational equivalence is warranted when (G1), (G2) or (G4) fails? Keep three objects distinct throughout.

1. **Full dynamics (O1).** Compare specified generators of the same native update with the original branch conventions and allowed carrier class.
2. **Observer dynamics.** Fix the same partition, preparation law, and access conditions when comparing reduced channels and joint record laws. O2 is the bath-averaged initial generator. Its use as an effective Hamiltonian over a window needs the hypotheses of that reduction. One such generator does not determine the records of every sequence.
3. **Operational quotient.** Fix one common protocol menu before comparing branches. Its members specify physically realizable preparation, clock or tick, interventions, readout, and retention. Include sequences and adaptive choices only when the required operations are available. Identify descriptions on this menu exactly when they induce the same joint law for every admitted protocol. State explicitly when a comparison uses a supplied mathematical menu. A claim about the physical quotient needs the sources for its menu. [Object definitions][objects] · [Effective reduction][effective]

For claims about the accessible quantum domain, compare the record laws to the declared standard-QM experiment family using the same operations and records. State the tested regime and any error criterion in advance. A hidden distinction is relative to the established menu. A beyond-QM conclusion needs an accessible witness that excludes the stated quantum comparison class. Missing physical access or missing evidence leaves the operational classification open.

## Paper comparison and controls

Reuse the existing hand-checkable controls and thresholds. The additional controls below concern the inference from spectral data to accessible records.

| Comparison | Fixed case | What the control checks |
| --- | --- | --- |
| Native ticks | The C3 three-cycle. Compare B-REAL to the B-ANY branch with the top eigenphase shifted by $2\pi$. Use the same operations at integer ticks and only powers of the native update between them. | A difference between spectra cannot by itself imply different integer-tick records. The control fails if the proposed inference distinguishes identical native protocols on the strength of their generators alone. |
| Supplied intermediate access | For the same three-cycle, prepare site basis state $e_0$ at time zero and compare the full site-basis readout distribution at $t=1/3$. | Check whether the additional readout discriminates the two branches. Any distinction is conditional on the supplied preparation and timing. A native clock, interaction and durable read would be needed to transfer it to the physical menu. |
| Standard quantum comparator | Four levels with energies $(0,\Delta,2\Delta,3\Delta)$ for $\Delta>0$ and a stipulated Fourier eigenbasis. Use $(0,0,\Delta,2\Delta)$ in the same basis as the degenerate comparison for (G1). | Test any proposed necessity of the reconstruction conditions against an ordinary unitary quantum model with repeated gaps and possible nontriangle coincidences. Compare within the declared mathematical menu. Keep the three-level (G4) qualification from C3. |

The scope of the existing phase-locking lemma stays conditional on its hypotheses. A failure of a hypothesis limits that use of the lemma. Excluding a quantum representation requires its own operational argument. The landed distinction between real-logarithm and arbitrary interpolations remains in force. The corpus derives `driveQ` as a strongly continuous path of *-automorphisms from the identity to the update's Heisenberg action. A group law, generator or physically executable subdivision requires independent evidence. [Original controls][controls] · [Phase-locking lemma][lemma] · [Interpolation correction][interpolation]

## Evidence and stopping rule

For each compared protocol, record its preparation, clock, intervening operation, readout, retention and the evidence for each. First determine whether a common physically available protocol is sourced. When proposing a provisional physical hypothesis, state the physical property before its mathematical form, its support at the mathematical, physical and empirical levels, and what existing observations it preserves. Record one independent way to challenge it. Any universal premise change requires a separate decision.

- **Sourced distinction.** Give a common available protocol, an identified record event and the two different probabilities or deterministic outcomes. State the regime, resources and any limitations.
- **Equality on a declared menu.** Supply a paper argument for equality of the joint laws for all protocols in the specified menu. Name the scope of the conclusion.
- **Missing source.** Name the first unsourced operation or record. Retain any conditional comparison with its assumptions and stop the physical branch at that link. A result about (G1), (G2) or (G4) alone leaves the operational question open.

Produce one short result note under the existing review and control rules. Route any source-qualified phase protocol to #914. Use #1217 for the conditional complex-carrier route and the open physical status of the null modes. Use #1698's approved definition if P6(c) later proceeds. No independent investigation of those lanes is part of this amendment. [Source boundary][equiv] · [Complex-carrier record][carrier] · [Original lane boundaries][boundaries]

## Owner decisions

| Decision | Proposed first scope |
| --- | --- |
| Plan amendment | Review this addition against the exact original plan. Adopt only after the applicable independent review and owner decision. |
| Paper execution | Approve the existing P1, P3 and P5 option plus this one interface comparison. P1 fixes branch and reversal scope, P3 supplies spectral examples, and P5 checks the coefficient route. P2, P4 and P6 remain separate choices. |
| Computation | Defer K1, K2 and K3 while the paper work identifies whether a calculation would change a decision. K1 concerns finite principal-branch instances, K2 supplies candidate equal-gap examples and K3 checks bounded ring and interval coincidences. None supplies an observer operation. |

Before any K1 approval, reconcile the original §7 heading ("all exact, no floating point") with K1's explicitly noncertifying floating-point routing. Require exact evidence for every reported exact pass or failure. Gap-resultant squarefreeness checks gap multiplicity for (G2). Condition (G4) requires a separate exact check of nontriangle relations. If only a sample of passes is certified, restrict the certified result to that sample unless an independent completeness argument covers the other cases. Keep K4 and any manuscript use under their existing separate gates. [Original paper order][paper] · [Original computation scopes][compute]

[plan]: https://github.com/amaybaum/incompleteness/blob/80039b6fb9830714b7856394ab2f4ba2878c489f/verification/programmes/oi-qm/reconstruction/g4-source-1052-20261201/G4-PLAN.md#L281-L308
[scope]: https://github.com/amaybaum/incompleteness/issues/1052#issuecomment-7312349387
[equiv]: https://github.com/amaybaum/incompleteness/issues/914
[objects]: https://github.com/amaybaum/incompleteness/blob/80039b6fb9830714b7856394ab2f4ba2878c489f/verification/programmes/oi-qm/reconstruction/g4-source-1052-20261201/G4-PLAN.md#L35-L56
[effective]: https://github.com/amaybaum/incompleteness/blob/0503c587dce4b9e305e706bc292184d929751ea6/papers/Main.md#L342-L349
[controls]: https://github.com/amaybaum/incompleteness/blob/80039b6fb9830714b7856394ab2f4ba2878c489f/verification/programmes/oi-qm/reconstruction/g4-source-1052-20261201/G4-PLAN.md#L191-L203
[lemma]: https://github.com/amaybaum/incompleteness/blob/0503c587dce4b9e305e706bc292184d929751ea6/papers/Main.md#L232-L246
[interpolation]: https://github.com/amaybaum/incompleteness/blob/0503c587dce4b9e305e706bc292184d929751ea6/papers/Main.md#L264-L276
[carrier]: https://github.com/amaybaum/incompleteness/blob/0503c587dce4b9e305e706bc292184d929751ea6/verification/programmes/oi-qm/reconstruction/complex-carrier-20261126/REPORT-r2.md#L501-L537
[boundaries]: https://github.com/amaybaum/incompleteness/blob/80039b6fb9830714b7856394ab2f4ba2878c489f/verification/programmes/oi-qm/reconstruction/g4-source-1052-20261201/G4-PLAN.md#L254-L279
[paper]: https://github.com/amaybaum/incompleteness/blob/80039b6fb9830714b7856394ab2f4ba2878c489f/verification/programmes/oi-qm/reconstruction/g4-source-1052-20261201/G4-PLAN.md#L205-L227
[compute]: https://github.com/amaybaum/incompleteness/blob/80039b6fb9830714b7856394ab2f4ba2878c489f/verification/programmes/oi-qm/reconstruction/g4-source-1052-20261201/G4-PLAN.md#L242-L252
