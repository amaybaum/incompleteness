# B: proofs and calculations (one author, not yet criticised)
Notation. V1 unless stated. x = values now (tick t), y = values one tick before, x' = next. n~m neighbours on Z^d or a periodic box, d >= 2, z_n = sum_{m~n} e^{ix_m}, phi_n = arg z_n, x'_n = 2phi_n - y_n (y_n if z_n = 0). c² = 1/d. S u = neighbour sum, C(q) = (1/d) sum_i cos q_i, cos w(q) = C(q).

## 1. Exact local balances *(proved; numerically checked, bal.py)*
Densities: e_n(t) = sum_{m~n}[1 - cos(x_n - y_m)] >= 0, p_n(t) = sum_{m~n} sin(x_n - y_m).
Flows from n to its neighbour m during the tick t -> t+1:
 **J_{n->m} = cos(x_m - y_n) - cos(x_n - y_m)**, **K_{n->m} = sin(x_n - y_m) - sin(x_m - y_n)**; both antisymmetric in n,m; both read only two cells.
**Theorem 1.** e_n(t+1) - e_n(t) + sum_m J_{n->m} = 0 and p_n(t+1) - p_n(t) + sum_m K_{n->m} = 0, in every cell, every state, also where z_n = 0.
*Proof.* sum_m cos(x'_n - x_m) = Re(conj z_n e^{ix'_n}) = Re(z_n e^{-iy_n}) = sum_m cos(x_m - y_n) (reflection; trivial if x'_n = y_n or z_n = 0). So e_n(t+1) = sum_m[1 - cos(x_m - y_n)]; subtract e_n(t). For p take imaginary parts: Im(e^{ix'_n} conj z_n) = Im(z_n e^{-iy_n}). ∎
*Picture:* energy sits on the links from (n,t-1) to (m,t). In each diamond (n,t-1)-(n,t+1) the lower links carry as much as the upper ones.
Product form: J_{n->m} = -2 sin[(v_n+v_m)/2] sin[(s_m - s_n)/2], v = x-y, s = x+y.
**Two worlds.** On Z^d and even boxes x_n, y_m with n~m belong to one chequerboard class: each class has its own E, P.
**Uniqueness.** For given e, two local flows differ by a flow with zero divergence in all states: a local circulation (discrete curl), plus a constant that axis reflection forbids. *(standard lattice Poincaré lemma, quoted, not proved here.)* e itself may be changed by div k, and J by -(k(t+1)-k(t)). Total E is untouched, positivity need not be.
**Long waves.** With centre (n,t-1) for e and (link, t-1/2) for J, K:
 e = 2d T00, J_i = 2d T0i, T00 = [phi_t² + c²|grad phi|²]/2, T0i = -c² phi_t d_i phi; p = 2d phi_t, K_i = -2d c² d_i phi. Relative corrections O(k²) + O(amplitude²).
*Proof.* Expand: x_n - y_m = phi_t - (±d_i phi) + ..., sum of squares/2 gives d phi_t² + |grad phi|²; J = -2 phi_t d_i phi. Diamonds and link pairs are symmetric about the centres named, so odd orders vanish. ∎ (Checked: error 9.7e-3 to 7.8e-4 / 9.5e-3 to 7.1e-4 from box 32 to 64, wave (1,2,0).) So K is the wave equation itself: P is the charge of phi -> phi + a, **not** spatial momentum.
**The wave rule has the same thing.** e^w_n = (1/2) sum_m (x_n - y_m)² >= 0, J^w = [(x_n-y_m)² - (x_m-y_n)²]/2 balance exactly for x' = Sx/d - y (roots of a quadratic: x' + y = 2·mean). Sum: E^w = d(|x|²+|y|² - x·(S/d)y) = **d times SM 4.2's E at alpha = 1/d**. So a positive real local energy density isn't new with the angle law. New: compact values and interaction.

**V2.** x' = 2phi - y + r, |r| <= pi/q. Residue in cell n, exactly: |z_n|[cos(phi_n - y_n) - cos(x'_n - phi_n)], at most 2d pi/q; same for p. Balance fails. No exact *pair* energy can carry waves without registers (KF3, theorem 2); other local energies: not decided.
**V3** (one register D_n per cell, integer table; KF3 section 3). Density e_n + D_n, the same flow J made from the table: **exact in whole numbers** (every step moves e' + D' = e_{y} + D cell by cell). p fails where a step is refused or rounded. The register's part is energy that never moves by itself. At its warmest use (long register) it holds about T per cell, as much as the waves.

