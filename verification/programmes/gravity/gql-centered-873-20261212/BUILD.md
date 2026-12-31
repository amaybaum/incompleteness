# G-QL kernel evidence | 12 December 2026

[Plan and sole non-author plan review](https://github.com/amaybaum/incompleteness/issues/873#issuecomment-7644357139) · [Freeze](https://github.com/amaybaum/incompleteness/issues/873#issuecomment-7645074079) · [Guiding draft](https://github.com/amaybaum/incompleteness/pull/1906)

**Pins.** Execution used the existing isolated Linux x86-64 project with Lean 4.33.0, commit `d8b18978322de05a8f3dba51ef03cf5461676c17`, and Mathlib `db584cd6d46c92f209a44c0f1c829460d327499d`. The scientific base is `7f32989b8d278cc620b15d3a06ad1d16936f12bb`. The research branch starts on `b95bd3fc815cd824cfe589cd5a2babd6e3e66442` after BOOST-VAC preservation. No shared infrastructure changed.

| File | SHA-256 |
|---|---|
| PLAN.md | `d19c4551fd657425ff4924c0dea2c6cdc8ee5d2a75441b569ce9d493766712b1` |
| lean-toolchain | `302cd63c54178885b89e669f33b38f12f4dd7ae7e5cac537b3203e3768d8fb2b` |
| lakefile.toml | `c776554aac324d25f2ccdee0d948d1a08c1835d0014c146c295cb5c9d903a0c1` |
| lake-manifest.snapshot.json | `acec4a1429929bed7c968ff5bd83ebfbe7bcc65d4d155bc84c56f923d3e1bd53` |
| GQLCentered.lean | `b51879f6582ab24f1d88b406e9b7ab5e83c849f2b7fc8569abf01616acf5f4c9` |
| LEAN-CHECK.txt | `93b6e755cde92f36f01e955e83c9fbe4f5be7c4aba53684d15817bf7dcf41e44` |

**Preflight and use.** The scratch volume had 2.9 GiB free, 16 GiB cgroup RAM and four CPU equivalents. The toolchain, project, manifest and Mathlib checkout matched the pins. The focused cache command added 480 entries. One module, 434 lines. The version check, cache and eight development and final Lean calls used 46.56 seconds of the 900-second local budget. Peak observed resident usage was 4,230,000 KiB, below 12 GiB, monitoring the process group and child high-water marks. Intermediate edits resolved declaration, type inference and API issues. Only the final strict run is evidence for this source. The exact command exited zero and printed the six standard-foundation axiom reports in [LEAN-CHECK.txt](LEAN-CHECK.txt).

## Reproduction

Use the pinned Lean distribution and Lake on PATH. Set SOURCE to this archive's absolute directory and BASE to the pinned checkout. In a fresh isolated directory follow the [existing cache procedure](https://github.com/amaybaum/incompleteness/blob/1b48438ec417d37b1b5af3129c1d8fcf8fdb857f/verification/programmes/oi-qm/reconstruction/comp1-lean-bridge-868-20261209/BUILD.md#L1-L67). For an existing matching isolated project skip copying, manifest generation and package setup.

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
lake exe cache get Mathlib.Analysis.Fourier.FiniteAbelian.PontryaginDuality \
  Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap \
  Mathlib.MeasureTheory.Integral.Bochner.Set \
  Mathlib.Topology.ContinuousMap.Compact Mathlib.Tactic.Ring
lake env lean --root="$SOURCE" -DwarningAsError=true "$SOURCE/GQLCentered.lean" > check.txt 2>&1
cmp check.txt "$SOURCE/LEAN-CHECK.txt"
```

The statements and remaining external dependencies are separated in [RESULT.md](RESULT.md).
