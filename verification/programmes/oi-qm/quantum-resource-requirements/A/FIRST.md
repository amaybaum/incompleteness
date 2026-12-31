# First independent investigation A

WP-2 QR-WP2-20261229-01. Screened brief only. This is a proposed derivation for checking. No priority claim. Logs and predictions are separate.

## What is being bounded

A classical simulator must reproduce the outcome law of a preparation followed by one freely chosen measurement. I get the following different conclusions under different hypotheses.

* In dimension d, for all pure complex states and finite positive operator valued measurements (POVMs), exact classical information across a one-way cut is at least (d−1) log₂ d in a worst-source sense. Even finitely many preparations and finitely many tests suffice up to arbitrarily small loss. I give a geometric proof by state exclusion. A countable variable-length classical scheme uses d log₂ d + O(d) expected bits, matching the leading coefficient.
* A finite sign-phase and Walsh-basis family in d=2ⁿ has an elementary exact orthogonality bound of (1−h₂(1/4))d−O(log d). A bounded witness and a separate concentration argument give Ω(d) **information** even at fixed TV error. At TV 1/10 the asymptotic coefficient from a single cosine exceeds .08, and sending the sign string costs d bits. A finite modification gives Ω(d) for TV through .171. These statements require only the mean error for independent uniform sign inputs.
* With a constant number m of sign blocks, and only one joint error promise, I get Ω(2^floor(n/m)) at any fixed TV below one. In particular m=5 suffices at TV 1/3. The bound concerns the joint law of the m outputs. No independent errors in the simulation are assumed.
* All these costs are for the classical mediator, including its correlated surroundings. No corresponding assertion about arbitrary microscopic space, speed, entropy density, energy or irreversibility follows without further assumptions.

Here and below logs of information are base two, ln is natural, h₂ is binary entropy. TV is half L1. Positive lower bounds can always be clipped below by zero. Details, constants and limits of the claims follow.

## The cut and its assumptions

Let X be the classical preparation label with prior π, Y the later measurement choice, and Z the reported outcome. Use distributions of interventions chosen independently of the simulator's background random seeds. Assume a common standard measurable classical variable L at a cut after preparation and before choice such that

    P(dx,dl,dy,dz) = π(dx) K(dl|x) ν(dy) B(dz|l,y).

Equivalently for interventions the same K works for all later choices and the outcome is screened from X given L,Y. An arbitrary contextual decoder B is allowed. The outcome assigned to a common projector can depend on the whole measurement. There is no constraint on computational power or on stochasticity. This hypothesis allows unbounded private randomness, continuous descriptions and arbitrarily long calculations. It does not follow from time order alone. In a physical account include bypasses, remote preparing records that are later queried, timing, hidden correlations and any receiver memory needed to screen. In a communication account take L=(R,M) for receiver side information R and message M. If X is independent of R, I(X;L)=I(X;M|R). All arguments below allow independent shared randomness.

For a prescribed target Q(z|x,y) the error is the prior mean of TV(BK,Q) at each pair (x,y). This is the TV of the joint laws with labels retained. Error after forgetting the labels is much weaker. Pointwise guarantees imply the mean promise. Exactness is required per tested input pair up to null events. The finite experiments below avoid exchanging uncountably many null sets. A finite source permits a posterior on X conditional on any L by elementary likelihood ratios.

A lower bound s on I(X;L) forces H(L)≥s and |supp L|≥2^s for a discrete L. Differential entropy has no such role. For a message with independent shared coins R, s≤H(M|R)≤log₂ K for K possible symbols, even if the alphabet depends on R. For a prefix-free description, mean length bounds H(M|R) via Kraft's inequality. With a separately visible end time T the safe inequality is H(M|R)≤H(T|R)+E T for a binary string. A noiseless cut with b bits and S initial receiver bits can contribute at most b+S bits of information. For noisy or adaptive channels the relevant cost is sum of conditional information increments, including any signaling in timing and routing, as discussed below.

## Exact result through state exclusion

A pure state is represented by a unit vector x in complex d-space and an outcome by a positive matrix E with probability x†Ex. A finite POVM has sum of effects I. Fix d≥2 and a finite set D of preparations. For each nonempty subset S consider the convex hull C(S) of projectors yy† onto unit vectors orthogonal to at least one x in S.

If I/d is in C(S), write it as a convex combination of at most d² such projectors. Indeed trace-one Hermitian matrices lie in real affine dimension d²−1 and any longer combination admits an affine dependence permitting removal of a term. This argument also gives compactness of C(S) from compactness of its generators. Scale the combination by d to get a POVM. Every one of its outcomes is forbidden for at least one member of S. Include one such test per excludable S. The menu is finite, although huge.

For almost every l let S(l) be the posterior support. A tested zero of the target probability forces a zero of the conditional response almost surely whenever its preparation has positive posterior weight, by nonnegativity. Simultaneously this holds for the finite menu. Thus I/d cannot be in C(S(l)), since otherwise all responses in its test would be zero and could not sum to one.

**Geometry.** For a nonexcludable S, strict separation gives a Hermitian W of positive trace such that y†Wy≤0 for every y orthogonal to any member of S. For instance, the vector from the nearest point of C(S) to I/d gives a separating linear functional in the trace inner product. Subtract its maximum on C(S) times I. A two-dimensional positive eigenspace would intersect every x-perpendicular hyperplane. Hence after scaling, in an orthonormal basis

    W = diag(1,−b₁,...,−b_{d−1}),   b_i≥0,   Σ b_i < 1.

