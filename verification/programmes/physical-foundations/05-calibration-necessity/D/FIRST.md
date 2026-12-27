# D, first return: the calibration, premise by premise
Unreviewed. Files: Rev.lean, ren.py, run1.txt, run2.txt, COMPUTE.log (two runs, 0.2 s in all). "Record" = already in R/W. The rest is not in the material I read.
After the run I changed only a comment line in Rev.lean.

**Signs.** a = E'(0), the action scale from the calibration. eta = ds/dA (GR: sigma/eps^2). beta = -slope of ln R in the exchanged energy e. tau = -slope of ln R in omega. ħ0 = c^3/(4G eta).

## 1. Result in short
1. The logical core is **one line: a = tau/beta.** Every other premise only serves to give tau or beta a value.
2. **Finite total system, one-to-one law, linearity and reversal symmetry are not needed.** What is needed: finite *relative* weights, visible classes whose total weight the law keeps, and a two-level (or tree-like) probe (P1-P3).
3. **The silent interior is not needed.** Under equal weighting an interior that takes energy freely leaves the slope at beta. GR's factor 1-delta needs a *locked* share (P4).
4. **Constant entropy per area is not an extra premise beside a common ħ.** Given the other inputs the two are equivalent. The 1/4 needs neither (P5).
5. **Not removable:** the first law's constant (for value and 1/4), first-order energy clause, a state condition giving tau = 2 pi c/kappa, same event on both sides, one clock.
6. **H-slope is as strong as the result:** given the counting side, H-slope <=> a = ħ0 (P6). The calibration restates H-slope in energy units. It doesn't explain it.

## 2. Master formula (PROVED, algebra; textbook geometry)
Let the true values be: energy change = p·c^2 kappa dA/(8 pi G); ds/dA = q·eta; m(e) = k e + o(e); rate asymmetry beyond the counts, ln(N_ij/N_ji) = -alpha·beta0·e + o(e), with beta0 the count slope k q·8 pi G eta/(p c^2 kappa); tau = lambda·2 pi c/kappa (lambda also carries any clock mismatch). Then

    a = ħ0 · lambda p / (k q (1+alpha)),      (ds/dA)·G a/c^3 = (1/4) · lambda p / (k (1+alpha)).

| Result | Exact requirement |
|---|---|
| A scale exists | tau and beta exist, both nonzero |
| Universal | lambda p/(k q (1+alpha)) the same at every horizon, for every probe |
| Absolute value | that product = 1 |
| 1/4 | lambda p/(k(1+alpha)) = 1. **q drops out, horizon by horizon** |

So for the scale itself each premise "= 1" is **sufficient but stronger than needed**; only the product counts. Each is **necessary relative to the others** (fix four, the fifth follows).
**Pairs that fail together with ħ unchanged:**
- lambda and p: alpha-vacuum with (1-r)/(1+r) = lambda, and a first-law constant 1/lambda too large. The 1/4 also survives.
- lambda and k: same vacuum, horizon mass change only lambda·e. The 1/4 survives.
- p and q: entropy per area and horizon energy per area scaled alike. ħ survives, **the 1/4 fails** (becomes p/4).
- k and q: k = 1/q. ħ survives, 1/4 fails.
- alpha and lambda: a driven probe in a non-thermal state.
- Joint rescaling of kappa in both places, or of the clock for e and omega: nothing changes (record).
Hence measured ħ and G can never confirm the premises one at a time.

## 3. Proofs

