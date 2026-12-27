# How much can an extra digit buy?

Assume [joint processing](STATISTICS.md#1-three-different-meanings-of-a-shift)
on the full record. Write $d=|x-y|$, $f(d)=\mathrm{TV}(P_x,P_y)-d$
for $d\le1$, and let $\eta$ be the best uniform simulator error keeping
the actual sample. With $\delta=\mathbb E N_a-2$ at just one anchor,

$$
 \sup_{0\le d\le1} f(d)\le\delta/2,\qquad
 \eta\le (4-2\sqrt3)\delta .
$$

The coefficient $4-2\sqrt3$ is strictly below 0.536. Each bound is also capped by the probability ceiling. If the shifts
transport the actual sample then $\eta\le\delta/2$. The coefficient
$1/2$ in both places is sharp by the marked halves construction.
For arbitrary joint processing the optimal simulator coefficient here
is bracketed between $0.5$ and $0.536$. The proposed 1 and 2 are both
strictly improvable. These estimates use simultaneous processing of
a whole list of preparations. For symmetry of pairwise tests alone use
[the complementary bound](STATISTICS.md#2-one-anchor-two-complementary-expansions).

## 1. Common mass on a grid

The common mass of a finite list is the integral of the minimum of its
densities relative to their sum. Equivalently it is the largest mass of
a measure dominated by each list member. A common channel cannot decrease
it. Both shift directions imply equality. Changing a list changes its
common mass by at most the sum of the TVs of corresponding changes.
This follows by removing the positive excess of each old law over its
replacement from the common part as needed.

Take a grid of mesh $1/n$, $n=2^k$, $k\ge1$. Let $M_j$ be the common
mass for $j+1$ consecutive centers $i/n,\ldots,(i+j)/n$, independent of
$i$, $0\le j\le n$. The properly closed endpoint matters. For
$j/n=2^{-m}$, $m\le k$, fit a slightly contracted copy of this list
inside the anchor cylinder. Common mass there is at least $1-q_m$.
One can use dyadic contractions and a dyadic displacement tending to
the left endpoint. Translate back and take limits by TV continuity
from prefix replay. Thus $1-j/n-M_j\le e_m$.

## 2. A partition identity

Partition the sample axis into cells
$A_s=[s/n-1/2,(s+1)/n-1/2)$ for integral $s$. In a cell only labels
$i=s-n+1,\ldots,s$ occur, all with the same sample density one.
At a fixed $z$ there disintegrate the $n$ laws and take densities of
their history kernels relative to the sum. For each history and each
height $t\ge0$, split the indices whose density exceeds $t$ into maximal
consecutive runs. Integrate these runs over history and height. Each
index has covering weight one. Each string of consecutive indices has
covering weight equal to its conditional common mass.

Treat the resulting run weights as flows on endpoints $0,\ldots,n$.
A run covering positions $a+1,\ldots,b$ is an edge from $a$ to $b$.
Consecutive unit covering weights imply equal inflow and outflow at
every interior vertex. Start with mass one at zero and follow outgoing
edges in proportion to their weights. This gives a random partition
of the $n$ indices into runs with the specified edge probabilities.
Conditional on an edge, retain its normalized history submeasure from
the density construction. At any covered index the mixture of the
corresponding edge laws is exactly its history law. All operations are
measurable. For example the run weight at a history is the positive
part of the minimum density inside minus the larger of the two adjacent
densities, using zero at the ends. Jointly measurable density versions
can be obtained by disintegrating the finite joint sum over each cell
and using the joint Radon-Nikodym derivatives. Only countably many cells
and grid labels are involved.

Choose $z$ uniformly over many consecutive whole cells and draw the
partition. Let $l_i$ be its edge lengths divided by $n$, summing to
one. The finite set of possible partitions admits a limiting distribution
along a subsequence as the number of cells grows. For this distribution

$$
 M_j=\mathbb E\sum_i(l_i-j/n)_+ .
$$

Indeed a run of length $n l_i$ covers exactly $(n l_i-j)_+$ possible
starts of a string of size $j+1$. Integrate that count over $z$.
Summing common masses for the starts in the same long block differs
only at the two ends, with at most $2n$ boundary starts of mass at
most one. Divide by the number of starts. The factor $1/n$ is the
width of a cell. No invariant distribution of the physical apparatus
is assumed.

Consequently the piecewise linear function

$$
 G(t)=\mathbb E\left[\sum_i\min(t,l_i)-t\right],\quad 0\le t\le1
$$

is concave, vanishes at both endpoints and agrees with $1-j/n-M_j$
at grid points. It bounds $f$ there since the full list has at most
the common mass of its two endpoints. For a finer dyadic width
$w<1/n$, the same argument on its finer grid gives a concave function
whose value at $1/n$ is at least the coarser value, by list inclusion.
It thus dominates the coarse linear interpolation between zero and
$1/n$. In particular for **every** grid size

$$
 \delta\ \ge\sum_{m\ge1}G(2^{-m})
 =\mathbb E\left[\sum_i\phi(l_i)-1\right],\qquad
 \phi(l)=\sum_{m\ge1}\min(l,2^{-m}).
$$

## 3. Pairwise sharpness

Put $L=\max_i l_i$. For each partition the peak of
$\sum_i\min(t,l_i)-t$ is $1-L$. Also

$$
 \sum_i\phi(l_i)-1\ \ge\ 2(1-L).
$$

For $L\ge1/2$ the largest part contributes one and every other part
contributes at least twice its length. If all parts are smaller, write
$\phi(l)=2l+r(l)$. For $l\le1/4$, $r(l)\ge l$.
For $1/4\le l\le1/2$, $r(l)=1/2-l$.
Two parts of size at least $1/4$ therefore give a residual of at least
$1-2L$. If fewer, the smaller parts have total length at least $1-L$.
Taking expectations and using density proves the pair bound. In
particular the additional equal-prior success is at most $\delta/4$.

## 4. A simulator without a sample transport assumption

Average the integer-tile simulators of [Result A](STATISTICS.md) over
offsets $0,1/n,\ldots,(n-1)/n$. For every grid label the error is at
most the discrete average of $f(t)+f(1-t)$ across the grid, hence at
most $2\int_0^1G(t)\,dt$ by linear interpolation and the zero endpoints.
This last quantity is $\mathbb E\sum_i l_i(1-l_i)$.

Here is the scalar inequality used to bound it. Put $c=4-2\sqrt3$.
For any partition,

$$
 \sum_i l_i(1-l_i)\le c\left(\sum_i\phi(l_i)-1\right).
$$

When $l\le1/2$, $\phi(l)-l\ge2l(1-l)$, by the two formulas above
and $2(l-1/2)^2\ge0$. If there is a larger part, merge the smaller
ones successively. For $0<a\le b$, $a+b=t\le1/2$,

$$
 \phi(a)+\phi(b)-\phi(t)\ge4ab .
$$

When $b\le1/4$, concavity in $a$ at fixed $t$ bounds the left side
below by $a$, using its value $t/2$ at $a=t/2$ and zero at zero.
Here $2\phi(t/2)=\phi(t)+t$. When $b>1/4$ the left side is
$\phi(a)-a\ge2a$. Since $c\ge1/2$, each merge can only reduce the
slack in the desired inequality. For the last pair $(1-t,t)$ it
remains to check $2t(1-t)\le c\phi(t)$. On $[1/4,1/2]$ the maximum
of $2t(1-t)/(1/2+t)$ is $c$ at $(\sqrt3-1)/2$. On $[1/8,1/4]$
use $\phi(t)=1/4+2t$ and $2(t-1/4)^2\ge0$. Below $1/8$ use
$\phi(t)\ge4t$.

## 5. Sharp simulation under sample transport

If the physical shifts transport $Z$, conditional common masses on
corresponding lists agree almost everywhere after shifting $z$ by a
grid displacement. Indeed the conditional kernels are related by a
common channel in each direction, by disintegration. A countable set
of comparisons suffices. The edge weights in section 2 are determined
by those common masses by interval inclusion-exclusion. Thus for a
fixed relative position within the cell the partition distribution
is the same across all cells, using the stated flow rule.

Given $z$, draw a partition and choose its longest edge, breaking ties
from the left. Generate the history from that edge's conditional law.
At any index the TV error is at most the probability the chosen edge
misses that index, by the coupling in section 2. For a fixed grid
label, its unit interval visits all $n$ positions once, with the same
distribution of relative locations. Its error is therefore at most
$\mathbb E(1-L)\le\delta/2$, with the expectation also averaging the
relative location.

**One kernel for the entire domain.** In either construction take a
grid sequence with mesh tending to zero. Embed the history space as
a Borel subset of $[0,1]$. Combine each simulator with the same strictly
positive continuous probability density on the sample axis. These
probabilities are tight since the first marginal is fixed and the
second ambient space is compact. Take a weak subsequential limit,
disintegrate and send history values outside the embedded subset to
one fixed history. Before this last repair the restriction and reweighting
to each $U_x$ converge weakly, since the only discontinuities are
sample endpoints of measure zero and the reciprocal density is bounded
there and on the interval. TV against fixed $P_x$ is lower semicontinuous
under weak convergence on the ambient space. Every dyadic label belongs
to all sufficiently fine grids, and the repair contracts TV and fixes
the target. The bound follows simultaneously on the dyadics and extends
to real labels by TV continuity of both families. This compactness
argument does not give an algorithm for the limiting kernel.
