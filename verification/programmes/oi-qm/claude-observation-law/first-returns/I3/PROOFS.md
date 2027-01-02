# PROOFS (I3)
Notation: A = sum over the 2d axis shifts T_j^{+-1}. Released rule x_{t+1}=A x_t - x_{t-1} over R=Z/q. F(u,v)=(v,Av-u).

**1. Balance identity.** R commutative ring; x,y two solutions of the rule. w_t(n)=y_{t+1}x_t-y_t x_{t+1} at n, J_t(n,e)=y_t(n)x_t(n+e)-y_t(n+e)x_t(n).
Then w_t(n)-w_{t-1}(n)=-sum_{e=+-e_j}J_t(n,e), J_t(n,e)=-J_t(n+e,-e). Proof: insert the rule; the x_{t-1},y_{t-1} terms cancel. (Lean `local_balance`,
any finite neighbour set.) Every translation-invariant linear D gives y=Dx: time shift = energy (w=x_{t+2}x_t-x_{t+1}^2, minus the standard energy form
summed over space), space shift = momentum, polynomials in shifts = the rest. Calc: d=1,2,3, q=2,5,6,16, three choices of D, all exact; with an
added x^2 term or a wrong-sign current all fail. For the normalised rule replace A by A/d (same proof, weights 1/d).
Rounded rule: with S/3+r the actual rounded value (|r|<=1/3) and e=u^2+v^2-u.(Sv/3): e(v,w)-e(u,v)=sum r(w-u). Proof: w^2-u^2-(w-u)Sv/3=(w-u)(w+u-Sv/3). So
|dE|<=(1/3)sum|x+ - x-|. If r is uncorrelated, mean dE=E r^2=2/27 per cell and tick (measured 0.0734); six bond roundings: 12/27 (0.4448).
Bond rule x+=2x-x-+sum_e g(x(n+e)-x(n)), g odd: sum(x+-x) is conserved, with current g; reversible because x- enters linearly.

**2. No compact carrier (released, d>=2, q>=2, Z^d).** A nonzero finitely supported state has unbounded support diameter for t->inf (and t->-inf).
Proof. Some multiple of the state is nonzero and killed by a prime p|q; it lives in (q/p)Z/q = F_p and its support is not larger. So take q=p.
Bounded diameter gives finitely many states up to translation, so F^s psi=T^v psi with s>=1, psi!=0. Then C_s(A)psi=(F^s+F^{-s})psi=(T^v+T^{-v})psi, C_0=2, C_1=A,
C_{s+1}=A C_s-C_{s-1}. F_p[Z^d] has no zero divisors, so C_s(A)=T^v+T^{-v}. By induction the monomials T_j^{+-s} have coefficient 1 in C_s(A), for
all 2d>=4 of them; the right side has at most two monomials. Contradiction. QED. d=1: C_s=T^s+T^{-s}, gliders exist. By linearity the
same holds for the difference of two worlds in any background. Not claimed: that a given region is emptied. Escape: finite torus, infinite support, nonlinear law.
Calc: coefficients checked for p=2,3,5,7, t<=16 (d=2), t<=12 (d=3).
**Beams.** If A_perp c=0 then x=c(n_perp)f(n1-t) solves the rule. Examples: d=2 c=(1,0,-1,0); d=3 c=(-1)^{n3}. Exact for every q. Cut to |n_perp|<=h in both slices:
errors move one cell per tick, so the centre is right for t<=h+1 (first errors seen at 5 or 7, 7, 11 for h=2,5,8).

