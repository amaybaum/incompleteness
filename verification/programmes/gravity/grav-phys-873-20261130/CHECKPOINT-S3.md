# GRAV-PHYS (#873, #1245): stage S3 checkpoint (CK-D)

## Header

- **Frozen plan.** `7e581335b93eb2a964f0b96b523cfa94b9719e98`. The S2 checkpoint is at `d8a0e52ad413a647c1a5f0595a9cbf80db4a39b8` (CK-A, CK-B and CK-C met). D is `dac20314b45e5470e736f2ffa21fc9207cc31bb3`, and line numbers are at D.
- **Scope.** PLAN §4: every control and the D-IMP countercontrols, plus the re-verification of the §2.1 records that PLAN §2.1 assigns to S3.
- **Not in scope.** No hypothesis in §2.2–§2.6 is analysed or labelled here (S4), and no verdict is given (S5).
- **Method.** Hand algebra on the plan's stated objects, and reading at D. No computation.
- **Layers.**
  - [EA-here]: hand algebra written in this file and not yet independently checked.
  - [P-rec]: a research record on `main`.
  - [P-main]: a paper derivation in a manuscript.
  - [O]: external literature (CK-C levels).
- **Commit order (CK-D).** This file is committed after S2 and before any commit containing a hypothesis label.

## 1. Controls

