# AX-CH (#1049, lane 3): result record

**Standing.** Execution of the plan in `PLAN.md` (posted on #1049, comment 7464476480; the file is the
posted text without its header and footer, sha256
`7ad707a94feb5916b498951df109d661bc46567152385e2fbf1f527ceb558f23`), on branch
`research/ax-ch-1049-20261206`, based on JET-T's head `d6ef72c8d8851b6b08d595d1773432f6c143f8cc`
(itself on `main` at `2f8544bbd283031068d58b85402967915ad7ea9e`). Not merged. Written by the designated
writer. The one independent non-author review the approval provides for is pending; until it is
recorded, the results below are the writer's.

- **Authority.** Owner `amaybaum`, 2026-12-06, recorded at #1049 comment 7464824715 and #914 comment
  7464824427: answer "Execute with Step 2 (Recommended)", option text "Run the plan as posted,
  Lean-first, including the reserved Step-2 simulation under the writer's own trail; one independent
  result review; no merge, no posit change." A later owner direction on Lean-driven research is
  recorded at #914 comment 7465078572 and #1049 comment 7465079057; the writer received it as relayed
  by the coordinating session and applied it only within the plan's targets, controls and decision
  rule (§6 below).
- **Goal link (§A.47).** As in plan §1: #1049 (Foundational) and #1236. The unit decides gap G-R for
  F_{2/5} and the subclass sharing its structure: whether τ(⌈ℓ√3⌉) stays bounded below without R2.
- **Support off `main` (§A.42 item 8).** Definitions of F_{2/5}, F_cpw, R2, Lemma 0 and gap G-R are
  taken from the JET-T record (`verification/programmes/substratum/jet-t-1049-20261206/`), which is on
  branch `research/jet-t-1049-20261206` (head `d6ef72c8`) and not on `main`. This is support off
  `main`: the record lands only with or after JET-T's. Definitions of class T, R-SITE, H-ARCH,
  𝒫_smooth, τ, RZ and the T_os members, and EL Theorems 6 and 9, are on `main` in
  `verification/programmes/substratum/emergent-lin-1049-20261201/` (EL-PLAN, EL-RESULT).
- **Hypotheses carried.** H-ARCH (provisional), H-WIN, H-READ (physical source not passed, A1-08),
  R-SITE. No premise of the framework is added or weakened; no posit-ledger item is touched.
- **Layers.** [K] kernel-checked (`lean/`); [exact] exact integer or rational computation (`comp/`);
  [paper] derivation in this record; [EA] external result, cited and not re-proved; [num] floating
  point with a stated error bound.

## 1. Summary

