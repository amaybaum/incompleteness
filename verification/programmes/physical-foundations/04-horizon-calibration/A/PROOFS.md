# A, PROOFS
Units c = G = 1. Restore: M -> GM/c^2, E = c^4 (length)/G, kappa (acceleration) = c^2|f'|/2, first law dE = c^2 kappa dA/(8 pi G). S = eta A, eta = sigma/eps^2. f = 1 - 2M/r - Lambda r^2/3, R^2 = 3/Lambda. Einstein's equations are used as given. Standard results; rederived here. "Check" = geom.py.

## P0. The five energies in GR.md
| | definition in GR (line) | observer/clock | zero | sign | conserved by | undefined |
|---|---|---|---|---|---|---|
| E1 argument of Omega_H | "shell energy ... of the horizon first law" (58); value c^4R/G (58) | none stated; kappa = cH (98) implies the clock of the central geodesic, xi^2 = -1 at r = 0 | R -> 0 for c^4R/G; "choice of energy zero" for the deep part (58) | rises with A | said to be the conserved shell | which variation; the clock |
| E2 total conserved energy | "conserved energy shell" (58) | none | none | – | asserted. In geometry: the Killing vector of one patch | construction; a global Killing vector for a finite comoving system |
| E3 probe energy e_i, Delta E | e_i (58), e_j - e_i (70), E(omega), E(0)=0 (74) | "accessible horizon probe" (62): no position. tau_K uses kappa on the Killing clock | E(0)=0 | e up, hidden share down | with E2 | same clock for e and omega; position; binding energy |
| E4 dE = c^2 kappa dA/(8 pi G) | 58, 98, 160 | clock of kappa | differential | + for growing A | – | that dE = minus the matter energy change, or a Lambda work term |
| E5 matter energy | M_B c^2 (472, 476); (C1) constraints (48) | rest energy | none | "reduction" (478), "delivered" (472) | matter conservation | amount beyond the horizon |

## P1. Single changes
On f(r_h; M, Lambda) = 0: f' dr = (2/r) dM + (r^2/3) dLambda. Cosmological horizon: f' = -2 kappa_c. Black hole: f' = +2 kappa_b. With dA = 8 pi r dr:
kappa_c dA_c/(8 pi) = -dM - (r^3/6) dLambda = -dM - V_c dLambda/(8 pi), V = 4 pi r^3/3.
kappa_b dA_b/(8 pi) = +dM + V_b dLambda/(8 pi).
No approximation in M. With rho = Lambda/(8 pi), P = -rho the last terms are -V_c d rho = V_c dP. Limits (Check): M = 0: kappa = 1/R. Lambda = 0: kappa = 1/(4M), dA/dM = 32 pi M. Control: "+dM" for the cosmological horizon leaves residue -2.

**(F)** dA_c = -8 pi dM/kappa. **(L)** dA_c = -V dLambda/kappa. **(O)** Another clock xi -> N xi at the same state: A, S fixed; kappa, energies -> N times. dE != 0 with dS = 0: no thermodynamic change. Another geodesic observer: another horizon of equal kappa and A in exact de Sitter.

## P2. E = R
M = 0: kappa dA/(8 pi) = (1/R)(8 pi R dR)/(8 pi) = dR. By P1 all of it is -V d rho, none is dM. rho V = R/2, P V = -R/2, TS = kappa A/(8 pi) = R/2. So R = U - PV = 2TS, U + PV = 0 (= M), and dR = -(dU + P dV) (dU = dR/2, P dV = -(3/2) dR). Control: dR = dU fails (1/2).

## P3. Slopes, second derivatives
beta = 8 pi eta/kappa = 8 pi eta R at M = 0; beta R = 2 s_H.
(L) S = 4 pi eta R^2: S' = beta, S'' = 8 pi eta = beta/R.
(F) M(r) = (r/2)(1 - r^2/R^2), S = 4 pi eta r^2. By the chain rule, with x = r/R: dS/dM = 8 pi eta R x/( (1-3x^2)/2 ) , at x = 1: -beta. d^2S/dM^2 = -32 pi eta (3x^2+1)/(3x^2-1)^3, at x = 1: -16 pi eta = -2 beta/R; negative for all 1/sqrt3 < x <= 1. Series by hand: r = R - M - 3M^2/(2R), A = 4 pi(R^2 - 2RM - 2M^2). Same.
Set E_H = E_0 - M. Then dS/dE_H = +beta, d^2S/dE_H^2 = -2 beta/R, and
P ~ exp[-beta e - beta e^2/R]. At e = 1/beta: -1/(beta R) = -2/(4 s_H). GR: +1/(4 s_H).
In terms of the actual kappa(M), dS/dE_H = 8 pi eta/kappa exactly.
GR's "1 - delta": s_H'((1-delta)E) = beta(1-delta) uses L. Under F, a deep energy q = delta R taken from the horizon gives beta(1 + 2 delta), kappa held at its M = 0 value.
(L with clock) dE_N = N dR, N = (R/k)^p: S' = beta/N; S'' = (1/N) d(8 pi eta R/N)/dR = (1-p) beta/(R N^2). p = 1 (observer at fixed proper distance, N ~ R): zero curvature, E ~ A. So L's curvature is a convention of how clocks at different R are compared.
(F with another clock) With M > 0 the static geodesic is at r_g = (3M/Lambda)^(1/3), f(r_g) = 1 - (9M^2 Lambda)^(1/3). Normalising there multiplies the slope by sqrt f(r_g) -> 1 as M -> 0, but its derivative in M diverges like M^(-1/3). Only the slope at M = 0 is robust.

