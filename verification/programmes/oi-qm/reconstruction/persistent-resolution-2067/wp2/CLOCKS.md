# Which clocks break a reference operation?

WP-2, #2076. Result C holds for its stated comparison reader and
conditionally independent reporting. Two different equivalences are
important. Loss of a continuous resolution bound does not by itself
say which individual commands remain possible. Dropping the integer
carry can make an impossible command look exact.

## 1. What the clock observes

Write $x=q+u$ with integer $q$ and $0\le u<1$. Take $t$ uniform on
$[0,1)$, let $N$ be the first unequal bit of $u,t$, and set

$$
 Z=q+t-1/2+\mathbf1_{\{t<u\}} .
$$

Choose trailing zeros at dyadic ties. Equality to a continuously drawn
threshold is null. This is the [unit sample](../PREFIX.md) and
$t=\{Z+1/2\}$. The **projected** record is $(t,C)$ and the **full**
record is $(Z,C)$. Additional side information is covered only if
included in these laws. The comparison clock has a common conditional
law $R_n$ given $N=n$, with no dependence on the label, threshold or
remaining sample information after that conditioning. All spaces are
standard Borel. Allow real settings, or dyadic settings for commands
preserving them. For a fixed shift $h$ the statistical loss is

$$
 \epsilon(h)=\inf_K\sup_x\mathrm{TV}(KP_x,P_{x+h}),
$$

over all parameter-independent Markov kernels on the specified record.
The lower bounds hold for every physical realization by such a channel.
An upper bound may require fresh randomness, disposal and the ability
to draw the specified laws. No extra copy of the unknown signal is given.

## 2. One noisy deadline

Let $m\ge1$, $w=2^{-m}$ and $B=\mathbf1_{\{N>m\}}$. In this section
use $F_0,F_1$ for the two report laws and $\alpha=\mathrm{TV}(F_0,F_1)$.
The flag says that $u,t$ share a bin of width $w$. Aligned shifts
permute the bins. Rotate $t$ or translate $Z$, keeping the report.
For any shift, pairing the shifted sample with an independent draw
from $F_0$ gives TV error exactly $w\alpha$ by integration over $t$.

For unaligned $h$, take inputs $-h-\rho,-h$ for arbitrarily small
positive $\rho$, dyadic when necessary. The inputs share a bin,
so their projected distance is zero and full distance is $\rho$.
The targets are in different bins. Their projected distance is
$2w\alpha$ since the report laws differ on two disjoint bins.
Contraction and the triangle inequality imply $2w\alpha\le\rho+2e$
for any full channel with worst error $e$, and the projected argument
needs no $\rho$ term. Thus for either record

$$
 \epsilon(h)=\begin{cases}
 0 & h\in w\mathbb Z,\\
 w\alpha & h\notin w\mathbb Z .
 \end{cases}
$$

For independent symmetric bit errors at rate $p$, $\alpha=|1-2p|$.
Always inverting the flag is as revealing as reporting it truthfully.
A random bit at $p=1/2$ removes this particular leak only if there is
no surviving copy of the noise, flag or timing.

## 3. All depths, including the integer carry

Two fractional strings first differing at $k$ give projected TV

$$
 J_k=2\sum_{n>k}2^{-n}\mathrm{TV}(R_k,R_n).
$$

Outside the shared parent cell the first mismatch is identical.
On each child, one depth equals $k$ and the other takes each value
$n>k$ on a set of length $2^{-n}$. Integrate at fixed observed $t$.
The marginal clock law is always $\sum_n 2^{-n}R_n$.
The sequence $J_k$ is nonincreasing by the triangle inequality and
$\sum_{n>k+1}2^{-n}=2^{-k-1}$. It tends to zero. A jump across
$1/2$ is exactly $J_1$ in the projected record. In particular **every
nonconstant family destroys uniform resolution**, even on the dyadics.
A constant family yields a common independent clock.

For $x<y<x+1$, let $s=y-x$ and let $I$ be the forward circular arc
of length $s$ from $\{x\}$ to $\{y\}$. At fixed $t$ the two integer
parts of $Z+1/2$ differ precisely on $I$ up to endpoints. Consequently

$$
 D_{\rm full}(x,y)
 =s+\int_{t\notin I}\mathrm{TV}(R_{N(x,t)},R_{N(y,t)})\,dt .
$$

The projected distance and the full one differ by at most $s$.
They have the same limiting jumps. The full distance may still
change differently away from the limits.

**Nondyadic command, real domain.** At $1/2-h$ the input strings of
a shrinking straddling pair agree to arbitrarily many digits. The
output gap tends to $J_1$. The error is exactly $J_1/2$ for either
record. For the upper bound translate the sample and draw $R_1$
independently. This implements the claimed error by the shell formula.

**Dyadic command.** Let $d$ be the least nonnegative integer with
$2^dh$ integral. At depths zero and one the comparison index is
preserved. For $d\ge2$,

$$
 L_d=\sum_{n=2}^d2^{-n}\mathrm{TV}(R_1,R_n)
 \ \le\epsilon_{\rm full}(h)\le J_1/2 .
