# LAT-EXP (#873, #1245): stage S4 checkpoint, part 1 of 2 (Q-L6, Q-L3, Q-L4, Q-L5)

## Header

- **Frozen plan.** `66a281153db9aca626a983a9c5c4bb7b6bda4d20` (PLAN and EVIDENCE rev1.1).
- **Earlier checkpoints.**
  - S2 at `f8284883da29a4b2ba44d5bb1b7c2d18b9b10516`: CK-A, CK-B and CK-C met.
  - S3 at `f018885848bf01e9a3b18bdaec72c90937bb21a2`: CK-D met; every control green; D-IMP valid.
- **Base.** D is `c862eb5ab9eee181c66e95562766f3c452482cfd`; line numbers are at D.
- **Drift of `main` after D (recorded, not acted on).**
  - `main` read at this stage is `1430568f7b85d3fc5ffa0fb83502103bb9bc2e0d`, the merge of PR #1680.
  - Against D, `papers/Main.md` inserts two lines at Main:372. Main:426 and Main:682 are therefore Main:428 and Main:684 at the new head, with their text unchanged.
  - The posit-ledger line Main:738 (Main:740 at the new head) changes only item (viii). It adds a scoped statement that invariant criteria do not single out the site identification. This unit uses (viii) only as the fixed-carrier premise of N conservation, which is unchanged. `papers/SM.md` changes lines 68 and 1426, neither cited here.
  - No content this unit uses has changed. The unit stays pinned at D, and the drift is put to CK-F and to the S6 reviewer.
- **Scope of this part.** PLAN §10's order of work, steps 1–4: Q-L6, Q-L3, Q-L4 and Q-L5. Part 2 will apply the PLAN §4 criteria per alternative, the aggregation, the PLAN §6 D-rows with their Q-L2 labels, and the consumer inventory. No headline is computed (S5).
- **Method.** Paper derivation and hand algebra, labelled [EA-here]: written here and not yet independently checked. No computation; paper only (OQ-4).
- **Named conditions.**
  - Decision N; E3 is not used.
  - No premise is adopted.
  - Every gravitational-response leg is SCOPE-BLOCKED (OQ-1 (a)).
  - Variants are recorded and not investigated (OQ-3).
- **Notation.**
  - **The scale factor.** a is lattice-internal (PLAN §2): R(t) = D_s(t)/ℓ_b(t), where D_s is the number of sites between two comoving objects and ℓ_b the size in sites of the named bound system; a(t)/a(t₀) = R(t)/R(t₀).
  - **The lattice energy unit.** It is the frequency unit per update step, the generator conjugate to one update (Main:542, the fixed-Ĥ form).
  - **c in lattice units.** c is a fixed number of lattice spacings per update, set by the rule (Main:426).

## 1. Q-L6: redshift and units (decisive; first)

### 1.1 Lemma L6-a: no redshift between lattice-frame observers without a change in a lattice-internal ratio [EA-here]

- **Conditions.**
  - The free propagation of the signal between emitter and receiver is governed by the linear (A5, ledger (vii)), translation-invariant (ledger (xi)), time-independent (ledger (xvi)) update.
  - The background state is spatially homogeneous on the lattice between them. It may vary with time.
- **Step 1: the wavenumber is conserved.** Under these conditions a lattice wavenumber k (in inverse sites) is conserved exactly: spatial translations commute with the update, and the Fourier modes of a linear translation-invariant rule decouple. A photon emitted with lattice wavelength λ_ph(t_e) arrives with λ_ph(t_r) = λ_ph(t_e).
- **Step 2: the redshift in lattice terms.** Emitter and receiver both compare with the same named transition, of lattice wavelength λ_b(t) ∝ ℓ_b(t) (a lattice-internal standard). For emitter and receiver at rest in the lattice frame:
  - 1 + z = [λ_ph(t_r)/λ_b(t_r)] / [λ_ph(t_e)/λ_b(t_e)] = λ_b(t_e)/λ_b(t_r) = ℓ_b(t_e)/ℓ_b(t_r).
- **Consequence.** With emitter and receiver at rest in the lattice frame and ℓ_b fixed in sites, z = 0. A nonzero redshift therefore needs at least one of:
  - **(α)** relative motion of emitter and receiver through the lattice (a Doppler shift, in the emergent Lorentz-invariant infrared; SM:130);
  - **(β)** an epoch dependence of ℓ_b in sites, that is, of the local standards in lattice units;
  - **(γ)** a failure of the conditions: spatial inhomogeneity of the propagation, or a physical distance not given by the site count. That is LE-N, or an LE-N hybrid.
