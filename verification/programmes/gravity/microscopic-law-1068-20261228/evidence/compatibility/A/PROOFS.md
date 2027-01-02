# Proofs A: what OI would lose
V1 continuous angles, V2 rounded to q angles, V3 with registers. y before, x now, x' next; deg = 2d; z_n = neighbours' sum. "Paper" = proof below, checked by nobody else. "Calc" = own small calculation (13.9 of 25 s; sheets 1 to 4 sealed first).

## 1. The many-component law (V1)
Each cell holds a unit vector in R^N (C^K counts as R^{2K}, with real product a.b = Re<a,b>). Each ordered neighbour pair has a matrix M_nm with **M_mn = transpose (adjoint) of M_nm**, constant in time. z_n = sum_m M_nm x_m, u = z/|z|.
 **x' = 2(u.y)u - y if z != 0, x' = y if z = 0.** For N = 2 and M = 1 this is the angle law.

**Theorem 1 (paper; calc on C^3).**
(a) One-to-one, second order, reach one, no use of x_n itself. The reversal (y,x) -> (x,y) turns the law into its inverse. (y -> x' at fixed x is its own inverse.)
(b) E(y,x) = - sum_n y_n.z_n(x) is exact. With orthogonal/unitary M, E + const = sum over ordered pairs of (1 - y_n.M_nm x_m) >= 0.
 *Proof.* x'.z = y.z. So E(x,x') = -sum_n x_n.sum_m M_nm x'_m = -sum_m (sum_n M_mn x_n).x'_m = -sum_m z_m.x'_m = E(y,x).
