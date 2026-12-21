# Five conditional results on sequential measurements and physical composition

These standalone Lean proofs address [the WP-2 questions in #1973](https://github.com/amaybaum/incompleteness/issues/1973#issuecomment-7912440131). The linked source files state the hypotheses and contain the complete proofs. Counts include intermediate theorems and explicit definitions.

| Source | Theorems | Definitions | Mathematical scope |
|---|---:|---:|---|
| [L11](lean/L11.lean) | 16 | 7 | A lower bound on the first thermal increment and simultaneous one-sided losses on the links of a finite sequence bound the sum from below. The coefficient on loss j is N−1−j. The file also handles nonnegative increments, unequal weights and allowances for omitted terms. The modes and the energy budget must be supplied. |
| [L12](lean/L12.lean) | 29 | 6 | For positive widths, equality of adjacent fitted coefficients is equivalent to the doubling map on Q = 2y/x − 1. The file treats calibration, fixed points and growth on the specified domains. The sign of the coefficient is a separate condition. The index is frequency, with no evolution in time assumed. |
| [L13](lean/L13.lean) | 19 | 8 | At unit means and exact balance on the specified repeated and distinct weak contacts of a common stock, the maximum raw second moment is at least 88/39. A strictly positive four-atom example attains the bound. The inequalities with errors are necessary conditions. The supplied moment equations carry the interaction assumptions. |
| [L14](lean/L14.lean) | 26 | 7 | In the specified two-frequency and three-frequency comparisons, the transfer, mean and dependence windows force minimum discrepancies. The file includes variance terms, controls on blank readings and a correlated example. The bounds depend on the delivery, calibration and error hypotheses. |
| [L15](lean/L15.lean) | 25 | 8 | Tests a record formed before a later choice. The file gives a weighted finite test and a conditional contradiction for the sixteen-use target at absolute error 1/(4 × 20¹⁶). A common causal law, observation densities, averaging properties, coverage and tail bounds, and target probabilities are inputs. The ordered-pair geometry, continuum interpretation and extraction of a concrete finite menu require separate arguments. |

The total is 115 theorem declarations and 36 definitions. The statements concern consequences of their premises. They do not establish physical implementation, an absolute action scale or a general impossibility of quantum reconstruction.

## Reproduction

Use the [pinned Lean 4.33.0 distribution](../../../../lean-mathlib/lean-toolchain) and bundled Std. Put the distribution’s binary directory first on PATH. From a clean directory containing only the five named sources, run

```sh
set -eu
unset LEAN_PATH
for file in L11.lean L12.lean L13.lean L14.lean L15.lean
do
  lean -j1 "$file"
done
```

Check each exit status, diagnostics, printed statements and axiom reports. A separate non-author replay succeeded on these exact sources. Logical dependencies reported for the named declarations are subsets of `propext`, `Classical.choice` and `Quot.sound`. The trusted base includes the kernel and imported distribution. No private data, project build or additional module is needed. The ordinary repository checks run separately.
