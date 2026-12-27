# Evidence for the two-exposure comparison

**Goal link (§A.47).** Which parts of the [#914 and #1723 result](RESULT.md) about retaining and using joint histories have a Lean proof? [Approved plan](PLAN.md) · [Owner decision and freeze](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7710101513) · [Plan review](PLAN-REVIEW.md).

Use Linux x86-64, Lean 4.33.0 (`d8b18978322de05a8f3dba51ef03cf5461676c17`) and Mathlib `db584cd6d46c92f209a44c0f1c829460d327499d`. Scientific source records stop at [bc892783](https://github.com/amaybaum/incompleteness/commit/bc89278350f34904b3d8b9de5974c6d723f82679). For a clean reproduction copy `verification/lean-mathlib/lean-toolchain`, `verification/lean-mathlib/lakefile.toml` and [the manifest snapshot](https://github.com/amaybaum/incompleteness/blob/bc89278350f34904b3d8b9de5974c6d723f82679/verification/programmes/oi-qm/reconstruction/joint-realization-914-20261212/lake-manifest.snapshot.json#L1) as `lake-manifest.json` to an isolated project. Their respective SHA-256 digests are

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
lake env lean --root="$SOURCE" -DwarningAsError=true "$SOURCE/C.lean"
```

## Run record

The clock started at 18:46:39 UTC on 14 December 2026. Admission at 18:47:56 followed [registration of the comparisons](https://github.com/amaybaum/incompleteness/blob/4043d9bd5cf8dd13bb3d74eee665c43c7c3b2635/verification/programmes/oi-qm/reconstruction/phase-histories-914/TESTS.md#L1). The [recovery rule](https://github.com/amaybaum/incompleteness/blob/05df6ba3f7428b33aae88d9cf8478714e70db8b9/verification/programmes/oi-qm/reconstruction/phase-histories-914/LAW.md#L1) was recorded before evaluation of the protected later responses. The two prior stages of #1946 supply no scientific input here.

One serialized process group, two threads and a 10 GiB peak ceiling. The monitor sampled the process group and took the larger of the sampled sum and the maximum child usage. The preflight and author commands used 2.882 of 90 aggregate elapsed seconds. At least 30 seconds reserved for replay. No other author compiler or Lake calls, dependency changes or rebuilds.

| Command | Seconds | Peak KiB | Exit | Input |
|---|---:|---:|---:|---|
| Identification | 0.089 | 87716 | 0 | Pinned Lean executable |
| Module check | 2.793 | 2559772 | 0 | C.lean SHA-256 `61b684147b71ee4bba184f53df091cc06558a20b55378a230c8d68183df02b96` |

```
Lean (version 4.33.0, x86_64-unknown-linux-gnu, commit d8b18978322de05a8f3dba51ef03cf5461676c17, Release)
'OldBias.excess' depends on axioms: [propext, Classical.choice, Quot.sound]
'OldBias.same_bit' depends on axioms: [propext, Classical.choice, Quot.sound]
'OldBias.repeat_mass' depends on axioms: [propext, Classical.choice, Quot.sound]
'OldBias.pair_conflict' depends on axioms: [propext, Classical.choice, Quot.sound]
'OldBias.disarmed_row' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## Scope of the proof

The five results in [C.lean](C.lean) distinguish the local response from its probability under a fixed stock.

* **excess** and **same_bit** identify the only extra response and a sufficient margin for exact recovery of the old balanced bit.
* **repeat_mass** needs the writer rule on first hits and the two threshold masses. It does not need a distribution inside each interval or a silent-site law.
* **pair_conflict** replaces exact writer equalities by one-sided conditions at the bright and balanced doses and uses only monotonicity, empty mass zero and positive balanced mass. Its conclusion compares the two unaveraged sums. Both are divided by two in the experiment.
* **disarmed_row** checks just the final subtraction once the eligible switch rate is fixed.

The event functional can be the ordinary finite weighted sum of the supplied stock. The logical statements assume only the event comparisons they name. The physical correspondence, joint tables and service, held-out substitution, positive operator arguments, classical and quantum comparisons are analytical. No complete quantum apparatus, timing calibration, source law or native preparation is verified by Lean.
