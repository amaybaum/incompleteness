# Two readings on one returned system

These conditional results support [#1973 M1–M4](https://github.com/amaybaum/incompleteness/issues/1973#issuecomment-7949402162). They concern a specified reader, planar transformations, and what two sign records can establish. The construction of a physical source, the ability to return the same signal, and the availability of the controls remain separate questions.

| Proof | Theorems | Definitions | Scope |
|---|---:|---:|---|
| [L51](lean/L51.lean) | 33 | 20 | Repeated-axis tables, fresh and shared decisions, total variation, decision scores and approximation errors. |
| [L52](lean/L52.lean) | 29 | 18 | A reusable turn, the first five contrasts, weighted transfers and bounds on scalar center errors under the stated transfer conditions. |
| [L53](lean/L53.lean) | 49 | 26 | Conditional planar recognition with an explicit transverse witness or graph and a separate coverage condition. |
| [L54](lean/L54.lean) | 43 | 24 | Product calibration, error, agreement and covariance bounds. Action scores depend on the stated routing rules. |
| [L55](lean/L55.lean) | 29 | 20 | Two rotated readers under per-input calibration with arbitrary correlation. Bounds and extremizing tables concern the specified inputs. |

These are the five independently replayed sources with 183 theorem declarations and 108 definitions. They import bundled Std. Reported axiom dependencies are subsets of `propext`, `Classical.choice` and `Quot.sound`.

## Reproduce the checks

Use [Lean 4.33.0](../../../../lean-mathlib/lean-toolchain). Put its bin directory first on PATH. Copy the five source files into an otherwise empty directory and run there.

```sh
set -eu
unset LEAN_PATH
for file in L51.lean L52.lean L53.lean L54.lean L55.lean
do
  lean -j1 "$file"
done
```

Check each exit status, diagnostics, types and printed axiom dependencies. Ordinary repository CI and the standalone checks cover different obligations. No private data or additional project dependencies are needed.
