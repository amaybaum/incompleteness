# Proofs (packet E)

## P1. Freedoms
A world: cells Γ ≅ Z^d, finite cell alphabet or real components, finite-range shift-commuting rule F, kept weight w, readouts that are counts or ratios of counts. Physical units: cell a, tick τ, energy unit μ.

**(a) Units.** (a,τ,μ) → (λa, θτ, νμ) changes no count. A quantity Q computed from (Γ,F,w) alone is unchanged. If Q has dimension (α,β,γ) ≠ 0 it must also be multiplied by λ^α θ^β ν^γ for all λ,θ,ν. So Q = 0 or Q is undefined. ∎

**(b) Regrouping.** Take blocks of b^d cells and m ticks: a→ba, τ→mτ, F→F^m, entropy per block face σ→b^(d−1)σ. For large smooth surfaces η (entropy per area) is unchanged. So are c, the reach speed V(n) = R(n)/τ, the dispersion curve ω(k), hence B(n), and every ratio of these. (Blocks reach mR up to one block; V is defined as the limit over many ticks, so it is unchanged.) The set of *all* translations commuting with F is unchanged too: regrouping only stops displaying some. So the finest translation cell of the law is defined without a choice; the displayed cell is not. ∎

**(c) Silent entropy.** Let W be a world with kept weight w. Let S be any world with a kept weight and s nats per boundary cell. In W×S with product rule and weight and readouts on W only, every readout law of W at every time is unchanged. The entropy per boundary cell is raised by s. Splitting each boundary mode into ν modes of entropy σ/ν changes the count and no readout. ∎

**(d) What rates do fix.** Finite hidden part, uniform weight on a shell, visible states i with N_i hidden states, symmetric counts N_ij = N_ji ≠ 0 on a connected graph. Then P_ij/P_ji = N_j/N_i. So the rates fix ln N_i up to one additive constant, and nothing more. An entropy that follows the exchanged energy is therefore seen; a constant one is not. ∎

## P2. Reach theorem
**Setting.** x_{t+1}(y) = Σ_{r∈N} A_r x_t(y−r), y∈Z^d (positions as vectors in R^d), N finite, A_r complex K×K matrices. U(k) = Σ A_r e^{−ik·r}. *Stable*: for each real k the powers U(k)^t, t ≥ 0, are bounded. R(n) = max_{r∈N} r·n: reach per tick in direction n. A *mode* near k0: an analytic branch e^{−iω(k)}, ω real, of eigenvalues along the line k = k_⊥ + ζn, ζ near ζ0.

**Theorem.** (i) ω′(ζ0) ≤ R(n). (ii) If equality holds at one ζ0, then ω(ζ) = Rζ + const on the whole line.

*Proof.* Let P(z,ζ) = det(z − U(k_⊥+ζn)): monic in z, coefficients entire in ζ. Let Q be the irreducible factor of P, over the field of meromorphic functions of ζ, that has the branch as root. Its coefficients are entire (they are integral over the ring of entire functions, which is integrally closed). Put g(ζ) = log max |roots of Q(·,ζ)|.
1. g is subharmonic (largest root of a monic polynomial with holomorphic coefficients).
2. g ≤ 0 for real ζ, by stability.
3. For Im ζ = κ > 0, |e^{−iζ r·n}| = e^{κ r·n}, so g ≤ Rκ + C.
4. Phragmén–Lindelöf in the upper half-plane (subharmonic, at most linear growth, ≤ 0 on the real line, growth rate ≤ R along the imaginary axis): g ≤ Rκ. (If R ≤ 0 the same holds, applied to g − Rκ.)
5. The branch gives g(ζ0+iκ) ≥ log|e^{−iω(ζ0+iκ)}| = Im ω(ζ0+iκ) = κω′(ζ0) + O(κ²). With 4, κ → 0 gives (i).
6. Let ω′(ζ0) = R. u = Rκ − g ≥ 0 is superharmonic, and u(ζ0+iκ) = O(κ²). If u is not identically 0, then u > 0 inside. On a half-disc at ζ0, u is at least a positive multiple of the Poisson integral of its positive minimum on a compact arc, so u ≥ δκ near ζ0 with δ > 0. Contradiction. So g = Rκ throughout.
7. On a disc where the roots of Q are holomorphic, finitely many closed sets {log|z_l| = R Im ζ} cover it, so one contains an open set. There z_l e^{iRζ} has modulus 1, so it is constant: z_l = Ce^{−iRζ}. This is an entire root of the irreducible Q, so Q = z − Ce^{−iRζ}, and the branch is this one. ∎

**Second order in time.** x_{t+1}+x_{t−1} = 2Tx_t becomes the case K = 2 with the pair (x_t, x_{t−1}); the reach is that of T. Here cos ω = T(k), and the theorem reduces to the Bernstein–Szegő inequality T′² ≤ R²(1−T²) for real functions of exponential type R with |T| ≤ 1.

