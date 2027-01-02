# Proofs, direction 21 (one author, unreviewed)
Basic rule F(p,y) = (y, Sy − p) on Z^d or a torus with sides L_i, contents in Z/q (or any finite abelian group V), S = sum of the 2d neighbours. E = Σ h_n, h_n real or complex, may differ from cell to cell; each h_n reads p and y in a box. W = largest box width along axes 1 and 2. On Z^d the boxes have one common finite size and "E(c)" is used through differences of states that differ in finitely many cells.

## 1. Characters
χ_{u,v}(p,y) = exp(2πi(⟨u,p⟩+⟨v,y⟩)/q), (u,v) of finite support. χ_{u,v}∘F = χ_{F*(u,v)}, F*(u,v) = (−v, u+Sv). So v_{t+1} = Sv_t − v_{t−1}, u_t = −v_{t−1}: the same rule.
Put Ê(χ) = Σ_n ĥ_n(χ) for χ ≠ 0: a finite sum, 0 unless χ lies in one of the boxes. For a change g: E(c+g) − E(c) is a finite sum with coefficients (χ(g)−1)Ê(χ). So all Ê(χ) = 0 (χ ≠ 0) iff E is constant. If E∘F = kE + b, k ≠ 0, compare the coefficients of E(Fc+Fg) − E(Fc) and k[E(c+g) − E(c)], with g such that χ(g) ≠ 1: Ê(χ) = kÊ(F*χ). **So "Ê ≠ 0" is unchanged along the whole orbit, both ways in time, and every member of the orbit lies in some box.**

## 2. Lemma (fronts)
Let N_t = largest x_1 on supp v_t ∪ supp v_{t−1}, v not identically 0. M_t = largest x_1 on supp v_t.
*If M_t ≥ M_{t−1}, then M_{t+1} = M_t + 1.* On the level M_t+1, Sv_t has only the contribution of the neighbour one step back along axis 1: the top layer of v_t itself, moved, with coefficient 1, not 0. v_{t−1} has nothing there. ∎
This then repeats for ever: N rises by 1 each tick. The recursion is the same backwards, so before the turn N falls by exactly 1 per tick. In the turning step N changes by −1 or 0. **So N_t is convex: slopes −1,…,−1, one step −1 or 0, then +1,+1,…** The smallest x_1 behaves in the mirrored way. The width D_t (largest minus smallest) is convex, too, with slopes −2 (both fronts closing), 0 (sliding), +2 (opening), apart from at most two turning steps. The same along every axis. Only "coefficient 1" is used: any q, prime or not, 2 included.

## 3. Theorem A
**d ≥ 2. No non-zero orbit has width ≤ W along axes 1 and 2 at two ticks that are 3W or more apart.**
*Proof.* Let this hold at ticks 0 and T; w = W−1 ≥ D. By convexity D ≤ w in between. Closing steps come first and number at most w/2, opening steps come last, at most w/2; at most two turning steps. So on each axis steps w/2+1 … T−w/2−1 all slide in one direction σ_i, and both axes slide together for s ≥ T−w−2 steps. Let f = σ_1x_1+σ_2x_2 and C = the value of f at the leading corner of the box at the start of this stretch. After s steps all points have f ≥ C+2s−2w. But one tick moves a support by one unit step, so f ≤ C+s. Hence s ≤ 2w and T ≤ 3w+2 = 3W−1. ∎
In d = 1 only one axis exists and sliding goes on for ever.

**Theorem 1.** d ≥ 2, any q ≥ 2. If E(Fc) = kE(c)+b for all c, k ≠ 0, then E is constant. *Proof.* Sections 1 and Theorem A. ∎
*Time-dependent quantities* with common box size, E_{t+1}∘F = E_t, and quantities kept by F^k: the same proof.
**Torus.** Enough: L_i ≥ 2W_i+1 along *two* axes; any window, even the full ring, along the others. *Proof.* Lift χ in x_1, x_2 to Z². One tick widens the lift from ≤ W to ≤ W+2 ≤ L. Two points of the lift whose cyclic distance is ≤ W−1 but whose distance is ≥ W would need L ≤ (W−1)+(W+1) = 2W. So the lift again has width ≤ W, for ever. The lemma holds for lifts: neighbours along other axes don't change x_1 or x_2. ∎
*Needed:* for L = 2, q = 2, S = 0 and Σ(p+y), as a real sum, is kept. For any even L_2: x = (−1)^{x_2}f(x_1−t) (d = 3) slides for ever; its real energies need a window all round two axes.

