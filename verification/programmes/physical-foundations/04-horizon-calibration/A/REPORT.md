# A, REPORT: energies and variations
**Answer.** At first order the energies can be made to fit: a probe of conserved energy e shrinks the horizon by 8 pi G e/(c^2 kappa), at fixed Lambda, so the slope is +beta. But GR.md:58 takes its *function* s_H ~ E^2 from another change: E = c^4 R/G labels de Sitter spaces with different Lambda. For the probe the curvature is -2 beta/E, not +beta/E. The slope, hence hbar and the 1/4, is untouched. Conserved E and H-count need conditions GR does not name.

Units c = G = 1 below, beta = 8 pi eta/kappa, eta = sigma/eps^2, R = de Sitter radius, V = 4 pi r^3/3.

**1. Two first laws in one formula** (proved; exact in M). For the cosmological horizon
kappa dA/(8 pi) = **-dM** (F) **- V dLambda/(8 pi)** (L). Black hole: kappa dA_b/(8 pi) = +dM + V_b dLambda/(8 pi).

**2. What E = R/G is** (proved). Along M = 0, dE = kappa dA/8 pi = -V d rho_Lambda. Pure work (V dP), no matter part. E is twice the vacuum energy rho V = R/2 = TS. It labels a family; it is not an energy content.

**3. Slopes and curvatures at M = 0** (proved)
| change | slope dS/dE | second derivative | GR lines using it |
|---|---|---|---|
| F: probe, e leaves the hidden side | +beta | **-2 beta/E** | P(i) in 58, 70, 74; 478 |
| L: R changed, M = 0 | +beta | +beta/E | E = c^4R/G, s_H ~ E^2, +beta/E, delta_bath, "1 - delta" in 58; 446 |
| O: clock rescaled, same state | 0 (S fixed) | – | not stated |
| L, clock N ~ R^p | beta/N | (1-p) beta/(E N^2) | – |

Corrected marginal: exp[-beta e - beta e^2/E]. The correction at e = 1/beta is 2/(4 s_H) with minus sign, against GR's 1/(4 s_H). Both ~10^-123. The sign of L's curvature is a clock convention (p > 1 flips it).
Not a contradiction: GR never says Lambda is fixed. With dynamical Lambda [A] a reading survives. With a fixed supplied density (388), the curvature is wrong.

**4. At fixed Lambda the total E cannot be varied** (proved, spherical). Every solution obeys M + E_H(A) = const, with E_H = const - (r_c/2)(1 - r_c^2/R^2). So conserved E exists, but Lambda sets its value. Only the hidden share E - e varies; s_H' must mean the derivative in that share. E_H can fall by at most 19% of R/G (Nariai limit).

**5. Probe position** (proved, thin shell). The energy that counts is Killing energy on the central clock: M = m sqrt(f) - m^2/(2 r_0). The local slope is beta sqrt(f). If omega used another clock, hbar would be off by sqrt(f). Written in rest mass, the quadratic term is always positive (binding wins) but depends on r_0; it equals GR's only at r_0 = 0.366 R. Several parts add up at first order; binding m^2/r exceeds delta_bath by about R/(2r), still tiny.

**6. Frame** (proved kinematics). GR's comoving clock is not the Killing clock. Killing energy = comoving energy + H r p_r. They agree at the centre and for comoving bodies.

**7. Access** (argued from 1 and Birkhoff [published]). Moving energy between inside parts leaves M and A alone. Only energy crossing the horizon changes A. Classically it only leaves, so A grows. The upward transition (i gains e, A shrinks) has no classical one-system process. Counting only compares *members of a shell*. GR.md:70 also needs trajectories both ways. Crossing takes at least about 1/H, and slopes at tau_K omega ~ 1 need omega ~ H. So H-slope concerns Hubble-slow transitions, not laboratory ones.

**8. The other side** (proved, spherical, vacuum at the horizon). Both sides share r_c and Lambda, so the mass is the same: M_other = M. A closed slice needs a hidden partner (matter or hole) of equal energy; infinite flat slices do not. GR wants "finite" [X/P] and comoving flat [H-frame]; a finite flat box has no global Killing energy. So:
- E - e_i may be booked on the horizon *or* on partner matter, not both;
- H-count's "deep sector silent" then says: the partner's number of states does not grow with e_i. That is a condition, not a choice of zero.

**9. Energies left undefined** (full table: PROOFS P0). E1: clock, variation. E2: named, not constructed. E3: clock, position. E4: that dE = -dM under F. E5: GR.md:472 "delivered as heat to the boundary" has the opposite sign to 478's "reduction". Presence reduces A; delivery raises it.

## Consequences
| part | change needed | if F is used |
|---|---|---|
| 3.1, 3.2 hbar | slope only | unchanged |
| 4, 5 (1/4) | slope only | unchanged |
| 7.1, 7.2, 446 | L | stays L: not one system at fixed Lambda |
| 7.3 step 1 | F | Delta S = beta M (1 + M/E): holds; 472 needs rewording |
| A.4 | F at each horizon, one clock | hbar common, kappa cancels |
| A.6 | F | hole to horizon raises total area (kappa_b > kappa_c) |
| A.7 | F at the hole; mode count | untouched; outer area waits until radiation crosses |

**Weakest repair** [not adopted]. In 58 write "E_H = E_0 - M at fixed Lambda; s_H'' = -2 beta/E_dS", drop s_H ~ E^2 for the probe, fix the clock. Cost to the other results: none at first order.

**Weakest points.** 7 is argued. 8 is exact only in spherical symmetry. Einstein's equations are given.

Program: geom.py; three wrong-formula controls rejected.
