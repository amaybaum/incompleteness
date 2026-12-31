# PROOFS

Notation: I3(X,Y,Z)=P(XYZ)-P(XY)-P(XZ)-P(YZ)+P(X)+P(Y)+P(Z)-P(none).

## Lemma 0 (no amplitudes at all)
Two outcomes g,h. Three alternatives X,Y,Z that can each be blocked. Suppose (i) blocking X never changes P_h; (ii) the TOTAL P_g+P_h has no third-order term. Then I3 at g is 0.
Proof. I3_g+I3_h=I3_total=0 and I3_h=0 since every pair of terms differing in X cancels. []

## Theorem 1 (conservation at one mixing merger => pairs only)
R commutative ring (fields' values); g,h,k,l: R->reals ARBITRARY functions; u,v,w,z in R with u, v, D=uz-vw invertible. If
  (C) g(ua+vb)+h(wa+zb)=k(a)+l(b) for all a,b,
then g(A+B+C)-g(A+B)-g(A+C)-g(B+C)+g(A)+g(B)+g(C)-g(0)=0 for all A,B,C.
Proof. Three sources: X feeds port a with zA/D and port b with -wA/D; Y feeds port a with B/u; Z feeds port b with C/v. At g they give A, B, C. At h, X gives (wz-zw)A/D=0. The total is k(field of X,Y)+l(field of X,Z): no term contains all three. Apply Lemma 0. [] (8 instances of (C).)
The same works for module-valued fields with matrix u,v,w,z if u,v,z and u-v z^-1 w are invertible.
**Loss bound.** Write E(a,b)=g+h-k-l. The proof gives I3=signed sum of E at 8 points, 4 plus and 4 minus. If -eta<=E<=0 (loss at most eta), then |I3|<=4 eta.

## Corollary 1a (square and Hilbert form)
Fields in R^d, g continuous, g>=0, g(0)=0. Then g(a)=a^T Q a, Q>=0, so P(S)=|sum_{i in S} psi_i|^2 with psi_i=Q^{1/2}a_i.
Proof. Vanishing third differences + continuity => polynomial of degree <=2; g(0)=0 is a minimum so no linear part. [] In particular c|a|^p (p>0, c>0) => p=2. If h is quadratic too, (C) says the merger maps K(a)+L(b) to Q_g+Q_h: an isometry. Norm preservation is output, not input.

## Theorem 1b (any number of outputs)
Real fields, outputs x=1..N, sum_x g_x(u_x a+v_x b)=k(a)+l(b), g_x continuous and >=0, all u_x,v_x nonzero, forms pairwise non-proportional. Then every g_x has degree <=2.
Proof. For fixed x, one difference along the kernel direction of each other form removes it (N-1 differences); one in a and one in b remove l,k. All shift g_x by nonzero multiples, so N+1 differences of g_x vanish: degree <=N. Let 2m>=4 be the top degree (even, since g_x>=0), c_x>=0 the coefficients. The a^{2m-2}b^2 term gives C(2m,2) sum c_x u_x^{2m-2}v_x^2=0, so all c_x=0, contradiction. []
Nonnegativity is needed for N>=3: -6(a+b)^3-2(a-b)^3+2(a+2b)^3 = -6a^3+12b^3.
Non-proportionality is needed: g_1(t)=t^2 sin^2 t, g_2(t)=t^2 cos^2 t seeing the same field only have a quadratic sum.

## Theorem 2 (integer fields: the exact exception)
g(a+b)+h(a-b)=k(a)+l(b) on Z has exactly the solutions g(n)=alpha n^2+beta n+gamma+delta(-1)^n, h(n)=alpha n^2+beta' n+gamma'-delta(-1)^n.
Proof. The 8-point identity (D=-2) gives (E^2-1)(E-1)^2 g=0, E the shift (steps 2,1,1). Characteristic roots 1,1,1,-1 give the form for g. Same for h (steps 2,1,1). Then quadratic coefficients agree because the ab term vanishes (2(alpha-alpha_h)ab), and (delta+delta_h)(-1)^{a+b} must be separable, so delta_h=-delta. Converse by insertion. []
Example alpha=1, delta=-1/2: g=n^2+(n mod 2), h=n^2-(n mod 2): nonnegative, zero at zero field, g+h=2a^2+2b^2, I3(1,1,1)=4. If g,h>=0 and g(0)=h(0)=0 then |delta|<=alpha/2 (add the conditions at n=1 and -1), and I3 is 0 or -+8 delta, so |I3|<=4 alpha whatever the field strength, while P grows as n^2.

## Theorem 3 (what composition fixes)
Pair rule for A, B and AB. I_A(i,i') is the symmetric function with P_A(S)=sum_{i,i' in S} I_A. If P_AB(SxT)=P_A(S)P_B(T) for all S,T then
  I_AB((i,j),(i',j'))=I_A(i,i')I_B(j,j')+J, with J antisymmetric in i<->i' and in j<->j'; every such J is allowed by the product rule.
Proof. Polarising the product rule gives I((i,j),(i',j'))+I((i,j'),(i',j))=2 I_A I_B. So J changes sign under j<->j'; as I_AB is symmetric under the joint exchange, also under i<->i'. Converse: J sums to 0 on SxT. []
So a solo experiment on A (opening/blocking) never sees the attribute behind J.

## Theorem 3a (sign of u^2)
Assume J=eps A_A (x) A_B with a real antisymmetric A per system, and composites carry (S_A S_B+eps A_A A_B, S_A A_B+A_A S_B) (one two-component law; EXTRA assumption). Assume P>=0 on all events of many independent copies, and that systems with one perfect dark fringe ([[1,-1],[-1,1]], A=0) and with m equal in-phase paths are available. Then for every system: if eps>0, A=0; if eps<0, S+i sqrt|eps| A >=0; if eps=0, S>=0.
Proof. (Signs) Attach the ancilla (dark pair x m equal paths): choosing for x a subset with net sign v_x realises any integer vector v as an event of weight v^T I v. By homogeneity and density, I>=0 on all real v, for every composite. So S>=0.
eps>0: scale to 1. Split u=+-1: the visible form of n copies is the symmetric part of M^{(x)n}, M=S+A. If A!=0 there is complex y with y*My=s+it, t!=0, s>=0; exchanging y with its conjugate, t>0. For w=y^{(x)n}, Re w*M^{(x)n}w=Re(s+it)^n. The argument theta is in (0,pi/2], so some n theta lies in (pi/2,3pi/2): negative. Hence it is negative on Re w or Im w. Contradiction.
eps<0: scale to -1, D=S+iA. If y*Dy=-lambda<0, then mu=ybar*D ybar=2 y*Sy+lambda>0, and two copies with w=y(x)ybar give -lambda mu<0. []
Smallest exact event: S=1, A=[[0,1],[-1,0]], eps=+1, 3 copies + one dark pair, 4 joint alternatives: weight -8.
Without a dark fringe the conclusion fails: I=[[1,2],[2,1]] is >=0 on all events of all copies, not a Gram matrix.

## Theorem 4 (quaternions)
|sum a_i b_j|^2 over quaternions obeys the product rule for TWO systems (norm multiplicative). With A=(1,i), B=(j), C=(1,i) and the AC-event {(1,1),(2,2)}: P_AC=|1+ii|^2=0, P_B=1, but P_ABC=|j+iji|^2=|2j|^2=4. So demanding the product rule for every grouping of three excludes H, and O (contains H). R and C pass. By Hurwitz only R,C,H,O have a multiplicative Euclidean norm (unital, finite-dimensional).

## Theorem 5 (usable record)
Joint outcomes (E,r), P(E,r|S)=q_r(sum psi_i), q_r nonnegative quadratic. Reading r leaves P(E|S)=sum_r q_r unchanged. If the record is perfect (q_r(psi_i)=0 for i!=r), then P(E|12)=P(E|1)+P(E|2).
Proof. q_1(t psi_2+psi_1)=q_1(psi_1)+2tc>=0 for all t => c=0; same for r=2. [] Imperfect: |cross term| <= 2 sum_r sqrt(p_1r p_2r) (Cauchy-Schwarz).
Quadratic is needed: q_1(x,y)=x^2(1+y^2), q_2=y^2 is a perfect record, yet both open gives 3, not 2.

## Counterexamples to "forces pairs"
g=a^4: nonnegative, multiplies on product events, no dependence on unopened paths; orders 2,3,4 present (paths 1,2,3,5: 64, 432, 720; fifth 0).
Nonlinear merger, three unit inputs: outcome 1 gets 3 if all three are open, else 0; outcome 2 gets the rest. Conserved, I3=3.
