# Why increased precision can buy no second draw

Let the received experiment be simulated from a single short uniform
$T\sim\mathrm{Unif}[x,x+h)$ by a setting-independent channel.
Use the full domain $0\le x\le1$ and $h=1/m$ for a positive
integer $m$. This includes the complete causal upper bound in
[CONE](CONE.md) with $m=2^L$. Its TV slope can be arbitrarily
large. The number of independent width-one draws obtainable from
it is much more restricted than the slope bound alone suggests.

## 1. Even a rare second delivery

For interior $x$ and $a,b>0$ with $a+b\le h$ and $x-a,x+b$ in
the domain, two shifted short intervals cover the central one.
Thus on every record from the common channel
$$
                         P_x\le P_{x-a}+P_{x+b}.
$$
Here the inequality holds on every event, without normalization
of the right side. It is a stronger test than comparing pair TVs.

A physical critic supplied the following obstruction in the
[predictable delivery model](RENEWAL.md). No guaranteed first
delivery is needed. Write $k(z)$ for the probability over common
independent tapes of delivering at least two draws if the potential
first draw is $z$. This is the same function at all settings.
Consider the event of two deliveries with the first in $[x,x+b)$
and the second in $[x+1-a,x+1)$. Neither alternative permits it.
At $x$ its probability is $a\int_x^{x+b}k(z)\,dz$. Exchanging the
two strips gives $b\int_{x+1-a}^{x+1}k(z)\,dz$. Both are zero.
Rational choices of the three parameters give a countable cover
of $(0,1)$ and $(1,2)$ by the respective strips, so $k$ vanishes
almost everywhere. **There is no positive chance of two deliveries
at any setting** with full access to these events. The argument
uses just $h>0$ and the covering inequality. It even applies to
any experiment satisfying that inequality at all small spacings.

## 2. Uniqueness of the first channel

Suppose instead that the first width-one uniform draw $Z$ is
guaranteed. The mechanism can use its whole input $T$, private
coins and retained history when deciding whether to supply a second.
No assumption that this decision uses just $Z$ and private coins
is needed. Require one common channel for the entire joint record.
The following rigidity holds on standard Borel spaces.

Write $K_t$ for the first output law given $T=t$. The requirement
is $\int_x^{x+h}K_t\,dt=hU_x$, with $U_x$ uniform on $[x,x+1)$.
Taking differences at the ends of every subinterval of $[0,1]$
gives, almost everywhere for $0\le t<1$,
$$
                K_{t+h}-K_t=h(\delta_{t+1}-\delta_t).
$$
Indeed, integrated from $a$ to $b$ this is just the first requirement
at $b$ minus that at $a$. Apply uniqueness of integrable densities
to a countable determining family of output sets and extend the
finite signed measures. If only a dense menu of settings is supplied,
the integral identity extends by continuity in TV.

For almost every $0\le s<h$, telescope over $t=s+jh$ for
$j=0,\ldots,m-1$. Nonnegativity of $K_{s+1}$ requires
$K_s$ to have mass at least $h$ at each $s+jh$, because none
of the incoming atoms $s+1+jh$ coincides with a leaving one.
These $m$ masses exhaust it. Substitution back into the recurrence
proves, for almost every $t$ in the whole input range,
$$
               K_t=h\sum_{j=0}^{m-1}\delta_{t+jh}.
$$
Conversely this channel works by tiling the target interval.
Thus **every** such first output uses a uniformly chosen discrete
offset given the short sample. Given $x$ and $Z$ one can reconstruct
the short sample almost surely via
$T=Z-h\lfloor(Z-x)/h\rfloor$. This does not supply $x$ to the
observer. For a width $0<h<1$ with $1/h$ nonintegral the exact
first output is already impossible. Put $k=\lfloor1/h\rfloor$.
For $s$ in the positive-length interval $(0,1-kh)$ one may
telescope $k+1$ steps. There is no atom cancellation and the
required total mass $(k+1)h$ exceeds one.

## 3. An extra decision channel cannot evade this restriction

Let $A$ denote actual second delivery, and $Z'$ its output.
Require freshness in the following weak sense. Under each $x$,
the law of $Z'$ conditional on $Z$ and $A$ being true is $U_x$
almost surely on that event. There is no requirement that $Z$
be uniform *given* second delivery. The full experiment including
$A$ must still use a common channel from $T$. Under section 2
there is an index $j$ with $Z=T+jh$.

For each $j$ write $p_j(t)$ for the probability of $A$ given
$T=t$ and index $j$, and $R_{j,t}$ for the conditional law of
$Z'$ there on delivery. These kernels are common, by disintegration
of the channel with a fixed positive input density on $[0,1+h)$.
At any fixed setting the mapping from $(T,j)$ to $Z$ is one-to-one
up to endpoints. Hence for every $x$ we need $R_{j,t}=U_x$ for
almost every $t$ in $[x,x+h)$ where $p_j(t)>0$. Use just two
distinct rational settings at a time. In their overlap this is
impossible on a positive-measure set because their target laws
differ. Countably many such overlaps cover $(0,1+h)$, so every
$p_j$ vanishes almost everywhere. The same proof uses dyadics.