- **The units question.** Each of (α), (β) and (γ) is a statement about lattice-internal ratios, D_s, ℓ_b or the propagation, and is invariant under C-UNIT and C-UNIT-T. None is a units relabeling.

### 1.2 Application to each alternative [EA-here]

**LE-F (fixed spacing): mechanism (α).**
- ℓ_b is constant in sites, so mechanism (β) is absent.
- D_s grows because comoving objects move through the lattice, so R ∝ D_s.
- The redshift is the Doppler shift of matter moving through a fixed lattice, with relative velocity ≈ Hr in the patch (K-PATCH).
- The dimensionless ratio m·ε_lat (inverse bound-system size in sites, up to fixed dimensionless factors) is constant in epoch.
- Any departure of the distance–redshift relation from that of matter moving through a fixed lattice is carried by the emergent geometry, a gravitational-response question: SCOPE-BLOCKED (OQ-1 (a)).

**LE-C (comoving): mechanism (β).**
- D_s is constant between comoving objects, and the objects are at rest in the lattice frame, so mechanism (α) is absent.
- Lemma L6-a then forces ℓ_b(t) ∝ 1/a(t) in sites: every local standard shrinks in sites in the same proportion as the scale factor grows.
- Equivalently, by C-LOC and c fixed in lattice units:
  - every local energy scale in lattice units grows ∝ a;
  - the dimensionless ratio m·ε_lat grows ∝ a for every particle mass;
  - dimensionless non-gravitational ratios (α, μ = m_p/m_e) are unchanged. Their bounds are read before use, in part 2.
- With the rule fixed (A2, (xiii), (xvi)), this must come from a homogeneous, common-mode, epoch-dependent evolution of the state that sets the masses in lattice units. This is named here as condition **C-DRIFT**: all local scales in lattice units drift by one common factor ∝ a, with the non-gravitational dimensionless ratios fixed.
- C-DRIFT is not derived anywhere at D. SM:1560 records that the structural origin of v/f ∼ 10⁻¹⁷ (with f = 1/ε_lat) is open; C-DRIFT would require v·ε_lat ∝ a, and the QCD scale times ε_lat ∝ a with it.

**LE-N (no direct identification): mechanism (γ).**
- The physical distance is not the site count, so R is fixed by the emergent geometry.
- What carries the redshift is the time dependence of that geometry. That is the dynamics of the emergent metric on G(x) (SM:144, curvature step open), a gravitational-response question: **UNDECIDED{metric functional}**, and SCOPE-BLOCKED for investigation here.

### 1.3 The G(x) hybrid check (frozen first step of Q-L6)

- **The question.** Under LE-C (sites fixed between comoving objects), could the state-dependent effective geometry G(x) (SM:144) carry the redshift instead of C-DRIFT?
- **The answer.** By L6-a, that requires a failure of its conditions: an epoch-dependent effective propagation geometry, so that physical distance is no longer proportional to the site count. That is LE-N's identification applied to LE-C's labelling.
- **Recorded as variant V-1** (OQ-3: recorded, not investigated): comoving site labels, with the redshift carried by an epoch-dependent state-dependent effective geometry. It is not excluded here. Deciding it needs the emergent-metric dynamics, which is SCOPE-BLOCKED.

### 1.4 The exponent k under LE-C (consequence of Q-L6) [EA-here]

- **The per-site amount.** The per-site amount λ of the λN term is fixed in lattice energy units: the rule is fixed and N is conserved.
- **The standard.** E_b in lattice energy units is ħω_b per update, with ω_b ∝ c/λ_b. Here c is fixed in sites per update and λ_b ∝ ℓ_b ∝ 1/a in sites, so E_b ∝ a.
- **The ratio.** The energy per site in units of E_b is therefore ∝ a^(−1), which gives **k = 1** (PLAN §2 definition).
- **Cross-check against K-W.**
  - The density in local units is (λ/E_b) × (ℓ_b³ per volume per site).
  - The volume per site in units of ℓ_b³ is (ε_lat/ℓ_b)³ ∝ a³.
  - So ρ/(E_b ℓ_b⁻³) ∝ a^(−1)·a^(−3) = a^(−4) = a^(−(3+k)) with k = 1, giving **w = 1/3** (K-W).
