# A finite information supply under the selected microscopic rule

The published representative in papers/SM.md §§4.1.2–4.1.3 and
papers/Main.md §4.5 at base 99668bda4e03cde377547983a11b1750d039f869
separates an update from the law of the prepared world. We test the
**binary** instance on the infinite cubic lattice. Finite tori give
the same finite cones when taken sufficiently large, without providing
an infinite stream in one finite closed world. The conclusions are
conditional on this representative. OI allows other dynamics.

Write $X_{-1}$ for the previous slice and $X_0$ for the current one.
The actual evolution used below is
$$
 X_{t+1}(v)=X_{t-1}(v)\ \mathbin{\mathrm{XOR}}\
             \bigoplus_{\|u-v\|_1=1}X_t(u).
$$
It is a permutation with a local inverse. The same full-state TV
distance is retained at any common time by this update. Directional
coupling, irreversible erasure and a source of new random numbers
are absent from the rule.

## 1. One observation site has a sequence of independent coordinates

Start with independent fair bits at every site of both slices.
Let $Y_t=X_t(0)$, $t\ge0$. Separate the bits $C_t=X_0(t e_1)$
from all other initial bits $W$. Then
$$
                  Y_t=C_t\ \mathbin{\mathrm{XOR}}\
                      f_t(W,C_0,\ldots,C_{t-1}).
$$
The outer bit has a unique path of length $t$ to the origin. No
more distant bit on the ray can arrive in time. Terms using the
previous slice in the recursion lose two steps of spatial reach.
Also only $C_j$ of the **same parity** as $t$ can affect $Y_t$,
since nearest-neighbor steps change color and a previous-slice
step consumes two ticks. This holds on the infinite lattice,
without the wrapping of an odd torus.

Consequently the coordinate change $(W,C)\leftrightarrow(W,Y)$
is bijective and measurable in both directions. Each finite prefix
is an invertible triangular bit map at fixed $W$. Under the product
law the $Y_t$ are iid fair and independent of $W$. More strongly
all odd $Y_t$ are independent of all even ray bits, jointly with
$W$. [Wave.lean](Wave.lean) verifies the wave-front and parity
identities including the exact cubic neighborhood. The inference
to product probabilities is a paper step.

These conclusions concern the initial fair ensemble. The manuscript's
no-return theorem under that ensemble does not automatically apply
after changing it.

## 2. An entire setting interval from one changed bit

Let $U=0.Y_1Y_3Y_5\ldots$ in binary. At the initial slice overwrite
the single current bit $C_0$ with $J=\mathbf1_{\{U<x\}}$, where
$0\le x\le1$. The odd sequence is unaffected. Ties have probability
zero. The observer's record at a single site gives
$$
                        Z=Y_0+U=J+U .
$$
Splitting the uniform fraction at $x$ gives precisely $U_x$, the
uniform law on $[x,x+1)$. Center if desired by subtracting $1/2$.
Only finite information is read by any finite date. The complete
real is the limit of the stream. A prescribed finite prefix of the
fraction is available by tick $2m-1$ for $m$ bits.

Write $P_x$ for the law of **all** prepared sites of both slices.
Couple all settings on the same initial background. The two worlds
coincide unless $U$ lies between the settings. Their probability of
disagreement is $|x-y|$. Already the event $Y_0=1$ has this probability
gap. Hence
$$
             \mathrm{TV}(P_x,P_y)=|x-y| .
$$
This bound is valid even for an observer allowed the complete
configuration at handoff. Every subsequently constructible record,
including an inverse evolution, arbitrary delayed probes, clocks,
feedback, retained waste and any jointly independent supplies, is
a common channel of that configuration. No directed barrier is needed
after the handoff. By [the sampling result](RENEWAL.md), a guaranteed
first full draw leaves no chance of a second fresh full draw of that
setting. Unlimited later randomness from the same world is compatible
with this statement.

This is a single **edited bit**, not a single-bit statistical
bottleneck. Conditional on the written bit the remaining world
depends on the setting. For example, given $J=1$ the fraction
is uniform on $[0,x)$ when $x>0$. Identifying the edited register
alone with the complete state would contradict the hypotheses of
[the encoding theorem](ENCODING.md).

## 3. Sharp prices for any number of specimens

Let $K$ be a fixed nonnegative integer. Split the odd coordinates
into $K$ infinite disjoint streams, for instance by dealing successive
bits cyclically when $K>0$. They define independent uniforms $U_i$.
For $i=1,\ldots,K$ set
$$
                  Y_{2i-2}=J_i=\mathbf1_{\{U_i<x\}} .
$$
Do this in increasing order by overwriting $C_{2i-2}$ using the
triangular equation above. A write cannot alter any earlier required
observation, nor any odd observation. At most $K$ initial bits need
change, all on one ray. Later unassigned even outputs may change.
They are still iid fair conditional on the assigned tags, odd outputs
and $W$, by the same triangular change of the untouched later bits.
At $K=0$ leave the background unchanged.

One fixed site supplies the $K$ samples $J_i+U_i$. At finite
resolution $m$ the first $m$ digits of each fraction arrive by
tick $2Km-1$ for $K,m\ge1$. At separation $d\in[0,1]$ the full TV is
$$
                         1-(1-d)^K.
$$
Indeed the same-background coupling gives equality of the entire
world when none of the fractions falls in the separating strip. The
product sample gives the matching lower bound. At the pair $0,d$
even the event of any positive tag among the first $K$ suffices.
The exact full-law Lipschitz constant is $K$.

