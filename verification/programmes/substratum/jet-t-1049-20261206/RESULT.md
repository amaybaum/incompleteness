# JET-T (#1049, lane 3): result record

**Standing.** Execution of the plan in `PLAN.md` (posted on #1049, comment 7463410202; the file is the
posted text after its preamble and without its footer, sha256
`2a81fedb641bf1813da81806168e6c37e1e2b09379679f5f1c53fafb52797239`). Paper analysis with exact control
checks and one kernel-checked lemma. Written by the designated writer; one independent non-author review
returned REVISE, and its fixes are applied in this commit. Nothing is adopted; no manuscript, ledger,
registry or CI change.

- **Authority.** Owner `amaybaum`, recorded on #914 (comment 7463427755) and #1049 (comment
  7463428102), quoted: "Run JET-T as posted on #1049: paper analysis with the controls, Lean as a
  discovery instrument if Step 2 yields a finite lemma, on a research branch, one independent review;
  no merge, no premise change."
- **Goal link (§A.47).** As in plan §1: #1049 (Foundational), comment 7306540086, and #1236. For class T
  under smooth local readouts, the unit decides whether observer-level wave mixing at the horizon
  requires the rule's response at the amplitude scale to equal Σ/3 along the gradient configurations
  (condition J), or whether a rule violating J still mixes.
- **Base.** `main` at `2f8544bbd283031068d58b85402967915ad7ea9e`. Records cited on `main`: `EL-PLAN.md`
  and `EL-RESULT.md` in `verification/programmes/substratum/emergent-lin-1049-20261201/`. BLOCK-TYP
  (branch `research/block-typ-1049-20261206`) is cited as provenance only; no statement here uses it.
- **Hypotheses carried.** H-ARCH (provisional, EL-PLAN §3), H-WIN, H-READ (physical source not passed,
  A1-08). Where a statement uses the trajectory condition R2 (§4, Prop. 5), it is named. No premise of the
  framework is used beyond the (xiii) update form.
- **Reading of the target.** As in EL-PLAN §2.6, τ(T) and η are required on the whole preparation
  class: "τ → 0 on 𝒫_smooth" means sup over prepared states of τ tends to 0. The class contains every
  admissible profile and its translates by sub-lattice offsets, which the proofs of §§3–5 use.
- **Layers.** [K] kernel-checked (`lean/`); [exact] exact rational computation (`comp/`); [paper]
  derivation in this record; [EA] external result, cited and not re-proved; [num] floating point,
  illustrative only.

## 1. Summary

| Item | Statement | Layer | Hypotheses |
|-|-|-|-|
| Lemma 0 | Monotone rule with F(x + c) = F(x) + kc on n + 1 values: \|(n+1)(Fx − Fy) − kΣδ\| ≤ kn·osc δ; in the lattice case \|D(φ)_i − D(φ′)_i\| ≤ (5/3)·osc_{j∼i}(φ − φ′)_j; constant sharp under (i) and (ii) (attained by 2·max, not in T, whose covariance is immediate and not kernel-checked; sharpness within T not determined) | [K] `JetT.osc_lipschitz`, `JetT.osc_lipschitz_sharp` | (i), (ii) only |
| Lemma 1 | O_h with (i) forces the linear response Σ/3 | paper | (i), (iv) |
| Prop. 2 | η → 0 along a family with A/ℓ² → ∞ forces asymptotic linearity on a ball at the scales μ_n | paper; map exact (C3) | H-ARCH, H-WIN, H-READ |
| Prop. 3 | per-step RMS defect → 0 at t = 1 forces J in L²_loc(a), locally uniformly in b | paper | same |
| Lemma 4 | for every rule and trajectory, the defect tested against smooth space-time weights is at most K_χ·τ | paper; identity exact (C5) | none |
| Prop. 5 | for a rule with \|D\| ≤ δ₀, RMS osc e(t) ≤ 12δ₀t; RZ satisfies R2 along families with A/ℓ³ → ∞ | paper; symbol inequality [K] `JetT.sym_bound`, exact on grid (C7) | H-ARCH |
| Theorem 6 | under R2: τ → 0 implies J_w (weak J); J in L² along target trajectories implies τ → 0 | paper | R2, H-ARCH, H-WIN, H-READ |
| Prop. 7 | members of T: F_{2/5}, F_cpw (isotropic plane-wave response, direction-dependent coefficients, J violated), F_tan (J holds, not AL) | paper; responses exact (C1, C2, C4) | — |
| Verdict §7 | N not established at the horizon unconditionally; P-TAN and P-EM not established unconditionally. Outcome: **undecided**, gap G-R | — | as above |