$$

To prove the lower bound put $a=2^{-d}$, $b=1/2-h$, and take
$x=b-a+\rho$, $y=b+a-\rho$, $0<\rho<a$. The source cells are siblings
since $b$ is an odd multiple of $a$. Their clock profiles agree outside
the parent, of which only length $2\rho$ remains outside the arc.
The source distance is at most $s+2\rho$. At target the two cells abut
$1/2$. Outside both cells the mismatch shells of levels $2$ through
$d$ contribute exactly $2L_d$. The target distance is at least
$s+2L_d$. Contraction and $\rho\downarrow0$ give the bound.

Thus a shift has zero full error **if and only if**
$R_1=\cdots=R_d$ for $d\ge2$. Indeed translating $Z$ preserves every
comparison index beyond $d$ and the early event $N\le d$. When that
event is itself readable from $C$, draw $R_1$ only there, retaining
later reports. This attains $L_d$. The bounds need not coincide for
overlapping noisy laws.

**Correction to a projected argument.** At a quarter shift let
$R_2$ be one point mass and every other $R_n$ a different common
point mass. On the circle the exceptional set is the sibling
quarter of the input's quarter. Toggle the second bit of $t$, rotate
by $1/4$ and toggle it back. This measure-preserving map carries the
sibling quarter to its new location, so the projected command is
exact. The full error is $1/4$ by the preceding bounds. Any argument
that replaces $Z$ by $t$ for the full channel problem loses a physical
distinction. This corrects an initial interpretation in the independent
clock investigation. The single-flag result is unaffected.

## 4. Noise, synchronization and retained records

* A deterministic padding time $T=\max(m,N)$ has mean $m+2^{1-m}$.
  It permits the complete depth-$m$ grid of shifts. For dyadic depth
  $d>m$ the optimal full error is $2^{-m}-2^{-d}$ by the visible
  early event. A nondyadic shift costs $2^{-m}$. Distinguish the
  whole padded time from just its overrun bit. The whole time also
  gives the **input** processor extra information.
* If a finite integer report $T\ge N$ obeys conditional independence,
  then $J_1/2\ge\sum_{n>1}2^{-n}R_1(T<n)
  =\mathbb E[2^{-T}\mid N=1]>0$. With finite conditional mean
  Jensen gives the lower bound $2^{-\mathbb E[T\mid N=1]}$.
  An independent proper additive delay, including a random start
  offset with a recorded epoch, cannot equalize two different
  translated delay laws. A probability on the line cannot be invariant
  under a nonzero shift, by partition into translates of one interval.
  A drift that eventually puts vanishing mass in every bounded early
  window is also incompatible with a common proper clock law. Reading
  only a uniformly randomized phase modulo a period can equalize the
  laws. A second reading of the initial phase can undo that protection.
* Coarsening replaces the rows by their images and cannot increase
  any shell jump. For conditionally independent repeated readings
  replace rows by products. For conditionally iid repeats
  of a fixed channel whose rows differ on an event, the
  empirical frequencies separate their products with TV tending to
  one by the law of large numbers. For an adaptive policy using only
  the prior reports, independent coins and the depth-dependent device,
  take the row of the entire transcript, including silence, the
  stopping decision and any stored randomness. The same proofs apply.
  If the policy reads $t$ too, the rows can depend on $t$. Integrate
  those conditional TVs directly or analyze the common raw stream
  before postprocessing. Never multiply marginal errors without the
  independence premise.
* If sample noise hides $t$, the formulas for a fully observed $t$
  give upper bounds on gaps after a common channel. They need not
  be equalities. Suppressing the sample leaves a constant clock law.
  If noise keys are retained, even a fair displayed bit can be decoded
  by XOR with the key. Conversely for $m=1$, $B$ XOR the leading threshold bit
  reveals the leading setting bit up to complementation, even though
  this displayed bit is fair conditional on each flag when averaged
  over a fair leading setting bit. Marginals averaged over labels
  cannot replace the conditional assumption.

## 5. Correlated clocks and genuine stopping times

Here is a quantitative obstruction even without fixed rows. Suppose
an event $E$ certifies completion of the comparison using at most $m$
bits. Within each of $M=2^m$ input cells let
$\mu_j(A)=\Pr(t\in A,E)$ be independent of the particular setting
in that cell. This follows for a genuine prefix stopping event with
common randomness. Then $\mu_j(I_j)=0$ for the matching threshold bin
$I_j$. Use bin indices $0,\ldots,M-1$. On the edge between $j,j+1$
let $A_j$ be the union of bins strictly to the right of $j$.
Telescoping in each threshold bin gives

$$
 \sum_{j=0}^{M-2}(\mu_j-\mu_{j+1})(A_j)=\mu_0([0,1)).
$$

