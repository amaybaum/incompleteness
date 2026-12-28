# F2: proofs (one author, not yet criticised)

Notation as in S3. X = A^(Z^d), F one-to-one, local, commutes with shifts, uniform measure E. u = (u_1..u_n) real, local, E u = 0, u∘F - u = -sum_i D_i J_i, J_i local. U f = f∘F. U_a = sum over all cells of u_a. <<f;g>> = sum_x cov(f∘sigma_x, g); H_0 its completion; ||.||_0 its norm, ||.||_q the L^q norm. chi = <<u;u>>. a.u, m.J: contractions in the component and the space index.

---
## Theorem 1. The mean flux is never exactly linear, unless everything slides
**Hypotheses.** d >= 1. u_a depends on **one cell** each (after any one-to-one recoding of the law into blocks). Non-degenerate: no combination b.u, b != 0, is constant. mu_b = product measure with one-cell weight exp(b.u)/Z(b), P(b) = log mean of exp(b.u) = pressure, ubar = grad P(b), Jbar_i(b) = E_b J_i.
**Claim.** If Jbar_i = A_i ubar + const (real matrices A_i, i = 1..d) for b in some open set, then R^n is the direct sum of joint eigenspaces of A_1..A_d: every mode has w = k.v with one of at most n fixed vectors v. In particular for d >= 2 no isotropic wave system has an exactly linear mean flux. No hydrodynamics is assumed.

*Proof.* 1. mu_b is invariant under F. On a torus of side L above the reach, F is a bijection of a finite set and keeps U, so it keeps the weight exp(b.U). Let L -> infinity for local functions.
2. *Symmetry of the flux.* S_ac(x,t) = cov_b(u_a(x) at time t, u_c(0) at time 0) has finite support in x, and S_ac(x,-t) = S_ca(-x,t). From the conservation law, sum_x x_i[S_ac(x,1)-S_ac(x,0)] = <<J_{i,a};u_c>>_b. The same with t = -1 gives -<<J_{i,a};u_c>>_b, and by the symmetry also -<<J_{i,c};u_a>>_b. So <<J_{i,a};u_c>>_b = d Jbar_{i,a}/d b_c is symmetric in a, c.
3. Jbar and P are real-analytic on all of R^n (finite sums of exponentials, positive denominators). So the linear relation holds for all b, and step 2 gives for all a, c, i
 d_a (A_i grad P)_c = d_c (A_i grad P)_a on R^n. (*)
4. |P(b)| <= C|b|, so P is a tempered distribution. By (*) its Fourier transform lives on the vectors eta with eta_a (A_i eta)_c = eta_c (A_i eta)_a for all a, c, i: eta = 0 or a **common real eigenvector** of all A_i. These lie in finitely many independent joint eigenspaces E_v = {A_i eta = v_i eta}.
5. Let zeta be orthogonal to all E_v. On the support zeta.eta = 0, and a tempered distribution has finite order, so (zeta.eta)^k P^ = 0 for some k: P is a polynomial along zeta. It grows at most linearly, so it is affine along zeta and Var_b(zeta.u) = zeta.P''zeta = 0. By non-degeneracy zeta = 0. So the E_v span R^n. []

For the wave system u = (e,p), J_e = p, J_p = c^2 e·1 the short form of steps 4-5 is: symmetry forces P_{jk} = c^2 delta_jk P_ee and P_ej = 0 (d >= 2), hence P is quadratic, which bounded densities forbid.

**Corollary 1.** For an isotropic wave system with one-cell densities, d >= 2, some derivative of finite order >= 2 of Jbar(ubar) at the even count is not zero.
**Limits.** Densities that spread over several cells: steps 1-3 work only for small b (unique Gibbs measure; *from memory, to be checked*). P could in principle be quadratic near 0 and leave that form behind a phase transition. I did not exclude this. **Open there.**

---
## Theorem 2. Waves that lose less than k^2 must satisfy a null condition (d = 2, 3)
**Hypothesis (W_p).** M an open set of directions, k = kappa m, m in M, 0 < kappa < kappa_0; a(k) real vectors, smooth and constant along rays; w(k) real, smooth, |d^j w| <= C_j kappa^{1-j}, w(kappa m)/kappa -> c(m). S(k,t) = sum_x e^{ik.x} cov(u(x,t),u(0,0)). For t >= 0
 |a.S(k,t)a - e^{-iw(k)t} a.S(k,0)a| <= C(kappa^2 + kappa^p t).