## 2. Step 0: literature

| Item | Checked | Use |
|-|-|-|
| M. G. Crandall and L. Tartar, "Some relations between nonexpansive and order preserving mappings", Proc. Amer. Math. Soc. 78 (1980) 385–390 | bibliographic record and abstract: maps commuting with addition of constants are order preserving iff sup-norm nonexpansive | [EA] context; Lemma 0 is proved independently and is sharper for the defect |
| J. Gunawardena and M. Keane, "On the existence of cycle times for some nonexpansive maps", HP Labs report HPL-BRIMS-95-03 (1995) | existence and the term "topical" (monotone, additively homogeneous) checked through citing works; full text not found | terminology only; F/2 is topical for F in T |
| L. Alvarez, F. Guichard, P.-L. Lions and J.-M. Morel, "Axioms and fundamental equations of image processing", Arch. Rational Mech. Anal. 123 (1993) 199–257 | bibliographic record and abstract | the mechanism of Prop. 2 (a monotone translation-invariant local operator is fixed at leading order by its action on quadratic forms); their limits are parabolic, this one is a second-order-in-time step, so no statement here rests on it |
| P. D. Lax and B. Wendroff, "Systems of conservation laws", Comm. Pure Appl. Math. 13 (1960) 217–237 | bibliographic record | Lemma 4 is the analogue of their weak-limit step; their theorem needs the nonlinear term to depend on the solution, while here it depends on neighbour differences, which τ does not control (§4, Lemma 4) |
| Quasi-linear wave equations and shock formation | not re-read; [O] | context for §4 only |

## 3. Step 1: forced coefficients, sup and per-step forms

Notation: d ∈ ℤ⁶ the neighbour differences (slots +e₁, +e₂, +e₃, −e₁, −e₂, −e₃); by (i) the deviation
update is y_i(t+1) = 2y_i(t) + F(d) − y_i(t−1), and the defect against L = (1/3)Σ_nn is
D = F(d) − Σd/3. λ = A/ℓ, μ = A/ℓ². The normalized defect is
Ψ_n(a, b) = [F(round(λ_n(a ⊕ −a) + μ_n(b ⊕ b))) − (2/3)μ_nΣb]/μ_n.

**Lemma 0 [K].** `JetT.osc_lipschitz`: for F : (Fin (n+1) → ℤ) → ℤ monotone with
F(x + c) = F(x) + kc, k ≥ 0, |(n+1)(F x − F y) − kΣ_i(x_i − y_i)| ≤ kn(max δ − min δ), δ = x − y.
`JetT.osc_lipschitz_sharp`: equality for F = 2·max at x = e₀, y = 0 (n + 1 = 6, k = 2). Only (i) and
(ii) are used. Consequences: (a) D changes by at most (5/3)·osc of the change of the neighbour values,
so a uniform change of the six neighbours, including the checkerboard mode, leaves D unchanged; (b)
|Ψ_n(a, b) − Ψ_n(a, b′)| ≤ 4|b − b′|_∞ + O(1/μ_n), uniformly in a, while in a the Lipschitz constant is
of order ℓ_n. Exact check C6: no violation on 20000 random pairs for RZ, the three T_os members, F_{2/5}
and 2·max; the covariant non-monotone control 4x₀ − 2x₁ violates it.

**Lemma 1 [paper].** A linear functional on ℝ⁶ invariant under O_h, which acts transitively on the six
slots, is c·Σ; (i) gives 6c = 2, so c = 1/3.

