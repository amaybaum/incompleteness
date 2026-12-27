# Return

## 1. Units and symbols: formulas right, some names wrong

- κ is an acceleration (κ = cH). So τ_K = 2πc/κ is a **time**, that is, an inverse frequency.
- β_E = 8πGσ/(c²κε²) is an **inverse energy**.
- a_*, ħ, dE/dω and c³ε²/(Gσ) are **actions**.
- β_EΔE and τ_KΔω, σ and Appendix B's β (line 200) are pure numbers.
- k_BT_cl, ħκ/(2πc) and ħ/τ_K are energies.

So β_Eħ = τ_K is consistent everywhere, and the factor 1/(4σ) is correct.

**a. *GR* 94 (wrong).** It says the horizon state supplies "an inverse time, τ_K". τ_K is a time.
Repair: replace "supplies an inverse time, $\tau_K=2\pi c/\kappa$" with "supplies a time (an inverse frequency), $\tau_K=2\pi c/\kappa$".

**b. *GR* 98 (wrong).** Same error; also β_E is an inverse temperature, not a temperature.
Repair, first sentence: "The action scale is exactly the conversion between an inverse temperature in units of inverse energy, obtained classically under H-count, and a KMS period in units of time, obtained independently of it."

**c. Appendix C 232 (wrong symbol).** It writes "β_E = 2πc/κ". That is a time, but β_E is an inverse energy elsewhere.
Repair: replace "$\beta_E = 2\pi c / \kappa$" with "$\tau_K = 2\pi c / \kappa$".

**d. *GR* 160 and Appendix B 206 (symbol clash).** The period is called β. In Appendix B, β is already the dimensionless coefficient.
Repair: in both, replace "Euclidean period $\beta = 2\pi c/\kappa$" with "Euclidean period $\tau_K = 2\pi c/\kappa$".

**e. Appendix B 220 and C 234 (loose, optional).** They say a periodicity is matched to a temperature. The equations match two temperatures.
Repair: replace the sentence's start, up to "not between", with "The matching is between $T_{\rm cl}$ and $T_Q=\hbar/(k_B\tau_K)$, with $\tau_K$ geometric,".

Chapter 7 is right.

## 2. The step in *GR* 94: incomplete

**Claim.** Let Ω be self-adjoint on a finite-dimensional space, with τ_K, β_E, a_* real and β_E ≠ 0. Then the step follows exactly when Ω is not a multiple of the identity.

**Proof.** Suppose e^{-τ_KΩ} = C e^{-β_Ea_*Ω} with C > 0. Both sides are positive, so take logarithms: (τ_K − β_Ea_*)Ω = −(ln C)·1. If Ω has two distinct eigenvalues ω₁ ≠ ω₂, subtraction gives (τ_K − β_Ea_*)(ω₁ − ω₂) = 0. Hence τ_K = β_Ea_*, and C = 1.

**Counterexample otherwise.** Let Ω = λ·1. Both normalized states are 1/d for every a_*. So a_* is undetermined.

**Does the text supply the condition?** Not in line 94. "Finite system", the KMS condition and the Gibbs condition all allow Ω = λ·1. Transitions with nonzero Δω elsewhere in the section suggest a nontrivial spectrum, but line 94 does not invoke them. β_E ≠ 0 is supplied by its formula.

**Repair.** Replace "up to normalization, giving $\tau_K=\beta_Ea_*$ and" with "up to normalization. If $\Omega_{\rm eff}$ has at least two distinct eigenvalues, comparing their weights gives $\tau_K=\beta_Ea_*$ and".

## Exposure
Before opening TEXT.md I knew the repository name and owner's account name from the session context. I vaguely associated them with preprints deriving quantum mechanics and gravity from limits on observation. I knew of no assessment of it.