| Item | Statement | Layer |
|-|-|-|
| K1a | the (xiii) step maps transverse-constant configurations to transverse-constant ones, computed by the axis map F(axisCfg a y b); no property of F is used | [K] `step_axis`, `step_transverse` |
| K1b | weighted order statistic with symmetric weights summing to 2: on every axial configuration with y weakly between a and b (ties included), Σ_r w_r x_(r) = 2y + w₁Δ₁y; F_{2/5} = 2y + (3/5)Δ₁y + r, \|r\| ≤ 2/5 | [K] `wos_chamber`, `F25_chamber`; [exact] C-EX |
| K2 | exact deviation at axial extrema: −(w₂ − w₁)·min at a maximum, +(w₂ − w₁)·min at a minimum, plus the rounding residual; for every monotone, covariant axis map with chamber deviation ≤ C and 0 ≤ κ ≤ 2, deviation ≤ C + 2·min everywhere | [K] `wos_axis_max`, `wos_axis_min` (stated for a ≤ b; b < a follows by the a↔b symmetry of the sorted values and is checked by C-EX), `extremum_bound`, `axis_mono`, `axis_cov`; [exact] C-EX |
| Step 2 | finite propagation speed of the one-dimensional (xiii) dynamics, for every axis map | [K] `traj_cone` |
| Step 3 (algebra) | for every κ on a torus: Σ_j U_m(j) = m; the error of a κ-scheme with forcing r is the Duhamel sum; with U ≥ 0 and \|r\| ≤ C its sup is ≤ C Σ_{1≤s<t}(t − s) = C t(t − 1)/2; its spatial difference is ≤ C Σ_s ‖∇U_{t−s}‖₁ without positivity | [K] `U_mass`, `D_rec`, `duhamel`, `duhamel_sup`, `duhamel_grad` |
| K3 | U_m ≥ 0 for 0 ≤ κ ≤ 1, hence ‖U_m‖₁ = m | [EA] Gegenbauer addition theorem (§3); [exact] κ ∈ {3/5, 1/3}, m ≤ 1130, and κ ∈ {0, 1/5, 1/2, 4/5, 1}, m ≤ 60 |
| Lemma G | ‖∇U_m‖₁ ≤ √(2m/(κ(1 − κ))) for 0 < κ < 1 | [paper] Parseval and Cauchy–Schwarz; symbol inequality [K] `grad_symbol`; [exact] same instances |
| Theorem N-AX(5/2) | F ∈ T ∩ T_ax(κ), κ ∈ (0, 1), κ ≠ 1/3: τ(⌈ℓ√3⌉) ≥ c(κ) − o(1) along A/ℓ^{5/2} → ∞, without R2; F_{2/5} included | [paper] on [K] steps |
| Corollary TOS | TOS1–3 (zero chamber residual): τ(⌈ℓ√3⌉) ≥ c(κ) − o(1) along A/ℓ² → ∞, without R2 | [paper] |
| Proposition R-AX | under the named trajectory condition R-AX, N-AX holds for F ∈ T_ax(κ), κ ∈ (0,1) \ {1/3}, along A/ℓ² → ∞ | [paper], conditional |
| Step 2 simulation | F_{2/5}, TOS1, RZ at N = 256 … 4096: no contradiction with the bootstrap; P-EM indication not met | [exact] members, [num] target |

## 2. Setting (from EL-PLAN and JET-T)

Torus of side N = 2πℓ ∈ ℤ, axis profile g₀ = g₁ = cos(x₁), prepared data Y_n = nint(A cos(n/ℓ)),
ρ = Y − A cos(n/ℓ), |ρ| ≤ 1/2. By K1a the field stays constant in the transverse directions and the
member dynamics is y_n(t+1) = f(y_{n+1}, y_n, y_{n−1}) − y_n(t − 1), with f = F ∘ axisCfg; RMS over the
torus equals RMS over the ring. The target φ is the 1/3-scheme from the same data. For κ ∈ [0, 1] the
κ-scheme is z(t+1) = (2 − 2κ)z + κ(z_{n−1} + z_{n+1}) − z(t − 1); its propagator U_m (U₀ = 0, U₁ = δ)
has symbol sin(mω)/sin ω with cos ω = 1 − 2κσ, σ = sin²(k/2), and support |j| ≤ m − 1. From equal
slices, z(t) = (U_t − U_{t−1}) ∗ Y = Aθ_κ(t)cos(n/ℓ) + V_t ∗ ρ, with V_t = U_t − U_{t−1} and
θ_κ(t) = cos((t − 1/2)ω₁)/cos(ω₁/2), cos ω₁ = 1 − 2κ sin²(1/(2ℓ)).

T_ax(κ) (plan §2): |f(a, y, b) − 2y − κ(a + b − 2y)| ≤ C_F whenever y is weakly between a and b. By K1b
the weighted order statistics with odd-denominator rounding lie in T_ax(w₁): F_{2/5} (κ = 3/5,
C_F = 2/5), TOS1 (κ = 1, C_F = 0), TOS2, TOS3 (κ = 0, C_F = 0), RZ and G₁₃ (κ = 1/3, C_F = 1/3).

## 3. Results

