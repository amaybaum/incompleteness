# Preservation of two-operation K2 composite selection

Under the reviewed K2 product-state, product-test and cone hypotheses, forward invariance under the finite-order controlled phase and target-axis cycle gives \(\overline K=Q_3\). Closedness of \(K\) gives equality of the original cones. The word-density argument is a paper proof. Lean checks the finite-order and trace identities, single-block cone selection and the passage from word density to cone equality. The result leaves native gate availability and finite-resource implementation open. **Physical measurement sourcing remains NOT PASSED.** [Result](RESULT.md) · [Independent result review](RESULT-REVIEW.md)

The proof on paper uses the existing angle-density lemma and the standard inverse function theorem. The Lean module builds on the existing K2 block results and uses the COMP-1 pinned setup. The closure argument that the accepted plan and plan review cite from #1848 is supplied by the preserved Lean proof. The prior finite-gate menu is context for the change in hypotheses. The earlier quarter-turn comparison in the plan and result uses the associated proof on #1848, which is still off `main`. Retain that dependency for integration under §A.42. The new cone conclusion and its scalar-phase control have their support in this package and the pinned base. [Pinned setup](https://github.com/amaybaum/incompleteness/blob/564cf9be0db8a318c45a728260615537ddb5decf/verification/programmes/oi-qm/reconstruction/comp1-lean-bridge-868-20261209/BUILD.md#L1) · [Prior finite-gate review](https://github.com/amaybaum/incompleteness/pull/1848#issuecomment-7544197920) · [Prior quarter-turn control](https://github.com/amaybaum/incompleteness/blob/9d99657067b85e1ef27591ba5c05374214dba607/verification/programmes/oi-qm/reconstruction/k2-finite-gates-868-20261209/RESULT.md#L31)

## Custody

| Original file | SHA-256 |
| --- | --- |
| `PLAN.md` | `2d790761340bf255d18c30d48514b67f84d86a8efc3e549916339e7e52fd86c9` |
| `PLAN-REVIEW.md` | `a35c022e0f9db777cbe117e0873c824c15f3bbd1f0b32ccaa44afa81045d10d2` |
| `TwoOperationK2.lean` | `13520a0faf0aa161b1a295a9545f23bd84a5514d8d1b5736234c353a59cce3c5` |
| `RESULT.md` | `167b10fc2b07ab86593f9607637533d20e6109c508ba8ff3d3ab429cbe4b8a4f` |
| `LEAN-CHECK.txt` | `a48a4b5c71fc23340ef0dd186260eea4d58e5ea087a3753c3902fafbd59c63d6` |
| `RESULT-REVIEW.md` | `b79c67aeb6ecd33d4ec7a5cf2c40a04338535e12415b3372ecdf5672ed18dab5` |

The seven additions under `verification/programmes/oi-qm/reconstruction/two-operation-k2-868-20261209/` are the six original files byte-for-byte and this custody note. The files retain their existing source links. The plan and result reviews retain their original evidence and verdicts. Ordinary pull request CI covers integration. Publication and merge require separate owner decisions. [Accepted plan](PLAN.md) · [Plan review](PLAN-REVIEW.md) · [Pinned check and axiom report](LEAN-CHECK.txt)
