# COMP-1 cone bridge checked in Lean

Under the published cone strictness theorem, the COMP-1 minimal and maximal coordinate composites coincide exactly when at least one factor is a simplex. The Lean result applies to nonempty compact convex chart bodies in finite dimension, including bodies with proper affine span. The strictness theorem is an explicit premise on the relative factor cones. [Accepted plan and review](https://github.com/amaybaum/incompleteness/issues/868#issuecomment-7543572724) · [Execution approval](https://github.com/amaybaum/incompleteness/issues/868#issuecomment-7543792052) · [External theorem, Theorem A](https://arxiv.org/abs/1911.09663)

| Declaration | Kernel-checked conclusion |
| --- | --- |
| `embed_mem_maxBody` | A tensor of unit mass in the maximal cone satisfies the COMP-1 unit and product-effect tests. |
| `embed_injective`, `minBody_subset_minTensor_image` | The relative-span tensor embeds injectively into the coordinate array, and every coordinate mixture of products lifts to the minimal cone. |
| `mass_pos`, `coordinate_witness_of_tensor_witness` | A nonzero maximal tensor has positive product-unit mass. Normalizing a tensor outside the minimal cone preserves its exclusion and produces a coordinate witness. |
| `factorCone_isClosed`, `factorCone_salient`, `factorCone_spans`, `isSimplexBody_of_factorCone_isSimplicial` | The cones are closed, salient and generating in their finite-dimensional homogeneous spans. A simplicial factor cone yields a simplex body, so a non-simplex body meets the non-simpliciality hypothesis. |
| `strict_of_nonSimplex`, `minBody_eq_maxBody_iff` | The explicit external `ExternalStrictness` input gives strict separation for two non-simplex bodies. The reverse direction reuses both archived simplex equality theorems. |
| `embeddedDisk_span_ne_top`, `strict_of_embeddedDisk_tensor_witness` | For the compact chart disk `x₂ = 1, x₀² + x₁² ≤ 1`, the homogeneous span is proper. The tensor-witness implication specializes to the two-disk composite in the ambient four-by-four array. |

Theorem A of Aubrun, Lami, Palazuelos and Plávala supplies the strictness witness as a mathematical dependency. The standalone file proves the transfer from that witness to the COMP-1 coordinate conclusion. The disk check specializes this transfer given a cone witness. Physical preparation, native entanglement and selection of a physical quantum composite remain open. **Physical measurement sourcing remains NOT PASSED.**

## Pinned execution

| Item | Value |
| --- | --- |
| OI source | `825b9ccd7e92eabe661eb695d17f444b2a12687e` |
| Lean | `v4.33.0`, commit `d8b18978322de05a8f3dba51ef03cf5461676c17` |
| Mathlib | `v4.33.0`, commit `db584cd6d46c92f209a44c0f1c829460d327499d` |
| Scratch manifest SHA-256 | `acec4a1429929bed7c968ff5bd83ebfbe7bcc65d4d155bc84c56f923d3e1bd53` |
| Exact plan SHA-256 | `5ccd2feb4021ad15d8cf035240c774330b19980b4834f77dbc3460300fe2e98e` |
| Bridge SHA-256 | `5723e4ff7360ca8f96a962dd3d64293a59980311d79ea88e8a8f6f3d3dc96260` |
| Archived simplex source SHA-256 | `97a579f89fcb96358a881f35daf3fc9de04220bab50014267206bbec43baa20b` |
| Final check output SHA-256 | `9766f3165ff4bae79fdb5d9bfad446579db3bf5bc524cad6900d5fd2f5b42ba0` |

The pinned client accepted `MATHLIB_CACHE_GET_URL=https://cache.mathlib.org/mathlib4`. Lake's first-run hook attempted the full cache and exhausted scratch space. Disabling that hook for the scratch invocation and fetching only the required import closures succeeded. The pinned dependency build and `lake build OIBridge.CompositeInterface` completed as environment prerequisites. [Official Lean Action](https://github.com/leanprover/lean-action/blob/main/action.yml#L289) · [Pinned cache client](https://github.com/leanprover-community/mathlib4/blob/db584cd6d46c92f209a44c0f1c829460d327499d/Cache/Requests.lean#L288)

The unchanged archived simplex source was compiled as a standalone import. The bridge then passed `lake env lean -DwarningAsError=true`. The output in `LEAN-CHECK.txt` reports only `propext`, `Classical.choice` and `Quot.sound` for the checked declarations. The proof checks and archived simplex import used 84.685 CPU seconds, including development attempts. The prerequisite build was separate. [Archived simplex source](https://github.com/amaybaum/incompleteness/blob/9251a2289483bf7e9323359f062df96343fa0756/verification/programmes/oi-qm/reconstruction/compose-868-20261206/lean/ClassicalComposition.lean#L1)

For a repeat check from the pinned `verification/lean-mathlib` directory with the imports built, set `comp1_result_dir` to this folder and use a scratch directory for the archived import.

```bash
comp1_olean_dir=$(mktemp -d)
lake env lean --root="$comp1_result_dir" -o "$comp1_olean_dir/ClassicalComposition.olean" \
  "$comp1_result_dir/ClassicalComposition.lean"
LEAN_PATH="$comp1_olean_dir" lake env lean -DwarningAsError=true \
  "$comp1_result_dir/Comp1LeanBridge.lean"
```
