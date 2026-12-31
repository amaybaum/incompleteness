# A retained physical quantity and a receiver of growing reach

This example uses the binary cubic rule of [NATIVE](NATIVE.md)
throughout passive operation. In its principal version **both
initial slices are iid fair**, with no preparation edits. A quantity
present in that world has a unit Lipschitz bound for every strategy
started inside a fixed region. Even that bound is lost if the
starting region can grow between experiments. One local intervention
before the first tick suffices for the attack.

The quantity is a specific difference of two readings of an
infinite world. Conditioning on its value is different from a
procedure for commanding that value. No finite computation sees
all digits at a finite time.

## 1. Which experiments are bounded?

Use the initial pair at time zero. Fix an initial reach $R\ge0$
in lattice units. At every time $t\ge0$ grant the observer **both
slots at every site** with $\|v\|_1\le R+t$. It can keep the entire
record, coordinate all those sites, and replace their pairs by
arbitrary functions of the record and common independent resources
before the next native update. This includes arbitrary nonlinear
interventions, synchronization, repeated observation, returning
waves, construction and renewal in that region. It overestimates
what a local device could implement. The same policy and resources
apply under every hypothesis. Operation outside the growing region
continues by the native update. No previously correlated helper,
remote action, dependence on an outside neighborhood beyond the
granted reads or prehistory of the receiver is supplied. Count a
larger initial instrument or its sensing footprint in $R$.

Here is a reason that this bound can protect an unknown quantity
even with reciprocal interactions. For any binary string $b$ on
the integers, a second trajectory is obtained by adding a wave
profile by XOR. The profile at time $t$ and site $v$ is
$$
                      M_t(v)=b_{v_1-t}.
$$
The four transverse terms cancel. One of the other two cancels
the previous slot. This leaves exactly the next value. If $b_i=0$
for $i\le R+1$, the change vanishes on **both** readable slots
at every date since $v_1-t+1\le R+1$. Two worlds initially
differing by that solution give identical joint records for any
allowed strategy. By induction, equal readings and matched random
seeds give the same edits inside. Outside, there is no edit. The
difference of the updated worlds is the next pair of the solution.
It does not matter how an intervention affects later incoming
waves. The identity uses the specified linear binary
update outside. Finite propagation speed alone is insufficient.

[Lean](Cone.lean) checks this deterministic statement for the larger
half-space $v_1\le R+t$, with the intervention premise that equal
readable fields cause equal replacement values in that region and
there is no change elsewhere. A ball-based policy satisfies this
premise by retaining the extra sites. Causal dependence of an
adaptive policy on matched past records is a paper induction.
One cannot assume this symmetry for a different microscopic law.

## 2. Two ordinary streams and one relational quantity

Let $Y_t$ always denote the **passive** reading at the origin from
the initial pair $S$, whether or not an intervention is later made.
Use
$$
               J=Y_0,\qquad U=0.Y_1Y_3Y_5\ldots,\qquad Z=J+U .
$$
Under the unedited product law $Z$ is uniform on $[0,2)$ by
[NATIVE §1](NATIVE.md). Fix an even $D\ge2$, and put
$r_j=D+2(j-1)$ for $j\ge1$. Consider a second physical reading
$$
 V_j=Y_{r_j}\ \mathbin{\mathrm{XOR}}\ X_0(r_j e_1),\qquad
 V=0.V_1V_2\ldots,\qquad X=Z-V .
$$
Each digit uses finitely many initial sites. It is also the bit
that would return to the origin at tick $r_j$ with the initial
current bit at $r_j e_1$ set to zero, by the unique shortest path.
The more direct choice $V_j=X_0(r_j e_1)$ works for the passive
bounds below. The displayed choice makes the intervention test
especially simple. This is an explicitly selected observable of
the initial physical state. It does not use a setting label or a
record manufactured by the receiver.

For a sequence $c$ of bits put $b_{r_j}=c_j$ and all other $b_i=0$.
Write $M(c)$ for the pair at times $-1,0$ in section 1. Adding
$M(c)$ leaves every passive $Y_t$ unchanged and toggles $V_j$
by $c_j$. The iid law is invariant under these fixed flips,
even on infinitely many sites, as seen on finite cylinders.
Let $\mathbf V$ denote the sequence of bits, and define
$$
                    W=S\ \mathbin{\mathrm{XOR}}\ M(\mathbf V(S)).
$$
This field has all its $V_j$ zero, and is invariant under every
such shift. For every event of $W$, flipping any finite selection
of the first $k$ coordinates permutes the $2^k$ prefixes of
$\mathbf V$ transitively without changing that event. So
$\mathbf V$ is iid fair independent of $W$, $Z$ is a function
of $W$, and $S=W\ \mathrm{XOR}\ M(\mathbf V)$. This is an
invertible change of coordinates on the initial ensemble.
The coupling masks are mathematical comparisons of possible
worlds. No physical operation that flips an infinite plane is
assumed.

