# Causal geometry and finite observation capacity

**Goal link (§A.47).** Determine for #1602 whether geometric accessibility supplies a finite bound on distinguishable records, and what a bound for material observers would require from a physical record model. [Research issue #1602](https://github.com/amaybaum/incompleteness/issues/1602) · [Owner authorization](https://github.com/amaybaum/incompleteness/issues/1602#issuecomment-7240992376)

**Basis.** This paper follows the plan at 3acdc2ba8d69a113038dd8c464b0e5f48ace9095, independently accepted at that commit. The OI source snapshot is main at feca0cd4368d8845ea9570f77844df19098b81d8. This result awaits its own independent review. [Exact plan](https://github.com/amaybaum/incompleteness/blob/3acdc2ba8d69a113038dd8c464b0e5f48ace9095/verification/audits/foundations/unify-capacity-20261128/PLAN.md) · [Plan review](https://github.com/amaybaum/incompleteness/pull/1603#issuecomment-7241173015) · [Main pin](https://github.com/amaybaum/incompleteness/commit/feca0cd4368d8845ea9570f77844df19098b81d8)

**Result.** One fixed Minkowski causal diamond admits $N$ robust timing records across alternative ideal pulse trials for every finite $N$. Its waist area, duration and marked trajectories are the same for every protocol. Thus no finite bound depending only on the diamond holds across this ideal family. The construction requires finer timing and more distinguishable memory settings as $N$ grows. A bound for material apparatus remains a separate physical question.

## 1. Timing records in a fixed causal diamond

Work in $3+1$ Minkowski spacetime with $c=1$. Write $r=|\mathbf x|$. The diamond with tips $p=(-T,\mathbf 0)$ and $q=(T,\mathbf 0)$ is

$$
D=J^+(p)\cap J^-(q)=\{(t,\mathbf x): |t|+r\le T\}.
$$

The waist is the sphere $t=0$, $r=T$, with area $4\pi T^2$. The receiver on $\mathbf x=\mathbf 0$ measures proper time $t$ from the midpoint of the tips and has tip-to-tip duration $2T$. Put the parallel emitter at $\mathbf x=a\mathbf e_1$ with $0<a<T/8$, where $\mathbf e_1$ is a fixed spatial unit vector. Both trajectories lie in the interior of $D$ for $-T/2\le t\le T/2$, since $|t|+r\le T/2+a<T$. The emitter preparation at $-T/2$ and receiver readout at $T/2$ therefore fit in one fixed window of duration $T$ in this frame.

At the preparation, set the ideal emitter to fire at $s\in(-T/4,T/4)$. The single inward pulse follows

$$
\gamma_s(\lambda)=(s+\lambda,(a-\lambda)\mathbf e_1),\qquad 0\le\lambda\le a .
$$

Its tangent is future-directed and null. The entire segment obeys $|t|+r\le |s|+a<T/4+a<T$, including the emission and reception events. The receiver sees it at $\tau=s+a$. Every $\tau$ in the fixed detection interval $J=[0,T/4)$ is possible because $s=\tau-a$ lies in the allowed emission interval. The receiving worldline then carries the stipulated record to the readout at $T/2$ inside $D$.

For one given $N\ge 1$ set $\delta_N=T/(4N)$. Use the same record map $R_N$ across all the preparations. It returns $k$ for a reception in $[k\delta_N,(k+1)\delta_N)$, with $k=0,\dots,N-1$, and uses a separate outcome for reception outside $J$. The preparation

$$
s_k=(k+\tfrac12)\delta_N-a
$$

gives arrival at the center of bin $k$. If the registered time differs from the ideal arrival by any $e$ with $|e|\le\delta_N/4$, it lies in $[(k+\tfrac14)\delta_N,(k+\tfrac34)\delta_N]$, inside the same bin. All $N$ bins have admissible witnesses with the required margin, so $C_N=N$. Since $N$ is arbitrary and $D$ is fixed, $\sup_N C_N=\infty$. Each trial has one pulse and retains one symbol. At each resolution $C_N$ counts the distinct outputs across alternative preparations.

With one bin width $\Delta>0$ held fixed, truncate the last bin at the right edge of $J$. There are $\lceil |J|/\Delta\rceil$ receipt bins and at most one additional outcome. This ceiling holds at any timing margin. The center of every full bin is robust to errors of magnitude at most $\Delta/4$. A truncated bin of positive width $\rho<\Delta$ has a robust interior witness at that same error budget exactly when $\rho>\Delta/2$. Indeed the allowed registration interval has length $\Delta/2$ and must fit in the half-open bin. When $|J|/\Delta$ is an integer, the receipt ceiling is attained with the quarter-bin error budget.

## 2. The first missing physical record link

The trajectory's proper time gives an exact parameter for the rule $R_N$. For a material realization on this supplied geometry, the first missing step is a calibrated clock model coupled to emission and detection that justifies the total timing error budget $T/(16N)$. This budget includes variations in launch and propagation as well as reception. Retaining the label would also require $N$ reliably distinguishable settings of the material memory. The proof stipulates timing and retention, with the probes' stress-energy omitted. Finite storage or a lower bound on achievable timing uncertainty could restrict the admissible family. Deriving such a restriction from gravity calls for a physical relation between the recording capabilities, the available time and energy, and the backreaction from the signal and apparatus, including its supports. A fixed alphabet, number of recording steps, observation duration and timing accuracy are separate inputs.

UNIFY-1A formulates observation as a record map on allowed histories. The present histories vary the firing time within a fixed geometry. UNIFY-1B locates the missing native source-conditioned clock-rate and record maps in its weak-field branch. Supplying the metric here leaves that native derivation open. In Main §1.2, finite visible capacity enters through the observer definition, and §3.4 starts its equivalence theorem with a finite alphabet and horizon. GR's area-calibration route takes H-count, H-slope and the specified horizon and frame conditions as inputs. The classical test uses the waist area only as geometry. [UNIFY-1A §2](https://github.com/amaybaum/incompleteness/blob/36e819c33efc53090d675e9e7b9cab9e9c984371/verification/audits/foundations/unify-1a-20261126/UNIFY-1A.md#L24-L40) · [UNIFY-1B §1](https://github.com/amaybaum/incompleteness/blob/12069ab06e4fa837ba012b290c39468e3aa614c0/verification/audits/foundations/unify-1b-20261126/UNIFY-1B.md#L9-L21) · [Main §1.2](https://github.com/amaybaum/incompleteness/blob/feca0cd4368d8845ea9570f77844df19098b81d8/papers/Main.md#L42-L60) · [Main §3.4](https://github.com/amaybaum/incompleteness/blob/feca0cd4368d8845ea9570f77844df19098b81d8/papers/Main.md#L556-L574) · [GR §2.3](https://github.com/amaybaum/incompleteness/blob/feca0cd4368d8845ea9570f77844df19098b81d8/papers/GR.md#L54-L88) · [GR §3.2](https://github.com/amaybaum/incompleteness/blob/feca0cd4368d8845ea9570f77844df19098b81d8/papers/GR.md#L144-L160)

## 3. What the null-cone argument uses

The external source is Venkatesa Chandrasekaran's *An algebraic quantization of gravity from the null cone*, arXiv:2611.34924v1. Section 5.2 concerns a clock-restricted sector of its proposed quantization of four-dimensional vacuum GR. [Version record](https://arxiv.org/abs/2611.34924v1) · [Official PDF](https://arxiv.org/pdf/2611.34924v1)

### From focusing to bounded area

On the expanding vacuum generators of §3.2, Eqs. (3.25)–(3.28) give the cap-normalized affine clock. With the cap at area-radius fraction $\epsilon$ and the waist at fraction one, the clock reads $u_*(y)=\varrho_S(y)\int_\epsilon^1 e^{\Xi_y(v)}\,\mathrm dv$. The nonnegative integrated shear $\Xi_y(v)$ gives $u_*(y)\ge (1-\epsilon)\varrho_S(y)$. Here $\varrho_S^2$ is the area density relative to the reference solid-angle form. Weight by $\varrho_S$ as in Eq. (3.28) and use Cauchy–Schwarz on the reference sphere, of measure $4\pi$, to obtain

$$
\bar u_* \ \ge\ (1-\epsilon)\frac{\mathcal A}{\int_S\varrho_S\,\mathrm d\Omega}
\ \ge\ (1-\epsilon)\sqrt{\frac{\mathcal A}{4\pi}} .
$$

The area-radius coordinate in this derivation presupposes the expanding part of a regular null cone. For the smooth flat cone of §1, the shear vanishes and the vertex-normalized affine reading at the waist is $T$. This saturates the smooth-vertex case $\epsilon=0$ and keeps the geometric clock fixed across the trials. The receiver's timestamp for each pulse is a proper-time reading along its timelike line. Section 3.6 supplies the classical matching of metric and connection data across a cut with the identified frames. [Eqs. (3.25)–(3.28)](https://arxiv.org/pdf/2611.34924v1#page=15) · [Classical matching, Eq. (3.62)](https://arxiv.org/pdf/2611.34924v1#page=23)

Sections 4.1–4.2 introduce canonical quantum commutators, a Gaussian incoming state and its chosen pure extension. The resulting GNS representation is type I and has infinite-dimensional $\mathcal H_\omega$ before the clock restriction. The positive clock form in Eq. (4.27) enters the clock spectral projection $P_D=\mathbf 1_{[0,\ell]}(\widehat{\bar u}_*)$ of Eqs. (5.1)–(5.2), with $\ell$ the maximum allowed reading. In Eq. (5.21), positivity and the clock's commutation with area yield

$$
\mathcal H_D=P_D\mathcal H_\omega,\qquad
0\le P_D\widehat{\mathcal A}P_D
\le \frac{4\pi\ell^2}{(1-\epsilon)^2}P_D .
$$

This bounds the spectrum of a particular operator in the projected space. Turning a bounded spectral interval into a rank constraint requires another input, since the interval can support arbitrarily large multiplicity. [§§4.1–4.2](https://arxiv.org/pdf/2611.34924v1#page=25) · [Eq. (4.17)](https://arxiv.org/pdf/2611.34924v1#page=29) · [Eq. (4.27)](https://arxiv.org/pdf/2611.34924v1#page=31) · [Clock projection](https://arxiv.org/pdf/2611.34924v1#page=35) · [Eq. (5.21)](https://arxiv.org/pdf/2611.34924v1#page=39)

### The finite-dimension argument and its closed-cut premise

The analytically continued corner boost in Eqs. (5.22)–(5.25) gives $W=C_b^\dagger C_b=f_b(\hat s)e^{-\hat s}$ on $\mathcal H_D$, with $\hat s=\widehat{\mathcal A}/(4G_N\hbar)$. The Gaussian $f_b$ is strictly positive on the allowed interval $0\le \hat s\le s_*=\pi\ell^2/[G_N\hbar(1-\epsilon)^2]$, so Eq. (5.30c) gives $mI\le W\le I$ for some $m>0$ at fixed parameters. Under the hypothesis of infinite dimension, a finite partition of the area spectrum has a band whose spectral subspace has the full Hilbert dimension. The cycle grouping in §5.2 and Appendix D.2 then puts at most one basis vector outside that band in each cycle. Narrowing the band and increasing the cycle length controls the boost response uniformly for the finite unions of cycles. [Eqs. (5.22)–(5.25)](https://arxiv.org/pdf/2611.34924v1#page=39) · [Eqs. (5.30)–(5.32)](https://arxiv.org/pdf/2611.34924v1#page=41) · [Appendix D.2, Eqs. (D.22)–(D.26)](https://arxiv.org/pdf/2611.34924v1#page=72)

The uncut sign uses the boost response of two smeared graviton insertions about a smooth Einstein solution with admissible clock reading. The hierarchy in Eq. (5.26) places the Planck length below the smearing width, separation and corner radius, with the latter small relative to the curvature radius. Appendix D.2 estimates the difference from the freely falling vacuum response in this regime, using an intermediate scale $B$ with $d\ll B\ll b$. Eqs. (5.37)–(5.38) compare a positive unnormalized uncut amplitude $Z[X]$ with nonpositive $Z_P[X]$ for every nonempty finite union of cycles. The contradiction follows if closing the cut gives $Z[X]=\lim_P Z_P[X]$ with the same insertions. [Eqs. (5.26)–(5.29)](https://arxiv.org/pdf/2611.34924v1#page=40) · [Appendix D.2, Eq. (D.36)](https://arxiv.org/pdf/2611.34924v1#page=73) · [Eqs. (5.37)–(5.39)](https://arxiv.org/pdf/2611.34924v1#page=43)

Eq. (4.29) expands an open amplitude between fixed external vectors. Its absolute convergence bound in Eq. (4.30) is the product of the norms of those two vectors after unitary evolution. Let $I_P$ be the finite set of orthonormal basis labels selected by $P$. In the closed contraction, the unnormalized vector used in Eq. (D.22) is $\sum_{i\in I_P} C_b|i\rangle\otimes|i^*\rangle$. Its norm squared is $\operatorname{Tr}(PW)\ge m\,\operatorname{rank}P$, since the reflected vectors are orthonormal. Thus an exhaustion in the hypothetical infinite-dimensional space increases the normalization without bound. Strong convergence of $P$ suffices for the fixed-vector matrix elements. The signed, unnormalized closed contractions require a separate convergence argument. [Eqs. (4.29)–(4.31)](https://arxiv.org/pdf/2611.34924v1#page=32) · [Eq. (5.30c)](https://arxiv.org/pdf/2611.34924v1#page=41) · [Eq. (D.22)](https://arxiv.org/pdf/2611.34924v1#page=72)

Section 5.2 invokes diffeomorphism invariance and gluing to identify that limit with the uncut amplitude and cites Eq. (4.29). Appendix E.1 states cut invariance for allowed configurations, and its condition 5 requires finite closed contractions for preparations smeared with compactly supported functions of the energy or boost generator. Appendix E.3 writes the closure as a trace in Eq. (E.15) and checks covariance of the clock projection in Eq. (E.16). Its finiteness check in Eq. (E.17) uses $d_D<\infty$ directly from Eq. (5.39c) and chooses the smearing to be the identity on the bounded boost spectrum. The AdS check uses the bounded-energy ranks of Eq. (5.46). Applying Eq. (E.17) to establish the closed-cut limit before proving finite dimension would therefore reuse the diamond conclusion. On the cited passages, the §5.2 inference is conditional on identifying the cycle-exhaustion limit with the uncut amplitude at fixed insertions, and on the smooth-background sign estimate in its stated regime. [Classical cut matching](https://arxiv.org/pdf/2611.34924v1#page=23) · [Closed-cut argument](https://arxiv.org/pdf/2611.34924v1#page=43) · [Appendix E.1](https://arxiv.org/pdf/2611.34924v1#page=76) · [Condition 5](https://arxiv.org/pdf/2611.34924v1#page=77) · [Appendix E.3](https://arxiv.org/pdf/2611.34924v1#page=79)

## 4. Area-dependent counts and the observation question

Eq. (5.64) is a leading exponential rank asymptotic in the large-Schwarzschild regime of §5.3, with $\ell/r_h$ fixed for Schwarzschild horizon radius $r_h$. For a fixed $0<\alpha\le1$, it states that the part of $\mathcal H_D$ with $\hat s\le\alpha s_*$ has dimension $\exp(\alpha s_*+o(s_*))$ as $s_*$ grows. Its inputs include the thermal weights $e^{-s_i}/Z$, $\log Z=o(s_*)$, and the positive limiting probability of every fixed band $((\alpha-\beta)s_*,\alpha s_*]$ for $0<\beta<\alpha$. If that band has probability $p_\beta$ and the rank up to $\alpha s_*$ is $d_\alpha$, the weights give $p_\beta Z e^{(\alpha-\beta)s_*}\le d_\alpha\le Z e^{\alpha s_*}$. Taking the large-area limit and then shrinking the band gives the stated leading exponent. At $\alpha=1$, the projector covers the full $\mathcal H_D$ by Eq. (5.21d), so the formula gives its leading growth in that regime. Eq. (5.39c) concerns finiteness of that full projected space at fixed $\ell$. [Eq. (5.39c)](https://arxiv.org/pdf/2611.34924v1#page=43) · [§5.3, Eqs. (5.58)–(5.64)](https://arxiv.org/pdf/2611.34924v1#page=48)

$d_D$ counts the maximum number of mutually orthogonal quantum states in $\mathcal H_D$. For $2\le d_D<\infty$, the space of pure-state rays has continuum cardinality. In §1, $C_N$ counts robustly distinguishable outputs of one classical record map. To infer a bound on those outputs from $d_D$ would require a physical assignment of the accessible preparations, apparatus and readout to the quantum sector and a proof relating the record criterion to quantum distinguishability. The established obstruction is to a uniform capacity bound from geometry alone for the specified ideal interface. A capacity theorem for material observers and any consequence for the hypotheses in UNIFY-1A require a physical record model. [UNIFY-1A §3](https://github.com/amaybaum/incompleteness/blob/36e819c33efc53090d675e9e7b9cab9e9c984371/verification/audits/foundations/unify-1a-20261126/UNIFY-1A.md#L60-L87)
