# What a terminating prefix reader buys, and what a clock can reveal

**WIP under #2076.** The owner supplied the prefix argument and proposed
the two-digit bound. The proofs and checks here were developed from that
statement. This is an author reconstruction with prior exposure. The
original numerical run was unavailable and is not used as evidence.

**Result.** A single anchor with almost-sure termination suffices. Its
stopping tail bounds the best probability gap uniformly, even if the
signal set consists only of dyadics. In the unit-interval model the sharp
mean is two fractional digits. There is an important constraint on any
implementation. A visible clock can make exact shifts impossible even
when the clock alone gives no information about the setting.

## Assumptions and decision rule

Let $H=\mathbb Z[1/2]$. Use $X=H$ or $X=\mathbb R$. A binary test $t$ has
probability $p_t(x)$ and $D(x,y)=\sup_t |p_t(x)-p_t(y)|$. The test family
is fixed throughout each claim. It includes permitted continuations of
unbounded finite length on one preparation. In particular, require that
each map $x\mapsto x+h$, $h\in H$, can be prepended to every test with
the corresponding probabilities. Using both signs gives

$$
 D(x+h,y+h)=D(x,y).
$$

Checking a mean output or a single terminal detector would not suffice.
For instance, if a clock is observable, the symmetry has to hold for
tests using that clock too.

Write $x=q+u$, $q=\lfloor x\rfloor$, $0\le u<1$. Give the preparer $q$
and access to successive fractional bits of $u$, with trailing zeros for
dyadics. Fix a common random world $W$, independent of the setting. Within
each integer block, the next request, state and decision to stop depend
only on $W$ and the bits received so far. No independent source of label
information may reach a subsequent test. The complete record includes
any correlated environment that can reach it. A test acts by a common
channel on that record. Include even elapsed time if it can be used.

Let $N_x$ be the length of the prefix consumed, possibly zero. If visits
can skip digits, charge the largest index consulted. For a test of the
bound use this quantity, never the number of arbitrary random-access
queries. Exactness of the operations and agreement of complete
continuations are the criteria. A single failed continuation rules out
that implementation at the enlarged interface.

## Proof from one anchor

Fix $a\in X$ with $N_a$ finite almost surely. Its depth-$m$ cylinder is
the interval $[b,b+2^{-m})$ for $b=2^{-m}\lfloor 2^m a\rfloor$, intersected
with $X$. Couple any two settings in it to the **same** $W$ as the anchor.
On $\{N_a\le m\}$ both runs follow the anchor through termination. Their
records agree, so the conditional answers can be coupled identically.
There is only one exceptional event, even when neither setting equals $a$.
Thus the gap of any test on that cylinder is at most $\Pr(N_a>m)$.

For $x\le y$ with $y-x<2^{-m}$, the open interval
$(b-x,b+2^{-m}-y)$ contains a dyadic $h$. Both shifted settings lie in
the cylinder. Applying the symmetry proves

$$
 \boxed{\displaystyle
 \sup_{x,y\in X,\ |x-y|<2^{-m}} D(x,y)\le\Pr(N_a>m).}
$$

The strict inequality handles both endpoints. For the limit with closed
radii, take any radius strictly below $2^{-m}$, then let $m$ grow. The
right side tends to zero. No uniform tail assumption over preparations,
separability argument, or bound on the future observer is needed.
Indeed the proof only needs a sequence of open intervals on each of
which the oscillation of **all** tests tends uniformly to zero. Almost-sure
termination at the anchor supplies such intervals.

