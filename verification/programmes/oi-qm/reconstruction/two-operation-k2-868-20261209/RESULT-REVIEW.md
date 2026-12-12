# Independent result review of two-operation composite selection

**ACCEPT.** Independent nonauthor reviewer `two_operation_k2_result_review`. The kernel-checked cone and gate algebra and the paper density argument together establish the accepted mathematical target.

| Reviewed artifact | SHA-256 |
| --- | --- |
| `PLAN.md` | `2d790761340bf255d18c30d48514b67f84d86a8efc3e549916339e7e52fd86c9` |
| `TwoOperationK2.lean` | `13520a0faf0aa161b1a295a9545f23bd84a5514d8d1b5736234c353a59cce3c5` |
| `RESULT.md` | `167b10fc2b07ab86593f9607637533d20e6109c508ba8ff3d3ab429cbe4b8a4f` |
| `LEAN-CHECK.txt` | `a48a4b5c71fc23340ef0dd186260eea4d58e5ea087a3753c3902fafbd59c63d6` |

## Findings

- **The paper density proof supplies the exact Lean premise.** The two lifted generators have sixth power equal to identity, so their inverses are forward words. Conjugating the controlled phase by the target cycle gives the same controlled rotation about an orthogonal Pauli axis. The checked trace of the product on the controlled block is \(1/2\). A rational eigenangle would make that trace a rational algebraic integer, which excludes \(1/2\). Powers of the product are therefore dense in its axis circle. A 120-degree rotation preserves precisely its own real axis line, so at least one of the two orthogonal-axis rotations conjugates the product circle to a nonparallel circle. Rotating that second axis through 90 degrees about the first supplies a third linearly independent tangent direction. The inverse function theorem gives an identity neighborhood in the closed subgroup of \(\mathrm{SU}(2)\), and connectedness gives the whole group. The continuous embedding \(U\mapsto\operatorname{diag}(I,U)\) puts every required block in the closure of the original forward words. [Paper argument](RESULT.md#the-two-operation-word-closure) · [Exact matrix menu](TwoOperationK2.lean#L234)
- **The single-block proof handles both inclusions.** The common block in the inherited pure-state reachability construction becomes a choice of Bloch-ball product input, leaving an action on the second control block. Addition of the resulting rank-one positive matrices yields the lower inclusion. Product-test positivity puts the product tables in the dual. Trace-pairing adjointness gives dual invariance by the same single-block family and hence positivity against all rank-one matrices for the upper inclusion. [Reachability and dual action](TwoOperationK2.lean#L141) · [Cone equality](TwoOperationK2.lean#L186)
- **The kernel checks the passage from density to equality of the closure.** The theorem takes the exact word-density proposition as an explicit input. Multiplication gives forward invariance under words, continuity gives invariance at limits, and the product-test cone is closed. The conclusion is \(\overline K=Q_3\). Closedness of the candidate cone gives equality of \(K\) itself. The scalar-phase comparison preserves the separable cone by local operations, and the prior periodic-menu comparison keeps its distinct gate scope. [Kernel theorem](TwoOperationK2.lean#L288) · [Controls and scope](RESULT.md#kernel-checked-cone-implication)

## Evidence and scope

The four hashes match. The workspace reports Lean 4.33.0 at `d8b18978322de05a8f3dba51ef03cf5461676c17` and Mathlib `db584cd6d46c92f209a44c0f1c829460d327499d`. The final checked source and log record the claimed theorem statements with `propext`, `Classical.choice` and `Quot.sound`. The recorded 620.211 CPU seconds fit the plan cap. The clean pinned check sufficed for this review. [Exact Lean check](LEAN-CHECK.txt) · [Pinned build](https://github.com/amaybaum/incompleteness/blob/564cf9be0db8a318c45a728260615537ddb5decf/verification/programmes/oi-qm/reconstruction/comp1-lean-bridge-868-20261209/BUILD.md#L1)

The conclusion is conditional on the specified product preparations, product tests and table actions. Physical gate selection, finite-resource implementation and native measurement require separate evidence. Physical measurement sourcing remains **NOT PASSED**.
