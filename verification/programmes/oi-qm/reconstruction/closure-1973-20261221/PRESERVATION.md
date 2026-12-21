# Quadratic response, two-mode geometry and disturbance

Five standalone results support [#1973 M2–M4](https://github.com/amaybaum/incompleteness/issues/1973#issuecomment-7923818955). The proof statements make the mathematical inputs explicit. Physical supply of the comparisons and accessibility of every subsequent record remain open.

| Proof | Theorems | Definitions | Scope |
|---|---:|---:|---|
| [L31](lean/L31.lean) | 31 | 11 | A balanced response sum, common phase symmetry and a global lower bound characterize the positive Hermitian form with offset in the specified algebraic setting. An unbounded input domain matters. Wave power alone supplies no count law. |
| [L32](lean/L32.lean) | 23 | 18 | The unit sphere, common phase, finite mixtures, moment coordinates and affine effects. Existence of the mixture does not ensure access to every control. |
| [L33](lean/L33.lean) | 27 | 18 | Repeated sign probabilities, equal mean comparisons and the sharp cost of changing a joint law under the stated tolerances. |
| [L34](lean/L34.lean) | 27 | 13 | Trine and pole scores, positive affine branch bounds, equality and a coefficient estimate. The averaging functional has specified moments. No uniqueness of the internal apparatus follows. |
| [L35](lean/L35.lean) | 33 | 13 | Matched lotteries, general residual and an exact finite total variation threshold. At path success at least 4/5 and balanced return at least 9/10 + γ, for 0 ≤ γ ≤ 1/10 the optimum is γ/3 on the four comparisons. This gives no guarantee on other mixtures. |

There are 141 theorem declarations and 73 definitions, including supporting results. The files preserve the independently replayed sources. All depend on the pinned Lean distribution and its kernel. The reported axiom dependencies are subsets of `propext`, `Classical.choice` and `Quot.sound`.

## Standalone check

Use [Lean 4.33.0](../../../../lean-mathlib/lean-toolchain) with bundled Std. Put its bin directory first on PATH, copy the five files to a clean directory and run there.

```sh
set -eu
unset LEAN_PATH
for file in L31.lean L32.lean L33.lean L34.lean L35.lean
do
  lean -j1 "$file"
done
```

Check each exit status, diagnostics, types and printed axiom dependencies. The ordinary repository CI checks and standalone replay serve separate purposes. No custom project or private input is required.