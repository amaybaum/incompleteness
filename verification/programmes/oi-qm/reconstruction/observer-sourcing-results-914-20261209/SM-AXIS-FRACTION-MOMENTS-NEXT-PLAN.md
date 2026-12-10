# Axis-fraction moments: what the corpus's 1/d normalizations fix, and what the flavour closure object contains

**Lane.** Standard Model flavour normalization (#1293 U-4; related #1066, #1217 not planned here).
**Accountable Issue.** #1293 (U-4, F-26). Assumption-watch propagation to U-5 (F-27) only as a recorded marker.
**Authorization state.** #1293's planning block reads `Authorization: not authorized`; this is a plan for owner decision, not a start. Execution needs both a recorded owner authorization and, because #1293 is Supporting (provisional), a recorded owner reason under §A.47 item 2. #1066 execution is reserved and is not touched. #1217 units A and C have designated writers; nothing here writes their branches or questions.

**Goal link (§A.47).** Item served: #1293 U-4, the 1/d amplitude normalization shared by the θ₀ = C₂/d², Wolfenstein A, sin²θ₁₃ and m_u/m_d cluster (`papers/SM.md` §7.2, lines 979–985 at `origin/main` `38e84603`). What the work decides for it:
- whether the 1/d normalizations the corpus fixes by symmetry are all one first-moment (cubic-singlet, A₁) identity of the per-axis coefficients;
- whether the closure object behind "N = w² = 1/9" carries any datum other than that identity.

It does not decide the correct splitting normalization. The link does not anticipate either outcome.

## 1. Question

Let G(y) be the normalized log-determinant of a free, cubic-symmetric lattice operator, as a function of the per-axis one-link hopping coefficients y_a = 1 + s_a (a = 1..d), on the fixed active set as m ↓ 0. Its gradient gives the per-axis weight w_a. Its Hessian H_ab is the linear response of w_a to a hopping modulation. Under the cubic group, ℝ^d (the axis permutation representation) = A₁ ⊕ E, so H decomposes into two scalars: λ_A₁, its eigenvalue on **1**, and λ_E, the scalar of PHP with P = I − **11**ᵀ/d.

**Decidable question (decision content: Nodes 1, 1b, 5).**
- **(a)** Are the three corpus 1/d normalizations each the same first-moment identity of the per-axis coefficients, and so A₁ data only? The three are:
  - (i) w = 1/d (SM §7.2);
  - (ii) the composite Hessian's eigenvalue −1/d along **1** (the preserved result's common-rescaling control);
  - (iii) the gapless condition αd = 1 (SM §4.1).
- **(b)** Does the closure object of SM §7.2 contain any E or T₂ (cubic-breaking) data? That object is V̂_a(D̂†D̂)⁻¹V̂_a = (sin²k_a/D)·𝟙₈, from which N = w² is built (`papers/oi_lattice_code/fermion/n_ratio_pt.py`, about lines 150–170).

**Reported without a verdict (Nodes 2, 4).**
- The closed form of λ_E as a second moment of the axis-fraction distribution.
- Whether emergent isotropy (an independently motivated symmetry) fixes λ_E in the infrared, separately in each source convention.

**Explicitly open, not decided here.** The bridge from the axis-source E coefficient to mass splittings. The sources s_a span A₁ ⊕ E. The mass-splitting operator space of SM §7.2 is Sym²(T₁) = A₁ ⊕ E ⊕ T₂. SM's construction puts the anisotropy into C₂(T₁) and uses 1/d as a bandwidth normalization. A symmetric (A₁) propagator weight multiplying an anisotropic amplitude² is the ordinary perturbation-theory structure, and is not by itself a defect. No result of this unit says what the splitting normalization should be.

