## Independent result review for finite-gate K2

One nonauthor reviewer (`k2_finite_gate_result_reviewer`) returned the following review.

**ACCEPT** for #1848 at `9d99657067b85e1ef27591ba5c05374214dba607`, result SHA-256 `38354689af344e088018d971ce02fb1870b325f1fe9929aecb5c56f7e4ec26d6`.

The published blob matches the reviewed bytes. The proof transfers the K2 hypotheses to the closure and uses forward rotation powers to establish \(\overline K=Q_3\). Equality for \(K\) itself requires closedness, which follows if its normalized slice is compact. The quarter-turn control satisfies the fixed K2 hypotheses and its finite gate invariances while excluding a rank-one quantum state. [K2 selector](https://github.com/amaybaum/incompleteness/blob/aae89736dcf1513c78d9a571174c867240801580/verification/lean-mathlib/OIBridge/EqvK2MaxCone.lean#L152) · [Reviewed result](https://github.com/amaybaum/incompleteness/blob/9d99657067b85e1ef27591ba5c05374214dba607/verification/programmes/oi-qm/reconstruction/k2-finite-gates-868-20261209/RESULT.md#L1)

The result establishes the conditional paper-proof target. Native gate availability and finite-resource accuracy remain open.

[Exact result](https://github.com/amaybaum/incompleteness/blob/9d99657067b85e1ef27591ba5c05374214dba607/verification/programmes/oi-qm/reconstruction/k2-finite-gates-868-20261209/RESULT.md#L1) · [Ordinary CI](https://github.com/amaybaum/incompleteness/actions/runs/48253171977) · [Execution approval](https://github.com/amaybaum/incompleteness/issues/868#issuecomment-7543792052)

Goal link (§A.47). Confirm whether the finite-gate hypothesis supplies the K2 invariances on the closed pair cone within the approved scope. This is a paper result ready to bring forward for a separate integration decision.