**Proposition 2 (sup form) [paper; C3 exact].** At offset r = (1,1,1) from a critical point of the
admissible trigonometric profile g = −Σ_j H_jj cos x_j + Σ_{j<k} H_jk sin x_j sin x_k (Hessian H), the
prepared slice has d = μ(Hr ⊕ −Hr + h ⊕ h) + O(A/ℓ³) + O(1), h = diag H/2. The map
H ↦ (Hr, diag H/2) has determinant 1/4 (C3), so the realized directions fill a ball of radius ρ > 0 in
ℝ⁶. Since D(1) depends on slice 1 alone, η → 0 along a family with A/ℓ² → ∞ gives
sup_{|u|_∞ ≤ ρ}|F(round(μ_n u)) − μ_nΣu/3| = o(μ_n): asymptotic linearity on that ball along μ_n.
Settled by plan §7 Step 1; recorded.

**Proposition 3 (per-step RMS form) [paper].** For g = Σ_j(a_j sin x_j − 2b_j cos x_j) and its translates
by δ/ℓ, δ ∈ [0, 1)³, the prepared slice has
d = λ(α(x) ⊕ −α(x)) + μ(β(x) ⊕ β(x)) + O(A/ℓ³) + O(1), α_j = a_j cos x_j + 2b_j sin x_j,
β_j = b_j cos x_j − (a_j/2) sin x_j, with α(0) = a, β(0) = b and ∂α_j/∂x_j(0) = 2b_j. If RMS D(1) = o(μ)
uniformly over the class, averaging over δ turns the lattice sums into integrals, and the change of
variables a = α(x) (nondegenerate for b_j ≠ 0) with the uniform Lipschitz bound in b gives
∫|Ψ_n(a, b)|²w(a)da → 0 for continuous w supported in |a|_∞ < 1/2, |b|_∞ < 1/4. This is J in
L²_loc(a), locally uniformly in b, which gives the plan's J (almost every a) along subsequences.

**C-SCALE [exact C1, C2].** F_{2/5}(x) = nint((Σx + 2x_(1) + 2x_(6))/5) lies in T:
- (i)–(iv) hold exhaustively on [−3, 3]⁶;
- the universal statement is immediate (shift by c adds 10c/5 = 2c; min, max and Σ are monotone and
  O_h-invariant; negation exchanges min and max);
- it has no ties, since 5 is odd.

For generic a its limit is Ψ = (4/5)b_{k(a)} − (4/15)Σb, with k(a) the axis of largest |a_j|. At
a = (1, 0.3, 0.2), b = e₁ this is the response (6/5)μ against (2/3)μ. At a = 0, b = e₁ it gives
F(μ(e₁ ⊕ e₁))/μ → 4/5 against 2/3, so it is not AL. Its sup and per-step forms fail, as the plan requires.
The limits Ψ of RZ (0) and of the T_os members (2b_{k_j(a)} − (2/3)Σb, with k_j the axis of j-th largest
|a_j|) are checked at three points each, with μ·|Ψ_n − Ψ| ≤ 3 for ℓ = 8, …, 256 (C2).

## 4. Step 2: the horizon form

The plan's route (the quasi-linear limit compared with the wave equation on the C-PW superposition, with Lemma 3 for the remainder, and a Step 3 bootstrap against rough accumulated error) needs the defect on the visited states, which τ does not control. It is replaced by the weak route of Lemma 4, and the bootstrap by the named condition R2.

**Lemma 4 (weak defect) [paper; identity exact C5].** For any rule and any trajectory with e = φ − φ^lin,
e(0) = e(1) = 0, D(t) = e(t+1) − Le(t) + e(t−1). For χ ∈ C_c^∞((0, √3) × 𝕋³), summation by parts in t
and i (L symmetric) gives
Σ_{t,i} χ(t/ℓ, i/ℓ)D_i(t) = Σ_t⟨χ_{t−1} + χ_{t+1} − Lχ_t, e(t)⟩. The second difference in t and
(2 − L)χ = −(1/3)Δ_lat χ are bounded by K_χ/ℓ², K_χ = ‖∂_s²χ‖_∞ + (1/3)Σ_j‖∂_j²χ‖_∞. Hence
(1/(TNμ))|Σχ D| ≤ K_χ·τ(T).
So τ → 0 forces the defect to vanish weakly at the observer's scale. The converse fails: a field r with
|r| ≤ Kμ changes τ by at most K/ℓ² and D by up to (10/3)Kμ (Lemma 0). Roughness at the curvature
amplitude μ is invisible to τ and to any readout of relative precision o(1).

