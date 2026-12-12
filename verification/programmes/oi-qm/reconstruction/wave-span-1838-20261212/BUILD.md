# Wave-span certificate | 12 December 2026

[Approved limits](https://github.com/amaybaum/incompleteness/issues/1838#issuecomment-7645498408) · [Independent plan review](https://github.com/amaybaum/incompleteness/issues/1838#issuecomment-7645301608) · [Draft #1907](https://github.com/amaybaum/incompleteness/pull/1907)

The execution used the existing isolated Linux x86-64 project with Lean 4.33.0, commit `d8b18978322de05a8f3dba51ef03cf5461676c17`, and Mathlib `db584cd6d46c92f209a44c0f1c829460d327499d`. Scientific base `b95bd3fc815cd824cfe589cd5a2babd6e3e66442`. Branch base `7e2a6d61bce3b2aafc35b32a4bd5b574f03729b2` after #1889.

| Record | SHA-256 |
|---|---|
| PLAN.md | `63ac204b7a253aa7963c4d43c95f666fb64104d09ea165dadd2983bf9701a01d` |
| lean-toolchain | `302cd63c54178885b89e669f33b38f12f4dd7ae7e5cac537b3203e3768d8fb2b` |
| lakefile.toml | `c776554aac324d25f2ccdee0d948d1a08c1835d0014c146c295cb5c9d903a0c1` |
| lake-manifest.snapshot.json | `acec4a1429929bed7c968ff5bd83ebfbe7bcc65d4d155bc84c56f923d3e1bd53` |
| WaveSpan.lean | `da3be00d3c7bc0a84bbbdf34d74248936f8bb518aaa82960adbde5ca712e23af` |
| LEAN-CHECK.txt | `15ceedcdf355593dfc6ef4c7c1ea1ed8dc23c9d836b7672c567e9bfb43a4d607` |

**Preflight.** The scratch volume had 2.4 GiB free, 16 GiB cgroup RAM and four CPU equivalents. Toolchain, project, Mathlib checkout and manifest matched. No compiled `ObsFoundRecord` was available. Its imports include the Mathlib umbrella and three OIBridge modules. The [prior resource assessment](https://github.com/amaybaum/incompleteness/blob/5060485a758368e45d4747b38d5da3c48b3f29ae/verification/programmes/oi-qm/reconstruction/ret-ring-lower-bound-1794-20261210/RUNNER-PREFLIGHT.md#L1) also records the absence of this dependency chain. No broad rebuild was attempted. The existing cache supplied the targeted dependencies with one additional entry. The development cache also included Mathlib.Tactic.Module, unused in the final source.

**Evidence.** One 186-line Lean module. The author used 14.178 seconds in the toolchain version check, focused cache preparation and four development and final Lean calls combined. Peak observed resident usage was 2,847,484 KiB, monitoring the process group and child high-water marks. Only the final strict run on the recorded source is evidence. It exited zero with the complete six-statement output in [LEAN-CHECK.txt](LEAN-CHECK.txt), reporting only standard foundations. The archived specialization remains the [paper bridge](RESULT.md).

## Reproduction

Use the pinned compiler and Lake on PATH. Set SOURCE to this archive's absolute path and BASE to the pinned checkout. From a fresh isolated directory use the [existing procedure](https://github.com/amaybaum/incompleteness/blob/1b48438ec417d37b1b5af3129c1d8fcf8fdb857f/verification/programmes/oi-qm/reconstruction/comp1-lean-bridge-868-20261209/BUILD.md#L1-L67). In a matching existing project omit the copies and manifest generation.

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
lake exe cache get Mathlib.Algebra.Field.ZMod Mathlib.LinearAlgebra.Pi \
  Mathlib.LinearAlgebra.Span.Basic Mathlib.Tactic.Ring
lake env lean --root="$SOURCE" -DwarningAsError=true "$SOURCE/WaveSpan.lean" > check.txt 2>&1
cmp check.txt "$SOURCE/LEAN-CHECK.txt"
```
