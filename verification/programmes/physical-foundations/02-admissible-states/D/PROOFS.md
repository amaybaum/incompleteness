# D: proofs
Units: cell a = 1, tick 1. k̂ᵢ² = 2−2cos kᵢ, K = Σ₃k̂ᵢ² = k² − Σkᵢ⁴/12 + …. "Speed" = limiting speed of a wave at M ≪ k ≪ 1. Records used: O3–O6 (one-constituent), T1–T3 (speed), P6, P8 (law).

## T1. Exchange needs non-commuting charges
**Hypotheses.** (a) 𝔤 = Lie algebra of conserved charges, acting on waves by ρ. (b) Link fields are A^X, X ∈ 𝔤, linear in X, with ρ(Y)A^X = A^{[Y,X]}: the link field transforms as the charge it couples to. (c) T is linear and invertible, commutes with the law, and T⁻¹QT = ρ(P) for a P ∈ 𝔤: conjugation maps charges to charges.
**Statement.** If ψ = T A^Q has ρ(Q)ψ ≠ 0, then [P,Q] ≠ 0.
*Proof.* ρ(Q)TA^Q = Tρ(P)A^Q = T A^{[P,Q]}. If [P,Q] = 0 this is T0 = 0. ∎ (Lean: `exchange_needs_noncommuting`; no axioms.)
**Corollaries.** (1) 𝔤 abelian, or Q central: photon and Q-charged wave cannot be exchanged. (2) 𝔤 is non-abelian; ψ's charges are eigenvalues of ad Q, so differences of the charges in the defining space. For links in SU(K): entry (a,b) has charge q_a−q_b. A "fundamental" of a block is an off-diagonal block. (3) If T also commutes with the rotations about k, ψ has the photon's two helicities ±1. (4) If T is exact and keeps the background, ω_ψ(k) = ω_A(gk) with g the net symmetry in T, so ψ is massless. Contrapositive: massive charged wave + massless photon ⇒ no exact T, or a background that T moves.
**Dropped hypotheses.** Invertible → supercharge (O6, O7). Charges to charges → T⁻¹QT is still a conserved operator, under which the photon is charged, but outside 𝔤; enlarge 𝔤 and the theorem applies. Exact axis exchange (four space axes) replaces (3): partners may be A₄. Relation to O6: its hypothesis "one null line" is the case of one abelian link field on three axes. T1 does not use a linear regime of matter, only of ψ.
**Not covered:** symmetries that act only after averaging.

## T2. No time–space symmetry protects a cone in a local real-time law
**Hypotheses.** Law on Z^{1+d}, d ≥ 2, translation invariant, each equation relates a finite set S of space-time cells, S−S spans R^{1+d}. G = linear parts of all net symmetries that map the law to itself; each maps S to a translate of S. G keeps one cone {Q = 0}, Q of signature (1,d).
**Statement.** G is finite, and there is a linear form ℓ, timelike, with ℓ² invariant under G. So Q + sℓ² is G-invariant for every s: G alone permits a second wave with another speed in the frame of ℓ.
*Proof.* g permutes the finite set S−S, which spans; so G is finite. gQ = λ(g)Q. For d ≥ 2, −Q has another signature than Q, so λ > 0; finite order gives λ = 1. So G is a finite subgroup of O(1,d). Let ε(g) = ±1 tell whether g keeps the future. Take v timelike, future. u = Σ_g ε(g)gv is a sum of future timelike vectors, so timelike and not 0, and gu = ε(g)u. Put ℓ(x) = Q(u,x). Then ℓ(gx) = ε(g)ℓ(x). ∎
**Special case (Lean):** exchanging t with x sends a x-form to a·x² − b(t²+y²) = λ(at² − b(x²+y²)). The y-term gives λ = 1, then the t-term gives a = −b. Impossible.
**Dropped.** d = 1: x(t+1)+x(t−1) = x(n+1)+x(n−1) has the swap, with λ = −1; ω²+k² is then not allowed. Finite range: integer Lorentz groups are infinite and have no invariant ℓ². Real time: for a weight exp(−S) on Z⁴ with equal steps the form is definite, the four-axis group is irreducible on R⁴, one invariant only (recorded T2).
**Says nothing about** a symmetry that exchanges the two *species*; or about equality by an accident or flow.

