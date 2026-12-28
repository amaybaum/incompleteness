# S3: proofs (one author, not yet criticised)

Notation. X = A^(Z^d). sigma_r: shift by r. F: X -> X commutes with all shifts. "Local" = depends on a finite window. D_i g = g - g∘sigma_{-e_i}. e_i = axis steps. Second-order rules are the case A = (now, before).

---
## A. Linear laws, even count
**Hypotheses.** A finite abelian group (written +); F a continuous (= finite reach) group endomorphism of X, commuting with shifts, onto (one-to-one laws are onto). Even count = Haar measure, all cells independent and uniform.

Dual side: M = characters of X = finitely supported functions Z^d -> Â. F*chi = chi∘F maps M to M, is a homomorphism, commutes with shifts, and is injective because F is onto. For finite W let M_W = characters living on W: a finite set. A shift moves a non-zero chi to a different one: r+chi = r'+chi only if r = r'.

**Theorem A.** Let W be finite. There are T, finitely many pairs (N_l, s_l) with N_l >= 1, s_l in Z^d, and a finite B in Z^d such that for all f, g depending on W only and all t >= T:
 C(r,t) = E[f(sigma_r F^t x) g(x)] - E f E g is zero unless r (up to sign convention) lies in floor(t/N_l) s_l + B for some l.
Hence for every real k and t >= T: sum_r e^{ik.r} C(r,t) = sum_l e^{i floor(t/N_l) k.s_l} p_{l, t mod N_l}(k), with trigonometric polynomials p of degree bounded by B. **The only frequencies are k.v_l (up to 2 pi m/N_l), v_l = s_l/N_l: finitely many velocities.**

*Proof.* 1. Expand f, g in characters of M_W. By orthogonality C(r,t) is a finite sum of terms with F*^t chi = shift of psi by r, chi, psi in M_W \ {0}.
2. Fix chi. Call t a return if F*^t chi = r+psi for some r and some psi in M_W \ {0}. If returns are bounded, chi contributes nothing after a finite time.
3. Otherwise infinitely many returns meet finitely many psi. So t < t' have the same psi: F*^t chi = r+psi, F*^{t'} chi = r'+psi. With N = t'-t, s = r'-r: F*^t(F*^N chi) = r'+psi = s+F*^t chi = F*^t(s+chi). Injectivity: **F*^N chi = s+chi**: chi slides exactly.
4. Then F*^{mN+j} chi = ms + F*^j chi. If this equals r+psi, then F*^j chi = (r-ms)+psi. For each of the finitely many (j,psi), j < N, at most one r-ms is possible. Collect them in B. M_W is finite, so T, B and the list are finite. ∎

Steps 2-4 are **checked by Lean** in abstract form (Gliders.lean: `escape_or_slide`, `returns_on_line`; axioms propext, Classical.choice, Quot.sound; no sorry). Not in Lean: step 1 and the duality.

**Corollary A1 (no isotropic wave).** Let nu_t(r) = C(r,t), rescaled to positions r/t. Every weak limit point is a finite sum of point masses at the v_l. If d >= 2 and it is invariant under rotations, it is c·delta_0. *Proof:* an atom at v != 0 would force equal atoms on the whole sphere |v|. ∎ Nothing travels with one speed in all directions, whatever the number of values.

**Extensions.** (i) *Affine laws* x -> Fx + c, c constant in space: characters gain a phase that doesn't depend on r. Same result. (ii) *Even counts on closed groups.* Y closed subgroup, shift-invariant, F(Y) = Y, Haar measure on Y. Characters of Y: M/Y^⊥, F* injective again, windows still finite. Steps 2 and 3 hold unchanged (in 3 the shift s is fixed up to the stabiliser). Step 4 needs freeness. In general let H = {r: r+psi = psi}. Then C is supported in moving sets ms + b + H. If H = 0: Theorem A. If 0 < rank H < d: finitely many moving lines or planes, whose rescaled limits lie in finitely many proper affine subspaces; a sphere isn't contained in these, so no isotropic travelling front. If rank H = d: C is spatially periodic, no travelling front. (iii) *Infinite sums* f with sum|f^(chi)| < infinity: sum_r|C(r,t)| <= ||f^||_1 ||g^||_1, so limits are countable sums of atoms and A1 still holds. (iv) Any observable that is a local function after a local one-to-one recoding is covered.
**Not covered:** three or more moments; windows that grow with the wavelength in a non-additive way; starts other than Haar measures.

