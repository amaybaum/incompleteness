# B, PROOFS. c = 1 unless shown. Readable alone.
Notation: R horizon radius, kappa = 1/R (de Sitter), A = 4 pi R^2, eps^2 area per counted cell, sigma nats per cell, tau_K = 2 pi c/kappa. beta = 8 pi G sigma/(c^2 kappa eps^2) is the slope GR.md:58 wants. b is the true slope d ln Omega_H/dE. "Price" = energy per added cell; wanted price p* = c^2 kappa eps^2/(8 pi G).

## Q1. Master formula (1c and 1e together)
Omega_H(E) = sum_A exp(sigma A/eps^2) M(E - E_B(A), A). E_B(A) = energy of the boundary part, M(E_D, A) = number of deep configurations with energy E_D when the boundary has area A. Treat the sum by its largest term (smooth, large numbers, interior maximum).
Stationary: sigma/eps^2 + d_A ln M - (d_E ln M) E_B'(A) = 0. Envelope: b = d_E ln M. Hence
 **b = (sigma/eps^2 + d_A ln M |_{E_D}) / E_B'(A).** (*)
If the deep part has no energy at all, E_B = E and (*) follows directly by the chain rule.
Consequences.
(a) The link enters only as E_B'(A) at one horizon. With E_B' = c^2 kappa/(8 pi G): b = beta [1 + (eps^2/sigma) d_A ln M], kappa taken at the ACTUAL area.
(b) A deep part that holds energy and is counted at the joint maximum does no harm to (*). GR's factor 1 - delta arises only if kappa is computed from the total E: for s_B = a E_B^2, b = 2a E_B = 2a(1-delta)E, while beta(actual horizon) = 2a E_B. No conflict, two reference horizons.
(c) Exact condition for silence at relative tolerance eta: |d_A ln M| <= eta sigma/eps^2, i.e. one more boundary cell may change ln M by at most eta sigma. In energy terms: |d ln M/dE| <= eta beta ~ eta R. An unchanged constant factor of any size drops out.
(d) Stability of the maximum: s_B'' + s_D'' < 0.

## Q2. A deep part counted per volume is not silent when the horizon moves
At fixed Lambda, visible mass m: 2Gm = r(1 - r^2/R^2). At m = 0: dr/dm = -G, dA/dm = -8 pi G R, d(visible volume)/dm = -4 pi G R^2 (flat slices). (frame.py: -25.13274, -12.56637; dV/dA = R/2.)
Suppose the lattice is fixed and cells passing the horizon change side, and each deep cell has f nats (volume eps^3). Then ln M = f V_hidden/eps^3 and V_hidden falls by (R/2) dA when A rises by dA. So d_A ln M = - f R/(2 eps^3), and
 **b = beta [1 - f R/(2 sigma eps)].**
b changes sign at R = 2 sigma eps/f. For the slope: f <= 2 eta sigma eps/R (~1e-61 eta). Loops have f of order one (loops.py: ln M_0/V about 1 for d=2, K=1; about 2.8 on the 3^3 box). ∎
Escapes, each an assumption: (i) f = 0: volume states aren't counted as different; (ii) the counted area changes while no deep cell changes side; (iii) one counts visible plus hidden cells for a given probe state and gives both sides the same f: then the volume terms cancel exactly (V_vis + V_hid fixed). (iii) isn't Omega_H of GR.md:58; probe energy e is then compared at equal total volume. (argued only)

