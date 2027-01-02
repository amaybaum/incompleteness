# S1: complete proofs

## 0. Notation

- Basic rule on Z^d, x_{t+1} = S x_t - x_{t-1} mod q. A *state* is the pair (x_{-1}, x_0). d >= 2 unless said otherwise.
- D = sum_i (z_i + z_i^-1). For q = p prime: K = F_p(z_1..z_d); A = F_p[z^±][tau]/(tau^2 - D tau + 1); this is free over F_p[z^±] with basis 1, tau.
- A character of the state reading (u at x_{-1}, v at x_0), u, v finitely supported, is an element a of A (basis 1, tau; reflect z if wanted). One tick back multiplies by tau (packet 3.1: F*(u,v) = (-v, u+Sv)). So the character a read after T ticks is the character tau^T a of the start.
- N(b) = number of cells n at which the coefficient pair of b in A is non-zero.
- delta = tau - tau^-1, delta^2 = D^2 - 4. If p = 2, delta = D. In all cases delta != 0.

**A is a domain for d >= 2.** If tau^2 - D tau + 1 had a root in K, the root would be integral, so in F_p[z^±], and a unit (the product of the roots is 1), so c z^n; then D = c z^n + c^-1 z^-n has at most 2 terms, but D has 2d >= 4. So L = Frac(A) is a quadratic field extension of K, separable because delta != 0. Let sigma be its non-trivial automorphism: sigma(tau) = tau^-1.

**Leading exponents.** Let l: Z^d -> R be linear and injective with l(e_i) > |l(e_j)| for j != i. In the field H_l of Hahn series over F_p (supports well ordered downwards for l), D has leading monomial z_i. Then tau^-1 -> sum_k Cat_k D^{-2k-1} defines an embedding L -> H_l with leading exponent nu_i(tau) = e_i. nu_i : L^* -> Z^d is a homomorphism, nu_i(z^n) = n. *(X)* A root of unity zeta in L has nu_i = 0 and lies in F_p: subtract its leading constant u in F_p^*; zeta - u is algebraic over F_p; if non-zero it is a root of unity, so nu_i(zeta-u) = 0, but its leading exponent is smaller than 0.

**Derivations.** partial_k = z_k d/dz_k on K extends uniquely to L and commutes with sigma. Put lambda_k = partial_k(tau)/tau; sigma(lambda_k) = -lambda_k. (partial_k tau = tau partial_k D/delta, so lambda_k = (z_k - z_k^-1)/delta != 0.)
*(Y)* If partial_k x = 0 for all k then x is in L^p. Proof: L is separable over K and purely inseparable over K L^p, so L = K L^p; comparing degrees, [L:L^p] = [K:K^p] = p^d, so L is the direct sum of z^j L^p, j in {0..p-1}^d. partial_k acts on z^j L^p as multiplication by j_k. QED

**Heights.** *(Z)* Fix beta in L^*. The set of c in L with c^P = tau^-R z^S beta for some P = p^m, |R| <= 2P, S in {0..P-1}^d, is finite. Proof: choose h != 0 in F_p[z^±] with h beta in A. Then (hc)^P = h^{P-1} (h beta) tau^-R z^S is in A, so g = hc is integral over F_p[z^±]. Write g = alpha + gamma tau, alpha, gamma in K. gamma delta = g - sigma g, so gamma delta^2 = (g - sigma g) delta is integral and in K, hence in F_p[z^±] (a factorial ring is integrally closed); then alpha delta^2 too. For each of the 2d degree functions in z_i or z_i^-1, extended to L in the two ways that differ by sigma, deg g <= deg h + |deg beta| + |deg h| + 4. So deg(gamma) <= const - deg(delta), and deg(alpha) is bounded. Finitely many Laurent polynomials over F_p have bounded degrees. QED

## 1. Theorem A: no exceptional times

> **Theorem A.** Let d >= 2, q >= 2 and let a != 0 be a character of finite support. Then N(tau^T a) -> infinity as |T| -> infinity, along ALL times.

*Proof for q = p prime.* By sigma (time reversal) take T -> +infinity. Suppose N(tau^T a) <= K for infinitely many T.

