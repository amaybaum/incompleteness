# Quantum composite selection from two finite-order operations

**Goal link (§A.47).** #868 and #914, O-K2. Reduce the required gate menu for the existing two-Bloch-ball cone selector. This is a draft for independent plan review and separate execution approval. [#868](https://github.com/amaybaum/incompleteness/issues/868) · [#914](https://github.com/amaybaum/incompleteness/issues/914)

## Proposed theorem

Use the `W 3` pair table, Pauli dictionary, product preparations, additive and nonnegative-scaling closure, and the `maxCone (eball 3)` product-test bound from K2. Let the candidate cone \(K\) be forward-invariant under the existing target-axis cycle and the one conditional action \(\mathrm{blockAct}(I,V_z)\), where

\[
V_z=\operatorname{diag}(e^{i\pi/3},e^{-i\pi/3}).
\]

Ask whether \(\overline K=Q_3\) follows. The two specified operations have finite order. This target would remove the requirement for exact CNOT and a separately supplied irrational-angle target rotation. For equality of the original cone, retain closedness as a distinct hypothesis. [Existing selector](https://github.com/amaybaum/incompleteness/blob/564cf9be0db8a318c45a728260615537ddb5decf/verification/lean-mathlib/OIBridge/EqvK2MaxCone.lean#L129) · [Reviewed finite-gate paper result](https://github.com/amaybaum/incompleteness/pull/1848#issuecomment-7544197920)

## Bounded proof route

1. Test the weaker invariance \(\mathrm{blockAct}(I,U)\) for all \(U\in\mathrm{SU}(2)\). In `reach_block`, factor \(\operatorname{diag}(U_0,U_1)\) as \(\operatorname{diag}(I,U_1U_0^\dagger)\operatorname{diag}(U_0,U_0)\). Absorb the common rotation into the freely chosen product input. For the upper inclusion, apply the same argument to the product tests in the dual, using `ipW_blockAct_adjoint` and the adjoints in the proposed action family. Retain separate lower and upper inclusions. This is the first Lean target. [Block reachability](https://github.com/amaybaum/incompleteness/blob/564cf9be0db8a318c45a728260615537ddb5decf/verification/lean-mathlib/OIBridge/EqvK2Block.lean#L300) · [Dual proof](https://github.com/amaybaum/incompleteness/blob/564cf9be0db8a318c45a728260615537ddb5decf/verification/lean-mathlib/OIBridge/EqvK2MaxCone.lean#L69)
2. Test whether cycling \(V_z\) gives a conditional rotation \(V_x\) about an orthogonal axis and whether the product \(V_z V_x\) has trace \(1/2\). The proposed density argument uses the fact that the trace of a finite-order special unitary is a sum of roots of unity and hence an algebraic integer. Use the existing angle-density result on the product. Check whether one of the two 120-degree Bloch rotations moves its axis line, which would supply a second circle by conjugation. A two-axis generation lemma may use the local product map of three circle rotations or a cited standard result with its hypotheses stated. Apply this on the cone closure using forward words. [Cyclic action](https://github.com/amaybaum/incompleteness/blob/564cf9be0db8a318c45a728260615537ddb5decf/verification/lean-mathlib/OIBridge/EqvK2Converse.lean#L161) · [Angle density](https://github.com/amaybaum/incompleteness/blob/564cf9be0db8a318c45a728260615537ddb5decf/verification/lean-mathlib/OIBridge/DiscreteCompletion.lean#L518)

The existing finite-gate result supplies the closure argument and its periodic-menu comparison. Retain that comparison and the separable-cone control for a scalar conditional action. The standard general entangling-gate theorem assumes local gates on both systems. The target here has one target-side cyclic action, one conditional gate and arbitrary product inputs, with a cone conclusion. [Finite-gate control](https://github.com/amaybaum/incompleteness/blob/9d99657067b85e1ef27591ba5c05374214dba607/verification/programmes/oi-qm/reconstruction/k2-finite-gates-868-20261209/RESULT.md#L31) · [General entangling-gate theorem](https://arxiv.org/abs/quant-ph/0207072)

## Deliverable and stopping point

The proposed execution budget is up to two hours of research, including at most 15 minutes of local Lean CPU. Use an isolated standalone module with the pinned build from #1849. Prioritize the single-block implication in Lean. A density step proved on paper or taken from a published theorem keeps that evidence level. Stop at the strongest supported implication if the explicit menu or a library dependency exceeds the bound. One independent result review would follow execution. [Pinned build](https://github.com/amaybaum/incompleteness/blob/564cf9be0db8a318c45a728260615537ddb5decf/verification/programmes/oi-qm/reconstruction/comp1-lean-bridge-868-20261209/BUILD.md#L1)

The conditional gate action, product preparations, sharp product tests and availability of approximate long words are physical sourcing obligations. Finite-duration gate synthesis and physical error bounds are separate obligations from the cone-closure implication. Physical measurement sourcing remains **NOT PASSED**.