**When does finite physics imply this?** Suppose the digits are on a
one-way track at increasing distances, the controller starts in a fixed
finite region, and its causal reach by tick $t$ contains at most the first
$M(t)$ positions, with $M(t)$ deterministic and finite. Suppose the output
is sealed at tick $\tau$ and the rest of the track, including any end
marker, cannot influence the experiments. Then replay works by induction
in time. The same estimate at depth $M(t)$ has upper bound $\Pr_a(\tau>t)$.
A head advancing at most one position per tick from position zero gives
$M(t)=t$. These are restrictions on how the label enters the dynamics.
Finite edits or finite running time by themselves allow even a single
precomputed dyadic-membership bit, as in [the counterexample](MODEL.md#a-discrete-alternative-with-exact-inverses-on-complete-records).
A finite dyadic word with readable length presents a related problem
[even on the countable domain](CONTROLLER.md#what-can-still-be-nonlinear).

## The price in setting digits

For $D(x,y)=\min(1,|x-y|)$ the left side of the box is $2^{-m}$, also
on the dense dyadic domain. At every terminating anchor,

$$
 \Pr(N_a>m)\ge 2^{-m},\qquad
 \mathbb E N_a=\sum_{m\ge0}\Pr(N_a>m)\ge 2.
$$

In fact the calibrated lower bound follows from replay within the anchor
cylinder alone by taking its two extremes in the limit. The shifts are
needed for the general uniform bound. Equality of means forces equality
term by term. A fixed finite prefix
budget is impossible for this calibration. Neither the integer part nor
background bits, time, energy and workspace are included in this cost.

**Attainment.** The [cell construction](README.md#first-construction)
uses a geometric depth $J$ with $\Pr(J>m)=2^{-m}$. For $j\ge1$ the prefix
index for $x-1/2$ is $\lfloor 2^j x\rfloor-2^{j-1}$. Its parent is found
by floor division by two, even at $j=1$. Thus $j$ digits of $x$ suffice.

There is also an attaining reader for the
[reversible stored triple](MODEL.md#a-discrete-alternative-with-exact-inverses-on-complete-records).
Use its fair sign $\sigma$ and uniform binary fraction $E$. With braces
denoting fractional part, put $t=\{\sigma(E-1/2)\}$. This is uniform for
either sign. Outside null endpoint and tie events,

$$
 A=\lfloor\sigma x+1/2-E\rfloor
   =\sigma q+\lfloor 1/2-E\rfloor+\sigma\,\mathbf 1_{\{u>t\}} .
$$

For either sign there is just one unit jump of that floor as $u$ runs
from zero to one. Compare $u$ with $t$ until the first differing digit.
The chance of matching $m$ digits is $2^{-m}$ at each $u$. A half-turn
flips the high bit of $E$ and negation complements the expansion away
from dyadic endpoints. The comparison needs no precision oracle for $E$.
Only $(\sigma,A,E)$ survives at the claimed interface.

**Known grid precision costs less.** Suppose every fractional part belongs
to the same known grid of size $n=2^k$ and the target gap on this grid
is unchanged. After $m\le k$ digits the feasible indices are
$L,\ldots,L+w-1$ with $w=2^{k-m}$. The two endpoints share that prefix
with the anchor. Coupling them gives
$\Pr(N_a>m)\ge (w-1)/n$ without any shift assumption. This is sharp.
Use $k$ background bits to locate $t$ in a bin $j=\lfloor nt\rfloor$.
If $j<L$ return true for $u>t$. If $j\ge L+w-1$ return false. Otherwise
read one more setting bit and repeat. Exactly $w-1$ bins require going
further at that prefix. The nested ranges ensure no earlier exit on those
bins. Thus

$$
 \min \mathbb E N_a
 = \frac{1}{2^k}\sum_{i=1}^{k}(2^i-1)
 = 2-(k+2)2^{-k}.
$$

At $k=0$ no fractional bit is needed. At $k=1$ the mean is $1/2$.
The promise of a common grid is additional information, distinct from
an individual length supplied for each setting.

## Visible deadlines obstruct exact shifts

Suppose preparations terminate almost surely at **every** setting.
For each test $t$, suppose one may also ask whether it succeeds **and**
the original preparation finished within the first $m$ digits. The
probability $p_{t,m}$ is constant on each half-open depth-$m$ cylinder
by replay, including the possibility of not having finished there.
If exact dense shifts apply to this enlarged family, the boxed theorem
makes $p_{t,m}$ uniformly continuous. Adjacent cells have to agree.
Dyadics on opposite sides of their common endpoint can be arbitrarily
close, even if only dyadics are available. Consequently $p_{t,m}$ is
constant on $X$. Letting $m$ tend to infinity gives the same conclusion
for $p_t$. **Every test is uninformative.**

The same proof works for observed clock deadlines $s$ if the event of
completion by $s$ and the record on that event depend only on $W$, $q$
and a fixed finite prefix of length $M(s)$. An increasing sequence of
such deadlines exhausting completion suffices. It also applies to the
joint event of a successful test and the production of a finite answer
by a deadline if the entire answering process obeys this prefix bound.
Access to a deadline must be available jointly with the reading. No
independence of the two is assumed.

Even **one** such flag with positive probability is incompatible with
$\sup D=1$ if one can pair it with every test. Its probability $\alpha$
and every test's early contribution are constant by the same boundary
argument. The remaining gap is at most $1-\alpha$. This applies even if
the particular physical shift can change the time record. The premise
is exact substitution for all the enlarged tests, including that flag.

## An explicit timing leak, and how far padding helps

In the attaining comparison reader $N$ alone has the same geometric
law at every setting. Yet $t=\{Z-1/2\}$ for $Z=\sigma(A+E)$. The event
$N=1$ says that the leading bits of $u$ and $t$ differ. Therefore

$$
 \lfloor 2\{x\}\rfloor =
 \lfloor 2\{Z\}\rfloor\ \mathbin{\mathrm{XOR}}\ \mathbf 1_{\{N>1\}}
 \quad\text{almost surely}.
$$

Inputs arbitrarily close across $1/2$ are now perfectly distinguishable.
For a concrete failed shift, prepare $x=1/4$, add $1/4$ to the triple
and keep the old flag. The decoded bit disagrees with the fresh $1/2$
answer on half of the threshold bins. The bit of $\{Z\}$ flips under
this quarter turn with probability $1/2$. The fresh answer is always one.

There is a rigidity behind this example. Consider **any** reader attaining
mean two everywhere with a readable uniform sample $Z$ on the unit
interval about $x$. On each half-unit input cell $[b,b+1/2)$ the early
submeasure $\Pr_x(Z\in\cdot,N\le1)$ is common by replay and has mass
$1/2$. It is dominated by every sample law there, hence supported on
$[b,b+1/2]$ up to null endpoints. It suffices to intersect the supports
for the left endpoint and a sequence tending to the right endpoint.
Its density is bounded by one, so it fills that half interval exactly.
Except on null sets, $N\le1$ means $Z$ and $x$ are in the same half-unit
cell. Since $|Z-x|<1/2$ almost surely, the XOR rule follows for every
such optimal reader.

For a finite tolerance, delay the comparison reader's release until
at least $s$ digits, masking all earlier timing and work. If the only
extra observation is $\max(s,N)$, the joint output differs from a clean
sample with constant time $s$ by TV exactly $2^{-s}$. Couple on the
same run and use the observable overrun for the reverse bound. For
any fixed word of exact triple updates which leaves that timestamp
alone, the discrepancy from a fresh timed preparation at the target is
at most $2^{1-s}$ by comparison with the two constant-time laws. This
bound counts one preparation, with no repeated sampling or operation
logs. On a known $k$-bit grid a fixed $k$-digit schedule can hide timing
exactly if all other work is padded too. For unknown precision, any finite
padding retains the obstruction above.

## Exact price of exposing just one deadline

In the comparison reader, reveal **only** the triple and
$B_m=\mathbf 1_{\{N>m\}}$ for a fixed $m\ge1$. Write $w=2^{-m}$ and
$P_x^m$ for this joint law. Allow a fixed stochastic processor $K$ for
the requested dyadic shift $h$, acting on that record with independent
coins and no access to $x$. Measure error on the same output variables.
Then on either domain

$$
 \inf_K\ \sup_x\ \mathrm{TV}(K P_x^m,P_{x+h}^m)
 =
 \begin{cases}
 0 & h\in w\mathbb Z,\\
 w & h\notin w\mathbb Z .
 \end{cases}
$$

Indeed $B_m$ says that $t=\{Z-1/2\}$ and $u=\{x\}$ are in the same
width-$w$ bin. For aligned shifts both fractions move together modulo
one and whole bins are permuted. Update the triple and preserve the flag.
For any shift, updating the triple and always writing zero for the
flag has error exactly $w$, the probability of a fresh overrun. This
upper bound allows discarding the old flag.

For an unaligned shift take inputs $-h-\epsilon,-h$ for arbitrarily
small positive dyadic $\epsilon$. Both are in the same input bin.
The flag is the same function of the triple for the two laws, so their
TV is $\epsilon$. The targets $-\epsilon,0$ occupy different bins.
For $t$ in the union of their two bins, the required flags are opposite.
Since $t$ is observable from the triple and uniform in both laws, the
target TV is at least $2w$. Contraction and the triangle inequality give
$2w\le\epsilon+2\sup_x\mathrm{TV}(K P_x^m,P_{x+h}^m)$. Send $\epsilon$
to zero. In particular no processor can improve on worst-case error
$1/2$ for the quarter turn with just the first flag. The classification
is for the specified single flag and the whole input domain. A richer
input record or a promise to avoid boundaries changes the problem.