*Step 1 (clusters).* Pass to a subsequence T_i. Cells whose distances stay bounded along a further subsequence form clusters of constant shape, all other distances tend to infinity. So there are J >= 1 and fixed b_j != 0 in A with
tau^{T_i} a = sum_j z^{n_ij} b_j, |n_ij - n_ij'| -> infinity for j != j'. Put beta_j = b_j/a:
(1) tau^{T_i} = sum_{j<=J} z^{n_ij} beta_j.
*(W)* If fixed c_j in L satisfy sum_j z^{n_ij} c_j = 0 for infinitely many i, all c_j = 0: clear denominators; for large i the supports are disjoint.

*Step 2 (descent).* Pass to a subsequence with T_i = r, n_ij = s_j mod p, 0 <= r < p, s_j in {0..p-1}^d. Apply partial_k - r lambda_k to (1). The left side gives 0. The right side gives sum_j z^{n_ij} (s_jk + partial_k - r lambda_k) beta_j. By (W) each term vanishes. So partial_k kills z^{s_j} tau^{-r} beta_j for all k, and by (Y) beta_j = tau^r z^{-s_j} c_j^p with c_j in L^*. Insert into (1) and take the p-th root (Frobenius is injective):
(2) tau^{T'_i} = sum_j z^{n'_ij} c_j, T' = (T-r)/p, n' = (n-s)/p.
This has the form (1); T' and the distances still tend to infinity.

*Step 3 (repetition).* Iterate. After m steps the coefficients c_j^(m) satisfy (c_j^(m))^{p^m} = tau^{-R_m} z^{S_mj} beta_j with 0 <= R_m < p^m and S_mj in {0..p^m-1}^d. By (Z) they lie in a finite set. So for some m < m' we have c_j^(m) = c_j^(m') =: c_j for all j at once. With Q = p^{m'-m}: c_j^Q = tau^-R z^{S_j} c_j, 0 <= R <= Q-1, R independent of j, thus
(3) c_j^{Q-1} = tau^-R z^{S_j}.

*Step 4 (two axes).* Apply nu_1 and nu_2: (Q-1) nu_1(c_j) = S_j - R e_1, (Q-1) nu_2(c_j) = S_j - R e_2. Subtract: Q-1 divides R. **This is the only place besides 'domain' where d >= 2 is used.** So R = 0 or R = Q-1. Then c_j tau^{0 or 1} z^{-w_j}, with w_j = nu_1 of c_j tau^{0 or 1}, is a (Q-1)-th root of unity, by (X) a constant zeta_j in F_p^*. By (1) at level m, tau^{T'} or tau^{T'+1} equals sum_j zeta_j z^{...}, so lies in K. Then sigma fixes it, tau^{2T'} = 1 or tau^{2(T'+1)} = 1, and nu_1 gives T' = 0 or -1. But T' -> infinity. Contradiction. QED

*General q.* Let q = p^k and v != 0 the orbit of a. Write v = p^j v', j maximal, 0 <= j < k. v' is an orbit mod p^{k-j}, its reduction mod p is a non-zero orbit over F_p, and v(n) = 0 iff v'(n) = 0 mod p^{k-j}, which implies v'(n) = 0 mod p. So N(v) >= N(v' mod p) -> infinity. For general q use the Chinese remainder theorem: the support is the union of those of the prime-power parts. QED

*Sanity check.* For d = 1, tau^2 - D tau + 1 = (tau - z)(tau - z^-1) isn't irreducible, and the pattern x_t(n) - x_{t-1}(n-1) slides for ever. The proof fails exactly there.

**Relation to the literature.** [HST, Thm 2] gives randomisation *in density* from the absence of solitons; the authors state it for Z and only assert the extension to Z^d. We don't need it: Theorem A is stronger and self-contained. [HST, Thm 3] (automata with *commuting* coefficients never randomise along all times) doesn't apply. In two-slice form F = A0 + B S with A0 = [[0,1],[-1,0]], B = [[0,0],[0,1]], and A0 B = [[0,1],[0,0]] != B A0 = [[0,0],[-1,0]]. It belongs to the type of their Theorem 4. The scalar relation tau^P + tau^-P = D^P (P = p^m, q = p) links THREE moments; it doesn't make tau^P a sparse.

> **Theorem A' (rate, q = p prime).** N(tau^T a) >= c_a log T / log log T for large T.

*Proof.* Let N = N(tau^T a), and d_1 <= ... <= d_{N-1} the edge lengths of a minimal spanning tree of the support, d_0 = 1, d_N = T. The numbers log_p d_k cut [0, log_p T] (up to a constant) into N intervals; one has length >= log_p T/N - O(1). For this k group the support into clusters: diameters <= N d_k, mutual distances >= d_{k+1}. Do the descent of steps 1 and 2 with this one T and these clusters. The step from level i to i+1 is valid if the distances at level i exceed a constant C times (cluster degree + 1); the degrees at level i are <= N d_k/p^i + C, the distances >= d_{k+1}/p^i - C. So it's valid while p^i <= c d_{k+1}, provided d_{k+1} > C' N d_k. For p^i >= N d_k all coefficients lie in one finite set G depending on a only (as in (Z), with the fixed denominator a sigma(a) delta^2). So the number of valid levels with coefficients in G is at least Lam = log_p T/N - log_p N - C''. Suppose Lam >= |G| + 3. Each single coefficient repeats within |G|+1 levels, so by (3) and step 4 it has the form zeta z^w tau^-eps, eps in {0,1}. This form persists: from c'^p = tau^-r z^s zeta z^w tau^-eps, nu_1 - nu_2 shows p | r + eps, so r = 0 if eps = 0 and r = p-1 if eps = 1, with the same eps for c'. As r is common to all j, all eps agree at the end. As in step 4, tau^{T'} or tau^{T'+1} is in K although T' >= 1. Contradiction. So log_p T <= N (log_p N + C'''), which gives the claim. QED (Simulation suggests a power of T, see REPORT.)

