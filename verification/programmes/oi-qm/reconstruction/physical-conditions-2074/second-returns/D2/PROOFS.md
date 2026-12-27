# D2 proofs
"Accessible" states: classes of preparations no available reading distinguishes. A pair state is DIVIDED if it is a mixture of products F x G of accessible local states. Laws may be random, irreversible, nonlinear microscopically; they need only act on accessible states ("congruent"), hence respect mixtures. Theorems R, P: no finite dimension, no continuity, no local tomography assumed.

## R. A record that can be undone needs a pair fact
Hypotheses.
H1 a1, a2 are extreme states of A; reading f has f(a1)=1, f(a2)=0; the even mixture of a1, a2 can ALSO be prepared as sum q_k c_k (q_k>0) with some extreme c not in {a1,a2}. (Fails exactly when the alternatives are classical.)
H2 Recording T from one ready state r0: T(a_i x r0)=a_i x r_i, and a reading e of B has e(r1)=1, e(r2)=0.
H3 Undoing: a process R on the pair returns A: R(T(x x r0))=x for x=a1,a2 and all c_k. (What happens to B is irrelevant.)
Claim. Some T(c_k x r0) is not divided. (And T is no local motion, since it carries facts from A to B.)
Proof. T respects mixtures: sigma=(a1 x r1+a2 x r2)/2=sum q_k T(c_k x r0). Suppose every T(c_k x r0) is a mixture of products F x G. In sigma f and e agree for certain, so in every component f(1-e)+e(1-f)=0: (f,e)=(1,1) or (0,0) [Lean: definite, mixture_definite]. Condition sigma on e=1: a1/2 = sum of w F over components of type 1; a1 extreme, so F=a1. Condition on f=1: r1/2 = sum of w G over the same components. So a1 x r1/2 = sum w a1 x G; apply R: a1/2=sum w R(a1 x G); extreme, so R(a1 x G)=a1 for all of them. Likewise type 0 gives a2. Therefore R(T(c x r0))=c is a mixture of a1 and a2; c extreme gives c in {a1,a2}. Contradiction. QED

**Recording alone is not enough (refutation).** Divided world W_3 (hidden unit vectors, only mixtures of products, conditions 1-8). Kernel: with probability (1+a_z)/2 give (z,z), else (-z,-z). Data are affine in a. The record is perfect, repeatable, in two copies, between two irreducible systems. No pair fact, no (9). So record-making need not supply (9); undoable record-making does. An observer can't test H3 on its own records (undoing removes them): a third party must.

