# Proofs, stream A (one author, no reviewer yet; no novelty claimed)
Signs: energy passing in through the boundary, dE>0, dA>0, K>0. kappa>0 is the e-folding rate of weak signals at the boundary, in the clock whose shifts conserve E. "Price" = dE/dA at fixed charges.

## P1. Finitely many values: no price ~1/size for local changes
**Hypotheses.** Cells on Z^d (any graph of bounded degree) with finitely many states. E and A are sums of terms of finite range, taken from finitely many functions. A *move* changes cells only inside a ball of fixed radius s. No bound below, no reversibility, no zeroth law needed.
**Claim.** (a) (dE,dA) takes values in a finite set F, which doesn't depend on the size of the body. So there is d0>0 with: dE=0 or |dE|>=d0, and |dA|<=a0. (b) Take horizons with kappa_n -> 0, each with a move that has dA≠0 and changes no charge. Then for all n with K kappa_n a0 < d0/2 the relative error |dE - K kappa_n dA| / |K kappa_n dA| is exactly 1 (if dE=0) or larger than 1. (c) A neutral transfer with dE≠0 that obeys the relation changes at least d0/(K kappa) contacts, hence ~R of them if kappa~1/R.
**Proof.** dE and dA depend only on the states within s+range of the move: finitely many patterns. This gives F, d0, a0. If dE=0 the error is 1. Otherwise |dE|/(K kappa|dA|) >= d0/(K kappa a0) > 2, so the error is >1. (c) is |dA|=|dE|/(K kappa)>=d0/(K kappa). ∎
*Charged moves:* compare two moves with equal dQ but different dA at one horizon; the difference obeys (b), with d0 for differences.
*Example (computed exactly, w1.py):* the bend count N on the cubic lattice. All 2^18 surroundings of a flip: dN ∈ {-12,-10,...,12}, dA ∈ {-6,...,6}; smallest non-zero |dN/dA| = 1 for every size. A whole layer on face b×c of a box a×b×c has dN=4, dA=2(b+c): price 2/(b+c). So the 1/size is an *average over ~R cells*. It is also different on the three faces: (4,8,16) has 1/12, 1/10, 1/6.

## P2. Transplant: a price can't know a distant size
**Hypotheses.** Any values (real, unbounded). A move u at place v; (dE,dA,dQ) depend on the state only within radius rho of v; dQ=0, dA≠0. Two horizons x, x' agree within rho of v, but kappa≠kappa'. **Claim.** The errors e, e' of the relation satisfy |e|+|e'| >= K|kappa-kappa'||dA|.
**Proof.** dE and dA are the same in both. Subtract. ∎
**With tails.** If changing the state beyond distance s can alter dE by at most G(s), then |e|+|e'| >= K|kappa-kappa'||dA| - G(s). If sizes R and 2R with kappa=k/R share a patch of radius cR, exactness needs G(cR) >= K k|dA|/(2R). So the price must feel changes at distance s at least as strongly as const/s. Any faster decay fails.
**Consequence.** kappa must be *readable in the state at every place where neutral exchange happens*. With finite range that needs a carrier near the boundary (a field with continuous values, or a density). For finitely many values P1 excludes even that.
**Two places at once.** If dE = f(A+dA)-f(A) for all local moves and E, A have finite range, moves u,w far apart give f(A+a+b)-f(A+a)-f(A+b)+f(A)=0: f is affine on the reachable values, kappa constant.
**Settled uniform surfaces.** If a settled boundary has equal local densities and nothing of long range outside, E=f(A,Q) with f(NA,NQ)=N f(A,Q). With dE=K kappa dA+Phi dQ, Euler gives E=K kappa A+Phi Q and kappa is a function of Q/A only. Uncharged: kappa constant. The GR relation for a black hole without rotation or charge has E = 2 K kappa A (kappa ~ A^(-1/2)) and is excluded.

## P3. Fixed flat space: the relation is an inverse-distance law, and only for round boundaries
**Setting.** Net outward signal speed c(x), causal boundary S={c=0}, compact, smooth, c<0 inside, dc/dn=kappa on S, the same everywhere. Extra energy dE at y changes c by -dE·G(|x-y|), in first order. Charges fixed. Space Euclidean, d=3; H = sum of the two principal curvatures.
**Kinematic identity (any law).** kappa·dn = -dc, so **kappa dA = -∫_S H dc dS = dE ∫_S H(x) G(|x-y|) dS(x)**. Nothing about energy is used but its influence on signals.
Hence: relation with constant K ⇔ ∫_S H G dS = 1/K for each S and y that occur. (*)
**Theorem 3a.** For round S of every radius R in an interval and y at the centre, (*) ⇔ G(R)=1/(8 pi K R). Then (*) holds for every y inside too. The background c may be anything with kappa≠0, with any number of charges.
*Proof.* (2/R)·4piR²·G(R)=1/K. The mean of 1/|x-y| over a sphere is 1/R for y inside (Newton). ∎ With c = 1 - mu E/r - q b(r) this is exact along the family: E = R(1-q b(R))/mu, kappa = c'(R), dE = kappa dA/(8 pi mu) - (R b/mu) dq, for any b. *(w2.py, sympy)*
In d dimensions: G = 1/((d-1) K w r^(d-2)), w the area of the unit sphere: the same power as the massless static influence.
**Theorem 3b (round boundaries are isolated).** Let G=1/(8 pi K r) and S: r = 1+eps P_l(cos th), y at distance t<1 on the axis. Then K∫_S H G dS = 1 + eps·l(l-1) t^l/(2(2l+1)) + O(eps²).
*Proof.* dH = (l(l+1)-2) eps P_l; d(dS)=2 eps P_l dΩ; 1/|x-y| = Σ t^m r^(-m-1) P_m, radial derivative on the P_l part -(l+1)t^l. Sum with H=2: [l(l+1)-2 + 4 - 2(l+1)] t^l = l(l-1) t^l; ∫P_l² dΩ = 4pi/(2l+1). ∎ Zero for l=0 (radius) and l=1 (shift), non-zero for every l>=2. Checked numerically for l=1..4 (w4.py, 6 decimals). At the centre the failure starts at order eps²: 0.9998 for l=2, eps=0.1.
**So in fixed Euclidean space no single isotropic influence G gives one K for all round boundaries and for any small l>=2 distortion with energy off the centre.**
**Limits.** G might depend on the background; space might respond; a K that averages over places might survive to order eps² for round-on-average cases.

