# Lean evidence and reproduction

**Goal link (§A.47).** Identify which restrictions on later physically usable histories have kernel proofs. [Approved plan](PLAN.md) · [Registration](TESTS.md) · [Authority](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7711313608)

Use x86-64 Linux with Lean 4.33.0 and Mathlib commit `db584cd6d46c92f209a44c0f1c829460d327499d`. Use the [toolchain](https://github.com/amaybaum/incompleteness/blob/8fa85b117e43c9ccac5552c86a032a8c718eca97/verification/lean-mathlib/lean-toolchain#L1), [project](https://github.com/amaybaum/incompleteness/blob/8fa85b117e43c9ccac5552c86a032a8c718eca97/verification/lean-mathlib/lakefile.toml#L1) and [pinned manifest](https://github.com/amaybaum/incompleteness/blob/8fa85b117e43c9ccac5552c86a032a8c718eca97/verification/programmes/oi-qm/reconstruction/joint-realization-914-20261212/lake-manifest.snapshot.json#L1) at the comparison base. Install these as `lean-toolchain`, `lakefile.toml` and `lake-manifest.json` respectively in a separate prepared project. Ordered SHA-256 values follow.

```
302cd63c54178885b89e669f33b38f12f4dd7ae7e5cac537b3203e3768d8fb2b
c776554aac324d25f2ccdee0d948d1a08c1835d0014c146c295cb5c9d903a0c1
acec4a1429929bed7c968ff5bd83ebfbe7bcc65d4d155bc84c56f923d3e1bd53
```

With matching cached dependencies, the pinned toolchain on PATH and SOURCE pointing to the absolute directory of these three modules, run from that project.

```bash
export LEAN_NUM_THREADS=2
lean --version
lake env lean --root="$SOURCE" -DwarningAsError=true "$SOURCE/D2.lean"
lake env lean --root="$SOURCE" -DwarningAsError=true "$SOURCE/D3.lean"
lake env lean --root="$SOURCE" -DwarningAsError=true "$SOURCE/D1.lean"
```

## Author checks

One serialized group, at most two threads, 10 GiB peak limit. Peak is the larger of sampled group RSS and maximum child usage. The budget includes identification, failures and independent replay. The authors and coordinator used 7.127 elapsed seconds in total out of 180, reserving at least 60 and sufficient time for independent replay. Reused cached dependencies without rebuilding or changing them. Every attempted author invocation is below. No placeholders, added axioms or skipped proof obligations in the modules.

| Invocation | Seconds | Peak KiB | Exit | SHA-256 of source |
|---|---:|---:|---:|---|
| Identification | 0.090 | 87012 | 0 | Pinned executable |
| D2.lean | 2.228 | 2481976 | 0 | `dc3b66a725c76b63ce311e8a7cbaff5d854c96fa0b641506488cd19d17ddddde` |
| D3.lean | 2.352 | 2566632 | 0 | `e05477e334ceea0ce2ff37f4a814cf6168ebbaff2245809aaccc6b3d47758ad6` |
| D1.lean | 2.457 | 2565964 | 0 | `f05dfe2a97e90d3439857e6f4676e2287f478052356daa6d454f26393c49bb1e` |

Expected version and axiom reports from the three files, in command order.

```
Lean (version 4.33.0, x86_64-unknown-linux-gnu, commit d8b18978322de05a8f3dba51ef03cf5461676c17, Release)
'LocalTiming.crosses' depends on axioms: [propext, Classical.choice, Quot.sound]
'LocalTiming.quiet_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'LocalTiming.silent_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'MarkedPorts.ready' depends on axioms: [propext, Classical.choice, Quot.sound]
'MarkedPorts.lower' depends on axioms: [propext, Classical.choice, Quot.sound]
'MarkedPorts.upper' depends on axioms: [propext, Classical.choice, Quot.sound]
'MarkedPorts.unique' depends on axioms: [propext, Classical.choice, Quot.sound]
'MarkedPorts.cutoff' depends on axioms: [propext, Classical.choice, Quot.sound]
'MarkedPorts.quarter_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'ContactBias.after_miss' depends on axioms: [propext, Classical.choice, Quot.sound]
'ContactBias.contrast' depends on axioms: [propext]
'ContactBias.equal_score' depends on axioms: [propext, Classical.choice, Quot.sound]
'ContactBias.matched' depends on axioms: [propext]
'ContactBias.rows' depends on axioms: [propext]
'ContactBias.balance' depends on axioms: [propext]
```

## What is checked

* **[D3](D3.lean).** `ready`, `lower` and `upper` establish the needed inequalities on a single opportunity. `unique` needs only the resulting support, the upper-row mass and the second-word masses. `cutoff` checks the exact condition preventing a second B edge on the lower half. `quarter_bound` derives the strict residual constraint from an interior gap instance.
* **[D1](D1.lean).** `after_miss` covers the settled changed-gap comparison after a miss. `contrast` characterizes when a change of inner load changes the response. `equal_score`, `matched`, `rows` and `balance` check the finite donor masses, scores and response counts at each offset. The arbitrary score in the kernel is natural-valued.
* **[D2](D2.lean).** `crosses` uses an attained upper endpoint and a bound. `quiet_iff` permits any tick payload on an actual crossing. `silent_iff` gives both directions of the criterion for a common stochastic prediction in a silent status cell. It needs only the two specified test doses, positivity of gaps, empty mass, monotonicity and splitting at balance.

The lifts to the apparatus, population calculations outside the indicated finite counts, quantum effects, timing tolerances, action channels and physical controls are analytical. The archived trace and recovered-site results are reused. No optical apparatus, preparation distribution, native loading, event probability, or measured performance is certified by the compiler.