- **Conditions.** LE-C with C-DRIFT, and the identification of the lattice energy unit with the update-conjugate generator.
- **Contrast with LE-F.** λ/E_b is constant and the volume per site in units of ℓ_b³ is constant, so the density of the per-site term is constant in local units. Its form is then fixed by Q-L4: λ′g under U on exact de Sitter (K-U).
- **For GRAV-PHYS Q-R2(a).** This fixes the form per alternative: LE-C gives a radiation-like w = 1/3 (never λ′g); LE-F gives constant density, with λ′g under U (§3).
- **Order of tests.** The λ′g branch is the favourable one for the framework. It receives the §A.31 test at Q-L4 and again in part 2. No w is compared with data (PLAN §4).

### 1.5 Answer to the owner's first question

"First establish whether the competing lattice descriptions represent genuinely different physical realities or merely different mathematical representations."

- **LE-C and LE-F are physically different, not representations of one another.** They place the observed expansion in different lattice-internal ratios, each invariant under C-UNIT and C-UNIT-T:
  - ℓ_b in sites: fixed under LE-F, ∝ 1/a under LE-C (equivalently m·ε_lat constant against ∝ a);
  - the motion of matter relative to the lattice: ≈ Hr under LE-F, none under LE-C;
  - the domain: a horizon-scale patch about one worldline under LE-F (Q-L5); global under LE-C.
- **They are not related by a lattice symmetry.** The time-dependent dilation x → a(t)x is not an automorphism of the cubic lattice or of its rule. The rule's symmetries are the cubic group and translations (SM:130 (i); ledger (xi)).
- **Where the difference can be seen.** It shows up in the infrared only in three places:
  - through cutoff-scale effects, of order (E ε_lat/ħc)² (Sub:225; D7);
  - through LE-F's patch, centre and boundary (D3, D5);
  - through gravitational dimensionless ratios such as Gm²/(ħc) (§2). The gravitational leg is SCOPE-BLOCKED.

  In the continuum effective description below the cutoff, comoving and static coordinates are coordinate choices. The lattice is what makes the choice physical, through its frame and scale.
- **The two other descriptions.**
  - **LE-N:** its distinctness from LE-C and LE-F is **UNDECIDED{metric functional}**. It needs the emergent-metric dynamics, which is SCOPE-BLOCKED.
  - **V-1:** recorded only.
- **§A.31 check on this answer.**
  - *Could a different labelling make LE-C and LE-F the same history?* No. A labelling that keeps the rule fixed is a lattice automorphism, and none rescales D_s.
  - *Could the difference be a units artifact?* C-UNIT-T was applied: ℓ_b in sites and D_s are site counts, unchanged by any dictionary.
  - *Status.* The answer holds at [EA-here] level under the conditions of L6-a. The weakest is spatial homogeneity of propagation over cosmological separations, which LE-N and V-1 relax.

## 2. Q-L3: epoch dependence of the ε calibration (read-only; OQ-2)

- **What the corpus fixes at D.**
  - The calibration ħ = c³ε²/(4Gσ) is stated on exact de Sitter. Because κ cancels, it "does not depend on which de Sitter H calibrates it" (GR:56).
  - The calibrated action scale is "independent of H at fixed counting density" (GR:376).
  - "Extending the argument to a genuinely dynamical FLRW horizon … is not established here" (GR:56).
  - Both statements of independence hold at fixed counting density σ/ε². Neither states that the counting density, or ε/l_p, is the same at every epoch of an expanding FLRW history.
- **Result: UNDECIDED{FLRW extension of the calibration, GR:56}.** The corpus does not fix the epoch dependence of ε/l_p.
- **Conditional consequences.** These use Q-L6's ratio m·ε_lat and K-CAL, with ε_lat² = 6σ l_p² (SM:222) [EA-here].
  - **If the calibration holds at each epoch with σ fixed:**
    - LE-F (m·ε_lat constant) gives m·l_p constant: no epoch dependence of Gm²/(ħc).
    - LE-C (m·ε_lat ∝ a) gives m·l_p ∝ a, so Gm²/(ħc) ∝ a².
  - **Compensation by σ.** Keeping Gm²/(ħc) fixed under LE-C would need σ ∝ a². σ ≤ ln q (GR:98) bounds this, so it can hold over a bounded range of a only.
  - **The test is out of scope.** By S2-R2 (Uzan11 §4), testing the epoch dependence of Gm²/(ħc) compares a gravitational timescale with a non-gravitational one, so it uses a gravitational response law. That leg is **SCOPE-BLOCKED** (OQ-1 (a)).
  - **The remaining in-scope route.** The epoch dependence of m·ε_lat itself, which is non-gravitational and observable only through cutoff-scale effects (D7, part 2).
