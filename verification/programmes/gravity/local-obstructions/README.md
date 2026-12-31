# Two obstruction results for the selected and the rounded rule

Proof files for two theorems of `papers/SM.md`. Accountable Issue: #1068.

| Theorem | Place in the papers | Lean, in `verification/lean-mathlib/OIBridge/` |
|---|---|---|
| Independence of two regions at two moments: selected rule on $\mathbb Z^d$, $d\ge2$, independent uniform initial values | SM §4.1.2 | `BasicRuleFronts.lean`, `LocalIndependence.lean` |
| No local energy with real values: selected rule for $d\ge2$, rounded rule for $d\ge2$ and $q\ge5$ | SM §4.2, cited in Substratum §6.2 | `EnergyCore.lean`, `EnergyLattice.lean`, `LocalEnergy.lean` |

- `PROOFS.md`: complete paper proofs, and a table of what Lean checks and what rests on paper alone.
- `bound.py`: exact small cases for the time bound of the first theorem. Expected last line: `all as expected`.

**To check the Lean part,** run `lake build OIBridge.LocalIndependence OIBridge.LocalEnergy` in `verification/lean-mathlib` (Lean 4.33.0, Mathlib v4.33.0). The modules contain 15 `#print axioms` lines. Each must list only `propext`, `Classical.choice` and `Quot.sound`. Continuous integration builds the modules with the bridge library.

AI agents wrote and checked the proofs. No human specialist has reviewed them.
