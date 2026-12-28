# A random initial reach can supply independent samples

A **fixed** starting radius in [the fair wave](CONE.md) supplies
at most one guaranteed uniform draw, no matter how large that
radius is. Now choose a radius at random, finite almost surely
with even a finite mean, and tell the observer its value.
There is an exact way to produce **two** independent draws.
No new setting input is needed. This does not violate the
[fixed-radius obstruction](COPIES.md). Independence holds in
the output law at each setting, averaged over initialization.
It generally fails conditional on the announced radius.

## 1. The construction

Write $U_x$ for the uniform law on $[x,x+1)$. Suppose the observer
has an integer $L\ge0$ with a fixed law independent of the setting
and, conditional on $L$, an observation $T$ uniform on
$[x,x+2^{-L})$. It can use independent randomness. In CONE this
is exactly the statistical experiment obtained with the granted
passive records at reach $r_L$ for positive $L$, and with radius
zero at $L=0$. The comparison in both directions uses a common
channel. It assumes the full stream is available in the limit.
Each requested finite prefix is a finite observation.

Choose $\Pr(L=j)=2^{-j}$ for $j\ge1$. Conditional on $j$,
generate a number $\ell$ uniform on the part of $[0,1)$
whose $j$th binary digit is one. Toss all the other digits fairly.
Let $b$ be its prefix through position $j-1$ as a binary fraction.
Set
$$
                    z=T+b,\qquad z'=z+1-\ell .
$$
Return these two numbers in a fair random order. For fixed $\ell$
the $j$th branch contributes density **two** for $(z,\ell)$
on $[x+b,x+b+2^{-j})$ whenever the $j$th bit is one.
The factors are $2^{-j}$ for branch probability, two for the
density of $\ell$ and $2^j$ for the short uniform density.
These disjoint intervals tile $[x,x+\ell)$ up to endpoints.
This is exactly the density of the minimum and one minus the
range of two independent $U_x$ draws. The final ordering restores
the product law.

The procedure uses no digits of $x$. Binary addition with
independent random digits can be resolved to any requested
finite precision by refining until each result is separated from
the relevant grid boundaries, almost surely. This supplies no
deadline for exact real output and no assumption of a physical
arithmetic unit inside the native wave. In particular the two
outputs cannot be treated as fresh **given** $L$. Their spacing
reveals that a particular digit of $\ell$ is one. An observer
that is also given $L$ has a different experiment. A policy
that uses just the pair has the same joint distribution as
with two fresh uniform samples.

**Where might the radius come from?** In the fair initial
ensemble take the first one on the previous negative-axis ray,
starting one step from the origin. Its index has the displayed
law. These previous bits are independent of all passive $Y_t$
by [NATIVE §1](NATIVE.md), and are unchanged by the outgoing
masks. Hence they are jointly independent of $(Z,V)$ also
before conditioning on the relational quantity. In the conditional
version of CONE the tilt of $W$ uses only $Z$. Given $L$, the
same uniform and short-sample derivation works, with the simulator
using the conditional law of $W$ given $Z,L$. Thus even a random
quota drawn from the world itself can supply this distribution.
Installing detectors out to the corresponding distance **at
the initial tick** is a further requirement. Discovering $L$
later and building out from the origin cannot implement it.
There is no implicit synchronous remote installation protocol.

## 2. How much tail is necessary on a bounded interval?

Let $p_k=\Pr(L>k)$, $h=2^{-k}$. On $L\le k$ every experiment
above can be simulated from a single interval of width $h$.
Sample the conditional index, then add a uniform random offset
among $0,h,\ldots,2^{-L}-h$. Dropping the other runs of an exact
simulator therefore gives a width-$h$ simulator with worst
error at most $p_k$ (use any channel if $p_k=1$). The
[mixture bound](COPIES.md) gives $p_k\ge h/8$ for two draws.
In particular $\mathbb E 2^L=\infty$ is necessary despite
the target having TV slope only two.

On the unit setting interval we can strengthen the requirement to
$$
            \Pr(L=0)=0,\qquad p_k\ge 2^{-k-1}\quad(k\ge1).
$$
For $L=0$ the branch would have a setting-independent channel
from $t\in[x,x+1)$ to an output pair. For almost every $0<t<1$
both outputs must lie in $[t,1]$. Use the target support at
zero and at all rational settings below $t$, since the branch
has positive weight if present. Under $x=0$, for $t>1-s$ the
outputs are both in the last strip of length $s$, so
$\Pr(L=0)s\le s^2$. Send $s$ down to zero.

For the other bounds put $m=1/h\ge2$, $p=1-p_k$. If $p>0$
there is a channel $K_t$ such that
$$
       \frac p h\int_x^{x+h} K_t\,dt\le U_x^{\otimes 2}
                    \quad (0\le x\le1).