## 2. No stress for the energy flow: exact statement *(proved)*
Total energy flow along axis i: G_i = sum_n J_{n->n+i} = sum_n [cos(x_{n+i}-y_n) - cos(x_{n-i}-y_n)].
**Theorem 2.** G_i(t+1) - G_i(t) = 2 sum_n cos(y_n - phi_n)[cos(x_{n-i} - phi_n) - cos(x_{n+i} - phi_n)].
*Proof.* G_i(t+1) = sum_n[cos(x'_n - x_{n-i}) - cos(x'_n - x_{n+i})]. Put u = y_n-phi_n, x'_n - phi_n = -u, D± = x_{n±i}-phi_n. The difference per cell is cos(u+D-)+cos(u-D-) - cos(u+D+) - cos(u-D+) = 2 cos u (cos D- - cos D+). ∎ (z_n = 0: phi_n := y_n works.) Nonzero in the runs (15.05 in a hot box; 1.18 in a warm one, formula exact).
Quadratic order: sum_n (D+² - D-²) = 0, so for the **wave rule** G is exact. There T^{0i} = c^{2}·(momentum density) holds exactly in total, and the record's 4.10 gives the full symmetric local stress.
**Corollary (centre of energy, no boosts).** M_i = sum n_i e_n obeys M_i(t+1)-M_i(t) = G_i exactly. The charge a horizon argument uses, sum (n_i e_n) - tG_i, changes by -(t+1)(G_i(t+1)-G_i(t)), not 0.

## 3. No repaired momentum either *(proved for long waves; computed for finite range)*
**Setting.** Q = sum_n of one local, translation-invariant density, power series in differences around the uniform state, Q = Q2 + Q3 + Q4 + ...; law odd: x' = linear + f3 + ..., f3 = -kappa3/3 (F3, section 1). A quadratic invariant of the linear part is per mode alpha(q)·energy (alpha even) + beta(q)·[x,y antisymmetric] (beta odd). Reflection n -> -n separates them. Wave momentum: beta = sin q_i.
**Necessary condition.** Take four waves, sum q_a = 0, sum w_a = 0 mod 2pi, w_a = ±w(q_a). In the one-tick identity Q(after) = Q(before) the coefficient of A1A2A3A4 (average over space) from Q4 is Q4·(e^{-i sum w} - 1) = 0. So sum_a beta(q_a) V_a = 0 (odd part), sum_a alpha(q_a) sin w_a V_a = 0 (even part), with
 V_4 = C4 - C1 C(q2+q3) - C2 C(q1+q3) - C3 C(q1+q2) + 2 C1C2C3, others by permutation.
**Theorem 3.** For d >= 2 no conserved Q has an odd part with beta(q) = b·q + O(q³), b != 0. In particular, wave momentum can't be repaired by local higher-order terms.
*Proof.* Long waves: f3 = -(1/2d) sum_i (d_i phi)²(d_i² phi - lap phi/d). The first part comes from the action term (d_i phi)^4 and conserves momentum (symmetric vertex). Second part (1/2d²)|grad phi|² lap phi. On the resonance (unit speed: scale w by sqrt d, call it W) insert q_a·q_b = (M_ab + W_ab²)/2 - ..., with M_ab = |q_a+q_b|² - (W_a+W_b)², W_ab = W_a+W_b, Q_ab = q_a+q_b, M12+M13+M23 = 0, W3W4 - W1W2 = -W13 W23 and permutations. Result, up to an overall sign:
 **sum_a q_a V_a = (1/2d²) W12 W13 W23 · sum_{12,13,23} M_ab Q_ab / W_ab.**
The same with W_ab for Q_ab is the energy: sum M_ab = 0, consistent with exact E. Momentum, rational example (W; q): (1; 1,0), (1; 0,1), (-5/3; -1,-4/3), (-1/3; 0,1/3). All null, sum 0. M = -2, 4/3, 2/3; W_ab = 2, -2/3, -2/3; sum M Q/W = **(0, 2)**, not 0. For larger d embed in a plane. The lattice quartets near this one at small scale have the same leading term (the energy defect is changed by O(scale³) and cured by a small shift of one q), so the sum is nonzero there. ∎
**Consequence.** By Noether's theorem the long-wave theory with its leading interaction comes from no local, translation-invariant action whose free part is the massless scalar. Also the standard form sum dx∧dy is not kept in general: d phi_n/dx_m = cos(x_m-phi_n)/|z_n| isn't symmetric in n,m. So E isn't known to generate the motion.
**How large?** Relative loss of wave momentum per tick ~ k·(slope)²: it vanishes for weak long waves, but there the waves also stop interacting. It isn't suppressed relative to the interaction itself. The term (d_i phi)^4 isn't even rotation-symmetric.
**Checks (res.py, chk2.py; 40 to 60 random quartets each).**
| | d = 2 | d = 3 |
|---|---|---|
| energy mismatch, all waves | 3e-16 | 3e-16 |
| energy with wrong V (control) | 0.11 | 0.08 |
| momentum mismatch, scale pi / 0.5 / 0.1 / 0.03 | 0.86 / 0.89 / 0.77 / 0.81 | 0.59 / 0.45 / 0.50 / 0.57 |
| formula above, median error at scale 0.4, 0.2, 0.1, 0.05, 0.025 | 3.3e-2 ... 1.3e-4, factor 4 each | 4.0e-2 ... 1.6e-4, factor 4 each |
| odd weights sin(a·q): smallest/largest singular value | 0.41 (12 functions, range 2) | 0.37 (13, range 1) |
| even weights: null directions | 1, the energy (range 2) | 0 (range 1, see failures) |
**What exact lattice symmetry gives:** shifts by whole cells are a discrete group, so no conserved density follows. One gets: Gibbs states can be chosen shift-invariant; a label mod 2pi for eigenmodes of the linear or Koopman evolution. Nothing local.

