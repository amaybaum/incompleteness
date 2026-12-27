# Operational access, interference and measurement records

These five standalone proofs support WP-2 [M2–M4](https://github.com/amaybaum/incompleteness/issues/1973#issuecomment-7919968968). The owner accepted their conditional mathematical scope. Each file states its own hypotheses. Counts include explicitly declared intermediate results.

| Source | Theorems | Definitions | Scope |
|---|---:|---:|---|
| [L21](lean/L21.lean) | 19 | 8 | Event and row bounds for joint readers, a sharp common-input comparison and a supplementary tag after a locked prefix. It does not prove the stronger general transport statement before filtering. |
| [L22](lean/L22.lean) | 22 | 21 | Conditional information and access inequalities, finite branch constraints and adaptive tests. A stored-pair example uses its specified response law. Reset for one question does not guarantee agreement for later repeats. |
| [L23](lean/L23.lean) | 23 | 7 | Discrimination and visibility bounds with explicit common calibration. The sharp twice-error estimate requires normalized balanced ideal extrema, nonnegative reports and positive reported sum. |
| [L24](lean/L24.lean) | 29 | 13 | Eraser tables, marginal invariance, surviving records, coherent inversion and two-use arithmetic. A joint cell contrast becomes a conditional contrast only with the stated normalization. |
| [L25](lean/L25.lean) | 28 | 15 | Exclusive outcomes on triangles and odd walks under common potential responses. The sharp coefficient six concerns a bounded scalar response under the restricted midpoint tests. The physical availability of those tests and the extension to all routing matrices are separate questions. |

There are 121 theorem declarations and 64 definitions. These files neither supply the apparatus nor imply that the specified measurements are the only ones available under OI.

## Reproduction

Use the [pinned Lean 4.33.0 distribution](../../../../lean-mathlib/lean-toolchain) with its bundled Std. Put its binary directory first on PATH. In a clean directory containing just these sources run

```sh
set -eu
unset LEAN_PATH
for file in L21.lean L22.lean L23.lean L24.lean L25.lean
do
  lean -j1 "$file"
done
```

Check the exit codes, diagnostics, types and axiom reports. Independent non-author replay succeeded on these exact bytes. Dependencies of the inspected declarations are subsets of `propext`, `Quot.sound` and `Classical.choice`. This trusts the Lean kernel, toolchain and imported distribution. The five files require no private data or extra modules. Ordinary repository CI checks other obligations.
