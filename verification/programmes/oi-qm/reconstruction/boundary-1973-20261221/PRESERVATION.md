# Operational tests of path knowledge and return

Five standalone mathematical proofs support [#1973 M2–M4](https://github.com/amaybaum/incompleteness/issues/1973#issuecomment-7926469265). Their hypotheses specify the required physical comparisons or algebraic data. Preparation, steering, isolation and the availability of the relevant records still require independent physical justification.

| Proof | Theorems | Definitions | Scope |
|---|---:|---:|---|
| [L36](lean/L36.lean) | 24 | 20 | Signed support inequalities, comparison errors and the calibrated coefficients. The axis result has explicit positivity premises. |
| [L37](lean/L37.lean) | 33 | 7 | Intersection, error tolerances, separating directions and a finite gap with a missing normal. The axes restrict the score square. |
| [L38](lean/L38.lean) | 31 | 17 | A common clipped witness and sharp comparison costs for the four specified lotteries. Extensions to all lotteries require further arguments. |
| [L39](lean/L39.lean) | 40 | 24 | Compatible affine rows, event simulation, bounds and examples. A signed allocation enters the algebra. A probability model needs normalization and a nonzero sharp marker example needs two or more labels. |
| [L40](lean/L40.lean) | 23 | 22 | Seven inspection bounds, schedules and finite checks for seven and eight. The external inspection tape may be accessible. Retaining the first sign requires conditional independence or the stated substitute. |

There are 151 theorem declarations and 90 definitions, including supporting results. The files preserve the independently replayed sources. All depend on the pinned Lean distribution and its kernel. The reported axiom dependencies are subsets of `propext`, `Classical.choice` and `Quot.sound`.

## Standalone check

Use [Lean 4.33.0](../../../../lean-mathlib/lean-toolchain) with bundled Std. Put its bin directory first on PATH, copy the five files to a clean directory and run there.

```sh
set -eu
unset LEAN_PATH
for file in L36.lean L37.lean L38.lean L39.lean L40.lean
do
  lean -j1 "$file"
done
```

Check each exit status, diagnostics, types and printed axiom dependencies. The ordinary repository CI checks and standalone replay serve separate purposes. No custom project or private input is required.