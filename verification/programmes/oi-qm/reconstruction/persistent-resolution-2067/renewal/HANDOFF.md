# A physical setting survives an unknown release time

This is a different countability obstruction from the one about
[encoding a translated uniform](ENCODING.md). Here the full handoff
state may be uncountable, the receiver need not ask for samples and
no uniform detection law is assumed.

## 1. A distinction about the setting

Let $S$ be a complete initial microstate and $X=g(S)$ the **actual
internal quantity** at that stage. At each setting $x$ under discussion
require an initial law supported on $g^{-1}(x)$. This includes regular
conditional laws for almost every $x$ under a nonatomic prior.
Contrast an ensemble index which need not be a function of any state.
Let $Y$ denote the complete handoff state, and $P_x$ its law.
For the moment consider the TV of $P_x$, irrespective of what an
embedded apparatus can read.

Suppose there is a single sequence of measurable candidate values
$f_0(Y), f_1(Y),\ldots$ which includes $X$ almost surely under every
such experiment. A failure symbol can represent a missing candidate.
No bound on the index is needed.

**Countable recovery theorem.** For any fixed probability $\mu$
on handoff states,
$$
               \mathrm{TV}(P_x,\mu)=1
       \quad\text{for all but countably many }x .
$$
Indeed each $f_j$ has only countably many atoms under $\mu$. Outside
their countable union, the event that the list contains $x$ has
$\mu$-probability zero and $P_x$-probability one. Taking $\mu=P_a$
shows that the gap is one against every reference $a$ except at
countably many alternatives. No separable TV family can cover an
uncountable such set. Cover a separable family by countably many
open balls of radius $1/2$ and apply the assertion at their centers.
Thus no such family on an uncountable subset of the real line
can be continuous in TV.
For an interval the small-distance supremum is one.

The same proof gives lower bound $p$ in place of one when the
correct value appears with probability at least $p>0$. It needs
no measurable selection over settings and no regularity of their
probability weights. It does require measurable candidate events.

## 2. The actual reversible rule and the scope beyond it

* In a closed reversible discrete-time world, let $Y=F^T S$ with
  a finite integer $T$ almost surely, possibly state dependent,
  arbitrarily long, hidden or randomized. Include controller and
  environment in $S$. The list $f_j(Y)=g(F^{-j}Y)$ works.
  The cubic rule in [the native analysis](NATIVE.md) has the
  local inverse $(p,c)\mapsto(Ap-c,p)$ where $A$ sums the six
  neighbors. This proof needs no accessible preparation clock.
* The conclusion holds also for irreversible rules whose preimages
  can be listed measurably. One example interleaves known invertible
  evolutions with a finite number of edits at a finite number of
  sites of a countable finite-alphabet lattice, over any finite
  run. Enumerate every finite intervention history, including sites,
  times, overwritten symbols and the earlier values, and undo it.
  It does not matter how the interventions were chosen. The unchanged
  part has to be governed by the specified invertible rule.
* More generally for a Borel map with countable fibers on standard
  Borel spaces, the Lusin–Novikov theorem on Borel relations with
  countable sections gives a countable family of partial Borel inverse
  branches. Direct enumeration suffices in the preceding applications.
  No such result follows from finite spatial range alone. Resetting
  a bit at every site of an infinite lattice can have uncountable
  fibers in one tick.

In particular, **finite local erasure in an otherwise reversible
world cannot make the whole world TV-continuous for a retained
continuum of initial physical values**. This includes finitely
many irreversible edits with no uniform bound on their number.
Uncountable preimages alone do not guarantee success. Resetting an
unrelated track could leave the entire setting readable. A hidden
continuous release time, a lost exterior, extra noninvertible
physics or a control family that itself depends on the setting
needs a separate analysis. When the integer tick count is known,
one inverse candidate suffices even for two settings.