**Lemma G [paper; symbol inequality K].** For 0 < κ < 1, ‖∇U_m‖₂² = (1/2π)∫4σ sin²(mω)/sin²ω dk and
sin²ω = 4κσ(1 − κσ) ≥ 4σκ(1 − κ) (`grad_symbol`, which needs only κ ≥ 0 and 0 ≤ σ ≤ 1), so
‖∇U_m‖₂² ≤ 1/(κ(1 − κ)). ∇U_m is supported on 2m sites, so ‖∇U_m‖₁ ≤ √(2m/(κ(1 − κ))). Likewise
‖∇V_t‖₂² ≤ 2/(1 − κ) (symbol 2|sin(k/2)|·|cos((t − 1/2)ω)|/cos(ω/2), cos²(ω/2) = 1 − κσ), so
‖∇V_t‖₁ ≤ 2√(t/(1 − κ)). Exact instances: the measured ratio ‖∇U_m‖₁/√(2m/(κ(1 − κ))) stays below
0.70 for κ = 3/5 and 1/3 up to m = 1130.

**K3 [EA; exact instances].** Gegenbauer's addition theorem for C_n^λ with λ = 1, at
cos θ₁ = cos θ₂ = √(1 − κ), writes U_n((1 − κ) + κ cos φ) as a combination, with nonnegative
coefficients, of κ^k [C_{n−k}^{1+k}(√(1 − κ))]² P_k(cos φ). The Legendre polynomials P_k(cos φ) have
nonnegative Fourier cosine coefficients. Hence U_m ≥ 0 for every κ ∈ [0, 1], and with `U_mass`,
‖U_m‖₁ = m. Novelty: none; this is a consequence of a classical identity (the addition theorem is
cited, not re-read: G. E. Andrews, R. Askey, R. Roy, *Special Functions*, Cambridge 1999). Not
kernel-checked: Gegenbauer polynomials and their addition theorem are absent from Mathlib. The theorem
below does not depend on K3 asymptotically: without it, ‖U_m‖₂² ≤ m/√(κ(1 − κ)) (from
|sin(mω)/sin ω| ≤ min(m, π/(2√(κ(1 − κ))|k|))), so ‖U_m‖₁ ≤ √2·m·(κ(1 − κ))^{−1/4}, and every
accumulated sup bound below stays O(ℓ²). K3 sharpens the constants used by the finite-instance checks.

**Theorem N-AX(5/2) [paper, on K1 and the Step 2 and Step 3 kernel statements; K2 is not needed].** Let F ∈ T with
axis map in T_ax(κ), κ ∈ (0, 1), κ ≠ 1/3, chamber residual ≤ C_F. Assume H-ARCH and R-SITE; H-WIN and H-READ are carried for its reading as an observer-level statement. Fix
s₁ ∈ (0, π/6). Along every family with ℓ → ∞, 2πℓ ∈ ℤ and A/ℓ^{5/2} → ∞,
τ(⌈ℓ√3⌉) ≥ c(κ, s₁) − o(1), with c(κ, s₁) = |cos(√κ s₁) − cos(s₁/√3)|·((1/π)∫_{3s₁}^{π−3s₁}cos²x dx)^{1/2} > 0.
No trajectory condition is used; the only property of the rounding residuals used is |r| ≤ C_F.

*Proof.*
1. *Comparison.* e = y − z satisfies the κ-scheme with forcing r_n(s) = f(y_{n+1}, y_n, y_{n−1}) −
   2y_n − κΔ₁y_n and e(0) = e(1) = 0, so e is the Duhamel sum (`duhamel`).
