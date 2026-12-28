# F3: proofs and calculations (one author, not yet criticised)
Notation: d >= 2, box = periodic Z_L^d, L >= 3 (or Z^d where local statements make sense). y = values before, x = values now, m~n: nearest neighbours. z_n = sum_{m~n} e^{i x_m}, phi_n = arg z_n.

## 1. The reflection law: exact statements *(proved on paper)*
**Law.** x'_n = 2 phi_n - y_n (mod 2 pi) if z_n != 0; x'_n = y_n if z_n = 0. In complex form e^{ix'_n} = (z_n / conj z_n) e^{-iy_n}. New state (x, x').

**Theorem 1.** (a) One-to-one, inverse = same law run backwards; reach one; commutes with shifts, axis symmetries, x -> -x and time reversal. (b) W = sum_n sum_{m~n} e^{i(x_m - y_n)} is kept exactly. So
 E = sum_n sum_{m~n} [1 - cos(x_m - y_n)] >= 0 and **P = sum_n sum_{m~n} sin(x_m - y_n)**
are both exact, each a sum of local terms with local flow. (c) The even count (Lebesgue on the torus) and every density proportional to exp(-E/T + bP) are preserved.
*Proof.* (a) x fixed: y_n -> x'_n is a reflection or the identity, an involution. (b) W = sum z_n e^{-iy_n}. Afterwards W' = sum_n e^{ix'_n} conj z_n. If z_n != 0: e^{ix'_n} conj z_n = z_n e^{-iy_n}. If z_n = 0 both terms vanish. Equality holds term by term; the terms moved from "before-now" pairs to "now-after" pairs, all within reach one. (c) x fixed: y -> x' is a product of reflections of circles, which preserve length; E and P are kept. ∎

**Why P exists (the coordinator's main danger does not occur).** *Boost symmetry:* if x_t solves the law, so does x_t(n) + a + bt, for all a, b (z only turns by a + bt). It maps E to E cos b + P sin b + const. As E is kept in all these states, P must be. P is the exact momentum partner of x -> x + c. The sum of x' - x is indeed kept only up to cubic terms, but P is the right quantity: P = sum 2d(x-y) + cubic terms.
Restricted to one chequerboard class (n + t even) the law is two independent copies of the "over-relaxation" step of the XY model; each copy keeps its own E and P.

**Lemma 2 (exact waves along full diagonals).** For s = n_1+...+n_d and any f, g: x_t(n) = f(s - t) + g(s + t) is exact as long as no z_n is 0. *Proof.* Neighbours take only two values a, b, each d times, and 2 arg(e^{ia}+e^{ib}) = a+b mod 2 pi. ∎ (In d = 1 the law IS the wave rule.)

**Expansion.** 2 phi_n = 2 kappa_1 - kappa_3/3 + O(5th order), kappa_j = cumulants of the 2d neighbour values. So the wave rule, exactly linear part 2 kappa_1 = (1/d)S x, cubic force f = -kappa_3/3. kappa_3 vanishes on Lemma-2 waves.

**Gradient form** x' = 2x - y - dV/dx, V rotation invariant: sum of forces = 0, so sum(x'-x) is kept (mod 2 pi) but there is no exact energy; the only general invariant density is the even one. It can only stay calm for a limited time. Not simulated.

## 2. Finite values: exact positive energy pins the smallest step *(proved on paper)*
**Hypotheses.** Values in a finite abelian group G. e: G -> [0,inf) even, e(0) = 0, e(g) > 0 otherwise. Second-order law, x'_n depends on (neighbours' x, own y_n), one-to-one in y_n. E = sum_n sum_{m~n} e(x_m - y_n) kept exactly for all states. d >= 1.
**Theorem 3.** Let a != 0 have the smallest e(a). (i) Start: y = 0 everywhere, x = 0 except x = a in one cell c. Then this disturbance stays in cell c for ever. (ii) If a second quantity sum s(x_m - y_n), s odd, is also exact (as sum s(x'_n - x_m) afterwards), then s(a) = 0: it doesn't see the smallest steps.
*Proof.* Put h_n(v) = sum_{m~n} e(x_m - v). E = sum h_n(y_n), E' = sum h_n(x'_n) (e even). For fixed x the terms h_n(x'_n) - h_n(y_n) depend on separate variables y_n and sum to 0, so each is a constant c_n. Summing over all y_n, a bijection, gives |G| c_n = 0. So **h_n(x'_n) = h_n(y_n) in every cell**. Neighbour n of c: h_n(v) = (2d-1)e(v) + e(a-v), h_n(0) = e(a). If v != 0, h_n(v) >= (2d-1)e(a). For d >= 2 this exceeds e(a), so x'_n = 0. Cell c: all neighbours 0, y = 0, so 2d e(x') = 0, x' = 0. All others 0. So after one tick x = 0, y = a at c only. Next tick: at c 2d e(x') = 2d e(a), x' is again a smallest step; all others 0. Repeat. (ii) Before: 2d s(a). After: 2d s(0 - a) = -2d s(a). ∎ (The strict inequality needs d >= 2.)
*Not excluded:* laws moving several cells at once, additional registers, longer pair terms, non-additive energies, groups where e vanishes on several values.
**Corollary.** For cos-energy on q >= 3 grid angles, E and P can't both be exact (sin(2 pi/q) != 0). Any finite version within this class has granular, immobile lowest excitations; waves can exist only when the thermal amplitude is far above one step.