**P1. Finiteness of the total system isn't needed.** *PROVED; pairing step LEAN (rev_pair, any type).*
X a space with measure mu, possibly infinite in mass and in number of states. phi keeps mu; Theta keeps mu, Theta^2 = 1, phi Theta phi = Theta. Visible classes M_i with 0 < mu(M_i) < infinity, Theta M_i = M_i. The map x -> Theta phi x sends {x in M_i, phi x in M_j} one-to-one onto {y in M_j, phi y in M_i}. So N_ij = N_ji and P_ij/P_ji = mu(M_j)/mu(M_i). No use of mu(X) < infinity. ∎
*An infinite, active deep sector (example).* X = K x {0,1}^Z; K a finite boundary-plus-probe energy shell; fair-coin measure on the sequences. A(x,d) = (a_{d0}(x), d reflected about 0), a_0, a_1 any energy-keeping involutions of K. B(x,d) = (x, d reflected about 1/2). Take phi = AB, Theta = B. All conditions hold, K keeps its count, d is shifted each step and steers K for ever. The rate ratio is exactly Omega_B(E-e_j)/Omega_B(E-e_i).
*What finiteness did.* (a) made equal weights normalisable; (b) made beta follow from a count instead of being a free state parameter.
*What fails without a replacement.* (a) all M_i of infinite weight: the ratio is undefined, different cut-offs give any value. (b) finite weights alone don't fix beta: a two-level probe swapped with one spin of an infinite chain, then shifted, keeps a product state for **every** beta.
*Replacement:* finite change of boundary entropy between compared states, plus a normalised kept measure for everything else. Finite horizon area gives the first. A smooth phase volume also works in place of a count: only eta enters. Counting cells is **needed for interpreting eps, not for ħ**.

**P2. Reversal symmetry isn't needed for a two-level or ladder probe.** *PROVED.*
Let the law keep only the *class* weights: mu(phi^-1 M_i) = mu(M_i), finite. Suppose the graph of visible classes with nonzero flow is a tree. Cut one edge i-j; S = classes on i's side. Weight of S is kept, so flow out of S = flow into S, and only the edge i-j crosses. So N_ij = N_ji. ∎ (Two levels: N01+N11 = mu(M1) = N10+N11.)
- For a one-to-one law with equal weights the premise is automatic. The usual detector is two-level, so there "symmetric detailed balance" is **redundant**.
- The rest of the visible sector then counts as part of the reservoir; P4 says when that is harmless.
- With closed loops of classes it does matter: three equal classes, phi rotates 0->1->2->0. One-to-one, equal weights, equal energy, but N01 = 1, N10 = 0.
- Record 04 has the neighbouring statement that rates match only if visible circulation cancels. A tree excludes circulation.
**Reversal-even classes aren't needed either.** With reversal symmetry, N_ij = N_{θj,θi}. Sum over pairs {i, θi}: symmetric flows between the pairs. Energy is reversal-even, so energy readings suffice. *LEAN (rev_pair_energy).*
**Weakest replacement:** rate asymmetry o(e) for small exchanges (alpha = 0). Exact balance is only needed for exact finite exchanges.
**Using populations instead of rates,** p_j/p_i = mu(M_j)/mu(M_i) needs no balance condition at all. It is then **needed for one derivation only**. Price: H-slope must be stated for populations, with visible states readable as levels; GR's warning about configuration-diagonal states applies.

**P3. Invertibility and linearity.** *PROVED; example LEAN.* P2 uses neither. Four states in classes {0,1},{2,3}; 0->2, 1->0, 2->0, 3->2. The law merges (1 and 2 go to 0), yet class weights are kept and flows are 1 and 1. With merging the *kept measure* must still give slope beta; record 04 shows it need not.

**P4. The interior needn't be silent.** *PROVED for a constant boundary slope; three cases COMPUTED.*
Omega_tot(E) = sum_u Omega_B(E-u) g(u), g the interior's number of states at energy u, Omega_B = C e^{beta E}. If sum e^{-beta u} g(u) converges, then Omega_tot = const·e^{beta E}: slope exactly beta, whatever g. (Computed for silent, flat and power-law g.)
If g grows faster, the largest term has equal slopes, s_B' = s_D'. Then ds_tot/dE = s_B' at the actual boundary energy, so GR's formula holds with the kappa actually present (leading order; needs a stable maximum).
GR's factor 1-delta needs a rule tying the share, Omega_tot(E) = Omega_B((1-delta)E); computed 0.5 for delta = 1/2. Equal weighting doesn't create such a tie.
**Weakest replacement:** the interior's energy isn't locked to the boundary's. *Limits:* cells changing sides (record 04) aren't covered. An interior with slope > beta takes energy from the horizon until slopes agree; it may leave no stable horizon.

