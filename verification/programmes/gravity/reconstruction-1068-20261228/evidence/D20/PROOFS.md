# Proofs, direction 20 (one author, unreviewed; paper only)

**Hypotheses, continuous space, d >= 3 (d = 2 in section 4).**
- (H) *Packets are Hamiltonian bodies.* Kind a has a smooth rotation-symmetric wave law w_a(k), velocity v_a = grad w_a, not identically 0, and an action N > 0 that stays fixed. Encounters keep sum N w and sum N k. N may be any number, different for each packet and kind.
- (S) *Chain.* rho_t = div P, P_t = div T, T local. *Lone packet:* all of its source travels with it: int rho = N s_a(k), s_a smooth, a scalar, not identically 0; no medium holds a share of rho or P proportional to N. Interaction terms vanish at large separation; radiation is of higher order.
- (D) *Deflection.* For every pair of kinds along a connected graph, and all k1, k2 (open ranges, non-parallel), small deflections occur with transfer q in every direction with (v1-v2).q = 0.
Remark on (D): sum N w kept gives (v1-v2).q = 0. A central long-range force gives q along the impact vector, and that vector can point in every such direction. So the field's own attraction supplies (D), if it acts on every pair.

**1. What the chain says.** M = int rho and Pi = int P are kept, and d/dt int x rho = -Pi. So the centre of the source moves uniformly. Before and after an encounter: sum N s_a and sum N s_a v_a are kept. Only these totals are used. Symmetry of T isn't.

**2. Theorem.** Under H, S, D there are constants lam, mu, the same for all kinds, and e_a per kind, with
 s_a = lam w_a + e_a, s_a v_a = mu k.
*Proof.* N1 dk1 = q = -N2 dk2.
(i) *In-plane.* grad s_a is parallel to k, so to v_a: grad s_a = sig_a v_a (where v_a != 0). Keeping sum N s: (sig_a v_a - sig_b v_b).q = 0 for all q at right angles to v_a - v_b, so sig_a v_a - sig_b v_b is a multiple of v_a - v_b. v_a, v_b not parallel: sig_a(k1) = sig_b(k2). Vary k1 and k2 separately: one constant lam. Integrate.
(ii) *Out of plane.* s_a v_a = phi_a(|k|) k. Take q at right angles to both k1 and k2; it is allowed. The change of phi k along q is phi_a dk1. So (phi_a(k1) - phi_b(k2)) q = 0: one constant mu. QED

**Consequences.** (lam w_a + e_a) grad w_a = mu k.
- *lam != 0, mu != 0:* W_a := w_a + e_a/lam obeys W_a^2 = c^2k^2 + m_a^2, c^2 = mu/lam, **one c for all kinds**; s_a = lam W_a. (mu/lam < 0 would give W^2 = m^2 - |c^2|k^2: only a bounded range of k. It is excluded if one kind exists for all k, or if one kind has a sound-like law.)
- *lam = 0:* s_a = e_a, w_a = mu k^2/(2e_a) + const. **Newton:** source = inertial mass e_a/mu per action, constant.
- *mu = 0:* s_a v_a = 0: excluded where the source and the velocity are non-zero.
**Corollary (one wave decides).** If one kind in the graph has w = c|k| (or any law other than alpha k^2 + const), then lam != 0, and every kind has this c. *Proof.* lam = 0 gives e c = mu|k| for all k, so e = mu = 0, excluded. QED
If the tensor wave's own packets satisfy H, S, D, then c is its speed.

**3. The constant e_a, active and passive.**
- sum N e_a is kept in every process, because sum N s and sum N w are. So e is an additive charge. A kind that can be emitted singly has e = 0; pairs made from light have e_a + e_abar = 0.
- For a kept charge the zero of w is free: w_a -> w_a + (charge) changes no velocity and no encounter. So e_a isn't a second coupling: with W_a in place of w_a the source is lam W_a exactly. An independent charge b_a added to lam W_a would add b_a v_a to the flow, which isn't of the form mu k: excluded in the case lam != 0. This excludes a source of the kind "energy + baryon number".
- *Passive.* Take a static field made by the source at rest, linear. A packet at rest in it has force -N g_a grad psi, psi = G * rho. Kept sum N k for two resting packets: g_a s_b = g_b s_a, so g_a is proportional to s_a: felt = made. Moving packets need the velocity-dependent parts, not treated. If the coupling comes from an action term linear in the field, equality is automatic. Neither is implied by the chain alone.
- *Bodies.* H needs only total energy and momentum of a separated body with fixed inner state. Each inner state is a kind. So W^2 = c^2p^2 + m^2 with m including binding energy; the inside need not be known. If the inner state changes, treat it as conversion.

**4. d = 2 (only one direction of q).** Condition for s and for each component of the flow: g_a(k) - g_b(k') is parallel to v - v' for all pairs, g = gradient. With the cross product: v x g + v' x g' = v x g' + v' x g. Fix k'; differences of three choices of k' with velocities not on a line show that g is affine in v: g = Mv + z; likewise g' = M'v' + z'. The quadratic part v x Mv = 0 on an open set gives M = lam 1; the mixed part lam = lam', the rest z = z'. So the same theorem, with only pairs of unlike kinds. Rotation symmetry removes z and makes the flow matrix mu 1.

**5. Long-wave statement on a net.** Let two kinds have W^2 = c_a^2k^2 + m_a^2 up to relative order (ka)^2, a = cell. A transfer q changes the total flow by lam (c_1^2 - c_2^2) q + O((ka)^2) lam c^2 q. If the constraints keep the flow up to a fraction eta of lam c^2 q, then |c_1^2 - c_2^2|/c^2 <= eta + O((ka)^2). It says nothing about whether such constraints exist (C10 Q5: not exactly).

**6. Which hypothesis is relativity.** K = int x rho + t int P is kept. That is a boost quantity: Galilei's (lam = 0, rho = mass) or Einstein's (lam != 0, rho = energy). The chain alone is neutral between them. H alone is neutral too.

**7. Breaking it.**
- *(D) dropped.* Free kinds with any c_a: each has rho_a = energy, P_a, T_a. Exact chain, many speeds. d = 1: q(v1-v2) = 0 gives q = 0, no condition; kinds that pass through each other keep any speeds.
- *Only out-of-plane deflection:* s_a v_a = mu k, no more: s_a := mu k/|grad w_a| for any w_a.
- *Restricted outcomes:* contact gases with two top speeds (record 01; D15 P6).
- *Hamilton dropped:* kept E = A_a w, p = B_a k with r_a = B_a/A_a different per kind. Then v = r_a dE/dp and the top speed is c sqrt(r_a): speeds differ.
- *Medium.* A law with a responding clock field u; kind 1 sees g, kind 2 sees g + (1 - c_2^2)uu. Constraints are consistent and packets deflect. Momentum k and energy flow c_2^2 k of kind 2 differ; the difference must sit in the stress of u, which has terms linear in its disturbance because u is not zero in empty space. So a share proportional to N isn't carried by the packet: "no medium" in S fails (argued). If u is rigid, the constraints fail instead.
- *Two metrics without mutual action:* the graph is not connected. With mutual action and an empty state in which the two cones differ: that state marks rest, as with the medium (argued).
