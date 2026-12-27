# Lean evidence and reproduction

**Goal link (§A.47).** Identify the exact proof obligations checked for native dependence, history consistency and the score of an exterior record. [Approved plan](PLAN.md) · [Registration](ADMISSION.md) · [Authority](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7712851922)

Use x86-64 Linux with Lean 4.33.0 and Mathlib commit `db584cd6d46c92f209a44c0f1c829460d327499d`. Use the [toolchain](https://github.com/amaybaum/incompleteness/blob/edeb9824bfb6243752ea4d58294f3a2244b2c0d5/verification/lean-mathlib/lean-toolchain#L1), [project](https://github.com/amaybaum/incompleteness/blob/edeb9824bfb6243752ea4d58294f3a2244b2c0d5/verification/lean-mathlib/lakefile.toml#L1) and [pinned manifest](https://github.com/amaybaum/incompleteness/blob/edeb9824bfb6243752ea4d58294f3a2244b2c0d5/verification/programmes/oi-qm/reconstruction/joint-realization-914-20261212/lake-manifest.snapshot.json#L1) at the comparison base. Install these as `lean-toolchain`, `lakefile.toml` and `lake-manifest.json` respectively in a separate prepared project. Ordered SHA-256 values follow.

```
302cd63c54178885b89e669f33b38f12f4dd7ae7e5cac537b3203e3768d8fb2b
c776554aac324d25f2ccdee0d948d1a08c1835d0014c146c295cb5c9d903a0c1
acec4a1429929bed7c968ff5bd83ebfbe7bcc65d4d155bc84c56f923d3e1bd53
```

With matching cached dependencies, the pinned toolchain on PATH and SOURCE pointing to the absolute directory of these three modules, run from that project.

```bash
export LEAN_NUM_THREADS=2
lean --version
lake env lean --root="$SOURCE" -DwarningAsError=true "$SOURCE/E3.lean"
lake env lean --root="$SOURCE" -DwarningAsError=true "$SOURCE/E1.lean"
lake env lean --root="$SOURCE" -DwarningAsError=true "$SOURCE/E2.lean"
```

## Author checks

One serialized group. Two threads maximum and a 10 GiB peak limit. The launcher logged the larger of sampled process-group RSS and maximum child usage. Every attempted command counts. The authors and coordinator used 11.255 elapsed seconds of 180, leaving at least 60 seconds for independent replay. The two unsuccessful E1 checks involved integer index conversion and tactic errors during construction of legal histories. Only the successful final sources support the claims. No dependency changes or rebuilds.

| Command | Elapsed seconds | Peak KiB | Exit | Source SHA-256 |
|---|---:|---:|---:|---|
| Identification | 0.045 | 86720 | 0 | Pinned executable |
| E3.lean | 1.692 | 1638784 | 0 | `d3913169fed8bb39f4ddf980ada00d9e547bd65fbfdcfe5d62e136bd1cfa29b0` |
| E1.lean | 2.552 | 1638116 | 1 | `be3223412a54a16eb4c6a142d5a777b0040da21d58adf1bca8bd94dfa171da69` |
| E1.lean | 2.453 | 1645108 | 1 | `f5774cc9ee81965e44decd1d614b23da102d8e7cd6607af7f9e159dbe9099442` |
| E1.lean | 2.162 | 1641960 | 0 | `02a2c87810567b77407a8360766f6bd1a4b5c0d266ab371d0c135f1d84e34b12` |
| E2.lean | 2.351 | 2569968 | 0 | `0f38c383061931ee9be39e088284e192ce992fc8b7019aca2933918cb9ed31b1` |

Expected successful identification and axiom reports in command order follow. Each final invocation must exit 0 with warnings as errors.

```
Lean (version 4.33.0, x86_64-unknown-linux-gnu, commit d8b18978322de05a8f3dba51ef03cf5461676c17, Release)
'EarlyGuess.conditionalNS' depends on axioms: [propext]
'EarlyGuess.calibrated' depends on axioms: [propext]
'EarlyGuess.perfect' depends on axioms: [propext]
'SharedExtreme.legal' depends on axioms: [propext, Quot.sound]
'SharedExtreme.propagate' depends on axioms: [propext, Quot.sound]
'SharedExtreme.table' depends on axioms: [propext, Classical.choice, Quot.sound]
'SharedExtreme.witnesses' depends on axioms: [propext, Classical.choice, Quot.sound]
'SharedExtreme.equality_changes' depends on axioms: [propext, Classical.choice, Quot.sound]
'HistoryCertificate.mixed' depends on axioms: [propext]
'HistoryCertificate.newPair' depends on axioms: [propext]
'HistoryCertificate.error_floor' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## Evidence boundary

* [E1](E1.lean) checks the legal history, two fronts, complete witness table, single-coordinate difference and equality change for arbitrary natural n, used at n = T−1. The interpretation in physical coordinates, implications for procedures and forward availability controls are in [E1.md](E1.md).
* [E2](E2.lean) checks the integer inner products behind the mixed and new contexts and the scalar error floor under the two expanded inequalities. The common atom lift, physical comparison, outcome spans and derivation of those inequalities are analytical in [E2.md](E2.md) and [R.md](R.md).
* [E3](E3.lean) checks the scaled split, margins, calibration and perfect counts on the specified table. The conversion into the score and the controls on physical access are in [E3.md](E3.md).

The eleven listed results report only subsets of the three permitted axioms. No placeholders or additional axioms are used. No native measurement source, ensemble law, unlimited restriction on observation or measured performance is certified.
