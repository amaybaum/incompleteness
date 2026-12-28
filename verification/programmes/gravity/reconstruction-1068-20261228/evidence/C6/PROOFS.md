# C6: proofs

## Theorem S
**Hypotheses.** d ≥ 1. T(k), a K×K matrix whose characteristic polynomial P(z,k) = det(z − T(k)) has as coefficients finite sums Σ_s a_s e^{ik·s}, s ∈ Z^d, a_s ∈ Z. For all real k every root has modulus ≤ 1.
**Claim.** P = z^m Π_j (z − c_j e^{ik·s_j}), with c_j roots of unity and M_j s_j ∈ Z^d for some 1 ≤ M_j ≤ K. So for one N: every root is 0 for all k, or λ^N = e^{ik·S}, S ∈ Z^d.
*Proof.*
1. **No partly fading roots.** Write P = z^m P₁ with P₁(0,k) not identically 0. |P₁(0,k)| ≤ 1 for all k, so Σ(coefficients)² ≤ 1 (Parseval): it is ±e^{ik·s}, of modulus 1 everywhere. All roots of P₁ have modulus ≤ 1 and product of modulus 1, so all have modulus 1.
2. **Trace.** For t ≥ 1 the power sum p_t(k) = Σλ_j(k)^t = Σ_r c_r(t)e^{ik·r} has whole-number c_r (Newton), |r| ≤ Rt, |p_t| ≤ K. By Parseval at most K² of the c_r are nonzero and |c_r| ≤ K.
3. **Gradients are constant.** On a dense open set the distinct roots of P₁ are smooth with constant multiplicity. Take a small ball U in it and a branch λ = e^{iω(k)}. Suppose ∇ω takes more than K² values in U, at points k_1,…,k_m, m = K²+1. Choose t → ∞ with λ_j(k_i)^t → 1 for all i, j together (Dirichlet). For real σ and a unit vector n
 p_t(k_i + σn/t) → Σ_j e^{iσ n·∇ω_j(k_i)}.
 The left side is Σ_r c_r(t)e^{ik_i·r}e^{iσ n·r/t}: at most K² terms, bounded weights, |r/t| ≤ R. Along a subsequence the points r/t converge to u_1,…,u_M, M ≤ K², **the same for all i, n, σ**; the weights converge too. Finite sums of exponentials agreeing for all σ have equal frequencies (no cancellation on the right: all weights are positive). So n·∇ω(k_i) ∈ {n·u_l} for every n, hence ∇ω(k_i) is one of the u_l: otherwise finitely many planes would cover all n. That gives at most K² values: contradiction. So ∇ω takes finitely many values on the ball and, being continuous, is constant: λ = c e^{ik·s} on U, s real.
4. **s is rational.** P₁(ce^{ik·s},k) = 0 on U, so for all k. Expand in powers λ^m, 0 ≤ m ≤ K. Exponentials with different frequencies are linearly independent and the top power has coefficient 1. So its frequency coincides with one from another power: (m−m′)s ∈ Z^d.
5. **c is a root of unity.** At k = 0, P₁ is monic with whole coefficients, all roots of modulus 1. Kronecker: roots of unity. (*Proof:* the monic polynomials with roots λ_j^t have bounded whole coefficients, so finitely many occur; so each λ_j has finitely many powers.)
6. P₁ = Π(z − c_je^{ik·s_j}) on U, so everywhere. ∎
Only elementary facts are used: Parseval, Dirichlet, Kronecker in one variable. The theorems of Boyd and Smyth aren't needed.

**Remarks.** Rules that repeat in space or time are covered: group the cells and ticks. "No growing waves" means no root outside the unit circle; repeated roots may still give growth as a power of t (x′ = 2x − y). λ = 0 dies after at most K ticks.
**Corollary.** On each branch ω is linear in k. (i) d ≥ 2: a speed c ≠ 0 shared by an open set of directions is impossible. (ii) Any d: ω² = m² + c²k² with m, c ≠ 0 is impossible.

## Finite core
(a) f(k) = Σa_se^{ik·s}, |f| ≤ K: Σ|a_s|² = mean of |f|² ≤ K². ∎ (true for real a_s as well; whole numbers make it strong.)
(b) d ≥ 2, a_s whole, cube-symmetric, |f| ≤ 2 ⇒ a_s = 0 for s ≠ 0. *Proof.* Σa_s² ≤ 4. If s has m ≥ 1 nonzero entries, its orbit has at least 2^m·C(d,m) ≥ 2d members. d ≥ 3: ≥ 6 > 4. d = 2: exactly 4 members with a = ±1 (one sign), and no other term, so |f(0)| = 4 > 2. ∎
For x′ = Σa_sx_s − y: z² − f z + 1, f real; no growing waves iff |f| ≤ 2. So only x′ = a₀x − y, |a₀| ≤ 2, survives: nothing moves.

## Staggered momenta
Movers with step c, energy e, momentum p. Collisions keep only cell E and P. A one-body kept number with factor e^{i(κ·x−θt)} and charge q = αe + β·p exists iff e^{iκ·c} = e^{iθ} for all movers with q ≠ 0.
q = P_x, p_x = c_x: if every mover with c_x ≠ 0 has odd c_x, then κ = (π,0,0), θ = π works: Σ(−1)^{x+t}P_x is kept. This holds for **every** gas on the cubic net with steps in {−1,0,1}^d and momentum proportional to step. Being one-to-one plays no role.
E: axis steps ±e_i give e^{iκ_i} = η = ±1, all equal; a face-diagonal step gives η² = η, so η = 1, κ = 0. No staggered energy in law 3.
Removal: a mover with p_x ≠ 0 and even c_x (step 2, or waiting while carrying momentum) gives η = 1, so κ_x = 0.
