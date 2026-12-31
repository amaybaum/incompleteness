# Preparation information and successive measurements

These five standalone Lean sources support the [owner decision on WP-2](https://github.com/amaybaum/incompleteness/issues/1973#issuecomment-7916167130) and the operational reconstruction target in #1973. Each file states the assumptions and proves implications. Counts include explicitly declared intermediate results.

| Source | Theorems | Definitions | What the proof requires and establishes |
|---|---:|---:|---|
| [L16](lean/L16.lean) | 45 | 16 | Finite scores, conditional excess, stopping recursion and numerical obstructions given the specified cover, observation and instrument premises. The directed bound uses a finite likelihood multiplier. The geometry, measure bounds and apparatus still require justification. |
| [L17](lean/L17.lean) | 22 | 9 | A uniform simulation radius limits the improvement obtained by adding preparation resources. The proofs include approximation, composition and a sharp binary example. The comparison requires a common admissible substitution and the indicated bounds on all relevant tests. |
| [L18](lean/L18.lean) | 21 | 12 | Weighted information bounds for a specified prior from count, score, support, accuracy and logarithm hypotheses. The density interpretation requires normalized laws and the stipulated integrability. The explicit bound with factor 99/199 is one conditional estimate. |
| [L19](lean/L19.lean) | 25 | 10 | Contact, overlap, contraction, leakage and replenishment estimates. Applying the survival bound needs sufficient state, control of incoming resources, a common comparison transition and the stated per-step bounds. |
| [L20](lean/L20.lean) | 24 | 21 | Hidden distinctions under two possible questions, bounds for an actual joint record, a finite symmetric frontier and mixture controls. Applying the joint inequalities needs the calibrated common service. A coupling in a probability model supplies no joint detector. |

The sources contain 137 theorem declarations and 68 definitions. The mathematical statements leave physical information delivery, measurement capabilities and a derivation of quantum dynamics open.

## Reproduction

Use the [pinned Lean 4.33.0 distribution](../../../../lean-mathlib/lean-toolchain) with its bundled Std. Put the distribution's binary directory first on PATH. From a clean directory containing just these five sources run

```sh
set -eu
unset LEAN_PATH
for file in L16.lean L17.lean L18.lean L19.lean L20.lean
do
  lean -j1 "$file"
done
```

Check each exit code, diagnostics, printed types and axiom reports. A separate non-author replay succeeded on these exact bytes. Dependencies of the inspected declarations are subsets of `propext`, `Quot.sound` and `Classical.choice`. This trusts the kernel and imported distribution. No private data, additional modules or build are required. Repository CI is a separate check.