**Proposition 5 (the trajectory condition R2) [paper; symbol inequality kernel-checked, `JetT.sym_bound`; C7].**
- Condition **R2**: sup over the class and over t ≤ T of RMS_i osc_{j∼i} e_j(t) = o(μ). Status: open, a property of each rule's dynamics; proved below for rules with bounded defect along A/ℓ³ → ∞. R2 bounds more than roughness: osc_i ≥ max_s|e_{i+s} − m_i|, with m_i the neighbour mean, and Σ_s|e^{is·k} − c|² = 6(1 − c²), so RMS osc e ≥ RMS_k(sin ω(k)·ê(k)). On a torus of side 2πℓ, the modes k ≠ 0 with c(k) ≥ 0 have sin²ω ≥ (1 − cos(1/ℓ))/3, so R2 bounds that part of e by o(A/ℓ), a factor ℓ below what τ → 0 requires. Under R2, τ → 0 adds control only of the spatial mean of e and of its modes with c < 0. A smooth error between A/ℓ and o(A) violates R2.
- The symbol of e_{i±e_j} − (1/6)Σ_{k∼i}e_k is e^{±ik_j} − c, with c = (1/3)Σ cos k_m. It satisfies
  |e^{ik_j} − c|² = 1 − 2c cos k_j + c² ≤ 6(1 − c²) = 6 sin²ω, kernel-checked as `JetT.sym_bound` for
  cos k_m ∈ [−1, 1]. Paper proof: for c ≥ 0 use cos k_j ≥ 3c − 2, so
  the left side is ≤ (1 − c)(1 + 5c) ≤ 6(1 − c²); c < 0 is symmetric.
- With |U_n(cos ω)| ≤ 1/|sin ω| this gives RMS osc U_n f ≤ 12 RMS f. For a rule with sup|D| ≤ δ₀,
  e = ΣU D gives RMS osc e(t) ≤ 12δ₀t.
- For RZ (δ₀ = 1/3), R2 holds along every family with A/ℓ³ → ∞. R2 is therefore not vacuous: the
  known positive meets it.
- The linear evolution ν of the initial rounding residuals has RMS osc ν ≤ 12, which is o(μ).

**Theorem 6 (conditional characterization) [paper].** Let F ∈ T, H-ARCH, R-SITE, families with
ℓ → ∞, A/ℓ² → ∞ (with 2πℓ ∈ ℤ for the trigonometric profiles).

(⇒) If τ(⌈ℓ√3⌉) → 0 and R2 holds, then J_w: for every b with |b|_∞ < 1/4 and every continuous w
supported in |a|_∞ < 1/2, ∫w(a)Ψ_n(a, b)da → 0.
*Proof.*
1. By Lemma 0, |D(φ(t))_i − [F(r_i) − Σr_i/3]| ≤ (5/3)(osc_{j∼i}e_j + 1), with r_i = round(d^lin_i). The
   right side is o(μ) in RMS by R2.
2. For the profiles of Prop. 3, φ^lin is the lattice evolution of a finite sum of axis plane waves plus ν.
   Its differences are θ(t)[λ(α ⊕ −α) + μ(β ⊕ β)] + O(A/ℓ³) + d(ν), with θ(t) = cos((t − 1/2)ω)/cos(ω/2)
   the common time factor.
3. Lemma 4 then gives (1/(TN))Σχ(t/ℓ, i/ℓ)Ψ_n(θα, θβ) → 0.
4. Localize χ near small s₁ > 0 and near a point.
5. Average over sub-lattice translates of the profile.
6. Change variables a = θα(x), replace θβ by b within the support using the Lipschitz bound in b, and
   combine by a partition of unity with radius r → 0 after n → ∞. □