---
## B. Exactly closed linear wave laws (any law, linear or not)
**Hypotheses.** A finite, F one-to-one (onto suffices), local, uniform measure, d >= 1. f = (f_1..f_m) local functions, mean zero, not all zero. Closed law: f∘F = sum_r c(r) f∘sigma_r, c(r) complex m×m matrices, finitely many non-zero. C(k) = sum_r c(r)e^{ik.r}. (Second order in time: take now and before.)

**Lemma B1.** Let g = sum_{b,r} c_b(r) f_b∘sigma_r take at most V values, f_b depend on W. Then g depends on at most (V-1)|Q| cells, Q = (W-W)-(W-W).
*Proof.* Let g depend on cells n_1..n_J with n_i-n_j not in Q. Changing cell n_i alters g by an amount that depends only on n_i+(W-W). These sets are disjoint, so one state and changes a_i exist for which all alterations delta_i are non-zero, and they add: g = g_0 + sum of the chosen delta_i. Pick a real direction in C with no delta_i orthogonal to it, start with all negative ones switched on, then switch in order: J+1 distinct values. So J <= V-1. A set of cells always contains a Q-separated subset with at least 1/|Q| of its members. ∎
*The coordinator's lead said "boundedly many non-zero coefficients c". That is false: for f(n) = x(n+1)-x(n), the sum of f over a long interval has many coefficients but two cells. What is bounded is the number of cells.*

**Theorem B2.** For k in an open dense set, every frequency that is really present in f is locally omega_j(k) = k.v_j + phi_j, with v_j in Q^d, finitely many v_j, denominators <= m. Hence for d >= 2 no isotropic wave omega = c|k|, c != 0, not even approximately on an open set of k, can obey an exactly closed law.
*Proof.* 1. f_a∘F^t takes the values of f_a, so by B1 it depends on at most K_0 cells, for every t. Expand in the product basis e_alpha (alpha: finite set of cells with non-constant basis functions of L²(A)). Translates of e_alpha are distinct, so f lives in a free module over trigonometric polynomials with finitely many classes; write f^_{a,t}(k) in C^J. Each component has at most K_1 = |A|^{K_0} terms a_l e^{ik.r_l}, |a_l| <= ||f_a||, |r_l| <= R t + const, uniformly in t.
2. <f^_{a,t}(k), f^_{b,s}(k)> = sum_r e^{ik.r}cov(...) depends only on t-s, because the measure is invariant. So f^_{a,t}(k) -> f^_{a,t+1}(k) is a unitary map U_k of the span, which has finite dimension. By Cayley-Hamilton its eigenvalues are roots lambda_j of det(lambda - C(k)). So f^_{a,t}(k) = sum_j lambda_j(k)^t w_{a,j}(k), |lambda_j| = 1, and vectors w for different j are orthogonal. On an open dense set the distinct roots are analytic.
3. Choose times t_n with r_l(t_n)/t_n -> u_l for all l (all components). This choice does not involve k. Take a generic k_0 and k = k_0 + kappa/t_n. The spectral form tends (subsequence for the phases) to sum_j theta_j e^{i kappa.grad omega_j(k_0)} w_{a,j}(k_0) (sign convention), the other form to a sum of exponentials with frequencies in {u_l}. Terms with equal gradient can't cancel, since the w are orthogonal and |theta_j| = 1. So **grad omega_j(k_0) is in the fixed finite set {u_l}**. By continuity it is locally constant.
4. So det(zeta e^{ik.v} - C(k)) = 0 on an open set, hence for all real k (analytic). C has period 2 pi; replacing k by k+2 pi n e_i gives the roots zeta e^{ik.v}e^{2 pi i n v_i}, at most m of them. So v_i is rational with denominator <= m. ∎