## Q3. Loops at fixed cells
Class (recorded P4): whole flux h, |h| <= K, outflow - inflow = e(x) >= 0. Number of fillings M(e), exact transfer count (controls: d=1: 3, 2; 2x2: 1665, 1398 equal brute force). All boundary fluxes summed.
ln M(e) - ln M(0): d=2, K=1, one charge at centre, L = 3,5,7,9: -0.195, -0.218, -0.235, -0.250 (slow growth). Two units in one cell: -0.777 ... -1.002 = 4.0 times. d=3, K=1, L = 2,3: -0.116, -0.125; two units -0.465, -0.503 = 4.0 times. d=2, L=8, n scattered charges: n = 1,4,8,16,20: -0.22, -1.20, -3.26, -11.6, -18.8. Fixed exits, d=3, L=3: -0.20.
So never exactly silent: energy sets the net flux, flux removes loops; cost is quadratic in the charge.
Scaling (argued, quadratic law continued to large size): net flux at distance r ~ q/r^2 with q = E/w, w energy unit. Cost ~ k * sum (q/r^2)^2 ~ k q^2/r_0, r_0 = extent of the matter. With r_0 ~ R and E ~ R/G: d ln M/dE ~ - 2k E/(w^2 R) = O(R^0), against beta ~ R. So fixed-cell feedback is a relative 1/R: silent in the limit. With all energy at r_0 ~ eps: ~ R, not silent. Near saturation q ~ K A: also ~R, not silent.
Rigorous size of an upper bound: open (rerouting one flux line gives only O(R)).

