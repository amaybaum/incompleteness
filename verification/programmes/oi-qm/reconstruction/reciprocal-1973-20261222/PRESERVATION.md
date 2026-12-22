# Reciprocal preparation, measurement and return

These standalone mathematical results support [#1973 M2–M4](https://github.com/amaybaum/incompleteness/issues/1973#issuecomment-7946008673). Each result is conditional on the hypotheses in its statement. How an apparatus supplies the contacts, record restrictions, joint preparation and transformations remains open.

| Proof | Theorems | Definitions | Scope |
|---|---:|---:|---|
| [L46](lean/L46.lean) | 21 | 13 | Unit ball from equality with the polar in a common pairing and an upper bound. The nonunit estimate uses additional hypotheses, including squared Cauchy. |
| [L47](lean/L47.lean) | 30 | 10 | Diamond preparations, polar readers and the optimal single-contact approximation error for the restricted menu. |
| [L48](lean/L48.lean) | 37 | 24 | Finite conditional dispersion, Bell deficit and equality tests, including a threshold record. |
| [L49](lean/L49.lean) | 41 | 28 | Planar support, conditional instrument scores, the path cross-moment and the specified calibrated Bell comparison. |
| [L50](lean/L50.lean) | 53 | 22 | Weighted comparisons and return calibration on an observable. Conditional persistence, transient control and nonrepetition. |

The five sources preserve 182 theorem declarations and 97 definitions as independently replayed. They use bundled Std. Reported axiom dependencies are subsets of `propext`, `Classical.choice` and `Quot.sound`.

## Standalone check

Use [Lean 4.33.0](../../../../lean-mathlib/lean-toolchain) with bundled Std. Put its bin directory first on PATH, copy the five files to a clean directory and run there.

```sh
set -eu
unset LEAN_PATH
for file in L46.lean L47.lean L48.lean L49.lean L50.lean
do
  lean -j1 "$file"
done
```

Check each exit status, diagnostics, types and printed axiom dependencies. The ordinary repository CI checks and standalone replay serve separate purposes. No custom project or private input is required.