**Corollary B3.** If one local f != 0 obeys f_{t+1}+f_{t-1} = sum_r c(r) f_t(.+r), then c(k) = 2cos(k.v+phi) with v in Z^d: f obeys a pure shift law. If c treats the axes equally and d >= 2, then v = 0. In particular the wave rule (1/d)S is impossible, exactly, for any local quantity of any finite one-to-one law. (Only f needs finitely many values. Unbounded or real values escape.)

---
## C. Bounded densities can't have loss-free isotropic waves (any law, any count, no invertibility)
**Hypotheses.** d >= 2; u = (u_1..u_n) real functions on X, local, with
 u∘F - u = - sum_i D_i J_i,  J_i = A_i u + b_i + (G_i∘F - G_i) + sum_l D_l H_{il},
A_i real matrices, b_i constants, **J, G, H bounded** (not necessarily local). Non-degenerate: the set K of possible averages of u over large boxes has inner points in R^n.
For a unit vector m let A(m) = sum_i m_i A_i. (Loss of order k² comes from the part of J outside this form.)

**Theorem C.** All eigenvalues of A(m) are real, and for every c != 0 the set of directions m in which c is an eigenvalue of A(m) has measure zero. So no non-zero speed is shared by an open set of directions.
*Proof.* 1. K is convex (put different patterns side by side; boundary errors vanish for big boxes). Subtract an inner point from u; this only changes b. So K contains a ball of radius c_0 around 0; |u| <= C_1.
2. Let psi_1 be real with smooth, compactly supported Fourier transform, and psi(.,tau) the Schwartz solution of d_tau psi = -sum A_i^T d_i psi, 0 <= tau <= 1, psi(.,1) = psi_1. For R large, W(t) = R^{-d} sum_x psi(x/R,t/R).u(x, F^t xi).
 W(t+1)-W(t): summation by parts in space gives R^{-1}·R^{-d} sum (d_tau psi.u_{t+1} + sum_i d_i psi.J_i) + O(R^-2). Replacing u_{t+1} by u_t costs O(1/R) in the sum over t <= R (summation by parts in time). The A_i terms cancel. The constant b_i sums to O(R^-2) per tick. H gives one more derivative: O(R^-2) per tick. G: summation by parts in time, total O(1/R). So |W(R)-W(0)| <= C/R **for every state xi**.
3. |W(R)| <= C_1||psi_1||_1 + o(1). A patched state has local averages c_0 psi(x,0)/|psi(x,0)|, so W(0) >= c_0||psi(.,0)||_1 - o(1). R -> infinity: ||psi(.,0)||_1 <= (C_1/c_0)||psi_1||_1.
4. So the multiplier e^{iA^T(xi)}, A(xi) = sum xi_i A_i, is bounded in L¹ on these functions. Apply it to an approximate identity eps^{-d}phi(x/eps): bounded in L¹, weak-* limit is a finite matrix measure mu with transform mu^ = e^{iA^T(xi)}.
5. Take traces: Theta(xi) = sum_j e^{i lambda_j(xi)} is the transform of a finite measure nu, so bounded. Along rays xi = s m, s real, boundedness forces real lambda_j(m).
6. Average over directions: m(s) = ∫Theta(s m)dm = ∫ h(s|y|) dnu(y), h = transform of the uniform measure on the unit sphere. For d >= 2 its projection to a line has a density, so h(s) -> 0. Hence m(s) -> nu({0}).
7. Also m(s) = ∫ e^{is lambda} drho(lambda), rho = distribution of the eigenvalues over directions. The mean of m(s)e^{-isc} over 0 < s < S tends to rho({c}); by 6 it tends to 0 for c != 0. ∎

