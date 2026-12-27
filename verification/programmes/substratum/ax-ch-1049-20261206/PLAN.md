# Lane 3 unit plan AX-CH: does the designated J-violating member reach τ → 0 without R2? (#1049, #1236)

Planning only (owner, #914 comment 7461487579). Pin: `main` at `2f8544bbd`. Successor to JET-T (#1049 comment 7464095138; branch `research/jet-t-1049-20261206`, head `d6ef72c8`), cited for definitions and Lemma 0; its unmerged proofs are support off `main` (§A.42 item 8), so this record lands only with or after JET-T's.

## 1. Goal link (§A.47)

Serves #1049 (Foundational) and #1236; owner criterion: "Derive nontrivial observer-level amplitude mixing without assuming quantum kinematics or microscopic linearity." The unit decides gap G-R for F_{2/5} and the subclass sharing its structure: whether τ(⌈ℓ√3⌉) stays bounded below without R2.

**Choice.** Candidate (b) concerns R_q, which carries MS3, so neither answer meets the criterion (JET-T plan, "Choice of successor"). Candidate (c) is open-ended while no J-violating member is known to mix; (a) either closes G-R for F_{2/5} or confines it to an identified subclass. The observation: τ is a supremum over 𝒫_smooth (EL-PLAN §2.6), which contains the axis plane waves, and on an axis plane wave every O_h-symmetric rule acts on a one-dimensional field. There F_{2/5} is, on sites weakly between their axial neighbours, the linear stencil 2y_i + (3/5)Δ₁y plus a rounding residual of at most 2/5, against the target 2y_i + (1/3)Δ₁y. Its J-violation is visible where its dynamics is linear, so the horizon question becomes a one-dimensional stability estimate.

## 2. Target

Definitions (all from EL-PLAN §§2.2–2.6 and §4, and the JET-T record): class T, R-SITE, H-ARCH, 𝒫_smooth, τ, F_{2/5}, the T_os members, RZ, F_cpw. The axis profile is g₀ = g₁ = cos(x₁) on a torus of side N = 2πℓ ∈ ℤ.

**T_ax(κ).** Members F ∈ T whose axis response is chamber-linear with bounded deviation: |F(y_−, y_i⁴, y_+) − 2y_i − κΔ₁y_i| ≤ C_F whenever y_− ≤ y_i ≤ y_+. Weighted order-statistic members F = nint(Σ_r w_r x_(r)), w ≥ 0, w_r = w_{7−r}, Σw = 2, with an odd tie-free rounding, lie in T_ax(w₁): F_{2/5} (κ = 3/5), TOS1 (κ = 1), TOS2–3 (κ = 0); RZ has κ = 1/3.

**Theorem N-AX (target).** Under H-ARCH and R-SITE, for F ∈ T_ax(κ) with κ ∈ [0, 1] and κ ≠ 1/3, there are c(κ) > 0 and p ≥ 2 such that along every family with ℓ → ∞ and A/ℓ^p → ∞, τ(⌈ℓ√3⌉) ≥ c(κ) − o(1) on the axis profile. No R2 is assumed. Strongest form: p = 2 (JET-T Theorem 6's regime). Worst-case residual bounds reach p = 3 (propagator ℓ¹ norm) or p = 5/2 (an O(√s) bound on the ℓ¹ norm of its spatial difference); p = 2 needs more.

Proof route:
1. Axis reduction and chamber identity (Lean).
2. Finite propagation speed: on a window [3s₁, π − 3s₁] in x₁ and times t ≤ s₁ℓ, the dependence cone avoids the crests.
3. Within the cone, comparison of the F-trajectory with the linear κ-scheme from the same rounded data. The difference e is driven by the residual, |r| ≤ C_F. A bootstrap keeps every site in the chamber while the spatial difference of e stays below the slope margin λ·sin(2s₁)·cos(s₁)·(1 − o(1)); it is bounded by C_F·Σ_{s ≤ t}‖∇U_s‖₁, U_s the one-dimensional κ-propagator. The ℓ¹ norm ‖U_s‖₁ alone gives |∇e| ≤ C_F t², hence p = 3; a bound ‖∇U_s‖₁ = O(√s) for κ in compact subsets of (0, 1) gives p = 5/2; at κ ∈ {0, 1}, ‖∇U_s‖₁ = 2s and the route gives p = 3 unless the residual vanishes. Any argument for p < 5/2 that uses cancellation of the rounding residuals along the trajectory is a trajectory condition, named as a hypothesis and carried into the verdict.
4. Explicit mismatch of the κ- and 1/3-schemes on cos(x₁), of order s₁²|κ − 1/3|·A on a window of positive measure.

**Lean targets (finite statements).**
- K1: for F ∈ T and a configuration constant in the transverse directions, the (xiii) step preserves transverse constancy; and the weighted order-statistic chamber identity over ℤ, with its exact residual bound.
- K2: at an axial extremum, for F ∈ T ∩ T_ax(κ), |F − 2y_i − κΔ₁y_i| ≤ C_F + 2·min(|y_+ − y_i|, |y_− − y_i|) (monotonicity and covariance, as in Lemma 0); for weighted order statistics the deviation is exactly (w₂ − w₁)·min plus the rounding residual.
- K3: nonnegativity of the one-dimensional κ-propagator for 0 ≤ κ ≤ 1, which gives ‖U_t‖₁ = t and the sharp bound C_F·t(t − 1)/2 on the accumulated residual, or a counterexample; novelty is checked first.

The propagator ℓ¹ bound and the limits are paper (no Mathlib lattice-propagator infrastructure; §A.41).

## 3. Starting point

JET-T Lemma 0 (`JetT.osc_lipschitz`), Lemma 4, Theorem 6 and Corollary (under R2), Prop. 7; EL-RESULT Theorems 5, 6, 9 (9 per step only). MEAN-DEFECT-LEAN (#1049 comment 7464095499) concerns R_q and is not used. The per-step chamber identity for the T_os members, with TOS1 the exact one-dimensional integer wave on chamber sites, is in EL Theorem 9's proof; K1 extends it to weighted order statistics with rounding. No horizon argument from it was found in `verification/programmes/substratum/` or the lane branches. For TOS1–3 the residual is zero, so their horizon negative needs only finite propagation speed; the bootstrap is needed only for members with a nonzero residual, F_{2/5} among them.

## 4. Controls (run first; a failure voids every verdict)

- KA-RZ (κ = 1/3): the route gives no lower bound (EL Theorem 6: τ → 0).
- KA-TOS1 (κ = 1, no rounding): on the window and for t ≤ s₁ℓ the chamber dynamics is exact one-dimensional d'Alembert (EL Theorem 9's identity); its exact window values must equal step 4's mismatch with zero residual. It tests step 4 only.
- KA-RZ-E (step 3): for RZ (κ = 1/3, residual at most 1/3), the exact error against the 1/3-scheme and its spatial difference must lie within step 3's bounds.
- CC-G13 (countercontrol): G₁₃ = nint((x_(1) + 2x_(2) + 2x_(5) + x_(6))/3) is in T, has axial κ = 1/3 with residual at most 1/3 and nonzero deviation at axial extrema, and differs from RZ off the axis; a bound that fires on it voids the method. F_cpw is not an independent countercontrol on this class: G₁ vanishes on axis configurations, so F_cpw coincides there with RZ.
- C-EX: K1's chamber identity, checked exhaustively in exact arithmetic for F_{2/5} on [−6, 6]³ axial triples, including ties.

## 5. Hypotheses (each with three-level support)

No premise is added or weakened. No posit-ledger item changes, and §A.50 items 2 and 6 are not triggered.

- **H-ARCH.** Physical property: the observed amplitude range lies far inside the alphabet (integers, no wrap-around). Mathematical: consistent. Physical: provisional (EL-PLAN §3). Empirical: none. Adopting it would face the Layer-0 test; not proposed.
- **H-WIN, H-READ** (EL-PLAN §3). Physical property: a local site-amplitude readout within the window. Mathematical: consistent. Physical: H-READ's source not passed (A1-08). Empirical: none.
- The supremum reading of τ (EL-PLAN §2.6) is a definition; its adequacy is §10's risk.

## 6. Decision rule (preregistered)

Verdict text is generated from the proofs and the control table. Kernel verdicts are read from the build exit status and `#print axioms` (within propext, Classical.choice, Quot.sound; no sorry, admit or native_decide).

- **N-AX(2):** proved with p = 2. Establishes: G-R closes negatively for F_{2/5} and T_ax(κ ≠ 1/3); KA-TOS holds at the horizon without R2. Residual G-R: members of T outside T_ax(κ ≠ 1/3), including those with axial κ = 1/3 (F_cpw, which equals RZ on axis configurations) and those whose axis response is not chamber-linear with bounded deviation. N-AX(2) is claimed only if the proof uses no property of the rounding residuals beyond |r| ≤ C_F, or names the property it uses as a hypothesis. Nothing for those members, non-axis profiles or rules outside T.
- **N-AX(p > 2):** proved only along A/ℓ^p → ∞. The window ℓ² ≪ A ≲ ℓ^p is named as the remaining gap.
- **Route refuted:** the chamber identity fails (C-EX), or the exact simulation of §7 contradicts the bootstrap. The failing step is recorded as a finding; G-R stays open.
- **P-EM indication:** along A = ⌈ℓ³⌉, the simulated τ for F_{2/5} decreases at every step in N and its value at N = 4096 is below half its value at N = 256. Finite-instance evidence only, not P-EM.
- **Undecided:** none of the above closes within the stop conditions.

## 7. Method and the first cheap check

**First cheap check (no execution beyond exact arithmetic):** K1 together with C-EX, plus the exact window values for KA-TOS1. Failure refutes the route at once. An independent reviewer has run the chamber check and an exploratory version of Step 2 (N ≤ 2048); the results are reported in the review, are not evidence for the verdict, and Step 2 is rerun under the writer's own trail if approved. Literature step: Lax–Richtmyer equivalence; Strang (Numer. Math. 6, 1964) on nonlinear schemes about smooth solutions; Henrici on round-off propagation (statistical versus worst-case growth). Godunov's order barrier and monotone-scheme consistency do not apply: the (xiii) step is not monotone in y(t − 1) and the target is not a conservation law.

**Step 2 (needs explicit owner approval, reserved by JET-T).** An exact integer simulation on the axis profile, reduced to one dimension:
- members F_{2/5}, TOS1 and RZ;
- N ∈ {256, 512, …, 4096}, with A = ⌈ℓ^{5/2}⌉ and A = ⌈ℓ³⌉, and T = ⌈ℓ√3⌉;
- the target trajectory in floating point, with a stated error bound.

It records τ, the fraction of window sites leaving the chamber, and RMS osc e/μ (R2). It is a control on the bootstrap, not a verdict.

**Step 3.** K2 and K3 in Lean; the propagator bound and the theorem on paper. Then the §A.31 adversarial pass.

**Stops:** a failed control; a contradiction with §3; a needed new premise; a computation beyond §8; two writer sessions without a verdict; any step outside authorization.

## 8. Resources

- One designated writer and one independent non-author reviewer.
- One Lean module (200–350 lines), compiled as one file against the prebuilt Mathlib, as for JET-T; otherwise ordinary CI.
- Simulation: standard-library Python, at most 4 × 10⁷ site updates (minutes), local.
- No dispatch, merge, manuscript or posit-ledger change.

Readiness: blocked: owner execution authorization (with Step 2) and writer designation.

## 9. Scope

Class T on axis profiles, R-SITE, H-ARCH. A negative excludes only the stated subclass; nothing bears on complex structure (#1217) or the Born law (#1059).

## 10. The assumption most likely wrong

That the worst-case route reaches p = 2. It reaches p = 3 from the propagator's ℓ¹ norm and p = 5/2 if ‖∇U_s‖₁ = O(√s) is proved; closing ℓ² ≪ A ≲ ℓ^{5/2} needs cancellation of the rounding residuals along the trajectory, a trajectory condition that must be named as R2 is. The reading of τ is not a risk for G-R: τ is a supremum over 𝒫_smooth (EL-PLAN §2.6), so one admissible profile family on which τ stays bounded below refutes τ → 0 for that member; typical profiles are a different question.

Second: on the axis class, N-AX is in substance stability of a wrongly-coefficiented linear scheme under bounded forcing; its new content is the rounding residual and the extremum sites.

Third (§A.31): JET-T took F_{2/5} as a representative J-violator. If N-AX(2) holds, G-R's content lies with members whose violation is invisible on plane waves, and the successor question is the members of T outside T_ax(κ ≠ 1/3), F_cpw among them.
