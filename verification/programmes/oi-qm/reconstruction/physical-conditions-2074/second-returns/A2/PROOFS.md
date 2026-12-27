Units hbar=1. O = symplectic form matrix on n cells (2n coordinates). Bystander: n further cells, never touched by the law. s = orthogonal reflection with s O s^T = -O (p -> -p). "f keeps K" always means: f applied to the cells, identity on the bystander, maps every state of K to a state of K. f is an arbitrary map: no continuity, one-to-one-ness, area preservation or linearity assumed unless stated.

# P1. Cells Z_d x Z_d, d prime
K = mixtures of uniform distributions on cosets of Lagrangian subgroups (at most one of two non-commuting linear readings known). If f keeps K, f is affine symplectic.
Proof. Uniform distribution on {(u,su)} is in K. Its image is uniform on {(f(u),su)}, which has d^{2n} points. Any mixture component is uniform on a coset with d^{2n} points inside this set, hence equals it. So the graph of f(s^{-1}.) is a Lagrangian coset: f affine, f(u)=Au+b, and w(Au,Av)+w(su,sv)=0, i.e. w(Au,Av)=w(u,v). QED (Lean graph_affine: "graph is a coset => affine". Count: d=2: 24 maps, d=3: 216, as predicted.)

# P2. Continuous cells, covariance restriction
K_cov = all distributions with covariance V satisfying V + iO/2 >= 0. If f keeps K_cov, f is affine symplectic.
Proof. Take u_0,...,u_{2n} affinely independent, uniform weights, covariance M. State: u uniform on the u_i, u' = s u + xi, xi Gaussian with covariance eta*1. In coordinates (u,xi) the commutator is [u,u]=O, [u,xi]=-O s^T, [xi,xi]=0, so the state is in K_cov if M >= 1/2 + 1/(4 eta). Let A be the affine-interpolation matrix: f(u_i)=A u_i+b exactly. The combination f(u) - A s^{-1}u' - b = -A s^{-1} xi has covariance eta A A^T and commutator O - A O A^T. So
 (1) eta A A^T + (i/2)(O - A O A^T) >= 0.
A^T c=0 would give c^* (iO) c >= 0 together with a zero diagonal entry, hence Oc=0, c=0: A is invertible, and A^{-1} O A^{-T} = O + E, |E| <= 2 eta. Inverting, A^T O A = O + O(eta). Now let the u_i for i>=1 be u_i=R e_i (and also permuted/shifted choices), u_0=u bounded, eta ~ R^{-2}. For all i,j: w(f(u_i)-f(u), f(u_j)-f(u)) = w(u_i-u,u_j-u) + O(1). Subtract the same for another bounded point v: w(f(u)-f(v), f(u_i)-f(u_j)) = w(u-v,u_i-u_j)+O(1). Divide by R: with L_ij=(f(u_i)-f(u_j))/R, w(f(u)-f(v),L_ij) -> w(u-v,e_i-e_j). Including further far points -R e_i gives 2n independent directions. The vectors f(u)-f(v) span (otherwise A singular for some simplex), so the L_ij converge to independent limits, and u -> f(u)-f(v) is linear. Then (1) with eta->0 gives A O A^T = O. QED

