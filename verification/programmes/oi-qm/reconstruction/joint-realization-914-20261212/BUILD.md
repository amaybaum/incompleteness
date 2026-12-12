# Joint realization | Reproduction record, 12 December 2026

[Scope and limits](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7651456498) · [Draft #1911](https://github.com/amaybaum/incompleteness/pull/1911) · [Source](JointRealization.lean) · [Strict output](LEAN-CHECK.txt)

The existing isolated Linux x86-64 runner used Lean 4.33.0 (commit `d8b18978322de05a8f3dba51ef03cf5461676c17`), Mathlib `db584cd6d46c92f209a44c0f1c829460d327499d` and the project pins at `873f994cb7e9dd921cef358e5be70d7833821414`. The targeted Mathlib objects were cached. The optional OIBridge import was unavailable in this isolated cache, so `PSD.bound` uses the square identity permitted in the plan. No dependencies were rebuilt or changed.

| File | SHA-256 |
|---|---|
| PLAN.md | `cc048a823c3209109d9d16c3fe77c52157b9d7273de22d2b8662cefafa5d7319` |
| lean-toolchain | `302cd63c54178885b89e669f33b38f12f4dd7ae7e5cac537b3203e3768d8fb2b` |
| lakefile.toml | `c776554aac324d25f2ccdee0d948d1a08c1835d0014c146c295cb5c9d903a0c1` |
| lake-manifest.snapshot.json | `acec4a1429929bed7c968ff5bd83ebfbe7bcc65d4d155bc84c56f923d3e1bd53` |
| JointRealization.lean | `7d1676f979abca677168734197a1bf296528400d5cceadb4643a88bb865f823a` |
| LEAN-CHECK.txt | `65955b0d33c80fa984f4511646a2c009aa2678c0967bf848f0e7e6a84f6bb430` |

The freeze began at 12:19:45 UTC and the ceiling is 14:04:45 UTC. Preflight checked pins, cached dependencies, 2.4 GiB of free scratch space, a 16 GiB memory limit on the host and a 12 GiB process-group budget. Author time for the version check plus four local Lean calls was 11.414 seconds including development failures. The 271-line final module passed in 2.756 seconds with warnings treated as errors. Monitored peak was 3,007,316 KiB, using process-group samples and child high-water marks. Only the final successful call is the archived proof output. Its 18 axiom reports list only `propext`, `Classical.choice` and `Quot.sound`. The independent review records any further use of the same 600-second cumulative check allowance.

## Procedure

Use the matching Lean and Lake on PATH. Set `SOURCE` to this archive's absolute directory and `BASE` to the pinned checkout. In a fresh isolated directory use the following commands. In a matching cached project omit the copy, update and cache retrieval steps and retain the comparisons. No umbrella build is needed.

```bash
set -eu
cp "$BASE/verification/lean-mathlib/lean-toolchain" .
cp "$BASE/verification/lean-mathlib/lakefile.toml" .
export LEAN_NUM_THREADS=2 MATHLIB_NO_CACHE_ON_UPDATE=1
export MATHLIB_CACHE_GET_URL=https://cache.mathlib.org/mathlib4
export MATHLIB_CACHE_DIR="$PWD/cache"
lean --version
lake update
cmp lake-manifest.json "$SOURCE/lake-manifest.snapshot.json"
test "$(git -C .lake/packages/mathlib rev-parse HEAD)" = db584cd6d46c92f209a44c0f1c829460d327499d
lake exe cache get Mathlib.Analysis.Real.Sqrt Mathlib.Tactic.Linarith Mathlib.Tactic.FieldSimp \
  Mathlib.Tactic.Ring Mathlib.Tactic.NormNum
lake env lean --root="$SOURCE" -DwarningAsError=true "$SOURCE/JointRealization.lean" > check.txt 2>&1
cmp check.txt "$SOURCE/LEAN-CHECK.txt"
```
