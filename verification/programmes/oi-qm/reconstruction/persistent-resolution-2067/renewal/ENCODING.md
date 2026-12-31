# What has to survive a physical preparation?

Take an unknown setting $x$ in $[0,1]$, or its dyadic points. Write
$U_x$ for the uniform law on $[x,x+1)$. Subtracting $1/2$ gives the
centered convention of #2076. TV is the supremum of event gaps. Call
the entire physical state at the proposed handoff $s$, with law $P_x$.
A common subsequent experiment, including any randomization, is a
Markov kernel $Q_s$ taking that state to a sample. It must satisfy
$P_xQ=U_x$. All setting dependence must pass through $P_x$. Joint
random tapes available later are part of this accounting.

## 1. Moving an edge through a countable state

**Verdict.** The proposed impossibility holds. A weaker hypothesis
suffices. The preparation curve cannot even have finite total length
in TV on any nontrivial interval. The statement concerns exact output
laws. It requires neither continuity of individual preparation
probabilities nor a common bound on runtime.

Here is one proof which does not differentiate the curve. For $n=2^r$
write $x_i=i/n$ and $E_i=[x_i,x_{i+1})$ for $0\le i<n$.
The positive differences of the consecutive input laws are
$\nu_{ri}=(P_{x_i}-P_{x_{i+1}})^+$. Put $V_r=\sum_i\nu_{ri}$.
These measures increase under refinement since $(a+b)^+\le a^++b^+$
also holds for signed measures. Their masses are the polygonal TV
lengths. A finite upper bound $L$ gives a finite increasing limit
measure $V$ of mass at most $L$. A Lipschitz constant $L$ is sufficient.

Each step loses a distinct strip of mass $1/n$. Thus

$$
 1 = \sum_i\int Q_s(E_i)\,d(P_{x_i}-P_{x_{i+1}})(s)
 \le \int \max_i Q_s(E_i)\,dV(s).
$$

For a countable input, every state used with positive probability at
any grid point has a diffuse output law. In fact $P_x(s)Q_s\le U_x$
for that point. All other states together have zero $V$-mass.
Consequently the integrand tends to zero almost everywhere, contradicting
dominated convergence. On a subinterval of length $a\le1$ the left
side becomes $a$ and the proof is unchanged. The same conclusion
holds on a dense subset by choosing nested subdivisions inside it
of vanishing mesh.

**Check on the proposed proof.** For a fixed state the drop in one
step is at most $L/n$ under the proposed Lipschitz condition. Summing
against the disjoint strips costs at most $L/n$ for that state.
Uniform tail control needs a single bound on the sum over states of
their separate positive variations. For finitely many states refine
their respective partitions to one common partition. Its TV length
bounds their sum. Take the increasing supremum over finite sets.
Bounding each grid sum separately without this step would not justify
the exchange. Endpoints in the output are null. Half-open conventions
also keep the strips disjoint for auxiliary kernels.

## 2. What if the state is uncountable?

The same inequality works on any measurable input space. The decreasing
maximum strip probability tends to the largest single atom of $Q_s$
in $[0,1)$, or zero if there is none. A nested path of maximizing
lower bounds exists by finite branching. Its intersection has mass
at least that bound by continuity from above, so must contain a point
if the bound is positive. Conversely each atom lies in a cell at every
depth. This also proves measurability of the maximum atom mass $b(s)$.

$$
                 1\le\int b(s)\,dV(s)\le L .
$$

Thus **a completely diffuse decoder cannot work from a finite-length
input curve even on an uncountable state space**. If all its atoms have mass at most $\beta$, necessarily
$L\beta\ge1$. The weighting by the variation measure
is essential here. Each fixed $V_r$ is
dominated by a sum of countably many grid laws, so a property true
almost surely at all those laws holds for $V$ as well. The
atom bound is attained at $\beta=1/k$ for each positive integer
$k$. Take an input uniform on $[x,x+1/k)$, of TV Lipschitz constant
$k$, and add an independent uniformly chosen multiple of $1/k$ from
zero through $(k-1)/k$. In contrast, without finite length take the
input point mass at $x$ and the diffuse kernel $Q_s=U_s$.

The argument also excludes any factorization as a countable mixture of
common output laws with a finite-length curve of mixing weights.

