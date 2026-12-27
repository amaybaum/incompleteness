# What control and geometry actually follow?

Throughout, the received sample has law $U_x$, uniform on the unit
interval about $x$, and the joint law is $P_x$. Suppose a common
lift $L$ appends a randomized history to the unchanged sample, with
$\sup_x\mathrm{TV}(P_x,LU_x)\le\eta$. This section does not assume
that a device can run $L$ unless expressly stated. Let
$d(t)=\min(1,|t|)$.

## 1. Exact replacement, processing and repeated use

Projection and the triangle inequality give

$$
 d(x-y)\le\mathrm{TV}(P_x,P_y)\le\min(1,d(x-y)+2\eta).
$$

For one specified pair on the overlap, marking disjoint pieces of
length at most $\eta$ at the two settings shows sharpness. A bounded
decision reward in $[0,1]$ can be reproduced to error $\eta$ given
access to the lift. At zero error a shift can be simulated by projecting
to $Z$, adding $h$ and running $L$. With error $\eta$ the same simulation
has endpoint error at most $\eta$ for **any** word of shifts and
reflections, since the sample itself is correct after every step.
This comparison uses a fresh output record. It does not reset the
observer's earlier memories.

For an actual operation carrying $z$ to $z+h$ and applying a channel
$A_{h,z}$ to its history, the TV error at label $x$ differs by at most
$2\eta$ from
$$
 \int_{I_x}\mathrm{TV}(A_{h,z}K(z),K(z+h))\,dz ,
$$
by replacing the two joint laws by their lifts. With $H=Z$ and a
nonzero shift, keeping $H$ unchanged gives error one despite exact
redundancy. With $H$ constant at negative samples and an independent
fair bit at positive ones, a deterministic invertible update of records
cannot implement a shift crossing zero. Its output sample has to be
$z+h$ almost surely, by intersecting the required supports for the
countable dense family of intervals containing $z$. A single input
history at such a negative $z$ cannot yield both required outcomes.
Statistical sufficiency can require fresh randomness.

Approximate commands with mixed-sequence error at most $\epsilon$ per
step telescope to at most $\min(1,n\epsilon)$ after $n$ uses. If a
controller instead appends a permanent error flag with independent
probability $\epsilon$ each time, the probability of at least one
error is $1-(1-\epsilon)^n$. Conditional coupling gives this latter
bound when each step has a probability of divergence at most
$\epsilon$ given the two histories still match. The same product bound
applies to $n$ independent fresh samples with lifting error $\eta$
per sample. Marginal estimates alone do not license a product.
A succession of measurements of one original sample remains a single
channel. It cannot yield the TV of independent fresh draws.

## 2. Reversible processing and an explicit stability bound

Suppose $g$ is a bijection of the whole label domain, either the real
line or all dyadics. Suppose a common channel from the joint record
approximates $P_{g(x)}$ within $\epsilon$ at every label and another
does the same for the inverse. Projection and the previous inequality
applied in the two directions imply
$$
 |d(g(y)-g(x))-d(y-x)|\le b,\qquad b=2(\eta+\epsilon).
$$
If the sharper pairwise excess bound $\delta/2$ of [joint processing](BOUNDS.md)
is available one can instead take $b=\delta/2+2\epsilon$.
For $b<1/3$ there is one sign $\sigma$ for which, with $t=y-x\ge0$,

$$
 |g(y)-g(x)-\sigma t|\le b\left(\frac{t}{1-b}+2\right).
$$

Choose any admissible spacing $s\in[1/2,1-b)$. Every step of length
$s$ has absolute image length between $s-b$ and $s+b$. Consecutive
equal steps cannot have opposite signs. Their sum would have magnitude
at most $2b$ where it must be at least $1-b$. Rays starting less than
$1-b$ apart stay within a bounded distance at equal step counts, so
have the same sign. Chain such comparisons to connect all starts.
The sign is independent of the spacing by following each ray toward
infinity. Indeed, each point of a second ray is within $s$ of a point
on the first, with bounded image difference. For a remaining step
$0\le r<s$, the signed image increment is at most $r+b$ and at least
$r-2b$ by subtracting the upper bound for the complementary step
$s-r$ from the lower bound for $s$. Sum over the full steps and let
$s$ tend to $1-b$ from below.

At zero error this gives $g(x)=\sigma x+g(0)$. In finite dimension
the [completion argument](../COMPLETION.md) applies with exact
translations, persistent resolution and coarse visibility. Its
invariant inner product need not be the TV metric. A stationary
source alone does not imply that translations are available to every
later experiment. Nor do small errors automatically give a common
exact invariant form in multiple dimensions. On a fixed region the
one-dimensional estimate bounds error relative to one rigid motion.
For an isotropic higher-dimensional profile, pair-distance errors
on an unsaturated region also bound the local Gram matrix. If all
pair distances of a configuration are at most $R<1-b$, each squared
distance changes by at most $b(2R+b)$. Polarization about one point
bounds each Gram entry change by $3b(2R+b)/2$. This requires the
calibrated radial profile $d(\|x-y\|)$ on both configurations.