## P4. Threshold world (SHEET-2)
phi=phi0 on radius R, 0 on radius L, harmonic between: E=2 pi phi0²/(1/R-1/L), kappa=gamma phi0/(R²(1/R-1/L)). So dE/(kappa dA) = phi0/(4 gamma)·1/(1-R/L). One constant for L=∞, one parameter. Not constant over (R,L). Local reason: price per area = (dphi/dn)²/(2H), and kappa=gamma dphi/dn, so one K needs dphi/dn ∝ H.

## P5. When does one K come from a local rule? (response theorem)
**Hypotheses.** (1) E conserved, generator of the clock t. Settled boundaries are labelled by (A,Q); their energy is f(A,Q), smooth. (2) Weak signals bring energy flux P_t >= 0 through the boundary, dE - Phi dQ = ∫P_t dt. (3) The change of A in first order obeys a linear rule, finite order, autonomous in t, near a settled boundary: Σ_{n>=1} l_n(kappa) d^nA/dt^n = -P_t. (4) A is constant before and after (a causal boundary is fixed by its end, so growing solutions are excluded).
**5a.** -l_1(kappa)·ΔA = ΔE - Phi ΔQ. So **the relation with constant K holds ⇔ l_1(kappa) = -K kappa.** *Proof.* Integrate (3); all derivatives of A vanish at both ends. ∎
**5b. Different signals.** If species s has its own l_1^s, then -l_1^s(kappa)=∂f/∂A for each s that can bring neutral energy. So all are equal. *Conservation and "settled states have no other label" force one constant for all species.* ∎
**5c. Uniqueness.** Let L = e^(kappa t) be the clock of signals at the boundary, and P_t dt² = P_L dL² (true for flux quadratic in rates). Suppose the rule has *constant coefficients in L that don't contain kappa* (the boundary, seen in its own clock, has no preferred moment and doesn't know kappa). Then it is K d²A/dL² = -P_L, and -l_1 = K kappa: one K for every kappa.
*Proof.* Shift t→t+s: L→aL, d^n/dL^n → a^(-n) d^n/dL^n, P_L→a^(-2)P_L. Autonomy in t for all a leaves only n=2. K:=its coefficient. Then d²A/dL² = e^(-2kappa t)(d²A/dt² - kappa dA/dt), so K(A_tt - kappa A_t) = -P_t. Use 5a. ∎ Equivalently ΔA=(1/K)∫L P_L dL = (boost charge)/K.
**5d. Generic lattice rule.** Only autonomy in t. If -l_1 is analytic: price = tau0 + K kappa + O(kappa²). The relation at small kappa ⇔ tau0=0. If tau0≠0 the price tends to a constant: dE=tau0 dA. The relative error is tau0/(K kappa) ~ tau0 R.
**5e. Limits.** The coefficient may depend on quantities without weight, such as Q/A or a background field value (as phi0 in P4). Then K does too. In a fixed lattice moved by displacement, dA=H dn vanishes in the flat limit, so price data are ratios of two small numbers (P4) and analyticity fails. 5c therefore needs contacts that are stretched or inserted in place.
**5f. Independence.** Version b of SHEET-3 satisfies (1)-(4) and has l_1≠-K kappa. So conservation, locality, one clock, uniform kappa and no hair don't give the relation.

## P6. Surface-medium world (SHEET-3)
Version a: H=Σh(a_i+D_i/K,q_i), D=-xy conserved. dx/dt=∂H/∂y = -(h_a/K)x, so kappa=h_a/K. Absorption at fixed H: a→a+D/K, exact. So first-order dE=h_a dA=K kappa dA. *But h(a+D/K) already says "a signal's energy is the energy of the contacts it would add": equivalent to 5a.* Second order: spreading evenly lowers Σh for convex h, loss = c·(dA)², c>=0; seen in w3.out. So the first law for settled states is first order only; the rest is heat.

## P7. The multiplier route
If A and Q are protected (only crossings change them) and a settled boundary extremises E at fixed A,Q, then dE=lambda dA+Phi dQ for *all* small changes, with one lambda over the whole boundary (Lagrange). So the *shape* of the law and the uniformity of the price are cheap. If A isn't protected, a settled boundary has price 0 for every allowed neutral change. All content is in lambda=K kappa. P4 and version b are counterexamples to that step.