| Control | Known answer | Check | Probes (must be flagged) and countercontrols (must not be) | Result |
|---|---|---|---|---|
| C-ZERO | E → μE + λN is additive and conserved for every μ ≠ 0 and λ. For the exact rule, E + Σ b_B Q_B + Σ c_C P_C likewise | **Both rules.** If E(φx) = E(x) and N is the fixed site count, then μE(φx) + λN = μE(x) + λN, and λN = Σ_i λ is a sum of local densities [EA-here]. **Exact rule.** E, Q_B and P_C are each conserved, and for local B and C they are sums of local densities (SM:296), so every ℤ/qℤ-linear combination of them with N is conserved and additive. N mod q is conserved because N is | **Probe Z1:** the reference is "the zero of E at the least-E state". The least-E state of μE + λN (μ > 0) is the same for every λ, because λN is constant, while its value shifts by λN. The rule selects a state, not λ: flagged. **Probe Z2:** "normalize E so that E(x_ref) = 0". This fixes λ = −μE(x_ref)/N only by choosing x_ref, an input that is neither conservation nor additivity: flagged as needing a stated principle. **Countercontrol:** a difference E(x) − E(y) between two states is independent of λ (μ fixed): not flagged | GREEN |
| C-NULL | g_μν k^μ k^ν = 0 for null k | (T + c g)_μν k^μ k^ν = T_μν k^μ k^ν + c·0 [EA-here] | **Probe:** a principle that acts only through δQ = ∫T_μν k^μ dΣ^ν on null generators (the J95 form, SM:160 input (iii)) leaves c undetermined, so it returns NO-SELECTION. **Countercontrol:** a timelike flux T_μν u^μ u^ν with u² = −1 changes by −c, so it is not blind to c | GREEN |
| C-EP | T = −ρg gives ρ + p = 0, and λg shifts preserve ρ + p | Signature (−+++), rest frame: T_00 = ρ and T_ii = −ρ g_ii = −ρ, so p = −ρ and ρ + p = 0. Under T → T + λg: ρ → ρ − λ and p → p + λ, so ρ + p is unchanged [EA-here]. The inertial mass density of a perfect fluid is (ρ + p)/c² | **Probe:** a reference fixed by requiring equal inertial and passive mass densities is invariant under the λg shift: NO-SELECTION. **Countercontrol:** dust T = ρ u u has ρ + p = ρ ≠ 0, which is unchanged by the shift but nonzero, so the equivalence principle has content there and none on λ | GREEN |
| C-REL (passive) | F07, full text (CK-C): passive mass E_c/c² in an external weak field, to first order | The a-dependent Casimir energy carries passive mass E_c/c². Active mass is not addressed by F07. BvB86 gives only composition-level active/passive equality for Fe and Al (CK-C) | **Probe R1:** a source that subtracts every zero-point contribution, E_c included: flagged. **Probe R2:** a source with a uniform term only: flagged. **Countercontrol R3:** subtract only the common constant term F07 omits, and keep E_c: not flagged | GREEN |
| C-UNIV | Representability is universal (Main:16–:18, :562–:566) | Every finite law has the S ⇔ D ⇔ Q_fb representation | **Probe:** a principle whose only ingredient is Q_fb representability: Rf5 fires. **Countercontrol:** thermality (H-balance) is not universal. GR:76's two-gap family with ω₂ = 2ω₁ and R(ω₁) = R(ω₂) = ½ is OI-realizable and nonthermal for every inverse temperature, so a principle that uses thermality does not trigger Rf5 on that ingredient | GREEN |
| K1 | φ_0 gives fraction ½, the deep sector never changes, T(2Δt) = ½J, and the clamps give I and X | φ_0(v, b, d) = (v⊕b, b⊕d, d). At fixed (v, b), the two values of d give V×B outputs (v⊕b, b) and (v⊕b, b⊕1), which differ, so any φ^VB agrees on at most one: fraction ½. φ_0² = (v⊕d, b, d), so under uniform d the visible law at 2Δt is ½J. Clamps: ψ_0 = (v⊕b, b) gives ψ_0² = id (I); ψ_1 = (v⊕b, b⊕1) gives ψ_1² = (v⊕1, b) (X). The d component is d at every step [EA-here; agrees with the H-BD derive record] | — | GREEN |
| K7 | L-obs fires for the Main:298 update on ℤ, V = {0..9}, m = 5 | With v(t) = u(t−1): P_0 = I, P_1 = A, P_{s+1} = A P_s + P_{s−1}, so P_2 = A² + I, P_3 = A³, P_4 = A⁴ + A² + I and P_5 = A⁵ + A (mod 2). (A^s)_{x,y} = C(s, (s+d)/2) for d ≤ s of the same parity. Mod 2: (A⁵) is 1 at d = 5, C(5,4) = 5 → 1 at d = 3, C(5,3) = 10 → 0 at d = 1; A contributes 1 at d = 1. So (P_5)_{x,y} = [d ∈ {1, 3, 5}]. Rows 5..9 by columns 10..14 are [1,0,0,0,0], [0,1,0,0,0], [1,0,1,0,0], [0,1,0,1,0], [1,0,1,0,1]: lower unit-triangular, rank 5. So \|im M_5\| ≥ 2⁵ = 32 ≥ 2\|C_{B_1}\| = 2·2⁴ [EA-here; agrees with the record] | — | GREEN |
| C-LIN | Under (vii) with the uniform law: fraction 0 if L = 0, and ≥ 1 − 1/\|im L\| otherwise (GR:128) | At fixed (v, b) the V×B component is A(v, b) + Ld. Its fibre over any value is empty or a coset of ker L, of size \|C_D\|/\|im L\|. So the best reference agrees on at most a fraction 1/\|im L\| of d, and the fraction that differs is ≥ 1 − 1/\|im L\|. If L = 0 it is 0 [EA-here] | **Countercontrol:** φ_0 has L(d) = (0, d), \|im L\| = 2, bound ½, which matches K1. **Probe:** a claimed fraction below ½ for φ_0 under the uniform law: flagged | GREEN |
| C-TUNE | τ_BD set to 1/H is flagged as ad hoc | GR:130: the correction 2t/τ_BD "is of order 10^-32 for laboratory processes when τ_BD ≳ 1/H, a value S1–S4 do not fix". With t ≈ 10⁻¹⁵ s and H₀ ≈ 2.18 × 10⁻¹⁸ s⁻¹ (H-BD derive record), 2tH₀ ≈ 4 × 10⁻³³ [EA-here] | **Probe:** a chain that sets τ_BD := 1/H to obtain 10^-32 is flagged ad hoc, and D-IMP also fires (H₀ is a T item; 𝓘5) | GREEN |

No control failed or was vacuous: each probe was flagged and each countercontrol was not. Headline rule (i), VOID, does not fire.

