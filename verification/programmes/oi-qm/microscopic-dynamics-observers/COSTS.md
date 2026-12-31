# Conservation, resolution and the lifetime of a wave

**#2096 · A × D.** These estimates use [moving-block independence](APERTURE.md#3-when-even-an-unknown-destination-cannot-help). The finite-range real charge exclusion for the selected linear rule is already reported in the [A5 audit, §2](../../substratum/a5-linear-affine-20261104/a5-feas-1049-20261130/A5-DEPENDENCY-AUDIT.md) under ENERGY-INV. The questions here concern nonlinear rules, longer tails, quantitative approximate conservation and stable propagation. Uniform independent slices are a physical hypothesis for a stochastic prediction. They are only a proof device in excluding an identity claimed on every configuration.

**Strengthening during criticism.** The argument in [NONLINEAR](NONLINEAR.md) gives the sharper value $m=2R+1$ even for the two-axis nonlinear class, and the summable-oscillation extension without the stronger tail assumption. The separate weaker proof below remains useful as a control.

## 1. An exact cost of apparent conservation

Use a homogeneous time-independent autonomous law on the cubic lattice with a finite alphabet, nearest neighbors, permutation dependence on the lag and on each neighbor along two axes as in the aperture theorem. Let R be a graph radius. Set

* $m=6R+2$ in general,
* $m=2R+1$ for the linear rule with unit neighbor coefficient in dimension at least two.

Under the stationary independent uniform reference take a real-valued sensor on a radius R ball of both time slices. The sensor may be nonlinear and include the entire local state of a machine. Even an arbitrary finite linear combination of translated sensors, with fixed weights and possibly different sensor functions, has zero autocovariance beyond lag m. This follows by expanding the covariance and applying the result at every displacement. On a torus large enough for a specified lag, the corresponding assertion holds at that lag.

**Exact extensive conservation.** A sum of local real terms conserved on every configuration of every sufficiently large torus must be constant on each of those tori. Apply independence at one lag $m+1$. The variance of the putative charge is zero and uniform counting has full support. For a homogeneous sum, periodic tiling extends constancy to all sizes by scaling the sum by the number of tiles. This excludes a local real continuity law with nonconstant integral on the unrestricted phase space. It does not exclude a modular sum, a conserved quantity on a sector or a boundary difference with constant total. It does not apply to a real lift simply because the symbolic rule has the same displayed form.

**Approximate conservation on the infinite lattice.** Let $Z_t$ denote the centered output, with nonzero variance. Then

$$
\boxed{\frac{\|Z_1-Z_0\|_2}{\|Z_0\|_2}\ge 2\sin\frac{\pi}{2(m+2)}.}
$$

The autocovariance trigonometric polynomial is nonnegative. For example, take the expectation of a squared finite Fourier sum divided by its length and pass to the limit. By the scalar Fejér–Riesz theorem it equals the modulus squared of a polynomial with coefficients $a_0,\ldots,a_m$. Thus the lag-one correlation is the real part of the normalized adjacent coefficient product. It is bounded by the top eigenvalue of the path matrix with half on each off-diagonal, $\cos(\pi/(m+2))$, by the sine basis. Expand the squared difference to get the bound.

Equality holds in the linear class. A site can be assigned the mathematical statistic that sums a centered single-letter reading at the same site from times $-R-1$ through R with weights $\sin(\pi j/(m+2))$, $1\le j\le m+1$ in chronological order. Both time directions are computable from the given patch. All single current letters at distinct spacetime points are pairwise independent by the radius-zero bound for lags at least two, slice independence for lag one and product structure for simultaneous sites. The sine statistic therefore has exactly the indicated drift. Sums over any fixed finite collection of its translates also attain equality. This is a certificate of the best possible **mathematical** drift. No native mechanism for manufacturing those weights is inferred.

For a sum over an entire torus the same one-step bound and attainment apply for homogeneous densities on sufficiently large periods. For lags zero and one, the autocovariance per site equals the sum over relative positions of the corresponding infinite-lattice covariances, since only intersecting dependency regions contribute. Those sums at **every** fixed lag form a positive definite sequence by taking a growing-box variance limit, and vanish for lags above m. Apply the same polynomial proof to this sequence. Finite-volume recurrence causes no problem.

## 2. Even long tails can be excluded

For a continuous real density g on both infinite slices let $\delta_i$ denote its largest variation on changing the two symbols at site i alone. Suppose $\sum_i\delta_i<\infty$. For configurations differing on a finite set define

$$
\Delta_g(x,y)=\sum_z [g(\tau_z x)-g(\tau_z y)].
$$

This is absolutely convergent. For changes on a fixed finite set it is continuous by uniform domination. Call it conserved if it is invariant under applying the same one-tick evolution to both arguments, for all such pairs.

**Linear theorem.** For the selected linear rule above every such conserved increment is identically zero. No restriction on polynomial degree, quadratic form or interaction radius is needed.

Take a nonconstant finite character $\chi_v$ on the pair of slices under uniform product measure. Let
$C(v)=\sum_z \mathbb E[g(\tau_z X)\overline{\chi_v(X)}]$.
For each site i in the support of v, resampling X there independently and uniformly annihilates the expectation with the resampled g. The original term is therefore bounded by $\delta_{i-z}$ with the convention $(\tau_z X)_j=X_{j+z}$. This proves absolute convergence and bounds it simultaneously using any two occupied sites.

