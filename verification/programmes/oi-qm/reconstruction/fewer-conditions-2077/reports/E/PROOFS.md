# Notation
V = R^d (d>=2). J_A = turn generator, A in L2 (antisymmetric matrices). g = Lie algebra of the pair laws G (connected, contains the turns); k = turns of both cells, K their group. Readings = affine functionals on the pair body, counted modulo constants; X.f = rate of change of the reading f under law X. M0 = joint local readings = V1 + V2 + V1xV2 (three different, irreducible, non-trivial K-types; K leaves nothing in M0 fixed). E = the further numbers = what readings in M0 can turn into under G beyond M0. G compact, so there is an invariant state, and "conserved up to a constant" is "conserved".

# T-E1. One cell: energies that add
**Let phi: so(d) -> V be linear with A phi(A) = 0 for all A. Then phi = 0 unless d = 3, and for d = 3 phi(J_u) = lambda u.** No turn covariance and no injectivity are assumed.
Proof. A = x^y: phi(x^y) is perpendicular to x and y. d=2: so phi=0. d>=4: for independent x,y,z,t, A = z^t + x^y has kernel perpendicular to all four, so phi(z^t)+phi(x^y) is perpendicular to z; the first term is, hence phi(x^y).z = 0 for every z outside span(x,y); with the first line phi(x^y)=0. d=3: u x phi(u) = 0 for every u, linear, so phi(u) = lambda u. QED

# T-E2. Pair: additive contact energy readable by joint local readings
Hypotheses: ball cells, d>=2, all turns; G connected and compact, products and joint local readings (H1). **No C*, no H3, no parity of d.**
 (EO) there is a LINEAR map phi: g -> M0 with X.phi(X) = 0 for all X (energies add when motions run together, the energy is conserved and is found from joint local readings);
 (OWN) some law has an energy that isn't a sum of one-cell turning energies: phi(g) is not phi(k).
**Conclusion: d=3, there are no further numbers (E empty, C* and local tomography hold), and the pair is exactly the pair of complex quantum bits.**
Proof. Polarise: (P) X.phi(Y) + Y.phi(X) = 0.
1. phi on k. Write phi(J_A 1) = x(A) + l(A) + m(A) in V1+V2+V1xV2. J_A kills l(A); so A x(A)=0 and, contracted with any vector of V2, A m(A)=0. By T-E1 x=m=0 for d≠3, and for d=3 x(A)=lambda1 A, m(A)=A x m. Likewise for cell 2 (l', lambda2, m'). (P) for J_A 1, J_C 2: J_A l'(C) + J_C l(A) + [A x m'] x C + A x [C x m] = 0 in different types, so l=l'=0; choosing A=m' gives m=m'=0 (d=3).
   So phi|k = 0 (d≠3), or lambda1, lambda2 on the two cells (d=3): commutes with turns.
2. phi commutes with turns. For Z in k the map (Z*phi)(Y) = Z.phi(Y) - phi([Z,Y]) is again linear and conserved (derivative of a turned copy of phi) and vanishes on k. A conserved map psi vanishing on k has Z.psi(Y) = -Y.psi(Z) = 0 for all Z in k, so psi(Y) is K-invariant, so 0. Hence Z*phi=0.
3. If lambda_i = 0 for a cell i, (P) gives J_C.phi(Y)=0 for all its turns, so every phi(Y) lies in V_other only, and phi(g)=phi(k) (both zero: phi(g)=0). Contradiction to OWN. So lambda1, lambda2 ≠ 0 and **d=3**. phi(g) is a K-submodule containing V1+V2 and more, so phi(g)=M0.
4. phi(g) is invariant under all laws. For Z in k and X,Y in g (Lean `turns_cannot_see_defect`): Z.(X.phi(Y)) = Z.phi([X,Y]). [(X,Y turned by Z) = [Z,X].phi(Y) + X.phi([Z,Y]) = -Y.phi([Z,X]) + X.phi([Z,Y]); phi([Z,W]) = Z.phi(W) = -W.phi(Z); sum = Y.X.phi(Z) - X.Y.phi(Z) = -[X,Y].phi(Z) = Z.phi([X,Y]).] So D(X,Y) = X.phi(Y) - phi([X,Y]) is a K-invariant reading; it is antisymmetric by (P). Split g = k + p0 + N, N = ker phi, p0 = V1xV2 (K-stable). D=0 if one entry is in k (step 2 and P). On p0 x p0 D is a K-map from antisymmetric pairs to the trivial type; the only invariant bilinear form on an absolutely irreducible real type is symmetric, so D=0. For X in N: X.phi(Y) = -Y.phi(X) = 0. So every X in g maps phi(g)=M0 into itself.
5. G connected: joint local readings turn into joint local readings under every law. By definition E is empty. N does nothing visible, so N=0, dim g=15. C* holds emptily and p0 is a non-product law, so T18 applies with d=3: complex pair. QED
Bonus. In T18's normal form Y = alpha J_u x B_w + beta B_u x J_w, phi(Y)=mu uxw; (P) with single turns gives alpha lambda1 = beta lambda2 (= mu, signs by orientation). T18's second order gives |alpha|=|beta|. So **|lambda1|=|lambda2|: cells that can touch have the same energy per rate of turning (one common "hbar")**.