## T3. C2: larger link matrix, three axes, separate order field
Linearise at U = 1, |Φ| = v. For a broken direction let θ be the phase of Φ, A the link field, D = ∇θ − A, μ² = g²v²α. Force law with equal strengths:
A″ = −κ curl*curl A + μ²D, θ″ = α div D, where f″ = f(t+1)−2f+f(t−1), div = −∇*.
Then D″ = α∇div D + κ curl*curl A − μ²D, and curl D = −curl A. With g_j = e^{ik_j}−1 (Σ|g_j|² = K), curl*curl = K·1 − (projector on g)·K.
- Transverse to g (two): X = κK + μ².
- Along g (one): X = αK + μ².
X = 4sin²(ω/2). ∎ Checked numerically at random k (chk.py).
So for M ≪ k ≪ 1 the third polarisation has c² = α (times tick units), the photon κ. No symmetry of the law relates α and κ: V in P8 has them as independent numbers. **p = 0 at order g⁰.** Loops then carry α−κ into the other two *(argued: order (coupling)·(α−κ))*.
*General reading:* a massive spin-one wave has three polarisations, its massless exchange partner two. The third comes from the order field. So the order field must sit in the same multiplet as the links. With link variables only, this means a fourth link direction, or a composite order field (not examined; none is given).

## T4. C1: link-only law with four equal axes, ring of N
**(a) Free spectrum.** Background U_i = 1, U₄ = diag(e^{iθ_a/N}). All loops within a square are 1, so it is an exact static solution with E = 0. Transport multiplies the (a,b) entry of a neighbour's disturbance along the ring by e^{i(θ_a−θ_b)/N}. So the (a,b) entry obeys the free law with fourth momentum φ = (θ_a−θ_b+2πn)/N:
A″ = −κ curl*curl A in four directions, eigenvalue κ(K+φ̂²) three times (transverse to g ∈ C⁴) and 0 once (gauge direction). ∎ Checked numerically.
- φ = 0: two photon polarisations and one neutral scalar A₄, all X = κK.
- φ ≠ 0: three polarisations, all X = κ(K+φ̂²). A massive spin-one wave. A₄ is its longitudinal part. Hence twisted charged modes are not separate scalars.
**(b) Limiting speed.** ω² as a function of X: X = 2−2cos ω, dω²/dX = ω/sin ω. At k = 0, ω = m with 4sin²(m/2) = κφ̂². So the coefficient of k² is κm/sin m, against κ for the photon. **c_m²/c² = m/sin m = 1 + m²/6 + …, δc/c = m²/12 + …** ∎ Even in φ by the reflection of the fourth axis, so p = 2 exactly, no p = 1.
Limit δc/c = 5e-15 ⇒ m = 2.45e-7; tick = √κ a/c, a = √(6σ)l_P ⇒ M = m M_Pl/(√κ√(6σ)) = 2.4e12/√σ GeV at κ = 1/4; N = √κθ/m = 2.0e6 θ. For 1e-21: 1.1e9 GeV, 4.6e9 θ.
**(c) k⁴ terms.** ω² = X + X²/12 + X³/90 + …. Photon: ω² = κk² − κΣkᵢ⁴/12 + κ²k⁴/12, that is c²k²[1 − (k²/12)(Σnᵢ⁴ − κ)]. Average Σn⁴ = 3/5: A = (3/5−κ)/12. κ = 1/3: 1/45, the recorded value ✓. Massive partner, coefficient of k⁴: −(m/sin m)κΣnᵢ⁴/12 + κ²(sin m − m cos m)/(4sin³m). Difference to the photon: **m²[−κΣnᵢ⁴/72 + κ²/30] + O(m⁴)**: zero for m → 0.
**(d) No cancellation.** Linear stability needs X ≤ 4 at the corner: 16κ ≤ 4. Σnᵢ⁴ ≥ 1/3. So Σn⁴ − κ ≥ 1/12 and ω²/c²k² ≤ 1 − k²/144 + O(k⁴). ∎ In general k⁴ and Σkᵢ⁴ are both invariant under the cube group, so no net symmetry can forbid a common term.
**(e) One number or two.** The square energy is a class function w of the loop. Its quadratic part on su(K) is one multiple of Tr F², because su(K) is simple. On u(K) it is a Tr F² + b|Tr F|²: the overall phase has its own speed.