## P4. Conserved E at fixed Lambda
By P1 with dLambda = 0, d[M + E_H(A)] = 0 identically if E_H := E_0 - (r_c/2)(1 - r_c^2/R^2). So M + E_H = E_0 for *all* solutions of the law. E_0 is a constant of the law, not a state variable. E_0 = R is allowed as a label, but E_H(A) = R - M(r_c) is not r_c: first derivatives in r_c agree (1), second derivatives are 3/R and 0. Hence s_H(E) = 4 pi eta E^2 is not the function whose argument falls by e_i. Range: 0 <= M <= R/(3 sqrt3), A from A_0 to A_0/3; E_H/E_0 from 1 to 0.808.
Combining changes: if both dM = e and V d rho = e, the slope is 2 beta. If only V d rho = e (M kept 0) one gets L's curvature; this needs Lambda to take up the probe's energy [A], and a probe without a field.

## P5. Position, parts, frame
Shell of proper mass m at rest at r_0, de Sitter inside, SdS outside. Junction condition [published]: sqrt f_in - sqrt f_out = m/r_0. Square: f_out = f_in - 2 m sqrt f_in/r_0 + m^2/r_0^2, and f_out = f_in - 2M/r_0. So **M = m sqrt f(r_0) - m^2/(2 r_0)**: Killing energy minus self-binding. By P3 s = s_0 - beta M - beta M^2/R. In m the second-order coefficient is (beta/R)[1/(2x) - 1 + x^2], x = r_0/R: positive on 0 < x < 1 (minimum 0.19 at x = 4^(-1/3)), equal to GR's 1/2 only at x = (sqrt3-1)/2 (and the excluded x = 1). Concentric shells: apply the step repeatedly; at first order M = sum m_i sqrt f(r_i). First-order addition for general matter: first law of a bifurcate Killing horizon [published].
Tolman: d s/d(local e) = -beta sqrt f. A frequency on the same clock scales equally, so tau_K/beta_E is unchanged. Near the horizon, proper distance l: sqrt f ~ l/R. The formula needs m << 2l (else self-binding wins).
Frame: ds^2 = -dt^2 + (dr - Hr dt)^2, u = d_t + Hr d_r, xi = d_t. E = -p.xi = -p.u + Hr p_r. For p = m u: E = m at every r. So a comoving body at r < R counts its full m, keeps it through the crossing, and A returns by +8 pi m/kappa when it has left.

## P6. Steps by an embedded observer (argued)
Vacuum outside the matter is SdS with one M (Birkhoff, published). Interior exchange keeps M, so r_c. Emission through the horizon lowers M by e, raises A_c by 8 pi e/kappa. Future event horizon: one-way, area non-decreasing classically (published area law). The reverse step therefore exists only as a comparison of initial data, or as horizon emission, which already is quantum. Uniform weights over the shell are then a posit, not a result of relaxation. A free body needs a time of at least order 1/H to leave (freely falling clock), unless it starts at the horizon. A ratio slope at omega -> 0 with tau_K omega = 2 pi omega/H of order one needs omega of order H.

## P7. The other side
Let the horizon neighbourhood be vacuum, spherical, Lambda common. Both sides have the same r_c. M = (r_c/2)(1 - Lambda r_c^2/3) is fixed by r_c. So M_L = M_R. If the other side closes off regularly at a centre with no matter, M_R = 0. Hence M_L != 0 requires a source there, or a black hole, or a slice that does not close (infinite flat slices: M is constant out to infinity). Killing energies: xi points to the past on the other side, so the matter sum is e - e = 0 with a single xi. This is the "constraint", with E = 0 and hidden share -e. It repeats the horizon term; adding both counts e twice.
Finite flat box (torus): xi = d_t - H x^i d_i is not periodic, so no global conserved E2 of this kind; only a patch balance with flux.
If the partner has k(e) states, slope = -beta + d ln k/de. So silence means |d ln k/de| << beta.

## P8. Two horizons
r_b, r_c roots: 2M = r_b r_c (r_b+r_c)/D, Lambda = 3/D, D = r_b^2 + r_b r_c + r_c^2.
kappa_b - kappa_c = (r_b+r_c)(r_c-r_b)^2/(2 r_b r_c D) > 0. Transfer dm at fixed Lambda from hole to beyond: dA_b = -8 pi dm/kappa_b, dA_c = +8 pi dm/kappa_c; sum > 0. In between, with the radiation still inside, only A_b has changed.
