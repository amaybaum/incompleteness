# What the finite record can implement

One real coordinate suffices. The initial background has blank finite-word
tracks and independent fair-bit tapes. Integers occupy finite signed words.
Each completed finite experiment reads and changes finitely many symbols
almost surely. A read head, carry, comparison and first-head selection use
finite control with unbounded tape and time. The controller receives the
settings below. No particular OI lattice update is assumed to run these
algorithms. The infinitely long setting strings are external inputs.
Finiteness of the edits refers to the prepared signal and its workspace.
All arithmetic on finite prefixes uses floor-based integer and fractional
parts even for negative values.

## How the preparation condition gives persistent resolution

In the general argument, let every protocol be a common statistical channel
from the complete preparation record. Include any information carried by
the surroundings. Allow an arbitrary number of subsequent measurements,
renewals and computations. Assume a Borel kernel $x\mapsto P_x$ on one
nonempty bounded open interval. Assume that each such preparation changes
only finitely many countable-valued sites of a common random background,
almost surely. Require exact common shifts in both directions on the entire
real line. Put $D(x,y)=\sup_t|p_t(x)-p_t(y)|$ over binary
test probabilities. Prepending shifts and their inverses implies that
$D$ depends only on $y-x$.

The [finite-change argument](REFERENCES.md#why-finite-changes-restrict-the-programs)
gives one dominating probability on a countably generated space. Densities
form a separable family in $L^1$ since rational simple functions on the
countable cylinder algebra are dense. For any $\eta>0$, cover the preparation
laws by countably many total variation balls of radius $\eta/3$. Their
preimages are measurable because the total variation distance (TV) is a
supremum over the countable algebra, by approximation under the sum of the
two measures. One preimage $A$ has positive length. For $x,y\in A$,
data processing gives $D(x,y)\le\mathrm{TV}(P_x,P_y)<2\eta/3$.

The difference set $A-A$ contains an interval about zero since the length
of $A\cap(A+h)$ tends to the length of $A$ by continuity of translations
in $L^1$. By shift invariance all sufficiently close pairs therefore
satisfy $D(x,y)<\eta$ uniformly over the whole line and all protocols.
This derives persistent resolution at every positive advantage. It
leaves the minimum separation for a given advantage model-dependent.

## One system with a continuing reference source

**Preparation and readout.** Use the [cell sampler](README.md#first-construction)
to prepare a cell for the interval $[x-1/2,x+1/2)$. Write $\mu_x$ for uniform
measure on that interval. The stored word is the cell index and depth.
For any cell $I$, its decoder $K_I$ is uniform measure on $I$. A permitted
terminal question asks whether a draw from the decoder lies below a dyadic
threshold. Refine to the threshold's grid if necessary by choosing a uniform
subcell with fair bits, then compare integer indices. The pointer is one bit.
For repeated partition measurements retain that refined cell and its answer.
Future operations act on the refined cell. The decoder is a mathematical
law for these actions. No continuously valued register is needed.

Only this interface is observed. The experimenter cannot inspect the word,
its length, the coins, elapsed time, or the digits requested. Work records
may remain inaccessible. Completion is eventual, with no fixed deadline.
Supplied sources have canonical binary expansions, terminating in zeros
when possible, and finite integer parts. Requesting arbitrarily many digits
is an additional control resource. For preparation of an arbitrary real
label, the same resource is needed only until the initial sampling stops.
Disconnect it then. No remaining source correlated with the unknown label
is used. A setting for a common shift is independent of that label.

**Controls.** A shift on $I=[k2^{-m},(k+1)2^{-m})$ samples the translated
interval as in the README. It requests the integer part and a prefix of
the normalized left endpoint $k+2^m a$ for a shift by $a$. Reflection
maps the cell index to $-k-1$. Endpoints of the continuous decoder have
zero probability. Both operations use the current data alone without $x$.

**Exactness.** The chance of each added cell equals its length divided by
the starting length. The cells partition the translated interval up to a
null set. Consequently the average of their decoded laws is the translate
of $K_I$. Reflection has the corresponding property pointwise. A dyadic
partition measurement updates the unnormalized law for each answer by
restriction to its event. These identities are linear in the mixing weights
of the incoming cells. Induction, separately on each recorded branch, proves
that every finite adaptive test has the same law as the corresponding
experiment on a single sample $Z$ from $\mu_x$. This also covers events of
the generated transcript by approximation. A shift followed by its
negative acts as the identity in every future test. So do two reflections.

Simulation from $Z$ with a common channel bounds the probability gap by
the total variation of $\mu_x$ and $\mu_y$. Dyadic thresholds approaching
the edge of the overlap attain the supremum. Thus for equally likely preparations

$$
 D(x,y)=\min(1,|x-y|),\qquad P_{\rm best}=(1+D)/2.
$$

This supplies both uniform resolution and visibility. A reversible map
available with its inverse in every test must preserve $D$. On any interval
of diameter less than one it preserves ordinary distances. It is therefore
a translation or reflected translation there. Overlapping intervals agree
on the sign and offset, so this holds globally.

**Two costs.** At each shift the new depth is the old depth plus an
independent geometric random variable of mean two. After preparation
and $r$ shifts with no other operations the expected depth is $2(r+1)$.
A controller at depth $m$ can need $m+J$ fractional digits of the original
setting. There is no fixed upper bound. For a fresh preparation the
probability of depth one is $1/2$. After a shift and its inverse it is zero.
A depth flag therefore destroys the claimed operational inverse. Timing
that reveals this flag has the same effect.

The model implements all four conditions at the specified interface.
The continuing source answers a request at a depth chosen by the processor.
The [program bound](REFERENCES.md) proves why a single independently
prepared finite change to a common background cannot supply every such
command. An autonomous physical origin for the actuator remains open.

## A discrete alternative with exact inverses on complete records

Restrict commands to signed dyadics and use different storage. Let
$\sigma$ be a fair sign and $E$ an independent uniform binary fraction in
$[0,1)$. Store the sign, fraction and a finite integer

$$
 A=\lfloor\sigma x+1/2-E\rfloor,\qquad Z=\sigma(A+E).
$$

Only the integer has to be written at preparation. Comparison from
successive prefixes terminates almost surely because the boundary
event has probability zero. For dyadic $x$ a fixed fractional depth
suffices up to null endpoints. A general real $x$ again needs a supplied
source of prefixes. Conditional on either sign, $Z$ is uniform on the
unit interval centered at $x$ up to null endpoints.

For $a=j/2^r$, add $\sigma j$ to the signed integer
$2^r A+\lfloor 2^r E\rfloor$. Divide with nonnegative remainder by $2^r$
to form the new integer and first $r$ fractional digits. The unread tail
is unchanged. This is a bijection with inverse $-a$. Negating the sign
alone realizes reflection. The complete stored law is restored because
$(\sigma,Z)$ determines $(\sigma,A,E)$ apart from the fixed binary endpoint
convention. The sign is independent of $Z$ for every label. Even complete
access to this stored triple gives exactly the same TV bound. The claim
excludes discarded construction history and any copy of the source.

**Dense and unrestricted.** Each shift has a disjoint finite command word.
There is no common bound on their sizes. In this model each test is
continuous in $x$ by the explicit TV bound. More generally, if every
individual test is continuous, exact dense shifts give full invariance
of the supremum $D$. For $a_j\to a$ in the subgroup, pass to the limit in
$|p_t(x+a_j)-p_t(y+a_j)|\le D(x,y)$ for each test first. Take the supremum
and use the reverse shift for equality. This proves symmetry of a metric.
It does not construct the missing exact control.

With mere measurability one can attach a bit for membership in the dyadic
subgroup. All dyadic shifts preserve it. Rereading the bit separates
arbitrarily close labels perfectly. A machine deciding membership from
ordinary binary prefixes with zero error cannot halt almost surely on
every label. On a dyadic input some finite prefix must permit a positive
probability of a yes answer. A nondyadic extension of that prefix then
gets a false yes with positive probability. This is the membership
counterexample raised in the non-blind brief.

## Resource limits and departures from exact linearity

**Preparation.** If at most $w$ fixed sites are written and the operation
can use only a fixed finite background region, there are finitely many
deterministic tables from that region to their new contents. Independent
preparation coins select mixtures of those tables, possibly depending
on the label. The output laws, including untouched background correlations,
belong to a finite convex hull, compact in TV. If all well-separated
labels retain contrast at least $c>0$, a sufficiently spaced unbounded
grid contradicts total boundedness. This uses a bound on readable sites
as well as writable ones. Copying the selected one of infinitely many fair
background bits into one fixed bit gives infinitely many joint laws at
pairwise TV distance $1/2$.

For this unit-interval model, $\lfloor 2L\rfloor+1$ points of $[-L,L]$
spaced one apart have pairwise TV distance one. The register
must have at least that many values even with common side data, by the
conditional counting argument in the program bound. The integer in the
discrete alternative uses $O(\log(2+L))$ bits, attaining the order of
growth. At fixed dyadic precision it reads only a bounded fraction prefix.

**Precision.** Round each supplied label and shift to the nearest multiple
of $2^{-r}$ and run exact dyadic operations. With $n$ shifts, any number of
reflections and no overflow, the terminal signal error is at most
$(n+1)2^{-r-1}$. This bounds the probability gap of any subsequent test,
capped at one. Aligned half-tick errors with ties rounded upward attain the
bound. This is a terminal comparison with no intermediate readings.

**Converse for approximate reversible control.** Suppose each forward
and inverse operation substitutes the intended bijective label map in
all subsequent tests to probability error at most $\delta$. Applying the
forward and inverse inequalities bounds distortion of $D$ by $e=2\delta$.
If $e<1/6$, there exists a single sign $s$ such that

$$
 |F(x)-F(0)-sx|\le (\lfloor3|x|\rfloor+2)e.
$$

Take grid spacing $h=1/3$. For all input distances at most $2h$ the output
distance is below one and differs from the input distance by at most $e$.
Two consecutive grid increments of opposite signs would have sum of
magnitude at most $2e$ instead of at least $2h-e$. Thus all grid increments
have one sign. Accumulate at most $e$ error per full step from zero. For a
remaining distance $t<h$ in the same direction, the error is at most $e$
if the partial increment points correctly. If it points backwards by $d$,
the distance to the next grid point is at least $h-e+d$ and at most
$h-t+e$. Hence $d+t\le 2e$. The estimate needs no continuity assumption.
Uniform distortion alone cannot give a constant spatial error on the
whole line, as $F(x)=(1+e)x$ shows.

## An irreversible operation in the same cell system

On a decoded value apply
$g(z)=z-\lfloor z\rfloor-\mathbf 1_{\{z<0\}}$.
A dyadic cell of length at most one never straddles an integer. Replace
its index by $k\bmod 2^m$ for nonnegative $k$, and subtract $2^m$ from that
remainder for negative $k$. This realizes $g$ without sampling $z$.

A unit interval entirely on the positive side maps uniformly to $[0,1)$,
and one entirely on the negative side to $[-1,0)$. A unit interval crossing
zero lies inside $[-1,1)$ and is unchanged. The induced label operation is

$$
 F(x)=\max(-1/2,\min(1/2,x)).
$$

It fixes the blank and violates additivity since $F(1)\ne 2F(1/2)$.
Every allowed future test still has the decoder interpretation. More generally, a forward control alone
contracts $D$, so subdividing a segment into lengths below one gives an
ordinary 1-Lipschitz map in this example. This bound allows nonlinear maps.
