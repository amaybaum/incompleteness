# Setting and notation
Hidden state l in L, start mu independent of the settings x,y in {0,1}. Deterministic law: a=A(l,x,y), b=B(l,x,y), values 0/1.
Four signal functionals: s1: a at x=0, y=0 against 1; s2: a at x=1; s3: b at y=0, x=0 against 1; s4: b at y=1. d_k(l) in {-1,0,1} is the change for state l; s_k(mu)=sum mu(l)d_k(l).
Link weight W_k = mu(d_k != 0). S = E00+E01+E10-E11; e = S-2. Probability units for signals.

## P1 Stability
(a) If all s_k vanish on a set of starts that is open (total variation) in the simplex, or on all point starts, the law is local and S<=2 for every start.
s_k is linear; vanishing on an open subset of the simplex gives vanishing on the simplex, so d_k=0 for every l; then a=A(l,x), b=B(l,y). []
Hence for a nonlocal deterministic law the silent starts lie in a proper affine slice; they are never stable under arbitrary disturbance.
(b) Size. For each l, S(l) <= 2+2 sum_k|d_k(l)| (256 tables; Lean). Average: sum_k W_k >= e/2, so some W_k >= e/8.
Let mu be silent. Change it to mu'=mu(1+eta d_k), 0<=eta<=1 (normalised because s_k(mu)=0). Then s_k(mu')=eta W_k >= eta e/8. []
The constant is best possible: uniform mixture of the 8 one-link tables with S=4 is silent and has every W_k=1/4=e/8.

## P2 Records of the link sign
Let mu be silent, m a record made before the settings, independent of them, that guesses sign d_k on the link set with advantage g=P(right)-P(wrong).
Receiver holds m: the bit "a xor m" shifts by g W_k when y changes. Sender holds m and picks y to steer a: P(a=1|wants 1)-P(a=1|wants 0)=g W_k. Each state on the link set contributes +1 if m is right, -1 if wrong. []
So silence for observers = no accessible record, on either side, is correlated with any link sign.

## P3 Finite hidden entropy budget
Rounds j=1..J, deterministic world, start entropy H(l) bits. Records R_j = outcomes of the rounds before j. S_j, s_{k,j} are computed given R_j; bars mean average over R_j (of the absolute signals). Then
   sum_j (S_j-2)/2  <=  H(l) + sum_j sum_k |s_{k,j}|.                       (*)
Proof. One round given R_j=m. alpha_xy, beta_xy the +-1 averages. From E=1-2P(a!=b): E_xy <= 1-|alpha_xy-beta_xy| and -E_xy <= 1-|alpha_xy+beta_xy|.
So S <= 4-(|a00-b00|+|a01-b01|+|a10-b10|+|a11+b11|). Follow a00 -> b00 ~ b10 -> a10 ~ a11 -> -b11 ~ -b01 -> -a01 ~ -a00; the four "~" steps cost at most 2|s_k|. The path has length >= 2|a00|. Hence S <= 4-2|a00|+2 sum|s_k| (Lean: `chain`), i.e. 1-|a00| >= (S-2)/2 - sum|s_k|.
Entropy of a bit with bias alpha: h((1+|alpha|)/2) >= 1-|alpha| (h concave). Play x=y=0 in all rounds. The outcomes are then functions of l, so H(l) >= H(a_1..a_J) >= sum_j H(a_j|R_j) >= sum_j [(S_j-2)/2 - sum_k|s_{k,j}|]. []
Tight: N-bit register, one new bit per round, a=r, b=r xor xy: N rounds at S=4, zero signal, H=N. In round N+1 the bit is known and the signal is 1.
If the law is itself random, add the entropy of the injected noise to H.
Corollary (exact quantum Tsirelson statistics given the records, silent): H(a,b|R_j)=1+h((2+sqrt2)/4)=1.60 bits per round. A deterministic world with a finite number of states can do this only a finite number of times.