(One branch is enough. Dispersion of any strength is allowed through w.) Only two-point correlations enter.
Put J'(m) = a(m).[m.J - c(m)u] and B_m(a',a') = sum_{y,z} E[J'(m)(0) a'.u(y) a'.u(z)].

**Claim.** If d = 2 and p > 2, or d = 3 and p > 17/7 = 2.43, then
 **B_m(a(m'),a(m')) = 0 for all m, m' in M.**
Meaning: for one-cell densities B_m is the second derivative at b = 0 of the mean of J'(m).

*Proof.* **Step 1, V bounded.** S3's D1 for the scalar a.u: 2S(k,0)-S(k,t)-S(k,-t) = kappa^2(t^2||P_u(a.m.J)||^2 + V(t)) + O_t(kappa^3), V(t) = ||sum_{s<t}U^s J''||_0^2, J'' = a.m.J minus its projection on u. Let chi_a = a.chi a. By (W_p), divided by kappa^2 and with kappa -> 0 at fixed t: t^2||P_u(a.m.J)||^2 + V(t) <= c^2 t^2 chi_a + C. The first order in kappa of (W_p) gives <<a.m.J;a.u>> = c chi_a, so by Cauchy-Schwarz ||P_u(a.m.J)||^2 >= c^2 chi_a. So V <= C. For t -> infinity equality holds, so P_u(a.m.J) = c a.u and J'' = J'(m). As in D2 there is G in H_0 with **J' = UG - G**.

**Step 2, test function.** Fix m, m'. gamma: smooth bump on R^d\{0}, support in the cone of M around m'. g^(k) = kappa^{-d/2}gamma(k/kappa). phi = sum_x int dk/(2pi)^d g^(k)e^{-ik.x} a(k).u(x) (complex), q = |phi|^2 - mean, N = kappa^{-theta}, 0 < theta < 1, Q = (1/N) sum_{0<=s<N} U^s q. In H_0 only shift sums count, so the class of |phi|^2 depends on |g^|^2 alone (Parseval). phi_N := phi with g^ e^{-iwN} gives the **same class** q.

