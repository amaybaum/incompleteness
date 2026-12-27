# How much can an observer learn from one delivery?

These proofs support [#1973 M1–M4](https://github.com/amaybaum/incompleteness/issues/1973#issuecomment-7963545492). Each file states its own mathematical assumptions.

| Source | Theorems | Definitions | Mathematical scope |
|---|---:|---:|---|
| [L66](lean/L66.lean) | 12 | 9 | Optimal finite guessing and contraction under processing. |
| [L67](lean/L67.lean) | 10 | 12 | Weighted decisions, flag probabilities and transfer of pole errors. |
| [L68](lean/L68.lean) | 13 | 9 | Conditional alignment, trial work and discrimination margins. |
| [L69](lean/L69.lean) | 12 | 13 | Undominated returns under separate directional scores and supplied alternatives. |
| [L70](lean/L70.lean) | 19 | 19 | Compatible signs and flags, transfer, and counterexamples for a fixed record. |

For uniform inputs, divide sums of correct conditional masses by the number of inputs. L67 already normalizes the three-way win rate. An estimate for one decoder need not control the best use of all the information. A repeated answer can come from a stored record. These results leave physical delivery, fresh readout, record access, the work law and the physical origin of a guessing limit open.

## Reproduction

These standalone files preserve the independently replayed text with 66 theorem declarations and 62 definitions. They import Std. The reported theorem dependencies use only subsets of `propext`, `Classical.choice` and `Quot.sound`. Use [Lean 4.33.0](../../../../lean-mathlib/lean-toolchain) with its bin directory first on PATH. Copy the files from lean/ into an otherwise empty directory. Run there.

```sh
set -eu
unset LEAN_PATH
for file in L66.lean L67.lean L68.lean L69.lean L70.lean
do
  lean -j1 "$file"
done
```

Check the exit status, diagnostics, printed declarations and axiom reports. The repository checks and the individual proof replays have separate scopes.
