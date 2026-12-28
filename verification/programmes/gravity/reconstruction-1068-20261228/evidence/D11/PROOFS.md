# Proofs, direction 11 (one author, unreviewed)

## T1. Whole-number linear laws have no isotropic waves
**Hypotheses.** K whole numbers per cell of Z^d; one tick is linear with whole-number coefficients, finite reach R, same in every cell; T(k) its symbol, a K×K matrix of whole-number trigonometric polynomials. For real k all eigenvalues of T(k) have modulus ≤ 1. (True for every such law that keeps a quadratic energy which is positive for almost every wave: T(k) is then an isometry for almost all k, and eigenvalues are continuous.) Second-order rules are the case (now, before).
**Claim.** There are finitely many vectors u_1..u_M (M ≤ K²) with: every branch of eigenvalues that starts at k = 0 with modulus 1 has, along direction n, a speed n·u_l for some l. So for d ≥ 2 no nonzero speed is shared by an open set of directions; an isotropic wave speed is impossible.
*Proof.*
1. tr T(k)^t = Σ_r c_r(t)e^{ik·r}, c_r whole numbers, |r| ≤ tR. |tr| ≤ K for real k. Parseval: Σ c_r² ≤ K². So at most K² terms are nonzero, for every t.
2. T(0) is a whole-number matrix with eigenvalues of modulus ≤ 1: they are 0 or roots of unity (Kronecker). Let H be a common order; use only t ∈ HZ.
3. Along k = sn an eigenvalue near a root of unity ζ is ζ(1 + a s^p + ...), Puiseux. If p < 1, turning a through the conjugate branches and taking both signs of s gives a branch of modulus > 1. (Denominator q ≥ 3: q-th roots of unity times a can't all have real part ≤ 0. q = 2, p = 1/2: s > 0 forces a imaginary, s < 0 then gives modulus > 1.) So p ≥ 1, and the coefficient of s must be imaginary: −iv_j(n), v_j real (zero if p > 1).
4. Put s = σ/t, t → ∞ in HZ. The trace tends to Σ_j e^{−iσv_j(n)} over the branches with ζ ≠ 0. By 1 it is a sum of ≤ K² exponentials with whole-number weights and frequencies r/t in a fixed ball. Along a subsequence, independent of n and σ, they converge: Σ_l w_l e^{−iσ n·u_l}.
5. Two finite sums of exponentials that agree for all real σ have the same frequencies. So v_j(n) ∈ {n·u_l}.
6. For c ≠ 0 the set {n : n·u_l = c} has measure zero on the sphere. A finite union contains no open set. ∎
*Remarks.* Rational laws that keep a grid with finitely many whole-number coordinates per cell are covered (change coordinates). OI's unrounded rule isn't: its values get denominators 3^t. Products of chains (axes in turn) are covered, hence never isotropic. Nonlinear laws aren't covered.

## T2. Storing residues
(a) *Exact storage.* x″ = S(x′)/3 − x on whole-number starts. The value at time t contains x_0(cell t steps away on an axis) times 3^{−t}. So a register holding the exact value must distinguish at least 3^t cases: memory ≥ t·log₂3 bits per cell. By T1 no cleverer choice of finitely many whole numbers with a linear rule helps. If registers may grow, the law is linear and Σ(x²+y²−xMy) is exact, additive, of finite range, ≥ 0.
(b) *Values mod q, 3 not dividing q.* Division by 3 is multiplication by a whole number: linear, one-to-one, no residue. But 1/3 is then a large number, smooth states don't follow the average, and the form takes values mod q: "bounded below" has no meaning.
(c) *Carried residue.* x′ = ⌊(S+r)/3⌋ − y, r′ = (S+r) mod 3, y′ = x. One-to-one: S is known from y′ = x; r = (r′ − S) mod 3; then y. Kick = (r − r′)/3, a difference in time. With independent residues (variance 2/3) a wave of angle ω per tick gains (2/27)(2−2cos ω) instead of 2/27. Average of cos ω over all waves is 0, so total heating doubles: 4/27 = 0.148.

## T3. One kept energy gives one isotropic speed
**Setting.** Cell content: yes/no numbers n_a with step c_a and energy e_a ≥ 0. Set of (c_a,e_a) symmetric under the cube group. A tick = any one-to-one map of the cell states keeping cell energy E = Σe_an_a and cell momentum P = Σc_an_a; then every n_a moves by c_a. So Σ_cells E and Σ_cells P are exactly kept. Noise: independent, weight z^{e_a}: exactly stationary (it depends on E only).
**Exact one-tick statement.** On the span of E_k and P_k, normalised, the mean response is 1 − iA(k) + O(k²). A couples E only to P∥ (the part along k), with strength |k|c,
 c² = ⟨Π_xx;E⟩² / (⟨E;E⟩⟨P_x;P_x⟩), Π_xx = Σc_{a,x}² n_a.
(⟨J_E,x;P_x⟩ = Σe_ac_{a,x}²F_a = ⟨Π_xx;E⟩, F_a the variance of n_a.) By cube symmetry ⟨J_E,i;P_j⟩ is a multiple of δ_ij, so c doesn't depend on direction. The collision table needn't be symmetric. Transverse P: speed 0.
**Generally:** with scalars s_α and vectors V_β kept, the speeds are the singular values of the matrix ⟨J_α;V_β⟩ (orthonormalised). At most min(#scalars, #vectors) nonzero speeds. **With energy the only kept scalar there is exactly one**, for any number of kinds.
*From one tick to long times:* needs that everything not kept is forgotten, and that **all** kept local quantities are listed. This is assumed (standard hydrodynamics); fading is then of order k².
**Laws tried.** Law 1 (6 steps + rest, two kinds): the listed quantities give 2/7. Hidden one: the rest-number parity π in each cell. Parity of movers per axis = parity of P_axis, so π is unchanged by collisions; rest particles don't move; so π(x) is frozen. ⟨N_mov;π⊥⟩²/⟨π⊥;π⊥⟩ = 0.0886 at f = 0.3; add (1/9)·0.0886/(4·0.21) = 0.0117: c² = 0.2974, c = 0.5454. Law 2 (rest energy 2): c² = 4F/(12F+8F₀) = 0.2354. Law 3 (6 axis steps e = 1, 12 face-diagonal steps e = 2): F_A = 0.21, F_B = 0.1311; ⟨Π;E⟩ = 2.5178, ⟨E;E⟩ = 7.5533, ⟨P;P⟩ = 1.4689; c² = 0.5714.
With steps along axes only, P_x moves only along x: the P_x of every single x-line is kept. Law 3 removes this.

## T4. Such waves can't be loss-free in one tick (d ≥ 2)
Setting of T3, with at least one kind of mover. **Then the part of P∥ at wave number k that isn't linear in (E,P)_k after one tick has mean square ≥ a(n)k², with a(n) > 0 for at least one direction.**
*Proof.* At first order in k the change of P∥ is −i|k| n·Π·n, summed over cells. If its part outside the span of (E,P) vanished for every n, then n·Π·n would be a linear function of E and P in every state (all states have positive weight, cells are independent). Inversion removes P, cube symmetry fixes the coefficient: n·Π·n = c²E for every unit n, so Π_ij = c²δ_ijE. A cell with one mover has Π_ij = c_ic_j, of rank 1, while δ_ijE has rank d ≥ 2. Contradiction. ∎
This concerns one tick. Whether loss accumulates at the rate k² per tick is measured, not proved.