2. *Cone.* Let t* = ⌊s₁ℓ⌋, n₀ = ⌈2s₁ℓ⌉, n₁ = ⌊πℓ − 2s₁ℓ⌋ and R_t = [n₀ + t, n₁ − t]. Since
   supp U_m ⊂ [−(m − 1), m − 1], the values e_n(t) and e_{n±1}(t) − e_n(t), n ∈ R_t, depend only on
   r(s) on R_s, 1 ≤ s < t (paper: the support of U_m; `traj_cone` is the corresponding kernel statement for
   the member's trajectory and is not used here). Replacing r(s) by zero off
   R_s therefore leaves e unchanged on the cone, and the globally stated bounds of `duhamel_sup` and
   `duhamel_grad` apply to the modified forcing.
3. *Bootstrap.* Suppose every site of R_s is a chamber site for s < t. Then |r(s)| ≤ C_F on R_s, and on
   R_t: |e| ≤ C_F t(t − 1)/2 (K3 with `duhamel_sup`) and |∇e| ≤ G(t) := C_F Σ_{m<t}√(2m/(κ(1 − κ)))
   ≤ C_F(2√2/3)t^{3/2}/√(κ(1 − κ)) (Lemma G with `duhamel_grad`). On (0, π) the profile decreases;
   z_{n−1} − z_n = 2Aθ_κ(t) sin((2n − 1)/(2ℓ)) sin(1/(2ℓ)) + O(√(t/(1 − κ))), and on R_t, t ≤ t*,
   the main term is at least (A/ℓ)cos(s₁) sin(2s₁)(1 − o(1)). With t ≤ s₁ℓ, G(t) = O(ℓ^{3/2}) =
   o(A/ℓ) when A/ℓ^{5/2} → ∞, so y_{n−1} − y_n > 0 on R_t and every site of R_t is a chamber site.
   Induction from t = 1 (e = 0, Y monotone with margin) covers t ≤ t*.
4. *Mismatch.* On R_{t*}: |y − φ| ≥ A|cos(n/ℓ)||θ_κ(t*) − θ_{1/3}(t*)| − (2t* − 1) − C_F t*(t* − 1)/2,
   the middle term bounding |V ∗ ρ| for both schemes by K3. The last two terms are O(ℓ²) = o(A);
   θ_κ(t*) → cos(√κ s₁); R_{t*} ⊇ [3s₁ℓ, (π − 3s₁)ℓ], and the mirror window n ↦ N − n gives the same
   values. Since √κ s₁ and s₁/√3 lie in [0, π) and cos is injective there, c(κ, s₁) > 0 iff κ ≠ 1/3. □

*Remarks.* (a) The explicit constants give the conclusion along A ≥ Kℓ^{5/2}, K = K(κ, s₁, C_F) given by
G(t*) + √(t*/(1 − κ)) < (A/ℓ)cos(s₁)sin(2s₁)(1 − o(1)); for F_{2/5} at s₁ = π/12, K ≈ 0.22 as ℓ → ∞.
(b) For κ ∈ {0, 1} with C_F > 0, ‖∇U_m‖₁ ≤ 2m gives G(t) ≤ C_F t(t − 1) and the route needs
A/ℓ³ → ∞. (c) The route is residual-agnostic, and over all residual fields with |r| ≤ C_F the bound
C_F Σ_m ‖∇U_m‖₁ on |∇e| is attained (sign-matched residuals); if ‖∇U_m‖₁ ≥ c√m (not proved; the exact ratio to
the Lemma G bound lies between 0.407 and 0.463 for 100 ≤ m ≤ 1130 at κ = 3/5 and 1/3, its maximum 0.69
being at m = 1; `comp/checks_output.txt`), no bootstrap that uses only |r| ≤ C_F reaches p < 5/2 by this
estimate.

**Corollary TOS [paper].** For TOS1–3, C_F = 0, so e = 0 on the cone and no bootstrap is needed; the
chamber condition requires only that z be monotone on R_t. For κ = 0, V_t ∗ ρ = ρ; for κ = 1,
|∇(V_t ∗ ρ)| ≤ 2t − 1. Both are o(A/ℓ) along A/ℓ² → ∞, and step 4 applies with κ ∈ {0, 1}. So
τ(⌈ℓ√3⌉) ≥ c(κ, s₁) − o(1) along A/ℓ² → ∞ for each T_os member, without R2. This reaches KA-TOS at
the horizon without R2 (under H-ARCH and R-SITE), which JET-T recorded as not reached (JET-T §5, KA-TOS).

**Proposition R-AX (conditional) [paper].** Trajectory condition **R-AX**: for the member's own
trajectory, sup_{t ≤ s₁ℓ, n ∈ R_t}|e_{n+1}(t) − e_n(t)| = o(A/ℓ), e = y − z. Status: open; a property of the
member's dynamics, not of its residual bound. Support: mathematical condition on one member's dynamics;
finite-instance data only (N ≤ 4096). Under R-AX, step 3 closes along A/ℓ² → ∞ (the margin
is of order A/ℓ, and |e| ≤ C_F t(t − 1)/2 = o(A)), and N-AX holds for F ∈ T_ax(κ), κ ∈ (0, 1) \ {1/3},
along A/ℓ² → ∞. R-AX is a hypothesis carried into this statement, and the statement is not N-AX(2).
Instance data (Step 2, cone, F_{2/5}): max|∇e| at t* is 2.4, 4.4, 6.0, 11.0, 16.1 for
t* = 10, 21, 42, 85, 170 (A = ⌈ℓ^{5/2}⌉), against the worst-case bound 21.9 … 1698.

## 4. Step 2: exact simulation [exact members; num target]

Members F_{2/5}, TOS1, RZ; N ∈ {256, 512, 1024, 2048, 4096}; A = ⌈ℓ^{5/2}⌉ and ⌈ℓ³⌉; T = ⌈ℓ√3⌉.
Writer's specification fixed before the run (the plan leaves it open): s₁ = π/12 (window
[π/4, 3π/4] and its mirror), "fraction of window sites leaving the chamber" = fraction of window sites
that are not weakly between their axial neighbours at some t ≤ T; cone violations counted on R_t,
t ≤ t*. The half ring 0 … N/2 is evolved, using the exact reflection symmetry of data, members and
target. Target in floating point with the a priori bound E(t) = Σ_s (t − s)ε(s),
ε(s) = 2^{−50}(16 max|φ(s)| + 2 max|φ(s − 1)|); at N = 256 and 512 the exact rational target
(3^t φ(t) ∈ ℤ) lies within E(t) (max deviation 1.7·10^{−8}, E(T) up to 8.0·10^{−5}).

