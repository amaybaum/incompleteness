# Lean evidence for detector preparation and recovery

**Goal link (§A.47).** Identify which of the [#914 and #1723 conclusions](RESULT.md) are consequences of the mathematical models. [Approved plan](PLAN.md) · [Owner decision](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7703228353) · [Tests recorded before outputs](TESTS.md).

Use Linux x86-64, Lean 4.33.0 (`d8b18978322de05a8f3dba51ef03cf5461676c17`) and Mathlib `db584cd6d46c92f209a44c0f1c829460d327499d`. The source comparison uses [975901a2](https://github.com/amaybaum/incompleteness/commit/975901a2389eb92faf7431d8ea0ca90fd183a85c). For a clean reproduction copy `verification/lean-mathlib/lean-toolchain`, `verification/lean-mathlib/lakefile.toml` and [the manifest snapshot](https://github.com/amaybaum/incompleteness/blob/975901a2389eb92faf7431d8ea0ca90fd183a85c/verification/programmes/oi-qm/reconstruction/joint-realization-914-20261212/lake-manifest.snapshot.json#L1) as `lake-manifest.json` to an isolated project. Their respective SHA-256 digests are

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
for module in Joint L1 L2 L3 L4 L5 L6 S2 S3
do
  lake env lean --root="$SOURCE" -DwarningAsError=true "$SOURCE/$module.lean"
done
```

Each final command must exit cleanly. The corresponding axiom reports below list only the allowed axioms or subsets. Development failures have no evidentiary weight. The modules are independent, so a definition with a similar name in another module supplies no unstated bridge.

## Scope and timing

Freeze at 14:57:17 UTC on 14 December 2026. [Registered tests](https://github.com/amaybaum/incompleteness/blob/6d7c92ac5310df38e27f09213bfe6307311a288a/verification/programmes/oi-qm/reconstruction/beam-readiness-914/TESTS.md#L1) preceded the decision to admit work at 15:01:34 UTC and release of the six concurrent authors at 15:01:35 UTC. The coordinator integrated the fixed interfaces and checked the cross-program projection. The [selection](SELECTION.md) was recorded at 15:12:06 UTC after all six core reports and before the two extensions. [Core checkpoint](https://github.com/amaybaum/incompleteness/commit/3bd97e3061dfd00a1b5e9c14089e961a132eb1b0). Stages advanced after prerequisites. The full 20-minute independent result review fits within the 90-minute ceiling.

The first ten commands including tool identification consumed 26.811 seconds. Every command exited zero. The single serialized compiler group used two threads and a 10 GiB limit. All retained source checks used warnings as errors. The table reports the larger of sampled resident memory for the group and child high water marks. The 300-second total includes independent replay, for which at least 60 seconds and sufficient time for one pass of every retained source are reserved. No manual dispatch or rebuild.

| Module | Call | Elapsed seconds | Peak KiB | Axiom reports |
|---|---:|---:|---:|---|
| [Joint](Joint.lean) | 7 | 3.250 | 2553856 | 1 |
| [L1](L1.lean) | 8 | 2.279 | 2464072 | 5 |
| [L2](L2.lean) | 4 | 2.255 | 1658044 | 4 |
| [L3](L3.lean) | 3 | 3.967 | 2563856 | 2 |
| [L4](L4.lean) | 2 | 2.778 | 2621588 | 4 |
| [L5](L5.lean) | 6 | 2.955 | 2569840 | 2 |
| [L6](L6.lean) | 5 | 2.634 | 2515748 | 2 |
| [S2](S2.lean) | 9 | 3.157 | 2571412 | 3 |
| [S3](S3.lean) | 10 | 3.490 | 2571508 | 2 |

Dependency reports follow. Each named theorem uses only the allowed subset of propext, Classical.choice and Quot.sound.

```text
'Reuse.joint_budget' depends on axioms: [propext, Classical.choice, Quot.sound]
'JointGaps.rank_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'JointGaps.realize' depends on axioms: [propext, Classical.choice, Quot.sound]
'JointGaps.peak' depends on axioms: [propext, Classical.choice, Quot.sound]
'JointGaps.sharp' depends on axioms: [propext, Classical.choice, Quot.sound]
'JointGaps.separate' depends on axioms: [propext, Classical.choice, Quot.sound]
'ReleaseQuota.capacity' depends on axioms: [propext, Classical.choice, Quot.sound]
'ReleaseQuota.book' depends on axioms: [propext, Quot.sound]
'ReleaseQuota.exact_counts' depends on axioms: [propext, Classical.choice, Quot.sound]
'ReleaseQuota.sharp' depends on axioms: [propext, Classical.choice, Quot.sound]
'TwoWaits.sharp' depends on axioms: [propext, Classical.choice, Quot.sound]
'TwoWaits.ordered' depends on axioms: [propext, Classical.choice, Quot.sound]
'CommonPhase.rise' depends on axioms: [propext, Classical.choice, Quot.sound]
'CommonPhase.fall' depends on axioms: [propext, Classical.choice, Quot.sound]
'CommonPhase.bracket' depends on axioms: [propext, Classical.choice, Quot.sound]
'CommonPhase.aggregate' depends on axioms: [propext, Classical.choice, Quot.sound]
'WaitingService.necessary' depends on axioms: [propext, Classical.choice, Quot.sound]
'WaitingService.steady' depends on axioms: [propext, Classical.choice, Quot.sound]
'RouteBounds.interval' depends on axioms: [propext, Classical.choice, Quot.sound]
'RouteBounds.common' depends on axioms: [propext, Classical.choice, Quot.sound]
'MissedTrim.states' depends on axioms: [propext, Classical.choice, Quot.sound]
'MissedTrim.admission' depends on axioms: [propext, Classical.choice, Quot.sound]
'MissedTrim.exposures' depends on axioms: [propext, Classical.choice, Quot.sound]
'DelayedWriter.common' depends on axioms: [propext, Classical.choice, Quot.sound]
'DelayedWriter.bounded' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## Boundaries of the formal results

* [L1](L1.md) checks rank feasibility for monotone local intervals with the stated grid, closure and pins. Support of the archived traces, accounting of charge and work, shared gain and physical conversion are analytical.
* [L2](L2.md) checks integer count reachability and both endpoints under a restoration assumption. The release trajectories, occupation and sampling comparison are analytical.
* [L3](L3.md) checks the exact ordered two-wait projection and attainable changes. The response orders, their physical meaning, removals, coupling of full probes and uncertainty are analytical.
* [L4](L4.md) checks reduction to a finite common witness including ties. The continuous, joint-error and paired-law results use analytical arguments.
* [L5](L5.md) checks inequalities and unchanged capability under the specified pairing conditions. Service calibration, accessibility and the physical examples are analytical.
* [L6](L6.md) checks one address parameter across finitely many signed constraints. Transfer of detector controls, the sequential quantum instrument and the coherence bounds are analytical.
* [Joint](MODEL.md) checks the common disagreement allowance for two binary projections. The physical bridge from the optical programs, the mass interpretation and the two-exposure predictions are analytical.
* [S2](S2.md) checks the residual-dependent states, admission and exposure implications. The restoration mechanism and timing correspondence are analytical.
* [S3](S3.md) checks the exact simultaneous tolerance inequalities for one shared route in the projected delayed-pulse model. Identification with total variation, vacancy transport and the physical meaning of pulse windows are analytical.

The source records beside this file contain the mathematical support. The checkpoint links establish timing and authorization only. Neither a successful check nor the presence of a physical parameter names a realized detector process. See the [ledger](LEDGER.md).
