# Proofs, direction 2

Setting for P1–P4: finite ring or torus of L cells, d complex numbers per cell, psi in C^{dL}. F: one tick, smooth, invertible, volume keeping, commuting with shifts, finite reach. N = sum |psi|^2. mu = exp(-alpha N) dpsi / Z ("white noise"), n = 1/alpha.

## P1. Which laws keep it
mu is stationary for all alpha in an interval iff N(F(psi)) = N(psi) for all psi (volume keeping given). *Proof.* Stationarity of the density: exp(-alpha N(F^-1 psi)) = exp(-alpha N(psi)). Take logs. (Without assuming volume keeping, two values of alpha give both conditions.) QED
So **every** product of (local linear unitary steps, shifts, local norm-keeping volume-keeping nonlinear steps) qualifies, with any strength. Examples: psi -> exp(-i g|psi|^2) psi; rotation of a pair (psi1,psi2) by an angle depending on a quantity the rotation leaves unchanged.
*Equal action.* mu is the same in every orthonormal basis of C^{dL}. So each free mode a_j of each kind and each band has <|a_j|^2> = n. For a Hamiltonian flow i psi' = H psi with form i dpsi* dpsi, the mode has energy w_j|a_j|^2, frequency w_j of either sign. Energy / signed frequency = |a_j|^2, mean n. Mean total energy = n tr H, zero for a symmetric spectrum. In terms of |w| a negative band has action -|a|^2. In tick time w_j is defined modulo 2pi, so only |a_j|^2 is meaningful.

## P2. One number for all kinds
Let mu' = exp(-sum_a alpha_a N_a). It is stationary iff sum alpha_a N_a is kept. If some allowed change takes (N_1,N_2) to (N_1 - q_2 x, N_2 + q_1 x), x != 0, then alpha_1 q_2 = alpha_2 q_1, i.e. **n_1 q_1 = n_2 q_2**: n_a is proportional to 1/q_a, where Q = sum q_a N_a is the kept charge. All equal iff every converting pair has equal charge.
*Counterexample to "conversion forces one action".* Two complex numbers per cell, on-site energy kappa(psi2* psi1^2 + c.c.), any norm-keeping hopping of each kind. The flow keeps volume and Q = N_1 + 2N_2. The state exp(-alpha Q) is exactly stationary with n_1 = 2 n_2, although the kinds convert, and at resonance frequency is passed on exactly (2w_1 = w_2). (The on-site flow exists for all time because Q is kept and bounds both amplitudes.)
A further kept additive quantity X adds a factor exp(-beta X). For a time-independent Hamiltonian X = H: a second free number, and unequal action for beta != 0.

## P3. Selection
Suppose F is mixing on each shell N = const (uniform shell measure). Then every start with a smooth density on shells ends, for all averages, at the mixture of uniform shells. The shell is a sphere; the uniform measure on it is invariant under all unitary maps. So **<|a_j|^2> = N/(dL) for every orthonormal mode of every kind.** Mixing is assumed, not proved. It fails if energy is kept.

## P4. The price: visible waves
Kick psi_0 -> psi_0 + e. The mean response is R(x,t) = E[d psi_x(t)/d psi_0(0)]. Integration by parts against exp(-alpha N): **R(x,t) = alpha E[psi_x(t) psi_0(0)*]**, a d x d matrix, exact for every law of P1. Let R_k(t) be its Fourier transform.
(a) ||R_k(t)|| <= 1 (Cauchy–Schwarz and stationarity).
(b) E|psi_k(t) - R_k(t) psi_k(0)|^2 = n tr(1 - R_k R_k^dagger). By finite reach, tr(1 - R_kR_k^dagger) is a non-negative trigonometric polynomial (on a ring longer than twice the reach the coefficients are those of the infinite chain). It is zero for all k iff psi(t) = R psi(0) almost surely, i.e. F^t is linear. Otherwise it vanishes only on a null set of k (finitely many in one dimension). So **a nonlinear law makes waves of almost every k lose coherence in one tick.** Averaged over k the loss is the nonlinear share of the variance of one cell.
(c) Under the mixing of P3, R_k(t) -> 0 for each k. (psi_k has mean zero on each shell.) So the property that selects equal action also makes every mean wave fade.
(d) If a part of R_k(t) lasts for ever with a sharp frequency, there is a square-integrable Psi_k with Psi_k o F = exp(-iw)Psi_k; then |Psi_k|^2 is kept. Waves lasting for ever at every k need such a kept quantity at every k.
*Rate.* For the phase step with D complex numbers in rho=|psi|^2: E[|psi_1|^2 exp(-i g rho)]/n = (1+ign)^-(D+1). One tick multiplies all waves by a factor of modulus (1+g^2n^2)^{-(D+1)/2}, the same for all k. Long waves get no protection, unless sum psi itself is kept.