Write Y for this independent resampling at one occupied i. Then
$C(v)=\mathbb E[\Delta_g(X,Y)\overline{\chi_v(X)}]$.
Apply conservation. Every term involving the evolved Y still pairs to zero since Y and all its deterministic successors omit the original letter pair at i. Changing variables by the invertible evolution on the other term gives $C(v)=C(M^{-t}v)$ at every t. The same determinant proof applies backwards since $\det(v,M^{-t}v)=-\det(v,M^t v)$. There are two sites i and j of the evolved label arbitrarily far apart. Consequently $|C(v)|$ is bounded by

$$
\sum_z\min(\delta_{i-z},\delta_{j-z})\longrightarrow0,
$$

as seen by discarding the tails outside two disjoint translates of a finite ball. So $C(v)=0$ for all such labels.

To recover the increment, average a single-site replacement against an independent uniform letter pair there. Its conditional mean given X is a continuous function of X. Every Fourier coefficient at a character using the site is the corresponding $C(v)$, while all others vanish by averaging the replacement. Completeness of the finite characters follows from finite Fourier expansion and cylinder approximation. Full support and continuity make the conditional mean zero everywhere. For fixed exterior, differences from the average being zero for each possible value imply that every single-site increment vanishes. Telescope over any finite alteration.

This also detects conservation of the periodized density sum at all large periods. Repeat two backgrounds agreeing outside a finite patch by larger and larger period cells about it. Each finite collection of translated differences converges by continuity. The uncounted tails are uniformly bounded by the number of changed sites times the oscillation tail after lifting all periodic copies and summing over one cell. This holds for the evolved pairs too, since their changed sets grow by at most one layer. Conversely the theorem implies zero cost of every localized excitation. In particular a finite-support soliton cannot acquire a positive real energy from such a conserved density relative to a homogeneous vacuum.

**Nonlinear extension under stronger decay.** For the two-axis law it suffices that $g=\sum_r g_r$ where each $g_r$ has radius r and $\sum_r(1+r)^d\|g_r\|_\infty<\infty$. Dyadic truncations work, for example, if the uniform error of a radius-r approximation is $O(r^{-d-\epsilon})$. Pair the conserved increment of the resampling with any bounded cylinder test on X using a fixed ball of radius S. In the evolved sum the paired difference at each center with $t>3(r+S)+2$ vanishes in expectation by independence after averaging the replacement. The separate product expectations need not vanish. In detail, conditional expectation of the test given Y averages its one altered site and is another radius-S test. The remaining r are at least of order t, and at most $O((t+r+1)^d)$ centers can see the altered site. Hence the remaining absolute bound tends to zero by summability. The conditional-mean argument above now finishes the proof without a linear rule.

## 3. A local defect can be small while the signal dies

For a nonzero centered real observable f of a radius R patch of the two slices let U be time translation and $C$ the average of the $2d$ unit spatial shifts on $L^2$ of the uniform reference. The normalized one-tick wave defect is $D=U f+U^{-1} f-2C f$. With m as in §1,

$$
\boxed{\frac{\|D\|_2}{\|f\|_2}\ge\frac{2}{(m+1)(m+2)}.}
$$

Put $T=m+1$. Run the forced recurrence backwards. With $S_{-1}=0,S_0=1,S_{i+1}=2C S_i-S_{i-1}$,

$$f=S_T U^T f-S_{T-1}U^{T+1}f + \sum_{j=1}^{T} S_{j-1}U^j D.$$

The first terms are orthogonal to f, since they are linear combinations of shifts of late readings. The self-adjoint contraction C has spectrum in $[-1,1]$. The sine formula at $\cos\theta$ gives $\|S_j\|\le j+1$ including the endpoints. Take the inner product with f and sum the bounds.

The order $R^{-2}$ is attainable for the linear rule. Let $b_{x,t}$ be a centered unit-variance single-letter reading. These readings are orthonormal over spacetime. Choose a nonzero smooth real bump supported strictly inside the unit spacetime diamond $\|x\|_1+|t|<1$. Form a weighted sum with coefficients $w(x/R,t/R)$ of $b_{x,t}$. It is a function of the radius-R patch by finite propagation in both directions. Its norm is of order $R^{(d+1)/2}$ by Riemann sums. The wave residual replaces w by a sum of second differences bounded by a constant times $1/R^2$ on $O(R^{d+1})$ sites. Normalize the reading. The construction uses averaging and no propagating mode. The lower bound does not claim an optimal leading constant.

**Continuum consequence.** At wavelength scale L in ticks, let $R=o(L)$ and allow any finite real linear spatial smearing of such readings, even if its support is much larger. The covariance at distinct fixed macroscopic times is eventually exactly zero. For a nonzero stationary mean-square continuous wave process, convergence of these two-point functions, including nonzero limiting variance at zero separation, is impossible. For $R=O(L)$ the covariance must still vanish beyond a finite scaled time, which excludes an undamped nonzero single-frequency covariance persisting indefinitely. General wave packets can leave a fixed detector. The second statement alone does not exclude those. These are ensemble limits for this preparation and these readouts. They do not treat every nonlocal nonlinear decoder, a different scaling of the microscopic cone, or an engineered sequence of nonuniform initial states.

**Controls.** On a ring the infinite-time covariance argument is invalid. In one dimension with coefficient one a translated difference supplies a real conserved sum of arbitrary real functions of that difference. For a zero coupling the lag alone has period dividing four (dividing two modulo two). If a prime dividing q also divides $\alpha$, reduction to that prime has the same recurrence, and sums of an even real function on the current and lag reduced letters give a nonconstant conserved total. This obstruction to the exclusion result includes composite alphabets with both a propagating and a periodic factor. A period or a modular invariant by itself supplies no source of approximation to a continuous charge.
