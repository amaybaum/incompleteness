# FIRST.md - written from STATEMENTS.md only, before opening returns/. Programs: my/f1..f6.py

W1 TRUE (q >= 2). M=[[A,-1],[1,0]] over F_p[z^+-]. If diameters <= D infinitely often, pigeonhole gives M^T s = z^k s, s != 0. Eigenvalues lam^+-1, lam+1/lam=A,
 so z^k+z^-k = C_T(A), C_T monic of degree T (Dickson). k=0: A algebraic over F_p, false. k!=0: C_T(A) has the full cube symmetry, z^k+z^-k does not for d>=2. Composite q: multiply s
 by an integer until it is nonzero and killed by a prime p; then it is a F_p state. Even diameter -> infinity. d=1 fails (k=1 mover). Caveat: only the DIAMETER grows;
 at t=p^n the support is again few cells (checked, q=2: 5464 cells at t=64, 2356 at t=81). "Every background", since linear.
W2 First half TRUE (E_B=<x,Bx>+<x',Bx'>-<x,BAx'> for symmetric B; <x,Bx'> for antisymmetric B). "Only mod q": TRUE for d>=2 but needs a proof: a real-valued
 finite-range translation-invariant additive density expands in characters; conservation permutes characters by M^T; finite range forces a finite orbit; by W1 only the zero character. FALSE for d=1:
 the number of cells with x_t(i)-x_{t-1}(i-1) != 0 is an integer-valued exactly conserved local count (checked q=5). Statement must say d>=2 and finite range, translation-invariant, additive.
W3 TRUE, near-trivial: blocks of M^t are U_t(A), symmetric. Hidden: A fixed in time, symmetric; R and T include BOTH time layers (or conjugate layers); same elapsed time; rest of world known (rank = learnt).
 Also true for information with uniformly random rest (nullity theorem + reversal), and then symmetry of A is not even needed (300/300 random nonsymmetric A). Block rank fails for nonsymmetric A (165/300).
 Over Z_q composite use image size, not rank. Interpretation "back-action" is a name: it is reciprocity of the Green function; it says nothing about a reader prepared in a known state, nor that the read quantity itself is disturbed.
W4 TRUE for states in Z^n, explicit (monic) finite-memory laws. char. polynomial monic in lam with integer Laurent coefficients, all |lam|<=1 on the torus -> Mahler measure 0 ->
 Kronecker/Boyd/Lawton/Smyth: product of cyclotomics in monomials -> lam = root of unity * z^(k/a): dispersion exactly linear, finitely many velocities k/a. Hidden: growth measured on the complexified law; velocity 0 is isotropic;
 not for mod-q laws, nonlinear laws, coarse-grained means (the node rule itself has sound), rational coefficients. The corollary is about exact linear laws only.
W5 Reversible (node map an involution, branch S preserved), sum a^2, S: TRUE. "Units straight when alone": only values m not divisible by d (m=2, d=2 scatters). Decay k^2 t/8: NOT a property of the rule but of the state:
 needs a random background with S mod d uniform and no node correlations. Averaged collision with divisibility fraction f gives (1/f-1)k^2/8 on axis (eigenvalues computed). Simulation d=2: hot background (sigma 2) .120-.130 k^2; cold (sigma .35) .21 k^2.
 On the DIAGONAL decay is exactly zero. If every S is divisible there is no decay at all (unitary wave equation).
 UNWANTED INVARIANTS (exact): (i) for every line along axis i, sum of a_{+i}-a_{-i}; (ii) for every sign choice eps in {+-1}^d, the sum over each hyperplane eps.x=n of sum_i a_{eps_i e_i} moves rigidly one hyperplane per step
 (node map keeps it: d*S/d - rest). Checked exactly. So every plane wave along a diagonal is undamped for ever, for all states; shear along an axis never decays; the two sublattices x+y+t even/odd never interact.
W6 As worded FALSE/ill-posed: "one on each cell with zero sums" is impossible; one unit per cell flies apart (checked). Correct: one unit per SIDE, two per occupied cell on opposite corners, opposite values; energy 4m^2, period 2: true.
 Destruction: only for the right arrival phase (1 of 2); m=1: unit of one sign leaves unchanged, the other sign on the same line does NOT leave unchanged; m=2: both do.
 The bit numbers need a protocol: waiting time, prior, readout. Background destroys the ring at rate about 4 rho per step (measured .64,.45,.21 vs exp: .67,.45,.20), so "for ever" holds only in vacuum; lifetime 25 steps at 0.01, 250 at 0.001. No finite information number without the time.
 It is a one-shot fuse: a blank ring and an unread destroyed ring are both unstable against background.
W7 First sentence TRUE: at the first node where devices could differ, both collide -> (d-1)(v+a_-c)=rest -> v=v'; one collides, other not -> differ mod d; neither -> no trace. Hidden: same device, line, time, single carrier.
 Second sentence TRUE only because of "at every node". The natural reading (sign of a unit cannot be read without changing it) is FALSE in d=2. Explicit counterexample (two independent codes):
 device: value -1 at (0,0) going +x; -2 at (1,1) going +y; +1 at (2,2) going -y. Carrier v=+-1 at (-1,1) going +x. For both signs the carrier leaves on its own line, on time, with its own value (checked to t=200, everything
 diverging), and the device ends in different configurations. For v=-1 the slot is empty for one step and refilled. For d>=3 even the literal version does not apply (1 != -1 mod d).
W8 Numbers right, inference wrong or empty: speed 1 of the causal bound holds only along axes. The bound is the L1 ball, whose Euclidean radius along the main diagonal is 1/sqrt d = the sound speed. Units exist only along axes.
 A common limiting speed is not refuted by a slower sound (a relativistic radiation fluid has exactly 1/sqrt d). What fails is isotropy of the bound and of the units. d=1: all equal.