For each x in S, x₀ cannot vanish, and for all w in complex (d−1)-space,

    |Σ conj(x_i) w_i| ≤ |x₀| (Σ b_i |w_i|²)^(1/2).

This follows by selecting y₀ so that (y₀,w) is orthogonal to x. Coordinates corresponding to b_i=0 must vanish. Optimizing w gives Σ |x_i|²/b_i ≤ |x₀|² with those coordinates suppressed. Conversely this last condition puts the whole perpendicular hyperplane in the nonpositive region. This is a thin ellipsoidal cone, with a common witness for the entire support.

Its normalized Haar probability is at most d^(−(d−1)). To see this, use independent circular complex Gaussian coordinates g_i whose squared moduli are independent exponentials of mean one. The normalized vector is Haar by rotation invariance. The probability is zero for any zero b_i, otherwise

    Pr[ |g₀|² ≥ Σ |g_i|²/b_i ] = Π b_i/(1+b_i) ≤ d^(−(d−1)).

The last step uses concavity and monotonicity of ln(b/(1+b)) and the trace constraint. The supremum is approached by equal b_i tending up to 1/(d−1). At the boundary with that equality a frame can already exclude. See check.py.

**Finite source with a uniform discretization argument.** Take D to be an ϵ-net of the unit sphere and π the weights from nearest-point rounding of a Haar vector u to x. For any such S and its W, choose τ>0 and replace each b_i by b_i+τ. The triangle inequality yields

    (Σ |u_i|²/(b_i+τ))^(1/2) ≤ |u₀|+a,    a=ϵ(1+τ^(−1/2))

whenever x is in S. For any γ>0, outside |u₀|<γ this puts u in the preceding cone with coefficients (b_i+τ)(1+a/γ)². Also Pr(|u₀|<γ)≤(d−1)γ² for 0<γ<1, by the exponential representation giving 1−(1−γ²)^(d−1). Consequently, uniformly in S,

    π(S) ≤ P = (d−1)γ² + [B/(1+B)]^(d−1),
    B = (1/(d−1)+τ)(1+a/γ)².

Take τ=ϵ and γ=ϵ^(1/4), then ϵ→0 with d fixed. The limit is d^(−(d−1)). The divergence of any law supported on S from π is at least −log₂ π(S), by conditioning π on S. Average over l to obtain I(X;L)≥−log₂ P. Taking a supremum over these finite experiments gives the claimed exact bound. No claim that a single finite net attains the limiting constant is needed. The same argument over reals changes the Haar mass calculation, so the stated coefficient uses complex input and general POVMs. A bare projective-only apparatus without a dilation assumption need not implement this menu.

**An exact upper control.** For each j≥1 approximate x by a deterministic unit vector v_j reconstructed from a prefix, with Euclidean error at most ε_j=2^(−j−1)/√d. Any subset of a radius-R ball in 2d real dimensions admits a radius-r cover centered in the subset with at most (1+2R/r)^(2d) centers. Take a maximal separated subset and pack disjoint open radius-r/2 balls around it. Cover the unit sphere at level one at a cost of at most ⌈2d log₂(1+8√d)⌉ bits. At each subsequent level cover the part of the sphere in the previous error ball afresh with at most ⌈2d log₂ 5⌉ more bits per level. Fix all choices beforehand. The decoder recovers all preceding reconstructions from a consistent prefix.

For a POVM (E_o), p_o=x†E_o x, let

    l_{j,o}=max(0, ||√E_o v_j|| − ε_j √tr E_o)²,
    L_{j,o}=max_{i≤j} l_{i,o}.

By the triangle inequality √l_{j,o}≤√p_o. For a bound on their sum, the vector with entries ||√E_o v_j|| has Euclidean norm one since v_j is unit and the effects sum to I. Clipping after subtraction changes that vector in norm by at most ε_j √d. Thus Σ L_{j,o}≥(1−ε_j √d)²≥1−2^(−j). This reasoning also works if ||v_j||≥1. A looser construction with unrestricted ball centers would need an extra precision factor two using the plain triangle estimate.

With C_{0,o}=0, fill increments a_{j,o}≥0 of total 2^(−j) under the ceilings C_{j−1,o}+a_{j,o}≤L_{j,o}, for example in outcome order. This is feasible inductively and C_j denotes the new cumulative vector. Then C_{j,o} increases to p_o by total mass. Independently sample J with Pr(J=j)=2^(−j) before transmitting, send unary J and the corresponding prefix, and draw o at the receiver with probability 2^J a_{J,o}. Prefix consistency gives the exact target. The expected prefix-free length is bounded by

    2 + ⌈2d log₂(1+8√d)⌉ + ⌈2d log₂ 5⌉.

There is no finite worst-case length in this construction. Real arithmetic and the decoder's local computation are uncharged. Mixed inputs can use local sampling of an eigenvector. Exact state preparation or exact POVM computation in a finite physical mechanism is not established by an information upper bound.