(⇐) If R2 holds and Ψ_n(∇U, B) → 0 in L² over the space-time support of the target trajectories
(trigonometric profiles), then the space-time RMS of D over t ≤ T is o(μ). EL Lemma 3's first
inequality, with Cauchy–Schwarz in s, then gives τ ≤ T²o(μ)/A → 0. For general C⁴ profiles the same holds given P7's lattice-continuum consistency
estimate, which is not re-proved here.

*Transfer to R-BLOCK(b), b/ℓ → 0 [paper].* Lemma 4 holds with τ_block in place of τ, plus
(b/ℓ)·RMS_site(e)/A. If the site-level error stays O(A) in RMS, Theorem 6 (⇒) transfers.

**Corollary [paper; C2, C4 exact].** For each of TOS1, TOS2, TOS3, F_{2/5} and F_cpw (Prop. 7), the
limit Ψ is continuous and nonzero on an open set of (a, b) away from ties. Since Ψ_n → Ψ off ties and
|Ψ_n(a, b)| ≤ 4|b|_∞ + O(1/μ_n) for every F in T (Lemma 0, and F = 0 on V_−), J_w fails. Under the
hypotheses of Theorem 6 (H-ARCH, H-WIN, H-READ, R-SITE, 2πℓ ∈ ℤ), along every family with ℓ → ∞ and
A/ℓ² → ∞, τ(⌈ℓ√3⌉) → 0 and R2 do not both hold. For RZ both hold along A/ℓ³ → ∞.

## 5. Step 3, the members, and the controls

**Proposition 7 (members of T) [paper; C4 exact].**
- *F_cpw = nint(Σ/3 + κG₁), κ = κ₀√2, κ₀ > 0 rational and small.* Here
  G₁(d) = Σ_j c′_j(â)(s_j − s̄)·|a|²/(|a|² + |s − s̄|²), with a and s the antisymmetric and symmetric
  parts of d, n_j² = a_j²/|a|², and c′_j = (1 − 3p₄)n_j⁴ + (3p₆ − p₄)n_j² + γ, where
  γ = −p₆(1 − 3p₄) − (3p₆ − p₄)p₄, p₄ = Σn⁴ and p₆ = Σn⁶.
  - Σ_j c′_j = 0 and Σ_j c′_j n_j² = 0 (exact on 300 directions; algebraic by construction), and
    c′ = (−1/648, 1/324, −1/648) at n² = (1/2, 1/3, 1/6).
  - G₁ depends on (a, s − s̄) only, is homogeneous of degree 1 and is C¹ off the origin, so it is
    globally Lipschitz. For small κ₀, Σ/3 + κG₁ is strictly increasing in each slot.
  - With κ irrational, Σ/3 + κG₁ is never a half-integer at integer points: it would force G₁ = 0 and
    Σ/3 ∈ ℤ + 1/2. Hence nint gives a member of T (odd, covariant, O_h-symmetric).
  - On plane-wave configurations (b ∝ n²) its response equals the target exactly.
  - At the C-PW superposition point (n₁ = (1,2,2)/3, n₂ = (2,3,6)/7, rational phases) its limit Ψ is
    nonzero, and so are those of TOS1 and F_{2/5} (C4).
- *F_tan = nint(Σ/3 + κG₂)*, with G₂ = Σ_j(a_j² − |a|²/3)(s_j − s̄)|s − s̄|²/(|a|² + |s − s̄|²)².
  - Smooth off the origin and homogeneous of degree 1, so F_tan ∈ T by the same argument.
  - Its response at (λa, μb) is O(μ³/λ²), so J holds: decay (μ/λ)² checked exactly.
  - It vanishes where s = s̄ (on V_− + ℝ·1, among other points) and is nonzero of order |d| on an open
    set (exact value 3/140 at d = (3, 1, 0, −1, 2, 5)), so it is not AL. J does not imply AL.
  - By Theorem 6 (⇐), F_tan has τ → 0 under R2: a positive for a rule nonlinear even asymptotically,
    conditional on R2.