## P4 A deterministic law, S=4 for every state, silent for a whole class of starts
l in [0,1), waiting step T l = 2l mod 1, r = first binary digit after n steps (digit n+1 of l), then a=r, b=r xor xy. S(l)=4 for every l.
Any density constant on dyadic cells of size 2^-m: signal exactly 0 for n>=m. Any density of variation V: the density of T^n l is 2^-n sum_i rho((i+u)/2^n), mean 1, variation <=2^-n V, so it differs from 1 by <=2^-n V and every signal is <=2^-n V. []
Example rho=2l: signal exactly 2^-(n+1).
Repetition with a new digit per round, given all earlier digits: density with 0<c<=rho, Lipschitz K: conditional density on the 2^-j cell varies by <=K 2^-j/c, so later rounds are quieter.
Not reversible; the baker's map (same expanding coordinate) is the reversible version. Infinite state space is used, as P5 shows it must be.
General version: every no-signalling table p(a,b|x,y), S up to 4, results from (a,b)=F(x,y,T^n l) with F the inverse-distribution map; signals <=2^-n V. So this mechanism selects NOTHING between 2 and 4.

## P5 Relaxation in finite worlds
Waiting law = Markov matrix K on finite L, then the deterministic nonlocal step. Signals die out for all starts iff every limit distribution of K^n (stationary distribution of each cyclic class) is silent. (mu K^n approaches the convex hull of those; start on each of them for necessity.) []
If K is deterministic the limit distributions are point masses on cycle states; silent there means local there; so S<=2 after the transient. Finite + deterministic + forgetting all starts => S<=2.
Random K: flip r with probability p, 0<p<1: signal <=|1-2p|^n, S=4 throughout.

## P6 One wing with a "round" accessible state gives 2 sqrt2
Hypotheses: (i) Bob's state, given Alice's x,a, is v in a centrally symmetric convex body K (norm |.|_K); (ii) Bob's mean value is c+f(v), with |c|+|f|*<=1 (affine); (iii) no signal either way. Nothing is assumed about Alice's system.
Claim: S <= C(K) := sup{ |f0+f1|*+|f0-f1|* : |f0|*,|f1|*<=1 }, and this is attained.
Proof. S is affine in each reading; extreme readings have c=0,|f|*=1 or are constant +-1. A constant Bob reading leaves one active Bob setting: S<=2. Otherwise E_xy=f_y(w_x), w_x=p(+|x)v_{+|x}-p(-|x)v_{-|x}, |w_x|_K<=1. S=(f0+f1)(w0)+(f0-f1)(w1). Attained by p=1/2, v=+-w_x (Bob's average 0, silent). []
Ball: |f0+f1|+|f0-f1| <= sqrt(2(|f0+f1|^2+|f0-f1|^2)) = 2sqrt2. Interval (classical bit): 2. Square: 4.
Lower bound: C(K)>=2sqrt2 for every K of dimension >=2. Proof: the unit sphere of the dual is connected; for unit f there is a unit g with |f+g|=|f-g|=t (move g from f to -f). Put u=(f+g)/t, v=(f-g)/t: |u+v|=|u-v|=2/t. One of 2t, 4/t is >=2sqrt2. []
So 2sqrt2 is the SMALLEST possible maximum for nonclassical symmetric bits, the quantum bit attains it.
Uniqueness: dimension 2 fails: regular octagon also has exactly 2sqrt2 (convexity: check vertices; exact in Q(sqrt2)). Dimension >=3: C=2sqrt2 forces James constant sqrt2, which is reported to force an inner-product norm (Komuro-Saito-Tanaka, from memory, NOT reproved here).
Enforcement by symmetry: if linear symmetries of K act transitively on the whole BOUNDARY, K is a ball (average an inner product over the compact group; it is constant on the boundary). []
Transitivity on extreme points only is not enough: disc x disc, connected group SO(2)xSO(2), transitive on the extreme torus; f0=(e,0), f1=(0,e) give C=4.
Rotation covariance of the statistics is not enough: a=r, b=r*sgn(x.y) with unit vectors: marginals 1/2, S=4 at 45 degree spacing; realised with P4's r.
Not necessary for S<=2sqrt2: octagon. And S<=2sqrt2 is not enough for quantum: E=(1,1,1,1/5) has S=14/5<2sqrt2, unbiased marginals, but in quantum theory three perfect correlations force the fourth to 1.
