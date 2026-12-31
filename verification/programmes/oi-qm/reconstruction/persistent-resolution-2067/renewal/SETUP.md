# When does a physical starting budget have a uniform tail?

A hard limit on the size of each apparatus is sufficient in
[CONE](CONE.md). It is unnecessary. Here are weaker sufficient
conditions. They matter because finite resources in every individual
run need not provide a common bound over an experimental class.

## 1. An almost surely terminating choice of resources

Consider a setup procedure applied to the initial ensemble of CONE.
At each stage it can inspect finitely many **initial** bits, keep
records and take finite-alphabet actions, possibly using additional
independent randomness. Interpret this as allocating pre-existing
equipment in an idealized snapshot. Specify the following conditions.

* For each $m$ there is a finite deterministic radius $R_m$ bounding
  the footprint through $m$ setup steps, including all conditional
  choices. If setup has finished by then, it can subsequently operate
  indefinitely in the forward cone of that radius.
* At each finite horizon there are finitely many observation and
  action histories. The class of deterministic policies is closed
  under limits which agree eventually on every fixed finite history.
  One may include randomized mixtures by averaging, provided the
  deterministic policies are themselves in the allowed class.
* Every allowed policy finishes setup almost surely at every
  $x\in[0,1]$. No unbounded setting-dependent information enters
  from outside the indicated data. The controller may retain
  the whole setup history.

Write $A$ for the setup duration. Then
$$
          \lim_{m\to\infty}\sup_{x,\pi}\Pr_x^\pi(A>m)=0 .
$$
Indeed the probability of continuing past $m$ depends on only
a finite policy table and is continuous in the label by the fixed
radius bound, even for decisions based on correlated initial data.
Every sequence of policies has a subsequence stabilizing on
each finite table, by diagonal extraction. Its limit is admitted.
If the claim failed one could choose increasingly long deadlines,
policies and settings with survival probability bounded below by
some $c>0$. Extract such a convergent subsequence, also converging
in $x$ by compactness. At every fixed earlier deadline its limit
would have survival probability at least $c$. This contradicts
almost sure termination. The same argument applies to sample
counts when the fixed-count survival probabilities are continuous
in the policy and setting, which needs a separate check if waiting
time is unbounded.

For arbitrary later experiments treat a setup unfinished at $m$
as one common failure symbol. Couple the truncated records using
the short-interval representation at $R_m$. When the coupled
records agree and setup succeeded, use the same future channel.
When both failed, allow disagreement at cost at most the failure
probability at the first setting. Equivalently subtract the common
mass of the successful truncated records. With
$L_m=\#\{j:r_j\le R_m+1\}$,
$$
             D_\pi(x,y)\le
             \min(1,2^{L_m}|x-y|)+\Pr_x^\pi(A>m).
$$
Here the truncated record must include the entire subsequent
experiment on success. It is simulated by a fixed-radius policy
which stops on setup failure. We can first take a large $m$ and
then a small separation. This proves persistent resolution
without an independent or publicly announced initial radius.
The construction does not make a remote device appear at the
time it is needed. It gives an upper bound even for a more
capable setup protocol.

**Why closedness matters.** Allow any deterministic finite initial
reach as a policy but exclude the policy that continues expanding
forever. Each allowed run finishes, yet the family can implement
the attacks of CONE. One can encode this choice by a unary string
of continuation commands ended by a stop. Its missing limit is
exactly the never-stopping policy. Physical termination for every
finite program offered by an experimenter is thus insufficient.
A finite branching mechanism which forces stopping even for an
unending sequence of attempted continuations meets the stronger
test if the remaining hypotheses hold.

## 2. Selection and uncharged correlations

If one studies only worlds in which an observer is already present,
the selecting event belongs to the model. Suppose an event $B$
and every subsequent test on success are part of a protected
experiment with TV bound $g(d)$. If $\Pr_x(B)\ge c>0$ at all
settings, conditional records have TV at most $\min(1,g(d)/c)$.
For two laws let $p\ge q$ be the two probabilities of $B$.
The common mass on $B$ before rescaling is at least $p-g(d)$,
since at most $1-p$ of the original common mass can lie outside.
The common conditional mass is at least $(p-g(d))/p$.

Reweighting arbitrarily rare successes can defeat a common
bound. In [the random example](PROVISION.md), selecting worlds
with $L=j$ permits a gap of one at separation $2^{-j}$ for each
$j$, at success probability $2^{-j}$. The success flag alone
is independent of the setting. Even conditioning on an event
of constant probability needs the **joint** protection hypothesis.
An environmental key outside the accessible cone can be
individually fair and still invalidate that hypothesis.

The argument moves a physical question to a smaller set of
premises. It does not follow from the mere description of the
observer as embedded. Which initialization histories can be
selected, how far formerly constructed apparatus can reach,
what work a failed attempt consumes and whether a source
remains available for another attempt must be determined
independently.