*Remarks.* (i) d = 1 is a true exception (sliding). (ii) For one scalar E and one vector p with J_E = p, J_p = c²E·1, the non-degeneracy only needs that E isn't trivial: the span of K is invariant under all A_i, and these have no common invariant subspace except 0 and everything. (iii) Compactness: for such a law there are, at every large scale R, states and space-time boxes of size R in which the average of J - Au - b exceeds a fixed amount. These states fill the finite capacity. (iv) Sound escapes, because its flux isn't linear in u for strong disturbances. (v) Sup-bounds are essential: a G that is only square-integrable isn't covered.

**Corollary C1 (noise shaping, finite values).** Suppose x is bounded and x_{t+1} - (1/d)Sx_t + x_{t-1} = (1-shift in time)^m e, e bounded, m >= 3, d >= 2, and x and x_before can be chosen freely in an interval. Impossible. *Proof.* psi with psi_tautau = (1/d)Laplace psi, psi(.,1) = 0. B_t = R^{1-d} sum(psi_t x_{t-1} - psi_{t-1}x_t) changes in total by O(R^-2) + O(R^{2-m}). Start with x_before = x. The limit gives |∫psi_tau(0)x_0| <= max|x| ||psi_tau(1)||_1 with psi_tau(0) = cos(c|∇|)psi_tau(1). So cos(c|xi|) would be the transform of a finite measure, necessarily (after averaging over rotations) with a limit at infinity: false. ∎ For m = 2 only an error of the size of e remains allowed, m <= 1 isn't excluded this way.

---
## D. When is the loss smaller than k²? (even count)
**Setting.** F one-to-one, local, uniform measure (any d). H_0: local mean-zero functions with <<f;g>> = sum_r cov(f∘sigma_r, g), completed. U f = f∘F is unitary. Zero norm means: f is a local space-difference (each translation class of basis functions has coefficient sum 0). u_1..u_n local, u∘F - u = -sum D_i J_i, J local; chi = <<u;u>> invertible. For a direction m and a vector a: J = a.(m.J), J' = part of J orthogonal to all u in H_0. V(t) = ||sum_{0<=s<t} U^s J'||².

**D1 (exact).** 2S(k,0) - S(k,t) - S(k,-t) = k²(t²||PJ||² + V(t)) + O_t(k³), S(k,t) = correlation of a.u at wave vector k m. *Proof.* The left side is the variance at k of a.(u_t - u_0) = -sum_s D J_s; U-invariance removes the cross term because P J is invariant and U^s J' stays orthogonal to u. ∎ So V(t) is the broadening beyond sharp speeds.

**D2 (necessary).** If S(k,t) = e^{-iA(m)kt}chi + O(k² + |k|^p t) uniformly in t >= 0, for some p > 2 (faster loss and k³ dispersion included with p <= 3), then V is bounded, and J' = UG - G with G in the completion H_0.
*Proof.* A chi is symmetric (compare the k-linear terms at t and -t) and a.A²chi a = ||PJ||². Insert in D1, divide by k², let k -> 0 at fixed t: the term |k|^{p-2}t disappears, V(t) <= const. Then G_N = -(1/N)sum_{T<=N} sum_{s<T}U^sJ' is bounded; UG_N-G_N = J' - (1/N)sum_{T<=N}U^TJ' -> J', and a weak limit point G does it. ∎
Conversely J' = UG-G gives V <= 4||G||². **Whether bounded V implies loss below k² at times of order k^-2 is open.** Linear growth of V with zero coefficient is weaker than "UG-G".

**D3 (the criterion with a local G is false).** Cells: frozen wall bit w(x) (wall between x and x+1), bits R(x), L(x). R moves right, L left, both turn round at walls. One-to-one, local, uniform measure invariant. j = R(x)(1-w(x)) - L(x)(1-w(x-1)) is the current of R+L and is orthogonal to R+L and w. j = UG-G in H_0 with G = (distance to the next wall on the left, minus its mean)·(R+L), square-integrable but not local. No local G' exists: in a wall-free stretch longer than its window, one R-particle changes the total of G' by an amount that doesn't depend on its place, so the total of UG'-G' - differences is 0, but the total of j is 1. In d dimensions: one such pair of lanes per axis. ∎