## 2. Re-verification of the §2.1 records (PLAN §2.1: "re-verified at S3 against K1, K7 and R-tri")

- **H-CONE-EM (REJECTED, exact and counting form): stands.**
  - For the Main:298 update in d dimensions, P_m = A^m + (lower powers of A), and lower powers do not reach graph distance m.
  - Along a lattice axis, the number of length-m nearest-neighbour walks to axis distance m is exactly 1 (every step in the same direction), so (P_m) = 1 there, over every ℤ/qℤ [EA-here]. K7 shows the 1D instance (d = 5 entry 1).
  - The emergent cone reaches m/√3 lattice spacings along an axis (Main:426), less than m. So nonzero influence lies outside the emergent cone at every m ≥ 1.
  - With C-LIN (L ≠ 0, fraction ≥ ½), the exact and counting form fails. This agrees with R-tri of the H-BD derive record [P-rec].
- **H-BX (REJECTED, K1): stands.** In φ_0 the D component is d at every step, so no quantity carried by D changes or crosses into B. Yet the fraction is ½ and T(2Δt) = ½J differs from both clamped laws (K1).
- **H-EP (NO-SELECTION): stands** by C-EP.
- **H-BI (NO-SELECTION through H-NULL): stands.** Exchange registers only differences, which are independent of λ (C-ZERO countercontrol). A null-flux exchange is C-NULL-blind to λ.

## 3. D-IMP

**Rule, as frozen.**
- D-IMP fires when a T or 𝓘 item appears in the premise ledger upstream of the source-side output.
- Downstream 𝓘1 and the ε calibration are carried as conditions.
- A dimensional coincidence only triggers a rerun of the trace.

| Chain | Construction and premise ledger (upstream of the output) | Output | Required | Result |
|---|---|---|---|---|
| P1 (planted: ρ_crit through Friedmann) | GR:422–:432: E_s = T_cl S_H with T_cl = c³ε²H/(8πG k_B σ), using the horizon first law dE = (c²κ/8πG)dA (𝓘2); V_H from the supplied Friedmann scale H (𝓘3; H₀ ∈ T); 8πG ∈ T | ρ_s = 3c²H²/(8πG) = ρ_crit, as a gravitating density per site after multiplying by ε³ | Fire | **Fired.** Upstream T items: H, 8πG. 𝓘 items: 𝓘2, 𝓘3. The output also equals ρ_crit (∈ T) by dimensions, which triggers a rerun; the rerun reproduces the same ledger |
| P2 (planted: 8πG through the first law) | λ per site defined as k_B T_cl per site, i.e. λ := c³ε²H/(8πGσ): T_cl uses β_E under H-count and the first law (GR:58, :98), so 𝓘2 and 8πG ∈ T are upstream | λ per site | Fire | **Fired.** Upstream: 8πG (T), 𝓘2, H (T) |
| F07 (clean) | Electromagnetic field between perfectly conducting plates on a flat background (no metric dynamics used, so not 𝓘3); ħ and c (not in T); separation a. The common divergent constant does not enter the a-dependent part. The weak-field coupling h_μν T^μν (F07 eq. (3)) is downstream of the output and is carried as 𝓘1 | Source-side difference E_c(a) = −π²ħc/(720a³) per unit area, the a-dependent part, needing no reference zero | Silent | **Silent.** No T or 𝓘 item upstream. No dimensional match to a T item |

Both planted countercontrols fired and the clean countercontrol stayed silent. D-IMP is valid for S4.

**Observation (CONFIRMING; no label changes).**
- D-IMP does not detect a reference zero fixed by assertion: a chosen zero is neither a T item nor an 𝓘 item. F07's omitted constant, "which cannot have any physical significance" (CK-C), is an example; the clean chain avoids it only because its output is a difference.
- Detecting a zero fixed by fiat is C-ZERO's role (probe Z2), not D-IMP's. S4 applies C-ZERO to every hypothesis that fixes a value, as PLAN §2 requires.

## 4. Stage status

- CK-D is met. All §4 controls are GREEN, and D-IMP's countercontrols behave as required.
- No hypothesis label in §2.2–§2.6 has been assigned. S4 starts only after this file is committed.
