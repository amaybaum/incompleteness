# Lane 3 unit plan AX-WIN: does the window ℓ² ≪ A ≲ ℓ^{5/2} close without R2? (#1049, #1236)

Planning only (owner, #914 comment 7461487579), Lean-first (#914 comments 7465078572, 7465392532). Pin: `main` at `2f8544bbd`. Successor to AX-CH (#1049 comment 7472477744; branch `research/ax-ch-1049-20261206`, head `b2ac5bf8`), cited for N-AX(5/2), K1, K2 and the Duhamel statements, and through it JET-T (head `d6ef72c8`).

## 1. Goal link (§A.47)

Serves #1049 (Foundational) and #1236; owner criterion: "Derive nontrivial observer-level amplitude mixing without assuming quantum kinematics or microscopic linearity." The unit decides whether G-R closes negatively for F_{2/5} and T_ax(κ ≠ 1/3) along all of A/ℓ² → ∞, or names the exact condition on which that depends.

**Choice among the open items.** Exploratory probes (§7) show the pointwise-gradient route is the wrong norm for the window:
- Sharpening Lemma G cannot reach p = 2: ‖∇U_m‖₁/√m is flat to m = 16 000, consistent with a lower bound c√m (float data, not proved), under which AX-CH Remark (c) caps that route at 5/2.
- τ is an RMS quantity: projecting on the mode c_n = cos(n/ℓ), an exact eigenvector of Δ₁ on the ring (§2), needs only the ring average of the deviation r = f − 2y − κΔ₁y, with no Lemma G or K3, and gives p = 2 when |r| ≤ C_F everywhere; the obstruction is the non-chamber sites, where K2 allows |r| up to C_F + 2·min-gap.

So the decisive target is a projection theorem reducing the window to one averaged condition, NC, together with its sharpness. F_cpw (needs non-axis profiles) and kernel K3/Lemma G (unused by the new route) are deferred.

## 2. Target

Setting and members as in AX-CH §2, with N = 2πℓ ∈ ℤ, so that c_n = cos(n/ℓ) = cos(2πn/N) is N-periodic and Δ₁c = λc exactly, λ = 2cos(1/ℓ) − 2; T = ⌈ℓ√3⌉. τ_ax(T) = max_{t ≤ T} RMS(y − φ)/A on the axis profile cos(x₁), whose torus RMS equals its ring RMS (K1); τ(T) ≥ τ_ax(T), τ being the supremum over 𝒫_smooth (EL-PLAN §2.6); c_P(κ) = 2^{−1/2}·max_{0 ≤ u ≤ √3}|cos(√κ u) − cos(u/√3)|.

**Condition NC (trajectory, named).** NC₁: max_{t ≤ T}(1/N)Σ_{n non-chamber}|r_n(t)| = o(A/ℓ²). NC₂: the same with RMS in place of the mean.

**Theorem P-AX (target).** Let f be a monotone, covariant axis map in T_ax(κ), 0 ≤ κ ≤ 1. Under H-ARCH and R-SITE, along every family with A/ℓ² → ∞:
- (lower) under NC₁, τ_ax(T) ≥ c_P(κ) − o(1), hence τ(T) ≥ c_P(κ) − o(1);
- (upper) under NC₂, τ_ax(T) ≤ c_P(κ) + o(1) (axis profile only; no upper bound on τ).

c_P(κ) > 0 iff κ ≠ 1/3. κ ∈ {0, 1} with C_F > 0 is included, where AX-CH needed p = 3.

**Proposition P-SHARP (target, impossibility).** For κ ≠ 1/3 and C > 0, the single-mode forcing r(t) = (1/3 − κ)λ⟨φ(t), c⟩c/⟨c, c⟩ satisfies |r| ≤ C along A ≤ (C/|κ − 1/3|)ℓ²(1 + o(1)), and it makes the forced κ-scheme's τ(T) → 0. The forced scheme is real-valued and nonlocal, not a member of T, and P-SHARP says nothing about any member's τ at A = O(ℓ²). It shows that no lower bound derived from the κ-scheme comparison and |r| ≤ C_F alone holds along A ≤ (C_F/|κ − 1/3|)ℓ²(1 − δ) (τ_ax → 0 there by W6 and the ℓ² rounding bound of the upper half). With P-AX, whose NC is automatic when |r| ≤ C_F at every site, the threshold of such residual-agnostic arguments is of order ℓ²; the constant between is not decided.

**Stage 2 (the decisive branch).** NC for the class, or for F_{2/5}: (a) a proof along A/ℓ^p → ∞ for some p < 5/2, p = 2 first; or (b) a monotone, covariant axis map in T_ax(κ) violating NC in the window. Case (b) is in T only if its O_h extension is exhibited. A violation of NC does not imply τ → 0.

## 3. §A.19 search and literature

EL Theorem 6 (on `main`, EL-RESULT) bounds RZ against the linear scheme by the Fourier Duhamel sum, Parseval and |U_n(cos ω)| ≤ n + 1, with sup|D| bounded everywhere; P-AX's upper half replaces that bound by NC₂, and its lower half needs only an L¹ average on one mode. No projection argument was found in `verification/programmes/substratum/`, JET-T or AX-CH. Mathlib has `ZMod.dft` and Chebyshev U. Literature, read before citing: Lax–Wendroff; Richtmyer–Morton; Lowenstein–Vivaldi (Stage 2).

## 4. Lean targets (one module; ℝ on ZMod N)

| ID | Statement | Hypotheses | Directional witness |
|-|-|-|-|
| W1 | Σ_n (Δ₁y)_n c_n = μ Σ_n y_n c_n | c(n+1) + c(n−1) = (2 + μ)c(n), all n | `proj_lap` (one direction; an identity) |
| W2 | a = ⟨y, c⟩ satisfies a(t+1) = (2 + κμ)a(t) − a(t−1) + ⟨r(t), c⟩ | the (xiii) step written as 2y + κΔ₁y + r | `proj_recursion` |
| W3 | \|U_m(x)\| ≤ m + 1 for \|x\| ≤ 1 (from Mathlib `Polynomial.Chebyshev.U_real_cos`), hence \|a − a_κ\| ≤ Σ_{s<t}(t − s)\|⟨r(s), c⟩\| | 2 + κμ = 2x, \|x\| ≤ 1 | `scalar_duhamel_bound` |
| W4 | \|⟨r, c⟩\| ≤ ‖c‖_∞(N·C + Σ_{non-chamber}\|r_n\|); and, by K2, \|r_n\| ≤ C + 2·min-gap at non-chamber sites | chamber deviation ≤ C; second clause: AX-CH K2 hypotheses (monotone, covariant, 0 ≤ κ ≤ 2) | `nc_split` |
| W5 | c_P(κ) = 0 → κ = 1/3, and κ = 1/3 → c_P(κ) = 0 | 0 ≤ κ ≤ 1 | `cP_pos` (κ ≠ 1/3 → c_P > 0), `cP_zero` |
| W6 | forced κ-scheme with W2's single-mode forcing has a(t) = a_φ(t) | as W2 | `sharp_mode` |

Each direction of W5 has its own witness; `proj_lower` and `proj_upper` are paper on W1–W4, and neither is a converse of the other. W3 reuses AX-CH's `D_rec`/`duhamel` where they specialize. The upper half needs Parseval and shift-diagonalization, absent from the pinned Mathlib's `Analysis/Fourier/ZMod.lean` (character orthogonality is in `FiniteAbelian/Orthogonality.lean`): kernel-checked if both fit in 150 lines, paper otherwise (§A.41). The limits in ℓ are paper.

## 5. Controls and countercontrols (run first; a failure voids every verdict)

- **KW-EXACT** (exact rationals, stdlib `fractions`). W1 and W2 checked on the rings N = 4 (c = (1, 0, −1, 0), μ = −2) and N = 6 (c = cos(πn/3), μ = −1): y(t) over [−3, 3]^N, y(t−1) over {0, ±e_j} (W2 is linear in y(t−1)), for the axis maps of F_{2/5}, RZ and TOS1. A mutated μ (μ + 1/2) must fail on at least one configuration.
- **KW-RZ.** At κ = 1/3, c_P = 0, the theorem gives no lower bound, and simulated τ stays within EL Theorem 6's bound.
- **KW-AXCH.** At A = ⌈ℓ^{5/2}⌉, P-AX's explicit lower bound is at most the simulated τ.
- **KW-TOS1.** C_F = 0 and κ = 1; the simulated τ must approach c_P(1) ≈ 0.4956.
- **CC-NC** (countercontrol). The finite NC check, fixed now: NC₁/(A/ℓ²) (for NC₂, its RMS analogue) decreases at each doubling of N from 512 to 4096. (i) At A = ⌈ℓ^{7/4}⌉, the below-window exponent of the §9 grid, the check must fail; this tests only its reporting path. (ii) A synthetic residual field with NC₁ = A/ℓ² on the crest sites at A = ⌈ℓ^{9/4}⌉, fed to the same check code, must fail. A check that passes either is vacuous.
- **CC-SHARP** (countercontrol). The W6 forcing at A = ⌈ℓ²⌉ has |r| ≤ 2/5 and τ ≤ 10⁻³. Any bound using only |r| ≤ C_F that fires there is false.

## 6. Hypotheses

H-ARCH (provisional), R-SITE, H-WIN, H-READ (physical source not passed, A1-08), as in AX-CH. NC is a trajectory condition on the member, named like R2 and R-AX and carried into every conditional verdict. Support: mathematical; finite-instance data only. No premise is added or weakened, and no posit-ledger item changes; §A.50 items 2 and 6 are not triggered.

## 7. Exploratory probes (planning evidence only; float64 targets without error bounds)

Scripts p1–p5 (`ax-win-probe/`):
- **p1.** ‖∇U_m‖₁/√m ≈ 1.22–1.28 (κ = 3/5, 1/3, 1/2) up to m = 16 000.
- **p2–p3** (F_{2/5}, N ≤ 8192). τ(T) agrees with c_P(3/5) = 0.2214 (0.2215 at N = 8192) to within 0.003 for p ∈ {2, 2.25, 2.5}; NC₁/(A/ℓ²) at p = 9/4 is 0.012, 0.006, 0.005, decreasing.
- **p5.** P-SHARP's constant for F_{2/5} is C_F/|κ − 1/3| = 3/2.

## 8. Decision rule (preregistered rule, not numbers)

Kernel verdicts are read from the build exit status and `#print axioms` (propext, Classical.choice, Quot.sound; no sorry, admit or native_decide).
- **P-AX(NC) established**: W1–W4 build clean, the paper limits are written out, and every control is green. The verdict states "lower bound under NC₁", and "two-sided under NC₂" only if `proj_upper` is complete.
- **P-SHARP established**: W6, the ℓ² rounding bound and CC-SHARP. The verdict states "the residual-agnostic threshold is of order ℓ²; the forcing is not a member of T".
- **N-AX(2) for the class**: only with a Stage 2(a) proof of NC at p = 2. A proof at some 2 < p < 5/2 gives N-AX(p) and leaves ℓ² ≪ A ≲ ℓ^p open.
- **Class insufficient**: a Stage 2(b) map. The verdict states "class axioms do not decide the window; F_{2/5} needs a member-specific argument". τ → 0 is reported only with a proof.
- **Route refuted**: KW-EXACT fails, or the simulated τ_ax falls below P-AX's explicit finite-ℓ bound computed from the measured ⟨r(s), c⟩; the writer then halts and locates the defect in W1–W4 or the code.
- **Undecided**: P-AX conditional, NC open.

## 9. Method, record, branch

Steps: controls → W1–W6 in Lean → paper limits → exact simulation as in AX-CH (stdlib; F_{2/5}, TOS1, RZ, G₁₃; A = ⌈ℓ^p⌉, p ∈ {7/4, 2, 9/4, 5/2}; N ≤ 4096) → Stage 2 → §A.31 pass.

Record: `verification/programmes/substratum/ax-win-1049-20261207/` (PLAN.md, RESULT.md, lean/, comp/). Branch: `research/ax-win-1049-20261207` from `b2ac5bf8`.

**§A.42 item 8.** Support off `main`: K1 (axis reduction), K2 (`extremum_bound`), the definition of T_ax(κ), the Duhamel statements and N-AX(5/2) on the AX-CH branch (head `b2ac5bf8`, which contains JET-T `d6ef72c8`); F_{2/5}, R2 and G-R definitions on the JET-T branch. The record lands only with or after both. EL-PLAN and EL-RESULT are on `main`. Issue and comment references are provenance.

## 10. Risks

- **Most likely wrong:** that NC is easier than R-AX. Non-chamber sites sit in crest zones of width about ℓ²·|∇e|/A; proving NC may need pointwise control there, reintroducing the 5/2 obstruction locally. P-AX would then narrow the gap to the crests without closing it. Heuristically NC₁ ≈ (εℓ/A)(C_F + ε + A/ℓ²) for crest-zone gradient error ε, so NC needs ε = o(A/ℓ^{3/2}) there; Stage 2 first tests whether R-AX extended to the ring implies NC.
- The upper half bounds τ_ax only.
- A Stage 2(b) map lacking an O_h extension says nothing about T.

## 11. Resources

One designated writer, one independent non-author reviewer; one Lean module (≤ 450 lines) on the prebuilt Mathlib, no lake build; at most 5·10⁷ site updates, local. No dispatch, merge, manuscript or posit-ledger change. Stops: a failed control, a needed new premise, two writer sessions without a verdict, or any step outside authorization.

Readiness: blocked on owner execution authorization and writer designation.
