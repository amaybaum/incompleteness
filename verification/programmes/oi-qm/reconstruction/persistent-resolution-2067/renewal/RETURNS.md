# Return paths and sources of genuinely new information

Throughout, a test that uses the same control algorithm under both
hypotheses can exploit any recorded dependence on the setting. The
following examples separate repeated measurements of a physical
bit from repeated purchases of information about its distribution.
They specify the resource that defeats, or maintains, resolution.

## 1. Return routes within the binary wave

Let $A$ sum the six neighbors over the binary field and let $T$
denote time shift on solutions. Then $T+T^{-1}=A$. Squaring
commuting operators in characteristic two gives, for $m=2^j$,
$$
                Y_{2m}\ \mathrm{XOR}\ Y_0
                  =\bigoplus_{v=\pm m e_i} X_m(v).
$$
Indeed $T^m+T^{-m}=A^m$, and the commuting spatial shifts have
the same power identity. Read the equation at time $m$ at the
origin. Thus even a fair environment admits recovery from a
distributed record. Alternatively clear the six shell currents
at time $m$, leaving the previous slots intact. At $2m$ their
removed parity is exactly the correction that restores $Y_0$
by the shortest paths. These operations require prior capability
to store or change the remote data. They do not contradict
the fixed convex-region result at the cited base in
[NATIVE](NATIVE.md). [CONE](CONE.md) allows all such interventions
within its growth bound and protects a different quantity.

There is a quantitative way to buy delayed echoes. With $S=Y_0$
and all other initial bits a fair bath, the variables
$E_j=Y_{2j}\ \mathrm{XOR}\ S$, $j\ge1$, depend only on the bath.
The central coefficient is one at even times. For example the
recursion expresses that coefficient as the constant term of the
time polynomial in $A$, since positive powers have zero diagonal
by pairing each returning path with its reflection. The constant
term alternates between one and zero. The $E_j$ are independent
fair bits by the triangular relation in NATIVE. For any $n$ selected
times tilt the bath by $\prod_j 2p(E_j)$ for the Bernoulli probability
mass function $p$ of bias $\epsilon$. Then conditional on $S$ these
are independent noisy echoes of the same bit. Their relative entropy
cost is exactly $n(\log2-H_2(\epsilon))$ with $H_2$ binary entropy
in nats, minimal for those required independent errors by projection
to them. One arbitrarily delayed exact echo costs just $\log2$.
For $S$ a Bernoulli draw of bias $x$, even perfect recovery of
every echo gives no more evidence about $x$ than $S$ itself if
the rest of the state is prepared independently of $x$ given $S$.

**One-site amplification from extensive preparation.** With past
zero and independent current bits of bias $x$, at time $n=2^j-1$
the origin reads a parity of $m\ge n+1$ such bits. Every endpoint
$(r,n-r,0)$ on that face has $\binom nr$ shortest paths, all odd
by expanding $(1+z)^n=\prod_{i<j}(1+z^{2^i})$ modulo two. No
slower term reaches that face. Thus the probability of one is
$[1-(1-2x)^m]/2$, with slope $m$ at zero. Taking $x=1/m$ shows
a positive limiting gap from zero at arbitrarily small spacings,
even without retaining a sequence. The initial law has supplied
unboundedly many biased sites.

## 2. How general is the distinction?

These checks concern other idealized laws. None is a microscopic
derivation for OI.

* **Reversible reciprocal contact.** During a pulse with Hamiltonian
  $k(t)(x-Q)^2/2$, freeze kinetic motion and take $\int k=g>0$.
  Positions stay fixed. The probe momentum changes by $g(x-Q)$
  and the source takes the opposite recoil. Use independent probe
  positions uniform on $[-1,2]$ and momenta uniform on $[-g,g]$.
  For $0\le x\le1$ the sign of outgoing momentum is positive
  with probability $(1+x)/3$, by averaging over $P/g$.
  Fresh probes give iid bits. The inverse estimate $3\bar b-1$
  has error greater than $a>0$ with probability at most
  $2\exp(-2na^2/9)$ after $n$ probes by Hoeffding's inequality.
  The model tolerates accumulating recoil and treats $x$ as a
  fixed coordinate. A kinetic drift or budget would change it.
* **Irreversible environmental records.** A three-state ring advances
  clockwise at Poisson rate $r_0+r_1x$ for positive constants and
  retained $x$, with a uniform initial phase. Every individual
  snapshot is uniform. A detector of jumps in disjoint intervals
  of length $t$ obtains independent bits with probability
  $1-\exp[-t(r_0+r_1x)]$ of at least one event. Even silence is
  informative. The response slope is bounded below by
  $tr_1\exp[-t(r_0+r_1)]$ on the unit domain. Repeated detection
  resolves any fixed pair. The source repeatedly exposes its rate.
* **Nonlinear observation.** For the deterministic map $x\mapsto
  4x(1-x)$ write $x=\sin^2(\pi u/2)$ with $u\in[0,1]$.
  The update in $u$ is $1-|2u-1|$. Reading which side of $1/2$
  occurs before each update selects one inverse branch with
  contraction factor $1/2$. After $n$ such bits the initial value
  is localized within width $(\pi/2)2^{-n}$. Either branch agrees
  at the meeting point. Storing branch bits makes the dynamics
  invertible on its image. This assumes exact evolution and
  thresholds. No new specimen is required because the initial
  value itself is present.
* **Joint access.** A fair key and its XOR with a threshold
  indicator are individually fair. Together they reveal the
  threshold. Any independent-supply claim has to include the
  joint law, including old keys and observer memories.

## 3. A different quantitative route for noisy access

For comparison consider adaptive Gaussian measurements. For a fixed
pair let each new reading, given the observed history and chosen
control, be generated from a normal draw of mean $m_i(x)$ and known
positive standard deviation $\sigma_i$ with independent fresh noise.
All further processing is common. Put
$a_i=(m_i(y)-m_i(x))/\sigma_i$. Suppose **every allowed history**
satisfies $\sum_i a_i^2\le B$ for the whole budget, including all
returns and renewed probes. Equal-prior binary error is at least
$\Phi(-\sqrt B/2)$, attained in the comparison class by one
unprocessed draw spending the full budget.

For a proof simulate each channel with a Brownian path of drift
zero or one up to time $B$. For nonzero $a_i$ advance by $a_i^2$,
divide the increment by $a_i$, multiply by $\sigma_i$ and add
$m_i(x)$. The next step length is determined before advancing.
Independent increments at the successive stopping times give the
required conditional normal laws. Use common private noise for
zero steps. Countably many readings are covered by their finite
prefix laws. Given the endpoint, the bridge is independent of
the drift, as follows by subtracting the linear interpolation
and computing covariances. The endpoint laws are $N(0,B)$ and
$N(B,B)$, giving the stated binary error, with chance at $B=0$.

For $m_i(x)=g_i x$, $\sum g_i^2\le E$ and $\sigma_i\ge s>0$,
one can use $B=d^2 E/s^2$. Conversely with directly observed draws
and deterministic gains, divergent $\sum g_i^2/\sigma_i^2$ lets
a linear unbiased inverse-variance estimate drive its variance
to zero. Irreducible noise at one instant supplies no cumulative
bound by itself. The budget would need an independent physical
explanation.