## Q4. Interaction without energy: exact silence
Claim. Let F(v,b,d) be one-to-one, E(v,b) conserved and independent of d. Then M is constant, for ANY dependence of the update on d, and uniform weights on the shell are kept.
Proof. Shell = {E(v,b)=E} x all d. F maps the shell to itself, one-to-one, so uniform stays uniform. ∎
Example with real action of d: F(v,b,d) = (v+b, b+d, d) on bits (it is GR.md:128's own example), E = 0; or energy carriers whose hop is allowed only if a loop variable permits (an exchange step is its own inverse, hence one-to-one). So "silent" doesn't mean "not interacting". The three mechanisms:
| mechanism | exactly silent? | C1 | C2 | C3 | shell | uniform weights |
|---|---|---|---|---|---|---|
| symmetry: a group acts transitively on the deep fibre and leaves E alone | yes | yes, if the update isn't invariant | needs a slow variable | yes | yes | kept if one-to-one |
| label d kept for ever | yes, if E doesn't read it | yes (example) | yes, trivially | yes | yes | kept, but never reached from other starts |
| no feedback: d is written, never read | yes if E doesn't read d | NO | - | - | yes | kept |
| energy reads d | no in general; see Q5 | yes | yes | yes | yes | kept |
Cost: GR's one-layer bound H-BD fails for a linear update with such feedback (GR.md:128). GR says the calibration doesn't use H-BD; the "gauge" corollary at order t/tau_BD does. Main's C1 asks only for influence, not for interaction energy.
Volume problem Q2 remains in all four rows.

## Q5. Stability under splitting
n deep cells, each two levels +-w/2, else as before. s_D = const - 2 E_D^2/(n w^2) near the centre. Joint maximum: E_D = -b n w^2/4.
Family curve s_B = a E^2, beta = 2aE: b = beta/(1 - x), x = a n w^2/2 = n w^2 beta/(4E).
Fixed Lambda, s_B = s_0 + beta y - (beta/E) y^2: b = beta/(1 + 2x). (stab.py: agreement within 0.5% for x = 0.125; exact sums, n up to 110592.)
beta/E = 8 pi G^2 sigma/eps^2 doesn't depend on R. So for tolerance eta, 2x <= eta gives **w <= (eps/G) sqrt(eta/(4 pi sigma n))**, with n ~ (R/eps)^3: **w ~ R^(-3/2)**. n ~ R^2 (surface layer only): w ~ R^(-1), of the order of the price p* itself.
If the mean energy isn't absorbed in the zero of energy and beta is computed from total E: n w/2 <= eta E, so **w ~ R^(-2)** (stab.py: -0.2500 predicted, -0.2480 at R = 48).
For x > 1 the family curve has no stable maximum; the fixed-Lambda curve always has.
For a splitting that depends on the boundary area, use Q1(c): the change of ln M per boundary cell <= eta sigma.

## Q6. Preparation
Weights rho on configurations: P(i) ~ sum over the shell of rho, so b_rho = b + d/dE ln <rho>_{shell E}. If e^-a <= rho <= e^a the log-ratio over a probe energy e is wrong by at most 2a: harmless only for e >> 2a/beta. Volume-like a isn't covered.
At one time only the marginal on (v,b) counts: any correlation with silent d is invisible then. Not later. Example: F = (v+b, b+d, d), b uniform, start d = b. The marginal of b is uniform; after one tick b = 0 surely. Whole boundary entropy lost in one tick, d "silent" throughout. A frozen label never forgets its start, so uniform weights must be posited there (Main's posit (iv)); C2 by freezing and equilibrium by mixing pull in opposite directions. ∎

## Q7. The link, line by line (smallest list for scalar b)
L1 [P/X] Finite system, conserved E, one-to-one law, uniform shell; ln Omega_H has a slope at probe scale. (E is the static energy seen by the clock that also defines tau_K.)
L2 [X] Along the exchange with the probe, d ln Omega_H = sigma dA/eps^2; everything else <= eta of it (Q1c).
L3 [X; geometry published] A changed cell sits at proper distance l_0 from the horizon in the static frame, so static energy = local energy x lapse, lapse = kappa l_0/c^2 (definition of kappa, non-degenerate horizon).
L4 [X] The local price w_0 at that l_0 is the same for all horizons.
Line 1: dE = (kappa l_0/c^2) w_0 dA/eps^2 (L3, L4).
Line 2: b = sigma c^2/(kappa l_0 w_0) (L1, L2). So b ~ 1/kappa.
Line 3: hbar = tau_K/b = 2 pi l_0 w_0/(sigma c), the same for all horizons. No G, no first law. (H-slope used as in GR.)
L5 [X] l_0 w_0 = c^4 eps^2/(8 pi G). Line 4: b = beta.
Given L3-L4, L5 is equivalent to the first law dE = c^2 kappa dA/(8 pi G). So: first law = published lapse formula + one universal local number. The kappa-dependence costs strictly less, the coefficient doesn't.
*Units:* l_0 w_0 = energy x length; c^4 eps^2/G the same. *Shift of clock:* kappa and E scale together; b*kappa invariant.
**Necessity (one example each, others kept).**
- without L1: energy steps of 2 units: Omega_H(E-1) = 0 for even E, no slope at a one-unit probe. A merging law doesn't keep uniform weights.
- without L2: matter of the loop class: entropy ~ A ln R (recorded): b kappa ~ ln R; or Q2: sign change.
- without L3: same cells, no lapse: price w_0, b = sigma/w_0, b kappa ~ 1/R, hbar ~ R. Surface tension minus volume gain, E = tA - pV: price eps^2 (t - pR/2): equals p* at isolated R only (two at most), unless p is tuned with R.
- without L4: price w_0(R) ~ R^s: b kappa ~ R^-s. A natural case, Q8.
- without L5: w_0 doubled: b half; hbar still universal, but S = A/4l_P^2 fails by a factor 2 when G is the measured one.
**What isn't needed for the scalar b:** s_H = sigma A/eps^2 + const as a global statement; s ~ E^2; zero deep energy; anything about other horizons (that is needed for one hbar for ALL horizons; there L4 suffices).
**Signs.** Family: E = R/G rises with A. Probe at fixed Lambda: dE_H = -dm, dA = -8 pi G R dm, so dE_H = kappa dA/(8 pi G): same sign, same slope. Curvature: family +beta/E, fixed Lambda -2 beta/E (frame.py: d2A/dm2 = -16 pi). The shell of GR.md:58 exchanges with a probe at fixed Lambda. Then P ~ exp[-beta e - beta e^2/E], and the convex s ~ E^2 isn't required of any one system.
**Published:** first law, lapse, Euclidean period, local form E = c^4 A/(8 pi G l) for observers at distance l, and Jacobson's reverse reading. **OI's own:** L2, L4, that the lattice's cells are those cells, L5 with G supplied.
**Circularity.** (1) hbar: none if w_0 is a mechanical energy; if w_0 is a wave quantum hbar omega or the Unruh energy (L5 with hbar gives w_0 = sigma hbar c/(2 pi l_0), exactly that) it's circular. (2) eps: only eps^2/sigma and l_0 w_0 occur; fixing eps from hbar later is allowed but tests nothing. (3) 1/4: L5 = first law is its input. (4) G: if L5 defines G, the horizon output G = supplied G is empty; if G comes from the Hamiltonian, L5 is a real claim. If the first law is taken from Einstein's equations, those equations can't be derived back from it.

## Q8. Which lapse does OI's own frame give?
H-frame: lattice comoving, flat slices ds^2 = -dt^2 + (dr - Hr dt)^2. Static energy of something with comoving energy e, outward momentum p: E = e + Hr p (c = 1). (From xi = n - Hr e_r.) One cell inside the horizon, r = R - eps:
- at rest on the lattice (p = 0): E = e. **R^0.**
- held at fixed r: E = e_rest sqrt(1 - r^2/R^2) = e_rest sqrt(2 eps/R). **R^(-1/2).**
- inward at light speed (p = -e): E = e eps/R. **R^(-1).**
Checked in frame.py to 6 digits. So a price p* ~ 1/R needs counted cells that are excited only as inward light-speed motion (they hover at the horizon), with comoving energy e* = c^4 eps/(8 pi G) per cell (= sqrt(sigma) Planck energies/(4 pi)). Matter at rest, or static cells one lattice step deep, violate L4.
On the hidden side, r = R + eps, the same modes have E = - e eps/R. GR's boundary modes B are hidden sites. For independent such modes, more excitation means less static energy, slope of the opposite sign (argued). So the counted cells must lie on the visible side, or the sign needs an argument.
*Conservation.* Weighted sums N_x e_x aren't kept by a homogeneous exchange: moving one quantum x->y keeps N_x e_x + N_y e_y iff N_x = N_y (Lean `redshift_not_kept`). So static energy is a second conserved quantity, that an update with equal clocks at all cells doesn't provide by itself [X against P(xiii)]. In the expanding frame it can arise as energy plus H x (sum of r p).

## Q9. Other sources
(ii) Growing boundary. Local law: price = fixed tension, R^0. "No scale but c, G and R" gives E = u c^4 R/G and price ~1/R; coefficient u free, u = 1 is the first law. But the lattice has the scale eps, so that hypothesis isn't local-lattice output. (iii) Low collective states. Finite alphabet, finitely many local energies that are multiples of g: any energy step is >= g, for all R. A smooth wave of amplitude step a over R^2 surface cells: R^2 (a/R)^2 = a^2, also R^0, and a/R isn't available in a finite alphabet. Prices 1/R come only from hbar c/R (circular) or continuous amplitudes. Also a gas at T ~ 1/R in a box R has slope ~R but O(1) entropy: right b, no area.

## Q10. Redshifted cells can't also follow s ~ E^2
N ~ R^2 equal independent cells, lapse kappa l_0, filling x, entropy h(x) per cell, h concave, h(0) >= 0. Family: E ~ R, s ~ R^2, so E ds/dE = 2s, i.e. x h'(x) = 2 h(x) if E is excitation energy only. But concavity gives x h' <= h - h(0) <= h. Contradiction for h > 0. (Lean, whole numbers: `marginal_le_average`, `no_double`.) Way out: ground energy g per cell, g/w_0 = 2h/h' - x >= x. So reading both GR statements (probe slope and s = c E^2) as one system's thermodynamics needs a ground energy at least as large as the excitation energy, or different systems for different Lambda. ∎
