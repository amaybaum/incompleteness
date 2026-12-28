# Reader R (paper check, no programs)

Used as given: S1 Theorem A; S2 Theorem B; Derksen-Masser as cited in S2 C2 (not looked up).

## (a) K-1, two late moments: **CORRECT**
- g_k takes finitely many values. If g_k != 0, tau^{T+s}g_k has boundedly many cells, against Theorem A. So both sides vanish.
- (Z) covers e and all c_j together; nu_1 - nu_2 gives eps in {0,1}, u in {-1,0,1}.
- 1 - sigma gives T1 = T2, m = 0, zeta = -1, so the left side is 0 there and at the first level: excluded.
- Composite q: at most one pair (s,n) cancels mod each p; Theorem A handles it.
- Consequence: right, uniformly in n and s >= 0.

## (b) K-2, spectrum between start and T: **CORRECT**
Make explicit: a cell is the pair (x_{-1}(n), x_0(n)); a, a' != 0.
- Disjoint supports: Cov = kappa Cov_X, kappa independent of n.
- At most |B|N exceptional n, each differing by at most 4 theta^{N-|B|}.
- |rho_X| <= 1 (Cauchy-Schwarz for unitary shifts).

Two late moments stay open.

## (3) K2 "New", Gaussian averages: **CORRECT AFTER A CHANGE** (hypotheses incomplete; more is true)

**Corrected statement.** d >= 2, q prime, even count. Y_i = lambda^{-d/2} sum_n phi_i(n/lambda) h^i_n(t_i), i = 1..m, m fixed; phi_i real, smooth, bounded support; h^i real, mean zero, reading a box of width W during l ticks. Any two t_i (which may depend on lambda) are equal or differ by at least 14W+l; **no upper bound is needed**. Then (Y_i) tends in law to the centred Gaussian with covariance delta_{t_i,t_j} (integral phi_i phi_j) sum_n Cov(h^i_0,h^j_n), possibly degenerate, uniformly in the t_i. Different ticks become independent. If h^i, phi_i != 0, the Y_i divided by their standard deviations are also asymptotically jointly Gaussian and independent at different ticks.

**Checks**
- *Decomposition.* Relations split into non-degenerate ones, so the joint law is a product over linked components; cumulants of decomposing tuples vanish exactly.
- *Coinciding boxes, equal ticks:* two-term relations; included.
- *Counting.* n_1: O(lambda^d). Apply the C3 argument to the **spatial parts** of the displacements: at most C(log lambda)^M values of n_j - n_1 of size <= C lambda, whatever the times. So lags may grow at any rate.
- *Cumulants, r >= 3:* O(lambda^{d-rd/2}(log lambda)^{M'}) -> 0, uniformly in the times. Moments converge and determine the Gaussian.
- *Vanishing variance.* Unnormalised: nothing to add, Y_i -> 0. Normalised: characters are orthonormal, so h = sum of P_chi(z)chi over shift classes and sum_n Cov(h_0,h_n) = sum |P_chi(1)|^2. Let v be the smallest vanishing order of the P_chi at z = 1. Then h = sum_{|alpha|=v} (z-1)^alpha g_alpha, g_alpha local. Summation by parts moves v differences onto phi: factor lambda^{-v}. lambda^v Y has positive limit variance; the same count kills its higher cumulants.

**Consequence.** Covariances of fixed bounded continuous functions tend to zero; for normalised averages also signs and thresholds. Not covered: composite q, growing m, unequal lags below 14W+l. No rate.
