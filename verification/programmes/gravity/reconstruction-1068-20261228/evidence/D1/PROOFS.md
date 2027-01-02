# Proofs, direction 1

## 0. Definition that excludes the empty solution
For *any* law with *any* local link field D, h := div D/κ is a conserved density with current (D−D')/κ. So "div D = κh" alone says nothing. (Same gap as in B, Theorem 2, found by K2: K = D.) Nothing below uses that theorem.
**Genuine self-source** means:
(i) h_n is a finite-range density on the *full* state space, including states that violate the constraint, and H = Σh_n *generates the motion* there. So H isn't a boundary term.
(ii) κ ≠ 0, D is an independent variable, and h contains D.
(iii) G_n = div D_n − κh_n is constant in time at every n: *strongly* on all states, or *weakly* on the allowed set.
h := div D/κ fails (i): its sum is a boundary term and moves nothing.

## 1. Theorem 1 (exact condition)
Hamiltonian law, finite range, link pairs {A_l, D_l} = 1, matter with its own brackets, H = Σh_n. Then (iii, strong) holds iff H is unchanged by the flow of every G_n. That flow shifts the offsets A on the links at n by a gradient and at the same time carries the system along the flow of −κh_n.
*Proof.* dG_n/dt = {G_n,H} = −(change of H under the flow of G_n). ∎
So a law can feed on its total energy exactly when the clock of each cell can be moved separately, with A as the clock offset between neighbours. *Consequence:* on states with G_n = c_n, H is a surface flux plus a constant.

## 2. Theorem 2 (existence)
Continuous space R^d, time t. D_i = ∂_i − A_i∂_t. Take any L built from φ_a, φ̇_a, D_iφ_a, Ȧ_i and F_ij = D_iA_j − D_jA_i. Under t → t+χ(x): δφ = χφ̇, δA_i = χȦ_i + ∂_iχ. Then δ(D_iφ) = χ∂_t(D_iφ), δF = χḞ, so δL = χL̇. Noether, for arbitrary χ(x): h − ∂_iΠ_i is constant in time at each x, with Π_i = ∂L/∂Ȧ_i and h = Σπφ̇ + Π·Ȧ − L. ∎
With kinetic term (s/2κ)Ȧ²: Ȧ = sκΠ, field energy sκΠ²/2 is part of h, and matter's energy alone isn't conserved. h generates the motion on all states. (i)–(iii, strong) hold.
Symbolic check (`sym.py`, d = 2, with φ⁴ and F² terms): d/dt(h − div Π) is identically a combination of the field equations. Control with an extra term A₁φ fails.
c(x) = h − div Π is a constant of the start. Adding a constant to h only changes c.

**Domain.** π = (1−A²)φ̇ + A·∂φ, so the law is regular for |A| < 1. In general a wave of kind a obeys ω = W_a(k + Aω). This is uniquely solvable for all k if |A|·sup|W_a'| < 1. For W = K²/2m the equation has no real solution when kA > m/2 (A along k, k > 0), however small A is. *So in this class a bounded signal speed is needed.* Under constant Ȧ the limit is reached after time ~1/|Ȧ|. On states with G = 0 one can re-synchronise by A → A+∇χ(x,t) together with a rate N(x,t) = 1+χ̇-type factor; otherwise the law ends there.

## 3. Theorem 3 (production and response)
*Production:* the flux of Π through a closed surface is the total h inside minus ∫c, for every kind.
*Response:* uniform A with Ȧ = g, weak wave packets of any shift-covariant matter: k is constant, K = k+Aω, ω = W(K; g). At A = 0: dK/dt = ωg. Per packet the push is (energy)·g, for every kind, radiation included. With div g = sκ(h − c), both halves have the same κ. ∎
*Not covered:* momentum/velocity = K/W'(K) = ω/c² needs W² = c²K² + m², which is a further input. Non-minimal couplings alter W(·; g), not the term ωg.
*Sign:* neighbours of positive energy: s = +1 pushes apart, s = −1 pulls together.

*Second conserved scalar N (charges n_a).* Use D_i = ∂_i − A_i(∂_t + iμn_a). The law is unchanged under t → t+χ(x) with phase factor μn_aχ. Now h + μν − div Π is constant, for every μ. So preservation permits every μ. μ = 0 is fixed only by demanding that the *generator* is the source.

## 4. Static states, s = −1
Rate N = e^u, L = N[L_m(φ̇/N, ∂φ) − (∂u)²/(2κ)]. Varying u: Δu = κ(h_m − (∂u)²/(2κ)): source = total energy. With w = e^{u/2}: Δw = (κ/2)h_m w. (Einstein's static theory of 1912, known.) Hence for bodies with fixed local rest energy m_i: E = Σ m_i√N(x_i), always, and by stationarity dE/dm_i = N(x_i).

**4a. No relabelling.** General isotropic form Δu = κρ − a|∇u|², a ≠ 0: v = e^{au}/a gives Δv = κρe^{au}. The substitution makes empty space linear, but each source is weighted by e^{au} at its own place. Two small bodies in d = 3: flux energy = m₁+m₂ − 2aκm₁m₂/(4πr)+… depends on r. A relabelling Φ(Σe_i) with fixed e_i can't. The same holds for a(u) with a(0) ≠ 0.
**4b. a = ½ is forced.** dE/dm₁ = 1 − 2aκm₂/(4πr), N = 1 − κm₂/(4πr). Equality only for a = ½.
**4c. One dimension.** T_e(M) = M + e f(M), all e in an interval. T_eT_e' = T_e'T_e for all e, e' iff [f(M+ef(M)) − f(M)]/e doesn't depend on e, i.e. f is affine along each interval where f ≠ 0. Then 1+aM_out/b = Π(1+ae_i)·(1+aM_in/b) for f = b+aM: a function of a sum of fixed charges ln(1+ae_i)/a. ∎ So passing freely with fixed e means relabelling. The physical term f ∋ M² doesn't commute: such bodies must exchange energy when they pass, or can't pass.
In d ≥ 2 the role of commutation is taken by "flux doesn't depend on the arrangement"; by 4a it fails for every a ≠ 0.

## 5. Theorem 4 (price of attraction with one vector field)
Static quadratic field energy Q = ½∫ D̂*q(k)D̂ of finite range, cubic symmetry, d ≥ 2, one component per link. div D = ρ. Static interaction = stationary value. If distant sources of like sign attract with a 1/r tail (d = 3), then Q is negative for long transverse waves. In an infinite region the energy is unbounded below at arbitrarily small amplitude, with the constraint kept.
*Proof.* Finite range makes q continuous at k = 0; the vector representation of the cubic group is irreducible, so q(0) = s'·1. The stationary value is ½|ρ̂|²/(ℓ*q⁻¹ℓ) → s'|ρ̂|²/(2|k|²), hence tail s'ρ₁ρ₂/(4πr): attraction iff s' < 0. The *same* number s' multiplies transverse waves at small k. They have div D = 0, are free at first order, and their number grows with volume. ∎
Locality (continuity at k = 0) ties the transverse to the longitudinal part. *Escapes:* a field with more components, where q(0) has two independent numbers. For a symmetric tensor h_ij these belong to h_ij² and (trace)². General relativity uses this.
**5b. Dropping the transverse part costs locality.** Suppose curl D = 0 always, div D = κh, finite reach, d ≥ 2, and two states that agree in D and h at time t, are empty (up to D) near a far place x, and differ in the rate of the dipole moment of h (e.g. reversed velocities). Then D'(x) must differ, though the states agree within reach of x. Contradiction. ∎

## 6. Freezing
On G_n = c_n: H = flux/κ + const. If the offsets are declared unobservable (only quantities with {O,G_n} = 0 count), then {O,H} = 0 for every such O of an interior region: all of them stand still. If matter and A are observable relative to the cells' own time t, matter moves. N's F3 doesn't apply: its interior is free, here matter and D are tied. N's F7 doesn't apply: in a closed box with fixed flux every allowed state has the same H, so the heat-balance weight is flat.

## 7. Discrete ticks
Pairs (q_n,p_n), (t_n,−E_n), (A_l,Π_l). Tick = kick by a function c(q_n,q_m,θ), θ = t_m − t_n − A_nm, then in each cell the canonical step generated by any 𝒦_n(q_n,p_n,E_n,Π_out). Kick: ΔE_n = −c_θ, ΔE_m = +c_θ, ΔΠ_nm = +c_θ. Step: E, Π fixed. So E_n + ΣΠ_out − ΣΠ_in is constant, exactly, with finite reach, one-to-one. But E_n is a free, additive variable (a store that receives the field's energy). In the sense of 0(ii) h = E_n doesn't contain D: a relabelling.
*Why the genuine version is hard on a net.* Chain b–a–b', with the coupling of b and b' reading a's state at clock offsets: h_b = c(x_b, Φ_a^{κA}x_a). G_b and h_b' commute only if a's variables read by b and by b' commute at different times within the offset range. With finitely many degrees of freedom and analytic motion they then commute at all times, so a never passes anything from b to b'. *Only this construction is excluded.* A strict internal signal delay (continuous space, or ticks) avoids it.

## 8. Causal boundaries, s = −1, static
Vacuum: N = w², w harmonic. On any smooth piece of boundary with w = 0: ∂N = 2w∂w = 0, so κ_surface = 0, for every shape. Round: w = 1−b/r, E = 8πb/κ, A = 4πb². Then dE ≠ 0, while K·κ_surface·dA = 0 for every K. ∎ Finite matter held outside radius L doesn't form it: a thin shell has w_inside = 1/(1+κμ/(8πL)) > 0 and E < 8πL/κ.
For general a: N = w^{1/a}, κ_surface is 0 for a < 1, infinite for a > 1, and 1/b for a = 1. With a = 1, E_flux = 4πb/κ and dE_flux = κ_surface dA/(2κ), i.e. K = 1/(8πG) for κ = 4πG. But then E_flux isn't the conserved price: dE/dm ≠ N by 4b.