**D4 (k⁴ loss).** Combine: with G, H *bounded*, isotropic waves are impossible for d >= 2, for every finite law (Theorem C). A one-tick loss of k⁴ (J' a local space-difference) is the case G = 0. **Open:** G square-integrable but unbounded, as in D3.

---
## E. Counter-construction: loss k² with a coefficient as small as one likes
Cell: 2d channels a = ±i. Channel state (n,l), n whole number, 0 <= l < g(n), g(n) = round(K exp(-n²/2s²)), |n| <= N. Finite. Write E = sum n_a, A_i = n_{+i}+n_{-i}, P_i = n_{+i}-n_{-i}. Unrounded target: A_i -> 2E/d - A_i, P kept, i.e. n_a -> E/d - n_{-a}; followed by streaming n_a -> cell x+a this gives E_{t+1}+E_{t-1} = (1/d)SE_t exactly (the known wave rule with 2d numbers, report 4.11).
**Rounded collision.** Centre c in Z^d with sum c_i = E, |c_i - E/d| <= 1, chosen by E mod d and by a hidden register h in the cell (an element of the cube group, never changed; acting on it together with the channels makes the law treat the axes equally). n_{±i} -> n_{±i} + c_i - A_i. Do it if the joint label L < min(g-product before, after), keeping L; otherwise do nothing.
**E1 (proved).** Finite reach, finite alphabet, own inverse, keeps E and P exactly; then streaming: a one-to-one law, uniform measure invariant. (A_i -> 2c_i - A_i keeps E and hence c.)
**E2 (proved).** Q_i = A_i - E/d. UQ_i = -Q_i + eps_i in H_0, with ||eps||/||Q|| = O(s^{-1/2}) if K, N are chosen large enough for s. *Proof.* Accepted: |eps_i| <= 2. Rejected: eps_i = 2Q_i, with probability <= |ln(g-ratio)| = O((1+|Q|)/s²), because with delta_i = c_i - E/d, sum delta_i = 0, the sum of the n² changes by 2 sum delta_i(delta_i - Q_i). E Q² ~ s², E|Q|³ ~ s³. So ||eps||² = O(s). ∎ (K, N large make rounding and cut-off errors of g negligible.)
**E3 (proved).** The part of the P-flux outside E, P is Q (up to space-differences), and 2Q = eps - (UQ - Q). So sqrt V(t) <= ||Q|| + t||eps||/2. For every time T the broadening up to T is at most a constant times ||Q||², if s is large enough. *Not proved:* that V grows with a small linear rate nu = eta/(4(2-eta)) (d=2), eta = -relative memory loss = 1+<Q,UQ>/||Q||². That's the simulated part.
**E4 (d = 2, better collision, used in the simulation).** E even: Q -> -Q. E odd: allowed Q are 1,-3,5,-7.. (or mirrored). Put them in a chain by |Q| and match labels between neighbours, greedily from outside. Every step is Q -> -Q±2, up to a small remainder; eta ≈ 1/(4s²).

**Order-m carrying on whole numbers (proved).** v = Sx/3 - y + sum_{j=1..m}(-1)^j binom(m,j)e_j, x' = nearest integer, e' = x'-v in {-1/3,0,1/3}, registers shift. Inverse: v = x'-e' gives y - (-1)^m e_m; since |e_m| <= 1/3 and y is whole, both are determined (this needs the last coefficient ±1). Kick = (1-shift)^m e, so a mode of angle w is driven with power (2/27)(2-2cos w)^m if the e are independent; average over all modes (2/27)(1, 2, 14/3, 12) for m = 0..3 in d = 3. The deviation from the exact wave is purely additive: the wave itself isn't damped.
