# Proofs, check 4
**1. Paths.** Test wave at (x,t). It meets, as a right mover, the left-moving noise line v=x+t; as a left mover, the right-moving line u=x-t. A right move gives v+2, u+0; a left move v+0, u-2. Phase before turn: the component at the phase step equals the direction of the preceding move, so between two R-phase steps v has grown. Phase after turn: the component equals the direction of the following move; same conclusion. So all lines met are distinct; for independent equally distributed intensities each tick gives one factor f=<exp(-ig I)>, the same on every path iff f_R=f_L. Response = f^t x free response. All 1,024 paths of 9 ticks listed in both orders: no repeat.

**2. Eight corner steps, two components.** Hypotheses: U(k) unitary, det U=1, steps (+-1,+-1,+-1), half trace = al ccc + be sss.
U = sum_e q_e f_e(k), e in {c,s}^3, f_e = product of cosines/sines, q_e real quaternions. |U|^2=1 for all k. In each variable cos^2, sin^2, cos sin are independent and 1=cos^2+sin^2. So: |q_e|=1; q_e.q_e'=0 if e,e' differ in one place; if in two places, q_e.q_e' plus the product of the other pair = 0.
q_ccc=al+v; one sine: u_1,u_2,u_3; two sines: w_i (sines everywhere except place i); q_sss=be+v'. u_i, w_i are pure vectors by the trace hypothesis. Orthogonality: v.u_i=0; w_i.u_j=0 (j != i); w_i.v'=0.
Two places: v.w_3+u_1.u_2=0 and cyclic; u_1.v'+w_2.w_3=0 and cyclic.
*al != 0, v != 0.* If u_1,u_2 aren't parallel, w_3=+-v/|v|. If they are, |u_1.u_2|=1=|v.w_3|, so |v|=1, al=0: excluded. So all pairs are non-parallel and all w_i=+-v/|v|. Then |u_i.v'|=1, |v'|<=1: every u_i is parallel to v': contradiction.
*v=0 (al=+-1).* u_i orthonormal, w_i=+-u_i, w_i.w_j=0, so u_i.v'=0, v'=0, be=+-1: the two Weyl walks up to an on-site rotation and sign.
*al=0* remains. Numerical search for any be: misfit 3e-11 (al=0), 0.14 (0.5), 0.49 (0.9), 3e-13 (1). QED

**3. Four components.** A Weyl, X=A+A^dagger (direct sum), tau_1 X tau_1 = X^dagger, X+X^dagger=2a, a=ccc-sss. U=exp(i mu tau_1)X: U+U^dagger = 2a cos mu + i sin mu (tau_1 X - X^dagger tau_1) = 2a cos mu. So cos w = a cos mu, twofold; w^2 = mu^2 + mu cot mu (k^2 + 2 k1k2k3) + O(k^4). Along (111): k1k2k3 = k^3/(3 sqrt3); relative error of c^2 is 2k/(3 sqrt3), of c k/(3 sqrt3). A and A^dagger both use corner steps only: it never waits.

**4. Heating scatter.** E'-E=sum eps(x'-y). For independent residues <eps^2>=2/27=:q, mean of eps x'_lin zero. x'_lin-y has mean square 4 sin^2 w A^2/2 = 2 e for a wave with e=A^2 sin^2 w, and likewise for each wave of the heat. Variance of the error over V cells, t ticks: 2qV(e_w t + e_0 t + q t^2/2). For V=lam^3, t=sqrt3 lam, sin w = 2pi/(sqrt3 lam): sqrt(2q t/(V e_w)) = 0.1397/A. General d: sqrt(t/V)/w ~ lam^((3-d)/2).
Exact plane waves: the state depends on k.x only and stays so; lam^2 copies of each residue: scatter times about lam.