The conclusion is stronger in combination with finite modification
of a common countable background. Such handoff laws are dominated
by one probability, as proved in NATIVE. Every candidate function
under that probability has at most countably many atoms. Thus
**only countably many actual values** can have the proposed handoff
at all, without requiring Lipschitz continuity. This restriction is
on complete states. It does not transfer to their projections.

## 3. A finite readout sufficient to defeat resolution

A full inverse on the whole infinite world is not always needed.
A critic observed that for two singular laws on a countable
finite-alphabet field, unrestricted finite simultaneous snapshots
and arbitrary joint tests already give gap supremum one.
Approximate a separating event in the sum of the two laws by
a finite cylinder event to error below $\epsilon$, using that
the cylinder algebra generates the product sigma field. The
resulting lookup test has gap at least $1-\epsilon$. This
requires no local formula for the internal parameter, but the
required radius, table and physical implementation are unspecified.
The following more quantitative version uses an inverse list.
Suppose a receiver can recover an initial binary setting prefix of
any requested length for each candidate time $j=0,\ldots,m$ and
can test membership of a proposed prefix in that list. For example
a simultaneous snapshot of the radius-$m$ neighborhood of the
corresponding initial digit sites, both slices included, suffices
under the binary wave rule. Compute successively smaller inverse
cones. Availability of that snapshot or the corresponding stored
records is a physical premise.

Given $M$ nearby alternatives with distinct length-$b$ prefixes
and $\Pr_x(T\le m)\ge1-\rho$ for each, compare to one common
reference setting $a$. Under $P_a$ the expected number of those
prefixes in the list is at most $m+1$. For some alternative the
reference acceptance probability is at most $(m+1)/M$. Under that
alternative the same test accepts with probability at least
$1-\rho$. Thus one permitted test achieves at least
$$
              1-\rho-\frac{m+1}{M}.
$$
For a list with at most $B$ possible alternatives in any record
replace $m+1$ by $B$. No independence is required. A one-sided
readout error under each law loses at most the two error bounds
combined. The size of the selected prefix and the tested alternative
are fixed before the experiment.

For uncountably many settings on a bounded interval and fixed
$\rho>0$, some finite $m$ works on an uncountable subset, since
the countable union over $m$ covers the settings. A finite cover
by short intervals then supplies arbitrarily close alternatives
in arbitrary finite numbers, with a suitable finite $b$ for each
finite selection. The gap supremum tends to one, without a uniform
time tail. On a dense countable domain the same conclusion holds
if the times are uniformly tight. A separate small-time condition
is important in that case. For example an invertible shift on a
single marked tape can take countably many initial marker positions
to the same handoff position at different deterministic times.

**What this does and does not decide for an embedded observer.**
Information in the inverse list can be dispersed over a very large
region. A complete snapshot of a spacelike set at the handoff may
be impossible for a device assembled later. One needs a mechanism
for actually collecting the required readings with their timestamps.
The full-state theorem excludes a proposed sufficient route to
resolution. The finite argument tests a particular class of
accessible records. Neither grants a new measurement capability
in OI.

## 4. Integer checks for arbitrary probabilities

[Recovery.lean](Recovery.lean) checks the countable covering argument
in a way that uses no rationality of actual test probabilities.
For a countable dense list of proposed reference laws indexed by $i$,
give $x$ score $\lfloor4p\rfloor$ where $p$ is its probability
under reference $i$ of appearing in the first $n$ candidate slots.
For distinct $x$ the scores sum to at most $4n$ by integrating
the list bound. For each actual $x$ some reference is within $1/4$
in TV and detection on a long enough finite list has probability
above $3/4$ under $P_x$. Thus for that reference and length the score
is positive. Lean proves that the two score hypotheses imply a
cover by finite lists indexed by pairs of naturals, giving countability.
It also checks the finite pigeonhole inequality and cancellation of
a known inverse at any finite time. For the finite bound one may use
scale $b$ in place of four and a threshold just above $b(m+1)/M$,
then let $b$ grow. The connection from physical tests to probability
scores and the countable-atom proof are written arguments.
