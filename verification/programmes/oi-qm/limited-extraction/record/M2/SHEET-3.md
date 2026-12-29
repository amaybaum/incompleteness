# M2 sheet 3 (task 2, before programs)
Paper so far: M1's chain between bond changes = 2N numbers on a ring, only rotating (l_i=z_{i+1}-y_i-a, -m_i, w_1, w_N). Suggests a rule with a cap.
NEW RULE "R": each particle carries two bounded vectors rho (goes to the front neighbour) and lam (goes to the back neighbour), |components|<=c; step w=rho+lam;
 free ends reflect; bond i->j legal only if z_j-z_i = a+lam_i-rho_j. Energy sum(rho^2+lam^2)+heat-D per bond, D=3. Contact at one site swaps sums; bond flip at frozen z via heat.
Expected: one-to-one, exact E,P, bond stretch <=2c always, speed <=2c always, E>=P^2/2N-(N-1)D, hit p=1,2 (speed 2,4) never breaks, p>=3 breaks for N>=3, N=2 never (weakness).
Refuted by: any mismatch of inverse, energy, momentum, bond condition, cap.
Controls: bond condition ignored in contact -> must violate; flip without heat -> energy wrong; D=0 -> falls apart.
M1's rule, own code from the text: inverse on crowds with chains, loops, double occupation; energy; expected to hold. Speed-3 particle can step over a cold pair (spacing 5): expected 1 of 3 phases.
 Repeated weak pushes: stretch grows beyond any fixed number / body breaks although each push is weak: expected yes.