For fixed TV δ>0, send one vector from a δ-net on the unit sphere of size ≤(1+2/δ)^(2d). For two unit vectors x,v, the difference xx†−vv† has trace zero and nonzero eigenvalues at most ±√(1−|x†v|²) in magnitude, as seen in their span. A POVM event is an effect between 0 and I, so TV is at most that positive eigenvalue, itself ≤||x−v||. This gives O(d log(1/δ)) fixed-length bits. Even more simply, the finite sign family below costs d bits exactly.

If **the entire** classical L has finitely many atoms, universal exact simulation of even a qubit's pure preparations and rank-one binary tests is impossible. Two distinct rays cannot have identical positive supports because the test for the first ray is certain there and less than certain on the second. There are only 2^|L| possible supports. This support argument alone says little about entropy or the message alphabet with continuously shared coins.

## Scalable finite family and an exact combinatorial route

Let d=2ⁿ, coordinates i in the n-bit cube. Prepare x/√d with x_i in {−1,1}. Later choose a sign mask y and measure in the basis with rows y_i χ_z(i)/√d, χ_z(i)=(−1)^(z·i), dot over the binary field. Orthogonality of characters gives a projective measurement. The conditional law is

    Q(z|x,y) = (Σ_i x_i y_i χ_z(i))² / d².

This uses one uniform superposition, diagonal phases at two different times and Walsh gates. Arbitrary sign tables cost d classical input bits at each end. These are a scalable specification, not a guarantee of small circuits in n. A direct circuit uses one controlled phase per negative entry with controls selecting its index, plus Walsh gates. Each multi-control can be computed and uncomputed with O(n) elementary reversible gates using clean workspace. For a polynomial budget in n one can take d' a power of two of polynomial size ≤2ⁿ and act on log₂ d' of the qubits. The lower bound is then linear in d' in the small-error regime. With a finite classical preparation program of length p and free decoder computation, sending the program always upper bounds one-way cost by p, subject to the existence of a decoder sampler. No superpolynomial lower bound follows from polynomial-length classical preparation labels.

For an exact combinatorial check take d=4q, q a power of two. Restrict to sign vectors whose positive set has size 2q and includes a fixed coordinate. Choose X uniformly from the N=binom(d−1,2q−1) such sets. With y=x, z=0 is certain. For x' orthogonal to x the same outcome is impossible. Two orthogonal inputs cannot share a posterior support. In this slice orthogonality means intersection size q.

If F is a compatible family, for each A in F evaluate the elementary symmetric polynomial of degree q−1 on the indicator variables for coordinates in A except the fixed element, over the binary field. At B in F its value is binom(|A∩B|−1,q−1) mod 2. This equals 1 exactly at |A∩B|=q or 2q. Indeed (1+t)^q=1+t^q modulo two, so the coefficient of degree q−1 in (1+t)^(r−1) is 1 precisely for r a positive multiple of q in range. Hence on F the evaluation matrix is identity. The dimension bound for these homogeneous squarefree monomials gives

    |F| ≤ binom(d−1,q−1) ≤ Σ_{j<q} binom(d−1,j),
    I(X;L) ≥ log₂ N − log₂ binom(d−1,q−1).

The leading coefficient is 1−h₂(1/4)≈.18872 by elementary factorial estimates. The homogeneous bound sharpens the looser count in the controls. At d=8, the small computation gives actual maximum 5, rank 7 and looser count 8. This proof requires only the displayed certainty and exclusion tests. An arbitrarily small error permits overlaps and breaks the argument. The next route handles that problem.

## Robust sign test, one block

Let X,Y be independent *uniform* sign strings of length d. The following arguments use the mean TV error δ and a classical cut as above. Define s=Yχ_Z coordinatewise and T=X·s/√d. Under the ideal law, T has the distribution of V=d^(−1/2)Σ_i U_i for independent fair signs U_i, reweighted by V². Indeed each of d character masks is a permutation of the uniform sign cube and the Born probability for each outcome is T²/d. The mean square of V is 1. Consequently

    q_d(t) = E_Q[−cos(t T)]
           = (d sin²(t/√d)−1) cos(t/√d)^(d−2)
           → (t²−1) exp(−t²/2).

This follows by twice differentiating E cos(tV). In contrast, conditional on L, X and s are independent and the density of s relative to uniform is at most d. For any subset of masks, take a union bound over d possible outcomes. This is the only restriction on Bob's decoding in the following concentration step. A selected mask may be highly biased.

### An auxiliary refinement for the proof

For a later product argument allow m independent uniform blocks, D=md input bits, and one joint L. Write I₀=I(X;L). For any integer k≥1 refine L to A by this mathematical experiment only. Successively choose a real unit vector maximizing the conditional variance of its projection on the current posterior of X, then record the floor of that projection. Fix tie-breaking using a deterministic choice of leading eigenvector. For finite X these choices can for instance use the normalized first nonzero coordinate projection onto the leading eigenspace, defined by matrix limits. The next conditional covariance loses trace in expectation by at least λ−1/4 where λ was its largest eigenvalue. This follows from the law of total covariance, since the chosen projection now varies over an interval of length one. Trace starts at most D. Take an independent uniformly random stopping index in 0,...,k−1, retaining this index and all observations to that point. With K=2√D+2 and λ now the top posterior covariance eigenvalue given A,

    I(X;A) ≤ I₀+k log₂ K,
    E λ ≤ D/k+1/4,       E √(λ/d) ≤ u_m = √(m/k+1/(4d)).