- **K-CAL's reading.** It is now determined as a lattice-internal statement: under LE-C, m·ε_lat ∝ a. Whether this implies ħG ∝ a² in a fixed set of local units is the UNDECIDED calibration question above.

## 3. Q-L4: condition U, regularity, and the FRW limitation (LE-F)

### 3.1 Does U follow from the posits? [EA-here]

- U has two clauses: (U-i) the stress of the per-site term is site-local, and (U-ii) it is translation-invariant in the lattice frame.
- **U-ii.** Given U-i, U-ii follows from center independence (ledger (xi)): the rule commutes with lattice translations up to gauge, so a site-local function of site-local data takes the same value at every site in a homogeneous state. Isotropy (ledger (vi)) adds that the stress is isotropic, p_ij ∝ δ_ij, at leading order.
- **U-i** does not follow from any posit. The ledger assigns no stress tensor to the per-site term. That it has a stress at all, assigned site-locally, is an identification, the one LE-N denies. It is named here **SL** (site-local stress assignment).
- **Result.** U = SL + (xi) + (vi). U is derived from the posits given SL, and **SL remains a named condition**. On P-PB counting (part 2), LE-F's form statement carries the named condition SL in place of U.

### 3.2 Does regularity fix λ′g instead of U? (§A.31 test) [EA-here]

- **The candidate (S3 K-NU).** Without U, ρ + p = C/√(1 − r²/R²) on r < R. Finiteness at r → R selects C = 0, which is λ′g.
- **Frame dependence.** An observer moving radially with Lorentz factor γ relative to the static frame measures T(v,v) = ρ + (ρ + p)(γ² − 1). A freely falling observer crossing r → R has γ → ∞ relative to the static frame. So for C ≠ 0 the divergence is not removed by a change of frame; it is worse for crossing observers. The divergence is physical, not a frame artifact.
- **Domain dependence.** LE-F's lattice congruence exists only for r < R (K-PATCH). By Q-L5 (§4), a fixed-spacing flat lattice reproduces the static-patch geometry only to fractional accuracy O(r²/R²), in both spatial volume and lapse. The regularity condition is therefore imposed at a boundary where LE-F's own identification has already failed at order one.
  - On any domain r ≤ r_max < R where LE-F holds, the whole family C ≠ 0 is finite and admissible.
- **Variant test (PLAN §7).** The variant "LE-F with C ≠ 0 on r ≤ r_max < R" is accepted by every condition that accepts C = 0 within LE-F's domain. The variant passes.
- **Result.** Regularity does not select λ′g within LE-F's domain. The candidate is downgraded and not a finding. Recorded: C = 0 follows only if the per-site stress is required finite at the horizon, a place LE-F's lattice congruence does not reach. That requirement is a further condition on how the term continues beyond the patch, which LE-F does not specify.
- **λ′g under LE-F rests on SL** (§3.1). It does not rest on regularity.

### 3.3 FRW limitation (frozen) [EA-here]

- The static-frame acceleration at proper distance r is qH²r (S3 K-U).
- For q ≠ 0 and r > 0 it is nonzero, so under U (that is, SL) the momentum equation gives ρ + p = 0: λ′g within the domain.
- For q = 0 the acceleration vanishes. The momentum equation then constrains only ∇p, which is zero under U, and p is not fixed: the form is free.
- **Result.** In FRW, LE-F with SL gives λ′g where q ≠ 0, and no fixed form at q = 0. The sign and value of q are part of the supplied expanding history, an input (Sub:407). No value is used.

## 4. Q-L5: horizon domain (LE-F)

### 4.1 Uniformity of a fixed-spacing lattice on the static slice [EA-here]

- **Volume.** By A1-DS:126–:128, the static slice has proper volume π²R³, against (4/3)πR³ for the flat ball, a ratio of 3π/4.
- **Volume element.** On the static slice the proper radial element is dr/√(1 − r²/R²). A lattice with constant ε_lat and flat site counting therefore matches the slice to fractional accuracy r²/(2R²) at leading order.
- **Lapse.** The same order applies to the lapse e^Φ = √(1 − r²/R²). Lattice-frame clocks built from the fixed rule tick one update per update everywhere (C-LOC), while static-patch proper time runs at e^Φ.
- **Result.** LE-F realizes the static patch only for r ≪ R, with fractional deviations O(r²/R²) in volume and lapse. At r of order R the identification fails at order one.

