# Which answers can a single record support?

These seven files preserve the accepted results for [#1973 M1–M4](https://github.com/amaybaum/incompleteness/issues/1973#issuecomment-7967649984). They examine preparation equivalence, identification and the cost of answering a question from a record fixed before the choice.

| Source | Theorems | Definitions | Scope |
|---|---:|---:|---|
| [L71](lean/L71.lean) | 10 | 10 | Balance, finite identification and switch tests with a separated pair. |
| [L72](lean/L72.lean) | 10 | 12 | Robust record comparisons using complementary tests and their products. |
| [L73](lean/L73.lean) | 13 | 11 | Two requested signs, attaining finite tables and a five-link obstruction. |
| [L74](lean/L74.lean) | 14 | 17 | Five comparisons, calibration bounds and a witness for symmetric allowances. |
| [L75](lean/L75.lean) | 15 | 12 | Finite affine projections, stability and the four-sign witness. |
| [L76](lean/L76.lean) | 11 | 7 | Reduction for all angles given the requisite projection moments. |
| [L77](lean/L77.lean) | 14 | 11 | Separate and joint records, setting choice and finite counterexamples. |

The results use the experiments, menus and tests stated in the files. Uniform guessing divides total correct conditional mass by the number of inputs. Supremum statements about total variation require an adequate event class. A live interaction after selection changes the comparison. The continuous harmonic constructions, general measure representation, arbitrary finite menu minimality and physical origin of the restrictions require separate arguments. In particular L76 supplies a finite interchange result and leaves the analytical angular identities and any general interchange as inputs.

## Reproduction

The 87 theorem declarations and 80 definitions import Std. Their reported axiom dependencies use only subsets of `propext`, `Classical.choice` and `Quot.sound`. Use [Lean 4.33.0](../../../../lean-mathlib/lean-toolchain) with its bin directory first on PATH. Copy the seven files from lean/ into an otherwise empty directory, then run

```sh
set -eu
unset LEAN_PATH
for file in L71.lean L72.lean L73.lean L74.lean L75.lean L76.lean L77.lean
do
  lean -j1 "$file"
done
```

Check exit status, diagnostics, printed signatures and axiom reports for each run. Individual proof replay and repository CI cover different questions.