The choice of directions carries no extra information given L and earlier observations. The stopping index is independent of everything originally present. This refinement is generated from X,L with independent randomness, so s is still conditionally independent of X given A and the same density bound holds. No actual protocol is required to reveal the projections.

For μ=E[X|A] and r=||μ||²/D, define Φ(v)=1−h₂((1+√v)/2). Conditional entropy subadditivity and the series

    Φ(v)=Σ_{j≥1} v^j / ((2j−1)2j ln 2)

give E Φ(r)≤I(X;A)/D and E r≤2 ln(2) I(X;A)/D. The series follows by differentiation and integration and extends by continuity to 1. Convexity is termwise. Small information thus controls squared mean, while the refinement controls fluctuations of residual projections. Information alone would allow large posterior covariance in some directions.

### A cube concentration lemma

On a uniform sign cube let f be real and suppose Σ_i(f(y)−f(y^i))²≤B² everywhere, with y^i flipping coordinate i. Then

    ln E exp(a(f−E f)) ≤ a² B²/4.

Here is a derivation to make the constants reproducible. For positive g let Ent(g)=E g ln g−(E g) ln(E g). Tensorization Ent(g)≤Σ E Ent_i(g) follows by writing the entropy chain identity on a product, then applying convexity of the entropy functional to the averaged coordinate. Convexity follows from Cauchy–Schwarz applied to its second derivative E(h²/g)−(E h)²/E g. On a pair, Ent(e^w)≤Cov(e^w,w) by Jensen. The covariance is (e^a−e^b)(a−b)/4 for pair values a,b of w. Convexity of exp bounds this by (a−b)² times the pair mean of e^w divided by 4. Thus Ent(e^{a f})≤a² B² E e^{a f}/4. For H(a)=ln E e^{a f}, integrate (H(a)/a)'≤B²/4 from zero for a>0, then use −f for the other side.

For any selected law of density at most M relative to uniform, Jensen and the two-sided exponential bound imply

    E_sel |f−E_unif f| ≤ B √ln(2M).

Indeed for positive a the bound before minimization is ln(2M)/a+a B²/4. No smoothness of the selector is assumed.

### Conditional characteristic functions

Work first with m=1, d≥16, t=2. At fixed A put W=X−μ,

    φ(y)=E[exp(i t W·y/√d)|A],      c=E_unif φ(y).

The gradient of either real component on Euclidean space has norm at most t√(λ/d) by projection and Cauchy–Schwarz. Each pure second derivative has absolute value ≤t²/d since E W_i²≤1. Taylor on edges of length two then gives the cube bound

    B=2t√(λ/d)+2t²/√d.

Apply the lemma to real and imaginary parts and use the triangle inequality. Averaging also over A gives

    E |φ(s)−c| ≤ L₁ = 4(t u₁+t²/√d) √ln(2d).

Here and in what follows absolute values of complex numbers are moduli. The uniform mean c=E[Π_i cos(t W_i/√d)|A] is nonnegative since |W_i|≤2. Since ln cos v≤−v²/2 for |v|≤1,

    c ≤ E[exp(−a ||W||²/d)|A],       a=t²/2=2.

Now ||W||²/d=1−r−2 μ·W/d. Its conditional mean is 1−r and its variance is at most 4λr/d. There are two useful bounds.

1. The chord on [0,1], with the value at 1 continued horizontally thereafter, bounds exp(−a v) from above on v≥0. Thus c≤b+(1−b)(r+2√(λ/d)), b=exp(−2).
2. A Taylor bound since the second derivative is at most a² on v≥0 gives c≤exp(−a(1−r))+2a²λ/d. For 0≤r≤1,

       exp(−2(1−r))−exp(−2) ≤ (7/8) Φ(r).

   The explicit finite rational certificate for this last scalar inequality is in stronger.py. For a wholly analytic weaker constant, expand the positive series and use the chord plus r≤2 ln(2) Φ(r), obtaining 2 ln(2)(1−b) instead. To reproduce the 7/8 certificate, divide the wanted ratio by r in both numerator and denominator. On each [j/1024,(j+1)/1024] evaluate the positive power series for the numerator at the upper endpoint through degree 19 with remaining sum at most b·2·2^21/21!, and the first 256 positive denominator terms at the lower endpoint. Round upper powers and summands upwards and lower powers and summands downwards at scale 10^16, take b<.135336 and ln(2)<.693148, and cross-multiply. All 1024 bounds are below .868044. At zero the original inequality is equality. The script also certifies the elementary exponential brackets by series.

Under the simulation, the expected witness −cos(tT) given A,s is at most |φ(s)| because the mean displacement contributes a unit complex phase. TV δ can lower a [−1,1] expectation by at most 2δ. Combining yields both inequalities, with q=q_d(2), u=u₁ and K=2√d+2,

    I₀/d ≥ [q−b−2δ−L₁−2(1−b)u] / [2 ln(2)(1−b)] − k log₂ K/d,
    I₀/d ≥ (8/7)[q−b−2δ−L₁−8u²] − k log₂ K/d.

