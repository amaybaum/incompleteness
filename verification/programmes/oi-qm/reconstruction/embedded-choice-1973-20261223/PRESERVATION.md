# Which distinctions survive a measurement?

These eight standalone files preserve the results accepted under [#1973 M1–M4](https://github.com/amaybaum/incompleteness/issues/1973#issuecomment-7980594698). They describe what can be learned from the same record and when a new interaction is necessary to answer a different question.

| File | Theorems | Definitions | Scope |
|---|---:|---:|---|
| [L78](lean/L78.lean) | 9 | 8 | Finite weighted information circle, deficit and attaining four-cell laws. |
| [L79](lean/L79.lean) | 15 | 8 | Positive affine events, a sharp sign and transfer on occupied branches. |
| [L80](lean/L80.lean) | 12 | 6 | Branch bounds with the two denominators and allowance for event errors. |
| [L81](lean/L81.lean) | 13 | 14 | Four diagonal inputs, capacity contraction and asymmetric feasibility. |
| [L82](lean/L82.lean) | 11 | 9 | Two-pole variation bounds, finite feasibility and strict examples. |
| [L83](lean/L83.lean) | 11 | 13 | Tilted comparisons, anchor error and a finite support inequality. |
| [L84](lean/L84.lean) | 10 | 9 | Translation of histories, functions on fibers and a lossy observation. |
| [L85](lean/L85.lean) | 17 | 10 | Split records, existence of a randomized simulator and grouped outputs. |

The sources specify which data are admissible. A zero mass cannot support conditioning. L84 concerns sets and functions. Its probabilistic reading requires measurable recoding and a common trial law. In L85 the existence of a decoder permits other decoders to fail. The measure representation, continuum optimizations, minimal number of recipe tests, actual field evolution and physical origin of the information restriction require separate arguments.

## Reproduction

The 98 theorem declarations and 77 definitions use Std. The axiom reports use only subsets of `propext`, `Classical.choice` and `Quot.sound`. Use [Lean 4.33.0](../../../../lean-mathlib/lean-toolchain) with its bin directory first on PATH. Copy the eight sources from lean/ into an otherwise empty directory. Run

```sh
set -eu
unset LEAN_PATH
for file in L78.lean L79.lean L80.lean L81.lean L82.lean L83.lean L84.lean L85.lean
do
  lean -j1 "$file"
done
```

Check each exit, diagnostic, printed signature and axiom report. The approved independent source replay and ordinary repository checks address separate questions.
