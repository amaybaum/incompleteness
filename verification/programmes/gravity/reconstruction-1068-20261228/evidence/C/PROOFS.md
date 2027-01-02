# Proofs, packet C

Units: long-wave speed c, spacing a. "Kind" = a type of excitation.

## P1. Kink against wave in one constituent (exact, continuum)
L = int [Z(f) f_t^2/2 - Y(f) f_x^2/2 - U(f)] dx, Z,Y>0 smooth, U>=0 with neighbouring nondegenerate zeros f1<f2, U>0 between. u = Y/Z.
Waves about f1: omega^2 = U''(f1)/Z(f1) + u(f1) k^2. So c_wave^2 = u(f1).
Travelling kink f(x-vt): the equation has the first integral (Y - v^2 Z) f'^2/2 = U. A kink from f1 to f2 exists iff Y - v^2Z > 0 on the open interval, i.e. for v^2 < min u on [f1,f2]. If the minimum lies only at an end point, v^2 = min u is also allowed when the energy stays finite. So **c_top^2 = min u <= u(f1)**.
Reduced function: L_k(v) = -int_{f1}^{f2} sqrt(2U(Y - v^2 Z)) df. P = L_k'(v) = v int Z sqrt(2U/(Y-v^2Z)) df, E = vP - L_k (dE = v dP). Hence M = int sqrt(2UY), M* = int Z sqrt(2U/Y),
**c_in^2 := d(E^2)/d(P^2) at P=0 = M/M* = int u w / int w, w = Z sqrt(U/Y) > 0.** So c_top <= c_in always.
(i) *Top speeds agree on an open set.* If u > u(f1)=u(f2) strictly inside, with nonzero curvature of u at the ends, c_top = c_wave exactly, and this survives every small change of U, Y, Z that keeps u(f1)=u(f2) and the vacua's one-sided minimum. There P(c_top) is finite: near f1, U ~ x^2 and Y-c_top^2 Z ~ x^2, so the integrand is bounded. Reason: the kink must carry a tail in the vacuum; the tail obeys the wave law and is localised only for v<c_wave.
(ii) *Inertial speeds agree for every U iff u is constant.* If int (u-u(f1)) w = 0 for all admissible U, then for all positive w of a dense set, so u = u(f1).
(iii) *E^2 = M^2 + c^2P^2 for one kink iff u = c^2 between f1 and f2.* The relation gives L_k = -M sqrt(1-v^2/c^2). Expanding in v^2 (allowed for v^2<min u), all moments int sqrt(2UY) u^{-n} df equal M c^{-2n}. A measure of bounded support is fixed by its moments; so u^{-1}=c^{-2} almost everywhere, hence everywhere.
(iv) Energy flow density = -Y f_t f_x, momentum density = -Z f_t f_x. Their ratio is u(f). So "energy flow = c^2 times momentum, in every state" iff u const.

