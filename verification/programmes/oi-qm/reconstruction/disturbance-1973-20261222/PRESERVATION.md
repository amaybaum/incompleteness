# Measurement disturbance, records and return

These mathematical results support [#1973 M1–M4](https://github.com/amaybaum/incompleteness/issues/1973#issuecomment-7952848830). Each proof states its assumptions. The results leave the physical availability of a calibrated source, a returned carrier, the permitted joint records and the probability rule open.

| Proof | Theorems | Definitions | Scope |
|---|---:|---:|---|
| [L56](lean/L56.lean) | 30 | 23 | Sharp separation for ordered binary tables with two error allowances. In the specified four-input test, exact calibration forces distance at least 0.376. Equal mixed laws require combined allowance at least 47/215. |
| [L57](lean/L57.lean) | 24 | 17 | Minimum change when the later response has bounded conditional variation. Full-disk affine subevents, sign dependence, and a genuine pole return impose distinct conditions. The cost at half range is 427/1576. |
| [L58](lean/L58.lean) | 25 | 24 | Score inclusion suffices for the monotonicity comparison. An overlap bound concerns compatible records in one procedure. |
| [L59](lean/L59.lean) | 30 | 30 | Finite common responses, pooled and per-pair disclosure constraints, product overlap and an early-record bound under stated calibrations. |
| [L60](lean/L60.lean) | 38 | 27 | A fixed marking permutation, coherent return and complementary signs. The calculation uses supplied amplitude and squared-weight rules. |

The 147 theorem declarations and 121 definitions retain the independently replayed source text. Each file imports bundled Std. Reported axiom dependencies are subsets of `propext`, `Classical.choice` and `Quot.sound`.

## Reading the marker comparison

The two contacts concern the same path and marker. The cut regroups four amplitude slots. The recording rule sums separate squared weights. A surviving copy can change the later complementary sign table. With marker parameter c = 2ab and real part x of the relative phase, the uncopied product has entries (1 + sx)(1 + tc)/4 for signs s and t. The specified copy gives (1 + stcx)/4. Both tables agree when x = c = 0, and their marginals show this is the only common case. The comparison of the tables is an interpretation of the stated conditional results.

## Reproduce the checks

Use [Lean 4.33.0](../../../../lean-mathlib/lean-toolchain). Put its bin directory first on PATH. Copy the five files from lean/ into an otherwise empty directory. Run the following commands in that directory.

```sh
set -eu
unset LEAN_PATH
for file in L56.lean L57.lean L58.lean L59.lean L60.lean
do
  lean -j1 "$file"
done
```

Check every exit, diagnostic, theorem type and printed axiom dependency. The standalone checks and the repository workflow serve separate purposes. No private data or new project dependency is required.