Taking k=⌊√d⌋, the second right hand side tends to (8/7)(2 exp(−2)−2δ). At δ=.1 this is about .08077 bits per sign. A finite rational control even for the weaker first inequality certifies >.055 bits per sign for n=64, δ=.1. These finite estimates are deliberately conservative and can be negative at small d. The case δ=0 of the second bound gives >.309 bits per sign asymptotically for this full family. The slice proof above uses a smaller measurement promise.

The crucial reason a simple large-correlation score could fail is that a decoder can select among d masks, inflating a random correlation by about √ln d for some posteriors. The cosine uses the magnitude of a centered characteristic function. A large unknown displacement changes only its phase. Covariance refinement makes this magnitude stable even against adaptive selection.

## Extending the error regime

Here is a common finite inequality for a higher-harmonic witness or m independent blocks with a single joint TV promise. It only bounds information from below and the constants for many harmonics are very small. Each block has d=2^ℓ, and mℓ≤n. Prepare the product of m independent sign states and allow the product Walsh measurements with independent uniform masks. Unused qubits can be fixed. The simulator may be fully joint. Let

    f(v)=−Σ_h A_h cos(t_h v),     |f|≤1,
    T_* = max |t_h| > 0,     H = Σ |A_h|,     H_+ = max(1,H),
    b_* = Σ |A_h| exp(−t_h²/2),     q_* = Σ A_h q_d(t_h).

Use finite sums, d≥4 T_*², and parameters with b_*<q_*≤1. After observing the labels and outputs, a verifier independently makes a ±1 coin per block with conditional mean f(T_j), T_j=X_j·s_j/√d. This is just a randomized bounded test on the joint data, not an operation required of Bob. In the target law these are independent coins of success probability p=(1+q_*)/2. Set p₀=(1+b_*)/2. For a threshold h₀ let Δ be the probability of at least h₀ successes under Bin(m,p) minus that under Bin(m,p₀).

Use the previous refinement with D=md, u=u_m, K=2√(md)+2. Define

    a_* = T_*²/2,
    L_m = 4(T_* u+T_*² √(m/d)) √ln(2 d^m),
    C_m = (√(2^m−1)/2) H_+^m.

Then an explicit robust bound is

    I₀/(md) ≥ {[(Δ−δ)/C_m − L_m − 16 T_*^4 m/(3d)]/(a_* m)
                − 2u} / (2 ln 2) − k log₂ K/(md).                      (1)

**Proof.** Conditional on A the whole selected mask has density at most d^m. Consider any nonempty subset of blocks, a single frequency for each, and arbitrary frequency signs. Put coefficients θ_j equal to these signed frequencies and zero elsewhere. For W=X−μ the function

    φ(y)=E[exp(i Σ_j θ_j W_j·y_j/√d)|A]

has component gradient norm ≤T_*√(λ/d) since diagonal scaling by the frequencies has operator norm at most T_*. Each pure second derivative is bounded by T_*²/d. Applying the preceding cube argument in md dimensions bounds E|φ(s)−E_unif φ| by L_m. Uniform averaging gives the product of cosines inside the conditional expectation. For |v|≤1,

    0 ≤ −ln cos v − v²/2 ≤ v⁴/3.

Indeed |tan v|≤2|v| on this interval, by |sin v|≤|v| and cos v≥1/2. Integrate tan² v and then tan v−v for v≥0 and use symmetry. Each coordinate here has argument at most 2T_*/√d. The total difference between that product and exp(−Σ θ_j² ||W_j||²/(2d)) is ≤16 T_*^4 m/(3d) by the log estimate and the 1-Lipschitz property of exp(−v) on v≥0. Also, writing R=E||μ||²/(md),

    Σ_j E | ||W_j||²/d−1 | ≤ m(R+2u).

This follows by applying ||W_j||²/d=1−||μ_j||²/d−2 μ_j·W_j/d and the same variance bound using the full λ. Hence the averaged absolute difference of φ(s) from exp(−Σ θ_j²/2) is bounded by

    E_* = L_m + 16 T_*^4 m/(3d) + a_* m (R+2u).

Multiplying by the unit phase of the mean shifts changes no error. Expand any product of the selected blocks' f values into signed complex exponentials. The sum of absolute coefficients is at most H_+^m. Consequently the **conditional** coin moment on that subset, given A,s, differs in mean absolute value by at most H_+^m E_* from the product of

    c_j = −Σ_h A_h exp(−t_h²/2) cos(t_h μ_j·s_j/√d).

These means describe independent comparison coins conditional on A,s, with |c_j|≤b_*. The independence here is only for the comparison law. Both the true conditional and reference moments are evaluated at the same selected s. This avoids wrongly factoring the simulator's coin law.

Expand the indicator of at least h₀ successes in the orthonormal sign monomials on the fair m-cube. The squared sum of its nonconstant coefficients is its uniform variance ≤1/4. Their L1 sum is therefore ≤√(2^m−1)/2. The simulated event probability differs from the comparison mixture by at most C_m E_*. Every comparison product has success probabilities at most p₀, so its upper tail is bounded by that of Bin(m,p₀), by coupling independent uniform random numbers. Contraction of TV under the verifier implies Δ≤δ+C_m E_*. Substitute R≤2 ln(2)(I₀+k log₂ K)/(md) to obtain (1).

