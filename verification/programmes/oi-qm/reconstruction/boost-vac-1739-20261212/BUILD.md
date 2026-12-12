# BOOST-VAC reproduction and proof boundary

The source is one isolated Lean module. It was checked on 12 December 2026 with Lean 4.33.0, commit d8b18978322de05a8f3dba51ef03cf5461676c17, Lake 5.0.0-src+d8b1897 and Mathlib db584cd6d46c92f209a44c0f1c829460d327499d. The [previously successful setup](https://github.com/amaybaum/incompleteness/blob/1b48438ec417d37b1b5af3129c1d8fcf8fdb857f/verification/programmes/oi-qm/reconstruction/comp1-lean-bridge-868-20261209/BUILD.md#L1-L67) was used in an isolated project. No shared OIBridge module or build configuration changed.

## Preflight and reproduction

Before building, verify an isolated scratch location and the pinned dependency files. This run started with 8.8 GiB free there, 16 GiB cgroup RAM and four CPU equivalents. The official compiler tarball matched SHA-256 `4b3fb03c29a1e0a253fb1d11f9bae3725f19a0dc6fc09b3ea16d2c9df3349e2c`. At the base in SOURCE-CONTROL.md the SHA-256 of lean-toolchain was `302cd63c54178885b89e669f33b38f12f4dd7ae7e5cac537b3203e3768d8fb2b`, that of lakefile.toml was `c776554aac324d25f2ccdee0d948d1a08c1835d0014c146c295cb5c9d903a0c1`. The generated dependency manifest matched the preserved snapshot, SHA-256 `acec4a1429929bed7c968ff5bd83ebfbe7bcc65d4d155bc84c56f923d3e1bd53`. All 2471 selected cache entries decompressed. The cache client and retrieval used 27 elapsed seconds and four focused Lean invocations including development checks used a combined 15 elapsed seconds, rounded to whole seconds. Two intermediate checks required local corrections. Only the final successful check is evidence for this source.

With the pinned compiler and Lake on PATH, set SOURCE to the absolute path of this directory and BASE to the absolute path of the pinned base checkout. Use the following from a fresh scratch directory.

```bash
set -eu
cp "$BASE/verification/lean-mathlib/lean-toolchain" .
cp "$BASE/verification/lean-mathlib/lakefile.toml" .
export MATHLIB_NO_CACHE_ON_UPDATE=1 MATHLIB_CACHE_GET_URL=https://cache.mathlib.org/mathlib4
export MATHLIB_CACHE_DIR="$PWD/cache"
lean --version
lake --version
lake update
cmp lake-manifest.json "$SOURCE/lake-manifest.snapshot.json"
lake exe cache get Mathlib.LinearAlgebra.Matrix.Notation \
  Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic \
  Mathlib.MeasureTheory.Integral.Bochner.Basic Mathlib.Tactic.Linarith Mathlib.Tactic.Ring
lake env lean --root="$SOURCE" -DwarningAsError=true "$SOURCE/BoostVac.lean" > check.txt 2>&1
cmp check.txt "$SOURCE/LEAN-CHECK.txt"
```

## Evidence

The final Lean command exited zero on source SHA-256 `f3e1d1624224923da8fe8e888b983cba44ad5c6fd7282a9a27eb1f53fd9c5213`. LEAN-CHECK.txt is its complete output. All six declarations use only propext, Classical.choice and Quot.sound. The kernel checks the real stationary block iff and stable normalization, raw transport through a common iterated map, the single-endpoint conversion bound under measurable and almost-everywhere hypotheses, the normalized inequality and its finite restricted-measure specialization. The formal statement has genuine integral tests, a Lipschitz estimate and a raw-law hypothesis on an admissible class. It takes no equality of weighted tests or pre-proved packet comparison.

The scalar Fourier reduction and spectral identification, the concrete boost action and its domain, admissibility and support, shell Jacobian, lattice estimates, exact continuum argument, regularity limit, classical Gaussian realization and thermal contrast are paper mathematics. Physical preparation, operational access and statistical boost invariance remain unsourced.