**Theorem 4 (rounded law, all q).** Grid angles 2 pi j/q, x' = R(2 phi) - y, R = nearest grid point (fixed rule for ties and for z = 0). One-to-one, reach one, finitely many values. In a box with N cells: **sqrt(E_t/N) <= sqrt(E_0/N) + pi sqrt(d) t/q.**
*Proof.* x' = exact + r_n, |r_n| <= pi/q. With a_n = phi_n - y_n, W_1 = sum |z_n|(1 - cos a_n) <= E, and E' - E = W_1' - W_1 with a_n replaced by a_n + r_n (sign irrelevant). 1-cos a = 2 sin²(a/2), |sin((a+r)/2)| <= |sin(a/2)| + |r|/2, and Minkowski: sqrt(W_1') <= sqrt(W_1) + g, g = sqrt(sum |z_n| r_n²/2) <= pi sqrt(dN)/q. So E' <= E + 2g sqrt(E) + g² = (sqrt E + g)². (z_n = 0: contributes nothing.) ∎
So a calm start provably stays calm for t << q sqrt(T)/(pi sqrt d). For t = 2.6e59: T = 2e-6 needs q = 1e63 (210 digits), T = 5e-13 needs 2e66 (221 digits). *Heuristic:* rounding errors behave like independent noise, growth of E/N ~ d(2pi/q)²/12 per tick; then T q² >> 1e60 suffices: about 110 to 120 digits.

## 3. What the maximal-entropy posit gives
Wording, Main 4.5 (iv): "the maximal-entropy invariant measure compatible with the observer's records"; it is "a standard but substantive epistemic postulate, not derived". Main 4.5, *Initial states as an input*: "Item (iv) ... supplies a measure and by itself no such state." Lemma 3: without records it is the counting measure. SM 6.5 offers the uniform measure on the shell of a real conserved energy as a *candidate*; SM 4.2 calls for a "real positive-definite conserved energy", which neither of OI's rules has. None of these passages gives a value of the energy density.

**Proposition 5** *(proved on paper; continuous angles, even count mu).* Let A be any event (record) with mu(A) >= 2^-b, and C the event that N cells have sum_{n in the set} sum_{m~n}[1-cos(x_m-y_n)] <= eps N. Then mu(C|A) <= 2^b (1.04 sqrt(eps/d))^N.
*Proof.* Chernoff: mu(C) <= e^{beta eps N} E[e^{-beta sum}]. Given x, the y_n are independent and uniform: factor e^{-2d beta} I_0(beta|z_n|) <= e^{-u}I_0(u), u = 2d beta. From 1-cos t >= 2t²/pi²: e^{-u}I_0(u) <= sqrt(pi/(8u)). Take beta = 1/(2 eps), u = d/eps: factor e^{1/2} sqrt(pi eps/(8d)) = 1.034 sqrt(eps/d). Divide by mu(A). ∎
For eps = 2e-6 (5e-13), d = 3 this is 10 (21) binary digits per cell. **A record of b digits makes at most about b/10 cells calm.** A calm universe can't be concluded from an observer's local records. It follows only if "energy density = T" is itself imposed as a constraint. Then every T is equally allowed (Theorem 1c): T is an input.

## 4. Long waves in the calm state *(heuristic: hydrodynamics from the kept quantities)*
Assume: Gibbs state with ordered angles (d = 3 below T about 2.2; d = 2 quasi-order below about 0.89; from memory), no slow quantities beyond E, P and the angle theta. Then d_t theta = p/chi + D_1 lap theta, d_t p = rho lap theta + D_2 lap p. E is even under x -> -x and decouples in the linear equations. For scalars cubic symmetry makes all second-rank tensors isotropic. So: one speed for k -> 0 in all directions, loss nu k²/2 with nu isotropic too, **no friction**. Exponent 2 for k -> 0 at every fixed T > 0.

## 5. Friction if P is not kept
If a fraction p of cells copies y instead of reflecting (depending on |z| only), E stays exact, but v = x' - (1/d)Sx is reversed relative to the law with probability p: P is lost at 2p per tick, amplitude at Gamma = p, independent of k. Confirmed: 0.05 (section 7). So exact energy alone is worthless; exact momentum is decisive.

