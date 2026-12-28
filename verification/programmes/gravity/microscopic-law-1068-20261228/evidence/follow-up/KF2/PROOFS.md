# KF2: rework of F2 (paper, one author, not itself criticised)
Notation as in F2.

## 1. Theorem 1, reworked: correct
- *Symmetry.* On a torus F keeps U, so the one-cell tilted product measure is invariant. S_ac(x,-t) = S_ca(-x,t) and u_{t+1}-u_t = -D.J give, from the first moments at t = 1 and t = -1, <<J_ia;u_c>> = <<J_ic;u_a>>. The first moments at t = 0 cancel (antisymmetric), so this step doesn't need one-cell densities. d Jbar/db_c = <<J;u_c>>.
- *Rest.* With Jbar = A grad P + const (all b, by analyticity), eta_c(A_i eta)_a = eta_a(A_i eta)_c on the support of P^. So eta is a joint real eigenvector. Localised structure theorem: (zeta.eta)^m P^ = 0. |P| <= C|b| gives P affine along zeta, one-cell variance 0, zeta = 0.
- *Short check for (e,p).* Symmetry gives P_ij = c^2 delta_ij P_ee and, for d >= 2, P_ek = 0. Then d_e P_jj = 0, so P_eee = 0, and P_ee doesn't depend on p. P is quadratic, against |P| <= C|b|.
- *Hydrodynamics?* Not assumed. The theorem is about the static response matrices A_i. The sentence "every mode has w = k.v" needs a link to real waves. (W_p) supplies it: F2's step 1 gives P_u(a.m.J) = c a.u, i.e. a A(m) = c a. So: **a law with (W_p), p > 2, one-cell densities and the same c != 0 for an open set of directions, d >= 2, has a mean flux that is not linear near the even count.** c = 0 must be excluded.
- *What is used:* bounded densities. For real numbers with bell-shaped weights P is quadratic and the wave rule exists; the theorem fails there, as it should.
- *Densities over several cells:* the gap is real. A pressure exactly quadratic near 0 that changes form at a phase transition is a known shape (Gross-Witten model, a large-N limit; from memory, to be checked). That isn't a finite-valued lattice example.

## 2. Theorem 2: correct, and 17/7 can be replaced by 2
**Step 4 reworked.** h = U^{-s}J'. T_s^{ab}(y) = <<h; u_a(0)u_b(y)>>. Independence gives T_s(y) = 0 for |y| > C(s+1). The Gram matrix of the products is banded, so sum|T_s|^2 <= C||J'||_0^2. sum_y T_s = E[h U_a U_b] = E[J' U_a U_b], because U_a U_b is kept. T^{ba}(y) = T^{ab}(-y), so the part symmetric in a, b is even. Error kappa^2 s^{2+d/2}. All confirmed. (Sign: with F2's convention the free factor is e^{+iwN}; harmless.)

**Origin of 17/7.** Step 4 needs theta < 4/(d+4) = 4/7; step 5 needs theta + min(1,(p-theta)/2) > 3/2. So 17/7 = 3 - 4/7. It comes only from stopping the expansion in kappa at second order.

**Improvement.** Fix n. Choose different lambda_1..lambda_n > 0 and real c_j with sum c_j = 1, sum c_j lambda_j^{2i} = 0 for i = 1..n-1 (Vandermonde). Let |gamma_j(k)|^2 = lambda_j^{-d}|gamma(k/lambda_j)|^2, phi_j as in step 2, q = sum c_j(|phi_j|^2 - mean). Since a(k) is constant along rays,
 <<J';U^s q>> = int |gamma(k)|^2 sum_j c_j M_s(kappa lambda_j k) dk/(2pi)^d, M_s(k) = a_a a_b sum_y cos(k.y) T_s^{ab}(y).
Expansion along each ray: orders 2..2n-2 cancel. Remainder <= C_n kappa^{2n} sum_y |y|^{2n}|T_s(y)| <= C_n kappa^{2n} s^{2n+d/2}. It vanishes for theta < 2n/(2n+d/2). As n grows, **every theta < 1 is allowed**. Step 3 is linear in q and stays valid (N < 1/kappa).
Step 5 for d = 3, theta = 1-eta: need 1-eta+(p-1+eta)/2 > 3/2, i.e. p > 2+eta (and 2-eta > 3/2 when the minimum is 1). Hence:

**Theorem 2'.** d = 2 or 3. Under (W_p) for ANY p > 2: B_m(a(m'),a(m')) = 0 for all m, m' in M. QED
For d >= 4 the method still fails (theta > d/2 - 1 >= 1 needed).

**What is needed of (W_p).** (a) The same constant C for every fixed t as kappa -> 0: gives V bounded and G. (b) The bound for 0 <= t <= kappa^{-theta} with one theta < 1. So less than one period is used in (b). For p >= 2+theta the loss term is hidden under the allowed static error kappa^2. **So the theorem can't tell p = 3.6 from no loss at all.**
Also needed: uniform product measure; u local (not one-cell) for B = 0; an open cone, so exact diagonals of S3's gas are no contradiction. Error allowance kappa^2, not kappa: an O(kappa) error isn't covered.

**Counterexample test.** S3's wall model (D3; d = 1, where the proof also runs), with R and L filled with probability other than 1/2: loss-free (c = 0) with unbounded G. Its mean current is 0 for every b by reflection, so B = 0, as demanded. No counterexample found.

**Corollary 2 by hand.** With f = m.phi_3 - cP_3, a = (c,m), a' = (c,m'), mu = m.m':
 a.grad f(a') = 2c^2(C-B)mu + 2D mu^2 + 3E sum m_i^2 m'_i^2 + [c^2(C-B) + D - 3c^4 A].
The four functions are independent on open sets for d = 2, 3. So C = B, D = E = 0, A = 0. Null form confirmed. D = 0 forbids the usual transport of momentum by the flow; most ordinary sound fails there.

## 3. Weights (3a): correct for the streaming family
W even; phi_i = W(b_e+b_i) - W(b_e-b_i). Exact cumulants (own program): 1,4,1: k3..k5 = 0, k6 = -2/9. Second example: k3..k7 = 0, k8 = -6.
**Price.** With M different values, derivatives 2..R can vanish only if R <= 2M-2. *Proof:* otherwise moments up to 2M agree with the bell curve, but the product of (n-n_i)^2 has mean 0 on the values and > 0 for the bell curve. (1,4,1 is optimal.) So finite capacity fixes the last removable order.

## 4. Second moments
4a: sum|x|^2 e - 2t sum x.p + t^2 sum e = sum|x-vt|^2, exactly kept: checked. It doesn't force the traceless stress to be harmless; "doesn't remove the loss" for a given gas is ordinary expectation, not proved.
4b: reworked, correct. Third-order divisibility holds because one-cell products at different places are independent. Boundary and h terms are O(1/R). The mean-flux step needs a flux averaged over reflections. One-to-one isn't needed. It is close to S3's Theorem C (sum of stress = c^2 e + bounded time difference), so not a new barrier. It excludes a *sufficient* mechanism for k^4, with *local* h; it isn't necessary for small loss.

## 5. The three-wave heuristic
**Phase count.** Free waves: F ~ T^{-(d-1)/2} confirmed with another method (-0.500, -1.000).
**Missed slope explained.** Bend, d = 2: waves with k < T^{-1/3} stay in phase within an angle (kT)^{-1/2}: int k^3 (kT)^{-1/2} dk = T^{-5/3}. Mine: -1.55, -1.61, -1.64, -1.65 for growing T up to 10^7. So the right value is -5/3. This is also what F2's own V ~ t^{1/3} = t^2 F implies: the sealed "-2" contradicted F2's formula, not the physics. In d = 3 the term is T^{-8/3}, hidden under T^{-2}; -2 is right.
**What "5" means.** It comes from requiring int |B_3|^2/(Omega^2+Gamma^2) to be finite at small k: k^{2d-1}·k^{-1}·k^{-p}, so p < 5 for d = 3. This is what test functions can exclude. It is not what is allowed. If products decay like independent waves (the usual closure), then V/t -> int |B_n|^2 2 Gamma/(Omega^2+Gamma^2) > 0, dominated by SHORT waves. For free waves in d = 3 F2's own F ~ 1/T gives V ~ t for a fixed band of k. That is ordinary k^2 loss for every p. Boundedness then needs exact cancellations.
**"None" for downward bend is too favourable.** (i) Transverse momentum modes have frequency 0 and always exist with (e,p), d >= 2: wave + wave + transverse mode is in phase on a surface of codimension 1; test functions again give min(p, p_transverse) < 5 if that coupling is non-zero. (ii) With u -> -u symmetry the next order is five waves (3 in, 2 out), in phase on a surface for any dispersion. All heuristic.
