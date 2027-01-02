# Proofs, direction 22 (one author, unreviewed; no program run)
Notation of D21/PROOFS. R = (Z/q)[z_1^±,…,z_d^±], A = Σ(z_i+1/z_i), B = R[T]/(T²−AT+1). The characters of all states form B (T = one tick), z^s = shift. Cells Z^d, d ≥ 2.

## 1. Subsystems
Y = closed group of states, unchanged by shifts and by F. Its characters are M = B/I, I = annihilator, an ideal of B. Even count on Y: a character has mean 1 if it is 0 in M, else 0. h, h′ functions of a box of width W, mean removed, h′_s = h′ moved to s, G(s,t) = ⟨h̄·(h′_s∘F^t)⟩.

**Theorem 1.** G is a finite sum of constants times indicators of sets {(s,t): T^t z^s m′ = m}, m, m′ non-zero in M. Each set is empty or a coset of the group P_m = {(s,t): T^t z^s m = m} ⊂ Z^{d+1}. Hence
(a) either G = 0 for all |t| > t_0(W,Y), or some box character m has T^N m = z^S m, N ≥ 1: **every lasting correlation comes from exact sliding with velocity S/N.**
(b) The space-time spectrum of G is carried by finitely many closed subgroups P_m^⊥ of the torus of (κ,ω). On each, ω is piecewise linear in κ.
*Proof.* Expand in characters: finitely many m, m′, as the box is finite; orthogonality. If P_m has no element with t ≠ 0, the set holds one t only. Fourier transform of a subgroup's indicator: even measure of its annihilator, times a phase for a coset. ∎
For a shifted group (coset of Y, unchanged) the characters get constant phases: P_m^⊥ is replaced by a translate. The same statements hold.

**Corollary (no cone).** ω = c|κ|, c ≠ 0, isn't in the spectrum on any open set of κ, nor on any open set of directions: a flat piece meets the cone in lines at most, and there are finitely many pieces.

**Theorem 2 (which lines).** Let P_m^⊥ be one-dimensional, its component through 0 being κ = θa, |ω| = θs, (a,s) whole. Then s = 0 or s = |a_i| for some i. **So the speed in direction n = a/|a| is 0 or one of |n_1|,…,|n_d|.**
*Proof.* Z^{d+1}/P_m is Z × finite, so Bm is a finitely generated module over (Z/q)[Z × finite], infinite. So some prime quotient of it is infinite: z_i → ζ_i y^{a_i}, T → ζy^{±s}, y transcendental over F_p, p | q, ζ's roots of unity. T+1/T = A gives ζy^s+ζ^{-1}y^{-s} = Σ(ζ_iy^{a_i}+ζ_i^{-1}y^{-a_i}). If s ≠ 0 the monomial y^s must occur on the right. ∎
Along an axis: 1 or 0. Along the main diagonal: 1/√d or 0. Never one non-zero speed for all directions.
*d = 2:* only the axes (speed 1, other factor with ζ+1/ζ = 0) and the diagonals (1/√2; e.g. q = 7: 2^{n_1}3^t f(n_1+n_2+t)), else s = 0. *d = 3, a = (b,b,s):* x = (−1)^{n_2} f(bn_1+bn_2+sn_3−st) solves the rule for every q and every f: speed s/√(2b²+s²), any rational-type value below 1, but for each speed only finitely many directions: the leftover monomials must cancel, which leaves (b,b,s), (s,0,s), (s,s,s), axes, up to order and signs.

**Example 3 (one speed in many chosen directions, by hand).** Take any whole a_j, s_j. If f_j solves the one-line recursion f(k+s)+f(k−s) = Σ_i[f(k+a_i)+f(k−a_i)] mod q, then f_j(a_j·n − s_jt) solves the rule. The recursion has non-zero solutions when its extreme coefficient is a unit, all periodic: wave numbers are discrete. Sums over j form a subsystem of the kind above. Choose s_j = c|a_j|: **every pattern moves at speed c in its direction, for any finite list of such directions; c may be 3/5 or 4.** The rule doesn't fix c; the start does. c above the reach shows that nothing is transmitted.
*Price.* Let q be prime and the characters split as M = ⊕M_j. Reading J patterns separately needs non-zero m_j ∈ M_j among box characters; they are independent over F_q, so J ≤ 2W^d.
The strong form "never one speed in several directions" is therefore false; "never isotropic" is true.

## 2. General unchanged distributions µ
G(s,t) is built from µ̂(T^t z^s m′ − m).
(i) µ mixing in time: every such correlation at fixed s tends to 0. That alone doesn't exclude waves: a random wave field mixes, too, while its Fourier component at fixed κ lasts.
**(ii) Theorem 4.** q prime, d ≥ 2. Let Y ≠ {0} be a subsystem whose even count is mixing of all orders under shifts. Then Y is the set of *all* states.
*Proof.* Let fm = 0, m ≠ 0 in M, 0 ≠ f = Σ_{j≤r} c_jz^{n_j}. r ≥ 2, as monomials are units. In characteristic p: f^{p^k} = Σc_jz^{p^k n_j} kills m. So the product of the characters c_jz^{p^k n_j}m is 1, mean 1. Their places move apart; mixing of order r gives the product of means, 0. Contradiction: M has no torsion over R. B is a domain: a root of T²−AT+1 in F_p(z) would be a unit of R, a monomial, impossible (D21). If I ≠ 0, the norm of an element of I is a non-zero element of R in I, so M = B/I is torsion. So I = 0. ∎
*With Pivato's theorem (quoted from a search result; hypotheses not checked for this rule):* q prime, µ unchanged by the rule and mixing of all orders under shifts ⇒ µ is the even count of all states, or one fixed state. Then D21 Theorem 2: local correlations vanish after 3W ticks.
**(iii) Theorem 5 (no wrap).** Let µ be unchanged by the rule and by shifts, with contents so small that no neighbour sum ever wraps (whole or real numbers). Then the space-time spectrum lies on cos ω = Σcos κ_i. So it is empty where |Σcos κ_i| > 1, in particular near κ = 0: **no long waves at all**; elsewhere no round cone (D21, d = 3).
*Proof.* x is a stationary field of finite variance with x(t+1)+x(t−1) = Sx; its spectral measure is carried by the zeros of 2cos ω − 2Σcos κ_i. ∎
**Open.** Distributions that are none of these: wraps occur, and distant cells are related only through several cells at once. Composite q in (ii).

## 3. Growing products
Let b be a box character. χ_{T^{-t}b} read at time t equals χ_b at time 0: a perfect memory, for every rule that is one-to-one. Multiplying by e^{-iω(κ)t} gives any wave law one likes. It carries no information on the rule, and one unknown, evenly spread cell in its support makes the mean 0.
exp(2πiE₂/q) for the whole world is constant: frequency 0. For a box region: E_R = Σ_R ρ changes by the flow, the sum over edges (inner n, outer m) of y′(n)y(m) − y′(m)y(n), (y,y′) evenly spread. Each outer cell touches one inner cell. For each inner boundary cell the mean of exp(2πi·/q) is q^{-2} (it needs y′(n) = 0 and y(n) = 0). **Overlap after one tick: exactly q^{−2b}, b = number of boundary cells.** No wave.