(c) Let A_n be antisymmetric with M_nm A_m = A_n M_nm ("kept by the links"). Then Q_A = sum_n y_n.A_n z_n is exact.
 *Proof.* x' + y is parallel to z and z.Az = 0, so x'.Az = -y.Az. Q_A(x,x') = sum x_n.A_n M_nm x'_m = sum_m z_m.A_m x'_m = -sum x'_m.A_m z_m = sum y_m.A_m z_m.
 Trivial links: N(N-1)/2 charges. Links with generic curvature: none.
(d) Local covariance: x_n -> G_n x_n, M_nm -> G_n M_nm G_m^{-1} with G_n in O(N) (or U(K)) maps solutions to solutions. *Proof.* z_n -> G_n z_n, and reflection commutes with orthogonal maps. Not for length-changing G.
(e) Product of uniform measures on spheres and every density exp(-E/T + b.Q) are stationary (at fixed x each cell undergoes an orthogonal map).
Calc: 20 ticks, L=4, block links U(2)+1 in a random gauge: dE = 5e-15, block charge 2e-15, covariance 3e-13, reversal 4e-13. Control generator not kept by the links: changes by 4.9.
*Limits.* If links change in time, (b) and (c) fail as proved. SM 6.1 wants links determined by the matter field; no exact energy is known for that.

**Prop. 2 (only choice).** At fixed z != 0 the reflection is the only map with x'.z = y.z and x'^z = -y^z (split x' along and across z).

**Theorem 3 (matrices don't work).** Cells hold Y, X in U(N), pair energy -Re tr(Y+ X). The matching rule X' = V Y+ V (Z = VH, V unitary, H > 0) is one-to-one and keeps E exactly, and the phase charge Im tr(Y Z+). But for U(N), N >= 2, and SU(N), N >= 3, and generic (Y,Z), **no** unitary X' keeps E and balances both the left and the right charges in the cell. SU(2) works: it is Theorem 1 with N = 4.
*Proof.* Balance means (X'+Y)Z+ and Z+(X'+Y) Hermitian. Write X'+Y = VT. Then TH = HT+ and HT = T+H, so H^2 T+ = HTH = T+H^2; hence T commutes with H, TH = HT+ = T+H, T = T+. For simple spectrum T = diag(t_i), real. With W = V+Y unitary, T - W unitary gives T^2 = TW + W+T; off the diagonal t_i W_ij + t_j conj(W_ji) = 0. A nonzero solution needs W_ij W_ji real for some pair, or W_ij = W_ji = 0, which is not generic. So T = 0, X' = -Y, and E changes sign. For SU(2) H is a number and t_1 = t_2 solves it.
Calc: left charge of X' = VY+V changes by 21 (U(2)), 36 (U(3)), 19 (SU(3) start); by 4e-14 for SU(2). *Not excluded:* rules where cells balance only jointly.
*Consequence:* SM's "matter on links", V_K x V_K*, can't be a unitary-matrix angle law with exact local charges. It can be a long unit vector in the space of any unitary representation.

## 2. Small waves about a calm state (V1)
Calm: E = 0, i.e. y_n = M_nm x_m on all pairs (orthogonal links). Around every closed path the links must then leave the vector unchanged. In a suitable gauge x = y = e and M = 1 on e, M = B_nm on the space across e.

**Theorem 4.** With x = e + xi, y = e + eta (xi, eta across e), to first order
 **xi'_n = (1/d) sum_m B_nm xi_m - eta_n.**
*Proof.* z = deg e + sum B xi; u = e + (1/deg) sum B xi; x' = 2u(u.y) - y = e + (2/deg) sum B xi - eta.
This is SM 4.4's update (kinetic matrix 1, links B). Consequences:
1. **The number 1/d comes out**; SM 4.1 (Scope) says it is assumed at observer level. (Still the microscopic law in a calm state, not SM's trace-out.)
2. **One component is lost.** R^N gives N-1 real waves; C^K gives K-1 complex waves and one real, neutral phase wave.
3. The linear symmetry is only the part that fixes e: O(N-1), or U(K-1) with U(K) links.
4. Internal weights M = diag(mu_a), e along the largest mu_e: cos w_a = (mu_a/mu_e)(1/d) sum cos k_j. So SM Theorem 4 survives with ratios. The direction e is massless; unequal weights make the rest massive.
5. Each broken direction A e != 0 has an exact charge linear in the wave: the "momentum" of the angle law. Unbroken A have quadratic charges.
6. For N >= 3 the boost x_t -> R^t x_t isn't a symmetry of all solutions: it needs (reflection)R^{-1}(reflection) = R, true only if z lies in the plane of a plane rotation R.

**Theorem 5 (no 3,2,1 from the calm state).** K = 6, trivial links. In every state unchanged by the symmetries that fix e, Sigma = <phi phi+> = a P_e + b(1 - P_e): multiplicities (1,5), stabiliser U(5) x U(1), never (3,2,1). *Proof.* These symmetries include U(5) on the space across e; Schur. The unbroken group O(11) shows T_1, E and the rest of A_1 are not distinguished.
**Lemma 6.** If cube rotations act on the six components as on the six links, the only direction e they keep (up to sign) is A_1. *Proof.* 6 = T_1 + E + A_1 has one one-dimensional part. Then T_1 and E (5 complex) become waves, but A_1 leaves only one real, neutral wave. So the hypercharge block is spent on the order.
**Repair.** C^7 = C e + V_link: exact residual symmetry U(6) with equal weights, six complex waves, plus one real neutral wave. SM Theorems 5 and 7 then apply to V_link word for word, *with the same hypotheses*. But by U(6) symmetry Sigma on V_link is b.1 in the calm state, so (3,2,1) must again be put in. SM 4.4 (Remark, selection) already calls this open. The repair works for any unitary representation, so it selects nothing.

**Six separate angle laws** (one angle per component) keep SM's Prop. 4b literally (independent identical components), but the continuous symmetry is abelian, U(1)^6. No SU(3), SU(2).

## 3. Doubling and Dirac (V1)
**Scalar waves.** cos w = (1/d) sum cos k_j: w = 0 only at k = 0, w = pi only at (pi,pi,pi). The substitution (-1)^(n+t) exchanges them and is trivial on each of the two worlds. So one massless real scalar per broken direction and world: no doubling. The other corners have cos w = +-1/3, as in SM Theorem 8b.

**Theorem 7 (Dirac form is possible, by hand).** On C^{1+K} take links 1 on e and, on C^K, i eta_j(n) forward, -i eta_j(n) backward (eta = staggered signs 1, (-1)^{n1}, (-1)^{n1+n2}). E >= 0, U(K) charges and the calm state are exact. With xi_t = i^t chi_t:
 **chi_{t+1} - chi_{t-1} = (1/d) sum_j eta_j(n)[chi_t(n+j) - chi_t(n-j)]**,
the massless staggered Dirac equation; cos w = +-(1/d) sqrt(sum sin^2 k_j).
*Proof.* Insert into Theorem 4. D = sum eta_j(T_j - T_j^{-1}) has anticommuting terms, so (iD)^2 = 4 sum sin^2 k_j.
*Limits.* (i) The links are put in; SM's linear rule could take them as well; they break H-hop. (ii) **Two light speeds:** 1/d for these waves, 1/sqrt(d) for the phase wave. A weight sqrt(d) on the block equalises them, exactly at the edge of stability (at k = (pi/2,pi/2,pi/2) the cosine reaches 1). (iii) Bosons with positive energy for both signs of frequency; no spin-statistics, no chirality. The usual staggered doubling is untouched. (iv) If e too felt the signs (product -1 around each square), no state would have E = 0. (v) An on-site mass term would join the two worlds, so neither world can produce one (V1, V2; not V3, whose register joins them).
**Calc (T = 0.5, Gibbs start), damping at the tip k = 0:** L = 8: 0.0060, L = 16: 0.0029, L = 32: 0.0016 per tick (40 to 320). Phase wave of wavelength 32 in the same run: 6e-5, 27 times weaker. My prediction (independent of L) **failed**; by the sealed rule: *not decided* whether these waves live arbitrarily long. My k = 0 control in the plain law was badly built (the order direction turns in small boxes).

## 4. Linear results that fail or survive
**Lemma 8 (one dimension is identical).** d = 1, V2, q odd: 2 arg(e^{ia}+e^{ib}) = a + b mod 2 pi unless opposite, and opposite is impossible for odd q. So the law **is** OI's linear rule mod q, without rounding. For even q it differs exactly at opposite neighbours. Calc: q = 3..13; periods qL in five cases. Hence SM Appendix A (A.1 to A.3) survives for odd q. A.4 only for uncoupled copies with mu = 1. In d >= 2 the rule isn't additive (d = 2, q = 5: 500 of 625 neighbour sets differ), so matrix, Jordan form, normal modes and quadratic invariants have no counterpart.
**Lemma 9 (rescaling).** x -> lambda x commutes with V1 only for lambda = +-1 (the only automorphisms of the circle). V2: neighbours (1,0,0,0,0,0), q = 101: target 0; doubled: 1, not 0. Calc: lambda = 2 fails in 1977 of 2000 draws, lambda = -1 in none. The common shift and, for vectors, the common phase survive.
**Lemma 10 (no action of SM's kind).** An action sum x_t x_{t+1} - V(x_t) needs d(2 arg z_n)/dx_m symmetric in n,m. It is w_nm = 2 cos(x_m - arg z_n)/|z_n|, not symmetric when |z_n| != |z_m| (V1). Substratum 4's action for the linear rule fails in this form. Other actions not excluded.
**Lemma 11 (state-dependent couplings).** delta x'_n = sum_m w_nm delta x_m - delta y_n with sum_m w_nm = 2 (V1). Strengths depend on the state; the list of neighbours doesn't.
**Item (xiii) of Main's ledger**, x' = F(x) - y in a finite group: V2 yes, except cells with z = 0. There one may choose any F: one-to-one, E and P stay, the exact shift symmetry goes.
**Lemma 12 (memory).** Start uniform; one cell read in both slices. SM 4.1.2 (no return into a convex region) proves for the linear rule that such an observer has no memory beyond the present. If this held here, C = E e^{i(x4 - 2x2 + x0)} = 0. *Proof.* (x2,x3) decides the law of x4; x0 is uniform and independent of (x2,x3), because x2 = 2 arg z1 - x0 and x3 contains a fresh uniform x1 which z2 doesn't see (each x2 of a neighbour contains its own fresh x0). Calc: C = 0.0039(2) in d = 2, 0.0030(3) in d = 3; linear control 0.000(0.5e-3). A first, smaller run was undecided. So **the theorem fails** (V1; for V2 at large q by continuity), and native readback at uniform start exists *(simulated)*.
**Lemma 13 (area bound).** Gibbs state, V1: I(V;V^c) <= 4 |crossing edges|/T nats. *Proof.* I + D(rho_V x rho_c || rho) = (1/T)(<E_cross>_product - <E_cross>_rho), and each crossing edge has two terms in [0,2]. Also exp(-E/T) links only neighbours, so it has the spatial Markov property that SM 3.1 must assume. V3 (KF3's register): exp(-(E + sum D)/T) is exactly stationary and Markov, so SM's bound 2|boundary| log2(states) applies in a state with waves. V2: no exact Gibbs state known. An upper bound only, not S = eta A.
**Lemma 14 (rounding vectors, N >= 3).** Suppose rounded axes always give exact reflections that permute one finite set spanning R^N, irreducibly. Then the mirrors generate a finite reflection group; for fixed N >= 3 there are finitely many irreducible ones (Coxeter), so the grid can't be refined. V2 of the many-component law thus needs another kind of rounding, and loses continuous local covariance (A6) except for a finite group. V3 with several components: not constructed.

## 5. Finite results of Main, V1 to V3
P-indivisibility (Main 2.3) uses a finite set and a bijection: V2, V3 yes. V1: exact return is lost; Main's substitute (NR) isn't shown. T-reversal: V1, V2, and V3 with KF3's register (its move is an involution at fixed x, D unchanged by reversal). Counting of transitions (SM Theorem 19): V2, V3; V1 with the uniform measure instead of counts.
**Tension.** Main's canonical measure is uniform, where no waves with one speed exist. Waves need the Gibbs state, whose hidden part isn't independent of the visible part. Results that assume a uniform, independent hidden prior (Main 2.3 as stated, SM 19 and Prop. 4b, GR 3.2 lemma) and the wave results then hold in *different* states. OI's own rule shares this: it has no waves with one speed in the uniform state either (earlier round); SM leaves that step open as the bridge from the rule to the observer-level operator (4.1, Scope).