In particular $Z,V$ are independent uniforms of lengths two and
one. For $0\le x\le1$ the density of $X$ is $1/2$. Here is a
version of the conditional law given $X=x$ valid throughout
that closed interval.

1. Draw $W$ with density $2\mathbf1_{\{x\le Z<x+1\}}$ relative to
   its unconditional law.
2. Use the binary expansion of $Z-x$ for $\mathbf V$ and reconstruct
   $S$ by the XOR formula.

This follows by changing variables from $V$ to $Z-V$ at fixed $W$.
Use trailing zeros for dyadics, with any null endpoint conventions
fixed consistently. Then $X=x$ almost surely and the received $Z$
is uniform on $[x,x+1)$. Full-state TV between distinct settings
is one. This is compatible with the [recovery theorem](HANDOFF.md).
The conditional complete laws cannot all be finite modifications
of one common background. The **unconditioned** world is the
original fair product.

## 3. A sharp spatial cost

If $R+1<D$, all possible receiver records are common channels of
$W$ by section 1. For $x,y\in[0,1]$ set $d=|x-y|$. The TV of
their $W$ laws is $d$ by the overlap of the intervals in section 2.
A passive one-site receiver already attains the gap $d$ using
$J$, since $\Pr_x(J=1)=x$. All the records are also statistically
reproducible from $Z$ alone, by taking the original conditional
law of $W$ given $Z$ and then applying the policy. This is a
statistical simulator. There is no claim that it can be built
from local gates. In particular a guaranteed first complete draw
precludes any chance of a fresh second one in the model of
[RENEWAL](RENEWAL.md).

More generally put $L=\#\{j:r_j\le R+1\}$. Every receiver record
is a common channel of $(W,V_1,\ldots,V_L)$, since changing any
later bits leaves its record unchanged. The TV of these data is
$$
                         \min(1,2^L d).
$$
Indeed the prefix partitions $[x,x+1)$ into $2^L$ labeled intervals
of width $2^{-L}$. Only intersections of like labels contribute to
common mass. Each has length $(2^{-L}-d)_+$. The density relative
to the original $W$ law is two on each corresponding cell.
The bound is sharp for **every** $R$ with the granted readout.
Read the initial currents at the first $L$ sites from the previous
slots at tick one, when the radius is $R+1$. Use passive operation
and the full origin stream. This gives $Z$ and the prefix,
which attain the stated value. For unrestricted real endpoints,
finite prefix tests approach the supremum by refining the partition.
Each fixed finite initial reach therefore allows persistent
resolution, including indefinitely growing apparatus **after**
initialization. The optimal Lipschitz constants at these
radii are $2^L$, even though acquiring these bits does not in
itself furnish that many independent samples.

**Even two guaranteed draws are impossible at every finite $L$.**
Set $h=2^{-L}$. The information in $(W,V_1,\ldots,V_L)$
is equivalent, for a common statistical simulation, to a single
uniform draw on $[x,x+h)$. Subtract from $Z$ the value of the
first $L$ digits of $V$ with the remaining digits set to zero.
The label is uniform independent of this new draw. Conversely
generate that label afresh, reconstruct $Z$ and use the original
conditional law of $W$ given $Z$. This works simultaneously for
all $x$ because the tilt of $W$ depends only on $Z$.

At $x=1/2$ the short interval is covered by the two intervals
for $x-h/2$ and $x+h/2$, so its law is dominated by the **sum**
of their laws. This inequality survives any common processing.
For two independent width-one draws the event that one lies
below $x+h/2$ and the other above $x+1-h/2$ has probability
$h^2/2$ at $x$ and zero at both alternatives. Even an approximate
common simulator of those two draws has worst-case TV error
at least $h^2/6$, by adding the three possible errors. This
separates the number of guaranteed fresh draws from the slope
bound. A pairwise TV comparison alone misses the obstruction.

The [stronger comparison](COPIES.md) excludes even occasional
second delivery in two precise models and gives a sharper
quantitative lower bound. In particular a fresh delivery decision
using more of the short-interval record does not help if the
first draw is guaranteed.

**One passive tick suffices for the worst pair.** A physical
critic supplied a shorter experiment at $0,d$. From the two
slots in the radius $R+1$ ball at tick one compute the passive
origin values through tick $r_L$ when $L>0$. The largest
backward radius required from tick one is $r_L-1$. The first
$L$ fractional bits of $Z$ and $V$ are now known as $2L-1<r_L$,
as well as the integer tag. Test whether
$\lfloor2^L Z\rfloor>\lfloor2^L V\rfloor$. It never holds at
zero and has probability $\min(1,2^L d)$ at $d$ since $V$ is
uniform there and $Z=V+d$. At $L=0$ just read $J$. This prices
the date of data collection, allowing later time for gathering
messages and computation from those distributed records.

## 4. A one-site attack with a finite deadline

