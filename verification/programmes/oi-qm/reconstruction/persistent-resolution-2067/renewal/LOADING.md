# Producing the correlation and starting the clock

[The native construction](NATIVE.md) specifies a ready distribution
and the consequences of the actual binary update. Here we ask how
that distribution enters. A mechanism that takes a physical input
must account for that input even if it later erases it.

## 1. Two ways to prepare the same ready world

Take the infinite binary lattice with both slices initially frozen
in the independent fair product law. Use the previous notation
$C_t=X_0(te_1)$ and $Y_t=X_t(0)$. There are two distinct procedures.

* Given access to digits of $x$, compute $Y_1,Y_3,\ldots$ in order
  from their finite cones until the first difference from $x$.
  The required comparison then fixes $C_0$. This is a finite
  computation almost surely and changes at most one initial wave
  bit. Mean fractional depth is two. It leaves open what happens
  to the setting source, the scratch space and the elapsed time.
* An alternative uses a countable, finite instruction. Supply an
  independent geometric length $R$ with $\Pr(R=r)=2^{-r}$,
  $r\ge1$, and just the first $R$ setting digits, terminated at
  that length. For dyadics below one use trailing zeros and at one
  use all ones. Set $Y_0$ to the last supplied digit. Force the
  first $R-1$ odd observations equal to the preceding supplied
  digits, and the $R$th odd observation to the **complement** of
  the last digit. Here the $j$th odd observation is $Y_{2j-1}$.
  For each forced index $t$ in order, compute the bit that would
  be seen from the current working slices. If it differs from
  the required answer, flip the initial current bit at $t e_1$.
  This changes just that answer among outputs at times through
  $t$. Use a fresh finite computation for the next index.

Conditional on an instruction, the resulting full wave law is
the original product conditioned on these $R+1$ output constraints.
Indeed the $R+1$ chosen input bits are solved uniquely for each
fixed choice of the remaining bits, by the triangular relation.
Under the unedited fair product the constraints have probability
$2^{-R-1}$ for every such choice. Thus the other input bits keep
their original joint law. Averaging over $R$ yields density two
on $Y_0=\mathbf1_{\{U<x\}}$ and zero elsewhere, since the first
mismatch cylinders are disjoint and exhaustive up to null sets.
This is exactly the **same full ready law** as the one-edit coupling,
despite using up to $R+1$ writes.

The first procedure charges an actual comparison. The second
charges a finite instruction and additional edits. Its command law
is already discontinuous across the leading-bit boundary. This is
how it evades the countable theorem before erasure. After erasure
the state that matters includes the entire correlated background.
The command is finite almost surely, with no common upper bound.
Its conditional law given $x$ is a physical input to justify.

## 2. A finite-alphabet autonomous loader

Here is a local **irreversible** extension. It is not the pure wave
update. Specify a lattice with tracks for the two stored slices,
a command word, temporary memory, a moving head and a wake signal.
The word starts at a marked origin and runs along a marked positive
axis. Use a blank workspace and an isolated quiescent receiver.
While dormant, wave and work cells are static except where the
head is active. Fix a single transition table implementing the
following finite program, independent of $x$.

1. Read the finite command with its terminator. Copy the already
   supplied bits to working storage as needed and clear the word.
2. Carry out the second procedure in section 1. A concrete way to
   evaluate a cone at time $t$ is a depth-first stack. A frame stores
   integer coordinates, a remaining time, a neighbor counter and
   one parity bit. At times $-1,0$ walk from the origin to the
   specified physical site along the three axes, read that slice
   and retrace the path. Otherwise XOR the six recursive child
   values at time one less and the central value two earlier.
   Pop the frame and combine with its parent. With signed counters
   in unary and a marked head this needs only local moves on separate
   tracks and a finite alphabet. Copy movement instructions onto
   a temporary path or walk marked segments in each coordinate,
   erasing the return trail. A tape simulation in a finite box with
   backward cones computed by rows is faster.
3. Park at the origin, clear every work symbol including the last
   allocated marker, leave the command blank and send a wake pulse.
   Head travel through a fixed blank exterior has no other effects.
   No controller reads the time, retains exhausted fuel, or broadcasts
   while the lattice is dormant. These are properties of the specified
   local gates on a specially prepared background. Physical fields
   outside these gates would need separate analysis.

The head, stack and trails have ordinary single-cell finite-state
implementations. In particular a stack can be represented by a
delimited word with a marked top and one tape head. Frame rewrites
are finite sweeps of that word. For a coordinate walk off the tape,
each unit movement can be made by extending a marked path one step
at its tip and returning to consume another unit of the stored
coordinate. Three segment directions and a reverse marker suffice.
Only the end of the nonblank visited workspace must be remembered
for cleanup. Every action terminates for a finite word. This is a
local algorithm with a constructive reduction to head moves. It is
not a compiled table of every cellular-automaton transition.

**Resource qualification.** Direct recursion need not have finite
mean work under a geometric length law. A polynomial alternative for
each requested index $t$ copies both bounded input boxes of side
$2t+1$ in a fixed order, then enumerates all times and sites of
the shrinking boxes. Keep two prior layers and a fresh destination,
replacing the oldest layer only after a complete sweep. Each
lookup can scan the whole finite layer, using unary counters. There
are $O((t+1)^4)$ site-time entries even counting both initial
layers. Each walk and each scan with counters is polynomial in $t+1$.
Summing over the prescribed indices still costs a polynomial in
$R+1$. All polynomial moments of $R$ are finite. This proves finite
mean work in this ideal head model. It prices neither energy nor
the protection of the work environment.