| member | N | τ(T), A = ⌈ℓ^{5/2}⌉ | τ(T), A = ⌈ℓ³⌉ | window sites leaving chamber | RMS osc e/μ (A = ⌈ℓ³⌉) |
|-|-|-|-|-|-|
| F_{2/5} | 256 | 0.21812 | 0.21771 | 0 | 17.7 |
| F_{2/5} | 1024 | 0.22120 | 0.22078 | 0 | 72.0 |
| F_{2/5} | 4096 | 0.22133 | 0.22131 | 0 | 288.5 |
| TOS1 | 256 | 0.48561 | 0.48561 | 0 | 39.6 |
| TOS1 | 4096 | 0.49520 | 0.49520 | 0 | 645.6 |
| RZ | 256 | 0.00349 | 0.00008 | 0 | 0.114 |
| RZ | 4096 | 0.00003 | < 10⁻⁶ | 0 | 0.030 |

The full table (both A, all N, τ(t*), the explicit lower bound τ_LB and cone counts) is in
`comp/sim_output.txt`. The values of F_{2/5} and TOS1 match the linear mismatch sup_t RMS of
A cos x(cos(√κ t/ℓ) − cos(t/(√3ℓ))), about 0.22 and 0.495. No window site leaves the chamber at any
t ≤ T, on every instance, including A = ⌈ℓ^{5/2}⌉ and times beyond the cone. RMS osc e/μ grows in
proportion to ℓ for F_{2/5} and TOS1: R2 fails, through a smooth error of order A (JET-T Prop. 5).
Site updates: 26 869 558 (members, comparison and target schemes), within the plan's 4·10⁷.

## 5. Controls (plan §4)

