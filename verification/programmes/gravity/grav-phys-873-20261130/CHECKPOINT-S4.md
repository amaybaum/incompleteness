# GRAV-PHYS (#873, #1245): stage S4 checkpoint (analysis by target)

## Header

- **Frozen plan.** `7e581335b93eb2a964f0b96b523cfa94b9719e98`.
- **Earlier checkpoints.**
  - S2 at `d8a0e52ad413a647c1a5f0595a9cbf80db4a39b8`: CK-A, CK-B and CK-C met.
  - S3 at `ed388f2fece97672a095b3f3e343c803295490c2`: CK-D met; every §4 control GREEN; D-IMP valid.
- **Base.** D is `dac20314b45e5470e736f2ffa21fc9207cc31bb3`, and line numbers are at D.
- **Scope.** PLAN §2.2–§2.6 and §3: every hypothesis and question labelled with the §3 ladder, G-REF first, then G-BD. C-ZERO is applied to every hypothesis that fixes a value. D-IMP is run on every chain that has an output. No headline or verdict is given (S5).
- **Method.** Paper derivation and hand algebra, labelled [EA-here]: written here and not yet independently checked. No computation.
- **Revision.** The independent S6 result review of head `a7296bc9` returned ACCEPT-WITH-NITS: every [EA-here] derivation was hand-checked correct. Its wording nits N1–N5 are applied in place. No label and no headline changed.
- **Owner guidance applied.** "GRAV-PHYS and APPROX-2 must explicitly track and reconcile their provisional dependencies" (owner, 2026-11-30, relayed by the coordinator). Every node names the conditional inputs it carries.
- **Named conditions on every label.**
  - Decision N (#1245 c.7276768866). No node uses E3; the E3 guard was checked at each node.
  - SUB-CAP is SUBSTATE-1's boundary-capacity result, carried as an explicit conditional dependency (#914 c.7286622061).

## Dependency register

| Input | Status | Nodes where it enters |
|---|---|---|
| LAT-EXP | Named open input; no owner | R2 (Q-R2(a)); R4 (the residual's w) |
| ε calibration and its time dependence | Downstream condition, not pursued (PLAN §1) | R2, branch (i) |
| Q-P3 (real additive conserved E for the rounded rule) | Planning-only lane, #873 c.7123396974 | R2 (source); R3; R4 |
| Real additive invariant beyond N for the exact rule | Open; not covered by Q-P3, which concerns the rounded rule; no owner | R3 (exact rule) |
| SUB-CAP | SUBSTATE-1 (#1014), conditional dependency | B1 (the boundary count K) |
| MIX-ROUTE | Not authorized (diffusivity) | Shown not to enter R4 (below) |

## G-REF

### R1. H-NULL (baseline)
- λ is a free integration constant. This is shown by C-ZERO (μE + λN is conserved and additive for every λ) and by C-NULL (null fluxes are blind to λg). Both are S3 GREEN.
- **Label: NO-SELECTION.** It serves as the comparison for every other node.

### R2. H-COV: the Q-R2 fork

**R2.0. Real conserved additive quantities available** [EA-here].
- **Rounded rule.** Only N is known, in the 47 tested classes (S4 of EVIDENCE). A nontrivial real E is Q-P3.
- **Exact rule.**
  - E, Q_B and P_C are conserved over ℤ/qℤ (SM:296).
  - Their total lifted to {0, …, q−1} is conserved, because both sides of a congruence lie in the same range.
  - But the lift of a sum is not the sum of the lifts: Σ_i lift(e_i) = lift(Σ_i e_i) + kq, with k configuration-dependent. So no real additive local density and current follows from the mod-q invariants.
- **For both rules,** N is the only real additive conserved local quantity known.

**R2.1. Output (a), the form, per LAT-EXP value.**

Write the λN term as a perfect-fluid stress T = λ_phys n u u + p(g + u u). Here n is sites per physical volume, λ_phys is the energy per site in physical units, u is the lattice frame, and θ = ∇·u.

- **(i) Comoving lattice** (physical volume = N ε³, ε ∝ a; the lattice frame is the cosmic frame).
  - n ∝ a⁻³.
  - λ is fixed in lattice units. Its physical value is λ_phys ∝ a^(−k), where k is fixed by how the lattice energy unit scales with ε. That scaling is part of the ε calibration, which is downstream and not pursued.
  - Then ρ ∝ a^(−(3+k)). Continuity, ρ̇ = −3H(ρ + p), gives 3 + k = 3(1 + w), so **w = k/3** [EA-here].
    - k = 0 (fixed physical energy per site): dust, w = 0, with ρ + p ≠ 0 in the lattice frame.
    - k = 1 (lattice energy unit ∝ 1/ε, with ticks of conformal time): radiation-like, w = 1/3.
    - λ′g needs k = −3.
  - **Form under (i):** not fixed without the calibration's time dependence.
- **(ii) Fixed-ε lattice** (sites drift relative to the cosmic frame).
  - n = 1/ε³ is constant and λ_phys is constant.
  - Number conservation, ∇·(n u) = 0, then forces θ = 0: the lattice frame must be an expansion-free congruence.
  - On an expanding branch, such a timelike congruence exists only within a region of order c/H about an observer. In de Sitter it is exact (the static Killing flow, inside the horizon). In general FRW, peculiar velocities of order Hr cancel the expansion, and they become null at r ≈ c/H [EA-here, kinematic].
  - Within that region, the energy equation u·∇ρ + (ρ + p)θ = 0 holds for any p.
  - **Condition U (named):** the stress of the λN term is site-local and translation-invariant in the lattice frame, so p is uniform.
  - Under U the momentum equation, (ρ + p) a^μ = −(∇p)_⊥ = 0, with static-frame acceleration a ≠ 0 away from the centre, forces p = −ρ. So T = −λ_phys n g: **λ′g** [EA-here].
  - Without U, hydrostatic non-uniform solutions exist, and the form is not fixed.
- **(iii) Site density not identified with a fluid stress.** The site count fixes no covariant form, by definition of the value.
- **(iv) Site creation (H-GROW, L0).** Not tested (OQ-6 default; S2). With n constant and λ_phys constant, −λ_phys n g is conserved; this is recorded and not pursued.
- **Novelty.** w = k/3 is the standard scaling algebra for a density ∝ a^(−(3+k)), and λ′g under U is standard relativistic hydrostatics. Their content here is the application to the site-count term and the dependence of its form on the ε calibration.

**Label Q-R2(a): UNDECIDED.**
- Different values of LAT-EXP fix different forms: (i) gives w = k/3; (ii) under U gives λ′g; (iii) gives none. Label 6 applies.
- Carried conditions: LAT-EXP; under (i), the ε calibration's time dependence; under (ii), condition U and the horizon-scale domain.
- **Departure from the plan's preregistered expectations** (PLAN §2.3; the plan is frozen and unchanged; recorded here):
  - Under (ii) the plan expected a "non-comoving preferred-frame fluid". Under U, conservation instead forces λ′g, a frame-independent form, only within a horizon-scale patch.
  - Under (i) the plan stated dust. Dust holds only for k = 0.

**R2.2. Output (b), the value.**
- In (i)–(iii), N is conserved, so λ is free by C-ZERO: μE + λN is conserved for every λ (S3 probe Z1). Nothing in R2.1 fixes λ.
- **Label Q-R2(b): NO-SELECTION**, over LAT-EXP (i)–(iii).
- Under (iv), N is not conserved and λ is no longer a pure zero-choice. (iv) is not tested.
- Per rule (OQ-5): the same label for the rounded rule and the exact rule.

**R2.3. Configuration-dependent source.**
- With N as the only real additive invariant (R2.0), H-COV's source is the λN term alone. That term is uniform, so it fails C-REL: configuration-dependent energy such as E_c must appear in the source.
- **Label: UNDECIDED {Q-P3}.**
  - If Q-P3 returns no real E for the rounded rule (outcome (X) or (M)), the label is REJECTED by the C-REL criterion.
  - If Q-P3 returns E, R2.1 and R2.2 apply to E's homogeneous part. The same derivation gives E's homogeneous density the same w as the λN term under (i).
- **Independent prediction.**
  - λ′g branch ((ii) under U): none.
  - Branch (i) with k = 0: a preferred-frame inertial density, ρ + p = λ_phys n.
  - Not delivered, since the value is free.

**D-IMP (R2).**
- **Upstream of the form:** the expanding-branch input (Sub:407: "the branch is an input"); the kinematics of the supplied FRW or de Sitter metric (expansion and the static Killing flow); continuity, which is an identity of ∇T = 0.
- **Not used:** Friedmann dynamics, the first law, 8πG, H₀, ρ_crit or Ω_Λ. H enters only symbolically, as the expansion and the domain scale c/H; only its sign and the existence of the scale are used, and no value.
- **Reading.** D-IMP's T list targets the measured value H₀. A kinematic H of a supplied metric, with no value used, is not an upstream T item, and kinematics is not 𝓘3 (dynamics). On that reading D-IMP is **silent**. This reading is put to the S5 reviewer.

### R3. Q-H: H-count's first-law energy clause (GR:58)
- **(a1) with E = λN.** In P(i) ∝ Ω_H(E − e_i), every visible configuration has the same site count, so e_i = λN_V for all i. P(i) is uniform and carries no thermal information: β = s_H′(E) has no observable content. So N cannot serve as the shell energy [EA-here].
- **Exact rule.** E, Q_B and P_C are ℤ/qℤ-valued. β = ∂s_H/∂E needs a real ordering, and a lift is non-additive (R2.0).
- **Label: UNDECIDED.**
  - Rounded rule: {Q-P3}.
  - Exact rule: the existence of a real additive invariant beyond N is open and not owned, a §A.47 item 4 gap reported for S5.
  - The clause stays 𝓘2 until Q-P3 or the exact-rule question returns a real E.
- G3-HCOUNT (a2) (refuted on a stated class) is provenance only and is not used.

### R4. H-EQ: equilibrium reference

**R4.0. Representation** (PLAN §2.5). λ is fixed so that the invariant uniform class (SM:122; uniform, i.e. Haar) carries zero gravitating density.

**R4.1. Branch Q-P3 = no real E.**
- The only real additive invariant is N, with the same value on every configuration.
- "Zero density on the invariant class" gives ⟨λN⟩_inv = λN = 0, so **λ = 0**. This is a selection by the stated equilibrium principle, not by conservation alone, so the C-ZERO flag does not fire.
- The residual λ(N − N) is identically 0. So H-EQ's implied present gravitating vacuum density from this sector is 0. That is more than a factor 10 below Ω_Λρ_crit, with no open input left, so label 5 applies.
- **What this shows.** Under this principle the implied vacuum density is zero, so H-EQ leaves the observed Ω_Λ unexplained. This is not a claim that the framework predicts Λ = 0 overall.
- C-REL also fails in this branch, since the only source is the uniform λN term (R2.3).
- **Label: REJECTED-EMPIRICAL**, conditional on Q-P3 = no real E.

**R4.2. Branch Q-P3 = real conserved E.**
- λ = −μ⟨e⟩_inv per site; μ is free by C-ZERO and is absorbed into the downstream 𝓘1.
- The residual per site is μ(ē₀ − ⟨e⟩_inv), where ē₀ = E/N.
- **Because E is conserved and N is fixed, ē₀, the spatial mean per site, is fixed by the preparation and never changes.** Relaxation redistributes E, so local densities change, but it cannot change the mean [EA-here]. MIX-ROUTE therefore does not enter the homogeneous residual.
- The preparation (Sub:407: "low-entropy or product boundary condition") does not fix ē₀. A product of uniform single-site marginals already has ē₀ = ⟨e⟩_inv, and other products give any value. So the residual is an adjustable constant: Rf4 (P3 fails).
- Its w is set kinematically by LAT-EXP, as in R2.1 (w = k/3 under (i); λ′g under (ii) with U), not by relaxation. So H-EQ's preregistered prediction, a sign of w + 1 fixed by the direction of relaxation, is contradicted by conservation.
- **Label: REFORMULATION** (Rf4), conditional on Q-P3 = E.

**R4.3. Combined.**
- Both branches of Q-P3 are negative, with different labels (5 and 4). The §3 ladder has no rule for combining branch labels, and its fall-through (label 11, UNDECIDED) would mask a demonstrated negative. This is reported for the S5 ruling.
- The plan's preregistered "best outcome UNDECIDED (MIX-ROUTE)" is not borne out: MIX-ROUTE drops out because of conservation.
- The pre-check (a departure per site of about 10⁻¹²² is needed) is reached only in branch R4.2, where the departure is a free preparation constant.

**D-IMP (R3, R4).**
- Silent upstream.
- The comparison with Ω_Λρ_crit in R4.1 is downstream and outside the premise ledger (PLAN §3, label 5).

### R5. §2.1 records
H-CONE-EM, H-BX, H-EP and H-BI stand as re-verified in CHECKPOINT-S3 §2. No change.

## G-BD

### B1. H-MEAS: physically selected deep law (L10)

Setting: the Main:298 update, a linear update (vii) over F_2. For a boundary site x, (Ld)_x = Σ_{z deep neighbour of x} u_z.

- **B1.0. Invariant uniform law.** Fraction ≥ ½ (C-LIN; PLAN §2.6 decided branch). **REJECTED**, unchanged.
- **B1.1. Product laws** (Sub:407's product boundary condition; Bernoulli marginals). Let K be the number of boundary sites with a deep neighbour.
  - Since each deep site has at most 6 neighbours, there is a subset of at least K/31 boundary sites with pairwise disjoint deep neighbourhoods.
  - Their components of Ld are independent sums of Bernoulli(p) variables. Each has maximal parity probability at most 1 − p_min, where p_min = min(p, 1 − p).
  - So for every (v, b) the fraction is at least 1 − (1 − p_min)^{K/31}.
  - A bound at δ = Δt/τ_BD therefore needs **p_min ≤ 1 − (1 − δ)^{31/K} ≤ (31/K)·ln(1/(1 − δ))** [EA-here]. This is necessary, at step 0, and independent of H.
  - The threshold assumes a common p across sites. With site-dependent p, the same condition holds for the minimum of min(p_x, 1 − p_x) over the chosen K/31 sites.
  - For any δ ≤ ½, it needs p_min ≤ 21.5/K.
  - At the GR cut, K ≈ 4πR² with R ≈ 3.5 × 10⁶⁰ (H-BD derive record), so K ≈ 1.5 × 10¹²², giving p_min ≲ 1.4 × 10⁻¹²¹.
  - Product laws with larger p_min: **REJECTED** (the bound fails at step 0).
  - **SUB-CAP enters here.** K is the lattice count of boundary sites with deep neighbours. If SUBSTATE-1's boundary-capacity result changes which boundary degrees of freedom couple, K changes, and the threshold with it. The threshold's force rests only on K ≫ 1.
- **B1.2. Near-deterministic product laws below the threshold** (for example a thermal product law with e^{−βe} ≤ the threshold).
  - These are not rejected by C-DIRAC when the smallness comes from a stated deep-sector temperature, rather than being chosen. No such temperature is derived here; the hidden-sector temperature on `main` is T_cl under H-count, which is 𝓘2.
  - **Open step: the pushforward condition.** Under Main:298 the deep layer reads B, so D carries an echo of B's past.
    - The site's own echo is stored in B: v′_x = u_x.
    - The lateral echo, through deep sites adjacent to several boundary sites, carries older boundary values that the current (v, b) does not store.
    - The evolved conditional laws stay concentrated only if the V×B dynamics with this deep law is Markov in (v, b) on the window. That is not established by hand here.
  - **Label: UNDECIDED** {pushforward (Markov) condition; deep-sector temperature, or law selection; SUB-CAP}.
- **B1.3. Correlated non-invariant laws.** No physically selected law is on `main`. **UNDECIDED** {law selection}.
- **Independent consequence (τ_BD–τ_B relation without H).** Not delivered: no law reaches it.
- **E3 guard.** K is a geometric count of sites, not a configuration count, and no deep law is used to bound |C_V × C_B|.
- **H-MEAS label: UNDECIDED** {pushforward; law selection; SUB-CAP}. The decided sub-branches are REJECTED: the uniform law (B1.0) and product laws above the threshold (B1.1).
- **D-IMP.** Silent. δ and K are symbolic. The numerical K at the GR cut uses the record's fixed quantities only to illustrate the threshold, and no label rests on its value.

### B2. Q-B2: consumer
- Outside U*, every clause citing H-BD is UNCONSUMED, CONE-CARRIED or EXCLUDED (H-BD derive record, Part 1; collar restatement a063286f; S8, S9 of EVIDENCE), and B1 yields no bound for any law.
- **Q-B2: negative.** The NO-CONSUMER append applies at S5.

## Label table (input to S5; no headline)

| Node | Label | Carried conditions |
|---|---|---|
| H-NULL | NO-SELECTION | — |
| H-COV, Q-R2(a) | UNDECIDED | LAT-EXP; ε calibration's time dependence (i); condition U and horizon-scale domain (ii) |
| H-COV, Q-R2(b) | NO-SELECTION | LAT-EXP (i)–(iii); (iv) not tested |
| H-COV, source | UNDECIDED (REJECTED if Q-P3 finds no real E) | Q-P3 |
| Q-H | UNDECIDED | Q-P3 (rounded); exact-rule real invariant (open, not owned) |
| H-EQ | REJECTED-EMPIRICAL (Q-P3 none) / REFORMULATION (Q-P3 = E) | Q-P3; combination rule for S5 |
| H-CONE-EM, H-BX | REJECTED (records) | — |
| H-EP, H-BI | NO-SELECTION (records) | — |
| H-MEAS | UNDECIDED (sub-branches REJECTED: uniform; product above threshold) | pushforward; law selection; SUB-CAP |
| Q-B2 | negative | — |

No label is SELECTED, SELECTED-CONDITIONAL or FIXED-UNPREDICTIVE, so the §A.31 pressure test on labels 8–10 is not triggered.

## §A.31: skepticism on favourable branches, and the productivity test

**Pressure test on favourable readings.**
- **R2.1 (ii), λ′g forced.**
  - Holds only under condition U, which is named and not derived.
  - Holds only within a horizon-scale patch. In general FRW it is approximate to O(H²r²/c²), and the static spatial slices of de Sitter are curved at that order, so a cubic lattice of fixed spacing is only approximately realizable.
  - It fixes the form, not the value.
  - Downgraded to a conditional, local statement. Not a selection.
- **B1.2, a cold product law meeting the bound at step 0.** Not accepted as a bound: the pushforward condition is open, and the lateral echo is a concrete obstruction candidate.

**Productivity test** (PLAN §3: a gem is a decided branch of the fork, a native identification for Q-H, a bound with independently fixed thickness, or an exposed hidden assumption on `main`).

| Finding | §A.31 class | Meets the frozen test? | Basis |
|---|---|---|---|
| The fork's answers: w = k/3 under (i) (dust only for k = 0); λ′g under (ii) forced by U and confined to a horizon-scale patch; λ′g under (i) needs k = −3. The algebra is standard (R2.1, Novelty); the content is its application to the site-count term and the dependence on the ε calibration | NEW (decided branches of the fork, conditional) | Yes: decided branches of the fork | R2.1 |
| H-EQ: on a fixed site set, conservation fixes the mean equilibrium residual at preparation. MIX-ROUTE is irrelevant to it, and the relaxation-signed prediction is contradicted. Both Q-P3 branches are negative | NEW (exposes a hidden assumption of the H-EQ dossier: that the mean of a conserved source can relax) | No: the assumption is in the plan's dossier, not on `main` | R4 |
| Product-law threshold for measure-form H-BD, p_min ≤ (31/K)·ln(1/(1−δ)), independent of H | NEW (a necessary condition for L10 on the selected update) | No: a necessary condition, not a bound with independently fixed thickness | B1.1 |
| N carries no thermal information; the ℤ/qℤ invariants need a non-additive lift | ELABORATING (G3-HCOUNT (a1) open; sharpened) | No | R2.0, R3 |
| Exact rule: the mod-q invariants give no real local current | ELABORATING | No | R2.0 |

- **Test result: met, through the fork finding alone.**
  - The other two NEW findings are kept with their §A.31 classes. They constrain (the threshold) or expose an assumption of the plan's dossier (H-EQ), but they do not meet the frozen test's wording.
- **Assumption-watch markers.**
  - On a fixed site set, the spatially averaged density of a conserved additive source is fixed by preparation; relaxation redistributes it but cannot change the mean. This does not cover local densities, sources exchanging with another component, or LAT-EXP (iv). It bears on any proposal that ties the mean dark-energy density to an approach to equilibrium of a single conserved source.
  - The physical form of any per-site lattice quantity under expansion depends on the time dependence of the ε calibration (w = k/3).

## Items for S5 (not decided here)

1. A combination rule for H-EQ's branch labels, which are both negative.
2. The reading of D-IMP on a kinematic H (R2).
3. The exact-rule real-invariant question, open and not owned (§A.47 item 4).
4. The departures of the plan's preregistered expectations from the findings (R2.1, R4.3).
