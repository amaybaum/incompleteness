# A sample and the records of its preparation

WP-2, #2076. Non-blind research draft. Results A and B are valid for
full joint testing with the hypotheses below. The constants 1 and 2 in
the proposed pair and simulator bounds can both be reduced under exact
physical processing of the joint records. A single extra bit shows why
zero excess cost matters.

## 1. Three different meanings of a shift

Take $X=\mathbb R$ or $X=\mathbb Z[1/2]$. Let $U_x$ be Lebesgue measure
on $I_x=[x-1/2,x+1/2)$ and let $P_x$ be the joint law of $(Z,H)$ with
$Z\sim U_x$. Use standard Borel records, including a countable stream
of accessible records when appropriate. Write TV for the supremum
of absolute event gaps, and $D$ for the corresponding supremum over
permitted binary tests.

* **Test symmetry** means that each signed dyadic shift can precede
  every test with its required probabilities. This gives invariance of
  $D$. To identify $D$ with joint TV it suffices to have the events of
  a countable generating algebra, or other tests attaining that
  supremum in the limit for each pair. A different (possibly
  incompatible) test for each decision need not reveal a joint law.
* **Joint processing** means a single Markov kernel per shift takes
  $P_x$ to $P_{x+h}$ simultaneously for every $x$. Require this also
  for the negative shift. Their compositions need only restore these
  laws. This preserves the mass common to any finite list of preparations.
* **Sample transport** additionally sends the actual $Z$ to $Z+h$
  almost surely. The conditional history can still be randomized.

Use [prefix replay](../PREFIX.md) at a single anchor $a$. The integer
part and successive bits, with trailing zeros at ties, are the only
access to the setting. The common world includes all correlations that
can reach later tests. On the event $N_a\le m$ the entire record under
investigation agrees for every input in the anchor cylinder. Thus a
subprobability of mass $1-q_m$, with $q_m=\Pr(N_a>m)$, is dominated
by every law there. Require finite mean at the anchor. This says nothing
about a run time bound for later experiments.

## 2. One anchor, two complementary expansions

The projected common mass is at most $1-2^{-m}$ by intersecting the
support at the left endpoint with supports along a sequence approaching
the right endpoint. Thus $e_m=q_m-2^{-m}\ge0$, $e_0=0$ and
$\sum_{m\ge1}e_m=\mathbb E N_a-2=\delta$. This uses no shift.

Under test symmetry the prefix bound gives $D(x,y)\le q_m$ for
$|x-y|<2^{-m}$ by shifting both into the anchor cylinder. It gives
uniform continuity since $q_m\to0$. Extend to the missing endpoint by
approach from below. The real domain has full metric translation
symmetry by density and continuity. The dyadic domain admits the
continuous distance extension. Neither step supplies a physical command.

Write $D(d)$ for the gap at distance $d$ and $f(d)=D(d)-d$ on $[0,1]$.
When the sample's threshold tests are available, $f\ge0$ and $f(1)=0$.
Subadditivity for sums at most one gives, for **either** expansion
$d=\sum_{m\ge1} b_m 2^{-m}$,

$$
  f(d)\le\sum b_m e_m,\qquad
  f(d)+f(1-d)\le\delta .
$$

Use finite partial sums, continuity and the complementary digits $1-b_m$.
Two terminating expansions can count the last bit twice. The first
inequality still bounds operational excess without full joint testing.
For $d\ge1$ the sample already gives TV one. Equal-prior success is
$(1+D)/2$, so a bound on the excess gap is divided by two for success
and capped by $(1-d)/2$ for $d<1$.

**Exact and approximate simulation.** Now require $D$ to be joint TV.
Disintegrate $P_x=U_x K_x$, where the notation keeps the original $Z$.
For $|x-y|\le1$,

$$
 f(|x-y|)=\int_{I_x\cap I_y}\mathrm{TV}(K_x(z),K_y(z))\,dz .
$$

Outside the overlap the two disjoint remainders give exactly $|x-y|$.
On the overlap, the conditional TV can be computed using a countable
generating algebra closed under complements. Choosing the first event
within any positive tolerance of the conditional supremum is measurable.
This proves equality, including the direction requiring a single joint
event. Existence of regular conditional laws and such measurable tests
is the role of the space assumptions.

Set $K(z)=K_j(z)$ on $I_j$ for integer $j$. For $j\le x\le j+1$ the
two tile errors sum to $f(x-j)+f(j+1-x)\le\delta$. Thus one common
simulator has error at most $\min(1,\delta)$ uniformly. Only countably
many versions are patched. Each comparison with a particular $P_x$ is
almost everywhere, with no claim that arbitrary conditional versions
agree pointwise outside one universal null set.

At $\delta=0$ this proves Result A. More generally, for this flat
sample **equality of all pair TVs with the projected TVs is equivalent
to a common kernel**, without a cost or a shift assumption. Necessity
follows by projection and contraction. A countable cover and comparisons
with its tiles suffice for the reverse direction. A wasteful reader
may have a common kernel at any larger mean cost. A kernel is a
statistical existence statement. It need not be computable or physically
implementable by the observer.

## 3. Failure with separate binary tests

