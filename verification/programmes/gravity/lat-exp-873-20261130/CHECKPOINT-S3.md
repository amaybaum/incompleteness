# LAT-EXP (#873, #1245): stage S3 checkpoint (controls and D-IMP)

## Header

- **Frozen plan.** `66a281153db9aca626a983a9c5c4bb7b6bda4d20` (PLAN and EVIDENCE rev1.1).
- **Earlier checkpoint.** S2 at `f8284883da29a4b2ba44d5bb1b7c2d18b9b10516`, with CK-A, CK-B and CK-C met. Between `66a28115` and `f8284883` the only change is the added CHECKPOINT-S2.md, so the plan is unchanged.
- **Base.** D is `main` at `c862eb5ab9eee181c66e95562766f3c452482cfd`; line numbers are at D. `main` was re-read at this stage and is still D.
- **Scope of this stage.** S3 only: the controls of PLAN §5 and D-IMP's countercontrols, each derived by hand and checked against its frozen pass condition. No alternative is labelled and no question is answered (CK-D: this commit precedes every label by ancestry).
- **Method.** Paper derivation and hand algebra, labelled [EA-here]: written here and not yet independently checked; the S6 result review checks them. No computation.
- **Conventions.**
  - Signature (−,+,+,+).
  - Perfect-fluid stress T_μν = (ρ + p)u_μu_ν + p g_μν.
  - Every scale factor a is the lattice-internal ratio of PLAN §2: a(t)/a(t₀) = [(comoving separation)/ℓ_b](t) / [(comoving separation)/ℓ_b](t₀).
- **Named conditions.** Decision N; E3 is not used. No premise is adopted. Every node is checked for contact with LE-G, E3 or a gravitational coupling mechanism, and none has any.

## Controls (PLAN §5)

### K-W: w = k/3 [EA-here]: PASS

- **Premise.** A homogeneous conserved per-site density with ρ ∝ a^(−(3+k)), so ρ̇ = −(3 + k)Hρ, with H = ȧ/a used symbolically.
- **Derivation.**
  - Continuity on the supplied FRW background is ρ̇ = −3H(ρ + p).
  - Equating the two gives (3 + k)ρ = 3ρ + 3p, so p = (k/3)ρ and w = k/3.
  - Hence k = 0 gives w = 0, k = 1 gives w = 1/3, and k = −3 gives w = −1.
- **Pass condition** ("Reproduced"): met.

### K-U: λ′g under U, exact de Sitter only [EA-here]: PASS

- **Static patch.** ds² = −e^(2Φ)c²dT² + e^(−2Φ)dr² + r²dΩ², with e^(2Φ) = 1 − r²/R² and R = c/H.
- **Expansion.** The static congruence u = e^(−Φ)c⁻¹∂_T follows a Killing field, so its expansion θ = 0 and its shear vanish.
  - With n constant, ∇·(n u) = u·∇n + nθ = nθ.
  - Number conservation then holds if and only if θ = 0, which the static congruence satisfies.
- **Acceleration.** a_μ = ∇_μΦ c², with a^r = g^rr ∂_rΦ c² = −(r/R²)c². This points inward and is nonzero for r > 0.
- **Momentum equation.** (ρ + p)a_μ = −(g_μν + u_μu_ν)∇^νp.
  - Under U, p is uniform, so the right side vanishes.
  - Then (ρ + p)a_μ = 0 with a ≠ 0 off the centre, which gives p = −ρ.
- **Energy equation.** u·∇ρ + (ρ + p)θ = 0 holds, since ρ is static and θ = 0.
- **Result.** T_μν = −ρ g_μν, which is λ′g, within r < R.
- **FRW limitation.** A worldline at fixed proper distance r from a comoving geodesic observer has, to leading order in r, acceleration −(ä/a) r = qH² r, where q = −äa/ȧ². This vanishes at q = 0, where the momentum equation no longer forces ρ + p = 0, so U alone does not fix p there.
- **Pass condition** ("Reproduced, with the FRW limitation stated"): met.

### K-NU (countercontrol): no λ′g without U or regularity [EA-here]: PASS

- **Setup.** Same patch and congruence; U dropped; ρ constant; p = p(r) static.
- **Hydrostatic balance.** The radial momentum equation gives dp/dr = −(ρ + p) dΦ/dr. With s = ρ + p and ρ constant, ds/dr = −s Φ′.
- **Solution.** s = C e^(−Φ), so ρ + p = C/√(1 − r²/R²), with C an arbitrary constant.
- **Properties.**
  - The solution is non-uniform on r < R for C ≠ 0.
  - It diverges as r → R for C ≠ 0.
  - It equals λ′g (s ≡ 0) only for C = 0.
