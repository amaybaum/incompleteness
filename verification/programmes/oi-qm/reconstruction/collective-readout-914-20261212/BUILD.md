# Collective readout | Reproduction record

[Freeze](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7658163374) · [Draft #1915](https://github.com/amaybaum/incompleteness/pull/1915) · [Lean source](CollectiveReadout.lean) · [Strict output and axiom reports](LEAN-CHECK.txt)

**Scope.** For #914, P-C and O-INS, check the finite product bounds and the protection criterion stated in this module. The executable claim concerns the mathematical implications only. The physical and asymptotic bridges in [the plan](PLAN.md) remain outside the check.

**Environment.** Base `9cf230447e69eb3ff2b2637cb36ca88ea20ddf32`, Linux x86-64, Lean 4.33.0 (`d8b18978322de05a8f3dba51ef03cf5461676c17`), Mathlib `db584cd6d46c92f209a44c0f1c829460d327499d`. The manifest used here is byte-identical to the [preserved manifest](https://github.com/amaybaum/incompleteness/blob/9cf230447e69eb3ff2b2637cb36ca88ea20ddf32/verification/programmes/oi-qm/reconstruction/joint-realization-914-20261212/lake-manifest.snapshot.json#L1). Use the same pinned dependencies in the isolated project. No global import, dependency change or broad rebuild.

| Input or output | SHA-256 |
|---|---|
| PLAN.md | `2e165877052fbc0429a39307fad5835a90685c5e5f41e6a80c7d1b5c1829285d` |
| lean-toolchain | `302cd63c54178885b89e669f33b38f12f4dd7ae7e5cac537b3203e3768d8fb2b` |
| lakefile.toml | `c776554aac324d25f2ccdee0d948d1a08c1835d0014c146c295cb5c9d903a0c1` |
| lake-manifest.json | `acec4a1429929bed7c968ff5bd83ebfbe7bcc65d4d155bc84c56f923d3e1bd53` |
| CollectiveReadout.lean | `7445e3ab68c4f6dfe56427f14f0eaceb07e0ae6e209c2c87f8489f5c630bc90c` |
| LEAN-CHECK.txt | `d99f498c47d63675c7adc4ad4fc7b5edce1b25064ec973f9a62112859369eebf` |

## Reproduction

Set `BASE` to the absolute pinned repository root and `SOURCE` to this record directory. Use the matching compiler and Lake on PATH. In a fresh directory copy the project files and the existing lock snapshot. For an existing matching project skip the copies and cache fetch. Require the manifest and Mathlib commit checks in either case. The author used the existing targeted cache.

```bash
set -eu
export LEAN_NUM_THREADS=2 MATHLIB_NO_CACHE_ON_UPDATE=1
export MATHLIB_CACHE_GET_URL=https://cache.mathlib.org/mathlib4
export MATHLIB_CACHE_DIR="$PWD/cache"
LOCK="$BASE/verification/programmes/oi-qm/reconstruction/joint-realization-914-20261212/lake-manifest.snapshot.json"
cp "$BASE/verification/lean-mathlib/lean-toolchain" .
cp "$BASE/verification/lean-mathlib/lakefile.toml" .
cp "$LOCK" lake-manifest.json
lean --version
lake exe cache get Mathlib.Algebra.Order.BigOperators.Expect Mathlib.Data.Fintype.Powerset Mathlib.Data.Nat.Choose.Central Mathlib.Data.Real.Basic Mathlib.Tactic.FieldSimp Mathlib.Tactic.Linarith Mathlib.Tactic.NormNum Mathlib.Tactic.Positivity Mathlib.Tactic.Ring
cmp lake-manifest.json "$LOCK"
test "$(git -C .lake/packages/mathlib rev-parse HEAD)" = db584cd6d46c92f209a44c0f1c829460d327499d
lake env lean --root="$SOURCE" -DwarningAsError=true "$SOURCE/CollectiveReadout.lean" > check.txt 2>&1
cmp check.txt "$SOURCE/LEAN-CHECK.txt"
```

## Author resources

The window opened on 12 December 2026 at 19:16:53 UTC. Author preflight checked project pins, compiler, available storage and memory. A local wrapper first tried to collect imports before a source existed. That setup error was corrected before the version check. It invoked no compiler or cache process.

The 567-line source passed in 3.59 seconds. The 28 printed axiom reports use only `propext`, `Classical.choice` and `Quot.sound`. The author used 43.676 seconds across 12 calls, including the version check and 6 unsuccessful development checks. Peak observed resident use was 2746672 KiB by process-group sampling and child high-water marks. The budget is 600 seconds cumulative including independent replay with two Lean threads and 12 GiB peak resident memory. See the independent review for its share of the same allowance. No ordinary remote CI outcome substitutes for this isolated check.