Thus even with the strongest accessible decision data in the
fixed-radius example, a guaranteed first draw leaves **zero**
chance of an additional conditionally fresh one. The result
does not price repeated inspection, draws obtained after giving
up the first output requirement, correlated approximations or
a source accessed again outside this channel. Almost-sure
claims are per setting. The countable overlap step is what
makes the conclusion simultaneous.

## 4. Checks and limits

For two guaranteed width-one draws the direct event in
[CONE §3](CONE.md) gives a worst-case TV error floor $h^2/6$.
The optimal worst-case
error $\eta$ of an arbitrary approximate two-output channel satisfies
$$
               \max(h/8,h^2/6)\ \le\ \eta\ \le\ h/4.
$$
There is no requirement of an exact first marginal for this
approximation problem.

**Lower bound from two mixtures.** Put $a=h/2$. Mix the $m$
settings $ih$, $0\le i<m$, equally, then compare with the
mixture shifted by $a$. The short input mixtures are uniform
on $[0,1)$ and $[a,1+a)$, hence have gap $a$. The mixtures
of target squares have gap $2a-ma^2=3h/4$. To see this, each
square loses area $2a-a^2$ and gains the same area on shifting.
Losses from different squares are disjoint because each requires
one coordinate in the strip $[ih,ih+a)$ and the other at least
$ih$. Equivalently the **minimum** lies in the strip. Gains
are disjoint by the corresponding maximum condition in
$[1+jh,1+jh+a)$. A loss at index $i$ and a gain at index $j$
overlap precisely for $i>j$ up to null boundaries. Their
intersection consists of two rectangles of area $a^2$ each,
since either coordinate can be the smaller. Subtracting these
cancellations with weight $1/m$ gives the formula. Any proposed
channel changes each target mixture by at most its worst-case
error. Contraction on the input pair now gives
$2\eta\ge3h/4-h/2$. A dense domain suffices by continuity.

**Upper bound by rounding widths.** Use coordinates $z$ for
the smaller output, $\ell=1-|z_1-z_2|$ for the complementary
spacing, and a fair coin to order the pair. The desired joint
density of $(z,\ell)$ is two on $0<\ell<1$ and
$x\le z<x+\ell$. Let $w(\ell)$ round $\ell$ to the nearest
multiple of $h$. Give $\ell$ density $2w(\ell)$, which integrates
to one by reflection. For a positive rounded width choose
uniformly one of $0,h,\ldots,w(\ell)-h$ and add it to $T$
to form $z$. Return $z$ and $z+1-\ell$ in the chosen order.
The new region has width $w(\ell)$ in place of $\ell$ and
the same density. Its TV error is exactly
$\int_0^1|w(\ell)-\ell|\,d\ell=h/4$.
Thus approximate duplication can become accurate even while an
exact additional draw remains impossible. The optimal coefficient
is unresolved.

The arguments depend on moving support edges, a common input
channel, an interval of labels and the stated joint access.
For example, on a finite menu with spacing at least $h$, the
short intervals already identify the label, allowing arbitrarily
many simulations with independent randomness.

## 5. Exact minimax error on the full line

If the labels run over the whole real line, the upper bound $h/4$
is optimal. This statement also holds on a dense menu in that
line, by TV continuity after a common channel. For a lower bound
average over $x$ uniform in $[0,M]$, $M>h$. At a valid output
pair retain the complementary spacing $\ell$ and the phase
$r=(z-x)\bmod h$ in $[0,h)$. Invalid spacings can be put in
a separate cell with their phase. This test uses the hypothesis
label for assessing approximation error, as permitted when
comparing the joint laws of label and output under the same
prior. Their TV is at most the maximum conditional error.

Under a common channel, whenever $h\le T\le M$, conditionally
on $T$ the label is uniform on a length-$h$ interval independent
of the outputs. Hence the phase is uniform independent of
the spacing on that part. Removing the end effect costs at
most $h/M$ in TV. In contrast, the target density in
$(\ell,r)$ on $0<\ell<1$ is
$$
       2\bigl(\lfloor\ell/h\rfloor+
               \mathbf1_{\{r<\ell\bmod h\}}\bigr).
$$
For each $\ell$ its least integrated absolute deviation from a
constant in $r$ is $2\min(\ell\bmod h,h-(\ell\bmod h))$,
by choosing a median. A singular spacing component gives only
extra variation. Integrate in $\ell$ and divide by two to get
TV at least $h/4$ from any law with independent uniform phase.
Let $M$ tend to infinity. This argument concerns approximation
of the joint pair, without retaining the actual first sample.
See [random reach](PROVISION.md) for the very different result
with a mixture of input widths.