## 6. Strength of the loss: four-wave golden rule *(heuristic, no free parameter)*
C(q) = mean cos q_i = cos w(q). E = 1/2 sum(x_m-y_n)²: spectrum S = T/(2d sin² w), variance of v = T/2d. Noise-loss balance with noise f: Gamma_k = (d/2T) sum_t <f_k(t)f_k*(0)> cos w_k t. With f = -kappa_3/3 and Gaussian waves:
 Gamma_k = T² (pi/96d²) << V² / prod sin² w_i · sum_{±} delta_{2pi}(w_k ± w_1 ± w_2 ± w_3) >>, q_3 = k-q_1-q_2, average over q_1, q_2,
 V = C(k) - C_1 C(q_2+q_3) - C_2 C(q_1+q_3) - C_3 C(q_1+q_2) + 2C_1C_2C_3.
**Lemma 6** *(proved)*: w(q_1+q_2) <= w(q_1)+w(q_2). *Proof.* C(q-q') is the real inner product of the unit vectors (cos q_i, sin q_i)_i/sqrt d; w is their angle on the sphere: triangle inequality. ∎ So for k -> 0 the resonance q_1 -> q_2+q_3 closes up and nu falls with k.
Monte Carlo, d = 3, axis:
| wavelength | 8 | 16 | 32 | 64 | 128 | 256 | 512 |
|---|---|---|---|---|---|---|---|
| Gamma/T² | 9.1e-4 | 2.83e-4 | 6.05e-5 | 9.8e-6 | 1.51e-6 | 2.1e-7 | 2.8e-8 |
| local exponent | | 1.7 | 2.2 | 2.6 | 2.7 | 2.8 | 2.9 |
The final exponent isn't determined (>= 2.9). d = 2: 1.38e-3, 5.7e-4, 1.96e-4 at 16, 32, 64: exponent 1.3 to 1.5, so nu still grows there.
This is valid only while waves live longer than 1/w_k. Below that the resonance is smeared by the thermal waves' own rate, about 1e-3 T². With nu/T² = 0.05 w (last columns) and w -> 1e-3 T²: nu about 5e-5 T⁴. *Rough.*
**Temperature for nu = 1e-27:** T about 2e-6 with this T⁴ law; T about 5e-13 with the pessimistic nu = 0.005 T² for all k. Thermal angles sqrt(T/2d): 6e-4 or 3e-7 rad.

## 7. Simulations (seals: SHEET-1 to 5)
sim.c, Gibbs start by heat bath, seeded standing waves (0.15 rad) in all 3 (d=2) or 7 (d=3) directions, fits by an.py. E and P constant to all 10 printed digits. nu = 2 Gamma/k²; axis values, statistical error about 5 to 25 %.
| d = 3 | wavelength 64 | 32 | 16 | 8 |
|---|---|---|---|---|
| T = 1.5, L = 64 | 3.4(7)e-5 | 2.5(5)e-4 | 1.58(12)e-3 | |
| T = 1.5, L = 32 | | 1.6(4)e-4 | 1.32(15)e-3 | |
| T = 1.0, L = 64 | 1.7(4)e-5 | 9.3(12)e-5 | 4.6(3)e-4 | |
| T = 1.0, L = 32 | | 8.3(7)e-5 | 4.2(2)e-4 | |
| T = 0.5, L = 32 | | 2.0(4)e-5 | 9.8(10)e-5 | 3.7(1)e-4 |
| T = 0.25, L = 32 | | | 2.7(3)e-5 | |
| **control** T = 1.0, L = 64 | 0.011(10), w = 0 | 0.062(10) | 0.055(5) | |
Same |k| in other directions: nu within 25 % at |k| >= 0.28 (T = 1.0: 0.0060, 0.0064, 0.0067 for axis, face, body diagonal at n = 4). Speed relative to the lattice formula: T = 1.0: 0.9936 to 0.9950 in all directions; T = 1.5: 0.970 to 0.974.
d = 2, L = 256: T = 0.4: 3.0(22)e-5, 1.30(18)e-4, 3.7(3)e-4 at wavelengths 64, 32, 16; T = 0.6: 7(2)e-5, 4.5(10)e-4, 1.08(5)e-3. L = 128 agrees except T = 0.6, wavelength 32: 2.7(2)e-4 (1.8 errors).
Golden rule: 1.3 to 1.7 times too small. Sheet 5: four times the seeded energy raised Gamma at T = 0.25 from 2.7e-5 to 4.9(20)e-5 (axis) and from 4.4(2)e-5 to 7.9(5)e-5 (face diagonal). Extrapolated to zero seed: 2.0e-5 against 1.8e-5 predicted (axis). So the seeds inflate the measured losses, most at low T; at T >= 1 higher orders are the likelier cause (untested).
**Finite table (fin.py).** Pair energy = rounded integer table, each level set paired in reversed order: one-to-one, energy exact. One-tick momentum loss 0.3 to 0.8 for every q from 256 to 8192, no decrease. Reason: level sets have unequal numbers left and right of phi, and the surplus must stay on its side. No wave possible.
