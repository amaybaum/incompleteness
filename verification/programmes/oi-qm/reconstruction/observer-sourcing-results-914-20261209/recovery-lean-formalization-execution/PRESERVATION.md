# Sharp recovery hierarchy and composite calibration

Preservation was directed by the owner on 2026-12-10 (`amaybaum`, decision B4, recorded at #914 comment 7576789758). The earlier writer's records cite an owner acceptance of the independently reproduced Lean result under #914 and #1723 on 2026-12-10; no record on GitHub establishes it, and acceptance is part of the separate merge decision. This archive preserves the plan, both independent reviews, the standalone source and the original kernel output. [Accepted plan](../RECOVERY-LEAN-FORMALIZATION-NEXT-PLAN.md#kernel-check-the-sharp-qubit-recovery-theorems) · [Plan review](../RECOVERY-LEAN-FORMALIZATION-NEXT-PLAN-REVIEW.md) · [Independent result review](RESULT-REVIEW.md)

The mathematical scope is isotropic recovery of a qubit with a fair binary report, unflagged erasure and recovery on the full Bloch ball. For completely positive trace-preserving operations at both stages, the greatest aggregate and branch-consistent gains are respectively $2/9$ and $1/9$. The source proves attainment and the six remaining maxima when one or both stages are only required to preserve positivity and trace. It also proves the implication from selected branch-resolved composite tests, and checks the affine witnesses for the fixed signed-axis menu. The availability of a physically sourced binary report, the selected reference frames and their matching joint records remains open. **Physical measurement sourcing remains NOT PASSED.** [Result and exact scope](RESULT.md#exact-mathematical-scope) · [Attaining maps](RecoveryBounds.lean#L1093) · [Mixed-class maxima](RecoveryBounds.lean#L1592)

## Archived evidence

| Artifact | SHA-256 |
| --- | --- |
| `RECOVERY-LEAN-FORMALIZATION-NEXT-PLAN.md` | `da36fedaba3d184513ddd4658525c9b797af9f47b25894b6b2aaf6b20cf109df` |
| `RECOVERY-LEAN-FORMALIZATION-NEXT-PLAN-REVIEW.md` | `905e0136a859e2c734e75a17cc6dd974e6d07ad16668320f933d0d1bd6ebb3b7` |
| `RecoveryBounds.lean` | `5bff94881ccd719bc114e7f267dddd9ecb9e5a3c99d5207c0abb8123d882d9be` |
| `RESULT.md` | `451d685f9aa34ce7d9bf0df5f37264d3d906c337902785e5b8bedc4532c8efc0` |
| `RESULT-REVIEW.md` | `f5141caceb2ae526be66fd2bebd48dd9d45f4ead916d9b3af16c707480dad434` |
| `LEAN-CHECK.txt` | `b9a15194cb75e0fae9df7add9a57ba1fd541afe5f1c363977fc02e657c2a1672` |
| `LEAN-TIME.tsv` | `c1423d77fc019a272861f6764b9ac843310d69fa883406932b93cad6251bf039` |
| `lake-manifest.snapshot.json` | `acec4a1429929bed7c968ff5bd83ebfbe7bcc65d4d155bc84c56f923d3e1bd53` |

Two lines of `RESULT.md` (29–30) and two of `RESULT-REVIEW.md` (32–33) name a temporary host directory of the original run. In the archived copies that directory is written `$COMP1_SCRATCH`; nothing else in either file changes. The unredacted files are in custody commit `6674913413f5ada96b534be9aa8820ea426a5bf6`, with SHA-256 `c6cfc7815b69b6c9bd98d2dfb8be6116d00d4177e5e52b6df65cc1da050a6f51` and `1076f3a32deebff56e84c5e47dd0accb37b729c0ec9fefb335adbc9ed569e8fe` respectively; the digests in the table are those of the archived copies. `LEAN-CHECK.txt` is the unedited kernel output. Owner decision: #914 comment 7578003806, item E.

The retained kernel output names all 35 audited statements. Each reports `propext`, `Classical.choice` and `Quot.sound` as its axiom dependencies. The independent reviewer reproduced exit status zero in the pinned environment. [Original axiom report](LEAN-CHECK.txt) · [Independent reproduction](RESULT-REVIEW.md#independent-kernel-check) · [Recorded timings](LEAN-TIME.tsv)

## Pinned reproduction

Use Lean v4.33.0 at compiler commit `d8b18978322de05a8f3dba51ef03cf5461676c17` and an OI scratch checkout at `825b9ccd7e92eabe661eb695d17f444b2a12687e`. The manifest pins Mathlib at `db584cd6d46c92f209a44c0f1c829460d327499d`. The original plan and result retain their workspace-relative COMP-1 links. Their repository counterpart is the #1849 build record, which also gives the exact compiler archive digest and instructions for placing the compiler on `PATH`. Set the two paths below to the archived module directory and the pinned checkout. [COMP-1 build record](https://github.com/amaybaum/incompleteness/blob/9012a57b97c2b6dfcd997590dcea04bbc165234a/verification/programmes/oi-qm/reconstruction/comp1-lean-bridge-868-20261209/BUILD.md#set-up-the-pinned-project-in-scratch-space) · [Dependency manifest](lake-manifest.snapshot.json)

```bash
set -eu
recovery_archive=/absolute/path/to/recovery-lean-formalization-execution
recovery_checkout=/absolute/path/to/pinned-oi-checkout
test "$(git -C "$recovery_checkout" rev-parse HEAD)" = 825b9ccd7e92eabe661eb695d17f444b2a12687e
lean --version
cd "$recovery_checkout/verification/lean-mathlib"

# For a fresh scratch checkout, reuse the official mirror with the source's four import roots.
export MATHLIB_NO_CACHE_ON_UPDATE=1
export MATHLIB_CACHE_GET_URL=https://cache.mathlib.org/mathlib4
lake update
cmp "$recovery_archive/lake-manifest.snapshot.json" lake-manifest.json
lake exe cache get Mathlib.Analysis.Matrix.PosDef \
  Mathlib.Algebra.Order.BigOperators.Ring.Finset \
  OIBridge.EqvK2Schema OIBridge.ReferenceExtension
lake build OIBridge.EqvK2Schema OIBridge.ReferenceExtension

lake env lean -DwarningAsError=true "$recovery_archive/RecoveryBounds.lean"
```

The original run reused the pinned built imports. The archive records that run and the independent reproduction. Its paper dependencies are the retained-report recovery and composite certification packages, with the latter providing the staged archive base. [Original reproduction record](RESULT.md#reproduce-the-kernel-check) · [Reviewed paper certification](../BINARY-RECOVERY-COMPOSITE-CERTIFICATION-NEXT-RESULT.md)
