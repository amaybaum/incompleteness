# Proofs, direction 10. Cells Z^d, ticks; z = e^{-ik}; eigenvalue e^{-iw}; unreviewed.

**Class.** One tick F: translation-invariant, F(0)=0, one-to-one, F and its inverse of finite reach and differentiable at 0. U(k) = F'(0) is then a matrix of Laurent polynomials whose inverse is one too, so det U is a unit (constant times a power). All components sit at the same place of a cell. Symmetry g: U(gk) = V_g U(k) V_g^{-1}, V_g constant. Norm-keeping is only needed for real w. Kinds carry separate phase labels, so U is a block per kind.

## T1. Whole numbers from half-turns (d = 3, two components per kind)
Let V_x, V_y, V_z represent the three half-turns about the net axes on a spinor (V_iV_j = -V_jV_i, V_i^2 = 1). Then on axis j
  **U = a exp(-i m_j k_j V_j), m_j whole, |a| = 1; near k = 0: U = a(1 - i sum_j m_j k_j V_j + O(k^2)).**
*Proof.* A k on the x axis is fixed by the half-turn about x. So U commutes with V_x, which has eigenvalues +1 and -1 once each. U is diagonal there, with entries p+, p-, Laurent polynomials in z. p+p- = det U is a unit, so each is a unit: a+ z^{m+}, a- z^{m-}. The half-turn about y sends k to -k and exchanges the two: p-(z) = p+(1/z). So a- = a+, m- = -m+. The first derivative is linear in k, hence the sum. QED
*Consequences.* (i) Waiting is allowed; nothing is assumed about the steps. (ii) The cone is w^2 = sum m_j^2 k_j^2. It is round iff |m_1|=|m_2|=|m_3|, and c = |m| cells per tick. (iii) m_j is constant along any continuous change inside the class, small or large. (iv) Linearisation at the empty state: no interaction, however strong, changes c for weak waves in the quiet world. (v) m_1m_2m_3 != 0 with one cell per axis as reach leaves only c = 1. Example: A(k) = e^{-ik_xs_x}e^{-ik_ys_y}e^{-ik_zs_z}.

*General form.* If on a symmetry axis the light band is alone in its character of the stabiliser, its speed along the axis is a whole number of net steps of that axis per tick. If the character occurs n times, only the sum of n speeds is whole.

## T2. No round cone with the three-fold turn
**Let a two-component carrier of the class have the half-turns of T1 and the three-fold turn about (1,1,1) (the tetrahedral group on a spinor). Then c = 0.**
*Proof.* T1: U'(0) = -i a c sum k_jV_j, c whole. On k = q(1,1,1) U commutes with V_3, whose two eigenvalues differ. So U is diagonal, with entries units in e^{-iq}: w = m'q, m' whole. But w = c|k| = c sqrt3 q. So c sqrt3 = m', only possible for c = 0. QED
The same with a half-turn about (1,1,0): c sqrt2 whole. All step sets are covered.
*Relation to the critic's claim on D8 P2.* tr A/2 = cos cos cos - sin sin sin; its coefficients on the corners are (1 +- i)/8. The half-turns split the eight corners into two orbits of four, so P2's "equal trace coefficients" isn't available. A group that joins all eight corners (quarter-turns, or inversion or cell-wise tick reversal acting on the trace) makes them equal and excludes A. For the walk itself the *three-fold turn already* suffices for exclusion: tr A is invariant under it, A isn't covariant. A has: translations, three half-turns, and tick reversal joined with the half-turn about (1,0,-1). So A escapes, and "class empty" is right only for one orbit of steps under a group that joins them.

## T3. A partner frees the speed (any d, any number of components, any symmetry)
Let U(k) be any finite-reach norm-keeping carrier. Give it a partner of the same type, moving by -U^{-1}. X = exchange of the two. For an angle f:
  W = m (U + (-U^{-1})) m, m = exp(-i f X/2)  (+: direct sum).