**Theorem 2 (local sums lose all correlation).** Even count, Z^d. M, M′ sums of densities with box width ≤ W along two axes, mean removed. Then ⟨M̄·(M′∘F^t)⟩ = 0 exactly (per cell, or for sums over finitely many cells) for all t ≥ 3W. *Proof.* Characters are orthogonal; a common one would have both χ and F*^tχ inside. ∎ Torus: as long as also L_i ≥ 2W+2t along both axes. Later the correlation can return (F has finite order).

**The coordinator's sketch: correct.** Completion: Ê(χ) ≠ 0 on the orbit; pigeonhole gives F^N(u,v) = z^S(u,v). Multiply by a factor of q so that the order becomes a prime p. Over the field F_p(z) an eigenvalue has λ^N = z^S. With w_i^N = z_i in the algebraic closure, λ = ζw^S, ζ^N = 1. S = 0: λ, hence Σ(z_i+1/z_i), would be algebraic over F_p: no. S ≠ 0: λ+1/λ has two monomials, the sum has 2d, all different with coefficient 1, also for p = 2. So d = 1. Section 2 needs no algebra and gives a time.

**d = 1.** R_n = y_n − p_{n−1} goes to R_{n+1}, L_n = y_n − p_{n+1} to L_{n−1}. So Σg(R_n) is kept for any real g.

## 4. Values in Z/q
E₂ = Σ(p²+y²−p·Sy) mod q. C10's Q1 uses only sums and products: in any commutative ring, a = 1: ρ = x_t²−x_{t+1}x_{t−1}, P_i = x_{t+1}(n)x_t(n+i) − x_{t+1}(n+i)x_t(n), T_ij as there. ρ′−ρ = D·P, P′−P = D·T, exactly. D15's P1 and P3 are also whole-number identities, two shears. So h′ = h+2p−δ tr p, p′ = p−inc f(h′)+T(x′) keeps s = 2ρ, V = P over Z/q.
*Starts exist on Z^d:* p diagonal, p_jj the sum of P_j along a ray; h with one entry, (D_2²+D_3²)h_11 = −2ρ solved row by row (coefficient 1 of the last neighbour). They don't fall off; "1/r" has no meaning. For even q, s = 2ρ fixes ρ only mod q/2.
*The field's waves don't obey the basic rule for d = 3:* at k = 0 inc gives 0, so h″−2h′+h = 0, while the basic rule has h″−6h′+h = 0. They agree only if 4 = 0 mod q.
**Observer.** (i) If the whole-number energy E_Z of the representatives is followed without wrap, E₂ = E_Z mod q; E_Z can be read off only if |E_Z| < q/2. (ii) exp(2πiE₂/q) is an exact ordinary number, but a product over regions, not a sum. If one unseen region has evenly spread energy mod q, nothing is known of the total.

## 5. Real numbers, factor 1
λ+1/λ = 2Σcos k_i. At k = 0, d = 3: λ = 3+√8 = 5.83. Stable only where |Σcos k_i| ≤ 1. E on a wave is indefinite where |Σcos k_i| > 1.
*No round cone, d = 3.* cos ω = Σcos k_i. A round cone or a mass gap needs a critical point: sin k_i = 0, Σ = ±1 or ±3. At ±1, e.g. (0,0,π): ω² = q_1²+q_2²−q_3²: mixed signs. At ±3: growth.
**Every non-zero finite whole-number start grows, d ≥ 2, at the full rate 3+√8 (d = 3).** The growing part ŷ − p̂/λ can't vanish on an open set near k = 0: λ would be a quotient of Laurent polynomials, hence, with λ and 1/λ both roots of λ²−Aλ+1, a unit, a monomial: excluded in section 3. Reach t gives at most (2t+const)^d cells, so the largest content grows at that exponential rate. So every finite disturbance wraps after a time of order ln(q/2)/1.76.
