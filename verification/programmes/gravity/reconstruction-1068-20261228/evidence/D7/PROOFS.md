# Proofs, direction 7 (one author, unreviewed; no novelty claimed)

## 1. Two definitions for real cells with a pairing Ω
**D-flow.** E generates T if T = φ_a, the Hamiltonian flow of E for a time a, where a may depend on the value of E.
**D-sym.** E generates T if T commutes with every canonical (pairing-keeping) map that keeps E.
**Theorem 1.** Where dE ≠ 0 and as long as T moves a point inside one Darboux chart, on connected level sets: D-sym ⇔ D-flow.
*Proof.* ⇐: a canonical map that keeps E commutes with its flow. ⇒: coordinates (E,τ,q,p), τ paired with E. Let z₀ = (E₀,τ₀,q₀,p₀). The flow of F(E,q,p) keeps E; if F vanishes to second order at (E₀,q₀,p₀) it fixes z₀. Such flows move every point with the same E and other (q,p), so T z₀ (fixed by them all) has the same (q,p); its E is E₀, since E itself is kept: points with other E are moved by a suitable F through ∂F/∂E. So T z₀ = (E₀,τ₀+a,q₀,p₀). Transport by all such flows makes a a function of E only. ∎
*(a)* holds by definition. *(b)* For free bodies the particle number, or total momentum, is kept but its flow isn't T. *(c)* no freezing is assumed. K1's defect is absent: only canonical exchanges count. For additive E and finite reach a must be constant whenever energies far away can vary (otherwise a distant change alters the local step).

## 2. Isolated blinking states forbid a generator
**Theorem 2.** Let T be a one-to-one continuous map (any space). If z has least period m ≥ 2 under T and isn't a limit of other solutions of T^m w = w, then T isn't the time-one map of any continuous flow, nor of a flow with time a(E).
*Proof.* If T = φ₁: φ_m z = z, φ₁z ≠ z, so {φ_s z} is a circle. T^m φ_s z = φ_s z on all of it, so z is a limit of such points. Same with a(E), constant along the orbit. ∎ (Known in substance.)
For nonlinear laws on finite nets a blinking state whose derivative DT^m has no eigenvalue 1 is isolated.