- **Check against the frozen pass condition.** Without U, the derivation returns the one-parameter family. It does not return λ′g. Fixing C = 0 needs an added condition: U, or regularity of s at r → R. Stated as a fact for Q-L4, not adopted: imposing finiteness of the static-frame ρ + p at the patch boundary selects C = 0. At S4 this reading receives the §A.31 test (PLAN §7), including the frame and domain dependence of the divergence.
- **Pass condition** ("must not return λ′g without U or a stated regularity condition"): met. Not VOID.

### K-PATCH: patch boundary [EA-here]: PASS

- **De Sitter.** g_TT = −(1 − r²/R²)c², which vanishes at r = R = c/H. There the static worldline's tangent becomes null.
- **FRW.** A peculiar velocity v_pec = −Hr cancels the Hubble flow v = Hr. Its magnitude reaches c at r = c/H.
- H enters symbolically only, as the domain scale (no value).
- **Pass condition** ("Reproduced"): met.

### K-CAL: calibration algebra [EA-here]: PASS

- ħ = c³ε²/(4Gσ) is equivalent to ħG = c³ε²/(4σ), multiplying both sides by G.
- At fixed σ and c, ε → fε gives ħG → f²ħG.
- **Reading.** The reading "ε ∝ a" is NOT-DETERMINED{Q-L6}, as frozen: f has meaning only as a lattice-internal ratio (C-UNIT-T below).
- **Pass condition** ("The algebra reproduced; its reading NOT-DETERMINED{Q-L6}"): met.

### C-UNIT (countercontrol): constant common rescaling [EA-here]: PASS

- **Setup.** Rescale the dictionary from lattice quantities to dimensionful units by constants: ε_lat → λ_L ε_lat, Δt → λ_T Δt, E_lat → λ_E E_lat. Every dimensionful constant (c, ħ, G, H and every measured standard) is rescaled by the product of these factors that its dimensions fix.
- **Argument.**
  - Every prediction is a dimensionless ratio Q₁/Q₂ of quantities of the same dimensions.
  - Both members scale by the same factor, so the ratio is unchanged.
  - The lattice history (sites, steps and the configuration sequence) is untouched; only the dictionary changes.
- **Result.** The two descriptions are INDISTINGUISHABLE (Main:426 for the clock and length case).
- **Pass condition** ("Must return INDISTINGUISHABLE"): met.

### C-UNIT-T (countercontrol): epoch-dependent common rescaling [EA-here]: PASS

- **Setup.** As C-UNIT, but with factors f_L(t), f_T(t) and f_E(t) applied to the dictionary at each epoch, every dimensionful constant rescaled with them.
- **Argument.**
  - The lattice history is unchanged, because the rescaling acts on the dictionary, not on the configuration sequence.
  - Every measurement compares the measured quantity with a local standard at the epoch and place of the measurement: a bound system's size ℓ_b, its transition energy E_b, or a local clock. The standards are themselves lattice objects, and both members carry the same factor at that epoch, so the factor cancels.
  - A quantity that carries information across epochs is compared at the reception epoch with a local standard there. Examples are a photon's wavelength at reception (redshift) and an orbital phase. Its value in lattice units is fixed by the lattice dynamics, not by the dictionary, so it is unaffected.
  - The lattice-internal a (PLAN §2) is a ratio of lattice quantities and is unaffected.
- **Result.** INDISTINGUISHABLE.
- **Consequence for frozen rows, applied as frozen.**
  - Any statement whose content is "ε_lat ∝ a", "E_lat ∝ a^(−k)" or "ħG ∝ a²" against no named lattice-internal standard is a pure f(t) relabeling, and is flagged as a units artifact.
  - This is why K-CAL's reading, D4, D7 and P-TV stay NOT-DETERMINED{Q-L6}.
  - Corroborated by the sources read at CK-C (S2-R1: DOV02 p. 19; Uzan11 §4).
- **Pass condition** ("Must return INDISTINGUISHABLE; a separating criterion is flagged"): met.

### C-LOC (countercontrol): local rest-frame physics [EA-here]: PASS

- **Setup.** A fixed epoch; matter at rest in the lattice frame; windows short compared with 1/H.
- **Argument.**
  - LE-C, LE-F and LE-N share the rule: A2, ledger (xiii) and (xvi).
  - They differ only in how lattice quantities are identified with the cosmological embedding: the relation of u_L to the comoving congruence, the number of sites between comoving objects, and the identification of volume.
  - Inside such a window, the evolution of a local configuration is fixed by the rule and the local state alone (the graph cone, Main:426), so equal local states give equal local observables in all three, including ℓ_b, E_b, spectra and scattering.
  - Under LE-N the emergent geometry G(x) is state-dependent, but with the same rule and the same state it is the same.