**Then every wave of U with frequency w becomes a wave of W with sin w' = cos f sin w. So masslessness is exact, and c' = c cos f in every direction.**
*Proof.* m acts on the label only. On the eigenvector v of U(k), W is the 2x2 matrix m diag(e^{-iw}, -e^{iw}) m = m(cos w Z - i sin w)m. X and Z anticommute, so mZm = Z, m^2 = e^{-ifX}: W = cos w Z - i sin w cos f - sin w sin f X. det W = -1, trace = -2i sin w cos f. The eigenvalues are e^{-iw'} and -e^{iw'} with that w'. QED
*Kept.* Translations, all V_g + V_g, phase, finite reach (U^{-1} is a Laurent polynomial). Tick reversal Theta (antiunitary, Theta U Theta^{-1} = U^{-1}, also joined with a turn of the net): Theta + Theta sends the middle factor to its inverse and m to m^{-1}. Handedness of the light band: continuous in f. *Never waiting*: if the steps form a set O = -O without 0 and U^{-1} uses the same set, as for A, W never waits either. As f -> 0 the change is arbitrarily small. The partner is at frequency pi for k = 0, not light.
*Partners at any frequency.* Two waiting partners e^{+-i th}, joined with strength e: H = |0>(<+| + <-|) + h.c., m = exp(-ieH/2). The frequency stays 0 at k = 0 by the symmetry w -> -w, w' is an odd function of w, and dw'/dw = |(mu)_0|^2 for the fixed vector u, giving **c' = c / (1 + tan^2(e/sqrt2)/sin^2(th/2))**. Partners that move faster raise c instead.
So: with a free list of contents no symmetry of this kind protects a speed. With T1's fixed list it can't change at all. The repeated character is the exact dividing line between the two theorems.

## T4. Interaction on site shifts the speed in d = 3
World WEYL3: psi -> e^{-ig|chi|^2}psi, chi -> e^{-ig|psi|^2}chi, then A for both. White Gaussian noise, n per component, is stationary. G_t(x): kernel of A^t; |G|^2: sum over its four entries. Averaging to order g^2: equal times give (1-g^2n^2) and a phase e^{-2ign} per tick; two times tau apart give -g^2n^2|G_tau|^2 G_tau. (Reaction terms at this order are pure imaginary inside a real part and vanish.) On the x axis (sum over planes) with w_tau(x) = sum_{y,z}|G_tau|^2 <+|G_tau|+>:
  r(k,t) e^{ikt} = 1 - g^2n^2[ t + sum_tau (t-tau) sum_x w_tau(x) e^{ik(tau-x)} ],
  c_t - 1 = -(g n)^2 sum_tau (1-tau/t) D_tau, D_tau = -sum_x (tau-x) w_tau(x); D_1 = 0, D_2 = 7/16 (x,z), 13/32 (y).
At each fixed t >= 3 this is a finite sum, positive for all t <= 34 computed, so the shift is real for small g. Partial sums at tau = 34: 1.29 (x, z), 1.04 (y). The difference shows that the *round* shape isn't protected either: three-fold symmetry is missing (T2).
*Why d = 1 differs.* There an opposite mover is met once (critic K2's path theorem): G_tau has no overlap at tau >= 1. In d >= 2 a round cone spreads, and wave and noise content meet again. Opposite handedness doesn't help: |G_tau| for A^{-1} is |G_tau(-x)|, and the computed sums are the same.
Two kinds of couplings g_ab: c_a = 1 - K sum_b (g_ab n_b)^2: unequal.

## T5. Blindness to level and slope
Affine contents: s = u + sum v_j x_j. Call F *blind* if F(psi+s) = F(psi) + Ls for all psi and affine s, L linear.
**(a) Blind is equivalent to: in every state psi, the response F'(psi) to affine s is the same, Ls. (b) If F is blind and in the class of T1, then L is fixed by T1: in every state, at any coupling, any number of ticks, a slope along j drifts by exactly m_j cells per tick. So r(k,t) and its first derivative at k = 0 are the free ones, and c is whole.**
*Proof.* (a) => differentiate along s. <= integrate F'(psi+es)s = Ls over e from 0 to 1. (b) psi = 0 gives F(s) = Ls, so L = F'(0) on affine s; its action uses only U(0) and U'(0). Iterate: F^t is blind with L^t. QED (Finite reach makes F defined for growing s.)
Blind laws are closed under composition; the set is a symmetry class, not a fine adjustment.
*Example 1 (whole class).* psi, chi (labels q1, q2), scalar f (label q2-q1), D = net Laplacian: chi += -ig1 D(f D psi); psi += -ig2 D(f* D chi); f += -ig3 (Dpsi)^+(Dchi); in palindrome order; then A. Each line is a shear, so one-to-one with finite reach; phases kept; no linear mixing allowed by the labels. Not norm-keeping.
*Example 2 (stationary noise).* Pattern d = delta_{x+e} - 2delta_x + delta_{x-e}, amplitudes a = <d,psi>, b = <d,chi>. psi += d a(e^{-ig|b|^2}-1)/6, chi += d b(e^{-ig'|a|^2}-1)/6, for x in one of three colours, then the next colour and direction; then A. a, b keep their size, so one-to-one; norm and volume kept: white noise exactly stationary. Couplings unequal. Translations only by three cells, so T1 doesn't protect its linear part against period-three changes.
*Price.* Contents enter only by second differences. Weak long waves hardly push each other.