## 4. States and energy (SM 4.2)
- **Zero set.** E = 0 iff x_m = y_n for all n~m: one free angle per chequerboard class (two circles on even boxes, one on odd). These are SM's constant and staggered null directions at alpha = 1/d. Now they are circles, so **every shell is compact** and has a finite invariant measure *(proved, V1)*. Not positive definite: still semidefinite.
- **Gibbs covariance.** Per mode, small T: matrix d[[1,-C],[-C,1]], so <|x_q|²> = T/(2d sin² w). In each class the equal-time law is exactly the nearest-neighbour XY model in d dimensions. Finite box, T -> 0: Gaussian on the complement of the zero modes (Laplace's method, compact space). Near q = 0: T/(2|q|²), the inverse Laplacian in **space**.
- **Not the vacuum.** A Fock vacuum has equal-time spectrum ~ 1/w, an inverse d'Alembertian in space **and** time. Gibbs has 1/w². So it isn't SM's proposed covariance on a four-dimensional lattice.
- **Selection.** The linear part (E and the standard form) fixes one split into positive and negative frequencies, outside the zero modes. That is textbook, holds already for the wave rule and isn't chosen by the angle law's states. A classical Gaussian state with spectrum 1/w has unequal energy per mode. It is stationary for the wave rule; under the angle law wave scattering should drive it to equal shares *(heuristic; time scale from F3/KF3's loss rates)*.
- **Shell sampling.** The invariant shell on an even box is given by four numbers (E, P of each class). So one orbit can't sample the shell of total E *(proved)*. On the joint shell: not decided. KF3 found no further invariants among 468 sums.
- **V2:** uniform measure stationary, Gibbs isn't. **V3:** finite, one-to-one, exact shell of a whole number >= 0: uniform shell measure is exact. Lowest state = all registers empty, there the smallest disturbance is frozen (F4, corollary 3).

## 5. Regions, heat, horizon chain
**Theorem 4.** Gibbs state exp(-E/T) (P-weight 0), A a region (cells with both x and y).
(i) Given the cells next to A, the state in A is exactly thermal for the local energy of A plus boundary links. (ii) The mutual information of A and its complement is at most **2|dA|/T** nats, |dA| = number of cut neighbour pairs. *Proof.* (i) range one. (ii) The Gibbs state minimises <E> - T·entropy; compare with the product of the marginals: I <= (<E_cut>_prod - <E_cut>)/T. In a finite box marginals are shift-invariant, so <cos>_prod = 0; two link terms per pair, each <cos> <= 1. ∎ This is the known argument of Wolf and others (from memory).
But **entropy itself is a volume quantity**: small T, N cells, 2N quadratic terms: E = NT, S = N ln(E/N) + const, dS/dE = N/E = 1/T. Heat obeys dS = dE/T with one uniform T set by hand, and region entropy changes with energy crossing sum J at fixed area.
**H-count (GR 2.3)** demands s_H = sigma A/eps², "the deep hidden sector contributing no energy-dependent multiplicity". If the hidden region runs the angle law in a calm state and its energy is E, its energy-dependent entropy is N ln E, a volume. So H-count's count fails for this E *(proved at leading order for small T)*. It isn't refuted for another energy or another state.
**Unruh form.** The reduced state is thermal for ordinary time with uniform T. The horizon needs weight ~ distance from the horizon (boost energy), which isn't even conserved here (section 2).

## 6. Accounts
CPU 3.8 s of 35. Sheets 1 to 4 sealed before the runs.
**Failed predictions.** Sheet 1: energy residues were as predicted; the long-wave error at 16 cells is still 12 %. Sheet 2 (4), d = 3: I predicted one even null direction, found none: sin² w contains cos 2q_i, outside range 1. My choice of functions was wrong; the energy passes the direct test. So "energy is the only even one" is shown for d = 2, range 2 only. Sheet 3: spread was to be < 1 %, largest deviation 23 %. Sheet 4 (sealed before looking further) shows that this is the next order in wave number: error falls fourfold per halving.