**Scope test.** Toy cells (A's R5): law (x1,p1,x2,p2)->(x1,p1+p2,x2+x1,p2), device x2=0 known, p2 unknown; it is one-to-one and its own inverse. H1-H3 hold (c = "p known"); from p1=0 the output is uniform on 4 hidden states with x1=x2; none of the 36 products of two-element accessible blocks fits inside. So the accessible pair state is non-divided although every HIDDEN state is a pair of local states and the world is Bell-local. Theorem R yields accessible pair facts, not hidden ones, and no Bell violation.

## Q. Quantitative form, Bloch balls (b)
Take ball systems, readings affine, pair data = local readings and correlations. After recording inputs ±z, each of the two z-readings (A and B) is wrong with probability <=eps. After undoing, inputs ±x return with mean length V along x (R arbitrary process). If the states after recording are divided, then
   **V <= (2+4 sqrt2) sqrt(eps) + 8 eps.**
Quantum theory allows eps=0 with V=1.
Proof. R's x-output is a multi-affine function r(a',b') in [-1,1]. An affine function on the ball with values in [-1,1] has slope <=1. Let w=1-a'_z b'_z and h=[r(z,z)+r(-z,-z)]/2+a'_z[r(z,z)-r(-z,-z)]/2.
(1) |r-h|<=2 sqrt2 sqrt(w)+2w. If a'_z+b'_z>=0 put u=1-a'_z, v=1-b'_z, u+v<=2, uv<=(u+v)/2, so w=u+v-uv>=(u+v)/2; |r-r(z,z)|<=|a'-z|+|b'-z|=sqrt(2u)+sqrt(2v)<=2 sqrt(u+v)<=2 sqrt(2w) and |h-r(z,z)|<=u<=2w. Other sign alike.
(2) Averaged over ±z inputs, w<=(1-s a'_z)+(1-s b'_z) gives E w<=4 eps. The ±x average is the same accessible state, and w is accessible, so E w<=4 eps there too. Concavity: E|r-h|<=4 sqrt2 sqrt(eps)+8 eps.
(3) V=half the difference of E r between x and -x <= E|r-h| + half the difference of E a'_z. The mean of a' is affine in the input, its z-slope is >=1-2eps and slope length <=1, so its x-slope is <=sqrt(1-(1-2eps)^2)<=2 sqrt(eps). QED
Not sharp. V=0.99 excludes division as soon as eps<0.0133.

## F. Finite worlds, same experiment (uses my Theorem 2)
Record and undo k times by one time-independent law on n hidden states (holistic allowed). If the restored signal is a damped cosine and its envelope after k cycles is V, then V<=exp(-2 pi k tan(pi/n)), i.e. n>=pi/arctan(ln(1/V)/(2 pi k)), about 2 pi^2 k/ln(1/V).
Proof. gamma>=omega tan(pi/n), t=2 pi k/omega. QED
Attained up to a fixed number of preparation labels: ring phase j, pair state U_{2 pi j/n}psi, U_t=1+(e^{it}-1)Q with U_pi=CNOT; the pair data have frequencies 0,±1 only.
**Combined:** one experiment (eps,k,V) must satisfy
   divided world:  V <= (2+4 sqrt2) sqrt(eps)+8 eps ;   n-state world:  V <= exp(-2 pi k tan(pi/n)).
V=0.99: k=1 needs n>=1965, k=10 needs n>=19641. A non-exponential transient is not covered by the second bound.

## P. Places as the two systems: interference is already a pair fact
Two places L, R; reading n = "carrier here". Hypotheses.
P1 every accessible local state with n=1 for certain is one state h; with n=0 for certain one state v (an empty place carries nothing accessible, the carrier has no further attribute).
P2 states s, s' of the two places both have n_L+n_R=1 for certain, equal probability p of "left", and a junction distinguishes them.
Claim. s or s' is not divided.
Proof. Components F x G have certain n_L+n_R=1, so (n_L,n_R)=(1,0) or (0,1), so by P1 each is h x v or v x h. Then s=p h x v+(1-p) v x h=s'. Contradiction. QED
P3 add: a continuous reversible junction J_t turning h x v into the fringe-carrying states. Then J_t is a non-local continuous reversible motion of the pair (L,R) (a local motion or exchange keeps products): condition (9), for places.
So *one* condition - conserved clicks at a mixing junction whose input fields can be varied independently (hypothesis C of H, Theorem 1), with places counted as systems - gives the square rule (H, Cor. 1a) and a non-product state plus pair motion.

**Local tomography does not come out.** If the only reading at each place is "here or empty", all s with the same p have identical local readings and correlations, yet differ at the junction: (4) fails. If (4) is imposed on places, at least one place needs a local reading other than counting, sensitive to the phase between empty and occupied.

## J. Junction on joint alternatives (i,j)
If two JOINT alternatives (0,0),(1,1) are mixed by a rotation c,s and (0,1),(1,0) left alone, a product field (determinant 0) becomes non-product: (1,1)x(1,1) with c=3/5, s=4/5 gives determinant -32/25. But hypothesis C must be granted for pair fields, i.e. one independently variable field per joint alternative: the pair fact is assumed there, not derived. H's Theorem 3 (free attribute J) shows local tomography isn't produced.

## C. Real or complex
C1 the field in an arm is a in R^d, count |a|^2, a knob in that arm acts by linear maps O_t, continuous in t, O_0=1, counts unchanged, fringes shifted.
C2 a pair's field lies in the same R^d, bilinear in the two fields, product rule for every grouping of three (H, Theorem 4).
Then d=2, the complex case. Proof. d=1: O_t=±1, by continuity 1, no shift. So d>=2; C2 leaves only R, C (Hurwitz and H, Theorem 4). QED
C2 is needed: real theory with an extra two-valued attribute in the carrier satisfies C1, with pair fields in R^2 x R^2, which is not R^2.