## 3. Starting the infinite medium by a local pulse

A simultaneous externally timed change of every site is unnecessary.
Measure microtime from release. A wave of activation travels one
edge per tick. A site at Manhattan distance $r$ from the origin
activates at microtime $r$ holding the initial pair. It remembers
which neighbors had already activated one tick earlier, by a fixed
six-bit mask. These are precisely the neighbors at distance $r-1$.
The others have distance $r+1$. At the origin the mask is empty.

Use a parity clock starting at activation. Each site computes its
wave tick $t\ge1$ at microtime $r+2t$. In the preceding microtick
the nearer neighbors completed wave tick $t$, and the farther
neighbors completed wave tick $t-1$ (activation for $t=1$).
Read the previous slot of each nearer neighbor and the current slot
of each farther one. Both are precisely their $X_{t-1}$. The site's
own old pair is $(X_{t-2},X_{t-1})$. This gives the exact binary
update by induction. The same logic works at the edge of activation,
where all outer cells are still dormant until their scheduled tick.

The origin emits $Y_0$ at release and $Y_t$ on every second tick.
A co-located receiver counts the phases and stores tagged fraction
digits on a moving tape. It may test finite prefixes and use the
[dyadic controller](../CONTROLLER.md). Readback, reference control
and moving storage are additional finite-alphabet gates. At any
finite microtime only finitely many sites have activated. Activity,
space and the available dormant background grow without a common
bound over the operating life. Nothing here proves a fixed finite
closed device can stream independent fair bits forever.

## 4. The origin of the restriction

At the release event of this extension, the complete law is a
common function of the prepared pair field and common background.
Every accessible record after that event respects the TV bound,
even if the receiver builds instruments that read every work cell.
A pre-release variable that survives needs a new check unless it
is already included in the joint simulation.
For example if the loading time reveals $R=1$, the event
$R=1$ and $Y_1=1$ has probability $1/2$ immediately below $1/2$
and zero at $1/2$. Even though the length law is independent of
the setting, a surviving timestamp can invalidate resolution.
An observer running since a public initial date with bounded prefix
access at every date also faces the
[dated-origin obstruction](../wp2/PHYSICS.md#3-a-finite-origin-imposes-a-no-go-result).

The genuinely irreversible gates introduce an arrow of time and
a low-information initial workspace. The native reversible rule
does not supply these. At a fixed common tick an invertible law
preserves full TV exactly. Suppose the entire entry world is a common channel of a countable
command **and the command is a readable component at entry**.
A finite-length ready family and exact uniform signal are then
impossible under such reversible transfer. Indeed the initial laws
would have finite TV length as well, hence so would the command
weights by projection. The encoding theorem then applies. The same
argument works at variable release times if the entire initial
command is recoverable at release, for instance from an epoch
record and the inverse. Without recoverability there is no such
inference from reversibility at a random stopping time alone.

## 5. An endogenous setting and the price of forgetting it

There is a deterministic finite-alphabet version with an actual
initial random quantity. Start with a separate ray carrying all
the bits $D_j$ of an iid fair real $X$. Independently place a
finite contiguous run of marked cells from 1 to $R$, with a
terminal marker, where $R$ has the geometric law of section 1.
This initial mask is an additional prepared resource, independent
of $X$ and the wave background. A single synchronous local rule
copies $D_j$ to the command register at marked sites only, retains
the terminator in the command and blanks the $D$ track
**everywhere**. Clear the independent mask and its end marker
at this tick. The loader then clears the entire command including
its copied terminator and every work marker before release.
Retaining the original mask would give precisely the length
leak in section 4. The input track can thereafter remain at zero. Distinguish this first
tick by a local, initially set flag that resets and stays reset.
Apply the previous loader to the resulting command.

Conditionally on $X=x$ this gives exactly the required finite
command law. Use the specified digit convention on the exceptional
null settings, or initialize by a chosen deterministic bit string
and the same independent mask. At handoff the full state is
unit Lipschitz and every later common apparatus is protected.
The initial and handoff ensembles are different. Before the first
tick the whole real is present and the full-state gap is one for
every distinct pair. The law erases infinitely many possible
suffix bits at once. It is local in dependence but costs infinite
simultaneous activity on that input in the unbounded model,
has uncountable inverse fibers and is outside the selected wave
dynamics. This is a sharp logical escape from the
[countable recovery obstruction](HANDOFF.md). Locality alone
does not rule it out. Finite isolated edits at a finite time do.
If one omits this initial infinite register and supplies the finite
word directly, the loader needs only finite work per run, but
$x$ becomes an ensemble index. Neither version explains a protected
real knob that remains in the observer's world.

**Changing the setting.** A dyadic translation of a received draw
can be computed from finitely many input digits for any fixed command.
It transports existing information. A new command loading an
independent specimen is a new physical input. For $n$ visits to
the same setting the independent preparation cost in TV can reach
$1-(1-d)^n$. Reusing a fixed threshold under repeated queries to a
retained setting also needs care. Adaptively asking for comparisons
to new thresholds is access to the setting itself. Earlier masks
and noise keys must be included jointly. This construction makes
no automatic history guarantee for an already running observer
watching a second preparation.
