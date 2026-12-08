# Lane 3 unit plan: JET-T, is linearity at the observer's amplitude scale necessary for observer-level wave mixing in class T?

Planning only (owner, #914 comment 7461487579); nothing executed, adopted or authorized. Pin: `main` at `2f8544bb`. Successor to BLOCK-TYP (record on branch `research/block-typ-1049-20261206`, `verification/programmes/substratum/block-typ-1049-20261206/RESULT.md`, cited as provenance only).

**Choice of successor.** Gap G1 for R_q (BLOCK-TYP) is set aside: R_q carries MS3, so neither answer meets the lane criterion, and a positive would rest on an H-DITHER-type law with no physical support (EL-Q4-RESULT §5.1).

## 1. Goal link (§A.47)

Serves #1049 (Foundational), comment 7306540086 ("whether linearity of the observable dynamics can be derived from nonlinear substratum dynamics"), and #1236 (TUNE-1, paused, comment 6873565446). Owner criterion: "Derive nontrivial observer-level amplitude mixing without assuming quantum kinematics or microscopic linearity." For the motivated class T under smooth local readouts, the unit decides one of two things. Either it identifies the property of the rule that observer-level linear mixing requires, as a necessary condition, or it exhibits a rule that lacks linearity at the observer's amplitude scale and still produces that mixing. No outcome is expected.

## 2. Question

Objects (all at `main`): the (xiii) update form (`papers/Main.md`:750, item (xiii); kernel `ruleDynamics`, `OIBridge/SecondOrderDrive.lean`:339). Class T (`EL-PLAN.md` §4, line 188): integer maps F of the six neighbour values with (i) F(x + c·1) = F(x) + 2c, (ii) monotone, (iii) odd, (iv) O_h-symmetric. By (i), the deviation update is y(t+1) = F(d) − y(t−1) + 2y_i, where d is the vector of neighbour differences. Readouts R-SITE and R-BLOCK(b), the target set 𝒯, 𝒫_smooth, and τ(T) (RMS) and η (sup) are taken from EL-PLAN §§2.2–2.6 (lines 87–131). V_− = {(a, −a)} ⊂ ℝ⁶ is the set of pure-gradient neighbour configurations. Deviation profile: ε_F(s) = sup_{|d|_∞ ≤ s} |F(d) − Σd/3|.

Conditions on F, defined here and not assumed:
- **AL** (asymptotic linearity): ε_F(s) = o(s).
- **BD** (bounded deviation): ε_F bounded.
- **J** (gradient-independent stiffness), along a family (A_n, ℓ_n) with λ_n = A_n/ℓ_n and μ_n = A_n/ℓ_n² → ∞: [F(round(λ_n a ⊕ −λ_n a + μ_n b ⊕ μ_n b)) − (2/3)μ_nΣb_j]/μ_n → 0 for almost every a with |a|_∞ ≤ 1, uniformly in |b|_∞ ≤ 1. Every F in T vanishes on V_− (oddness with the reflection in O_h), so J concerns only the response along V_+ = {(b, b)} at points of V_−.

**Target (Θ).** Under H-ARCH, for F ∈ T, along families with A/ℓ² → ∞ (the regime of Theorem 6; at bounded A/ℓ² the floor of Lemma 2 dominates), with readouts R-SITE or R-BLOCK(b) with b²/ℓ → 0:
- (Θ⇒) τ(⌈ℓ√3⌉) → 0 on 𝒫_smooth along a family with ℓ → ∞ implies J; η → 0 implies AL along the scales μ_n.
- (Θ⇐) which of BD, AL and J give τ → 0. BD implies AL and J; AL bounds the deviation only to o(λ), not o(μ), so AL alone is not expected to suffice; the order between AL and J is settled in Step 3.

The two directions are separate obligations (§A.34).

## 3. Starting point (settled, not repeated)

- EL-RESULT: Theorem 1, exact site laws force integer-affine rules. Lemma 2 (line 51), δ_abs ≥ 1/3. Lemma 3 (line 57), the Duhamel bound, which with BD gives (Θ⇐) under BD at once, as Theorem 6 (line 74) does for RZ. Q2-D (line 85), whose (⇒) is near-definitional on visited states. Theorem 9 (line 91), the three T_os members fail on axis plane waves. Q5b (§9.2).
- BLOCK-TYP (provenance): corollary (Q), per-step block laws need q_n → ∞ for every rule. So every asymptotic statement here is necessarily under H-ARCH or an alphabet family.
- No class-wide characterization was found in the EL, A5-FEAS, A5-PHYS or BLOCK-TYP records or in `papers/`.

## 4. Preserved results (controls)

EL-RESULT Theorems 1, 5, 6, 9, Lemmas 2–4, P7; BLOCK-TYP (Q) and Theorem 3; PC-1 to PC-3, KA-1, NC-1 to NC-3, SC-1 (EL-PLAN §6, line 385). A contradiction is a stop.

## 5. Hypotheses (no premise added or weakened; no ledger item changes)

- **H-WIN, H-READ** (EL-PLAN §3), unchanged; H-READ's physical source has not passed (A1-08).
- **H-ARCH** (EL-PLAN §3), provisional. It alters the alphabet, so the Layer-0 test would apply to any proposal to adopt it. This unit proposes none. §A.50 items 2 and 6 are not triggered.
- **J**, only if a positive needs it as a premise. Physical property: the lattice's response to curvature is the same at every local gradient (no strain-dependent stiffness). Mathematical form: §2. Support: mathematical, consistent (RZ satisfies it); physical, none known; empirical, none. Isotropy of plane-wave speed (Main ledger (vi), E4) does not imply it (C-PW below).

## 6. Decision rule (preregistered)

- **N (necessity):** (Θ⇒) is proved at the horizon, not only at t = 1, for all of T. Some members of T violate J (T_os by Theorem 9, and any further member Step 1 finds). Establishes: under the stated readouts, H-ARCH, H-WIN and smooth preparations, observer-level linear mixing requires the rule's response at the amplitude scale to equal the linear map Σ/3 along V_−, and (i)–(iv) do not supply this. If the sup form also proves AL, that is stated. Does not establish: anything for rough or typical microstates, R-MEAN, multi-component rules, rules outside T, or fixed q.
- **P-TAN:** a member satisfying J but not AL is proved to have τ → 0. This is mixing from a rule that is nonlinear even asymptotically, conditional on J. J is the linear response on smooth visited states, so (Θ⇐) under J is EL Q2-D (⇐) plus the bootstrap of Step 3, which is the new content. P-TAN meets the criterion only if J gains physical support.
- **P-EM:** a member violating J is proved to have τ → 0. This refutes (Θ⇒) and is emergence within the scope above.
- **Undecided:** necessity holds only per step (η), which Step 1 already gives, or only for a subclass. The gap is named.

**Controls**, applied to every verdict:
- KA-RZ: RZ must come out positive (Theorem 6).
- KA-TOS: the T_os members must come out negative at the horizon.
- C-SCALE: the member F_{2/5}(x) = nearest integer to (Σx + 2x_(1) + 2x_(6))/5, which lies in T and has no rounding ties, must fail in the sup and per-step forms: at a = (1, 0.3, 0.2), b = e_1 its response is (6/5)μ against (2/3)μ. It is also the designated J-violating test member of Step 2.
- **C-PW, which can void a favourable outcome:** a positive must hold for a superposition of two plane waves in non-parallel directions that no symmetry relates. A positive shown only on plane waves or on profiles of fixed gradient direction is void. If T contains a member whose plane-wave speeds are isotropic while its coefficients depend on direction (Step 2 checks), its verdict on the C-PW superposition is derived and reported; a positive for it is P-EM, not a control failure.
- **C-ATTR, which can void P-EM:** evaluate F − Σ/3 on the configurations its trajectories visit, weighted as the readout weights sites. If F agrees with Σ/3 there to the order the proof uses, the verdict is reclassified as P-TAN or as linearity on the visited set; a J violation confined to a vanishing fraction of sites (a null set of gradient directions, or |∇u| ≲ μ near extrema) does not count as one.

Verdict lines come from the proofs, each carrying its hypotheses.

## 7. Method

Lean is used here as a discovery instrument where a finite statement can expose hypotheses or generalize (owner direction, #914 comment 7463209684). The analytic core (lattice propagators, quasi-linear limits) has no Mathlib infrastructure, and the paper route isolates its hypotheses in Steps 1–3. No Lean target is named: the probing lemma's finite form is an invertible linear map (determinant 1/4), and T ⊄ A5 already follows from RZ, which is not additive. A target is named only if Step 2 yields a finite combinatorial lemma.

- **Step 0 (literature).** Crandall–Tartar, which says monotone translation-commuting maps are sup-norm nonexpansive, so every rule in T has ε_F(s) ≤ 4s. Topical maps and recession functions (Gunawardena–Keane). Quasi-linear wave equations and shock formation. Alvarez, Guichard, Lions and Morel, Arch. Rational Mech. Anal. 123 (1993): the scaling limits of monotone, translation-invariant local operators are fixed by their action on quadratic forms and depend on the gradient direction, the mechanism of the probing lemma and of the quasi-linear limit. Lax and Wendroff (1960): limits of convergent conservative schemes solve the limit equation weakly, a template for (Θ⇒). Barles–Souganidis and Godunov's theorem do not decide the question: the (xiii) step is not monotone in y(t−1), the wave equation is not degenerate parabolic, and Godunov's theorem bounds the order of accuracy of linear monotone schemes. Each item is checked, not assumed.
- **Step 1 (first decisive check, paper).**
  1. Forced coefficients: O_h with (i) makes Σ/3 the only admissible linear response.
  2. Probing lemma: at offset r = (1,1,1) from the extremum of a quadratic profile with symmetric, not necessarily diagonal, Hessian H (gradient Hr, curvature diag H/2), the map H ↦ (Hr, diag H/2) is invertible, so every direction in ℝ⁶ is realized at scale μ and η → 0 forces AL along μ_n.
  3. The t = 1 tangency part of (Θ⇒) at generic points.
  4. C-SCALE.

    This decides the sup form, which is elementary: its J part is EL Q2-D (⇒). The decisive question is Step 2.
- **Step 2 (paper).** The horizon form: a τ lower bound at T = ⌈ℓ√3⌉ for a rule violating J. Compare the quasi-linear limit u_tt = Σ_j c_j(∇u)∂_j²u with the wave equation on the C-PW superposition, using Lemma 3 for the discrete remainder. Run all controls.
- **Step 3 (paper, conditional).** (Θ⇐) under AL and under J, which needs a bootstrap against rough accumulated error. Then the transfer to R-BLOCK.
- **Stops.** A failed control; a contradiction with §4; a need for a new premise; any computation beyond exact instance checks, which go to the owner first.

## 8. Scope

Class T, smooth preparations, local averaging readouts, H-ARCH. Rough microstates, where conservation laws rather than the rule's response could fix the linear law, belong to the hydrodynamic route (NL-HYD, #1071) and are not covered. A positive gives a real classical wave, with no complex structure (#1217) and no Born law (#1059). A negative excludes only the stated class, readouts and preparations.

## 9. Resources and roles

One designated writer (designation needed) and one independent non-author review of the result. Paper work. Exact instance checks, if any, use standard-library scripts in the record. Ordinary CI; no new tooling.

## 10. Open risks; the hidden assumption most likely wrong

Most likely wrong: that the observer's field follows a smooth deterministic trajectory. If coarse averages over rough microstates are the physical readout, (Θ) does not bear on them, and that route stays open. Second: some members of T may lack a recession function, with oscillation across scales, so statements must be made along scale sequences.  Third: the horizon bound in Step 2 may reach only per-step strength, the same limitation that left BLOCK-TYP undecided.

Readiness: blocked: owner execution authorization and writer designation.
