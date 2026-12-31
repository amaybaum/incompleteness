# A reversible realization and its failure under waste access

The inactive-region and stationary source examples use irreversible
updates. There is an explicit way to separate microscopic reversibility
from the ability to recover information. It adds a supply of clean
registers and a definite direction for their travel.

## 1. A local invertible law

Encode the working alphabet at each site by a fixed number of bits.
Specify the intended local update $f(X,R_0)$ at every site, extending
it arbitrarily to any unused bit codes. Here $X$ is the whole working
slice. The bounded neighborhood of each component of $f$ is unchanged.
Add two private bilateral tracks at each working site. Write $W_i$ for
their blank and waste cells and $R_i$ for the independent random
stream, $i\in\mathbb Z$. Each track is another spatial direction with
local transport. Each full layer is indexed like the working slice.

At each tick perform the following rule simultaneously.
$$
 X'=W_0\ \mathrm{XOR}\ f(X,R_0),\quad W'_1=X,\quad
 W'_{i+1}=W_i\ (i\ne0),\quad R'_{i+1}=R_i .
$$
The inverse first reads $X=W'_1$ and shifts the random track back.
It sets $W_0=X'\ \mathrm{XOR}\ f(X,R_0)$ and takes the other waste
cells from their successors. Both rules have finite range. They are
inverses on **all** configurations, including improperly loaded ones.
[Belts.lean](Belts.lean) checks both identities at the bit level.

With all incoming $W_i$ for $i\le0$ blank the working rule agrees
with the intended dynamics. Incoming fair bits supply the innovations.
An accepted request remains an intervention. One can also include
the request generator and receiver in $X$ to give an autonomous world.
Require joint simulation of the entire exterior trajectory, innovations
and initial exterior tracks at the service boundary, including earlier
working states. Under this condition all exterior records, including
states retained on the exterior waste tracks, have a common simulator. This follows by retaining the
simulated exterior histories and independent exterior track contents.
No exterior update on a source waste or innovation track is added.
The same directed-coupling and initial-independence conditions of
[the source proof](SOURCE.md) are essential.

**A new clock created by the reversible embedding.** A stationary
working marginal is insufficient. Start an exterior working bit at
one with the rule keeping it one, and its waste track zero everywhere.
After $a$ ticks the first $a$ positive positions are ones, followed by
zeros. If release occurs at $a=N$, a local port reading the second
position at release learns $N\ge2$. Together with the observed
threshold this reveals the first fractional setting digit. This needs
no access to the source waste. Starting a quiescent zero state with
matching blank history, serving at a fixed date with a common exterior
past or supplying the correct joint stationary past can avoid this
particular leak. For a stationary extension set the positive waste
layers to the corresponding actual past work and the incoming ones to
zero. Verify freshness jointly with the innovations. A lost origin
for the working apparatus alone does not prove loss of that origin
for its reversible extension.

## 2. What the construction costs

All overwritten data still exist. A source cell from $j$ ticks ago
is at track position $j$ for $j>0$. The device consumes incoming
organized blank capacity and transports waste indefinitely. This is
an open supply condition inside an infinite reversible system.
For bounded runs a finite length of clean input suffices. A finite
ring eventually returns dirty cells and cannot justify indefinite
reuse by this proof. Counting the entire bilateral transport as
physical activity also loses a finite-total-activity claim. No lower
bound on energy or proof of a thermal reset follows.

For finite private warm-up differing in only finitely many working
sites and ticks, only finitely many extra spent cells need differ at
the service boundary, using a common loading and quiet padding outside
the active sites. With an infinite private past, label-dependent
waste can extend indefinitely. The finite-modification claim for the
original quiescent **working slice** must not be transferred to this
whole reversible stationary world without another argument.

## 3. The strongest recovery test

If a future constructor can attach a passive reader to any of the
source tracks, an old comparator, digit or request can be recovered
at its displaced location whenever that location is in reach.
With access to a full finite backward cone of the inverse and a
known elapsed tick count, repeated inverse updates reconstruct any
earlier local record exactly. A reversible recorder can copy a
classical bit into a blank target without changing the carrier.
A detector placed downstream before launch can read a waste train
which a later detector of the same propagation speed cannot overtake.
If the future receiver has the full current global state and the
inverse, no formerly distinct states have merged. Exclusion here
depends on the oriented interaction graph or on travel constraints,
not on reversibility. The absence of any locally accessible return
edge from those tracks is a substantial physical hypothesis.
