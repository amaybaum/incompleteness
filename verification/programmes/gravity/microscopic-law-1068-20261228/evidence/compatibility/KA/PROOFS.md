# Proofs KA (critic of A). Paper unless marked "calc"; checked by nobody else. 2.4 of 25 s used.

## 1. Vector law: reworked, correct (V1)
At fixed x the map y -> x' is the reflection about z, so an involution; hence one-to-one. x'.z = y.z and M_mn = M_nm^T give E(x,x') = E(y,x). For A with M_nm A_m = A_n M_nm: x'.Az = -y.Az (as z.Az = 0), and moving M and A across gives Q_A(x,x') = Q_A(y,x). Cells with z = 0 add nothing to E or Q. All hypotheses are needed: M orthogonal/unitary (only for E >= 0), mutually adjoint, constant in time.

## 2. Matrices: A's Theorem 3 is right as a sentence, too strong as a headline
**2a. Energy plus ALL charges of one side, for every U(N).** Cell y in U(N), pair energy -Re tr(y^+ M x), links M unitary acting from the left. Put m = y z^+. Let Y be the Hermitian solution of m Y + Y m^+ = 1, D = Y^-1, and
 **x' = (D - m)(z^+)^-1.**
Defined when z, Y are invertible and no two eigenvalues of m satisfy a + conj(b) = 0 (all but a null set). Then
- *unitary:* write z = P V (P > 0, V unitary), so m = R P with R = y V^+ unitary, and x' is unitary exactly if (D - m) P^-2 (D - m^+) = 1. Expanding, this reads D P^-2 D = D P^-1 R^+ + R P^-1 D. Multiply by Y on both sides: P^-2 = P^-1 R^+ Y + Y R P^-1. Multiply by P on both sides: 1 = R^+ Y P + P Y R. Multiply by R on the left and R^+ on the right: 1 = Y m^+ + m Y. True.
- *left charges:* m' + m = D is Hermitian, so the anti-Hermitian part of y z^+ changes sign, which is the balance needed for all N^2 left charges, phase included (kept by the links as in 1).
- *energy:* D m Y + m^+ = D, so tr D = 2 Re tr m and Re tr m' = Re tr m.
- *one-to-one:* m' Y + Y m'^+ = 2 - 1 = 1, so m' leads back to m.
- commutes with left and right multiplication, so local left covariance holds.
- small waves: y = (1+i eta)V, z = 2d(1+i s)V, s the neighbours' mean: x' = (1 + i(2s - eta))V: N^2 real waves, no component lost, unbroken diagonal U(N). *But* diagonal charges need the right ones too, which fail; and x x^+ = 1 always, so no (3,2,1).
Calc: U(3), U(6), 10 ticks: E 3e-12, left 8e-13, reversal 6e-13; right charges change by 24 to 39 (control). U(2): Jacobian of y -> x' is 1 to 2e-10 in five draws, so Haar measure is probably kept (not proved). My sealed prediction ("no such partner") was wrong.

**2b. U(2) with both SU(2) charges.** y = e^{if}S, S in SU(2). Reflect y about the projection of z on the real 4-space e^{if} R SU(2). E and both su(2) charges exact, only the phase charge is lost and det x' = det y (the phase never moves). Calc: 2e-14, 3e-14; phase charge changes by 86.
**2c. Subgroup sweeps.** SU(N), palindromic sweep over SU(2) subgroups: one-to-one, E exact, both charges lost (calc SU(3): change 20; reversal after 3 ticks 9e-14), basis-dependent.
**2d. The no-go, repaired.** For SU(N) the charges are traceless, so balance holds only up to i c.1; A's proof skips this. Then T = A + i c/H (A real diagonal in the eigenbasis of H, simple spectrum), and conj(t_i) W_ij + conj(W_ji) t_j = 0 with its mirror equation forces |W_ij| = |W_ji| wherever t is nonzero: not generic for N >= 3. So: **both sides' su(N) charges plus E, balanced cell by cell: impossible for N >= 3 (same for SO(N), N >= 3); possible for SU(2), and for U(2) without the phase charge.**

## 3. Blocks (5,1)
Correct for: ONE unit vector in C^6 (one copy), trivial links, the same order in both chequerboard worlds. The direction of order doesn't matter (U(6) symmetry). Cube symmetry forces A_1 only if the cube is required to act on the components; the rule itself doesn't care.
**3a. Two worlds.** E couples (x even, y odd) and (x odd, y even) only. So E = 0 allows two independent directions e, e'. Generic residual U(4): blocks (4,1,1). Calc: e = 1, e' = 2 is static with E = 0. A's normal form "x = y = e" is an extra assumption.
**3b. Counterexample to "no (3,2,1)".** One unit vector in C^6 (x) C^6 = 6x6 matrices of norm 1 (allowed by A's own remark), trivial links. e = a P_T1 + b P_E + c P_A1 with 3a^2+2b^2+c^2 = 1 is calm (E = 0) and gives <phi phi^+> = diag(a^2 x3, b^2 x2, c^2). These e are *exactly* those invariant when the cube acts on both factors (Schur: 6 has three different parts). M is a multiple of 1, one matrix for all directions, so SM's H-hop and H-cust kinetic clause hold; stabiliser U(3)xU(2)xU(1). Three copies already suffice (rank 3: a = 0). No component of the 6 is lost; a wave is a 6x6 matrix, V (x) V*, on which the diagonal group acts by conjugation. Exact E and exact left and right U(6) charges, so diagonal ones too.
Calc (box 6, 200 ticks, noise 0.02): 0.2635; 0.2016, 0.2008, 0.2006; 0.0670, 0.0665 (target 0.2675; 0.2025; 0.0625). One copy: 0.994 and five below 0.002. Two earlier attempts failed because the order drifted in a small box.
*Not a selection:* a, b, c are free, a = b = c is equally calm (all points of the sphere are equivalent under O(72)), and copies (m > 1) contradict SM's single-copy clause.
**3c. Several vectors per cell.** Separate unit vectors in C^3, C^2, C^1: symmetry U(3)xU(2)xU(1) by hand; each order breaks its own block to (2,1),(1,1),(1). With an extra real component for each block the group stays whole, with free stiffnesses: possible, wholly put in by hand.
**3d. Uniform state.** With trivial links and Haar measure the six-vector law is symmetric under signed permutations (H-blind), so SM Prop. 4b's conclusion holds with SIX components (V1). Seven are needed only in the calm state.
**3e. SM's own rule** gives <phi phi^+> = multiple of 1 under counting measure; SM 4.4, Remark (selection): "The dynamical selection of (3,2,1) is open."

## 4. Dirac waves
Reworked: sin w = +-(1/d) sqrt(sum sin^2 k_j), slope 1/d; phase wave slope 1/sqrt(d). Links -i eta_j backward are adjoint to i eta_j forward since eta_j doesn't depend on n_j. The second speed is that of the extra order component; these links violate H-hop, so SM's Lemma 4a (one cone) isn't contradicted. "Bosons": the fields are commuting classical numbers; the law isn't quantised. SM's basic action is bosonic too (4.8.1), and its spin link is a hypothesis: no loss.

## 5. Memory
Reworked: x0 is uniform and independent of (x2,x3), so C = E e^{i(x4-2x2+x0)} must vanish without memory. Own program: d = 2: 0.0045(3), d = 3: 0.0029(4); linear 0.0002(3), -0.0002(4).
SM 4.1.2 says "Other updates, other initial laws and the rounded rule are not covered", and gives a linear reader with C4 (p a prime factor of q, one site and the 2d sites at distance p). So memory for some readers exists under the linear rule already.

## 6. GR and Main
Main 2.3: finite set, bijection, one hidden prior shared by all starts, T not a permutation. V2 and V3 with the uniform measure: yes. Gibbs state: visible and hidden part are correlated, so the theorem as stated doesn't apply. Main 1.2 allows structured preparations, but they aren't canonical.
GR: sigma is undetermined, sigma <= ln(states per mode); eps_lat = sqrt(6 sigma) l_p. For some 410 bits per cell, sigma may be up to 284, eps_lat up to about 41 l_p; SM's leading lattice correction 2 sigma/15 grows alike. GR 2.3 needs a conserved energy shell: V3 has one, V2 has none known, OI's rule only mod q. GR 3.1 counts one mode per crossing link with K = 6 and H-link; seven components, or a vector that reads all links, don't fit this reading. GR 3.2's lemma needs the uniform hidden prior.
