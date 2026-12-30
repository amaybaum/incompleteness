# A point launch to every site at fixed precision

**Even two levels suffice to broadcast two independent bits from one site to every lattice location.** Each bit arrives at its earliest permitted time. The background can be chosen once, independently of both bits. The same construction works with eight levels, where a [flat background at 3 or 4](../physical/causal.md#sharp-axial-front-bound) limits axial fronts to half this speed.

The wavefront is an octahedron. A single setup error can eliminate two entire axial rays at the target ticks. There is also a separate obstruction to turning bounded cell values into the [previous electromagnetic point response](../physical/causal.md#fixed-electromagnetic-receiver) using the same translated smoothing and curl-curl readout. It applies to **any** background. The status of smooth, finite-density launches remains open.

## The broadcast

Use the six-neighbour sum $S$ and rule $X_{t+1}=(R(S_t)-X_{t-1})\bmod q$, where $R(S)=\lfloor(S+1)/3\rfloor$. Fix any $q\ge2$. Set $r(x)=|x_1|+|x_2|+|x_3|$. A single pair of background slices at $-1,0$ will have the following property. At the origin add $a$ at tick 0 and subtract $b$ at tick $-1$ modulo $q$, with $a,b\in\{0,1\}$. Leave all other cells untouched. Then at **every** site,

$$
(X_{r(x)}(x),X_{r(x)+1}(x))=(a,b).
$$

The readout just takes the two raw values, with unit gain. At tick 1 the second edit changes the origin by $+b$ because the older term is subtracted and the other edit is at the center. Before that tick the second edit cannot propagate. The bits occupy separate spacetime parities and never interact. This assumes synchronization to the source, including its location, and no endurance of either reading beyond its slot.

### Preparing one parity

First construct the blank background on $r(x)+t$ even. For $x\ne0$ let $k$ be its number of nonzero coordinates. Choose a color $A(x)$ as follows.

* On each axis take 0.
* With exactly two nonzero coordinates take 1 for the three signed pairs $(+x_1,+x_2)$, $(-x_1,+x_3)$, $(-x_2,-x_3)$, and 0 for all others. Each signed axis belongs to exactly one selected pair.
* In an open octant take the parity of the number of negative coordinates.

Arrange for the raw blank values at times $r$ and $r-2$ to be 0 and $A(x)$ respectively. At $r-1$, exactly $k$ neighbours are inward and have value 0. The other neighbours have their colors. Write $S$ for their sum.

| Location | $S$ | $R(S)$ | $R(S+k)$ |
|---|---:|---:|---:|
| Axis | 1 | 0 | 1 |
| Two nonzero coordinates | $1+2A$ | $A$ | $A+1$ |
| Open octant | $3A$ | $A$ | $A+1$ |

On an axis one outward step follows the axis and four enter signed pairs. At a two-coordinate site the two steps opening the missing coordinate see opposite octant colors. In an octant all outward steps preserve its color. Thus $R(S)=A$ in all cases. A launch of 1 at the origin changes every inward value to 1 by induction over $r$. No outward value or older value can yet have changed by locality. The last column gives the desired raw 1. This extends the fastest-ray mechanism of the [binary masks](../physical/origin.md#two-physical-lookups) to all directions.

### Why consistent starting data exist

For horizon $N\ge1$, use the time graph $h(x)=r$ up to radius $N$, then alternate $N-1,N$ beginning at radius $N+1$. Put zero on this graph except at radius $N+1$, where the value is $A(x)$. Neighbour heights differ by one. Lower all current maxima by two, at each such site replacing its value by $R(S)$ minus its old value modulo $q$. Its neighbours supply exactly the intermediate slice. The operation is invertible and preserves unit height differences. Repeat at heights $N,N-1,\ldots,1$. This constructs ordinary data at times $-1,0$ on this parity. Forward evolution inverts the operations. At each radius $1\le r\le N$ the first lowering of the original cone value supplies $A(x)$ by descending induction using the table. At the origin the zero at time 0 is already specified.

To run both parities, save this graph, then lower the remaining height-zero sites by two to obtain data at times $-2,-1$. Time-shift this latter pair forward by one tick for the other parity. It is the same blank evolution one tick later. The two source edits therefore give the claimed outputs up to radius $N$. No data are prescribed after launch. A finite experiment only needs the starting data within its causal margins.

For the infinite assertion, take these blank initial pairs for horizons tending to infinity. On the countable set of initial sites and times, successively retain a subsequence constant at each next entry, possible by finiteness of the alphabet. Take the diagonal subsequence. Each particular output, for each message, depends on finitely many entries and so passes to the limit. This proves existence without claiming a short algorithm for the infinite preparation. The choice of background is highly structured, aimed at a particular origin and launch time. Its preparation cost grows with the region of use.

## Speed and fragility

For a unit Euclidean direction $v$, the front speed in the scaling limit is $1/\|v\|_1$. In particular the three speeds are $1$, $1/\sqrt2$ and $1/\sqrt3$ on an axis, face diagonal and body diagonal. The raw first response at axial range $d$ precedes the spherical target at $c=1/\sqrt3$ by $(\sqrt3-1)d$ ticks. Bounded tick offsets cannot correct this. A detector could discard first arrivals, or store them and apply a position-dependent delay. No such detector has been used here.

Two **binary** restrictions hold independently of our choice of colors.

1. No spatially periodic binary background can carry a single tick-zero flip at the earliest tick to every site indefinitely. Take a common spatial period $P$ in all three coordinates. At the six signed axial endpoints of distance $P$, all unperturbed input neighbourhoods at tick $P-1$ coincide by translation. Only the inward neighbour can have changed, a different position for each axis and sign. For all six outputs to change, toggling any of the six entries separately would have to alter $R(S)\bmod2$. If both zeros and ones are present, both $R(S+1)$ and $R(S-1)$ would have to differ from $R(S)$, which is impossible. If all entries agree the sum is 0 or 6 and no toggle works. This argument allows arbitrary time evolution of the periodic background and leaves slower or rerouted signals open.
2. If a binary source flip reaches the first axial neighbour in one tick, changing any *other* neighbour feeding that update in both trials kills the difference. The two sums for a successful flip straddle a rounding step. Moving both sums one unit in either direction misses every step. In particular one stray initial flip at $(1,1,0)$ destroys the source dependence along both positive first and second coordinate rays at all earliest ticks. Each earliest axial path is unique. This is a statement about those slots, not all later information.

## A bounded-density obstruction

The [earlier impulse](../physical/causal.md#two-local-impulses) uses a scalar density whose physical scale diverges. One might hope to avoid this cost with a more elaborate background because the detector averages over a fixed physical region. The following argument rules this out for that receiver, even asking only for agreement across a thin annulus straddling the outer edge at one fixed positive age $t$.

Take physical mesh $h$, a uniformly bounded scalar signal $|u_h(z)|\le C$ on grid points $z$, and the translated receiver with $W(z)=(1-|z|^2/R^2)_+^{10}$. Consider just the first component of its second electric response,

$$
F_h(x)=ch^3\sum_z u_h(z)(\partial_{11}-\Delta)W(x-z).
$$

The sum can include bounded local preprocessing and background subtraction in $u_h$ if the same processed field is supplied to all centers. The target replaces $h^3u_h$ by the uniform shell measure of mass $t$ and radius $ct$. Uniformly bounded preprocessing on fixed-alphabet data cannot give convergence to this target at every center in that annulus. The argument excludes neither a growing normalization nor a different receiver with access to coordinates or extra history.

**Proof.** Let $D(r)$ be $r$ times the angular mean of the measured component at $|x|=r$. Write $\rho=|z|$, $p=z_1/\rho$ and $g(s)=(1-s^2/R^2)_+^{11}$. For $r>R$ the angular mean of $W(x-z)$, integrating over the polar cosine, is

$$
G(r,\rho)=\frac{R^2}{44r\rho}g(r-\rho).
$$

The value at $\rho=0$ is zero. Two derivatives on the kernel can be taken in $z$, so the angular mean of $(\partial_{11}-\Delta)W$ equals
$(p^2-1)G_{\rho\rho}-(1+p^2)G_\rho/\rho$.
For the target, averaging over the shell replaces $p^2$ by $1/3$. Using $G_{\rho\rho}+2G_\rho/\rho=R^2 g''(r-\rho)/(44r\rho)$ gives

$$
D_*(r)=-\frac{R^2}{66}g''(r-ct).
$$

Put $r_0=ct+R$. Take the tenth forward difference with physical step $\delta$ starting at $r_0-\delta$, for $\delta$ small enough that all eleven radii lie in the annulus and above $R$. For the target only the first term is nonzero. Its absolute value divided by $(\delta/R)^9$ tends to $20\cdot2^9/3$.

For the measured data $D_h$, each contributing summand after removing $h^3 u_h$ is a bounded combination of $g,g',g''$ with coefficients depending only on $z$. The relevant $\rho$ stay bounded and away from zero. Away from the edges $r-\rho=\pm R$ the tenth difference is $O(\delta^{10})$ by the bounded one-sided polynomial derivatives. For terms whose eleven radii cross an edge, the difference is $O(\delta^9)$ since all three functions vanish to at least order nine there. Such grid points lie in two shells of thickness $10\delta$, with total grid volume $O(\delta+h)$ by covering each point with a cube of side $h$. Hence

$$
|\Delta_\delta^{10}D_h(r_0-\delta)|\le C'(\delta^{10}+h\delta^9)
$$

with $C'$ independent of $h,\delta$. Pointwise agreement at all centers in the limit would give agreement of angular means by uniform boundedness. If only mesh centers are used, nearest-center errors vanish by the uniform Lipschitz bound from the smooth kernel. Taking $h\to0$ first would bound the target difference by $C'\delta^{10}$ for every small $\delta$, a contradiction. This tests a singular impulse, not the general possibility of electromagnetic fields with smooth sources.

## Replay

Run [medium.py](medium.py) with Python and NumPy. At $N=8,16,24,32$ the script uses an even torus of side $2N+4$, so no shorter wrapped path can reach the tested targets. It constructs the two starting slices by graph inversion and evolves the original six-neighbour recurrence. Across $q=2,8$, all four messages and both time slots, **1,157,184 raw values** agree. The finite tori are only used up to the stated horizons.

Binary controls compare two runs differing by the tick-zero source flip, counting sites on the outer shell where the first output changes.

| Radius | Ideal | One stray flip | Background translated one site in the first coordinate | Flat zero |
|---:|---:|---:|---:|---:|
| 8 | 258 | 249 | 0 | 0 |
| 16 | 1,026 | 1,009 | 0 | 0 |
| 24 | 2,306 | 2,281 | 0 | 0 |
| 32 | 4,098 | 4,065 | 0 | 0 |

The translation leaves the source fixed. The zero counts for these particular shifts are finite observations. The replay also enumerates all 64 binary neighbourhoods for the two sensitivity claims. For the analytic edge check it evaluates the normalized tenth difference by rational arithmetic at $\delta/R=1/16,1/64,1/256,1/1024$. The ratios rounded for display are 2238.85, 3077.15, 3326.34 and 3391.40, approaching 3413.33. No grid simulation of the limiting obstruction is needed.
