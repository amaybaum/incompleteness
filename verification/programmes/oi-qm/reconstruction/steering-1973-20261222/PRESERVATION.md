# Retained information, steering and Bell comparisons

Five standalone proofs support [#1973 M2–M4](https://github.com/amaybaum/incompleteness/issues/1973#issuecomment-7940871086). Each theorem states its algebraic or operational premises. Physical implementation of the records, source, conditional geometry and controls remains open.

| Proof | Theorems | Definitions | Scope |
|---|---:|---:|---|
| [L41](lean/L41.lean) | 22 | 16 | Finite compatible records. Comparison errors, 5/4 and sharp 25/18 penalties, zero mass and sharpness tests. |
| [L42](lean/L42.lean) | 31 | 17 | General penalty, endpoint and equality checks and a sharp two-moment comparison under an affinity premise. |
| [L43](lean/L43.lean) | 27 | 20 | Transfer errors, finite common labels, the sharp joint-table cost and its biased instance. |
| [L44](lean/L44.lean) | 27 | 23 | Conditional Bell bounds in two orientations, a saturating table, finite refinement and prediction supports. |
| [L45](lean/L45.lean) | 55 | 30 | Contraction test for a specified microscopic product class. The fair binary realization concerns the correlation projection. Biased marginals need separate tests. |

There are 162 theorem declarations and 106 definitions, including supporting results. The files preserve the independently replayed sources. All depend on the pinned Lean distribution and its kernel. The reported axiom dependencies are subsets of `propext`, `Classical.choice` and `Quot.sound`.

## Standalone check

Use [Lean 4.33.0](../../../../lean-mathlib/lean-toolchain) with bundled Std. Put its bin directory first on PATH, copy the five files to a clean directory and run there.

```sh
set -eu
unset LEAN_PATH
for file in L41.lean L42.lean L43.lean L44.lean L45.lean
do
  lean -j1 "$file"
done
```

Check each exit status, diagnostics, types and printed axiom dependencies. The ordinary repository CI checks and standalone replay serve separate purposes. No custom project or private input is required.