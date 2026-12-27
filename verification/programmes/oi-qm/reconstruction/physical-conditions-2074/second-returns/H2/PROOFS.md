# PROOFS (H2)
M = source configurations; "+" = switched on together. Order-free means + is associative and commutative (needed for P(S) to depend on a set). D_s F(c)=F(c+s)-F(c). I3(r,s,t) in context c = D_r D_s D_t F(c).

## T6 (pair rule without fields)
g,h: M->reals arbitrary. Assume
(total) D_p D_q (g+h)=0 for p in port a only, q in port b only;
(imitation) for each source s there are a port-a source p, a port-b source q and an h-dark source d (h(c+d)=h(c) for all c) that g cannot tell from s in any context: g(c+s)=g(c+p)=g(c+q)=g(c+d) for all c.
Then every third-order term of g vanishes.
Proof. Replace r by d, s by p, t by q in g. D_d D_p D_q g = D_d[D_p D_q(g+h)] - D_p D_q D_d h = 0-0. [] Lean: `operational_pair_rule`.
No merging rule, field, inverse, continuity, reversibility or finiteness is used.

## C6a (amplitudes and superposition come out)
Add: M is a group (each source has a cancelling partner), divisible (each source is n equal weaker ones), g>=0, g(0)=0. Then there are a real Hilbert space and an additive map psi: M->H with g(s)=|psi(s)|^2.
Proof. B(s,t)=(1/2)D_sD_t g(0) is symmetric and biadditive, as third differences vanish. L(s)=g(s)-B(s,s) is additive. g(ns)=n^2B(s,s)+nL(s)>=0 for all integers n gives B(s,s)>=0 and |L(s)|<=B(s,s) (n=1,-1). With s=mt: |L(s)|=m|L(t)|<=mB(t,t)=B(s,s)/m for every m, so L=0. B is a positive form, over Q by divisibility; quotient and complete. psi is additive because |psi(s+t)-psi(s)-psi(t)|^2=0. []

## T7 (which merging rules)
Port a's sources form a group A, port b's a group B, acting freely and transitively by order-free switching. If h has no period inside port b alone, and each x in A has some y(x) in B with (x,y(x)) dark at h in every context, then y is a homomorphism and P_h(a,b)=H(b-y(a)).
Proof. (x+x',y(x)+y(x')) is dark; uniqueness (no periods) makes y additive. Shift by (-a,-y(a)). [] So the merging is addition up to change of variable. With periods, the same modulo the periods.
Rules m on intervals: up to relabelling, m(a,b)=N(phi(a)+psi(b)). Associativity is irrelevant: 2a+3b, (a^3+b^3)^(1/3) and (a+b)/(1+ab) all qualify, in the matching source coordinates. Smooth test: d_a d_b ln(m_a/m_b)=0. It fails for m=a+b+a^2 b (value 2/(1+2ab)^2), which has no dark family.

## C1 (different source laws at the two outcomes)
P_g=-ln cos(x+y), P_h=C+ln(1-tan x tan y), x,y>=0 small, C large enough. Total = C-ln cos x-ln cos y. g is blind to (x+t,y-t); h is blind to (tan x*t, tan y/t). Both outcomes have dark families, but the two kinds of source action don't commute. Additive sources with tangents 1/2,1/3,1/4 give exp(-I3)=72/77, so I3=ln(77/72), not 0. Hence order-free switching is essential.

## C2 (conservation and additive fields, no darkness)
P_1=(a^2-b^2)^2, P_2=2a^2b^2, total a^4+b^4: nonnegative and conserved. Three unit sources in port a: I3=36. So "each outcome sees ONE merged field" was a real hypothesis of the first return's T1.

## T8 (hierarchy)
(a) g and m other outcomes; total as in T6; for each other outcome h_i, every source has a g-equivalent that is dark at h_i. Then order m+2 is absent. Proof: one difference per h_i, one per port. []
(b) Weaker darkness: replace h-dark by "D_dD_e h=0 for any two sources d,e of an imitating class". Then order 4 is absent. Same proof with two differences for h. []
(c) If all orders above n vanish, order n doesn't, every source has a cancelling partner and P>=0 everywhere, then n is even.
Proof. P(ks) is a polynomial in the integer k with k^n coefficient D(s,..,s)/n!, D the symmetric n-additive top form. By polarisation some s has it nonzero. Nonnegativity for k->+inf and k->-inf forces n even. []
So the classical order (n=1) needs sources without cancelling partners, and the first interfering order is 2.
(d) With bounded fields, third order can be top. |a|,|b|<=1:
g1=s^2(1-s/2), s=a+b; g2=s^2(3-s/6), s=a-b; g3=s^2(1+s/6), s=a+2b.
All >=0, zero at zero field, total 5a^2+8b^2-a^3/2+b^3. Three sources of 1/3 at g1: I3=-1/9; fourth order 0.

## T9 (probability <= 1)
If T6 holds for all configurations of a group M and 0<=g<=1, g is constant.
Proof. g(ns)=c+nL+n^2B bounded for all n gives B=L=0. [] So exact darkness + exact total for unlimited sources is impossible for one click's probability. Escape: g is an expected count, or the allowed sources are limited (as normalisation does in quantum theory).

## T10 (finite check with errors)
One triple, 8 settings. If switching X changes P_h by at most e in each of the 4 contexts and the total's third-order term is at most f, then |I3 at g|<=f+4e. Lean: `finite_check`.
Noise: n runs per setting give standard error at most sqrt(2/n) for I3 (at most 8 frequencies, each variance <=1/(4n)); n=20000 gives 0.01.
A coarse grid can miss: g(n)=n^2+(n mod 2) gives I3=0 for sources of strength 2 and 4 for strength 1. If g changes by at most L per unit field and each source is within d of a grid strength, I3 differs from its grid value by at most 12Ld (3d+3*2d+3*d).

## T11 (conditioning)
Joint weights P(E,r|S) for a usable record r that is itself part of a T6-type outcome obey the pair rule, and sums over r do too. The ratio P(E|r,S)=P(E,r|S)/P(r|S) needn't. It does if P(r|S) doesn't depend on S (record made before the paths). Perfect path record: P(E|r=i,S)=P(E|r=i,{i}).
Example: amplitudes (1,1,1) to (E,r), (1,1,-1) to (not E,r). Singles 1/2, pairs 1/2,1,1, all three 9/10: I3=-1/10; joint I3=0.
Hidden label: P(E|S)=|S|^2/9; label=1 only when all three are open. The marginal has I3=0, the joint with the label I3=1. So the pair rule for observed clicks says nothing about joint statistics with facts no one can read.

## T12 (mechanism at weak strength)
P(S)=F(strengths, blocked=0), F three times continuously differentiable, F>=0 near 0 for both signs of every strength, F(0)=0. Then P(S)=quadratic form >=0 plus O(e^3), and I3=O(e^3).
Proof. 0 is an interior minimum, so there is no linear term; Taylor. [] No additivity, conservation or darkness needed. If strengths can only be >=0 a linear term is allowed, and the classical sum rule is generic.
Explicit irreversible random law: memories m_g,m_h obey dm/dt=s-m-kappa m^3, s=a+b at g, a-b at h (kappa>=0); click probability 1-exp(-m^2). The right side is strictly decreasing in m, so every start converges to the one m*(s): starts are forgotten. h is exactly dark for sources (x,x). P=s^2-(2kappa+1/2)s^4+O(s^6), so conservation and the pair rule hold only to leading order: three sources e at one port give I3=-(72kappa+18)e^4+O(e^6), against P=9e^2. The drive a+b, a-b is put in by hand.