**3. Reciprocity.** A symmetric over any finite commutative ring Z/q (or a field), C,R disjoint regions, M=F^t. The slot blocks of M are +-U_{t-2},+-U_{t-1},U_t of A
(Chebyshev), all symmetric matrices. Hence M_{RC} and M_{CR} are, up to transposition, slot order and signs, the same matrix; so they have equal rank (Z/q: images of
equal size, by Smith form). "Number of carrier digits written into R" = "number of R digits written into C". Calc 108/108 (two parts) and 108/108 (with a third
region); a non-symmetric A breaks it (92, 78 of 108 equal). Lean `no_one_way`: for any commutative ring and invertible form J, C^T J D=0 and D^T J D=J force
C=0 (no reading without back-action). A ready (known) apparatus makes the back-action a known shift; so this is no uncertainty relation.
**Reading energy.** p odd, Q quadratic form on F_p^{2m} with nondegenerate polar form B. If a linear reading L determines Q(x) for all x, then L is injective.
Proof: v in ker L, v!=0: Q(x+v)-Q(x)=B(x,v)+Q(v) is not 0 for some x. The cell or region energy u.u+v.v-u.A_R v is nondegenerate iff det(4-A_R^2)!=0 mod p
(one cell: always). So 2m digits must be read, and by reciprocity as many apparatus digits enter the carrier region.

**4. Integer linear laws.** (a) Scalar. A integer, finite range, symmetric, translation invariant, x+=Ax-x- without exponential growth: |A^(k)|<=2 for all k. Then
sum a_n^2=mean|A^|^2<=4. So A is 0, +-1, +-2 or +-(T_v+T_{-v}): three terms +-1+-(T_v+T_{-v}) reach modulus 3; four unit coefficients would need |A^|=2 everywhere, i.e.
constant A^. Only one-dimensional straight motion is left. (b) General. F in GL_N(Z[T^+-]) (finite range both ways), all eigenvalues of F(k) of modulus
1 for real k. Then each eigenvalue obeys lambda^b=zeta exp(i a.k), b>=1, zeta a root of unity: finitely many constant velocities, no isotropic cone in d>=2.
Proof. At torsion points z the eigenvalues are algebraic integers whose conjugates are eigenvalues at conjugate torsion points; all have modulus 1, so they
are roots of unity (Kronecker). Every irreducible factor of det(lambda-F(z)) is a hypersurface finite over the z-torus; torsion points lie dense in it. By the
torsion-point theorem for tori (Lang, Laurent; cited, not reproved) it is a torsion coset z^{-a}lambda^b=zeta. QED. Escapes: nonlinear step, non-integer coefficients,
growth hidden by the wrap mod q, no translation symmetry, infinitely many components.
Released rule on integers: A^(0)=2d>2, a finite excitation has nonzero weight on the growing band (for d>=2 the band function is not rational), so it grows
exponentially until the wrap. One cell passes 2^15 at t=8 (d=3), 11 (d=2).
(c) A one-cell integer step w that conserves the cell term exactly, (w-u)(w+u-a)=0, a=Sv/d, can only be w=a-u or w=u. So rounding must cost energy or turn motion back.

**5. Normalised rule, group speed.** cos w=mu*mean(cos k_j), 0<mu<=1. |v|^2=mu^2 sum sin^2k_j/(d^2 sin^2 w). With s=mean sin^2k_j: sin^2w>=1-mu^2(1-s)>=mu^2 s. So |v|^2<=
mu^2 s/(d(1-mu^2(1-s)))<=mu^2/d (increasing in s, value mu^2/d at s=1). For mu=1: sup=1/sqrt d in all bands, reached when all cos k_j agree; then w=k (d-fold equal k). Also
sum|v_j|<=1: inside the causal octahedron. Rounded rule: x=f(n1+n2+n3) has S=3(f(s+1)+f(s-1)), so plane fronts along body diagonals are exact and undamped.
Rounded vacuum: if |S|<=1 in both slices, x+=-x- for ever, period 4. Starts a=2, a=4 (one cell, d=3) recur exactly with periods 10 and 14.
Two waves, inertias m1,m2, stiffness K1,K2, on-site spring: lower band (K1+K2)/(m1+m2), upper (K1m2/m1+K2m1/m2)/(m1+m2); equal iff m1=m2 or K1/m1=K2/m2.