## T5. Homogeneous flow
**Statement.** Let δ(μ) ∈ R^n be small speed shifts with dδ/ds = Γ(s)δ, s = ln μ, Γ(s)·(1,…,1) = 0 (a common shift is a change of time unit). If |δᵢ−δⱼ| ≤ r at s₀, then |δᵢ−δⱼ|(s) ≤ r·exp(2∫‖Γ‖_∞) for all i, j.
*Proof.* Put δ = δ₁·1 + η, η₁ = 0. η′ = Γη − (Γη)₁·1, |η|_∞ ≤ r at s₀, ‖η‖′ ≤ 2‖Γ‖‖η‖; Grönwall gives |η| ≤ r exp(2∫‖Γ‖); differences are at most twice that, or repeat with i in place of 1: |δ_j−δ_i| = |η_j| based at i ≤ r exp(2∫‖Γ‖). ∎
**Use.** One multiplet at M, all marginal coefficients equal there up to C(Ma)^p ⇒ the same power below. Two classes with r₀ ≠ 0 independent of M ⇒ the solution is linear in r₀, so generically a p = 0 term (O4b). For C1 all fields come from one Tr F²; r = O((Ma)²) by T4 and O5 in the state named in T7. Taking the linear flow as the correct description at small mismatch is *argued* (power counting, weak coupling, a long-wave regime that looks the same to moving observers).

## T6. C3: weight with equal steps
Free: Σ₄k̂² + m² = 0 at k₄ = iE: 4sinh²(E/2) = K + m². E² = X − X²/12 + …: light and massless scalar have E² = k²[1 − (k²/12)(Σnᵢ⁴+1)], average 2/15. Massive: c_m²/c² = m/sinh m, δc/c = −m²/12: p = 2.
Naive fermion: sinh²E = Σsin²kᵢ: E² = k²[1 − (k²/3)(Σnᵢ⁴+1)], average 8/15. Limiting speeds equal, k⁴ terms different by 2/5 (ka)². ∎
Interaction: every rank-two or F² term invariant under the four-axis group is a multiple of the Lorentz one (recorded T2; F_{μν} up to F F̃), for every coupling and also with an order field that is a scalar. So limiting speeds agree with no p = 0 term, if a long-wave regime exists. *Price:* no step rule; the motion comes from the weight's transfer operator. No local deterministic law is given for it.

## T7. The recorded N⁻² depends on the noise (computed / argued)
Method of O3, O5: one charged scalar, F = Σ₄k̂², Z³ × ring, antiperiodic. Vacuum noise (action ½ per oscillator): integrands F_z²/(16F^{5/2}), F_xxF_yy/(48F^{3/2}), F₄²/(16F^{5/2}), F_xxF₄²/(32F^{5/2}).
Equal energy T per oscillator: action T/ω instead of ½ gives F_z²/(8F³), F₄²/(8F³) (electric). Magnetic: free energy g(F) = T ln F per complex mode in Z_B = −(1/12)∫g″F_xxF_yy, and after one partial integration along the ring (1/12)∫g‴F_xxF₄²: F_xxF_yy/(12F²), F_xxF₄²/(6F³).
D = (Z_B4−Z_E4) − (Z_B−Z_E), summed over ring momenta (ring.py; grid changed, digits stable):

| N | vacuum D·N² | equal energy D/N |
|---|---|---|
| 4 | −0.00949 | 0.00211 |
| 8 | −0.00639 | 0.00253 |
| 16 | −0.00585 | 0.00261 |

c₄²−c_A² = g₄²D, g₄² = g₀²/N. Vacuum: g₄²N⁻² (control: equals the record). Equal energy: 0.0026 g₀²T, no power of N.
*Why:* in four space dimensions the equal-energy loop is scale-free: momenta ~1/R contribute at order one. The vacuum's contribution cancels there because its long-wave noise looks the same to moving observers; equal energy picks a rest frame.
*Limits.* A scalar loop, not the links' own loop. Mixed prescription (fixed action for E, free energy for B); the scaling follows from power counting, the coefficient only from the prescription.
*Uniform counting state:* for U(1) links with E taken mod 2π the uniform law is kept and makes consecutive slices independent, so no wave at all. (θ′ = θ+E′, E′ uniform and independent of θ.) For SU(K) not worked out.

## Not proved
Bounded interacting motion with waves (C1); C1 own loop; whether ω⁻¹ noise can be stationary; any spin-½ partner.
