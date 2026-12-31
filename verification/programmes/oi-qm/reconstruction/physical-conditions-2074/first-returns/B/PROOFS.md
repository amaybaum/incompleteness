# PROOFS (lane B)
Notation. A carrier has hidden state a in the sphere S=S^{d-1} (d=3 unless said). "Data" of a pair = the numbers E[1,a_i]x[1,b_j]; joint readings are linear in them. V = span of {1,a_i}x{1,b_j}. SEP = convex hull of data of pairs (a,b).
Standing assumptions: (A1) a reading of A is affine in a, likewise B; (A2) joint readings factorise given (a,b); (A3) **joint affinity**: the law maps V into V (equivalently: preparations nobody could tell apart before stay so for all later joint readings). No reversibility, no microscopic linearity, no finiteness is assumed.

## T1. Deterministic laws, any d>=2, not assumed bijective
Let (a,b)->(F,G) satisfy A3. Then F is one of: constant, Oa, Ob (O orthogonal), or a unit-length bilinear product mu(a,b), and mu exists only for d=2,4,8. The same list holds for G. F and G cannot both depend on a, nor both on b. So for d=3 only constants, local maps and the exchange remain; and for no d>=2 is there an interacting bijection.
Proof. (1) F_i is in V, so for fixed b F=M(b)a+c(b), M,c affine in b. |Ma+c|=1 for all unit a: the odd part gives M^T c=0, the even part M^T M=(1-|c|^2)I. So M=0, or M is invertible, hence c=0 and M orthogonal. |M(b)|^2 is in {0,d} and continuous on the connected S, so one case holds for all b.
(2) M=0 for all b: F depends on b only, and by (1) is constant or Ob. (3) M(b) orthogonal for all b: c(b)=0 for all b. Repeat (1) in b: either F does not depend on b (F=Oa) or F has no term in a alone or constant: F bilinear, |F(a,b)|=|a||b|. Polarise: M(b)^T M(b')+M(b')^T M(b)=2(b.b')I. So J=M(e1)^T M(e2) is antisymmetric and orthogonal; for odd d det J=det J^T=(-1)^d det J gives det J=0, contradiction. For general d this is Hurwitz: d=1,2,4,8 (complex, quaternion, octonion product).
(4) If F and G both depend on a, fix b: F=Pa, G=Qa, P,Q orthogonal. All F_iG_j affine in a means a_1a_2 is affine on S; it is even and not constant, contradiction. If G depends on b and F=mu, the same argument in b. QED
Examples that exist: d=2, (a,b)->(ab, fixed) (angles add). Bits (d=1): S^0 is not connected; (a,b)->(ab,b) is a reversible interaction.

## T2. Random laws (Markov kernels)
(a) A kernel on SxS with A3 induces a linear, normalisation-preserving T on data with T(product) in SEP. Conversely every linear T with T(products) in SEP comes from a kernel (Caratheodory + measurable selection of a finite decomposition). So all iterates, and all mixtures of inputs, stay in SEP: influence yes, entanglement never. The same proof works for any number of carriers.
(b) Influence exists: with probability (1+-a_z)/2 set a'=+-z, and turn b by pi about x in the minus case. Data: b'=(b_x, a_z b_y, a_z b_z), a'=(0,0,a_z); all in V.
(c) Sharp noise. Let U be any two-qubit unitary, T_p = p U + (1-p) white noise. For p=1/3 T_p is a kernel. If U sends some product to a maximally entangled state (e.g. CNOT, x⊗z), no p>1/3 works, and for any kernel at all the overlap with that target is <=1/2 on that input; p=1/3 attains 1/2.
Proof. U(a⊗b) is pure, in Schmidt axes with data (Cz, Cz, diag(S,-S,1)), S^2+C^2=1, S>=0. One third of it is the mixture: S/6 each on (x,x),(-x,-x),(y,-y),(-y,y); (2-S+C)/6 on (z,z); (2-S-C)/6 on (-z,-z); (1-S)/6 each on (z,-z),(-z,z). Weights >=0 since S+C<=sqrt2. Upper bound: a product state has overlap <=1/2 with a maximally entangled one; p+(1-p)/4<=1/2 iff p<=1/3. QED
A version without choosing axes: density (1+(A.m+B.n)/3+m.t.n)/(16 pi^2) on (m,n), where (A,B,t) is the data of U(a⊗b); it is >=0 because it equals [(1+A.m+B.n+m.t.n)+2(1+m.t.n)]/3; it gives p=1/9.

## T3. Undoable random laws, d>=2
If kernels K,R satisfy A3 and R after K acts as the identity on the data of all pairs, then K is local orthogonal maps, possibly with the exchange, and in particular not random.
Proof. T_R T_K=1 (products span the data space), both map SEP into SEP, so T_K SEP=SEP and T_K permutes the extreme points. These are exactly the products (each is exposed by (1+a.a')(1+b.b')). So K sends (a,b) to one point phi(a,b), phi is a bijection with A3, and T1 applies. QED
Robust form: normalised SEP-preserving maps form a compact set, so for every eps there is delta such that |T_R T_K-1|<delta implies T_K within eps of a local one.
Corollary (necessity). Let Omega be the convex set of attainable pair data, containing all products, and T linear and invertible with T Omega=Omega. If T is not local/exchange, Omega is not contained in SEP. So: *influence + reversibility of the READINGS (not of the microscopic law) forces pairs with facts that are not mixtures of facts about each member.* (Uses: pair data are fixed by the local readings and their correlations.)

## T4. Shared carriers: the smallest departure
(a) Necessity. Keep A2 (each reading depends on its own setting and on a common hidden lambda). If for every lambda both members' readings are those of some Bloch vector in the ball, the data are in SEP (immediate). So entangled data with factorised readings need a member whose hidden states, one by one, are not qubit states, i.e. states that no preparation can isolate without breaking the qubit statistics.
(b) One such member suffices. A: vector alpha, reading +-1 with mean alpha.n. B: vector beta, reading sgn(beta.m); preparation "Bloch vector b" means density max(beta.b,0)/pi (Kochen-Specker), which gives mean b.m. Law: replace the pair by (lambda,-lambda), lambda uniform (a break-up with opposite directions). Then both means are 0 and E[xy]=-E[(lambda.n)sgn(lambda.m)]=-(1/2)n.m. After A reads x along n, B's mean is -(x/2)n.m, so B remains a qubit; after B reads y along m, A's mean vector is -(y/2)m. Trace of the correlation tensor: -3/2; every mixture of products has trace >=-1. So the pair is entangled (singlet weight 1/2), while |CHSH|<=2.
(c) Same rule for both members does not suffice here. Let readings have mean f(lambda.n) and ±f(-+lambda.m), f:[-1,1]->[-1,1], same f, lambda uniform. By Funk-Hecke E = sum_l (2l+1) f_l^2 P_l(n.m) up to sign, f_l=E[f P_l]. Affine in n only if f_l=0 for l>=2; with zero means f=kappa u, |kappa|<=1, so |E|<=1/3 |n.m|: exactly the edge of SEP. 
(d) Above weight 1/2 with A of the ordinary kind nothing is possible (known: unsteerability of Werner states); CHSH>2 needs a link (given G2).

## T5. How much can one definite vector act on another carrier and survive?
Fix b. Let the kernel give E[a'|a]=Ma+c, E[b'|a]=Na+c'. Put x=|M|_1/3, y=|N|_1/3 (|.|_1 = sum of singular values): mean retained and transmitted length after the best local (possibly improper) rotations.
(a) **x+y <= 2/sqrt3 = 1.1547**, attained at x=y=1/sqrt3: a'=b'= a uniformly random vector on the cone about a with cos(angle)=1/sqrt3. (b) y <= (1-x)+sqrt((1-x)/2). In particular x=1 implies y=0.
Proof. Rotate outputs so M,N have traces 3x,3y. Average over joint rotations R^{-1}K(R.): M=x, N=y, c=c'=0, and E[a'_i b'_j|a] is affine and covariant, so = t delta_ij + s eps_ijk a_k. For a=z: E a'_z b'_z = E a'_x b'_x = E a'_y b'_y = t.   (*)
For unit vectors a',b' (written a,b), r=sqrt3, the identity
(2+2a.b)(2+2a_zb_z-a_xb_x-a_yb_y - r(a_z+b_z)) = (1+a.b-r(a_z+b_z))^2+3(a_xb_y-a_yb_x)^2
shows the second bracket >=0 (for b=-a it is 3(1-a_z^2)>=0). Average with (*): r(x+y)<=2. Cone: E v = a/sqrt3, E v_iv_j = delta_ij/3, so A3 holds.
(b) y=E[b_z(1-a_z)]+E[a_zb_z] <= (1-x)+(1/2)E[a_perp.b_perp] <= (1-x)+(1/2)sqrt(E(1-a_z^2)) <= (1-x)+(1/2)sqrt(2(1-x)). QED
Quantum comparison (known, Buzek-Hillery): x=y=2/3, sum 4/3. So symmetric copying with fidelity above (1+1/sqrt3)/2=0.7887 (quantum optimum 0.8333) already rules out separate definite Bloch vectors, without Bell settings.

## T6. "Intact at every instant" is too strong
If A's reduced map is orthogonal for every b, it does not depend on b (d=3) and nothing about A reaches B. Proof: a mean of unit length forces a'=R(b)a with certainty; so R(b)a satisfies A3 in F, and T1 gives R constant. The second claim is T5(b) with x=1. Same conclusion for quantum channels: CNOT dephases the control unless b=x. So quantum interaction is not "both members undisturbed", but "each disturbed, the pair reversible".

## T7. With an unpreparable partner a gate beats every kernel of T2
Noisy CNOT: C_p(a⊗b)= p CNOT(a⊗b) + (1-p) [a_z z on A, nothing on B]. For a=x,b=z the output is weight p Bell plus white noise, so by T2 separate definite carriers allow at most p=1/3. Claim: if A has a definite vector a but B is as in T4(b) (hidden beta, preparation density max(beta.b,0)/pi, reading sgn), then a law acting on (a,beta) alone realises p=17/50.
Proof. *Reduction.* The filter 1+a_z z on A commutes with CNOT and turns the case a=x into general a in the x-z plane; other a by turning about z. On hidden states: reweight by 1+a_z alpha_z and move alpha accordingly; allowed since the mean of alpha_z is 0 for every beta (below). So take a=x. Write tensor entries PQ=E[P_A Q_B]. Target: 1X=X1=p b_x, XX=p, ZZ=-YY=p b_z, ZY=YZ=p b_y.
*Averaging rule.* For odd f, the B-preparation average of f is (1/2pi) int (l.b) f(l) dl, linear in b; constants stay constant. All outputs below are odd or constant in the old hidden vector l.
*Law.* u=l_x, (l_y,l_z)=sqrt(1-u^2)(cos phi, sin phi), k=4/5.
 Cap |u|>k: A and B get ±x with 1X=h sgn u, X1=g sgn u, XX=p (B then freshly prepared along ±x). Probabilities (1±h±g+p)/4, (1±h∓g-p)/4 are >=0.
 Belt |u|<k: C=cu, S=sqrt(1-C^2). Draw beta with density (1+C beta_x)/4pi; A's vector is (2p(beta_x+C), e S(-sin phi beta_y+cos phi beta_z), e S(cos phi beta_y+sin phi beta_z))/(1+C beta_x), length <=1 for 0<=e<=1 (at 2p=e=1 it is exactly 1). Since the mean of beta_i sgn(beta.m) is m_i/2: 1X=C/2, X1=2pC, XX=p, and ZZ=-YY=(eS/2)sin phi, ZY=YZ=(eS/2)cos phi, all others 0.
*Conditions.* 1X: c k^3/3+h(1-k^2)=p. X1: 4p c k^3/3+g(1-k^2)=p. Bell part: (e/2) int_0^k sqrt(1-u^2)sqrt(1-c^2u^2)du = p. With h+g=1+p the solution is c=3705/7552, h=42/59, g=1853/2950; the integral part at e=1 is >=0.3431>p (rational bound in gate.py), so e<1 fixes it. QED
gate_mc.py simulates the whole law, four input pairs, all 16 numbers: deviations <=0.011 (120000 samples; evidence only).
*Reuse.* The law needs only the odd part of B's density, (l.b)/2pi, jointly with A's vector. The outputs have that form again (belt: density affine in beta; cap: fresh preparation), so the gate can be repeated with the same roles. Exchange of roles isn't covered.
*Ceiling.* p<=1/2 whenever A stays an ordinary carrier (known steering limit of Werner states). Optimum in (0.34,0.5] unknown.