$$
For each phase $0\le u<h$ add these inequalities for
$x=u+ih$, $i=0,\ldots,m-1$. The input intervals cover
$[h,1]$. The common submeasure on the left restricted to that
range has mass $p(m-1)$. On the right at a given pair with
smaller value $z$ and complementary spacing $\ell\in(0,1)$
the density counts the phase grid points in
$[z-\ell,z]\cap[0,1]$, up to null boundaries. Its infimum
over a countable dense set of phases is the floor of this
intersection length divided by $h$. To see this, slide a
regular grid across an interval. The two possible counts are
the adjacent integers, with the smaller attained on an open
set of phases unless the count is constant off endpoints.
Countable phases suffice for simultaneous domination.

For fixed $\ell=Kh+r$, $0\le r<h$, integrating this floor in
$z$ gives
$$
   2\int_0^\ell\lfloor v/h\rfloor\,dv+(1-\ell)K
                       =K(1-h+r).
$$
There are two orderings of the pair. Integrating over $\ell$
therefore gives $p(m-1)\le (m-1)(1-h/2)$, as claimed.
[The trimmed-window argument](CUTOFF.md) strengthens this
estimate to the sharp bound for each separate cutoff. The
full bounded-domain criterion for a given law remains open.

## 3. Exact criterion on the full translation line

For $x$ ranging over **all real numbers** the criterion for
simulating $n\ge2$ independent width-one draws is
$$
 \boxed{\quad
 \Pr(L>k)\ \ge\
 \int_0^1 w_n(\ell)\bigl(\ell-2^{-k}\lfloor 2^k\ell\rfloor\bigr)
                 \,d\ell\quad\text{for every }k\ge0,\qquad
 w_n(\ell)=n(n-1)(1-\ell)^{n-2}.
 \quad}
$$
In particular for two draws this is exactly
$\Pr(L>k)\ge 2^{-k}$. The geometric example has the least
sufficient tail at every depth on this full domain. The full-line claim concerns
the abstract short-interval experiment. The native construction
in CONE supplies only the unit setting interval.

**Necessity.** The same subchannel argument as in section 2
applies to $n$ outputs. Sum over all shifts $u+ih$,
$i\in\mathbb Z$, at each of countably many dense phases. The
common measure $(p/h)\int_0^M K_t\,dt$ of mass $pM/h$ is
dominated by every such sum. At an output tuple with minimum
$z$ and complementary range $\ell$ the possible settings occupy
an interval of length $\ell$, so the common density is bounded
by $\lfloor\ell/h\rfloor$. Tuples of range greater than one
have zero density. For a support bound take phase zero and
$M$ a positive integer. Just the input tiles covering $[0,M)$
suffice in this comparison, so the minimum output must be in
$[0,M+1]$. Integration of functions of the minimum and range
over output space has weight $w_n(\ell)\,dz\,d\ell$ on these
coordinates. Choose the ordered indices of the extreme values in
$n(n-1)$ ways and place the other $n-2$ values anywhere between
them. Therefore
$$
    pM/h\le (M+1)\int_0^1 w_n(\ell)\lfloor\ell/h\rfloor\,d\ell .
$$
Send $M$ to infinity and use $\int_0^1 w_n(\ell)\ell\,d\ell=1$.
The use of a long parameter interval is essential to this proof.

**Sufficiency.** Define a comparison index $J$ with probabilities
$$
 q_j=2^{-j}\int_{\{\text{digit }j\text{ of }\ell=1\}}w_n(\ell)\,d\ell,
 \qquad j\ge1 .
$$
They sum to one by binary expansion. Their tails are exactly the
right sides of the criterion. The inequalities give a coupling
$J\le L$ by a common uniform quantile, implemented from an
observed $L$ by randomization within its quantile cell. A short
interval at level $L$ can simulate the one at $J$ by the offset
rule above. Now draw $\ell$ with density proportional to $w_n$
on the designated digit set. Use the same prefix construction as
in section 1 to produce the minimum, and set the maximum by the
spacing. Conditional on these extremes generate the remaining
$n-2$ uniforms between them and randomize indices. The resulting
joint density of $(z,\ell)$ is $w_n(\ell)$ on $x\le z<x+\ell$,
precisely that of the extremes of the desired product.
All these are common statistical channels.

For a fixed $n$, $q_j\le n2^{-j}$, so the required mean depth
is finite. Supporting arbitrarily large $n$ with the **same**
finite-almost-sure reach would contradict persistent resolution
by [RENEWAL](RENEWAL.md), even if a different channel were
selected at each $n$. Apparatus renewal that repeats a random
initial reach must specify which random resources, settings and
experimental records are renewed.
