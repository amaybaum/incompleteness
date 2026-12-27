# Pinned Lean runner preflight

Runner preflight passed using an isolated scratch Lake project with the base `12100831c4bdeb795d814102b5955f9b63154ecb` configuration. The official Lean v4.33.0 x86-64 release matched SHA-256 `4b3fb03c29a1e0a253fb1d11f9bae3725f19a0dc6fc09b3ea16d2c9df3349e2c`. Lean reported commit `d8b18978322de05a8f3dba51ef03cf5461676c17`. Lake reported `5.0.0-src+d8b1897`. [Existing build recipe](https://github.com/amaybaum/incompleteness/blob/d5e767e3650f4093b9cd0363269b7d7e74ac1c4a/verification/programmes/oi-qm/reconstruction/comp1-lean-bridge-868-20261209/BUILD.md#L1-L68)

Mathlib checked out at `db584cd6d46c92f209a44c0f1c829460d327499d`. The resolved manifest matched the archived bytes, SHA-256 `acec4a1429929bed7c968ff5bd83ebfbe7bcc65d4d155bc84c56f923d3e1bd53`. The official mirror `https://cache.mathlib.org/mathlib4` supplied and decompressed 1394 cache entries for the selected import roots and their dependencies. The scratch filesystem reported 3.8 GiB available after setup.

```text
Mathlib.LinearAlgebra.Isomorphisms
Mathlib.LinearAlgebra.Matrix.ToLin
Mathlib.Logic.Function.Iterate
Mathlib.Tactic.FinCases
Mathlib.Tactic.NormNum
Mathlib.Data.Fin.VecNotation
```

A focused `lake env lean -DwarningAsError=true` import and declaration probe passed. It checked the quotient lift, range restriction, matrix linear-map interpretation, matrix-vector composition, iterate addition and multiplication, and finite sum lemmas. The substantive theorem and archive certificate are reserved for the activated research run. Physical measurement sourcing remains **NOT PASSED**.