- *BD ⇒ AL and BD ⇒ J (immediate).* BD gives τ → 0 unconditionally (EL Lemma 3). Whether AL implies J
  is not decided.

**Controls (plan §6).**

| Control | Required | Result |
|-|-|-|
| KA-RZ | RZ positive | positive unconditionally (EL Theorem 6); J holds; R2 holds along A/ℓ³ → ∞ (Prop. 5). Green |
| KA-TOS | T_os negative at the horizon | negative at the horizon under R2 (Corollary); per step unconditionally (EL Theorem 9; C2 at generic a). Not reached at the horizon unconditionally (gap G-R); EL Theorem 9 is per step, so no horizon known answer existed, and no verdict line rests on the unconditional horizon form |
| C-SCALE | F_{2/5} ∈ T fails in sup and per-step forms | in T (C1 and paper); fails both (§3). Green |
| C-PW | positive must hold on a non-symmetric two-plane-wave superposition; report the isotropic member | no positive is claimed beyond the conditional P-TAN case, whose J holds on all configurations; F_cpw exists in T, matches the target on every plane wave, and violates J_w, with nonzero limit Ψ at the C-PW superposition point (C4), so under R2 it is negative on the class; a horizon bound on the C-PW superposition profile itself is not derived. Reported |
| C-ATTR | voids a P-EM | no P-EM claimed; not triggered |

The exact checks end `ALL CONTROLS GREEN`. A first run failed one check because its G₂ test point had
s − s̄ = 0, where G₂ vanishes identically by construction. The check is an existence witness; the point was replaced by (3, 1, 0, −1, 2, 5), which has s − s̄ ≠ 0, and no statement changed.

## 6. §A.31 pass and Lean

**Adversarial pass.** The favourable branch (F_tan, P-TAN under R2) was pressure-tested:
1. *Does it rest on J?* Yes, and J is microscopic linearity of the response along V_− at the amplitude
   scale (first order in curvature), not an emergent property. The positive is recorded as conditional
   on R2, not as P-TAN.
2. *Plane-wave trap.* F_cpw shows that plane-wave tests do not detect every J violation (the T_os members are detected on axis plane waves, EL Theorem 9).
3. *Is R2 vacuous?* No: RZ meets it (Prop. 5).

**Gem classification (§A.31).** ELABORATING. The plan named the smooth-trajectory assumption as the one most likely wrong (plan §10) and rough accumulated error as the obstacle (plan §7, Step 3); the strong-convergence hypothesis of Lax and Wendroff's theorem plays the same role. This unit gives it a quantitative form, R2. The
observer's trajectory error τ is blind, by a factor ℓ², to microscopic roughness at the curvature
amplitude μ = A/ℓ², and that roughness can change the defect by order μ (Lemma 0, Lemma 4). So the
necessity question for class T reduces to a dynamical one: does a J-violating rule's own dynamics, from
smooth data, generate sub-curvature roughness that cancels its defect weakly? Assumption-watch marker:
any necessity argument for observer-level wave laws read from smooth trajectories should state whether
it uses R2.

