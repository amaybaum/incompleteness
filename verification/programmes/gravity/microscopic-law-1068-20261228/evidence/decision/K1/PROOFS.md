# K1: additions and corrections to S1's proofs (S1's notation)

## K-1. Uniform two-term version of Theorem A (new; closes the late-late gap for each distance)
**Statement.** d >= 2, any q, a, c non-zero characters. For every K there is T0 such that for all T >= T0, all s >= 0 and all n in Z^d with a + z^n tau^s c != 0: N(tau^T (a + z^n tau^s c)) > K. (a = the character read at the first moment, c the one read s ticks later.)

*Proof, q = p prime.* Suppose not: T_i -> infinity, s_i, n_i, at most K cells. If (s_i, n_i) has a constant subsequence, Theorem A contradicts. As in S1 step 1, with e = c/a:
(1) tau^T (1 + z^n tau^s e) = sum_j z^{n_j} beta_j, distances -> infinity (J >= 1).
Pass to residues T = r, T + s = r', n = w, n_j = s_j mod p. Apply partial_k - r lambda_k. On the left remains tau^{T+s} z^n g_k with g_k = (w_k + (r'-r) lambda_k + partial_k) e, one of finitely many elements of L. The right side has boundedly many cells after clearing fixed denominators. If g_k != 0 this contradicts Theorem A (T+s -> infinity). So g_k = 0 for all k, hence z^w tau^{r'-r} e = e'^p, and by (W) beta_j = tau^r z^{-s_j} c_j^p. Taking the p-th root gives (1) again with T' = (T-r)/p, T'+s' = (T+s-r')/p, e', c_j. By (Z) (powers of tau up to P in absolute value) e^(m) and the c_j^(m) all repeat at two common levels. Comparing nu_1, nu_2 as in step 4: the c_j are zeta_j z^. tau^{-eps}, eps in {0,1}, and e = zeta z^. tau^{u}, |u| <= 1. So with T1 = T'+eps, T2 = T'+s'+u+eps:
tau^{T1} + zeta z^{m} tau^{T2} lies in K, T1 -> infinity, and T2 > 0 for large i since T'+s' = (T+s-R)/P -> infinity.
Apply 1 - sigma: tau^{T1} - tau^{-T1} = -zeta z^m (tau^{T2} - tau^{-T2}). nu_1 and nu_2 give T1 e_k = m + T2 e_k, k = 1, 2, so T1 = T2, m = 0, zeta = -1. Then the left side of (1) at this level is 0, and going back up (p-th powers times units) a + z^n tau^s c = 0, excluded. QED
*Composite q.* Reduce a prime-power part by the common power of p. If the two reductions mod p cancel for one pair (s,n) (at most one, since tau^s z^n is injective), use Theorem A for that pair. If one of them vanishes, use Theorem A. Otherwise the prime case.

*Where s >= 0 is used:* T2 = -T1 is a real exception: tau^P + tau^-P = D^P. That is a start in the *middle* of the two moments.

**Consequence.** For (HM) starts, the correlation between a local quantity at T0 and another at T0+s and distance n tends to its even-count value as T0 -> infinity, uniformly in n AND s. S1's Corollary 1 has this only for fixed s, and says nothing on uniformity in n. *Not* shown: the sum over all n for two late moments.

## K-2. Wave numbers for a stationary start plus independent noise (new; closes a gap S1 reports)
**Statement.** Start = X + Y, X any law invariant under space shifts, Y independent of X with independent cells of one law, not confined to a coset of a proper subgroup. For local characters a (support B) and a', let rho_T be the complex measure on wave numbers with Cov(a at m, tau^T a' at m+n) = integral e^{ikn} d rho_T(k). Then |rho_T|(all k) -> 0 along all times.
*Proof.* Put chi = a, chi'_n = tau^T a' shifted, N = N(tau^T a'), theta = 1 - eta. If the supports are disjoint, Y^ factorises: Cov(n) = kappa Cov_X(n), |kappa| <= theta^N, kappa independent of n. Supports meet for at most |B| N values n; there Cov and kappa Cov_X differ by at most 4 theta^{N-|B|}. Cov_X is the cross-correlation of two stationary fields of modulus 1, so its spectral measure has total variation <= 1. Hence |rho_T| <= theta^N + 4 |B| N theta^{N-|B|} -> 0. QED
So for shift-invariant X the long-range order of X does no harm: noise kills *all wave numbers together*.

## K-3. Theorem B as stated is false; correction
Counterexample to "if at ONE time the law of x_t is shift invariant and mixing, then x = 0": d = 2, x_t(n) = (h(n1-t) - h(n1+t)) c(n2), h in {0,1} arbitrary, c = (1,0,-1,0) repeated. Exact whole-number solution, |x| <= 1, x_0 = 0 everywhere (trivially invariant and mixing), x != 0 (checked, 0 defects).
The proof only shows that x_t has variance zero at that one time. *Correct:* require it for the STATE (x_{t-1}, x_t). Then both slices are constants, and boundedness with 2d > 2 gives 0. The first part (G^e x = H^e x = 0) is right.

## K-4. Independent rework: result
- Theorem A, q prime. Domain (needs 2d > 2 terms), Hahn embedding, (X), (Y) via L = K L^p and [L:L^p] = p^d, (Z) via gamma delta^2 integral in K, descent, simultaneous repetition, R divisible by Q-1: all reworked, all right. p = 2 is covered (delta = D != 0; Q-1 = 1 makes "R = 0 or Q-1" automatic). Clusters: residues and signs are common to all j because T is common; that is the point that matters, and it holds. The subsequences are harmless: only infinitely many T with one bound K are assumed.
- T -> -infinity: sigma changes the basis, so N changes by a factor of at most 2d+1. S1 omits this.
- Composite q: right (N can only drop on reduction mod p). A' extends to all q in the same way.
- A': right; the case of a single cluster is included through d_N = T.
- Theorem C: Hilbert 90 step, three cases, valuation argument reworked: right for p odd. t_K is an existence bound, not computed.
- B2: right. Theorem D: right.
- "Finite-range Gibbs law, translation invariant or not": needs energies bounded UNIFORMLY in the cell.
