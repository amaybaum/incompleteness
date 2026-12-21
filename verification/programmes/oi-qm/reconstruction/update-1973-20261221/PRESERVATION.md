# Detector response, exclusive events and measurement updates

Five standalone files preserve mathematical results for [#1973 M2–M4](https://github.com/amaybaum/incompleteness/issues/1973#issuecomment-7922619154). The owner accepted their verified scopes, including the stated conditions. Each result below uses its own explicit hypotheses.

| Source | Theorems | Definitions | What the file proves |
|---|---:|---:|---|
| [L26](lean/L26.lean) | 20 | 13 | Calibrate four tetrahedral rays and vacuum. Under the specified matched-mixture tests the resulting quadratic interpolant has error at most 3ε/2, sharp for that interpolant. The tests are additional assumptions. |
| [L27](lean/L27.lean) | 20 | 15 | The isolated attenuator gives a 12/125 gap and a 6/125 minimum worst discrepancy on the two ideal attempted rates. Both signs across the specified family identify the survival rule. Matching the positive answer alone can miss a defect. |
| [L28](lean/L28.lean) | 19 | 9 | Four input probes identify a first effect in the stated complex linear model. Later joint answers can range from zero to the full first-event probability if replacement is allowed. |
| [L29](lean/L29.lean) | 32 | 18 | Partial path contrast, different later readings, a three-phase average and equality conditions for the returned branches with complete finite Kraus rows. Sum the two unconditional sign masses before averaging over phases. No uniqueness of the internal apparatus follows. |
| [L30](lean/L30.lean) | 33 | 10 | Counts and sharp subset optima for one common law of potential lit responses. Deletion, robust averaging and the failure floor require the stated common assignment. Calibrating every marginal may impose further constraints. |

The inventory has 124 explicit theorem declarations and 65 definitions, including supporting results. Detector sourcing, physical availability of the stipulated comparisons and any derivation of the set of allowed operations remain open.

## Reproduction

Use [Lean 4.33.0](../../../../lean-mathlib/lean-toolchain) with bundled Std. With its bin directory first on PATH, run the following in a clean directory containing the five sources.

```sh
set -eu
unset LEAN_PATH
for file in L26.lean L27.lean L28.lean L29.lean L30.lean
do
  lean -j1 "$file"
done
```

Check exit status, diagnostics and printed types and axiom reports. These exact source bytes passed independent replay. Reported axiom dependencies are subsets of `propext`, `Quot.sound` and `Classical.choice`. This relies on the Lean kernel and the pinned distribution. The sources have no dependency on private evidence or a custom build. Ordinary repository CI and the standalone checks cover separate obligations.