**Theorem 3 (OI's unrounded rule).** x'' = Mx' − x, M = (1/3)Σ over the 6 neighbours, real values, net a box with even sides closed on itself (or Z³ with bounded states). T isn't the time-one map of any continuous flow: linear or not, local or not, Hamiltonian or not.
*Proof.* Let V = {T²z = z}. Then Mx' = 2x and Mx = 2x', so A²x = x for the neighbour average A = M/2; hence x is constant on each half of the chessboard (maximum principle; Liouville on Z³): x' = a + bχ, x = a − bχ, χ = ±1 the chessboard sign. So V is a plane. x'' = 2a − 2bχ − a + bχ = a − bχ, so T acts on V as (a,b) → (a,−b): a reflection. A flow φ_s with φ₁ = T commutes with T², so keeps V, and is there a continuous path of homeomorphisms from the identity to T. Such maps keep orientation; a reflection doesn't. ∎
In matrix words: at the corner wave the step is one 2×2 Jordan block with eigenvalue −1, which has no real logarithm; enlarging the period doesn't help.

**Theorem 4 (the obstruction isn't universal).** Real linear rule with symbol 2cos ω(k) = s(k), s a finite cosine sum, −2 < s ≤ 2 for all k. Then T = exp X with X = G(s)(T − T⁻¹)/2, G = ω/sin ω. X is real, homogeneous, canonical, with entries that fall exponentially; its energy ½·G·(y² + p² − s p y) per wave is ≥ 0.
*Proof.* T² − sT + 1 = 0, so ((T−T⁻¹)/2)² = −sin²ω, and exp X = cos ω + (sin ω/ω)X = T. arccos(c)/√(1−c²) is analytic for c in (−1,1], also at c = 1. So G is analytic on the closed zone; Fourier coefficients fall exponentially. ∎ *Example:* M = 1 + (1/6)Σ neighbours: s ∈ [0,2], moving massless waves. Computed: exp X = T to 7·10⁻¹³; entries 1.2, 0.045, 0.0021, … 2·10⁻¹³ at distance 10.

## 3. Strict reach against strict generator
**Theorem 5.** Linear homogeneous law on Z^d, n real numbers per cell, T of finite reach. If T = exp X with X homogeneous of finite reach ρ, then T^t has reach ≤ (n−1)ρ for every t (whole or real): nothing propagates.
*Proof.* Symbols T(z), X(z) are matrices of Laurent polynomials. Eigenvalues μ_j(z) of X are integral over them, thus finite for z ∈ (C*)^d. Fix all z but one. e^{μ_j} is an eigenvalue of T(z), so |e^{±μ_j}| grows at most like a power as z → 0, ∞. Near there μ_j = c z^q + lower Puiseux terms. If q ≠ 0 with growth, Re μ_j grows like |z|^{|q|} in some direction (following the branch round), against the power bound. So all μ_j are bounded, their symmetric functions are bounded Laurent polynomials, hence constant; for every variable. By Cayley–Hamilton with constant coefficients every X^m, m ≥ n, is a constant combination of 1,…,X^{n−1}. So is e^{tX}. ∎
So with propagation, a strict top speed per tick and a strictly local generator exclude each other; exponential tails (Theorem 4) are the least price.

## 4. Central generator: works also for whole numbers
**D-central.** z_{t+1} − z_{t−1} = X_E z_t = J∇E(z_t).
**Theorem 6.** (i) For *every* linear canonical T over any commutative ring, E(z) = Ω(z,Tz) does this and is kept; it has the reach of T. (ii) For the kicked law (y,p) → (F(y) − p, y) with F smooth, some E does it in these coordinates iff F is affine. (iii) If E on free cells depends on the shell only, then inside z_{t+2} = z_t for ever.
*Proof.* (i) B(z,w) = Ω(z,(T−T⁻¹)w) = Ω(z,Tw) − Ω(Tz,w) is symmetric, ½B(z,z) = Ω(z,Tz); Ω(Tz,TTz) = Ω(z,Tz). (ii) T − T⁻¹ = (F(y) − 2p, 2y − F(p)). It is a Hamiltonian field iff DF(y) = DF(p)ᵀ for all y, p: DF constant. (iii) X_E has no interior component. ∎
For OI's unrounded rule E = Σ(p² + y² − p·My), the energy known from L2. In waves E ~ sin ω, the flow generator ~ ω. *Remark:* it isn't blind to motion, but blind to the blinking corner wave.

## 5. Discrete names and real ticks
**Setting.** Finite net; state = list of contents of places (and links) in Hausdorff cells. 𝓡 = finite group of relabellings (permutations of the list, with links carried along). H[N] = Σ N_x h_x, flows U_N^s, on an allowed set 𝒞 that they keep.
**Theorem 7.** Suppose on 𝒞, for all N, M and real s, t: U_N^sU_M^tψ and U_M^tU_N^sψ differ at most by a relabelling, which may depend on everything. Suppose states with no symmetry are dense in 𝒞. Then U_N and U_M commute exactly on 𝒞. No shift appears.
*Proof.* Let ψ have no symmetry: Πψ ≠ ψ for Π ≠ 1. By Hausdorff and finiteness ψ has a neighbourhood O with ΠO ∩ O = ∅ for Π ≠ 1. For small s, t both products lie in O, so Π = 1. So the vector fields commute at ψ, by density on 𝒞, and so do the flows. ∎
*Same proof* for any discrete relabelling group acting without accumulation. *Fails if* relabellings form a continuous group (mixing cells, internal rotations): then only that group's constraint can appear.
**Corollary 7a (all states allowed).** If 𝒞 is everything and h_x has finite reach r, the flows of single h_x commute, so exp(tΣh_x) at cell y uses only terms within r of y for all t: nothing propagates, and each h_x is kept.
**Theorem 8 (D4's program on a net).** Setting of Theorem 7, 𝒞 connected, given by conditions on the h_x and on the responding variables Z_x = (z_x,ζ_x) only. h_x = r_x(Z) + Σ_a h^a_x; h^a_x depends on matter a near x and on z_x alone; r_x contains no ζ_y, y ≠ x *(this is U)*. Each kind a has a reversal that keeps all h^a_x and changes the sign of brackets. Then {h^a_x,h^a_y} = 0 for all x ≠ y on 𝒞: **no energy passes between places within any kind.**
*Proof.* By Theorem 7 the field of {h_x,h_y} vanishes on 𝒞, so {h_x,h_y} = c is constant there. For x ≠ y the mixed brackets vanish: {r_x,h^a_y} would need ζ_y in r_x. So c = {r_x,r_y}(Z) + Σ_a{h^a_x,h^a_y}. Reverse kind a: only its term changes sign. So it is zero. ∎
*Escape:* drop U (heights as an extra field, D4's trap).

## 6. Whole ticks
**Theorem 9.** Fixed net or changing connections; pushes U_x partial. Suppose: x ≠ y both possible in ψ ⇒ each stays possible after the other, and the two results are equal up to names of new cells. Name each new cell by the push that made it together with the names of the cells it read. Then pushes possible together commute exactly. If somebody carries labels otherwise, U'_x = π_x(ψ)U_x, the two orders differ by a relabelling and by nothing else.
*Proof.* The two pushes read cells that the other doesn't change (else one would alter or disable the other), so both orders read the same names and data, and give the same new names. The second sentence: both products equal relabellings of the same state. ∎ *(Known type: diamond lemma, event structures, causal graph dynamics.)*
So a non-zero commutator is always possible and never evidence: it is the curvature of a labelling convention.
**Example (sheet 1, B).** Light-cone net, events (u,v), slice with link counts a = Δu, b = −Δv per label. Push by proper length N along the slice's own normal (√(a/b), √(b/a)), rounded to whole numbers. Smooth limit: the two orders give the same slice with labels shifted by (N∂M − M∂N)/(ab) up to sign and higher order (textbook). Computed on 10⁶ cells: largest shift 4,007 cells, formula 3,699, largest difference 8.8%; slices agree to 136 cells (higher order). With labels kept at the net's places: shift 0, as sealed; but the slices then differ by 774 cells, because "equal proper length at a fixed place" isn't a rule that is free of the order. Equal *ticks* at fixed places commute exactly.
**Trivial solutions.** If a tick merely permutes contents (free particles), any two orders agree "up to relabelling". So that phrase alone demands nothing; contents must be compared relative to each other.