An inaccessible copy of $\lfloor x\rfloor$ already invalidates inference
from tests of $Z$ alone to a law including that copy. There is a stronger
failure. Even an **available** binary test can fail to be reproducible
from $Z$ while all pairwise operational gaps are unchanged.

Use the [geometric cell reader](../README.md#first-construction). Retain
the prefix of depth $J$ as private device state. Allow a single terminal
choice between a decoded sample threshold and a coin with probability
$p(x)=\mathrm{dist}(x,\mathbb Z)$. A shift adds to a private dyadic
offset $h$, initially zero. Threshold tests use the translated decoder.
Here is how to answer the second question at $x+h$ with no further
setting digits.

Start with a probability interval $[0,1]$ containing all feasible
values. At depth $j$ choose a nested closed interval of length $2^{-j}$
containing the range of $p(\cdot+h)$ on the new prefix. This is possible
by the Lipschitz bound. Choose the smallest possible left endpoint,
using the closed range. Write its increase from the previous endpoint
as $2^{-j}c_j$, $0\le c_j\le1$. Given the stored prefix and $J=j$,
answer with probability $c_j$. The geometric weights telescope to the
desired answer. The endpoints are dyadic for dyadic $h$.
All shift words compose, and every test gap is at most the sample TV.
There is no joint inspection of the private state, nor repeated access
to the coin after answering.

If a single decision from $Z$ had this probability, some $0\le g\le1$
would satisfy $p(x)=\int_{I_x}g$. By continuity this would hold also
on the real line from a dense domain. The integral has derivative
$g(x+1/2)-g(x-1/2)$ almost everywhere. Periodicity of $p$ makes
the sum of $n$ consecutive integer translates of this derivative
$n p'(x)$ almost everywhere. It telescopes to a bounded difference,
impossible on a positive-measure interval with slope one. The operational
bound survives. Simulation of all decisions does not follow.

## 4. The positive control and the sharp counterfamily

Two independent comparison thresholds can share the setting tape.
Read until both comparisons are decided. At depth $m$, with
$w=2^{-m}$, the probability at least one is undecided is $2w-w^2$.
Summing gives $4-4/3=8/3$. The joint sample density is one on a unit
square. The overlap at $0\le d\le1$ has area $(1-d)^2$, so TV is
$2d-d^2$. Timing and work are excluded from these two output laws.
The same argument gives $1-(1-d)^k$ for $k$ samples and replaces the
tail by $1-(1-w)^k$.

**An extremal one-bit history.** With probability $\lambda$ use a fair
bit $C$ to choose which half of $I_x$ to sample. Otherwise use the
ordinary unit sampler and output an independent fair bit. In the first
branch write $2x=J+s$, compare a fresh uniform $V$ with $s$, and put

$$
 Z=(J+V+\mathbf 1_{\{V<s\}}+C-1)/2 .
$$

Only $(Z,C)$ is delivered. The marked branch consumes one extra leading
digit and then a geometric comparison. The mixture has $\delta=\lambda$.
Both branches preserve the joint law under $(Z,C)\mapsto(Z+h,C)$.
On the sample overlap the conditional mark changes by $\lambda$ exactly
where the two half assignments disagree. Thus

$$
 f(d)=\lambda\min(d,1-d),\qquad 0\le d\le1 .
$$

At a half-unit separation the excess is $\delta/2$. The proposed
binary-weight bound is attained there, since $e_1=\lambda/2$.
The best uniform simulator error preserving $Z$ is also $\lambda/2$.
A fair bit attains it. For the lower bound take $n+1$ consecutive
half-spaced centers. On each adjacent overlap the two local simulator
errors sum to at least $\lambda/2$ after integration. The left and
right overlaps at each center are disjoint up to null endpoints.
Divide by $n+1$ and let $n$ grow. See [the stronger bounds](BOUNDS.md)
for the general upper bounds and [the physical attacks](PHYSICS.md)
for how little memory suffices.

## 5. Where flatness enters

For continuous translation families with marginal profile $d_Z(t)$,
prefix replay still controls the full gap by sums of tails along any
chain of dyadic steps. Subtracting $d_Z(t)$ now leaves the extra term
$\sum b_m d_Z(2^{-m})-d_Z(t)$. Rescaling a uniform width and the unit
of the digit tape together preserves the flat proof. Calibration and
tape scale must be stated.

For densities $p_x(z),p_y(z)$ the conditional excess is the integral
of the local smaller mass minus the joint overlap. When the marginal
weights differ, this can vanish even with different conditional laws.
For example take $p_x(1)=x$, $p_x(0)=1-x$ on $[0,1]$. Split the first
atom into two observable masses $\min(x,1/2)$ and $(x-1/2)_+$.
Every pair still has TV $|x-y|$ by monotonicity, yet the conditional
split depends on $x$. This example concerns the pair-TV criterion,
without a translation premise. Equality for **all prior-weighted**
binary decisions restores sufficiency for a dominated family on
standard Borel spaces. For each pair compare the signed measures
$P_x-rP_y$ and their projections for all rational $r>0$. Equality of
their variation forces no cancellation on the fibers. At almost every
common point let rational $r$ approach the ratio of the two marginal
densities. The limiting fiber difference has one sign and zero mass,
so the conditional laws agree. Patch a countable cover up to null
sets from a countable subfamily of marginal supports, obtained by
approaching the supremal union measure under a dominating probability.