## P2. Lattice, any potential, N fields (first order in (ma/c)^2, formal)
H = a sum_n [ |p_n|^2/2 + W(|f_{n+1}-f_n|/a) + U(f_n) ], f in R^N, W(s) = c^2 s^2/2 + beta a^2 s^4 + O(a^4 s^6), U any smooth potential, no symmetry of U used. (General form: the gradient part has a symmetry acting irreducibly on R^N, so by Schur's lemma its quadratic part is one number; then the quartic term is replaced by any invariant quartic form Q4(f').)
Waves about any zero of U: M_a^2 + (4c^2/a^2) sin^2(ka/2). So d(omega^2)/d(k^2) = c^2 exactly for all N kinds.
Kink f0 at rest solves c^2 f0'' = grad U, first integral c^2|f0'|^2/2 = U, M = c^2 int|f0'|^2. Moving kink at leading order: f0(gamma(x-vt)). Correction to L: dL = int[(c^2a^2/24)|f_xx|^2 - beta a^2 |f_x|^4] dx. (From (f(x+a)-f(x))^2/a^2, averaged over the cell: f_x^2 - a^2 f_xx^2/12.) At first order insert the unperturbed solution (the action is stationary there): both integrals scale as gamma^3. So
L_k(v) = -M/gamma + D gamma^3, D = a^2[ (c^2/24) int|f0''|^2 - beta int|f0'|^4 ].
M_rest = M-D, M* = (M+3D)/c^2, **c_in^2 = c^2(1 - 4D/M) + O((ma/c)^4)**, for every U.
beta=0: U=m^2(1-cos f): M=8mc, int f0''^2 = 8m^3/(3c^3), 4D/M = (ma/c)^2/18. U=(m^2/8)(f^2-1)^2: M=2mc/3, int f0''^2=2m^3/(15c^3), 4D/M=(ma/c)^2/30.
Not controlled: radiation beyond all orders of a; pinning to the lattice; both exponentially small in c/(ma).

## P3. Probe in hidden noise
g_tt = c^2 g_xx - M^2 g - h f g; f_tt = c^2 f_xx - m^2 f, Gaussian, homogeneous, stationary, reflection-even, <f(x,t)f(0,0)> = int dq/2pi (n(q)/w) cos(qx-wt), w^2=m^2+c^2q^2. n = action per mode. 2M>m.
Second order for the mean wave: M^2+c^2K^2-Omega^2 = S, S = h^2 int dq/2pi n/(2w) sum_{+-} 1/(M^2+c^2(K+-q)^2-(Omega+-w)^2).
On shell the denominators are -m^2 +- 2s, s = c^2Kq - Omega w. The sum is 2m^2/(4s^2-m^4). With cq = m sinh th, cK = M sinh eta, dq/w = dth/c, s = -mM cosh(th-eta):
**S(eta) = (h^2/2 pi c) int dth n(th) k(th-eta), k(x) = 1/(4M^2 cosh^2 x - m^2) > 0.** No resonance because 2M>m.
(i) n const => S const: only the rest mass moves.
(ii) Converse. Let n be bounded, S const. k(x) = (1/2M^2)/(cosh 2x + cos al), cos al = 1-m^2/2M^2, 0<al<pi. Its Fourier transform is proportional to sinh(al y/2)/sinh(pi y/2) (value al/pi at y=0), never zero. By Wiener's theorem k*(n-n0)=0 forces n=n0. So **S const iff n const**, for each M, m, h.
(iii) n even, strictly decreasing in |th|: k is even and strictly decreasing, so S is strictly decreasing in |eta|. [S'(eta) = int_0^inf k'(-x)(...)=int_0^inf |k'(x)| (n(eta+x)-n(eta-x)) dx <0 for eta>0, since |eta+x|>|eta-x|.] Also S''(0) = 2 int_0^inf |k'(x)| n'(x) dx < 0. Hence d(Omega^2)/d(K^2) at 0 = c^2 (1 - S''(0)/(2M^2)) = c^2(1 + h^2 G(M)), G>0 strictly. It contains no lattice spacing.
Equal energy per mode: n=T/w. So G>0: **any probe with h != 0 is shifted; two probes agree only on the surface h1^2 G(M1) = h2^2 G(M2).**
(iv) In any number of dimensions n const gives a covariance invariant under the boosts of speed c, so every order for every species with that same c in its bare law keeps the hyperbola (formal expansion, after the cut-off is removed). It does not create the common bare c.

## P4. Classical equilibrium is never boost-blind (exact, any interaction, any dimension)
H = sum p_x^2/2 + V(f), Gibbs state at temperature T>0, C(x,t)=<f_x(t) f_0(0)> twice differentiable in t. Stationarity: d^2C/dt^2 (x,0) = -<p_x p_0> = -T delta_{x0}.
Suppose C(x,t)=F(|x|^2-c^2t^2) for |x|>c|t|, some c>0, F in C^1. Then d^2C/dt^2(x,0) = -2c^2F'(|x|^2). So F'=0 for x != 0: F is constant, and zero if correlations decay. So **a Gibbs state with any decaying nonzero spatial correlation is not boost-blind, for any c.** The mismatch is of relative order one at distances of the correlation length; a small spacing does not help. QED

## P5. Uniform motion of the energy centre
Kinds a, energy e_a(p), velocity grad e_a, contact collisions conserving total p and total e. J = sum e_a grad e_a is the velocity of sum e x.
(i) *One collision is enough.* Let e_a^2 = E_a^2 + c_a^2 p^2. Then J = sum c_a^2 p. In a+b -> a+b with momentum q != 0 passed from b to a, dJ = (c_a^2-c_b^2) q. So J is kept iff c_a=c_b. For more kinds: iff the speeds agree on each connected component of the graph of momentum-exchanging pairs.
(ii) *Form derived.* Suppose e_a are C^1, even, on connected reflection-symmetric sets; J is conserved in all collisions; and every continuous vector additive invariant has the form b e_a + A p + q_a (q_a constants, A a matrix common to all kinds). Then e_a grad e_a = b e_a + A p + q_a. Odd part: grad(e_a^2/2) = A p, so A is symmetric and **e_a^2 = E_a^2 + p.Ap with one A for all kinds.** Even anisotropy is common.
(iii) If instead a content w_a = mu_a constant per kind has the uniformly moving centre: grad e_a = Ap/mu_a: Newton's kinetic energy, no limiting speed.
(iv) *Lattice.* Momentum lives on a torus and is not a continuous real invariant. If all invariants are b e + q_a, then grad(e_a^2)=0: nothing moves. So exact uniform motion of the energy centre is impossible there with rich collisions; it can only hold for long waves.

## P6. Two clocks
A kind with e^2=E_a^2+c_a^2p^2 has phase rate along its own path proportional to sqrt(1-v^2/c_a^2). Two such clocks carried together tick with ratio r(v)/r(0) = sqrt((1-v^2/c_a^2)/(1-v^2/c_b^2)) = 1 + (v^2/2)(c_b^-2 - c_a^-2)+... This is a pure count. It is constant for all v iff c_a=c_b. One clock kind alone, in a sector that touches nothing else, cannot show it.

## P7. Failed candidate: string with two polarisations
Chain in space, energy phi(l) of a link of length l, unit mass per label. In labels: transverse speed^2 = phi'(l)/l, longitudinal = phi''(l). Equal for all l iff phi' = kappa l: the linear chain. So each true interaction splits them in some state.