**Exact shifts are a stronger regime.** If actual joint shifts compose
exactly and the prefix theorem applies, the full metric remains shift invariant
under enlarging the tests by common postprocessing, provided the
original tests are retained. This holds even when $\delta>0$. Visibility
from the sample and [completion](../COMPLETION.md) still give exact
affineness for exact reversible controls. Statistical redundancy is
sufficient for the existence of simulation channels and unnecessary
for this geometry. A noisy deadline may instead destroy the metric
continuity premise.

## 3. Can small errors permit large effects?

**Repeated imperfect control.** On bare samples use the identity
processor as an approximation to
$g(x)=x+\max(0,\min(\epsilon,x))$ and its inverse for $0<\epsilon\le1$, dyadic on the dyadic domain.
This increasing
bijection moves each point at most $\epsilon$, so both one-use errors
are at most $\epsilon$. Starting at $x=1$ the ideal iterates move by
$n\epsilon$ while the physical identity does not. The error reaches
one. This is a comparison of an imperfect implementation with its
target, not amplification of accessible information by the identity.

**Exact control, small nonsimulable part.** The following counterexample
concerns the hypothesis of approximate redundancy alone. It gives
neither exact original-coordinate shifts nor prefix preparation.
For $0<\eta<1$ put $w=1-\eta$. On the real line let $\phi(x)=x$
for $x<0$ and $\phi(x)=wx$ otherwise. Give untagged data the law
obtained by pulling Lebesgue measure on
$[\phi(x)-w/2,\phi(x)+w/2]$ back through $\phi$. It has mass $w$,
is supported inside $I_x$ by the lower slope bound and has density
at most one by the upper slope bound. Fill the residual of $U_x$
with tagged observations revealing $x$. The always-untagged simulator
has error $\eta$.

Every rigid motion $F$ in the $\phi$ coordinate induces an exact
operationally reversible map $g=\phi^{-1}F\phi$. Send untagged
samples through $g$. On the disclosed setting branch generate the
normalized residual at $g(x)$ with that tag. The inverse restores
the preparation law. Reflection gives slopes $-1/w$ and $-w$ on
opposite rays, at unbounded distance from every affine map.
Translations by one in the transformed coordinate accumulate an
ordinary-coordinate discrepancy $n(1/w-1)$ from $x=0$ after $n$
iterations compared to unit translations. Exact operations still
cannot increase distinguishability of the joint preparations.
The distance-dependent allowance in section 2 has real content.

With a discontinuous setting tag the protected geometry can fail
even locally in topology. Swap two labels at distance at most
$\eta$ and fix all others. Take as history a second sample coupled
maximally to the first with the law of the swapped label. Use equality
on the common interval and independent normalized residuals elsewhere,
with reverse coupling for the swapped partner. Exchanging coordinates
implements this involution exactly. Copying $Z$ gives error at most
$\eta$. These examples cannot be imported into the fully shift-invariant
prefix experiment.

## 4. A sharper one-way check for affine controls

Even a contraction of every distance need not process one unit sample
into the desired new one. On the unbounded real line, for a target
$U_{ax+b}$, $a\ne0$, put $\ell=1/|a|$, $m=\lfloor\ell\rfloor$ and
$r=\ell-m$. The optimal uniform TV error over channels of one bare
observation is

$$
 E(a)=r(1-r)/\ell .
$$

This also holds for dyadic inputs with real outputs by continuity
of the output laws in TV. For the lower bound average $x$ uniformly
on $[-T,T]$. Apart from an edge event of probability tending to zero,
given an observed $z$ the label is uniform on a unit interval.
The processor's output $Y$ is conditionally independent of this
label given $z$. Thus $((Y-b)/a-x)$ modulo one is asymptotically
uniform. With the desired joint law it is the wrapping of a centered
uniform of length $\ell$, whose density is $(m+1)/\ell$ on length
$r$ and $m/\ell$ on the rest. Its TV from uniform is the displayed
quantity. The test uses the label only to compare the two joint laws
in this lower-bound proof. Any uniform approximation bounds that
comparison by its worst conditional error.

For $\ell<1$, $Y=aZ+b$ attains the bound. Otherwise use
$Y=a(Z+1/2+V-\ell/2)+b$. Put mass $(m-j)/(m(m+1))$ at $V=j$ and
mass $(j+1)/(m(m+1))$ at $V=j+r$ for $0\le j<m$, adding coincidences.
The weights sum to one. On $[0,\ell]$ the density of
$Z-x+1/2+V$ is $1/(m+1)$ where the fractional part is below $r$
and $1/m$ otherwise, by adding the covering unit intervals. Integration
against $1/\ell$ gives equality.

Thus the nonzero exactly attainable slopes are $\pm1/m$ for positive
integers $m$. For dyadic self-maps the integer $m$ must be a power
of two and the intercept dyadic. A constant target is immediate.
Slope $2/3$ costs $1/6$ despite ordinary metric contraction.
For joint preparations simulable to error $\eta$, any one-way
implementation to error $\epsilon$ requires $E(a)\le\eta+\epsilon$
by precomposing with the lift and projecting. This obstruction is
specific to the sample law. For a Gaussian location experiment with
known variance, independent Gaussian noise supplies the variance
lost by any affine contraction.