## 2. What follows for starts

**(HM)** A law mu of the start is *harmonically mixing* if |mu^(chi)| <= f(N(chi)) with f(N) -> 0.

*Independent cells.* Let the pairs (x_{-1}(n), x_0(n)) be independent for different n, laws mu_n on (Z/q)^2 possibly different, and for one eta > 0: |mu_n^(w)| <= 1-eta for all n and w != 0. For one law this says exactly: not concentrated on a coset of a proper subgroup. Then |mu^(chi)| <= (1-eta)^{N(chi)}.

*Short-range correlated.* Let the field of pairs be Markov of range r (given all cells within distance r, a cell is independent of the rest), with |E[psi_w(cell n) | rest]| <= 1-eta for w != 0 (e.g. every pair value has conditional probability >= eps). This includes every finite-range Gibbs law with finite energies, at any temperature, translation invariant or not. Then |mu^(chi)| <= (1-eta)^{N(chi)/(2r+1)^d}: choose in the support >= N/(2r+1)^d cells at mutual distance > r. Given everything else, these cells are independent, with the conditional laws above.

*Any start plus independent noise.* Start = X + Y, X arbitrary (waves, patterns, any correlations), Y independent of X and (HM). Then |mu^(chi)| = |X^(chi)| |Y^(chi)| <= f(N(chi)).

> **Corollary 1.** For every (HM) start, d >= 2, the law of the contents of any finite window converges to the even count as T -> infinity, along all times, uniformly in the position of the window. So all mean profiles become flat. For fixed s, the joint law of windows at T and T+s converges to that in the even count; for 2s >= 3W two windows of width W become independent.

