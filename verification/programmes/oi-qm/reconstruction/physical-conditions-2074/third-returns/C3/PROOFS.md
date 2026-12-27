# C3 proofs
Setting. Bob's carrier has a hidden vector n; ANY record event of one run (click, coincidence, product of records, anything) has a probability f(n), f bounded measurable. Extra hidden variables are averaged in. A REMOTE CHOICE: from one start, Alice's choice x sends ensemble {w_j,n_j}. SILENCE: sum_j w_j f(n_j) is the same for all remote choices, for every record f.
Correction adopted for C/C2: the entropy budget holds given all earlier outcomes AND settings.

## P1 Exact content of silence
Silence <=> every record annihilates the differences of remotely choosable ensembles. So silence alone gives indistinguishability of exactly those ensembles, nothing about quadratic averages. Without remote choices it is empty (a classical readable n is allowed). []

## P2 Two-member choices do not suffice (refutation)
Alice can choose any antipodal pair (1/2,n;1/2,-n). Silent f: f(n)+f(-n)=const, i.e. constant + ANY odd function. Take odd f0,f1 with f0=f1=1 at n0, f0=-f1=1 at n1: S=4, all records of the world silent. []

## P3 Theorem A (three members, all directions)
n in the unit sphere of R^d, d>=2. Alice can choose every zero-mean ensemble with 2 or 3 members. Then silence => f(n)=c+u.n. Hence ensembles with equal mean vector (for field rays: equal quadratic averages) are indistinguishable by every record: premise (a).
Proof. Let c be the common value. F(rn)=r(f(n)-c), r>=0. For vectors u+v+w=0 the ensemble with weights |u|,|v|,|w| (normalised) has mean 0, so F(u)+F(v)+F(w)=0, F(0)=0. So F is additive (Lean `additive_of_triples`) and bounded on the ball, hence linear. [] No continuity needed.
**Robust.** If any two zero-mean ensembles with <=d+1 members differ by at most s in every record, then |f-(affine)|<=(d+1)s.
Proof. Affine g=f on a regular simplex; h=f-g is 0 there, so its zero-mean value is within s of 0. Put n into an ensemble with simplex points: weight at least 1/(d+1) (the simplex contains the ball of radius 1/d). So |h(n)|<=(d+1)s. [] With e=(d+1)s, for Alice's zero-mean ensembles: S<=2sqrt2(1+e)+4e.

## P4 Theorem B (circle: one apparatus, turned)
n=angle on a circle; no geometry of "means" assumed. Alice can choose ONE m-member ensemble (w_j,t_j) turned by any angle; silence.
Fourier: f_k * Z_k=0, Z_k=sum_j w_j e^{ikt_j}. Harmonic k survives iff Z_k=0.
 m=2: survivors: none, or infinitely many (Z_k=0 needs w=1/2 and k(t2-t1)=pi mod 2pi, then t2-t1 is rational).
 m=3, no weight equal to the sum of the others: survivors none, exactly one, or infinitely many. Exactly one if some angle difference is an irrational multiple of 2pi and any record is informative at all.
Proof. Z_k=0 says that sides of lengths w_j close to a triangle; its shape is unique up to reflection. If k,k'>0 survive, k'D=±kD mod 2pi for both differences D (common sign). An irrational D gives k'=k. If all D have denominator q, k survives with k+q. []
So if some silent record is informative: **f(t)=c+A cos(kt-t0)** (almost everywhere; everywhere if f is continuous). The cosine law and the disc come out; neither affinity nor a ball nor conserved clicks is assumed. Then, for continuous records, S<=2sqrt2 (K2.5).
**Continuity is needed for the pointwise statement.** For the example below, silence on one orbit {t+mb} is a two-term recurrence whose solutions are cosines in mb; different orbits may carry different cosines. Records equal to a cosine a.e. but altered on one countable orbit are measurable, silent at every angle, and with antipodal pairs added give S=4 (f0=f1 on one orbit, f0=-f1 on another; include the antipodes in the orbits). Theorem A has no such gap.
Example: angles 0,±b, cos b=-3/5, weights 3/8,5/16,5/16 (Niven: irrational).
Rational case fails: antipodal pairs AND regular triples in all directions leave k=1,5,7,11,...; f affine on each hexagon coset, different on different cosets: f0=f1=cos on coset A, f0=-f1=cos on coset B (may be interpolated continuously, norm of the local vector <=1): silent, S=4 (Lean `hexagon`, check.py). For L-Lipschitz records and denominator q (vertices affine with slope <=2, q>=3): |f-affine|<=(L+2)pi/q, since every direction is within pi/q of one coset.

## P5 Theorem C (sphere: one apparatus, turned in space)
Any one three-member zero-mean ensemble, not collinear, turned by all rotations; silence => f=c+u.n (a.e.; everywhere for continuous f). Regular triples suffice here.
Proof. Degree-l part: a^T D^l(g) v_l=0 for all g, v_l=sum w_j Y_l(n_j); irreducibility: a=0 or v_l=0. The n_j lie on an equator, where Y_{l,m}!=0 iff l+m is even. Even l: the m=0 component is a nonzero constant. Odd l>=3: the m=3 component vanishes only if sum w_j e^{3it_j}=0 besides sum w_j e^{it_j}=0; triangle rigidity gives 2D=0 or 4D=0 mod 2pi for both D, i.e. points on a right-angle grid, whose positive zero-mean triples contain an antipodal pair and a zero weight. []
**Same argument for fields (n = real field direction in R^3):** the remote choice "one of three orthogonal directions, 1/3 each", turned. |v_l|^2=(1+2P_l(0))/3 vanishes only for l=2 (P_l(0)=0 for odd l, >0 or >=-5/16 otherwise). So f(n)=n^T F n: the quadratic click rule itself, from silence alone (a.e. form of Gleason's theorem). For fields in R^2 two orthogonal members are too few (P2 on the doubled circle).

## P6 Existence of a violation
Under Theorem A/B/C, let records exist with f=(1+u.n)/2 for unit u in two orthogonal directions, and let Alice also have the turned antipodal pairs. Choosing the pairs along u0+u1 and u0-u1 gives S=2sqrt2. So the same premise gives (a), the bound and its attainment. Without fully sharp records (contrast V) the maximum is 2sqrt2 V.

## P7 Erasure before the record cannot be the reason (candidate ii refuted)
Let the world's law K, not depending on y, turn Bob's hidden data (any space, random or irreversible K) into t, and let every record of t be silent. Then S<=2.
Proof. The law of t does not depend on x. P(a,b|x,y)=int dt P(a|x,t)P(b|y,t): an ordinary shared variable. []
So the surviving finer data must not be "gone"; they must be unavailable only relative to the reading chosen. Example: turning-symmetric noise on a circle that kills all harmonics >=2 has density (1+2m cos)/2pi, |m|<=1/2, so contrast at most (4/pi)/2=0.64; allowed records then stay below S=2.

## P8 Keeping a record and restoring the carrier (candidate i)
Suppose Bob can record reading 0, and afterwards reading 1 has its undisturbed statistics up to e (total variation given a,x, average). If the pair of records is silent, S<=2+4e.
Proof. (b0,b1') silent and jointly recorded: local model, S'<=2 (Lean `joint_record` pointwise). Only E01,E11 change, each by <=2e. []
Hence silence and S>2 FORCE disturbance e>=(S-2)/4; at 2sqrt2: e>=0.207. If a record could be kept and the carrier restored, repetition would reveal f(n) itself, and silence would give S<=2. Undoing that destroys the record is not affected.

## P9 Premise (b)
T (two successive records) and all products are records of one run; silence of all records contains (b) literally.