**Corollary 1 (no sharp light cone).** d ≥ 2. Let a mode have ω = c|k| + o(|k|) for all directions, with its branch along each line analytic at k = 0. (Automatic for the second-order scalar law with |T| ≤ 1, and when all eigenvalues have modulus 1: a Cayley transform turns the roots into roots of real-rooted polynomials, and Rellich's theorem applies.) Then c ≤ R(n) for all n, and c < R(n) for all but finitely many n. In every direction with c < R(n) influence outruns the waves. Where c = R(n), ω = ck exactly.
*Proof.* (i),(ii) at ζ0 = 0. R is the support function of the convex hull of N, a polytope that contains the ball of radius c. If R(n) = c, the point cn lies on the supporting plane and in the polytope. If the face containing cn in its relative interior were not a facet, there would be several supporting planes through cn. Each must be a supporting plane of the ball at cn, and that plane is unique. So n is a facet normal. ∎

"Influence reaches R(n)" holds for hull corners r when A_r^t ≠ 0 for all t (true for scalar second-order laws, where the front value is (2T_r)^t); in other directions it holds in the sense of the hull of the reached set.

**Corollary 2 (smallest reach from dispersion).** Scalar second-order law, stable. ω² = c²k²(1 − B(n)k² + …), s = cτ, R = reach per tick (a length). Then 12B ≤ (R⁴ − s⁴)/s². If all neighbour weights p_r ≥ 0 (1 − T = Σp_r(1−cos k·r)), then 12B ≤ R² − s².
*Proof.* Expand ω²τ² = 2D + D²/3 + …, D = 1 − T = M2k²/2 − M4k⁴/24 + …, M_j = Σp_r (r·n)^j. This gives s² = M2 and 12B = M4/M2 − M2. Bernstein: |T⁗(0)| ≤ R⁴, so M4 ≤ R⁴. For p ≥ 0, M4 ≤ R²M2. ∎
Equality in the second bound holds for the cubic nearest-neighbour law along axis, face and body diagonals: (R²,s²)/a² = (1,1/3), (1/2,1/3), (1/3,1/3), so 12B/a² = 2/3, 1/6, 0. It does not hold for signed weights: 62 random stable signed laws break it. The first bound held in all 12,877 stable laws tried.

**Proposition 3 (hiding).** For every order 2N there is a stable, cubic, finite-range scalar law with cos ω = T and ω² = c²k² + O(k^(2N+2)) in all directions.
*Proof.* Take 0 < s < π small. Choose a smooth, periodic, cubic-symmetric F equal to 1 − cos(s|k|) near 0 and strictly between 0 and 2 elsewhere. Fejér-type approximation gives cubic trigonometric polynomials F_j → F in C^(2N+2). Correct the Taylor polynomial at 0 to order 2N by a small combination of fixed cubic trigonometric polynomials; these reach every cubic-invariant jet. The result D_j is close to F in C^(2N+2). Near 0 it is s²k²/2 + O(k⁴) with uniform constants, so ≥ 0; elsewhere it is close to F, so in (0,2). ∎
Explicit case N = 2: s² = 1/4, weights 13/96 on (100), 1/192 on (110), −1/128 on (200). Exactly: k² term k²/4, k⁴ term 0. Values of D on an 81³ grid: 0 to 1.625, zero only at k = 0.

## P3. Ratio theorem
Modes x∈X (finite), each with a frequency ω_x and an energy e_x. A process is the vector p∈Z^X of numbers made minus numbers used up. 𝒫 = real span of all processes with nonzero amplitude, at any order. Kept additive quantities: 𝒫^⊥.

**Theorem.** Let ω be additively kept, ω ≠ 0. (i) Every additively kept energy is aω with one a exactly when dim 𝒫^⊥ = 1. (ii) In general e = aω + Σ_A μ_A q_A with q_A a basis of the other kept additive quantities, and every choice of a, μ_A is allowed by conservation. (iii) If the network of processes falls into n parts that share no mode, and ω ≠ 0 on each, then dim 𝒫^⊥ ≥ n: n free ratios. (iv) Let time come in ticks, so that a process keeps Σω only modulo 2π/τ. If one process has ω·p = 2πj/τ with j ≠ 0, then e = aω with e kept forces a = 0.
*Proof.* (i),(ii) linear algebra: e,ω∈𝒫^⊥. (iii) ω restricted to each part is kept; these are independent. (iv) 0 = e·p = a·2πj/τ. ∎
Momentum: on a lattice it is a further kept additive quantity (modulo reciprocal vectors), so dim 𝒫^⊥ = 1 is to be read among quantities invariant under the cubic group; a momentum term μ·k in e is odd and drops out. Record 10's result is the case of a process p = (−1 on P, +1 on L) at equal ω. Here no expansion in the coupling is needed, but asymptotically free modes are assumed.

**Two kinds at one reservoir.** If kind i has e = a_iω, and the reservoir gives up/down ratios e^{−βe} with one β, then in frequency the ratio is e^{−βa_iω}. So one thermal time τ_K for both kinds ⇔ a_1 = a_2 = τ_K/β.

## P4. Scale theorem
Let F(λx) = λF(x) for all λ > 0 and let the kept energy satisfy H(λx) = λ^m H(x), m ≠ 0. A motion with frequency ω and energy E > 0 gives motions with the same ω and energy λ^m E. So E/ω takes every positive value. No such law contains an action scale; a grain in the cell values or a selected state must supply it. ∎ (Real linear waves: m = 2.)

## P5. Entropy of a cell face
Let a be the spacing of the cubic nearest-neighbour law or its slow version, c²τ²/a² = l/3, 0 < l ≤ 1. Exactly: B_axis = (3−l)a²/36, B_body = (1−l)a²/36. So B_axis − B_body = a²/18 for every l. With crossing links as modes on a sphere, η = 3νσ/(2a²), ν modes per link. Hence
 νσ = 12 η (B_axis − B_body).
With L*² = 1/(4η): νσ = 3(B_axis − B_body)/L*². Only νσ appears. For l = 1, along an axis, ω² = c²k²(1 − Bk² + C₆k⁴ …) with C₆/B² = −1/5; along a face diagonal C₆/B² = −2.