*Proof.* The non-trivial character a of the window has mean mu^(tau^T a) -> 0. There are finitely many characters up to shifts. For two moments the pair character has mean mu^(tau^T (a + tau^s a')). If a + tau^s a' != 0 it tends to 0, as in the even count; if it is 0 the mean is 1, as in the even count. For 2s >= 3W it is non-zero unless a = a' = 0 (packet, Theorem 1). QED

> **Corollary 2 (no waves at any wave number).** Independent cells as above, g, g' local quantities. Then sum_n |Cov(g_m, g'_{m+n} o F^T)| -> 0, uniformly in m. So the correlation at every wave number k tends to zero, uniformly in k.

(This is needed: ordinary spreading waves also have sup_n C(n,T) -> 0.) *Proof.* It's enough to take characters chi = a (support B) and chi'_n = tau^T a' shifted by n. If the supports are disjoint, the covariance is exactly 0 (independent cells). They meet for at most |B| N(tau^T a') values of n. For those |Cov| <= 2 (1-eta)^{N(tau^T a') - |B|}. The sum is <= 2|B| N (1-eta)^{N-|B|} -> 0 with N = N(tau^T a'). QED
The same proof works for (HM) Markov fields if also |Cov(chi,chi')| <= C sum_{i in supp chi, j in supp chi'} e^{-kappa|i-j|} (true for example under Dobrushin's uniqueness condition, not proved here): use |Cov| <= (first bound)^{1/2} (second bound)^{1/2}; the sum over n is then <= const |B| N e^{-cN/2}. For a start X + noise with long-range order in X we only get: each single correlation, uniformly in n, tends to that of the even count.

> **Corollary 3 (invariant laws).** The only F-invariant law that is (HM) is the even count. An invariant law that isn't the even count contains no independent noise component of the above kind.

**Is the hypothesis on the pair needed? Yes.**

> **Theorem C.** Let q = p be prime. (i) Take x_{-1} = 0 and x_0 with independent cells of law nu, nu not uniform. Then the local quantity O_T = S x_{T-1} - 2 x_{T-2} (= x_T - x_{T-2}) at T = P = p^m satisfies exactly O_P(n) = sum_i [x_0(n + P e_i) + x_0(n - P e_i)]. So its law is that of a sum of 2d values of nu for all m; it doesn't converge to uniform unless nu^{*2d} is uniform. (ii) Let p be odd and the pairs independent, concentrated on a coset of a line {alpha u + beta v = 0}, not on a point. Let N'(T) be the number of cells whose factor in mu^(tau^T a) isn't trivially of modulus 1. For each a either N'(T) -> infinity along all times, or there are a shift s and for each K a bound t_K such that N'(T) <= K only if T + s = p^m t with t <= t_K, up to finitely many T. In particular the number of such T below X is O(log X).

*Proof.* (i) With x_{-1} = 0, x_t = U_t(D) x_0, U_t = (tau^{t+1} - tau^{-t-1})/delta, and U_P - U_{P-2} = tau^P + tau^-P = D^P = sum z_i^P + z_i^-P. (ii) The factor of cell n is trivial iff the coefficient pair at n lies on the line. This linear functional of the pair has the form tr(kappa b) = kappa b + sigma(kappa b), kappa in L^* (the trace form is non-degenerate). So N'(T) = number of terms of y = tau^T A + tau^-T sigma(A), A = kappa a. Suppose y has <= K terms for infinitely many T, y = sum z^{n_j} b_j with clusters as before, b_j in K. With T = r mod p the operator partial_k - r lambda_k - partial_k(A)/A kills the first term and turns the second into eps_k tau^-T sigma(A), eps_k = -2r lambda_k + partial_k(sigma A)/sigma A - partial_k(A)/A. If eps_k != 0, then after clearing denominators tau^{-T} b, with a fixed b != 0, has bounded support, against Theorem A. So all eps_k = 0, and by (Y) A/sigma(A) = tau^{-2r} C^p. The norm C sigma(C) is a p-th root of 1, so 1; by Hilbert 90 C = E/sigma(E), so A = f tau^-r E^p with f in K, and y = f (tau^{T'} E + tau^{-T'} sigma E)^p. The separated equations (W) give b_j = f z^{-s_j} e_j^p with e_j in K. So the situation repeats with E, T', e_j. By (Z) the C^(m) repeat, C^{Q-1} = tau^{2R}, and nu_1, nu_2 give C = zeta tau^i, i in {0,1,2}, zeta = ±1 (norm 1). Hence A/sigma(A) = zeta tau^u, u integer. Shift T by the integer part of u/2; up to a factor in K there are three cases.
 *Case A = delta (zeta = -1).* tau^T - tau^-T = sum z^{n_j} g_j, g_j in delta K. Now eps_k = 0 forces r = 0 at every level (p odd, lambda_k != 0), g_j = z^{-s_j} g_j'^p, again sigma g_j' = -g_j'. By (Z) they repeat, g^{Q-1} = z^S, so g = const z^w is in K. Contradiction to sigma g = -g.
 *Case A = 1 + zeta tau.* A/sigma(A) = zeta tau forces 2r + 1 = p at each level. Since (1+zeta tau)^2/tau = D + 2 zeta, tau^r A = (D+2zeta)^{-(p-1)/2} A^p. So g_j'^p = z^{s} g_j (D+2zeta)^{(p-1)/2}. (The g_j' stay in a finite set as in (Z): degrees are bounded, and poles come only from the first g_j.) For a prime factor pi of D + 2zeta of multiplicity mu, a repeating g_j' has valuation v with p^M v = v + (p^M - 1) mu/2, so v = mu/2, and mu must be even for all pi. But z_1 (D+2zeta) is a monic quadratic in z_1 with discriminant (E+2zeta)^2 - 4 != 0, E = D - z_1 - z_1^-1, so it isn't a unit times a square. Contradiction.
 *Case A = 1.* r = 0 at every level. The coefficients b_j/f become constants times monomials after a fixed number m0 of levels (repetition as above; g^{Q-1} = z^S). If p doesn't divide T/p^i at some level i <= m0 for infinitely many T, contradiction. For T = p^m t, p not dividing t, m >= m0: C_t := tau^t + tau^-t has the same number (<= K) of terms as C_{p^{m-m0}t}. If t were unbounded, r = 0 would be violated along a subsequence. So t <= t_K. QED

## 3. Gap (b): starts that never wrap round

Let x: Z^d x Z -> Z solve x_{t+1} = S x_t - x_{t-1} exactly over the whole numbers, |x| <= M for all times. (These are the solutions mod q, q > (2d+2)M, that never wrap.)

> **Theorem B.** Let d >= 2 and w = product of all primes <= (2d+2)M. There is e with G^e x = 0 and H^e x = 0, where
> G = prod_{j<l} (z_j^w - z_l^w)(z_j^w z_l^w - 1) prod_j (z_j^{2w} - 1) (space shifts only), H = (tau^{2w} - 1) prod_j (tau^w - z_j^w)(tau^w - z_j^-w).
> If at one time the law of x_t is invariant under shifts and correlations between far cells vanish (mixing), and x is bounded by M at all times, then x = 0.

*Proof.* Put f_r = tau^r + tau^-r - sum_j (z_j^r + z_j^-r). (a) If f_r x = 0 and p > (2d+2)M is prime, then f_r^p = f_{rp} mod p, so f_{rp} x = 0 mod p; since |f_{rp} x| <= (2d+2)M < p, f_{rp} x = 0. So f_r x = 0 for all r >= 1 prime to w, in particular r = 1 + ws, s >= 0. (b) Let (z,tau) in (C^*)^{d+1} be a common zero of these f_r. The 2d+2 numbers u in {tau^±1 (sign +), z_j^±1 (sign -)} satisfy sum ± u (u^w)^s = 0 for all s >= 0. By Vandermonde, for each value of u^w the signed sum of the u with this value is zero; so no class has one element. If G(z) != 0, the z_j^{±w} are 2d different numbers, and every one of these 2d >= 4 classes needs one of the two tau's: impossible. So G = 0. The class of tau contains tau^-1 or some z_j^±1, so H = 0. (c) Nullstellensatz in C[z^±,tau^±]: G^e and H^e lie in the ideal generated by the f_r, so they annihilate x. (d) Let the law be shift invariant with covariance rho(m) -> 0, nu the spectral measure of x_t minus its mean on the torus. Integral |G|^{2e} dnu = 0, so nu lives on finitely many sets {m.k = 0 mod 2pi}, m != 0. nu of such a set is lim (1/J) sum_{j<=J} rho(jm) = 0. So nu = 0 and x_t is a constant; the constant obeys c_{t+1} = 2d c_t - c_{t-1}; bounded for all t only if 0. QED

*Meaning.* A never-wrapping start has perfect order along some net direction in each of its parts. In stationary cases every frequency satisfies w omega = ± w k_i or 2w omega = 0 mod 2 pi: on finitely many pieces omega is a *linear* function of k. omega = c|k|, c != 0, holds on such a piece at most on the directions where a linear form equals c|k|; never on an open set of directions. d = 2 examples (checked exactly): h(n1-t)c(n2), c(n+1) = -c(n-1), speed 1 along the axis; h(n1+n2-t)a(n1-n2), a(m+1)+a(m-1) = a(m), speed 1/sqrt 2 along the diagonal. d = 3: (-1)^{n3} g(n1-t, n2+n3), any g.

**Squares and other local quantities.** Let x = sum_b x_b be a finite sum of bounded fields such that: the x_b are independent; x_b is invariant under a subgroup Lam_b of Z^{d+1} (space-time); on the quotient x_b has finite dependence range (example: h independent values).

> **Theorem B2.** Then for all local g, g' the covariance is a finite sum of terms C_B, B a non-empty set of parts. C_B(m,s) = 0 unless s - m is within a fixed distance of Lam_B = intersection of the Lam_b, b in B; and C_B(m, s+lam) = C_B(m,s) for lam in Lam_B. For T large only those B remain whose Lam_B contains a vector with non-zero time part (v,u). They are carried along rigidly with v/u. So squares, products and all other local quantities show only rigid sliding, at each wave number with frequencies linear in k. No wave with one speed in all directions.

*Proof.* Expand g = sum_B g_B (Hoeffding: g_B = sum_{A in B} (-1)^{|B-A|} E[g | x_b, b in A]); terms with different B are orthogonal. g_B has mean zero given all parts of B but one. If s - m is far from Lam_b for one b in B, then x_b near m and near s are independent, so C_B(m,s) = 0. Z^{d+1}/Lam_B embeds in the product of the Z^{d+1}/Lam_b, so 'near all Lam_b' means near Lam_B. Invariance: x_b, b in B, is unchanged by Lam_B. If Lam_B is contained in {t = 0}, C_B vanishes for large time differences. QED

**Example E: independence is needed; a cone put in by hand.** d = 2, c = (1,0,-1,0) repeated. x = h1(n1-t)c(n2) + 3 h2(n1+t)c(n2) + 9 h3(n2-t)c(n1) + 27 h4(n2+t)c(n1), h_i with values 0,1. This solves the rule over Z, |x| <= 40. Balanced ternary digits of x(n) and a neighbour give all four h locally. Let h_i(s) = 1 if cos(alpha_i s + phi_i) > 0, else 0, with independent uniform phases. The local quantity prod_i (h_i - 1/2) contains the wave with k1 = alpha1 + alpha2, omega1 = alpha1 - alpha2 (sign convention e^{i(kn - omega t)}), and similarly k2, omega2 from alpha3, alpha4. For any wanted c choose omega_i = c k_i^2/|k|: then omega = omega1 + omega2 = c|k| exactly, for ever. Draw k at random from a law without preferred direction: an unchanged, undamped 'wave with one speed in all directions'. But c is arbitrary and is written into the start; one state contains one direction only; many harmonics are off the cone; and by Theorem A any independent noise destroys it. The same example works mod q > 80. So a no-go for ALL non-even invariant laws is false; the theorem must assume independence of parts, or something similar.

## 4. Formation by a device

*Definition.* Environment: outside a finite region R (width W0 along axes 1 and 2) the start is the even count, given any contents of R. The contents of R (the device) have any law. The law of the basic rule then does everything, there is no outside help.

> **Theorem D.** Let d >= 2, any q. A window of width W1 anywhere after T ticks shows exactly the even count, whatever the device is, unless both W1 >= T + 1 - ceil(W0/2) and W0 >= T + 1 - ceil(W1/2). In particular, no window of width <= W0 sees any effect once 2T >= 3 W0.

*Proof.* The mean of the window character a is the mean of tau^T a at the start. If tau^T a reads a cell outside R, the mean is 0, by the even count there. Otherwise the orbit v has support of width <= W0 at the pair of ticks 0 and width <= W1 at T. The proof of Theorem F with t0 = ceil(W0/2) gives T - t0 <= W1 - 1 unless v = 0 (if T < t0 the first condition holds trivially). Time reversal gives the second condition. QED
Periodic nets: the same if the two sides are >= W0 + W1 + 2T (unrolling as in packet, Corollary 3).

*Superposition.* state = device part + environment part, each obeying the rule on its own. The environment can't amplify, switch or feed the device. If the environment is (HM) instead of exactly even and independent of the device, Corollary 1 gives the same as T -> infinity.

*Counting bound, any one-to-one law on a finite net.* I(law) = log(number of states) - entropy is conserved. For the above start I <= 2|R| log q. The contents of any region have at most this I. So a region with a deficit per cell iota has at most 2|R| log q/iota cells: a device can't make more order than it contains.

## 5. How long small, rare or smooth starts last

- *Rare.* Independent noise that replaces each value with probability rho by a uniform one multiplies every character mean by (1-rho)^{M(T)}, M between N and 2N. So the picture is gone when N(T) is a few times 1/rho.
- *Small.* Independent cells with whole-number values of variance s^2 and mean zero, before wrapping: variance of x_T(0) is s^2 times the integral of U_T(D(k))^2 + U_{T-1}(D(k))^2 over k, which grows like (d + sqrt(d^2-1))^{2T} up to powers of T. It reaches q after about log(q/s)/log(d + sqrt(d^2-1)) ticks: base 5.83 for d = 3. For q = 65,536 and s = 1 this is about 6 ticks.
- *Smooth.* A mean profile of small wave number obeys the linear rule and grows by the same factor, so smoothness makes it worse, not better.