### 4.2 Lemma L5-a: past light-cone points before turnaround lie outside the Hubble sphere [EA-here]

- **The function.** On the supplied FRW background, the proper distance at emission of a point on the observer's past light cone is D(t) = a(t)∫_t^{t₀} c dt′/a(t′).
- **Its derivative.** dD/dt = H D − c.
- **Consequence.** D has a maximum exactly where D = c/H. For emission times before that maximum, dD/dt > 0, so D(t) > c/H(t).
- **Statement.** If the past light cone has an interior maximum ("turnaround"), every emission event before it lies beyond the Hubble sphere, and so beyond any expansion-free lattice congruence about the observer's worldline (K-PATCH).
- **What the lemma uses.** Kinematics only. Whether the observed past light cone has a turnaround depends on the supplied history a(t), an input.
- **Measured-level reading.** D(t_e) is the angular-diameter distance of the source. Turnaround is the maximum of the angular-diameter distance with redshift. Inferring it from data uses standard rulers and a pipeline, so any comparison is at most label 4 (PLAN §6 D5, CK-C source P18-VII).

### 4.3 What LE-F requires [EA-here]

- If the observed past light cone extends beyond turnaround, the matter that emitted that light was outside the patch at emission. One expansion-free lattice congruence about our worldline does not contain it.
- LE-F then needs a supplement that its statement does not provide: a patchwork of expansion-free congruences with a matching rule, or a non-lattice description beyond the patch.
- **Recorded as variant V-2** (OQ-3: recorded, not investigated): LE-F as a patchwork of expansion-free patches with a matching rule.
- LE-F as stated also selects one worldline as the patch centre (D3).
- **Comparison with LE-C.** LE-C has no horizon-domain restriction: its lattice is comoving and global. A1-DS's comoving diagnostic (A1-DS:118–:120) shows that the membership W(t) of the future-event-horizon patch changes with t. That bears on the finite closed patch of A1-DS, not on LE-C's covering of the observed region, and is not used here.
- **Result.** Q-L5 is answered: a single LE-F patch cannot cover light-cone points before turnaround. Whether the observed light cone extends beyond turnaround is an inferred question (D5, part 2), at most label 4.

## Facts carried to part 2 (not labels)

| Item | Statement | Conditions |
|---|---|---|
| F1 | LE-C and LE-F are physically distinct; they are not related by any lattice symmetry or units rescaling | L6-a's conditions [EA-here] |
| F2 | LE-C needs C-DRIFT, a common-mode epoch drift of all local scales in lattice units, ∝ a, not derived at D | Rule fixed |
| F3 | Under LE-C, k = 1 and w = 1/3 for the per-site term | C-DRIFT; lattice energy unit as the update-conjugate generator |
| F4 | Under LE-F, the per-site term has constant density in local units, and is λ′g on exact de Sitter and in FRW where q ≠ 0, given SL | SL (U = SL + (xi) + (vi)); domain r ≪ R |
| F5 | Regularity does not select λ′g within LE-F's domain (§A.31 variant passes) | Downgraded |
| F6 | Q-L3: UNDECIDED{FLRW extension of the calibration}. Under LE-C, Gm²/(ħc) ∝ a² if the calibration holds at each epoch; its test is SCOPE-BLOCKED | GR:56, GR:376 |
| F7 | Under LE-F, a single patch cannot cover light-cone points before turnaround; a centre is selected | L5-a; supplied history |
| F8 | LE-N: UNDECIDED{metric functional}; SCOPE-BLOCKED for investigation | SM:144 |
| V-1, V-2 | Variants recorded, not investigated (OQ-3) | — |

**D-IMP on the chains of this part.**
- Upstream items:
  - the supplied background kinematics, with H, q and a(t) used symbolically only;
  - the lattice-internal a;
  - the fixed rule and posits (vii), (xi), (xvi) and A2;
  - GR:56, GR:376 and SM:222 as cited conditions.
- Absent: no value of H₀, Ω_Λ, ρ_crit or Ω_m; w = −1 is not a goal; no Friedmann equation; no first law upstream; no chosen scale.
- **D-IMP is silent** on every chain, under the kinematic-H reading, which is restated for the S6 reviewer.

**E3 guard.** No node uses E3 or reads any count as entropy or capacity.

**Status.** Part 1 of S4 is complete. Part 2 follows in a later commit, under the same frozen plan.