**At the minimal constant one.** On the unit parameter interval
the endpoints are singular. With $L=1$, equality holds throughout
the triangle via any intermediate state. In densities relative to
$P_0+P_x+P_1$, the intermediate density is between the two endpoint
densities almost everywhere. It follows that $P_x\le P_0+P_1$.
Also $V_r\ge(P_0-P_1)^+=P_0$, hence $V=P_0$. The moving-edge
inequality forces $Q_s$ to be a point mass $P_0$-almost surely.
Using entering strips $[1+x_i,1+x_{i+1})$ and increasing differences
gives the same conclusion for $P_1$. Therefore the actual sample is
a deterministic measurable function of the full input almost surely
at every setting. One can use a median of $Q_s$ as that function.
In fact $P_x$ is the restriction of $P_0+P_1$ to the inverse
image of $[x,x+1)$ under that function, by domination and equality
of masses. On standard Borel spaces one disintegration of the
normalized sum gives a common conditional law of the input given
the sample. See also the [earlier overlap argument](../wp2/STATISTICS.md#2-one-anchor-two-complementary-expansions).
These are statistical conclusions. An embedded apparatus may have
no method to evaluate the function or sample that conditional law.

## 3. Sharp finite resolution

With at most $M\ge1$ intermediate states, the best worst-case error for
the unit parameter interval under arbitrary randomized encoders and
decoders is exactly

$$
                     \epsilon_M=1/(2M).
$$

Use the $M+1$ equally spaced labels $i/M$. All $M$ consecutive
differences of the approximate output laws lie in a space of dimension
at most $M-1$, since the weight differences sum to zero. Some nonzero
linear combination, with coefficients $c_i$, vanishes. The true
differences are disjoint on the leaving strips and disjoint on the
entering strips, which themselves occupy a different unit interval.
Their combination has signed variation norm $2\sum_i |c_i|/M$.
Each approximate difference incurs norm error at most $4\epsilon$,
as the two laws each have TV error at most $\epsilon$.
The triangle inequality gives the claimed lower bound. Dense labels
also suffice by approximating the grid and using continuity of the
targets. No encoder continuity was used.

For equality, decode state $j$ to the uniform law centered in parameter
space at $u_j=(j+1/2)/M$, $0\le j<M$, using the same uncentered sample
convention. Mix the two neighboring states linearly in between, and
clamp outside the extreme centers. At fractional position $t$ between
neighbors the TV error is $2t(1-t)/M$ by integrating the two ramps of
the mixture against the target step. At the two ends it is at most
$1/(2M)$. This encoder has Lipschitz constant at most $M$. Optimality
is for unrestricted input regularity. A separately fixed smaller
constant can change the construction.

The argument also proves that an exact grid of $M+1$ equally spaced
labels needs at least $M+1$ states. For a countable code a finite
set of $M$ states of joint mass at least $1-\tau$ at every setting
would permit redirection of its tail to one retained state at cost
at most $\tau$. Hence $\tau\ge1/(2M)$ whenever the original code
is exact. This is a memory bound on the full intermediate alphabet.
One register may have far fewer symbols.

**If the input must be unit Lipschitz.** An independent critic found
a sharp additional cost. For $n$ distinct settings of span $a\le1$
the minimum alphabet for an exact unit-Lipschitz input is
$2(n-1)+\mathbf1_{a<1}$. At each consecutive step the entire decrease
in probability mass is needed to cover its exiting strip. Equality
in contraction forces every decreasing label to decode exclusively
into that strip. Similarly increasing labels must decode to the entering
strip. These $2(n-1)$ strips are disjoint. A common core of positive
length requires another label. Conversely keep the common core as one
uniform label of fixed weight $1-a$ when present and give each gap
between consecutive settings its two strip labels as in section 5.

## 4. Continuity comes arbitrarily close

Countability does **not** obstruct uniform persistent resolution. Here
is an exact countable construction with nearly linear modulus.
Choose decreasing dyadic mesh widths $h_j\le1/4$ tending to zero,
each partition refining its predecessor. On a mesh cell $C=[a,b)$
put

$$
 A_j(x,z)=\max\left(0,\min\left(1,\frac{a-x}{h_j},
                               \frac{x+1-b}{h_j}\right)\right)
 \quad(z\in C),\qquad A_0=0
$$

where the first mesh has index one. The arrays increase to the density
of $U_x$ almost everywhere. At level $j$ put weight
$|C|(A_j-A_{j-1})$ on the countable symbol $(j,C)$ and decode to
a uniform point of $C$. These nonnegative weights sum to one by
telescoping.

The unsupplied mass at level $j$ is at most $4h_j$, since every
point at distance at least $2h_j$ from the two edges is fully covered.
As $x$ moves, at most two cells at a time have changing weights in
$A_j$, with absolute slope $1/h_j$ off the breakpoints. Hence
$\|A_j(x)-A_j(y)\|_1\le2|x-y|$ by integration along the parameter.
For the weight vector the first $J$ levels therefore cost at most
$2Jd$ in TV at distance $d$. The tail costs at most $4h_J$.
Taking the first $J$ with $h_J\le d$ gives a bound $(2J+4)d$.
For any specified factor $g(d)$ tending to infinity as $d\downarrow0$,
choose each $h_j$ small enough that $g(d)\ge2(j+1)+4$ for all
$0<d<h_j$. Thus even $d\,g(d)$ suffices at small distances.
The positive lengths still diverge. This establishes a statistical
construction only. A requested modulus need not even be computable.

**Changing the profile.** First draw $Y$ from $U_x$, then use the
preceding countable encoder at $Y$ and discard $Y$. The law of the
remaining countable symbol now has Lipschitz constant at most one
by contraction through the encoder. Decoding gives the translate of
a triangular density, the sum of two independent unit uniforms.
Thus an exactly translated continuous family can pass the countable
test. The intermediate variable $Y$ used to define the mixing
weights need never be retained. This argument makes no preparation
cost claim for those weights.

## 5. Exact criterion for a restricted menu

An independent first attempt found a sharper boundary. For nonempty
$S\subset[0,1]$ the following statements are equivalent.

* An exact countable encoder exists on $S$ with Lipschitz constant one.
* One exists with finite total TV length on $S$.
* One exists with $\sum_k m_k<\infty$, where $m_k=\sup_{x\in S}p_k(x)$.
* The closure $E$ of $S$ has Lebesgue measure zero.

A unit Lipschitz bound gives length at most one. The sum of the
coordinate maxima along any finite ordered list is at most one plus
its TV length, by summing positive increases. Approximate the suprema
of finitely many coordinates on one list. This yields the envelope
bound even if the label set carries no specified measure.

Under that bound any sequence of encodings has an $\ell^1$ convergent
subsequence, by diagonal extraction and the summable tail. Thus exact
representations extend to $E$ with the same envelope by continuity of
the output. This supplies some representation at each limit point.
It makes no continuity claim about the chosen input weights.

Partition $[0,1]$ into $n$ cells of width $1/n$. In each cell meeting
$E$ choose the least point of $E$ there, including 1 in the last
cell. List the distinct points in order. For each consecutive pair
$a<b$ use the exiting strip $[a,b)$ intersected with $E$. To cover
the last occupied cell append $\max E$ to the list before taking
strips if necessary. Their total length is then $|E|$.
Each strip has length at most $1/n$, even if the gap to the next
nonempty cell is large. A label paying positive mass to one strip
cannot occur at any later point of the list. Its output law would
assign positive mass below the start of the later support. Hence, for
every $K$,

$$
             |E|\le K/n+\sum_{k\ge K}m_k .
$$

Here labels start at zero. First let $n$ tend to infinity, then $K$.
Conversely for null $E$ list the countably many component gaps of
$[0,1]\setminus E$. Each gap $G$ has two labels, uniform on $G$ and
uniform on $G+1$. Place weight $|G|$ on the first when $x$ is to
the left of the gap and on the second otherwise. The law is $U_x$
up to a null set. Between $x$ and $y$ only intervening gaps change,
with total length $|x-y|$. In particular countably many dense
settings fail whereas the usual middle-thirds Cantor set works.

A stronger local consequence from the independent countability
analysis is that on $[0,1]$ the **upper right TV slope of every
exact countable encoding is infinite almost everywhere**.
For integer $n$, take the points $x$ where all admissible right
increments $0<d<1/n$ give input TV at most $nd$. On each interval
of a finite subdivision of mesh less than $1/n$, the restriction
to such points is Lipschitz by comparing at the smaller point.
Its closure has measure zero by the criterion. Taking the
countable union over $n$ covers all points of finite upper right
slope. The null cover needs no measurability of the input weights.

This proof has a simpler grid specialization. At $n$ equal steps each
exiting strip needs mass $1/n$, each label pays to at most one strip
and a retained label cannot pay more than $1/n$. Even a head of
arbitrarily many labels cannot leave envelope tail less than one
on the full setting interval. [Encoding.lean](Encoding.lean) proves
the contradiction for scaled rational strip arrays with the specified
exclusive payments and tail hypotheses. The closure and measure
arguments above are written proofs. To pass real arrays on all grids
to the rational contradiction, enlarge envelope coordinate $j$ by
less than $2^{-j-4}$ to a rational and round each scaled payment
down to a nonnegative rational with error below that tolerance,
preserving zeros. The enlarged envelope is summable. Each row loses
at most $1/8$, so some common truncation past any cutoff still
covers three quarters of each of finitely many rows. Use the closure
argument first on dense menus.

## 6. Which translated profiles allow a Lipschitz countable code?

For a probability law translated through the full real line (or an
interval with interior), the criterion is that its density $f$ belongs
to $W^{1,1}(\mathbb R)$, meaning that it has an integrable weak
derivative as well. The infimum of Lipschitz constants is
$\|f'\|_1/2$. This extension of the independent countability argument
uses the following real analysis.

**Necessity.** TV continuity of translates implies absolute continuity
of the law by averaging over small translations and taking a TV limit.
A Lipschitz curve in $\ell^1$ is norm differentiable almost everywhere.
Indeed its scalar coordinates are absolutely continuous, and summing
the absolute derivatives over each finite prefix gives an almost
everywhere bound twice the TV constant. The derivatives integrate
back coordinatewise. Apply Lebesgue differentiation simultaneously
to the coordinates and to the sums of absolute derivatives on
each tail. The tail of the difference quotient in norm is bounded
by the average of that tail sum, tending at such points to the tail
sum itself. Now send the prefix length to infinity. A fixed decoding
kernel preserves norm differentiability. For translates the derivative
in $L^1$ at one point is the negative spatial weak derivative of the
translated density, by testing smooth functions. This proves the
regularity and lower bound.

**Sufficiency for a smooth piece.** For a nonnegative smooth function
$g$ of compact support, take nested output bins of mesh $d_j=d2^{1-j}$,
$j\ge1$, on the whole line. In each bin take the minimum of $g(z-x)$
over its closure. Denote the resulting step density by $a_j$ and set
$a_0=0$. Give each bin its integrated nonnegative increase
$a_j-a_{j-1}$ as a separate weight, decoded uniformly there.
The steps tend to $g(z-x)$ and these weights sum to its integral.
At a differentiability point of the minimum as a function of $x$,
its derivative equals the derivative at any minimizer, by the two
one-sided inequalities using the same minimizing point. The minima
are Lipschitz and there are only countably many bins. Thus the $L^1$
error in their derivative versus $-g'(z-x)$ is at most
$d_j(D+2d)\|g''\|_\infty$, for support diameter $D$. Summing for
the initial step and the successive differences costs at most
$\|g'\|_1+4d(D+2d)\|g''\|_\infty$. Integrate over the parameter
interval and choose $d$ as small as needed.

**Passage to arbitrary $f$.** Each nonnegative $W^{1,1}$ residual
$r$ has a continuous representative vanishing at infinity and can
be approximated from below in $W^{1,1}$ by nonnegative smooth compact
pieces. Mollify to uniform error below $\eta$ and derivative error
tending to zero. Apply a smooth scalar function vanishing up to
$\eta$, with slope in $[0,1]$ and slope one beyond $2\eta$.
The result lies below $r$ and has compact support. Dominated
convergence for values and for the slope error times $r'$ applies
because $r'=0$ almost everywhere on its zero set. Iterating with
summably small residual norms decomposes $f$ into such pieces with
summed derivative norms arbitrarily close to $\|f'\|_1$.
Use disjoint labels and summably small mesh errors. This establishes
the infimum. It does not claim an optimizing physical mechanism.