**Concrete settings.** For any fixed m and fixed frequencies, k=⌊√d⌋ makes all additive losses vanish except the information term. Thus any fixed strict gap Δ>δ persisting as d grows gives Ω(md) bits. With t=2 alone, p→(1+3 exp(−2))/2 and p₀=(1+exp(−2))/2. For d≥1024 one can use p≥.702, p₀≤.568. This follows from d sin²(2/√d)≥4−16/(3d), cos(2/√d)≥1−2/d and (1−2/d)^(d−2)≥exp(−2), with exponential brackets in product.py. At success fraction .635, taking threshold ⌈.635m⌉, each wrong tail is bounded by 1/(4m·.067²) from the variance. Thus taking m>1/(2·.067²(1−δ)) suffices for any fixed δ<1. The direct binomial computation gives m=10 at 1/3.

For better finite block counts take t_h=h t, h=2l+1, l=0,...,J, and

    f(v)=−g_J(cos(t v)),     g_J(z)=∫₀^z (1−w²)^J dw / ∫₀¹ (1−w²)^J dw.

This ensures |f|≤1. The A_h are proportional to (−1)^l binom(2J+1,J−l)/(2l+1), with sum 1. Differentiate g_J(cos θ) in θ, expand sin^(2J+1) θ by the binomial theorem and integrate. The constant vanishes by odd symmetry and evaluation at θ=0 fixes the normalization. For J=1 the coefficients are 9/8,−1/8. At d≥2^24, J=96, t=2, five.py certifies p≥.757805, p₀≤.585936, hence Δ≥.171869 for one block. Equation (1) gives Ω(d) at δ≤.171. The direct cosine result has much better information constants at δ=.1.

At the same d and J=96, t=39/20, the certified pair is p≥.765829, p₀≤.594855. The five-block threshold of four successes has probability 5p⁴−4p⁵, so Δ>.33804>1/3. This proves the stated Ω(2^floor(n/5)) bound with uniform constants via (1), by setting ℓ=floor(n/5). No optimization claim is made. For reproducibility five.py uses for t≤2 in its listed range the lower bracket

    q_d(t) ≥ (t²−1−t⁴/(3d)) exp(−t²/2)

from the sine and cosine bounds above with 2 replaced by t²/2 in the cosine base. For h≥3, |q_d(ht)|≤(1+h²t²)exp(−(1−2/d) h²t²/2). For h=3 the exponential is at most exp(−16), and for h≥5 at most exp(−40). These conservative uniform brackets also suffice for b_*. The series bounds and binomial tails are rational. Because T_* and H_+ can be large, d≥2^24 here certifies the **tail gap**, not a positive finite lower bound at every such d. Check all losses in (1) before any numerical application.

## Other routes and controls against overinterpretation

### Reliable classical labels and accessible information

With d equiprobable orthogonal preparations and a single readout identifying the label except with average error e, a direct information bound is

    I(X;L) ≥ log₂ d − h₂(e) − e log₂(d−1).

For a uniform n-bit orthogonal label and random later coordinate readout with average bit error e, the bound is n(1−h₂(e)). For the first, condition on whether the guess is wrong, leaving at most d−1 possibilities in that branch. For the second, bound the conditional entropy of each bit by h₂(e_i), sum and use concavity. The receiver's independent coin tosses do not improve the information available from L. If only an upper bound on e is known, use it on the decreasing range up to 1−1/d or 1/2 respectively, otherwise take zero. Pre-revealing the coordinate to the sender reduces the latter task to one transmitted bit independent of n. Trying to extract d independently readable sign bits with constant success bias by this method is unwarranted.

For any pure ensemble in dimension d and POVM, p(o|x)≤tr E_o=d q_o where q_o=tr E_o/d. Thus I(X;O)≤E_x D₂(p(·|x)||q)≤log₂ d, by the divergence decomposition relative to q. Independent random test choices can be conditioned on. For **uniform sign states** there is a sharper bound of log₂ 3 bits even with arbitrary POVMs. Discard zero effects. Here q is the true marginal, and the likelihood ratio for outcome o is V=X†ρX with ρ=E_o/tr E_o. Then E V=1 and

    E V² = 1 + 4 Σ_{i<j} (Re ρ_ij)² ≤ 1+2 tr(ρ²) ≤3.

Jensen under the posterior tilted by V gives E V log₂ V≤log₂ E V²≤log₂ 3. Average over outcomes. This is one-use accessible information. A large classical hidden mediator need not be experimentally readable. The label source entropy is a different quantity again. Taking Y unknown to the source, retaining just one observable outcome, or averaging out the labels does not convert observable entropy to a bound on the hidden resource.

For state count without shared external resources, a separate exact argument gives |L|≥d² for a suitable finite menu. Take preparations and binary tests on the same d² rays consisting of computational vectors and normalized pairwise sums with relative phases 1 and i. Their projectors are a basis of Hermitian matrices from their off-diagonal entries. The matrix of probabilities is their nonsingular Gram matrix. A finite K,B factorization has rank at most |L|. This weaker bound needs few labels but does not directly lower bound entropy or message alphabet in the presence of continuous shared randomness. The rank argument alone would yield only 2 log₂ d bits of capacity.

### Locality and shared resources

