# Reproducing the Lean results

**Goal link (§A.47).** Check the implications from the calibrated data to the limits on an exterior record and keep them separate from physical sourcing. [Plan](PLAN.md) · [Registration](ADMISSION.md) · [Owner decision](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7714161432)

## Inputs and commands

Use the prepared Lean 4.33.0 release (x86-64 Linux, commit `d8b18978322de05a8f3dba51ef03cf5461676c17`) with Mathlib `db584cd6d46c92f209a44c0f1c829460d327499d`. The pinned project uses [lean-toolchain](https://github.com/amaybaum/incompleteness/blob/f8c0f1878b801ba98383772cf04e1cd6b348c6ba/verification/lean-mathlib/lean-toolchain#L1), [lakefile.toml](https://github.com/amaybaum/incompleteness/blob/f8c0f1878b801ba98383772cf04e1cd6b348c6ba/verification/lean-mathlib/lakefile.toml#L1) and [this manifest](https://github.com/amaybaum/incompleteness/blob/f8c0f1878b801ba98383772cf04e1cd6b348c6ba/verification/programmes/oi-qm/reconstruction/joint-realization-914-20261212/lake-manifest.snapshot.json#L1) as lake-manifest.json. In this order their SHA-256 digests are

```
302cd63c54178885b89e669f33b38f12f4dd7ae7e5cac537b3203e3768d8fb2b
c776554aac324d25f2ccdee0d948d1a08c1835d0014c146c295cb5c9d903a0c1
acec4a1429929bed7c968ff5bd83ebfbe7bcc65d4d155bc84c56f923d3e1bd53
```

Use absolute paths. Set PROJECT to that prepared project, LIBRARY to the directory holding the unchanged [E2](https://github.com/amaybaum/incompleteness/blob/f8c0f1878b801ba98383772cf04e1cd6b348c6ba/verification/programmes/oi-qm/reconstruction/history-boundaries-914/E2.lean#L1) and [E3](https://github.com/amaybaum/incompleteness/blob/f8c0f1878b801ba98383772cf04e1cd6b348c6ba/verification/programmes/oi-qm/reconstruction/history-boundaries-914/E3.lean#L1) sources, and RECORD to this directory. Put the pinned binaries first on PATH. Use one fresh scratch output directory per pass. No project edits or library rebuilds.

```bash
set -eu
cd "$PROJECT"
OBJ=$(mktemp -d)
export LEAN_NUM_THREADS=2 MATHLIB_NO_CACHE_ON_UPDATE=1
export LEAN_PATH="$OBJ${LEAN_PATH:+:$LEAN_PATH}"
lean --version
for module in E2 E3 History Geometry Bound Reduction Order
do
  case "$module" in
    E2|E3) src="$LIBRARY" ;;
    *) src="$RECORD" ;;
  esac
  lake env lean --root="$src" -DwarningAsError=true -o "$OBJ/$module.olean" "$src/$module.lean"
done
```

## Author evidence

Final successful source checks in a reproducible dependency order. Each exited 0. The sequence numbers refer to the serialized author log. Peaks are sampled process-group RSS in KiB or the larger individual child high-water mark. Library objects were prepared once in the author pass. The independent reviewer starts with different empty outputs.

| Module | SHA-256 | Run | Seconds | Peak KiB |
|---|---|---:|---:|---:|
| E2 | `0f38c383061931ee9be39e088284e192ce992fc8b7019aca2933918cb9ed31b1` | 2 | 2.354 | 2576708 |
| E3 | `d3913169fed8bb39f4ddf980ada00d9e547bd65fbfdcfe5d62e136bd1cfa29b0` | 3 | 1.792 | 1750236 |
| History | `a02c7fdd10f2f21753801f73082d53fbba76f440821f8b2e7b88ff66c6480017` | 16 | 4.240 | 3522824 |
| Geometry | `02c9f6658f7aa5bd07bb315a587ea02f01fe8027c8e773730015471592b08573` | 7 | 4.409 | 3718272 |
| Bound | `a44493137a7d289e7b593d3f596ac2ef46de082c922c4e5d42b81ff6d0244691` | 22 | 5.557 | 3846292 |
| Reduction | `8b96bd947d42c40a4a63f4fd1bb4174835812addd5a3e63927e3ca56dcec02dd` | 23 | 3.939 | 3516532 |
| Order | `412d541054eb0f59fb8736affa02944672faabaab429d8a854294b8f67bffa31` | 9 | 3.174 | 3454536 |

The last successful runs alone cost 25.465 seconds. The actual author charge including setup, interim versions and failures is **78.003 seconds** across 23 calls (71.465 for F2 including version identification, 6.538 for F1 and F3). Peak 3846292 KiB. No borrowing from the 180-second reviewer allocation. The independent replay is reported separately in the signed review.

| Attempt | Seconds | Exit | Peak KiB |
|---|---:|---:|---:|
| 1 · preflight | 0.045 | 0 | 86600 |
| 2 · E2 | 2.354 | 0 | 2576708 |
| 3 · E3 | 1.792 | 0 | 1750236 |
| 4 · Geometry | 3.378 | 1 | 3668428 |
| 5 · Geometry | 3.882 | 1 | 3694892 |
| 6 · History | 3.004 | 1 | 3456096 |
| 7 · Geometry | 4.409 | 0 | 3718272 |
| 8 · Order | 3.364 | 1 | 3456120 |
| 9 · Order | 3.174 | 0 | 3454536 |
| 10 · Reduction | 1.778 | 1 | 2663420 |
| 11 · Reduction | 1.971 | 1 | 2564264 |
| 12 · Reduction | 2.050 | 0 | 2557960 |
| 13 · History | 3.816 | 1 | 3515536 |
| 14 · History | 3.805 | 0 | 3525468 |
| 15 · History | 4.561 | 1 | 3512376 |
| 16 · History | 4.240 | 0 | 3522824 |
| 17 · Bound | 4.510 | 1 | 3806516 |
| 18 · Bound | 3.638 | 0 | 3812016 |
| 19 · Reduction | 3.608 | 1 | 3466280 |
| 20 · Reduction | 3.490 | 1 | 3475624 |
| 21 · Bound | 5.638 | 1 | 3824052 |
| 22 · Bound | 5.557 | 0 | 3846292 |
| 23 · Reduction | 3.939 | 0 | 3516532 |

## Axiom reports on the final sources

| Module | Declarations | Dependencies |
|---|---|---|
| E2 | `HistoryCertificate.mixed`, `HistoryCertificate.newPair` | propext |
| E2 | `HistoryCertificate.error_floor` | propext, Classical.choice, Quot.sound |
| E3 | `EarlyGuess.conditionalNS`, `EarlyGuess.calibrated`, `EarlyGuess.perfect` | propext |
| History | `Origin.noSignalling`, `Origin.nullBlock`, `Origin.table`, `Origin.freshMeans`, `Origin.freshCorrelation`, `Origin.mixedX`, `Origin.mixedY`, `Origin.decompose`, `Origin.realEvent`, `Origin.complexRestriction` | propext, Classical.choice, Quot.sound |
| Geometry | `Origin.sides_orthogonal`, `Origin.buildSign`, `Origin.half_sym`, `Origin.half_contract`, `Origin.half_disagree`, `Origin.forms`, `Origin.finish` | propext, Classical.choice, Quot.sound |
| Bound | `Origin.allSettings`, `Origin.cancellations`, `Origin.signedX`, `Origin.signedY`, `Origin.pairAction`, `Origin.reduced_floor`, `Origin.history_floor`, `Origin.complex_floor`, `Origin.signedLift_events`, `Origin.projection_inclusion` | propext, Classical.choice, Quot.sound |
| Reduction | `Drop.diagonal`, `Drop.old`, `Drop.shared_conflict` | propext, Quot.sound |
| Reduction | `Drop.missing` | propext |
| Reduction | `Origin.OneSide.certificate`, `Origin.OneSide.withoutA`, `Origin.OneSide.withoutB` | propext, Classical.choice, Quot.sound |
| Order | `HistoryOrder.bob_first_obstruction` | propext, Classical.choice, Quot.sound |

These are selected public proof closures. Imported results, helper lemmas and consequences are distinguished in [F2](F2.md), [the joint deletion](JOINT.md) and [F3](F3.md). No empirical interpretation follows from kernel checking alone.