| Control | Required | Result |
|-|-|-|
| KA-RZ | the route gives no lower bound | c(1/3, s₁) = 0; simulated τ(T) ≤ T(T − 1)/(6A) + E(T)/A (EL Theorem 6, with the target's floating-point bound) on all 10 instances. Green |
| KA-TOS1 | chamber dynamics exact d'Alembert; window values equal step 4's mismatch with zero residual | N = 256, both A, exact: TOS1 equals the exact κ = 1 scheme on the cone, all window sites are chamber sites for t ≤ t*, and at t* the window values decompose as step 4 states with ρ-parts ≤ 2.2 against the bound 9.5; in the simulation, no cone violation at any N. Green |
| KA-RZ-E | RZ error and its spatial difference within step 3's bounds | \|e\| ≤ t(t − 1)/6 + E(t) and \|∇e\| ≤ (1/3)Σ_{m<t}min(2m, 3√m) + 2E(t) at every site and t ≤ T, all 10 instances. Green |
| CC-G13 | a bound that fires on G₁₃ voids the method | G₁₃ ∈ T exhaustively on [−3, 3]⁶ (C-EX script); axial κ = 1/3 with residual ≤ 1/3; deviation −1/3 at an axial extremum; differs from RZ off the axis at (−3, −3, −3, −3, −2, 0). The step-4 bound is 0 for κ = 1/3 on all 6 simulated instances (N ≤ 1024). Does not fire. The step-4 bound depends on a member only through (κ, C_F), so its value 0 at κ = 1/3 is structural; the control's independent content is G₁₃'s membership, axial κ and extremum deviation, and its small simulated τ (at most 0.0017). Green |
| C-EX | K1's chamber identity for F_{2/5} on [−6, 6]³ axial triples, ties included | 897 chamber triples (325 with ties), identity exact, max \|r\| = 2/5; also RZ, TOS1–3, G₁₃; K2 exact form on 1300 extremum triples; K2 bound on all triples. Green |

Further controls, green: the step-4 explicit lower bound τ_LB ≤ τ(t*) for F_{2/5} and TOS1 on all
instances; the bootstrap's sufficient condition holds on every F_{2/5} instance, and there |e| and
|∇e| lie within the step-3 bounds and no cone site leaves the chamber; the closed-form axis maps
equal the sorted-six definitions on [−6, 6]³. Both scripts end `ALL CONTROLS GREEN` (158 checks, no
failure); two runs of each gave byte-identical output.

## 6. Verdict (plan §6)

Generated from the proofs of §3 and the control table of §5, all controls green. Kernel verdicts read
from the compiler exit status (0) and `#print axioms` (`lean/lean_output.txt`): every theorem depends
only on `propext`, `Classical.choice`, `Quot.sound` (subsets for `traj_cone` and `axis_cov`); no
`sorry`, `admit` or `native_decide`.

- **N-AX(2): not established** for T_ax(κ ≠ 1/3) or for F_{2/5}.
- **N-AX(p > 2): established with p = 5/2** [paper; its algebraic steps kernel-checked, Lemma G, the
  cone localization and the limits on paper, K3 cited] for F ∈ T ∩ T_ax(κ), κ ∈ (0, 1) \ {1/3}, F_{2/5}
  included: τ(⌈ℓ√3⌉) ≥ c(κ, s₁) − o(1) along A/ℓ^{5/2} → ∞, without R2 and using no property of the
  rounding residuals beyond |r| ≤ C_F; with p = 3 for κ ∈ {0, 1} and C_F > 0 (Remark (b): the same proof with ‖∇U_m‖₁ ≤ 2m). Hypotheses: H-ARCH,
  R-SITE, H-WIN, H-READ; K3 enters only the constants. **Remaining gap: the window
  ℓ² ≪ A ≲ ℓ^{5/2}** for F_{2/5} and T_ax(κ), κ ∈ (0, 1) \ {1/3}.
- **For TOS1–3** (zero chamber residual): the same lower bound along A/ℓ² → ∞, without R2.
- **Conditional:** under the named trajectory condition R-AX, the bound holds along A/ℓ² → ∞ for
  κ ∈ (0, 1) \ {1/3}; R-AX is open.
- **Route refuted: no.** C-EX holds, and the exact simulation contradicts the bootstrap on no instance.
- **P-EM indication: not met.** Along A = ⌈ℓ³⌉, τ for F_{2/5} is 0.2177, 0.2205, 0.2208, 0.2209,
  0.2213 for N = 256 … 4096: not decreasing, and τ(4096) is not below half of τ(256). Finite-instance
  evidence only.
- **Owner criterion.** Not met: N-AX is a negative for these members. Gap G-R closes negatively for
  F_{2/5} along A/ℓ^{5/2} → ∞ and stays open in the window ℓ² ≪ A ≲ ℓ^{5/2}. Nothing is established for members of T outside
  T_ax(κ ≠ 1/3) (F_cpw, which equals RZ on axis configurations, and members whose axis response is
  not chamber-linear with bounded deviation), for non-axis profiles, or for rules outside T.

## 7. §A.31 pass and what Lean exposed

**Favourable branch pressure-tested.** The negative is favourable to the decision, not to the
framework. Tested: (1) whether the simulated stability of τ ≈ 0.22 could be an artefact of the float
target: excluded by the a priori bound and the exact replay; (2) whether the bootstrap could be
vacuous at the simulated sizes: its sufficient condition holds on every instance, and its predictions
are met with large slack; (3) whether step 4 could fire on κ = 1/3: it gives zero (CC-G13).

**Hidden assumption found.** The plan's horizon route uses a supremum over all residual fields with
|r| ≤ C_F. That worst case is attained by sign-matched residuals, so the residual-agnostic estimate stops at
p = 5/2, provided ‖∇U_m‖₁ ≥ c√m, which is measured but not proved (Remark (c)). The simulated residuals of F_{2/5} produce |∇e| far below the worst case (16 against
1698 at t* = 170), so the remaining window is a question about the member's own trajectory, of the same kind as R2 (a condition on the member's own trajectory) but not weaker: R-AX asks for
o(A/ℓ) on the gradient of the error against the κ-scheme, where R2 asks for o(A/ℓ²) on the oscillation
of the error against the target. For κ ≠ 1/3 the two exclude each other along A/ℓ² → ∞: on the window
∇(z − φ) is of order (A/ℓ)|θ_κ(t*) − θ_{1/3}(t*)|, so R2 forces |∇e| of that order at t*. Assumption-watch marker: a
horizon negative for a rounded rule that needs p = 2 must name the trajectory property of its rounding
residuals that it uses.