A uniform bit X, independent pad R and M=X xor R show I(X;M)=I(X;R)=0 while I(X;M,R)=1. Replacing marginal state counts by independent-site information or summing marginal mutual informations can miss the whole signal. Conversely a message with huge entropy independent of X carries no preparation information. If a preexisting receiver record R is correlated with X, only the excess s−I(X;R) is necessarily transmitted via M. This follows by the chain rule. No universal lower bound on an isolated system's own entropy follows from a cut bound without geometric control of its surroundings.

For a more direct correlation test, give the two sides a maximally entangled d-dimensional pair and let them measure in signed Walsh bases labelled by x,y. The target joint law is

    Q(a,b|x,y) = d^(−1) Q_sign(a xor b|x,y).

This follows by multiplying the real basis entries in the maximally entangled amplitude. Both marginals are uniform. In a classical one-way simulation Alice can generate a and the message, send a additionally in n bits and let Bob report a xor b. Contraction of TV gives the single sign task. Thus the one-way classical message must carry the corresponding cut information lower bound minus at most n bits of communication cost, with shared randomness independent of the settings. More precisely I(X;M|R)≥s−n since H(a)≤n. This does not bound interactive cost by the same proof.

A separate local impossibility uses binary settings u,v and outputs a,b with win condition a xor b = uv. For deterministic local responses the xor of the four left sides is zero while that of the right sides is one. Independent shared randomness and local coins give mixtures so that mean win is at most 3/4. On the real two-qubit maximally entangled state take Alice observables Z,X (Pauli matrices) and Bob observables (Z±X)/√2. Products have expectation (−1)^(uv)/√2 by direct matrix multiplication, assigning the two signs to v=0,1. Thus TV below (√2−1)/4 averaged over uniform settings excludes classical local screening with measurement independence, regardless of the size of shared randomness. This is a locality conclusion, distinct from the communication conclusion. A setting-dependent hidden distribution or a nonlocal no-signalling box need not obey the local mixture constraint. Operational no-signalling by itself does not enforce it.

### Attacks on the cut, error model and time scaling

* **Context and setting leakage.** The proofs allow arbitrary dependence on the whole choice at decoding. They fail if K depends freely on the later choice. Given y in advance, x can sample and send just z in log₂ d bits in the Walsh experiment. The same bypass works with a backward query of d classical bits followed by a short forward answer. Thus no unrestricted two-way or forward-only cost with free queries follows here. A source retaining x can answer late queries from that record, which must be charged if the cut is to screen X. If the law is π(x)ν(y)K_y(l|x)B(z|l,y), replace K_y by its ν-average. The additional mean TV is at most E_{x,y}TV(K_y,K), hence at most √(ln(2) I(L;Y|X)/2) by the divergence inequality and Jensen. For the inequality, coarse-grain to the event attaining TV and use that binary divergence in nats as a function of the first probability has second derivative ≥4 and vanishes to first order at equality. This repair preserves the marginal X,L. Approximate decoder screening measured by an averaged kernel TV adds its own error by the triangle inequality. Input dependence between X and Y must be treated separately. The uniform product witnesses do not apply to arbitrary subsets of input pairs.
* **Failures.** If failure probability averaged over the experiment is α and the successful conditional law at each input has TV ≤β, replacing failures by any fixed output gives mean error at most α+(1−α)β. This includes ordinary flagged failures in the robust test. With success fixed upstream and encoded in L, if each x succeeds with probability at least p, a stronger conclusion is possible. Suppose the conditional success channel meets the relevant simulation promise for the original π. Let P be total success. The success prior is a mixture with weight p/P on π. For that fixed successful channel mutual information is concave in the input prior, as can be seen by retaining the mixture index upstream and applying the chain rule. Thus I(X;L)≥P I(X;L|success)≥p s, where s is the bound for the conditional channel run on π. This includes exact successful simulation with context-independent upstream heralding. A late outcome-dependent abort cannot be conditioned away in this manner. In the finite sign task one can guess y before the choice, simulate for that guess and abort if wrong. Conditional agreement is exact with tiny success probability. A mean error promise on an unrelated distribution, such as a source always preparing the same x, also gives no uniform information requirement.
* **Observable precision.** TV controls all events for one context, including the verifier tests. Uniform absolute error ε per outcome gives at best dε/2 TV for d normalized probabilities. Coarse marginals or a fixed incomplete menu need separate bounds. Perfect zeros cannot be used as exclusions under arbitrarily small positive TV. Conversely the exact d log₂ d bound cannot hold uniformly at fixed positive TV because of the one-net upper bound. A single preparation and one delayed test are the model. No requirement of noncontextual or nondisturbing repeated measurement was used.
* **Causal capacity.** Suppose a region starts with receiver information R and ends with a record sufficient for decoding. Order all new incoming classical variables U_i, including received control signals and time labels. With receiver-side independent random seeds included from the outset, the chain rule bounds available information by I(X;R)+Σ I(X;U_i|R,U_{<i}). If a link has a uniform conditional information bound c_i per use, this is ≤I(X;R)+Σ c_i. For b_i-bit symbols use c_i=b_i. For a memoryless noisy link, the conditional Markov chain through its input gives at most its Shannon capacity per use, even with past feedback, when the noise is fresh. Applying a one-way lower bound additionally requires that the resulting record is before the test choice and screens all later paths. If storage at a spacelike cut consists of N classical sites each of cardinality ≤q and there are no uncharged bypasses, then N log₂ q≥s. Geometry or propagation speed is needed to turn that into a size, time or flux bound. For a bottleneck of B bits per time step, T steps and initial information s₀, the implication is BT+s₀≥s under the same screening hypotheses. Infinite precision, unconstrained long-range influences and unused external memory invalidate simple cell estimates.
* **Delay and duration.** If one common preparation can face the same independent menu at any of T later times, then at each relevant cut the complete surviving information must be at least the bound for that menu, provided the continuation screens. For different time-specific source ensembles an information claim need not add. For a common source the repeated storage requirement can bound a sum of memory occupancies, but need not require fresh transmission each step. A retained classical record copied forward noiselessly suffices indefinitely. A closed Markov memory contracting mutual information by a factor η<1 per step would instead need initial information at least s/η^T. No such contraction is imposed by the problem. For r genuinely independent preparations still simultaneously queryable, I(X₁,...,X_r;L)≥Σ_i I(X_i;L) by independence and conditional entropy subadditivity. Each marginal promise then costs separately, even when just one index is selected late. Repetitions on the same prepared label are not independent new inputs.
* **What is indispensable.** Classical positive normalized kernels, independently controlled preparations and later choices over the indicated menus, a sufficient causal record, and the stipulated statistical accuracy do the work. Entropy, cardinality, channel budgets and locality require their respective additional interpretations. There is no microscopic reversibility, linearity, global finiteness, energy-per-bit assumption, or inference of a unique microscopic dynamics. Quantum amplitudes enter only as the target operational laws. A genuine quantum mediator is outside the classical factorization. No classical lower bound here proves quantum emergence or rules out every classical ontology.