# T-E3. Any number of cells
N cells, G_N connected and compact; laws of a pair leave the rest alone, also given joint readings on the rest; product states and product readings; phi_N: g_N -> joint local readings, linear, conserved; the graph of pairs having a contact with its own energy is connected. **Then E is empty for N cells and the states are exactly the density matrices of N quantum bits.**
Proof. M0 = sum over non-empty S of V_S (product of the V_i, i in S), pairwise different real irreducible types. Single turns: phi(J_A i): components with i not in S: (P) with a turn of j in S gives J_C l_S(A)=0, so 0; components with i in S, |S|>=2: A x m_S(...) as before; contract (P) with A in slot i: |A|^2 C x_j m = 0, so m=0. So phi(J_A i)=lambda_i A, all lambda_i≠0 by the contacts. Steps 2 and 4 repeat word for word (different types have no invariant pairing, equal types a symmetric one). So phi(g) is a sum of V_S and G-invariant. Contact of (m,m+1) sends x_1..x_m to a reading with non-zero part x_1..x_{m-1} x (V_m x V_{m+1}); so all chains, then by the contact's part V_m x V_{m+1} -> V_m all S occur. phi(g)=M0, E empty. Renaming orientations so that all lambda_i>0 makes all pair contacts the standard sigma x sigma ones **together** (no frustrated triangle of orientations). They generate su(2^N) (check: 63 of 63 for N=3); it is transitive on unit vectors: orbit of products = all pure vector states, orbit of product readings = all rank-one projectors; the body contains and is contained in the density matrices. QED

# T-E4. No action without reaction (no C*, no finite number of pair numbers used)
First order: product state a x b, |a|=|b|=1, law Z. The velocity v(a,b) of A's readable vector is affine in a and in b, and a.v(a,b)=0 (a is on the sphere and both time directions are allowed). So v = (A0 + sum b_i A_i) a with antisymmetric matrices. action(Z) = (A_i), an element of L2 x V: how B's state decides A's turning. reaction(Z) in V x L2: how A's state decides B's turning.
 (AR) for EVERY law: action(Z)=0 <=> reaction(Z)=0. (ACT) some law has action ≠ 0.
**Turns available, AR and ACT => d=3.**
Proof. action, reaction: g -> K-modules commute with turns; equal kernels, so action(g) and reaction(g) are isomorphic non-zero K-modules, one inside L2 x V, the other inside V x L2. Under SO(d) of cell 1, L2 and V share an irreducible type only for d=3 (d=2: trivial against the plane; d=4: 3+3 against 4; d>=5: irreducible, d(d-1)/2 ≠ d). QED
"For every law" is needed: the real pair has Yxsigma_x + sigma_x x Y with both. Its law Y x sigma_x alone turns A by B's state while B notices nothing at first order; the reaction sits in the relation number YY.
AR doesn't give C*: qubits with private bits, E z1z2 = m ≠ 0, contact z1z2 sigma x sigma: action and reaction both m, every non-rest law visible at first order on products, C* false.

# T-E5. The reaction on the switch IS the energy
S any system with compact convex body and connected compact law group G_S; C a d-ball. A control law (axis w): a generator Z of C+S such that C=±w stays put (first order, any state s of S) and S then moves by X+ or X- in g_S. alpha(Z) = (X+ - X-)/2. For b ⟂ w C moves by R_Z(s) b, R_Z(s) in so(w^perp) (as in T-E4), affine in s; rho(Z) = R_Z mod constants.
 (SWITCH) every X in g_S is alpha(Z) for some control law; (AR') alpha(Z)=0 <=> rho(Z)=0.
**Then f_X = rho(alpha^-1 X) is a well-defined, linear, injective map from motions to readings of S, it respects all laws of S, and X conserves f_X.** So linear conserved energy is derived, additivity included.
Proof. Control laws form a linear space, stable under conjugation by G_S; alpha(hZh^-1)=h alpha(Z) h^-1, rho(hZh^-1)(s)=rho(Z)(h^-1 s). AR' makes f well defined, linear, injective, and f_{hXh^-1}(s)=f_X(h^-1 s). Put h=exp(tX): f_X(exp(-tX)s)=f_X(s) up to a constant that adds up in t and is bounded, so 0. QED
Corollaries. (a) C a disc: so(w^perp)=0, no reaction possible, so g_S=0. (b) S a ball: T-E1 gives d=3. (c) S a pair with a law that isn't a product of turns, and **the reaction of the pair on the switch depends only on joint local readings**: f gives EO and OWN (f injective, g≠k, phi(k)≠phi(g)), so T-E2: complex pair, no further numbers.
Without the bold clause in (c): full quantum bits with private signs and all contacts, controller sigma_w x H: SWITCH and AR' hold, f = <z1z2 sigma x sigma> is a further number, C* fails.

# Map W / one / S
| world | W | exactly one | S (into joint local readings) |
|---|---|---|---|
| cell d even | no | no | no |
| cell d=5,7,.. | yes | no | no (even without covariance) |
| cell d=3 | yes | yes | yes, one scale |
| real pair | yes (round 1) | no | no; also not with YY added (dimension 0) |
| complex pair | yes | no | yes, dimension 1 |
| pair, hidden sign | yes | no | no; yes if further numbers count as readings (dimension 2) |
"Exactly one" is a one-cell notion only.
d=5 world, explicit: cell = C^4 read only by five anticommuting gamma_i (vector fills the 5-ball, turns Spin(5)), contact exp(-it i g1g2 x g3) and all it generates with the turns. H1, H3, W hold; C*, S, AR fail (action 2 terms, visible reaction 0). Every odd d alike.
Counts for d=5: the generated algebra has 120 directions (check.py, part 5), closed and made of g_ig_j x 1, 1 x g_ig_j, g_ig_j x g_k, g_k x g_ig_j (10+10+50+50): so(16) acting on R^16. The readings reached from joint local ones lie in the symmetric traceless matrices, 135 = 5+5+25 (joint local) + 100 (g_ig_j x g_kl, further numbers, turned by single turns). Generators are antisymmetric, so none is a reading: this is the quaternionic pair.