## P5. Real second-order waves
f' = p, p' = c^2 Lap f - U'(f) (chain, c != 0).
(a) *On-site densities.* If sum nu(f_x,p_x) is kept, then nu = const + B p, and B = 0 unless U' = 0. *Proof.* 0 = sum [nu_f p + nu_p (c^2(f_+ + f_- - 2f) - U')]. Apply d/df_{x+1} d/dp_x: c^2 nu_pp(x) = 0 (the site x+1 term contributes c^2 nu_pf(x+1) f_x, without p_x). So nu = A(f)+B(f)p. Apply d/df_x d/df_{x+1}: B'(f_x)+B'(f_{x+1}) = 0, so B'=0. Left: A'(f)p - B U'(f) = 0. QED
(b) *Free field, any finite reach.* The total action is sum_k (|p_k|^2/w_k + w_k|f_k|^2)/2. Finite reach needs w(k) and 1/w(k) both trigonometric polynomials; then w is a unit, a monomial, and positive: constant. So for a moving wave action has no finite-range density. With mass it has one with exponential tails (w analytic); without mass, only power tails.
(c) *Interacting, wave kinetics (textbook, not rigorous).* Entropy rate = sum over processes of W x product of n x (sum_out 1/n - sum_in 1/n)^2 >= 0, W > 0 for real processes. So a noise n is stationary iff 1/n is additive in every process. **n constant is stationary iff every real process keeps the number of waves.** Several kinds: sum_in 1/n_a = sum_out 1/n_a. One process that emits a wave (a -> a + b, 2 -> 3, 2 -> 4) excludes it. If the violating amplitude is of order e, decay is of order e^2.
In relativistic real scalar fields 2 -> 4 above threshold is generic; special laws in one dimension avoid it.

## P6. Classical against quantum noise
Two-wave scattering 1+2 -> 3+4 with occupations n; quantum rate n3n4(1+n1)(1+n2) - n1n2(1+n3)(1+n4). With N = n + 1/2 this equals N3N4(N1+N2) - N1N2(N3+N4) + (1/4)(N1+N2-N3-N4). The classical rule is the same without the last term. Both vanish at equal N. Slope in N1 at N=1/2: classical 1/4 - 1/2 = -1/4 (a wave on top of the noise fades); quantum -1/4 + 1/4 = 0 (vacuum: it doesn't). So classical equal-action noise is stationary like the vacuum but does not protect particles.

## P7. Whole numbers
(a) N survives. Cell content in Z[i]; psi -> i^{|psi|^2} psi is one-to-one, local, nonlinear, keeps |psi|^2. With shifts and exchanges of kinds decided by an unchanged function (for example the parity of |psi1|^2+|psi2|^2), exp(-alpha N) on the integers is exactly stationary.
(b) But a *linear* whole-number rule of finite reach that keeps N is a signed permutation of (cell, component) places (units 1,i,-1,-i in Z[i]): each row has squared length 1. Its waves move whole cells per tick, averaged over inner cycles: no dispersion and no adjustable speed or mass.
(c) Finite alphabet, one-to-one rule: the even count over all states is stationary and white, with no kept N; the variance is set by the alphabet. (a),(b) of P4 hold for the correlation matrix (not for the response to a kick). The second-order wave rule has L(k) = [[s(k),-1],[1,0]], norm > 1 unless s=0. So **under the even count, centred readouts can't follow the wave rule on average.** For x' = A - y mod q with y even and independent of A, x' is independent of A: the correlation with every neighbour is exactly zero.
