# What can a later record reveal?

These seven standalone Lean sources preserve the mathematics accepted under [#1973 M1–M4](https://github.com/amaybaum/incompleteness/issues/1973#issuecomment-7987543993). They separate record refinement from physical access, and algebraic controls from the assumptions that make an experiment realizable.

| File | Theorems | Definitions | Checked scope and limits |
|---|---:|---:|---|
| [L86](lean/L86.lean) | 14 | 5 | An invertible dual reversal, scalar probability character and separation by continuations. The pair postulate and the full history calculus remain separate. |
| [L87](lean/L87.lean) | 10 | 14 | Exact minimax bound and attaining symmetric table for the 24/25 and 7/25 tilt. Budgets and all table and transfer variables are rational. The reduction to these variables and the extension to real data require separate proofs. |
| [L88](lean/L88.lean) | 12 | 10 | Finite refinement identity and equality conditions under the stated center moment assumptions. |
| [L89](lean/L89.lean) | 13 | 7 | One-edge propagation bounds, a fixed-site intersection and finite record controls. The tick-five bound uses completed latches at distance six. |
| [L90](lean/L90.lean) | 12 | 7 | Surviving copy, half contrast and a threshold under a calibrated residual bound. This assumes the clock law. |
| [L91](lean/L91.lean) | 9 | 10 | Two-column rank test and a reference contrast test. The generic port normalization requires two to be nonzero. The numerical anchor and rival comparison use rational data. |
| [L92](lean/L92.lean) | 9 | 7 | Common phase on a fixed background and linear offsets for supplied volumes. These give no physical source law. |

L88 covers the stated finite cells. It does not construct the available physical refinements. In L89 a decoder with both bits as inputs presupposes their availability together. No claim of a working controller follows. L91 uses the reference table with signed minor −1/4. Different probe schedules require their own calibration. L92 leaves the relative phase of clocks on paths of different duration to a specified physical comparison.

## Reproduction

The 79 theorem declarations and 60 definitions use Std. The axiom reports use only subsets of `propext`, `Classical.choice` and `Quot.sound`. Use [Lean 4.33.0](../../../../lean-mathlib/lean-toolchain) with its bin directory first on PATH. Copy the seven files from lean/ into an otherwise empty directory. Run

```sh
set -eu
unset LEAN_PATH
for file in L86.lean L87.lean L88.lean L89.lean L90.lean L91.lean L92.lean
do
  lean -j1 "$file"
done
```

Check each exit, diagnostic, printed signature and axiom report. The approved independent source replay and ordinary repository checks address separate questions.