**Lean (§A.47 item 5).** Each analytical step with a finite or algebraic formulation was stated over the
general rule class and proved. The proofs exposed:
- transverse constancy (K1a) and finite propagation (`traj_cone`) need no property of the rule;
- the extremum bound (K2) needs only monotonicity, covariance and 0 ≤ κ ≤ 2, not oddness or O_h
  symmetry, which the plan's formulation (F ∈ T) assumed;
- the gradient Duhamel bound needs no positivity of the propagator, and the sup bound needs it only
  for the sharp constant (`U_mass` holds for every κ);
- `grad_symbol` needs κ ≥ 0 only; κ < 1 enters only through the factor 1/(1 − κ).

Not kernel-checked, with reason:
- K3 positivity: Gegenbauer polynomials and their addition theorem are absent from Mathlib.
- Lemma G's ℓ¹ bounds: they need Parseval for the lattice ℤ with symbol integrals, which Mathlib does
  not provide in usable form; only the pointwise symbol inequality is kernel-checked.
- Steps 3 (bootstrap closure on the cone) and 4 (mismatch asymptotics): they combine the kernel
  statements with trigonometric limits in ℓ; the combination is short paper logic and the limits
  need real-analysis estimates whose formalization would exceed the result they protect (§A.41).

**Gem classification (§A.31).** ELABORATING, with one POSITIVE: the T_os horizon negative without R2.