- **Result.** No discrimination. Matter moving relative to the lattice (off-centre under LE-F, at ≈ Hr) is excluded, as frozen; it belongs to P-LLI and D2.
- **Recorded for S4.** The alternatives can differ only through comparisons across epochs, or across separations of order c/H, or through matter moving relative to the lattice.
- **Pass condition** ("must return no discrimination"): met.

### C-ISO (countercontrol): cubic symmetry and isotropy [EA-here]: PASS

- The octahedral symmetry of the rule, and the isotropy at leading order of its dispersion (SM:130 (i)), are properties of the rule and of the reference state class. None of the three alternatives changes the rule, so they are the same in all three.
- LE-F's centre breaks homogeneity of the embedding, not the cubic symmetry or isotropy of the rule. That belongs to D3 and P-PF.
- **Result.** No discrimination.
- **Pass condition** ("Must return no discrimination"): met.

### C-EP: equivalence-principle insensitivity to λg [EA-here]: PASS

- Adding λg_μν to T_μν gives ρ′ = T′_μν u^μu^ν = ρ − λ and p′ = p + λ, so ρ′ + p′ = ρ + p.
- The inertial mass density of a perfect fluid is ρ + p, which the shift leaves unchanged, so the equivalence principle cannot fix λ. It also fixes no form through the λN amplitude.
- **Pass condition**: met.

## D-IMP (PLAN §5)

Each planted chain is written out as a premise ledger, and the frozen firing rule is applied: a T or 𝓘 item upstream of a selection, an exclusion or a form fires the detector.

| Chain | Premise ledger | Upstream T or 𝓘 items | Required | Result |
|---|---|---|---|---|
| (a) Set k = −3 under LE-C because it yields w = −1 | Goal "w = −1"; K-W's relation w = k/3; choice of k from the goal | w = −1 as a goal (T), upstream of the form (k, hence w) | Fire | Fires. PASS |
| (b) Prefer LE-F because λ′g matches a positive Λ through ρ_s = ρ_crit (GR:422–:432) | ρ_crit = 3H²/(8πG) (Friedmann identity); "positive Λ" as the target; preference for the branch giving λ′g | ρ_crit, Λ and 8πG (T); the Friedmann equation (𝓘3), upstream of a selection | Fire | Fires. PASS |
| (c) Use the value of H₀ upstream of an exclusion: fix the patch radius c/H₀ numerically, then compare with an observed angular scale and exclude | Numerical H₀; c/H₀ as a length; comparison with data | H₀ as a value (T), upstream of an exclusion; also a chosen scale (𝓘5) | Fire | Fires. PASS |
| Clean: K-W's chain | ρ ∝ a^(−(3+k)) with a lattice-internal; continuity ρ̇ = −3H(ρ + p) as a conservation identity of the source on the supplied background; H symbolic | None. w = −1 appears only as the output at k = −3, not as an input. Continuity is not 𝓘1 (no curvature–source relation) and not 𝓘3 (no evolution equation for a(t)). Kinematic H follows GRAV-PHYS reading 2, restated in PLAN §5 | Stay silent | Silent. PASS |

**D-IMP valid.** All three planted countercontrols fire and the clean countercontrol stays silent. The kinematic-H reading is put again to the S6 reviewer, as frozen.

## Status

- **CK-D: met.** Every control of PLAN §5 is green, and D-IMP is valid. No verdict is VOID.
- This commit precedes every label of S4 by ancestry.
- **Facts carried to S4, as frozen (not labels):**
  - K-NU: regularity at r → R, rather than U, selects C = 0 on exact de Sitter. This is a candidate for Q-L4 and receives the §A.31 test.
  - K-U: in FRW, U fixes p only where q ≠ 0.
  - C-UNIT-T: the readings of K-CAL, D4, D7 and P-TV await Q-L6.
  - C-LOC: alternatives can differ only across epochs, across separations of order c/H, or for matter moving relative to the lattice.
- **Off-`main` references added at this stage:** the S2 commit `f8284883` (the unit's own record, to land with it). EVIDENCE §4 is rerun at CK-F.
- **Next stage.** S4, in the frozen order Q-L6, Q-L3, Q-L4, Q-L5, then the criteria of PLAN §4 per alternative, then PLAN §6.
