# What Lean checked

**Goal link (§A.47).** How much of the [two answers](RESULT.md) to #914 with #1723 follows from the stated mathematical inputs? [Plan](PLAN.md) · [Plan review](PLAN-REVIEW.md) · [Approval and freeze](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7708933457) · [Protected comparisons](TESTS.md)

Use Linux x86-64, Lean 4.33.0 (`d8b18978322de05a8f3dba51ef03cf5461676c17`) and Mathlib `db584cd6d46c92f209a44c0f1c829460d327499d`. The source comparison uses [bc892783](https://github.com/amaybaum/incompleteness/commit/bc89278350f34904b3d8b9de5974c6d723f82679). For a clean reproduction copy `verification/lean-mathlib/lean-toolchain`, `verification/lean-mathlib/lakefile.toml` and [the manifest snapshot](https://github.com/amaybaum/incompleteness/blob/bc89278350f34904b3d8b9de5974c6d723f82679/verification/programmes/oi-qm/reconstruction/joint-realization-914-20261212/lake-manifest.snapshot.json#L1) as `lake-manifest.json` to an isolated project. Their respective SHA-256 digests are

```
302cd63c54178885b89e669f33b38f12f4dd7ae7e5cac537b3203e3768d8fb2b
c776554aac324d25f2ccdee0d948d1a08c1835d0014c146c295cb5c9d903a0c1
acec4a1429929bed7c968ff5bd83ebfbe7bcc65d4d155bc84c56f923d3e1bd53
```

The run reused matching cached dependencies. With the pinned toolchain on PATH and `SOURCE` set to this record’s absolute source directory, from the matching project run the following. Use the existing matching cache.

```bash
set -eu
export LEAN_NUM_THREADS=2
export MATHLIB_NO_CACHE_ON_UPDATE=1
lean --version
test "$(git -C .lake/packages/mathlib rev-parse HEAD)" = db584cd6d46c92f209a44c0f1c829460d327499d
for module in B A
do
  lake env lean --root="$SOURCE" -DwarningAsError=true "$SOURCE/$module.lean"
done
```

These standalone modules import Std. The toolchain project pins the same environment as the prior work. The commands above reproduce the retained sources. Both require exit zero. No older proof enters as an axiom.

## Admission and author calls

The 14 December 2026 clock started at 18:05:17 UTC. Admission at 18:06:47 followed [registration](https://github.com/amaybaum/incompleteness/blob/9a2142f4449bfb02f4b000685712c181402d4aa0/verification/programmes/oi-qm/reconstruction/probability-capabilities-914/TESTS.md#L1) on the main revision named above. A adds the physical interval between successive uses of the same reference to the earlier within-booking calculation. B adds both fresh acquisitions and both later uses to the earlier single-writer and prepared-record examples. Admission is conditional in each case.

The total budget is 180 elapsed seconds for Lean and Lake including identification, all failures and independent replay. All calls are serialized under the two-thread and 10 GiB limits. The monitor sampled the process group and retained the larger of its measured peak and the child maximum. No dependency change. Author total including preflight is 5.294 seconds. Independent replay is charged to the same budget and reported in the signed review.

| Call | Input | Seconds | Peak KiB | Exit | Source SHA-256 |
|---|---|---:|---:|---:|---|
| 1 | lean --version | 0.048 | 86608 | 0 | — |
| 2 | B.lean | 1.839 | 1653020 | 0 | `a839ebd68240457cb6b233d6773c124e3ed2a3808273dcf46b2fa02e9753a557` |
| 3 | A.lean | 1.604 | 1662768 | 1 | `33f75101ce6931430b0340aa5cde4e1282709db7ceb2a7f84553c818d9e52b85` |
| 4 | A.lean | 1.803 | 1655344 | 0 | `ddad9d3e81643636370e9ff798dd5ac2940d434b213975ffcb998981edb9e29e` |

Call 3 failed on an unavailable tactic in the assignment proof. Its unfinished proof and axiom output are rejected. Call 4 replaced it. All reports below are from the retained source hashes only.

## B · Call 2

```
'LaterContact.additional_unit' depends on axioms: [propext, Classical.choice, Quot.sound]
'LaterContact.lost_unit' depends on axioms: [propext, Classical.choice, Quot.sound]
'LaterContact.meeting' does not depend on any axioms
'LaterContact.transfer' does not depend on any axioms
'LaterContact.local_tests' does not depend on any axioms
'LaterContact.incompatibility' does not depend on any axioms
'LaterContact.return_path' does not depend on any axioms
```

## A · Call 4

```
'ReferenceTrain.middle' depends on axioms: [propext, Classical.choice, Quot.sound]
'ReferenceTrain.exit_hit' depends on axioms: [propext, Quot.sound]
'ReferenceTrain.exit_window' depends on axioms: [propext, Classical.choice, Quot.sound]
'ReferenceTrain.assign' depends on axioms: [propext, Classical.choice, Quot.sound]
'ReferenceTrain.range' depends on axioms: [propext, Classical.choice, Quot.sound]
```

The checked claims in [A](A.lean) cover arithmetic, assignment and count projection. Those in [B](B.lean) cover rounding, local encounters, service equations and a return chain. Physical inputs, interpretation, train controls, spatial support and the full propagation through cut 37 require the analytical arguments in [A.md](A.md) and [B.md](B.md).