The reversed identity gives the mass of $\mu_{M-1}$ on replacing
$A_j$ by its complement and reversing the sign. Add the identities.
On each edge the sum is exactly the difference for the test
$(E,t\in A_j)$ or $(E^c,t\notin A_j)$ because $t$ is uniform at
both settings. Some edge has a jump at least
$(p_0+p_{M-1})/(M-1)$ for endpoint masses $p_j$.
If the full source laws are TV-continuous at nondyadic settings,
every nondyadic shift therefore costs at least half this quantity.
Move across the edge from its nondyadic preimage. For constant
$p_j=1-1/M$ this recovers the exact noiseless flag error. With
positive mass only in an interior cell, telescope in both directions
from that cell to obtain at least $p_j/(M-1)$ for some test jump.

**One anchor also gives a dyadic obstruction.** A positive event
mass somewhere gives a fixed test jump $g>0$ on an edge as above.
Choose two dyadic inputs in a replay anchor's depth-$k$ cell,
closer together than the width of a target bin. A single dyadic
shift $h_k$ can place them on opposite sides of the target edge.
Their source TV is at most the replay tail $q_k$. Thus
$2\epsilon(h_k)\ge g-q_k$. If that tail tends to zero, the supremal
dyadic command error is at least $g/2$. This requires neither
fixed report rows nor continuity at any other setting. It need
not bound one fixed dyadic command.

**A numerical time bound alone fails.** Let $r$ be circular distance
between $t$ and $u$ and output $C=\lceil\log_2(1/r)\rceil$ off ties.
Then $C\ge N$ almost surely, its mean is three since $r$ has density
two on $(0,1/2)$, and $C$ is unchanged by every simultaneous rotation.
All translations by shifting $Z$ and retaining $C$ are exact.
This clock can still be informative about the label on a sample
overlap, and it violates the conditional independence hypothesis.
It is **not** a construction of an adapted completion clock. For
fixed $t$ its boundaries generally fail the prefix deadline condition.

For a genuinely redundant, nonconstant record, start a receiver clock
at packet acceptance and delay a local action according to a dyadic
test on $Z$ plus private independent jitter. The recorded delay and
every intermediate clock reading are simulable from $Z$. Reusing an
old delay on a shifted sample requires a separate check. See
[the physical models](PHYSICS.md) for what can supply an acceptance
event without a preparation epoch.

## 6. Optional projected-clock classification

When **only** $(t,C)$ survives, there are further exact commands.
For $h$ of least dyadic depth $d\ge2$, let
$\mu=\sum_{n\ge1}2^{-n}R_n$ and $r_n=dR_n/d\mu$.
Zero projected error is equivalent to the following conditions
simultaneously almost everywhere.
$$
 r_1=\cdots=r_{d-1},\qquad
 r_n=r_1\ \text{for all }n>d\text{ wherever }r_d\ne r_1.
$$

For necessity use both TV and Hellinger distance, with
$H^2(P,Q)=\frac12\int(\sqrt p-\sqrt q)^2$.
The projected squared Hellinger distance has the same shell formula
as $J_k$ with TV replaced by squared Hellinger distance. Both **metrics**
contract under common channels and $H\le\sqrt{\mathrm{TV}}$.
Pairs on opposite sides of a boundary of least depth $k<d$ move
to depth $d$. Pairs straddling the preimage of that boundary move
from depth $d$ to $k$. The same forward command applied to these
different pairs therefore forces equality of all shell values through
$d$ for each metric if the infimum error is zero.

For $k<d$, $J_k-J_{k+1}$ is twice the sum over $n>k+1$ weighted
by $2^{-n}$ of
$$
 \mathrm{TV}(R_{k+1},R_k)+\mathrm{TV}(R_k,R_n)
 -\mathrm{TV}(R_{k+1},R_n).
$$
Equality forces $r_k$ to be between $r_{k+1}$ and $r_n$ pointwise
almost everywhere. For the same differences of squared Hellinger
values the integrand is
$(\sqrt{r_k}-\sqrt{r_{k+1}})(\sqrt{r_k}-\sqrt{r_n})$, hence
nonpositive by betweenness. Equality forces an endpoint. Wherever
$r_k\ne r_{k+1}$ all $r_n$ for $n>k+1$ equal $r_k$. For $k\le d-2$
applying the same assertion at $k+1$ makes $r_{k+3}$ equal to both
different values. This proves necessity. All exclusions are countable.

For sufficiency keep $C$. Where $r_d=r_1$ rotate $t$ by $h$.
Where they differ, toggle bit $d$ of $t$, rotate by $h$, and toggle
bit $d$ again. In this case only the sibling depth-$d$ cell differs
in density from $r_1$. The conjugated rotation carries precisely this
cell to the new sibling. Both transformations preserve Lebesgue
measure in the threshold coordinate for each report, and hence carry
the joint density to its target.

For instance $R_1$ fair, $R_2$ constantly zero and all deeper reports
constantly one give $J_1=J_2=1/2$. The corresponding squared Hellinger
values are $1-1/\sqrt2$ and $1/2$. A quarter shift is impossible even
on the projection. Pairwise TV equality by itself would miss this
obstruction. The bit-toggle example in section 3 is the converse case
of exact projected simulation with a nonzero full error.