## 8. Open items

- G-R for F_{2/5} and T_ax(κ), κ ∈ (0, 1) \ {1/3}, in the window ℓ² ≪ A ≲ ℓ^{5/2}: a proof of R-AX
  (sufficient for the negative there), another argument, or a family on which τ(⌈ℓ√3⌉) → 0.
- Members of T outside T_ax(κ ≠ 1/3), F_cpw first (plan §10, third risk).
- A lower bound ‖∇U_m‖₁ ≥ c√m, which would make Remark (c) a theorem.
- Kernel formalization of K3 and Lemma G, if the infrastructure becomes available.
- Literature named in plan §7 (Lax–Richtmyer, Strang 1964, Henrici) was not re-read; no statement here
  rests on it.

## 9. Discrepancies with the plan (recorded, not repaired)

1. Step 2 leaves s₁ and the chamber-fraction measure unspecified; the writer fixed them before the run (§4).
2. K2's "deviation is exactly (w₂ − w₁)·min" holds in magnitude; the sign is − at maxima and + at minima.
   The first C-EX run checked the opposite sign and failed on four members; the check was corrected, no
   statement changed. The first CC-G13 off-axis witness did not separate G₁₃ from RZ; it was replaced by
   an exhaustive search.
3. The plan bounds the Lean module at 200–350 lines; it has 460, after adding the Step 2 and Step 3
   statements under the owner's direction on Lean-driven research.
4. G₁₃ was also simulated at N ≤ 1024, as a countercontrol instance; no verdict uses it.
5. The simulation uses the half ring by exact reflection symmetry; the full ring would have exceeded the
   plan's site-update bound.
6. Plan Step 3 names K3 as a Lean target; K3 is cited [EA] with exact instances, not kernel-checked (§3, §7).
7. The literature step of plan §7 was not carried out; no statement rests on it (§8).

## 10. Files and recipe

| File | Content | SHA-256 |
|-|-|-|
| `PLAN.md` | plan as posted | `7ad707a94feb5916b498951df109d661bc46567152385e2fbf1f527ceb558f23` |
| `lean/AxisChamber.lean` | K1, K2, Step 2 and Step 3 kernel statements | `58da46a6396cb386eaac6903ae5b669ea12e903a4359f8867499f5565cbba151` |
| `lean/lean_output.txt` | compiler output with `#print axioms` | `52bf2060bb841a5bdda1f1e0fe215b59d41788ef44b27dd22a0a564065fbecba` |
| `comp/checks.py` | C-EX, CC-G13 membership, K3 and Lemma G instances, KA-TOS1 | `948e9d9f0e91f0af03de3191cf21b4adeafeb3972d514ea939e2da953c42a212` |
| `comp/checks_output.txt` | its output | `3bbf05bbdb7d57047c3a844b3acc15031b20b4244a9b14022d6870dcbd1cac2b` |
| `comp/sim.py` | Step 2 simulation and controls | `57198d2c2a86919774b5fb53fa6cdc9d014b81129d82c73f31c79a526831f1e6` |
| `comp/sim_output.txt` | its output | `0a356948720fd2f6d887818a03b11ede1ffa8c82df853cf6fae0f9919b36087c` |

Replay:
- `python3 -I checks.py > checks_output.txt` in `comp/` (about 16 s);
  `python3 -I sim.py > sim_output.txt` (about 16 s). Standard library only; deterministic.
- `lean AxisChamber.lean > lean_output.txt 2>&1` (v4.33.0) in `lean/`, with `LEAN_PATH` set to the
  prebuilt library directories `verification/lean-mathlib/.lake/packages/*/.lake/build/lib/lean`. No lake
  build.

Off-`main` references: the plan and authority comments on #1049 and #914 (provenance); the JET-T branch
(support off `main`, above).