# P3. Continuous cells, Gaussian-mixture restriction
K_G = all (also continuous) mixtures of Gaussians with V+iO/2>=0. If Borel f keeps K_G, f equals an affine symplectic map almost everywhere.
Proof outline (complete up to routine estimates). Input: Gaussian pair u, u'=su+small(r), spread ->infinity as r->infinity. Condition on u' in a fixed ball B. By translation continuity in measure, f(u) is within d of f(s^{-1}u') except with small probability. Decompose the output in Gaussian components l; within l, f(u)=A_l u'+b_l+residual of covariance S_l. A Gaussian residual concentrated in a d-ball has S_l=O(d^2) for most l. The commutator of the residual is O - A_l' O A_l'^T (A_l'=A_l s), bounded by 2 tr S_l -> 0: A_l' is asymptotically symplectic. The uncertainty relation of residual and u' forces the spread of u' along an expanded direction (factor L) to be at least of order 1/(L sqrt S_l); f then varies by 1/sqrt S_l unless the spread exceeds B. As f is bounded on most of B, the spread exceeds B and L is bounded. So on B, f is a limit in measure of affine symplectic maps, for every B. QED

# P4. Laws with noise
u -> Tu + xi, cov N, xi independent. Keeps K_cov (and K_G if xi Gaussian) <=> N + (i/2)(O - T O T^T) >= 0.
<=: new V + i/2 (O+O') = (T+1)(V+i/2(O+O'))(T+1)^T + [N + (i/2)(O - TOT^T)] on the first factor, both >= 0. =>: Gaussian pair, residual covariance N + eta T T^T, commutator O - TOT^T; eta->0. QED. One cell: sqrt(det N) >= |1-det T|/2. Total erasure T=0 needs vacuum noise 1/2; exact reset is excluded.
General random law, mean m(u), covariance C(u): the same computation gives for every simplex with M>=1/2+1/(4eta), Cbar=average of C over vertices:
 (2) Cbar + eta A A^T + (i/2)(O - A O A^T) >= 0.  One cell: |1-det A| <= 2 sqrt det(Cbar+eta A A^T), det A = ratio of signed triangle areas.

# P5. Robustness (one cell)
C(u) <= eps*1 everywhere. Choose three far points v_i at distance R=eps^{-1/2}, near-equilateral, and undo the affine map that interpolates m at them (det = 1+O(eps); the noise bound eps refers to this frame). Triangles (u,v_i,v_j), |u|<=1, are admissible with eta ~ 1/R^2 = eps. Put d=|m(u)-u|. For two independent pairs, w(m(u)-u, v_i-v_j) = area error, of size R^2|det A-1|, and |A| <= const(1+d/R). By (2) d/R <= const*eps*(1+d/R), so d <= const*sqrt(eps). So: noise eps => law affine up to O(sqrt eps) on bounded regions. QED

# P6. What the proof really uses: three counterexamples
(a) Density restriction rho <= const, or an entropy lower bound: kept, bystanders included, by EVERY volume-preserving map, linear or not.
(b) Gaussian states in, only covariances tested once: p -> p + grad G(x) never violates V+iO/2>=0, bystander included. For a Gaussian (non-negative) Wigner function the second moments after the classical shear equal the symmetrised quantum ones after exp(iG(x)), since the symmetrised products of x, p_j+G_j(x) and bystander coordinates have exactly the classical products as symbols. A real quantum state obeys the relation. So a nonlinear area-preserving law can pass one round of tests.
(c) One cell without bystander, mixtures of pure Gaussians in, covariance out: every area-preserving map passes. A pure Gaussian is its own symmetric decreasing rearrangement, so tr V >= 1 after any area-preserving map; apply this after every affine area-preserving map: det V >= 1/4; mixing only increases V.
But p->p+x^2 fails for K_cov at once: points (-3,-9),(0,0),(3,-9): det cov 108 -> 0. Repeated use of one cubic-type shear with affine symplectic maps should break (b) (squeezing most of a ball into a thin cylinder, Katok-type): argued, not proved.

# P7. Hidden relation without swap, flips or a reversible law
Four-state cells, y=xp (signs). Hypotheses:
 H1 span of readable functions contains 1,x_i,p_i, products over different cells, and y_i y_j (comparison of two relations); readings may be arbitrarily unsharp (non-zero weight is enough for the span).
 H2 span of attainable device states contains the dual ones: x known, p known, pairs with y_i y_j known (non-zero bias enough).
 H3 y_i is hidden, whichever cell carries it.
Then readable span V equals V_n = span{chi_v: q(v)=0}. V contains V_n by H1. If h in V has a component h_U in U_n, each character in it has an odd number of y's; let i carry one: chi = y_i ⊗ w, q(w)=0; H2 states separate the w's, so h minus its V_n part shows y_i. Contradiction. So T5 Steps 4-5 of the first report apply (they use V_n only): T allowed <=> T*V_n in V_n and T*U_n in U_n; deterministic => bijective, affine, q-preserving. QED
Unsharp: in the cell, hiding from {1,x,p} forces D proportional to y, D=k*y. By the relation bound a+b>1 gives k>=a+b-1>0. So the whole range 1<a+b<=2 is covered.
Nearly hidden: with the reversible group available, a forbidden deterministic law on n cells yields a sign-valued record on n+1 cells (one use) whose correlation with C is a non-zero multiple of 2^{-(n+1)}. So c <= eps < 2^{-(n+1)} implies the law is exactly allowed: hiding has a gap.

# P8. Which hypothesis is needed
Keep swap, flips, exchange of cells and joint reading; drop the comparison y1y2; add the law (x1,p1,x2,p2)->(x1 AND x2,0,0,0) and full resets. Span{1,x,p}^{⊗n} is preserved, so y stays hidden at any size with a=b=1. The law interacts, is many-to-one and not affine. (Lean and_keeps_hidden; search: c=0.) So "reversible interaction" cannot be weakened to "interaction". What carries the theorem is y1y2 in V: two relations each hidden, their agreement readable. (Check with CNOT + AND on two cells only: c=0, the conflict needs a third cell; CNOT + reset: c=1.)

# P9. Source: no-go
Let pi be any map from world states to "accessible states" such that every attainable record is a (random) function of pi(world state before the choice). Then a+b <= 1 + c_pi, c_pi = advantage about C from pi. If C is hidden because pi carries nothing about it, a+b<=1. Proof: relation bound applied to pi(world). In particular: a globally symmetric law with symmetric records and a start in which the symmetry g exchanges the C=0 and C=1 mixtures hides C for all devices, but pi = orbit map, c_pi=0, so a+b<=1. The same holds for superselection acting on states, conserved charges, inaccessible cells, noise that erases D. QED (Lean accessible_bound, pointwise.)
