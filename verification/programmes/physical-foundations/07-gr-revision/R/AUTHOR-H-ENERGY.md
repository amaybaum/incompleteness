# The author's own assessment, written before reading either reader

## 1. What follows about energies, frequencies and generators

| Level | Strongest supported statement | Used | Reason |
|---|---|---|---|
| Slopes | dE/dω = τ_K/β_E = ħ at zero frequency | H-slope on identified transitions, H-count, symmetric rate ratio, shell weights to first order; a family of transitions that reaches ω → 0 with E(ω) differentiable there | Equate the two expansions at first order |
| Differences | s_H(E − e_i) − s_H(E − e_j) = τ_K(ω_j − ω_i) for every identified transition at which H-balance holds, and by addition along paths for any two levels of a connected set. Hence energy and frequency differences are proportional to first order in the exchanged energies | H-balance at those frequencies. H-slope alone gives nothing at a fixed nonzero frequency | E(ω) = aω + dω² has the right slope for every d |
| Operators | None from rate ratios alone, neither from H-slope nor from H-balance on identified transitions | A common eigenbasis with corresponding levels; identified transitions that reach and connect all levels; scalar action on degenerate levels | Counterexamples below |

**Counterexample 1 (eigenvectors).** K = ½e σ_x and Ω = ½ω σ_z with e = ħω. One identified transition, both ratios are e^{−β_E e} = e^{−τ_K ω}, for every ω. K = aΩ + c has no solution, because σ_x is no combination of σ_z and 1. This is the paper's own situation in the no-go of line 100: the shell state is diagonal in the configurations, the generator isn't.

**Counterexample 2 (completeness).** Ω = diag(0, ω, 3ω), K = ħ diag(0, ω, 7ω), only the transition 0–1 identified. Common eigenbasis, right ratio, K ≠ aΩ + c.

**Counterexample 3 (connectedness).** Two sectors with K = ħΩ + c_1P_1 + c_2P_2, c_1 ≠ c_2, and no identified transition between them.

**Positive statement.** Let the static state exp(−β_E K)/Z be stationary under Ω, let Ω be nondegenerate, and let the identified transitions connect all levels with K-differences equal to ħ times Ω-differences. Then K commutes with Ω, is diagonal in its eigenbasis, and K = ħΩ + c. With the entropy curvature this holds to first order only.

**H-spectrum.** If the emergent state is KMS for the whole matrix algebra of a finite sector, its density matrix is exp(−τ_KΩ)/Z, so its *own* modular generator is τ_KΩ up to a constant. That this state is the static thermodynamic state at β_E is a further identification. The KMS form of the gap equation (line 94) assumes it by writing H_phys = a_*Ω.

**Verdict.** The concern is right. "For the identified transitions, H-slope with β_E already gives this relation in the infrared" is too strong, because "this relation" is agreement of generators. "H-energy needs no separate condition" is right only for the calibration. The calibration isn't affected: it uses the slope.

## 2. The six passages
- **50:** A = 4π(c/H)² ≈ 2.0 to 2.4 × 10⁵³ m² for H from 73 to 67 km/s/Mpc; A/(4 l_p²) ≈ 2 × 10¹²². The mode number is right, the area is wrong.
- **160:** the limits concern the KMS support and the reading of T_Q as a temperature, not the calibration.
- **326:** two undetermined quantities, one relation. Measured ħ fixes ε/√σ only. The relation is used up by the calibration and isn't itself a prediction.
- **488:** T_dS needs the state and horizon conditions. H-count, shell weights and the symmetric ratio are needed to identify it with the temperature of the boundary count and to read the displaced entropy as boundary-count entropy.
- **638, 694:** line 638 limits the class to finite deterministic substrata, the theorem (698) doesn't. Finiteness enters (b) through H-count. Determinism with reversibility is one way to the symmetric ratio. Nonlinearity isn't stochasticity: "nonlinear evolution (e.g. stochastic dynamics)" confuses them.
- **704:** the area theorem assumes the null energy condition. Hawking emission violates it. A decrease counts against the classical dynamics only where these hypotheses hold and evaporation is negligible.