## Scope of the first pass

**Exposure.** Only BRIEF.txt, own derivations and standard mathematical knowledge. No papers, repositories, other investigators' work, search services or network access. The only outside task information after assignment was a time reminder without findings. Named precedents from memory for later independent verification include Frankl–Wilson modular intersections, distributed Deutsch–Jozsa and quantum fingerprinting, Montanaro on distributed Fourier sampling, hidden matching (Bar-Yossef, Jayram and Kerenidis), quantum random access codes (Nayak), state exclusion and antidistinguishability including Pusey–Barrett–Rudolph, ψ-epistemic simulation and communication work of Montina, classical entanglement simulation by Brassard–Cleve–Tapp and Toner–Bacon, and the Bell–CHSH and Holevo bounds. The concentration argument uses familiar log-Sobolev and entropy methods and the variance refinement resembles correlation rounding. These are search leads, not checked bibliographic or priority claims. No external result with a specialized constant is needed for the proofs above.

**Failures and changes of approach.** The exact support proof is discontinuous in error. A direct attempt to infer a robust bound by pairwise orthogonality tests fails because tiny nonzero response probabilities can allow every posterior support to overlap. The rank proof does not control information under public randomness. Looking only for large Walsh correlation does not control a selected mask's shift. I switched to centered characteristic functions. Replacing second moments by products of marginal expectations would have assumed the missing conditional independence of the simulator's outputs. The signed harmonic comparison uses full conditional moments instead. A preliminary approximation estimate with unconstrained ball centers lost a factor two in precision. Restricting the net centers to the unit sphere and bounding the norm of the whole probability-amplitude vector repairs that estimate. In the checks the timing executable was absent, so shell timing was used. No test assertion failed.

**Verification.** PREDICT.md was started before running checks and its additions preceded their respective followups. Run ./check.py, ./product.py, ./stronger.py and ./five.py, all standard Python 3. The captured outputs are RESULTS.txt, PRODUCT.txt, STRONGER.txt and FIVE.txt. CPU footers will vary. The first script checks a rational boundary frame and a strictly interior witness, one rational four-dimensional example with zeros and alternating approximation errors through 12 levels, the binary polynomials over every intersection size for selected d, and the full d=8 independence graph. Its Walsh masses are exact. Its floating-point sections compare moments, selected posterior bounds and asymptotic constants numerically. The latter do not prove inequalities. The other scripts use integers or fractions for the mathematical checks. They certify the indicated series, scalar grid and threshold constants, not the general theorems. The t=2 and J=96 five-block result is recorded alongside the t=39/20 choice. Only selected block thresholds were examined. There is no lower bound here on how many blocks a different argument would need.

**Confidence and limitations.** High confidence in the elementary cut, exclusion, prefix sampler and finite combinatorial statements. Moderately high confidence in the robust information argument, with independent proof review warranted especially for conditioning, the refinement index, tensorization, the absolute conditional moment comparison and constants in (1). The finite certificates have not been externally reproduced. No efficient algorithm is promised for finding the menu or separating witnesses, or for implementing real-valued sampling. There is no physical per-site bound without a separate finite capacity or noise model. No claim about optimal leading constants at fixed positive error, interactive fixed-error complexity, exact bounded worst-case messages with continuous shared coins, or universality of the choice model.

**Next question.** Can a uniform one-way information lower bound linear in the full d at TV 1/3 be obtained using richer single-system measurement menus, or is there a sublinear simulation for the finite sign family at that error? A second useful check is whether the exact exclusion coefficient survives a restriction to projective tests with no extra ancillary dimension. Assess these separately from the operational question of which controls and causal cuts a given candidate physical model actually supplies.