**Why this is the next question.** The preserved counterexample (branch `preserve/gravity-flavour-neutrino-873-1293-20261210`, `SM-COMPOSITE-NORMALIZATION-NEXT-RESULT.md`) found traceless coefficients −1/42 (n = 3) and 19/540 (n = 4), against w = 1/3 and 1/4, in one channel on one torus. On its own it invites a search over further composite channels, which would be the adjustable-variant pattern §A.29 rejects. Classifying what kind of identity each 1/d is answers the mechanism question at once for the whole cluster sharing the normalization (B-SM-FLAV-8 and B-SM-FLAV-9 in `verification/programmes/oi-qm/reconstruction/drafts/unified-ledger-20261114/LEDGER-r9.md`, lines 282–283). It needs no channel shopping.

## 2. Prior results, recorded status, and what is ruled out

| Result | Path (`origin/main` unless stated) | Bearing |
| --- | --- | --- |
| One-body weight w = 1/d, prefactor 1, substrate-eigenvalue reading; matrix-element readings vanish identically | `papers/SM.md` §7.2 (979–985); `papers/oi_lattice_code/fermion/n_ratio_pt.py` (~150–170) | Input to Node 5 |
| Exact eightfold corner degeneracy of the single-quark two-point function | `papers/oi_lattice_code/fermion/shift_identity_check.py` | Any splitting observable is composite |
| Free composite Hessian counterexample, −1/42 and 19/540 | preserve branch (at `5cbbb949`), `…/observer-sourcing-results-914-20261209/SM-COMPOSITE-NORMALIZATION-NEXT-{PLAN,RESULT,RESULT-REVIEW}.md`; owner retrospective acceptance in `GRAVITY-FLAVOUR-NEUTRINO-PRESERVATION.md` (#914 comment 7576789758) | Not reopened. Reused as control C1 |
| Perturbative taste breaking gives A² ≈ 0.34 against C₂ = 2 | `book/ch19-open-problems.md` §19.3.1; LEDGER-r9 B-SM-FLAV-2 | Route closed (NEG). Not reopened |
| Superoperator dressing, λ_E/λ_A₁ ≈ 0.22–0.24 | `papers/SM.md` §7.2 (992) | A different kernel. Not a target |
| Time-direction discriminator, 1/9 vs 1/16 | `papers/SM.md` §7.2 (986–988) | The substrate criterion stays a posit (P3). The plan works at n = 3 |
| Complex structure J on the real lift | `verification/programmes/oi-qm/reconstruction/complex-carrier-20261126/REPORT-r2.md` | Gauge-carrier lane covered and staffed. Not planned |

**Recorded status (record finding only; not new, and not an outcome of this unit).**
- The SM §7.2 normalization gap is already recorded as open: LEDGER-r9 B-SM-FLAV-9 (line 283, "selected by match"; the 1/d derivation UO), F-26 (line 1099), U-4 (line 1174), and #1293 U-4.
- `papers/SM.md` line 980 states both that the 1/d ground "is argued rather than proved from the Yukawa structure" and, in the same paragraph, that "the magnitude normalization is derived".
- Under the substrate-eigenvalue reading, w = 1/d is the sum rule, so the closure computation cannot return anything but 1/9 at d = 3. The 1/9-versus-1/16 hinge is carried entirely by the posit P3.
- #1293's obligations table and LEDGER-r9 quote SM:944, "A first-principles derivation … remains an open task". That phrase no longer appears in `papers/SM.md` at `origin/main`, which says "derived". The quote in the Issue and the ledger is stale. This is a §A.25 consistency item for the owner, and this unit makes no write on it.

**Ruled out:**
- further free composite channels chosen after the fact;
- any new N formula built from λ_E (stop (b));
- inferring the correct splitting normalization from λ_E;
- the 4-direction loop;
- the perturbative A² route;
- the collision-routing and scale-dependent studies.

## 3. Inputs and premises (no new premise adopted)

| ID | Premise | Status | Source |
| --- | --- | --- | --- |
| P1 | Free staggered operator on an even torus with identity links, D(s) = m + Σ_a (1+s_a)K_a; distinct K_a anticommute; K_a² = −u_a with u_a = sin²q_a | justified (mathematical model); its physical carrier role is conditional (H-link, #1066) | SM §4.2; preserved result, "Signed Hessian" |
| P2 | Nearest-neighbour centre-free isotropic linear rule; symbol cos ω = α Σ_j cos k_j; observer-level normalization α = 1/d; per-axis symbol u_a = sin²(q_a/2) | form justified (SM §4.1 Lemma); α = 1/d observer-level; the map φ → L_obs is open | SM §4.1 (224–232) |
| P3 | Substrate criterion: spectral quantities are computed at the d = 3 instantaneous substrate | posited (conditional) | SM §7.2 (988) |
| P4 | Source convention: s_a multiplies the one-link hopping coefficient of the operator whose determinant defines the comparison law (staggered first-order D, half-log of D†D; wave-rule second-order operator, full log); per active mode and internal component | fixed in advance (inherited from the accepted prior plan) | prior plan, "Frozen channel and normalization" |
| P5 | Free determinant as the declared comparison law, not a native measure | posited as comparator; the native measure/observable map is open | SM §4.1 (326–330); prior result scope |
| P6 | Cubic symmetry forbids quadratic anisotropy, so the O(k²) symbol is isotropic | justified: Corollary 1a (SM §4.1, line 258); wave-rule expansion at line 230 | SM §4.1 |

Recursive embedded observation, Wolpert-type inference limits, Barandes indivisibility and the OI readback/P-indivisibility results are not invoked: the question sits at the free-operator level, upstream of the observer interface. **Physical measurement sourcing remains NOT PASSED.**

## 4. Method (depth-first, §A.31 nodes; each closed by an explicit check)

**Node 1 — Euler identity (paper; decision content).** Take a dispersion that is homogeneous of degree one in y after the P4 normalization, so G(λy) = G(y) + log λ on the active set at m = 0.
- Derive Σ_a w_a = 1 and H·**1** = −w (as a vector), so λ_A₁ = −w = −1/d.
- Derive the explicit O(m²) corrections at m > 0: Σ_a w_a = 1 − m²⟨1/M⟩, and the corresponding term in H·**1**.
- Do this for both conventions.
- Check against the preserved result: H_aa + 2H_ab = −8/63 − 13/63 = −1/3.

Verdict at the node: instances (i) and (ii) are, or are not, the degree-one Euler identity.

**Node 1b — Gapless condition (paper; decision content).** Write the symbol with per-axis couplings α_a: a(k) = 2Σ_a α_a cos k_a. Determine whether the gapless condition a(0) = 2 is the same first-moment identity: a condition on the trace Σ_a α_a alone, invariant under every traceless change of (α_a), with α_a = 1/d by cubic symmetry. Determine also whether it fixes anything in the E channel of the couplings.

Verdict: instance (iii) is, or is not, the A₁ first-moment identity in the same sense as (i)–(ii). If it is not the same kind, (iii) is dropped from the classification and the difference is stated.

**Node 2 — E-channel closed form (paper; reported).** Derive λ_E for both conventions:
- linear: λ_E = −½⟨(u_a − u_b)²/M²⟩;
- squared: λ_E = w − ⟨(u_a − u_b)²/M²⟩.

At m ↓ 0 these are second moments of the axis-fraction distribution f_a = u_a/S. Check: staggered L = 4 gives 1/3 − 5/14 = −1/42.

**Node 3 — Confirmatory exact control of Nodes 1–2 (computation; not verdict-bearing).** Evaluate w, λ_A₁ and λ_E exactly, with rational arithmetic, at d = n = 3 and m ↓ 0 on the fixed active set, for:
- staggered, u = sin²q, on L ∈ {4, 6, 12};
- wave rule, u = sin²(q/2), on L ∈ {4, 6}.

The script checks that the Node 1 and Node 2 closed forms reproduce every entry exactly.

The families overlap. sin²(2πk/2L) = sin²(πk/L), so staggered on side 2L samples the same u-distribution as the wave rule on side L. Staggered L = 12 and wave rule L = 6 differ only by convention, related by the C3 transform. Staggered L = 4 and wave rule L = 2 would likewise coincide. Such pairs are not counted as independent evidence of family dependence. Variation of λ_E across these entries follows from Node 2 and is recorded as a consequence, not as a finding.

**Node 4 — Emergent isotropy in the infrared (paper; reported).** Restrict the averages to an IR shell |q| < ε, ε → 0. There, by P6, f_a is distributed as the uniform direction on S^{d−1} for every cubic dispersion. Derive λ_E^IR exactly from sphere moments, separately per convention. The values expected from the sphere moments ⟨f_a²⟩ = 1/5 and ⟨f_a f_b⟩ = 1/15 at d = 3 are:
- 1/15 for staggered (squared, half-log);
- −2/15 for the wave rule (linear, full log).

These are to be re-derived in execution. Check numerically (diagnostic only) that each family's shell values approach its own convention's value. As a cross-check, map the staggered result through C3 into the linear functional form and confirm that it then meets the wave-rule value. The node's report is "IR isotropy fixes λ_E within each convention: yes/no, values". It is not mapped onto N or θ₀.

**Node 5 — Content of the closure object (paper reading; decision content; own verdict).** From the corner algebra and the identity check in `n_ratio_pt.py`, V̂_a(1/D)V̂_a = (sin²k_a/D)·𝟙₈, determine:
- whether that object, and N = w² built from it, contain any E or T₂ component of a cubic-breaking response, or only the A₁ first moment w;
- whether w = 1/d there is the Node 1 sum-rule identity.

Verdict scope: the content of that object only. It is not a verdict on the correctness of SM's normalization, which needs the open bridge of §1.

**Node 6 — Classification (paper).** State in result-file voice:
- which of (i)–(iii) are the A₁ first-moment identity;
- Node 5's verdict;
- the reported Node 2 and Node 4 facts.

Also state, as open, the inputs any argument would need to connect the axis-source E coefficient, or the A₁ weight, to Sym²(T₁) splittings. Nothing is adopted.

## 5. Preregistered decision rule

Fixed before any computation. Each verdict is generated from derivations and controls. Floating point is diagnostic only.

**Verdict A (Nodes 1, 1b).**
- POSITIVE (shared identity): (i), (ii) and (iii) are each derived as the trace / degree-one Euler identity of the per-axis coefficients, with no E-channel content, and C1, C2 and C4 pass.
- PARTIAL: (i) and (ii) are derived but (iii) is shown to be of a different kind. The difference is stated and (iii) is dropped.
- UNDECIDED: a derivation is not closed within budget. The gap is recorded.

**Verdict B (Node 5), scoped to the closure object.**
- A₁-ONLY: the object is exactly proportional to 𝟙₈ on the corner space and N = w² uses only w, with w = 1/d the sum rule.
- NOT A₁-ONLY: some E or T₂ component enters. Identify it.
- UNDECIDED: the corner algebra cannot be closed from the cited sources.

Neither outcome of Verdict B is a verdict on SM §7.2's normalization. A₁-ONLY confirms the already recorded open status (B-SM-FLAV-9, F-26, U-4) at the level of the closure object's content. It establishes no defect beyond that.

**Reported facts (no verdict).** The Node 2 closed form, as confirmed by Node 3. Node 4: "IR isotropy fixes λ_E within each convention", with the two exact values.

**Void.** Any failing control in C1–C4 or C7 voids the verdict whose derivation it checks. C6 failing voids only the Node 4 report.

## 6. Controls

| Control | Type | Pass criterion | Checks |
| --- | --- | --- | --- |
| C1 Reproduction | independent replay of the accepted result | staggered L = 4, n = 3: H_aa = −8/63, H_ab = −13/126, PHP scalar −1/42 exactly | the script and the Node 2 form |
| C2 Euler | exact identity, proved in Node 1 | λ_A₁ = −w exactly at m ↓ 0 in every Node 3 entry | the script, not the verdict |
| C3 Reparameterization | exact identity, proved in Node 2 | with c = y², H_y = 4H_c + 2·diag(∂_c G); C2 holds in both parameterizations | the script, and the cross-convention map of Node 4 |
| C4 Cubic equivariance | symmetry | all H_aa equal and all H_ab (a ≠ b) equal, exactly | all |
| C5 Degenerate comparator | constructed point-mass fraction distribution | G = log Σ_a y_a gives λ_E = 0 and λ_A₁ = −1/d | the method can return a forced E value |
| C6 IR isotropy, per convention | independent symmetry | each family's shell values approach its own convention's sphere-moment value (1/15 squared, −2/15 linear, as re-derived); after the C3 map, staggered meets the wave rule | Node 4 only; a positive control that a symmetry-forced E value is detected |
| C7 Active-set limit | exactness | positive-m values converge to the m ↓ 0 rationals with the derived O(m²) terms | Nodes 1–3 |

**Invariant → checkpoint (§A.41).**

| Invariant asserted | Checkpoint |
| --- | --- |
| Source convention P4 and family list fixed before results | plan SHA-256 recorded in the result header; reviewer compares the Node 3 list line by line |
| Exact arithmetic for all reported values | the script uses `fractions.Fraction` only; C1 matches exactly |
| Script implements the Node 1–2 identities (checks the script, not the verdict) | C2, C3 per row |
| Cubic symmetry of each response | C4 per row |
| Overlapping family pairs not counted as independent | result table marks the staggered-2L / wave-rule-L pairs; reviewer check |
| Verdict B scoped to the closure object; no inference to the correct splitting normalization | reviewer checks the §5 and §7 wording; the result contains no N formula built from λ_E |
| Controls precede interpretation | the result orders C1–C7 before the verdicts; verdict text generated from the table |
| No manuscript, ledger or Issue write | the executor's change set is limited to the §10 paths |

## 7. Scope and stops

**Verdict A POSITIVE would establish** that the three corpus 1/d's are one first-moment (A₁) identity of the per-axis coefficients, holding for the free cubic-symmetric operators named. It would not establish anything about the E channel or Sym²(T₁) splittings, the interacting or native measure, or any manuscript status.

**Verdict B A₁-ONLY would establish** that the SM §7.2 closure object contains only the sum-rule weight. This sharpens the already recorded open status. It would not establish that the SM normalization is wrong, or that the splitting normalization is the axis-source E coefficient. That bridge stays open.

**Node 4** shows at most that emergent isotropy fixes an IR E coefficient within a convention. It does not identify that coefficient with the spectral quantity that P3 assigns to θ₀.

**Stops.**
- (a) A control fails: stop and report the voided verdict per §5.
- (b) The executor constructs a normalization formula from λ_E, λ_A₁ or λ_E^IR to compare with 2/9, 1/9 or 1/16: stop. That is a separate plan under §A.29's Layer-0 test.
- (c) The question needs the native measure, an interaction, or the E ↔ Sym²(T₁) bridge: stop at the first missing link.
- (d) The time cap is reached: record the node reached and the gap.
- (e) No commit, push, Issue/PR write or workflow dispatch occurs without separate authorization.

## 8. Budget

- **Executor:** 75 minutes of paper work, weighted to the decision content:
  - Nodes 1 and 1b: 30 minutes;
  - Node 5: 20 minutes;
  - Nodes 2 and 4: 15 minutes;
  - Node 6: 10 minutes.
- **Compute:** one bounded deterministic script, at most 120 lines, exact `Fraction` arithmetic, at most 2 CPU-minutes locally (largest case L = 12, n = 3: 1728 modes). It runs Node 3 and controls C1–C5 and C7. This is §A.40 local smoke class, with no CI dispatch.
- **Reviewers:** a plan review before execution; one independent non-author result review, checking C1–C7, the Node 1/1b/5 derivations and the §5/§7 scope.

## 9. Main risks

- The decision content is a classification. It is likely to confirm, at mechanism level, a status that is already recorded as open. The new content is the exact identification of which data each 1/d carries, and the per-convention IR result. A large status change is not expected, and the plan does not seek one.
- Convention dependence of λ_E could be misread as physics. C3 and the per-convention C6 guard against this.
- There may be pressure to read Verdict B as a defect in SM §7.2, or to map λ_E^IR onto θ₀. The §5 scope and stops (b) and (c) forbid both.

## 10. Deliverables

The records go with the predecessor record family (§A.36), in `verification/programmes/oi-qm/reconstruction/observer-sourcing-results-914-20261209/`, once that family's preservation lands. Otherwise they go in a new `verification/programmes/sm-flavour/u4-axis-fraction-moments-1293/`.

- `SM-AXIS-FRACTION-MOMENTS-NEXT-PLAN.md` (this plan, frozen with its SHA-256) and `…-PLAN-REVIEW.md`;
- `SM-AXIS-FRACTION-MOMENTS-NEXT-RESULT.md`: Nodes 1–6, the control table, Verdicts A and B generated from the table, and the scope;
- `check_axis_fraction_moments.py`: the exact script, with its recipe and expected rationals stated in the result (§A.42 item 1);
- `SM-AXIS-FRACTION-MOMENTS-NEXT-RESULT-REVIEW.md`.

**Physical measurement sourcing remains NOT PASSED.**

## Revision 1 (response to the independent plan review, `sm-flavour-REVIEW.md`, ACCEPT WITH REQUIRED CHANGES)

| Finding | Change |
| --- | --- |
| B1 (C6 fails by construction) | Node 4 states λ_E^IR per convention: 1/15 for staggered squared/half-log and −2/15 for linear/full-log, to be re-derived. C6 compares each family with its own convention's value, and staggered with the wave rule only after the C3 map. A C6 failure voids only the Node 4 report. |
| B2 (non-sequitur to SM §7.2; unestablished bridge) | Node 5 has its own Verdict B, scoped to the closure object's content. The NEGATIVE-to-SM-defect inference is deleted. The bridge from the axis-source E coefficient (A₁ ⊕ E) to Sym²(T₁) = A₁ ⊕ E ⊕ T₂ splittings is stated as open in §1 and §7 and in stop (c). §5 states that neither Verdict B outcome is a verdict on SM's normalization. |
| B3 (verdict decided by Node 2) | Node 3 is now a confirmatory exact control of the Node 1–2 closed forms, not verdict-bearing. The decision content is Verdict A (Nodes 1, 1b) and Verdict B (Node 5). The budget moves to Nodes 1/1b (30 min) and Node 5 (20 min). |
| N1 (status already recorded; stale quote) | §2 "Recorded status" cites B-SM-FLAV-9, F-26, U-4 and #1293. It notes the SM:980 internal tension and the fact that the closure cannot return anything but 1/9 under P3. It records that the SM:944 quote in #1293 and LEDGER-r9 is stale, as a record finding only, with no write. |
| N2 (family overlap) | Node 3 states that staggered on side 2L coincides with the wave rule on side L. Overlapping pairs are not counted as independent, and an invariant row checks this. |
| N3 (αd = 1 had no node) | Node 1b is added. It derives whether the gapless condition is the same A₁ trace identity; if not, (iii) is dropped (Verdict A PARTIAL). |
| N4 (citations) | `n_ratio_pt.py` is now cited at about lines 150–170. P6 cites Corollary 1a (SM line 258), with line 230 as the wave-rule expansion. |
| N5 (invariant table) | The P4 chronology checkpoint is the plan SHA only. C2 and C3 are labelled as script checks of identities proved on paper, not verdict checks. |
| N6 (authorization) | The header states that execution needs both a recorded owner authorization and a §A.47 item 2 owner reason. |
| N7 (C5 constructed) | C5 is labelled a constructed point-mass comparator. Corrected C6 is the main positive control. |
