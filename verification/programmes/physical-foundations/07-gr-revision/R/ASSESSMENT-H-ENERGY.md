# RETURN

Notation: K = static thermodynamic generator, K = −β_E⁻¹ ln ρ_th + const. Ω = generator of the observer's evolution. a = τ_K/β_E. s = s_H.

**Result.** The conditions fix a scalar ratio on identified transitions. They do not make K and Ω agree as operators. The calibration needs only the scalar.

## Table

| Level | Strongest supported statement | Condition used | Proof or counterexample |
|---|---|---|---|
| 1. Slopes | E'(0)=a | H-slope, same transition, E→0 as ω→0, shell slope β_E≠0 | ln R_E=ln R_ω gives −β_E E(1+o(1))=−τ_K ω(1+o(1)), so E/ω→a. A finite spectrum has a smallest gap, so ω→0 needs a family of transitions. |
| 1a. Base level | From a fixed level e_i the slope is τ_K/s'(E−e_i), equal to a only as e_i→0 | Shell weights beyond first order | With the second-order clause it is a/(1+2e_i/E_dS). Checked numerically. |
| 2a. Near ω=0 | ΔE=aΔω+o(Δω), base level near 0 | H-slope | Level 1 |
| 2b. Finite ω, one transition | H-slope fixes nothing beyond first order. H-balance gives s(E−e_i)−s(E−e_j)=τ_KΔω | H-balance and exact shell weights | ln R_ω=−τ_Kω+Cω² with linear s gives E=aω−(C/β_E)ω², C free. |
| 2c. Level set | s(E)−s(E−e_n)=τ_Kω_n, hence E_n=aω_n+E_0 to first order in energies | Also connectedness by identified transitions, which H-balance does not supply | Sum along a path. Each component keeps its own constant. |
| 2d. Degeneracy | Within a connected component, equal ω means equal e, and conversely | 2c and s strictly monotone | Silent on unreached levels and coherences. |
| 3a. K and Ω, from H-slope or H-balance | No operator relation | – | **A:** Ω=diag(0,δ), K=aδ(1−σ_x)/2. Same gap, so the ratio is e^{−β_E aδ}=e^{−τ_Kδ} for every δ, but [K,Ω]≠0. |
| 3b. Add stationarity, [ρ_th,Ω]=0 | Common eigenbasis only | Extra | **B:** Ω=δ·diag(0,1,3), K=aδ·diag(1,0,3). They commute and have equal spectra, but K≠aΩ+c. |
| 3c. Add matched eigenvectors | K=aΩ+c on the reached levels only | Extra | **C:** Ω=δ·diag(0,1,3), K=aδ·diag(0,1,7), third level unreached. |
| 3d. Full agreement to first order | K=aΩ+c, first order in energies | H-balance, plus shared eigenprojections with equal multiplicity, plus all levels reached and connected | Apply 2c to each projection. With H-slope only, this holds only in the infrared limit. |
| 3e. H-spectrum | If ρ_th is the observer's state, −ln ρ_obs=τ_KΩ+const exactly (finite system, full matrix algebra) | H-spectrum giving KMS for Ω | The logarithm is unique. That K carries the counted energies is still an assumption. |
| 3f. ρ_th = shell state | Operator agreement is excluded when configurations evolve | Line 100 | K would be diagonal in configurations, so Ω would be too. |

A–C pair levels by their gaps. If "identified" included shared eigenvectors, A and B would be excluded, C not. The text says only "same operational transition".

## Sentences that need a change

**102, "H-energy in its naive form — configuration energies as eigenvalues of Ĥ_eff — is false by the no-go above": too strong.** The no-go excludes configuration *states* as eigenstates, not equal eigenvalues. Counterexample: Ĥ=U diag(e)U† with U the 2×2 Hadamard matrix has the configuration energies as eigenvalues, and configurations evolve.
*Repair:* "configuration states as eigenstates of Ĥ_eff, with the configuration energies as eigenvalues — is excluded by the no-go above when configurations evolve".

**102, "its meaningful form is modular, that the static thermodynamic generator … agrees …": ambiguous.** It does not name the state. With the shell state it contradicts line 100.
*Repair:* after "generator" add "of the observer's state, not of the configuration-diagonal shell state".

**102, "For the identified transitions, H-slope with β_E already gives this relation in the infrared, so H-energy needs no separate condition": too strong.** "This relation" is between generators; H-slope gives only the ratio of differences (A, B, C).
*Repair:* "For the identified transitions, H-slope with β_E gives the corresponding relation between energy and frequency differences in the infrared, and the calibration needs no more. Agreement as operators needs in addition common eigenspaces with equal multiplicities and identified transitions that connect all levels." In the next sentence, replace "Its content" by "The content of the relation between differences".

**94, "For a finite system a KMS state … so e^{−τ_KΩ}=e^{−β_E a_*Ω}": one premise is unstated.** KMS gives the left side. The right side assumes that the same state is Gibbs for H_phys at the counted β_E.
*Repair:* insert "If the same state is Gibbs for H_phys at the counted β_E,". The value a_* also follows from H-slope alone (line 90).

**86, "two corrections, of second or higher order in the energies e_i,e_j and in Δω, hence dE/dω=τ_K/β_E in the infrared": right, but easily misread.** The term e_j²−e_i²=ΔE(e_i+e_j) is linear in ΔE at fixed e_i.
*Repair:* "in the infrared, with e_i and e_j both tending to zero". In line 90, after "E(0)=0", add "from the reference level e_i=0".

**86, "the relation naive H-energy tried to assume emerges": slightly too strong.** Only its energy–frequency part emerges.
*Repair:* "the energy–frequency part of the relation …, not the identification of eigenstates, emerges".

## Checked and right

- **76:** H-energy is an operator statement, but listed as a condition.
- **82:** Connectedness gives Gibbs populations (checked on a 3-level chain). Coherences need a separate condition; stationarity does not remove them under degeneracy.
- **86:** The ratio formula, and E_n=ħω_n+E_0 to first order; "connected" is stated.
- **88:** The α-vacuum slope.
- **90:** The first-order result, the correction ħω_n/E_dS, and the need for H-balance at finite frequency.
- **92, 98:** The two-gap example; the scalar conversion.
- **100:** The no-go and the non-unique logarithm.
- **102:** The scalar β_E, the first-order use of H-shell, the uniform-prior ratio 1, and the final implication chain with its window clause.
- **104:** It speaks only of transitions and assumes universal a_*.
- **152, 160, 636–662, 698–700:** They use slopes and transitions, not operator equality. Line 152 supports level 3.

I found no sentence that is too weak.

## Undecided

- Whether "identified" is meant to include eigenvectors.
- Whether H-spectrum, defined as horizon regularity, gives KMS on the whole observer algebra. I took it as line 94 uses it.

## Exposure

Before opening any file I knew the repository name and, from the account email, the likely author. From training I had a vague, unverified association of that name with preprints on embedded observers and quantum foundations. I knew no specific claim and no assessment.