**Step 3, Q is almost invariant.** UQ - Q = (U^N q - q)/N = (|phi_N + r|^2 - |phi_N|^2)/N in H_0, r = U^N phi - phi_N. By (W_p) ||r||_2^2 <= C(kappa^2 + kappa^{p-theta}) =: C delta^2 (sign of t: S(k,-t) is the conjugate for real a). All moments of phi, phi_N, U^N phi are bounded, since they are weighted sums of finite-range dependent bounded variables with bounded sum of squares, and U keeps the law of phi. So by Hoelder the difference of squares has L^2 norm <= C delta^{1-eps}. It lives, up to tails of order kappa^M for every M, in a box of side kappa^{-1-eps} (as N < 1/kappa, reach and phase e^{-iwN} spread it by less). For f living in a box of side R: ||f||_0 <= C R^{d/2}||f||_2; tails are summed over doubling shells. Result:
 ||UQ - Q||_0 <= C kappa^{theta - d/2 - eps'} delta^{1-eps}.

**Step 4, overlap with J'.** <<J';U^s q>> = <<U^{-s}J';q>> = int |g^|^2 a_a a_b sum_y e^{ik.y} T_s^{ab}(y) dk/(2pi)^d, T_s^{ab}(y) = <<U^{-s}J';u_a(0)u_b(y)>>.
 (i) T_s(y) = 0 for |y| > C(s+1): otherwise one factor is independent of the rest and has mean 0.
 (ii) sum_y |T_s(y)|^2 <= C, since the elements u_a(0)u_b(y) of H_0 have a banded bounded Gram matrix (Bessel), and ||U^{-s}J'||_0 = ||J'||_0.
 (iii) sum_y T_s^{ab}(y) = E[J' U_a U_b] =: B^{ab} for **every** s, because U_a, U_b are exactly kept (large torus).
 (iv) T^{ab}(y)+T^{ba}(y) is even in y, so e^{ik.y} may be replaced by cos(k.y), 1-cos <= k^2y^2/2.
 Hence |<<J';U^s q>> - beta| <= C kappa^2 N^{2+d/2}, beta = int|gamma|^2 a(k).B_m a(k) dk/(2pi)^d. This tends to 0 if theta < 4/(d+4).

**Step 5.** <<J';Q>> = <<G;(U^{-1}-1)Q>>, so |beta| <= o(1) + ||G||_0 ||UQ-Q||_0. The right side tends to 0 if theta + min(1,(p-theta)/2) > d/2.
 d = 2: theta just below 2/3 works for every p > 2. d = 3: with p >= 2+theta one needs 1/2 < theta < 4/7 (possible); otherwise p + theta > 3, theta < 4/7: p > 17/7. So beta = 0 for every bump near m', hence B_m(a(m'),a(m')) = 0. []
For d >= 4 the window closes (theta > 1 needed, < 1/2 allowed).

**Corollary 2 (axis-symmetric e, p).** u = (e,p), all axes and reflections equal, one-cell densities, a(m) = (c,m), P = chi(b_e^2+c^2|b_p|^2)/2 + P_3 + ..., J_{i,.} = grad phi_i. General cubic terms: P_3 = A b_e^3 + B b_e|b_p|^2; phi_{i,3} = C b_e^2 b_{p,i} + D b_{p,i}|b_p|^2 + E b_{p,i}^3. Theorem 2 forces **A = D = E = 0, B = C** (hand calculation: compare powers of m.m'; confirmed by computer algebra for d = 2, 3). In the densities the only quadratic term left in the mean stress is B·delta_ij(c^2 e^2 - |p|^2)/(c^2 chi^2): the null form known from wave equations. If the law has a symmetry u -> -u, also B = 0.
*Proof of the formula.* phi_{i,2} = c^2 chi b_e b_{p,i}. ebar = chi b_e + B|b_p|^2, stress_ij = delta_ij(c^2 chi b_e + B b_e^2). Subtract c^2 ebar. []
*Consequence.* If an average quadratic response isn't of null form, loss k^p in an open set of directions is impossible for p > 17/7 in d = 3 (p > 2 in d = 2). This is K3's heuristic for n = 2, now proved at the exponents that matter, with weaker constants than the heuristic d/2.

---
## 3. The filter "n-th derivative" cannot close the gap
**3a (proved).** For every R there are finite one-cell weights for which **all derivatives of the mean flux of order 2..R vanish at the even count**, for every law of streaming type (2d channels, channel number n with multiplicity g(n), collision keeps E = sum n and P_i = n_{+i}-n_{-i}, then streaming; S3's gas).
*Proof.* mu_b gives channel ±i the tilt b_e ± b_{p,i}. With W = log mean exp(theta n): P = sum_i[W(b_e+b_i)+W(b_e-b_i)], phi_i = W(b_e+b_i)-W(b_e-b_i). So everything is quadratic up to order R+1 iff the cumulants 3..R+1 of n vanish. Such integer multiplicities exist: a discretised bell curve of large width misses the Gaussian moments up to order R+1 by very little; the map weights -> moments is onto, so a small change corrects them with all weights positive; the solution set is an affine space with rational coefficients (rational variance), so rational, hence integer, solutions are dense. []
Examples (checked exactly): multiplicities 1,4,1 on -1,0,1: cumulants 3,4,5 vanish, 6 doesn't. Multiplicities 1,9,45,70,45,9,1 on -3..3: cumulants 3 to 7 vanish, so derivatives 2 to 6 vanish.
Not all orders can vanish (Theorem 1). But the filter costs nothing: such gases still have an ordinary, k^2, broadening unless the collision is special. So the mean flux alone can never exclude the gap at a fixed p.

**3b (heuristic, contradicts the lead and K3 section 3 for n >= 3).** The formula p <= (n-1)d/2 assumes that products of n waves with wave numbers summing to 0 don't oscillate. For n = 2 (k and -k, same branch) this is right. For n = 3 the product turns with frequency Omega = c(|k_1|+|k_2|-|k_1+k_2|), zero only for parallel waves. Counting pairs with Omega t < 1 gives F(T) ~ T^{-(d-1)/2} and
 V(t) ~ t^{(5-d)/2 - (3d+1)/(2p)}: unbounded only for p > (3d+1)/(5-d) = 7/3 (d = 2), **5 (d = 3)**, not p > d.
If the frequency bends downwards (w = ck - gk^3, as the wave rule does except along the diagonals), Omega never vanishes; for d = 3 int d^3k_1 d^3k_2 /Omega^2 converges at small k (power 3d-7 = 2) and V stays **bounded** for every p. d = 2: V ~ t^{1/3}.
So p = 3.6 in d = 3 does **not** need a vanishing 3rd derivative by this argument. (Slowly decaying products with transverse momentum, which doesn't oscillate, would matter; for n = 2 they concern the terms D, E above. I did not treat them for n = 3.)
Quadrature (sealed): slopes of F for T = 1000..3000: d = 2: -0.50, d = 3: -1.00 (predicted -0.5, -1.0; lead: 0). Sum branch -2.0 as predicted. Downward bend: -2.0 in d = 3; in d = 2 -1.6, predicted -2: missed.

**3c (conditional).** Assume, besides V bounded, that a translation-summed product q of n wave packets of size l with overlap beta != 0 with J' satisfies |sum_{s<t}<<J';U^{-s}q>>| >= beta t/2 up to t = eps l^p. Since ||q||_0 <= C l^{(n-1)d/2}, then V(t) >= c t^{2-(n-1)d/p}, unbounded for p > (n-1)d/2. This is all that is rigorous in the lead; for n >= 3 the assumption fails for generic products by 3b.

---
## Theorem 4. Exactly kept second moments
**4a. One of them is compatible with a finite law.** Single-speed gas: cell = 2d bits n_v, v = ±e_i; any collision that keeps e = sum n_v and p = sum v n_v; then streaming. For finite configurations sum x.p grows by sum e per tick and sum|x|^2 e by 2 sum x.p + sum e (p after collision). So sum|x|^2 e - 2t sum x.p + (time polynomial) sum e is exactly kept. One-to-one, finite, local. It fixes only the trace of the stress, not the part that causes the k^2 loss. So it doesn't help. []

**4b. The full set is impossible.** Hypotheses: d >= 2, e local real density of a one-to-one local law with a quiet reference state (all cells 0, fixed). For all finite disturbances, with some local h_ij: sum e and sum x_i e have zero second time difference (sum e constant), and Q_ij = sum x_i x_j e + sum h_ij has second time difference 2c^2 delta_ij sum e, c != 0. Equal treatment of reflections; two patterns with different averages of e exist. **No such law exists.**
*Proof.* 1. Let f = e_{t+1} - 2e_t + e_{t-1} - c^2 Lap e_t + (1/2) sum_ij D_iD_j (second time difference of h_ij) (sign/shift conventions chosen so that moments match; Lap = lattice Laplace). f is local and all its moments sum x^beta f, |beta| <= 2, vanish on finite disturbances. Expand f in products e_alpha of one-cell functions that vanish at the reference value. Translates of e_alpha are independent, so for each class the finitely supported coefficients have vanishing moments up to order 2. As Laurent polynomials in shifts they lie in the third power of the ideal (z_1-1,...,z_d-1). So f = sum D_iD_jD_k H_ijk with local, bounded H.
2. eta(x,tau): Schwartz solution of eta_tautau = c^2 Lap eta, eta(.,1) = 0, eta_tau(.,1) = g. W_t = R^{1-d} sum_x[eta_t e_{t-1} - eta_{t-1} e_t], eta_t = eta(x/R,t/R). Change per tick: O(R^-2) from H, O(R^-3) from discretisation, and the h-term is a time difference with prefactor O(R^-1) in total after summation by parts in time. So |W(R)-W(0)| <= C/R for every state.
3. |W(R)| -> |int g·e| <= C||g||_1. At time 0 patch the two patterns, each finely mixed with its reflections so that the mean flux of e vanishes, according to the sign of eta_tau(.,0) = cos(c|∇|)g. The difference to the exchanged patching gives (difference of averages)·||cos(c|∇|)g||_1 <= C||g||_1 for all such g.
4. So cos(c|xi|) would be the transform of a finite measure. Its average over rotations must have a limit as |xi| -> infinity (d >= 2, as in Theorem C). It has none. []
So exact multipole laws of the kind that give k^4 are excluded for waves by finite capacity. (With h = 0 and exactly linear flux this is contained in S3's Theorem C.)

---
## 5. What stays open
J' = UG - G with G square-integrable, isotropic wave, d = 3, p > 17/7: allowed only if the quadratic mean response is null (automatic if the law has u -> -u symmetry). Neither excluded nor constructed. Missing for exclusion: a mechanism beyond the mean flux. Theorem 1 gives some non-zero higher derivative, but its products of waves either oscillate or are controlled only by unproved many-point statements. Missing for construction: any one-to-one collision with UQ = -Q + (small coboundary) for the traceless stress Q. Theorem C says that G must then be unbounded.