Take instead a random finite quota $K$, independent of the setting.
For a realization using no new dynamical randomness, reserve half
of the odd bits as a separate uniform selector. Use an inverse
distribution function for $K$ and split the other half as before.
The selector remains readable. Disjointness of the bits gives
independence of the conditional sample streams given $K$. For a
computable finite-almost-sure quota law whose interval membership
can be decided from a finite prefix almost surely, selection uses
a finite computation almost surely. An arbitrary probability law
here is only a statement of existence. With selector included,
$$
 \mathrm{TV}(P_x,P_y)=1-\mathbb E(1-d)^K .
$$
The upper bound is the same coupling, and integrating the conditional
escape event gives equality. Thus every such quota has persistent
resolution and the optimal Lipschitz constant is $\mathbb E K$,
possibly infinite. In particular the $1/m$ tail example works
with almost surely finitely many edits. Signaling a random count
without a common finite read deadline requires a separate protocol.
For an unbounded quota the selector itself can be read to the
necessary depth and the earlier bits buffered.

**Price in initial probability.** Relative to the original fair
product $P_*$, the prepared law has density
$$
 2^K\,\mathbf1_{\{\text{all assigned tags correct}\}} .
$$
Conditional on the odd bits and $W$ the unedited even outputs are
fair and independent. Thus the density integrates to one even for
random finite $K$. The relative entropy in nats is $(\log 2)\mathbb E K$.
For the specified rule of signaling this is minimal among laws with
the same quota probabilities enforcing all tags. Partition by
quota and correctness. The cell for quota $k$ and success has
reference probability $\Pr(K=k)2^{-k}$ and required probability
$\Pr(K=k)$. Data processing for relative entropy gives the same
lower bound. It is a cost of the stated constraints relative to a
specified background. It does not price energy, programming or an
arbitrary other signal representation.

## 4. Why a law alone cannot supply the bound

* **Same native law, unlimited access.** Let $b_j$, $j\in\mathbb Z$,
  be iid Bernoulli bits of bias $x$. The exact solution
  $X_t(v)=b_{v_1+t}$ supplies one fresh such bit per tick at the
  origin. The transverse neighbors cancel in pairs and the backward
  one cancels the previous slice. For $0,d$ the observed gap tends
  to one by keeping track of any positive bit. A single family
  supplies the whole infinite history, with no further interventions.
  The two slices have extensive setting-dependent correlations.
  This does not arise by finite edits of a common iid background.
* **Exact uniform draws indefinitely.** Similarly assign countably
  many disjoint odd substreams and every even tag using the triangular
  prescription. Every particular coordinate is defined by finite
  recursion on earlier even indices and comparisons terminating
  almost surely. This time the whole initialization is infinite.
  The width-one samples are independent. Even the tag sequence alone
  separates every distinct pair by empirical frequencies. Starting
  from the common fair background, the probability of satisfying all
  but finitely many tags is zero. Such a law cannot be obtained by
  changing finitely many initial bits chosen in any manner from the
  fair product. A finite change need not affect just finitely many
  outputs, so use absolute continuity as explained below.
* **Finite modification alone.** One exact bit recording $x\ge1/2$
  gives a unit gap around that boundary. Alternatively a single
  Bernoulli draw of bias $\sqrt{x}$ gives continuity with infinite
  slope at zero. Neither example needs growing memory.

For clarity, the fair product gives measure zero to every null
event pulled back by a fixed finite bit flip, by invariance. The
union over all finite flip sets is countable. Any random finite
editing procedure on that same background therefore gives a law
absolutely continuous relative to it. More generally, on a countable
finite-alphabet lattice, finitely changed laws from an arbitrary one
background are dominated by a countable mixture of all finitely
permuted versions of the background (permute symbols at each of
finitely many sites). The resulting TV space is separable. If a
setting $x$ has $\lim_m\sup_\pi\Pr_x^\pi(N\ge m)>0$ with full
fresh draws, the lower bound in RENEWAL at **each other setting**
isolates $P_x$ from them by this positive gap, even if a different
strategy is used at each length. There can be only countably many
such isolated laws in a separable metric space. This is much weaker
than a uniform tail bound. It does not protect an all-dyadic domain.

A finite torus with $M$ possible global states and no extra inputs
cannot emit an arbitrarily long iid stream of nondegenerate binary
observations. Every word of length $m$ would need positive probability,
so $2^m\le M$. Renewal of a finite controller alone cannot alter
this bound.

## 5. What quantity is unknown?

There is an absolute obstruction if the target itself is a measurable
function $g$ of the full prepared state and $P_x(g=x)=1$. Distinct
settings have disjoint full-state supports in the measure-theoretic
sense, hence TV one. Under invertible dynamics this remains true for
a quantity reconstructible from the past. It applies to conditional
laws of a genuine internal parameter at every value where the stated
property holds. It does not prove that an **embedded observer** can
perform that reconstruction.

The positive example treats $x$ as an index of preparation ensembles.
No exact copy of $x$ remains in the prepared world. The distinction
is essential for using a Lipschitz bound on the **whole** world in
OI. A bound confined to what is causally reachable could still hold
for a retained physical quantity. [The causal construction](CONE.md) gives such a bound against
all interventions in a growing region, including returning waves.
The [countable recovery obstruction](HANDOFF.md) also applies when
the handoff time is unknown. The [loader and release analysis](LOADING.md)
identifies where the positive law enters. No particular preparation measure, clock,
readout or feedback processor follows from the wave equation alone.