**P5. Area law <=> common ħ.** *PROVED.* Given the first law with G, the first-order clause, balance to first order and tau = 2 pi c/kappa at each horizon h: a_h = c^3/(4G·s'(A_h)). So a_h is the same for all h iff s'(A) is constant, i.e. S = eta A + const on each connected family. For *any* smooth s(A), s'(A)·G a_h/c^3 = 1/4.
So: **local 1/4** needs no count and no universality. **S = A/4l^2 as a formula** needs one of the two. If a common ħ is taken from experiment, the constant density follows and needn't be assumed. Conversely the count's only independent job is universality. The additive constant stays open.

**P6. H-slope <=> result.** *PROVED.* From a = tau/beta with beta at its H-count value, tau = 2 pi c/kappa iff a = ħ0. For **universality** less is enough: tau·kappa the same number at all horizons. All alpha-vacua with one common r pass: ħ common, coefficient lambda/4.

**P7. How much does universality over de Sitter horizons say? Little.** *ARGUED (dimensions).* Inputs c, G, H, eta. The only dimensionless number is n = eta c^2/H^2. So tau = lambda(n)/H and beta = g(n)·G eta/(c^3 H), hence a = (c^3/(G eta))·lambda(n)/g(n). If both functions have finite nonzero limits for large horizons, a is universal **up to vanishing terms, with no first law of the exact form**. Serious content starts when *different kinds* of horizon (de Sitter, black hole, rotating) must have the same limit.

**P8. Smoothness below one mode can follow from unequal mode prices.** *PROVED for the model (renewal theorem, textbook); COMPUTED.*
Modes switch in a fixed order; a mode costs D1 or D2 with w1, w2 inner states. Then Omega(E) = w1 Omega(E-D1) + w2 Omega(E-D2). With no common spacing (or on their common fine spacing) Omega -> C e^{beta'E}, where w1 e^{-beta'D1} + w2 e^{-beta'D2} = 1.
Prices 9 and 11 against a single price 10: after some 290 modes each fine step has slope 0.13960 with ripple 1e-6; root 0.139601. With price 10 alone every fine step is undefined. Mean-price value 0.138629, so a spread d shifts the slope by about (beta d)^2/(2 sigma), relatively.
*Estimate (ARGUED):* smoothing needs about (D/d)^2 modes, so 1e122 modes need only d/D of order 1e-61. J4 then becomes "prices not exactly equal". This weakens "the area alone pays" by the same tiny amount.
*Failed idea, kept:* a spread of the *total* energy over many shells smooths populations, but not rates: in one exact shell with one price, a probe with e below D can't exchange at all (0/0).

**P9. Spectral relations.** *PROVED in Schwarzschild-de Sitter, spherical, exact clause m = e.*
c^2 kappa(m) dA/(8 pi G) = -dm holds at every m, not only at 0 (units c = G = Λ/3 = 1: 2m = r - r^3, kappa = (3r^2-1)/(2r), dA = 8 pi r dr). Two cases:
- One fixed period tau_K (exact H-balance): omega = (e/ħ)(1 + e/E_dS + ...). So exact H-balance plus the exact clause gives **not** exactly E_n = ħ omega_n + E_0. The mismatch is of order 1e-122, but GR's global statement can hold only approximately.
- Period following the horizon, tau(m) = 2 pi c/kappa(m), static clock: d ln R = -beta(m)dm = -tau(m)d omega, so dE/d omega = ħ0 **at every m**, and E = ħ omega exactly along the family. That needs H-slope at every m, not H-balance at one temperature.

## 4. Matrix
N = necessary relative to the others · S = sufficient, stronger than needed · R = only a reason for another premise · D = one derivation only · I = interpretation · X = redundant in scope · U = unresolved. "–" = not used.

| Condition | Scale | Universal | Value | 1/4 | Weakest replacement / failure when dropped |
|---|---|---|---|---|---|
| Exact de Sitter | S | S | S | S | stationary horizon with the same kappa in first law and period. FLRW: U |
| First law, form ∝ kappa dA | S | N* | N | N | *only constancy of the product; form suffices (record 04) |
| First law, constant c^2/8πG | – | – | N | N | p ≠ 1 |
| Finite total system | S | S | S | S | P1: finite relative weights |
| Conserved energy shell | S | S | S | S | conservation in the compared exchanges up to o(e). None at all: slope 0 |
| Equal weights | S | S | S | S | kept measure whose class weights have slope beta. Another one: any slope. One closed cycle per shell: forced |
| Entropy sigma A/eps^2 | S | equivalent (P5) | N (eta) | X local, N for S = A/4l^2 | s'(A) exists, nonzero |
| Split of eta into sigma, eps; cells | – | – | I | – | only eta enters (sigma cancels: record) |
| Silent interior | S | S | S | S | P4: not locked |
| Area depends on the state | N | N | N | N | fixed area: slope 0 (record) |
| Smooth below one mode | N in effect | N | N | N | P8: unequal prices, many modes |
| Clause J1, first order | S (any k>0) | S (common k) | N | N | m/e -> 1 |
| J1 second order, exact | X | X | X | X | below |
| Symmetric detailed balance | S | S | S | S | P2: tree, or o(e). D |
| Reversal-even classes | X | X | X | X | sum over pairs |
| Invertible, linear | X | X | X | X | P3 |
| H-slope | S (tau ≠ 0) | S (tau kappa common) | N | N | equivalent to the result (P6) |
| Identified transitions | N | N | N | N | below |
| H-frame, H-Hawking, H-spectrum | R | R | R | R | reasons for H-slope |
| Local boosts | R | R | R | R | not used on exact de Sitter for free fields (record T3); other horizons, interacting species: U |

## 5. Is something hidden in H-slope or "identified transitions"?
- **Boosts, H-frame:** no logical trace. One residue: e, omega and kappa must use **one clock**. Dropped, a gets the clock factor.
- **H-Hawking (ii):** its infrared content *is* H-slope (state selection). Dropping it from the list loses no content; dropping H-slope would.
- **"Identified" hides two things.** (a) *Same event*: counterexample: the detector's click is two classical steps; then a doubles. (b) *One function E(omega)*, differentiable at 0. (b) needn't be assumed: if ln R = -beta e and ln R = -tau omega hold for the same events, then e = (tau/beta) omega event by event.
- **Replacement:** equality of one observed number R per event; no identification of energies, states or generators. Or: if E = a omega with one a is given independently, one identified transition is enough.

## 6. Weakest energy clause

| Purpose | Needed |
|---|---|
| A scale | m(e)/e -> k > 0 |
| Universal | same k everywhere |
| Value, 1/4 | k = 1 |
| Finite-reservoir correction | the *known* second-order coefficient b, or b much smaller than 1/E_dS; b = 0 isn't necessary |
| Global linear spectrum to order 1/s_H | first order, tau fixed over the window, b e small |
| Exactly linear spectrum | exact clause **and** a running period (P9), or a compensating pair |
| Exact finite exchanges | exact clause, exact balance or tree, smooth count along the path |

## 7. Unresolved
J1 itself (nothing here supports it); H-slope for the actual law; FLRW; whether de Sitter and black holes share one limit; cells changing sides; whether a horizon's modes switch in order with unequal prices; stability in P4.
**Weak points for the critic:** P2 needs averaging with the kept measure *within* each class, at every step considered. P4 uses constant beta. P7 assumes limits exist. P8 is a model.