**6. Node rule.** S=sum a_c, d|S: a_c->S/d-a_{-c}, else unchanged; then a_c moves one cell along c. Reversible (reflection, keeps S). Conserved at the node: S,
a_c-a_{-c}, sum a_c^2 (Lean `node_energy`). If d|S everywhere, V=S/d obeys dV_{t+1}=sum_nbr V_t-dV_{t-1}. Energy >=1 per occupied cell, so at most E cells are ever active.
*Undamped planes.* For every sign vector s, sum_j a_{s_j e_j}=(S+sum_j s_j(a_j-a_{-j}))/2 is conserved at the node, and each term raises s.n by 1. So its sum over the plane
s.n=m moves to m+1 in every tick, in every state (torus with period along s.n, or finite support). Calc: exact; another mix fails.
*Sound.* At equilibrium the pair sums are equal by symmetry, S/d each, so c^2=1/d; with r rest numbers and S*2/(2d+r) in the reflection c^2=2/(2d+r). Pair-sum
deviations keep the factor 1-2p, p=1/d the share of divisible nodes. Hence axis damping (1/2)(1/(2p)-1/2)(1-1/d)k^2 =k^2/8, k^2/3 (estimate: assumes no correlation).
Measured: speed .7072,.5791; damping .1261,.3375; (110) in d=3 .0828 (theory 1/12); diagonals 0.0000.
*Ring.* -m on (0,0) moving -x, +m on (0,0) moving -y, -m on (1,1) moving +x, +m on (1,1) moving +y (arriving). All sums are 0, so a_c->-a_{-c}: period 2, all m, d>=2.
*Loss and range at low density n per port.* Two ring nodes per tick with 2d-2 free ports: 2(2d-2)n. Unit: d=2 lost by equal head-on (n/2) and unequal side hits (n):
1.5n; d=3: 2n. Measured 3.91(21), 7.27(47); 1.27(10), 1.90(19).
*Equilibrium.* The collision is a bijection keeping sum a^2, streaming permutes: product law exp(-beta a^2) is stationary. Rings (alone on their nodes): 2p1^4p0^4 per square.
*Residue lemma.* A carrier on port c, same device, values b1,b2, each unchanged at every node. If b1=b2 mod d the device ends equal. Proof: up to the first
difference all other numbers agree, so both sums are divisible or both not. Both divisible: V1-a_{-c}=b1, V2-a_{-c}=b2, V1-V2=(b1-b2)/d, so b1=b2. Both not: nobody changes.
QED by induction over ticks. Different residues can be told apart: d=2, 0 against 1; d=3, +1 against -1 with units +1 (port -x), +1 (+y), -1 (+z): calc.

**7. Runs.** 17 metered commands, 16 finished, 1 failed (Lean compile, rewrite step; repeated correctly). 9 sheets sealed before their runs.
Lean axioms: propext, Quot.sound, Classical.choice. Void parts: ring removal in f.py (index error; repeated in h.py); lone-ring value in q.py and the late part of R5
(neighbour debris; repeated in g.py, r.py). U2 pair (2,4) is empty (size-2 units always split), no evidence. h.py is weak: at that density rings live under one tick.
Rounded a=3 energy at t=10,...,100: 58,170,832,2434,6174,13800,22726,38662,69996,110292.
Programs: a (released), b,c (rounded), d-h,k,m,n,p,q,r (node rule), z (reciprocity), I3.lean.
Notes headed "after the run" were added to SHEET-2,3,5,7 later, so these files no longer match their sealed checksum; the text above each note is unchanged.
*Renewal.* A ring alone in vacuum is a ring at all earlier times too (period 2, reversible). So free units that form a ring always leave something else behind.
First sign search (n.py, only the final state of the carrier required to be unchanged): 0 of 5057 devices. That is evidence, not proof, against disturb-and-restore.
