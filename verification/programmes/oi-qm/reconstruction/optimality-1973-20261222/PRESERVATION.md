# When do two directional optima certify a sharp return?

These proofs support [#1973 M1–M4](https://github.com/amaybaum/incompleteness/issues/1973#issuecomment-7959387661). They concern probabilities calibrated on a given disk, compatible records and specified finite input sets. Their hypotheses distinguish the input set, the set of scored preparations and the information allowed to condition a subsequent response.

| Source | Theorems | Definitions | Mathematical scope |
|---|---:|---:|---|
| [L61](lean/L61.lean) | 20 | 10 | Angular optimum, support and equality under the common conditional rate assumptions. |
| [L62](lean/L62.lean) | 20 | 14 | Two directional optima on a common return, fresh repetition, transitions and counterexamples. |
| [L63](lean/L63.lean) | 24 | 15 | Conditional rate bounds, stability of two probes and forward control of errors. |
| [L64](lean/L64.lean) | 27 | 25 | Lower bounds and attaining tables with the added A, X and joint comparisons. |
| [L65](lean/L65.lean) | 28 | 13 | Balanced and weighted transfer of compatible records, occupied branches and sharp bounds. |

In the calibrated sharp qubit case compare Heinosaari and Wolf, [Non-disturbing quantum measurements](https://arxiv.org/abs/1005.5659), Section 5.1, Example 1. The directional formula has a quantum antecedent. The two directional optima concern separate minima for one apparatus fixed before the later choice. A single maximum over directions is a different optimization. The proofs do not supply an independent physical reason for attaining either minimum, a source for the calibration or a rule for which histories remain accessible.

## Reproduction

These standalone files preserve the independently replayed text with 119 theorem declarations and 77 definitions. They import Std. The reported theorem dependencies use only subsets of `propext`, `Classical.choice` and `Quot.sound`. Use [Lean 4.33.0](../../../../lean-mathlib/lean-toolchain) with its bin directory first on PATH. Copy the files from lean/ into an otherwise empty directory. Run there.

```sh
set -eu
unset LEAN_PATH
for file in L61.lean L62.lean L63.lean L64.lean L65.lean
do
  lean -j1 "$file"
done
```

Check the exit status, diagnostics, printed declarations and axiom reports. The repository checks and the individual proof replays have separate scopes.