**Lean (§A.47 item 5; owner direction, #914 comments 7463135846 and 7463209684).** Step 2 yielded one
finite lemma, which Lean proved in a general form (any number of neighbours, any covariance factor
k ≥ 0) with the sharp constant. The formalization exposed which hypotheses the bound uses: monotonicity
and covariance only, not oddness or symmetry. It also identified the natural seminorm: the neighbour
oscillation, under which the checkerboard mode is invisible. That seminorm is the one R2 uses.
The symbol inequality of Prop. 5 is kernel-checked as `JetT.sym_bound`. `#print axioms`: `propext`,
`Classical.choice`, `Quot.sound` for all four theorems. No `sorry`,
`admit`, `native_decide` or added axiom.

Not formalized:
- Lemma 4: a standard discrete Green identity, whose finite form carries no hypothesis beyond its stated
  boundary terms; checked exactly in C5.
- Theorem 6: rests on Riemann-sum and change-of-variables limits for which the lattice-propagator
  infrastructure is absent (§A.41).

**Preserved results (plan §4).** No contradiction: EL Theorems 1, 5, 6 and 9, Lemmas 2–4 and P7 are used
or reproduced; BLOCK-TYP is not used.

## 7. Verdict (plan §6)

- **N: not established.** (Θ⇒) is proved per step (Props. 2 and 3) and, at the horizon, only under the
  trajectory condition R2 (Theorem 6 (⇒), weak form J_w). Class T contains J-violating members:
  TOS1–3, F_{2/5} and F_cpw. Hypotheses: H-ARCH, H-WIN, H-READ; R2 for the horizon statement.
- **P-TAN: not established.** F_tan (J, not AL) has τ → 0 under R2 only. Unconditionally, (Θ⇐) is
  proved under BD alone.
- **P-EM: not established.**
- **Outcome under the rule: undecided,** with named gap G-R. Under R2: τ → 0 forces J_w for the axis-wave profiles of Prop. 3
  (Theorem 6 (⇒)); J in L² along the target trajectories gives τ → 0 (Theorem 6 (⇐)); members with J_w
  but not J in L² are not decided. J does not imply AL (F_tan), and plane-wave tests do not detect every
  J violation (F_cpw). R2 itself bounds the smooth non-constant part of the error by o(A/ℓ) (Prop. 5),
  so under R2, τ → 0 adds control only of the spatial mean and the rough modes of the error. Without R2, Lemma 4 shows that τ → 0 constrains the defect only weakly, at a resolution
  coarser than the curvature amplitude by a factor ℓ².
- **Owner criterion.** Not met in either direction. Within class T and smooth readouts, every proved
  route to observer-level mixing passes through J, the rule's own linear response at the amplitude
  scale (F_tan shows that asymptotic linearity is not needed). No J-violating member has been shown to
  mix.

**Named gaps.**
- G-R: whether, for a J-violating member of T (F_{2/5} is the designated test member), τ → 0 can hold
  without R2. R2 can fail through roughness of amplitude of order μ or through a smooth error between
  A/ℓ and o(A). The question is whether the member's dynamics from smooth data produces such an error
  whose defect cancels the J-defect weakly (P-EM), or whether τ stays bounded below (N). A decision needs either a stability estimate for the
  member's dynamics or a construction. An exact integer simulation of F_{2/5} on axis plane waves would
  be an exploratory computation, which the plan reserves for the owner's approval.
- Whether AL implies J.
- (⇐) for general C⁴ profiles rests on P7's consistency estimate.

## 8. Record

| File | Content | SHA-256 |
|-|-|-|
| `PLAN.md` | plan as posted | `2a81fedb641bf1813da81806168e6c37e1e2b09379679f5f1c53fafb52797239` |
| `comp/checks.py` | checks C1–C7 (standard library, exact, seeded) | `ede51176a3e1d937a2ed28260912715d59bad341a018f76d26d6dffdacbd34c9` |
| `comp/checks_output.txt` | its output | `2396b68503dc2f22c78c91857c1e48acb40935be42aa7f7449c437c7fbeca8ee` |
| `lean/OscLipschitz.lean` | Lemma 0, its sharpness, and the symbol inequality of Prop. 5 | `5d0cbdfa53cd37eb7362ca625fcfac44b7463c316b089312a5a8d01e925a4c64` |
| `lean/lean_output.txt` | compiler output with `#print axioms` | `9f2139b11be0d82b088f11a2b7ba52b592acd017720873ba8582fb52c8e1d87a` |

Replay:
- `python3 -I checks.py > checks_output.txt` in `comp/` (about five seconds). Two runs gave
  byte-identical output.
- `lean OscLipschitz.lean` (v4.33.0) in `lean/`, with `LEAN_PATH` set to the prebuilt Mathlib of
  `verification/lean-mathlib` at the base commit. No lake build.

Off-`main` references: the plan and authority comments on #1049 and #914, and the BLOCK-TYP branch, all
provenance. No claim rests on off-`main` content.