Let the starting region be chosen anew without a common bound.
For experiment $j$, pre-position **one** device at $r_j e_1$.
Before the first update clear just its current bit, independently
of the setting. A swap with a ready zero suffices for reversible
control with storage. Otherwise let the wave run. Read the origin
at ticks $2j-1$ and $r_j$. The first bit is unchanged as $2j-1<r_j$.
The second is now exactly $V_j$ by the wave-front identity in
[Wave.lean](Wave.lean). No return channel has been added to the
native propagation. The reset or swap is an extra operation.

For $x=0$ the two bits coincide almost surely. For $x=2^{-j}$
they disagree almost surely. Indeed $V=Z-x$ and the low binary
digit of $\lfloor 2^jZ\rfloor$ toggles upon subtracting one
from that integer. This uses only two timed one-bit readings
and a comparison. The gap is **one**, at separation $2^{-j}$.
Each test has finite resources. Its initial reach and observation
time grow with $j$. Even a passive pre-positioned recorder of the
one exterior bit suffices if it can convey its reading later.
Even preloading the receiver with the single bit $X_0(r_j e_1)$
enables the comparison using the two passive origin readings.
The entire tape of these current bits is iid fair at every
setting. Indeed the selected even $Y_{r_j}$ are iid fair independent
of $(Z,V)$ under the original law, by the triangular argument
and the outgoing masks. In the conditional law the $W$ tilt only
uses $Z$, and these currents are $Y_{r_j}\oplus V_j$.
A marginally setting-independent helper can therefore break
protection. The requirement is independence jointly with the
state or a justified common simulation of the combined data.

The obstruction to that attack for fixed $R$ is the exact
outgoing solution and the initial position of the apparatus.
An observer established earlier can change the applicable $R$.

## 5. A separate test with a directly stored setting

One can avoid defining the setting as a difference, at a price.
Start again with iid fair slices. Use the current bits from $De_1$
onward on the positive ray as the digits of a real $X$. Use
negative-ray pivots (reflect the proof in NATIVE §1), so $U$ is
uniform independent of this real. Overwrite the origin with
$\mathbf1_{\{U<X\}}$. Optionally force $Y_D=0$ by adjusting the
current bit at $-De_1$. This leaves the odd sequence untouched.
These are at most **two** initial bit changes. They are an
ensemble preparation, without a proof that a prior device made
them without leaving traces. The fair comparison reads a finite
prefix almost surely.

Given $X=x$ or $y$, couple the initial ray digits by the outgoing
solution of section 1 with $b$ their digitwise difference on the
positive ray from $D$ onward, zero elsewhere. It transports the
conditional backgrounds exactly since the other bits are fair.
Every passive $Y_t$ before editing is matched. When the two tags
agree, the same initial changes suffice, so all later allowed
records for $R+1<D$ coincide. The gap is again exactly $d$,
attained by the tag. With the optional blank, clearing the single
current site at $De_1$ instead returns the **leading setting
digit** at tick $D$. This fixed enlargement already gives a unit
gap across the half-unit boundary. Resolving an exact real on a
ray by conditioning costs more than finitely many modifications
of one common ensemble, even though the extra tag and blank are
cheap. The first example achieves its smoothing with no such edits.

## 6. A random initial reach

Suppose a publicly known number $L$ independent of the original
field supplies radius $r_L$ when $L\ge1$ and radius zero otherwise.
Use the echo version of $V$ and the passive reads in section 3.
For each such provisioning law the exact supremal gap is
$\mathbb E\min(1,2^L d)$. Conditioning on $L$ gives the upper
bound. The event on which the first density exceeds the second
can be selected separately for each observed $L$, giving equality.
One may restrict to $L$ below successive finite cutoffs and
finite digit tests to approach that value.

Thus for a family of permitted provisioning laws resolution is
equivalent to uniform tightness of $L$. The tail at $L\ge m$
is bounded above by the gap at $d=2^{-m}$. Conversely the gap
is at most $2^m d+\Pr(L>m)$. The optimal common Lipschitz
constant is $\sup\mathbb E 2^L$ by monotone convergence. For
$\Pr(L=j)=2^{-j}$ on $j\ge1$ the mean reach is finite and
resolution persists, with **infinite** slope. A limit on mean
spatial extent has a different effect from the same limit on
independent sampling. Dependence between initial reach and
the underlying field requires a new joint analysis.

## 7. Physical scope

The setting, spatial code and initialization date matter.
[The linear target obstruction](VISIBILITY.md) explains why
ordinary subtraction in section 2 plays a substantive role. On a
finite periodic lattice a pure outgoing profile can return. For
instance a solitary plane initially at coordinate $D$ on a torus
of side $s>D$ reaches the origin at time $s-D$. The finite-cone
identities hold before wraparound for a sufficiently large torus,
without implying eternal protection there. The example establishes
a sharp distinction within one specified dynamics and observer
class. It neither selects the relational quantity as a universal
physical target nor enforces the initial reach bound for all
possible embedded observers. The update provides no construction
of a computer, an uninterrupted detector or a stationary community
of agents. It does permit testing an entire class of constructions
at once by granting them greater powers inside their causal region.
