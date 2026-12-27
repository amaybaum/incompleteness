# Open exploration, first phase (independent explorer)
Read: GR.md l.1-180, 320-384, 634-706, 734-892 (parts); keyword search only in the rest, in SM-parts, Substratum-parts. book-ch07: only the opening. Nothing from records.
Units in proofs: c = 1 where obvious; k_B = 1. e = energy given to the visible side. "Not in what I read" is meant literally.
Common notation: eta = entropy per area; beta = 8 pi G eta/(c^2 kappa) (first law + s = eta A); tau = 2 pi c/kappa; a = dE/domega at 0.

## 1. The transition law that builds the quantum description cannot be the law that carries the horizon temperature
**Statement.** Let the hidden prior be uniform and the same for every visible start (the T_ij of the Lemma in 3.2, l.128-146, and App. A.2). For ANY bijection and any time, T is doubly stochastic. If T has detailed balance for some positive weights on a connected set of states, then T_ij = T_ji: every up/down ratio is 1, so beta_E = 0. This contradicts H-slope (tau_K > 0) and H-count (beta > 0) for that same law.
**Proof.** Sum_i T_ij = |{(i,h): phi(i,h) in j x C_H}|/|C_H| = 1. Detailed balance makes the weights stationary; an irreducible doubly stochastic matrix has only the uniform stationary weights; so T_ij = T_ji. No energy, linearity or finite-size limit enters. (Finite H used; same with an invariant product measure.)
**Coarse visible states** with g_i configurations give ratio g_j/g_i: a count of VISIBLE states, nothing about the horizon.
**Constructive half.** With the fixed product prior mu(h) ~ exp(-beta E_H(h)), additive conserved energy, reversal symmetry and time-even visible states: mu(h) e^{-beta e_i} = mu(h') e^{-beta e_j} along each move, hence T_ij/T_ji = exp(-beta(e_j-e_i)) EXACTLY, for a hidden sector of any finite size, no shell. For an infinite one a Gibbs prior state replaces it (ARGUED).
**Status.** PROVED; COMPUTED sanity check (chk.py: 0 and 2e-16).
**Known in text.** l.92 says a closed visible UNITARY is bistochastic; l.102 says shell and product prior differ and then drops the point ("H-shell not load-bearing"); l.104 "different fixed hidden priors" are allowed. Not in what I read: that the uniform-prior marginal itself is excluded for every phi.
**Objection.** Text calls the match of transitions an assumption (part of H-slope). True; but this shows that with the uniform prior the assumption is false, not open. Escape: another prior, or a detector with extra (ancilla) states.
**Changes.** Step 4's sentence "same physical degrees of freedom" (l.160) needs a change of prior. The real missing premise is a prior-selection premise: why Gibbs/shell at the horizon and uniform in the laboratory reconstruction. It also shows that a finite total system and an energy shell are not needed for the rate ratio; what is needed is a beta-weighted hidden prior plus beta = ds_H/dE.

## 2. Universality of hbar gives the area law and equal mode density, instead of needing them
**(a) Shared probe.** If ONE probe transition family E(omega) can be coupled to two horizons, with E and omega on the same clock, then a_1 = a_2 = E'(0). Then H-slope at each gives eta_1 = eta_2 = c^3/(4 G a). So "same epsilon and sigma at each horizon" (Cor. A.4, l.774) is a consequence, not a premise. Conversely, equal eta gives equal a. No thermal equilibrium between the horizons is needed (Schwarzschild-de Sitter has two temperatures; only each ratio matters).
**(b) Area law.** Allow any s_H(A). First law + H-slope: a = c^3/(4 G s_H'(A)). So a is the same for all A in an interval IFF s_H is affine in A there. PROVED (integrate one constant derivative; both directions).
**(c) The 1/4 does not use the count.** From (b), dS/dA = c^3/(4 G hbar) for any s_H: only first law, Killing period, H-slope and the name hbar := a. One mode per cell, epsilon, sigma, H-link do no work; they only name the ratio epsilon^2/sigma = 1/eta.
**(d) Log terms.** s_H = eta A + alpha ln A would give a relative shift -alpha/(eta A) of a between horizons: so with exact H-slope and exact first law, alpha = 0. Otherwise one of those two gets the correction.
**Status.** PROVED on: first law, H-slope at each horizon, one E(omega) for the probe, dE_H = -dE_probe at first order.
**Known in text.** kappa_m and sigma cancel (l.114); "universal a_*" is assumed (l.94). The converse and the zeroth-law style argument were not in what I read.
**Objection.** (c) is then textbook Hawking temperature + first law; the framework's own contribution to 1/4 shrinks to the hope of deriving H-slope. I think this is right and is the point. (a) needs H-slope at both places; it does not prove H-slope.
**Changes.** Premise list for universality: drop "same epsilon, same sigma"; add "one probe can visit both". It becomes a TEST of the microscopic count: a model whose count per area varies between horizons is excluded together with H-slope (see 4).

## 3. The framework's own counting fixes sigma: sigma = ln q, not free, and not 1
**Statement.** Suppose (i) the hidden boundary of the empty horizon has N = A_0/epsilon^2 modes with q states each, so q^N configurations; (ii) configurations are sorted by horizon area, with entropy of a class s = sigma A/epsilon^2 (U2, no extra constant); (iii) the empty horizon has the largest area (true at fixed Lambda, l.62, A falls with m); (iv) at most K different area values occur, ln K << N. Then ln q - (ln K)/N <= sigma <= ln q.
**Proof.** Largest class has at least q^N/K members, at most q^N; it is the empty class with entropy sigma N. With integer area steps K <= N+1, so the gap is about 10^-120.
**Result.** epsilon = 2 sqrt(ln q) l_p; epsilon_lat = sqrt(6 ln q) l_p (single-link, sphere). q=2: 1.665 and 2.039 l_p. sigma = 1 would need q = e: impossible for integer q.
**Bonus.** It answers l.114 ("the set of crossing links is the same in every state"): links stay fixed; A labels a class of link states of size exp(eta A). No link must appear or vanish.
**Status.** PROVED from (i)-(iv); that (i)-(ii) are the right reading of H-count is ARGUED.
**Known in text.** only sigma <= ln q (l.114, 326), "sigma undetermined", and "when sigma = ln q" for the Page curve (l.884).
**Objection.** H-count fixes s only "up to an energy-independent constant" and lets a mode have entropy below its capacity; a constant of size N would undo the result, but then S = sigma A/epsilon^2 is no longer the count of states. Or many configurations may be no horizon at all: constraints could remove a finite fraction of ln q per mode.
**Changes.** Text says scales far below l_p are not excluded because sigma may be 10^-12 (l.326): under (i)-(iv) they are excluded, epsilon >= 1.665 l_p. All numbers at sigma = 1 shift. Also: at fixed G, hbar the lattice spacing now depends on q, so the alphabet-size hypothesis (q unobservable) and anything that sees epsilon_lat/l_p (dispersion) cannot both hold.

## 4. A count of lattice links is not a horizon invariant when the horizon moves: an order v^2/c^2 effect, not 10^-122
**Statement.** Links crossed by a closed convex surface = 2 (P_1+P_2+P_3)/epsilon_lat^2, P_j = shadow area along axis j. A sphere gives (3/2)A. A surface contracted by 1/gamma along one axis has P = pi R^2 (1, 1/gamma, 1/gamma), so count(v)/count(0) = (1+2/gamma)/3 = 1 - v^2/(3c^2)+... The area of a stationary horizon is the same on every time slice. So with a fixed lattice frame, eta = s/A depends on speed at order v^2.
**Consequence.** With H-slope, a (the would-be hbar) shifts by +v^2/(3c^2): 3e-7 at v = 10^-3 c; by 2(a), a shared probe forbids it. Speeding up a hole slowly (area constant) would change its entropy at first sight without heat.
**Status.** Shadow formula and ratio PROVED for flat embedding; use for real horizons ARGUED.
**Known in text.** direction dependence of patches and "sphere in the lattice frame" (l.114, 172, 336). Motion not found by keyword search.
**Objection.** Near a horizon the space is curved, and H-Hawking (i) lets the lattice fall freely with the hole. But a lattice that adapts to every hole is no longer one fixed lattice, and then the link count has no frame-independent definition. Entropy may also reside in classes of states (find 3) rather than in links.
**Changes.** For black holes the literal single-link count, universal hbar and one fixed lattice frame cannot all hold. The most direct test of the microscopic count, much bigger than the dispersion corrections the text estimates.

## 5. Additivity replaces full H-balance, and it clashes with exact finite-bath counting
**(a)** Suppose independent copies add both energy and frequency, and E = f(omega) is one function, differentiable at 0, on a range closed under sums and division. Then f(omega) = n f(omega/n) -> f'(0) omega. So H-slope + additivity gives E = hbar omega at ALL frequencies; the text says full H-balance is needed for that (l.90). This matters: H-slope is a statement at omega ~ H, while laboratory frequencies are 10^20 and more times higher.
**(b)** Exact H-balance at all omega + E = hbar omega + finite count cannot all hold: second order gives beta E - (1/2)s'' E^2 = tau omega, not linear if s'' != 0. For empty de Sitter at fixed Lambda the exponent is -beta e - 2 pi (e/E_P)^2 (from l.69, E_dS/beta = E_P^2/2pi); for Schwarzschild -beta e + 4 pi (e/E_P)^2 (textbook). The second term does not depend on the size of either horizon, only its number and SIGN differ.
**Status.** (a),(b) PROVED from the stated inputs. **Objection.** For (a): "one f for all probes" and divisibility are again universality assumptions, though about ordinary matter, not horizons; on a bounded spectrum the argument is only approximate. (b) can be escaped by tuning m(e) = e - e^2/E_dS (de Sitter), opposite sign for a hole.
**Changes.** Weaker premise for the global Planck relation; the state condition must be stated as infrared only. The l.69 estimate 10^-123 holds at e ~ 1/beta; the absolute correction to the exponent reaches order 1 at e ~ 0.4 Planck energy, for any horizon.

## 6. With whole modes, the infrared slope does not exist; the smallest step is sigma
**Statement.** If area changes by whole cells, Delta s = sigma n, so beta Delta E = sigma n and horizon-changing transitions have omega_n = n sigma kappa/(2 pi c). No transition exists in 0 < omega < omega_1, so "slope at omega -> 0" has no data. The discrete replacement works: ln R(omega_n) = -sigma n exactly gives the same a.
**Status.** PROVED given whole cells. **Known in text:** l.72 notes only that a smooth count is assumed. Discrete horizon spectra are textbook (Bekenstein-Mukhanov). **Objection.** Real levels have widths, and find 3 allows non-cell area steps.
**Changes.** H-slope should be stated as a finite-difference condition; with find 3, exp(-sigma) = 1/q per step, a sharper condition.

## Failed or weak leads
- Hubble mean of S T = critical density: S T = c^5/(2 G H); same algebra as the first law and Friedmann equation. Restatement.
- Page time and beta-dependence: already handled in A.7.
- Sign of the de Sitter first law: handled (l.60-65).
- Freely choosing two horizons with different eta to run a heat engine: reduces to 2(a), no separate result.
- Gibbs prior on the horizon spectrum (IDEA): flat to first order, cut off by exp(-2 pi m^2/E_P^2): horizon mass would fluctuate by about a Planck mass whatever H is. Not checked further.

## Suggested central question
Not "how few premises give 1/4", but "which prior on hidden states, and why": finds 1, 3 and 5 all turn on it. Uniform gives quantum reconstruction and sigma = ln q but zero beta; Gibbs gives beta.
Dependency left open: details of [Main]'s representation theorem were not read.
