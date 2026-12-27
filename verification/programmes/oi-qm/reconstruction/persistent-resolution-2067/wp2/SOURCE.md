# Transmission to an already running receiver

**Conditional construction.** An autonomous stationary source can serve
a receiver which retains its own clock, makes adaptive requests and can
rebuild all of its equipment. Exact protection follows from a particular
local dependency graph and a stationary initial law. The price of this
example is unbounded extent, prehistory and background activity. This is
a finite-alphabet stochastic lattice example. No implementation by the
specific microscopic OI update has been established.

## 1. What has to cross the boundary?

Let $x=q+u$, $q=\lfloor x\rfloor$, with canonical digits $x_n$ of $u$.
For each possible acceptance slot $s$ there will be a uniform binary
fraction $V_s$ and the private comparison bit $B_s=\mathbf1_{\{V_s<u\}}$.
The signal is
$$
 Z_s=J_s+V_s-1/2,\qquad J_s=q+B_s.
$$
Only the signed integer **sum** and the fraction need to be transmitted.
Sending the carry separately would distinguish some overlapping laws
at an integer crossing. For example at $x=-1/4$ and $x=1/4$ the
integer parts of the inputs differ, so on every common sample $B_s$
differs even though $J_s$ is the same. The conditional sample law at
acceptance is the full centered unit uniform.

Use bits for the fraction and unary signed digits for the integer.
For each $n\ge1$ let $Q_n$ be the sign of $q$ for $n\le |q|$ and
zero afterwards. A fixed local rule computes the $n$th symbol of
$J_s$ from the comparison bit and nearby symbols. For bit zero use
$Q_n$. For bit one use a minus if $Q_{n+1}$ is minus. Otherwise use
a plus at $n=1$ if $Q_1$ is nonnegative, or at $n>1$ if $Q_{n-1}$
is plus. Use zero in all remaining cases. This implements both growth
and cancellation with one neighbor on each side. No end marker for
the input or data-dependent wait is sent. A zero in the output integer
track terminates **that output**.

## 2. Local dynamics and the comparison

A wedge has rows $n\ge1$ with sites $(n,j)$, $0\le j\le 2n$.
Its tip is $(0,0)$. The base stores one setting bit at $(n,0)$
and the outer edge one $Q_n$ at $(n,2n)$. A finite collection of
site types marks base, interior, edge and tip. Each site has a fixed
finite alphabet, including separate registers for streams. Edges use
displacements of at most $(1,2)$ in magnitude. A fixed finite grouping
of elementary ticks suffices for simultaneous local operations. There
is no gate performing an unbounded comparison at one site.

Take microtime $r\in\mathbb Z$. At every base site and tick inject
a fresh independent fair bit $A_n(r)$ and launch a copy along row $n$
one site per tick. Meanwhile write the following register at the base.
$$
 C_n(r)=
 \begin{cases}
 \mathbf1_{\{A_n(r)<x_n\}} & A_n(r)\ne x_n,\\
 C_{n+1}(r-1)& A_n(r)=x_n .
 \end{cases}
$$
The backward diagonal meets its first mismatch within $k$ sites except
with probability $2^{-k}$. Simultaneously at all countably many
space-time points the first mismatch is finite almost surely. This
constructs a stationary solution, unique almost surely given the
innovations. A finite cone started arbitrarily far in the past has
the same limiting local law. Exact equilibration at finite time is
not asserted.

A parity register gives one potential service slot every two ticks.
An independent uniform phase gives stationarity of the undriven source
under single-tick shifts. A driven receiver need not be stationary.
Condition on one phase and call $2s$ the time of slot $s$. Set
$$
 V_{s,n}=A_n(2s-n),\qquad B_s=C_1(2s-1).
$$
Reading the recurrence down the diagonal proves $B_s$ is the desired
comparison. The digits $V_{s,n}$ lie on disjoint diagonals for
different $s$ and are independent. Each reaches $(n,2n)$ at tick
$2s+n$. The order in which the comparison is evaluated by the physical
lattice is important. The leading bit is resolved **last** from a
pre-existing suffix comparison. The first mismatch still has geometric
depth in the mathematical coupling. The lattice expends work on other
sites and slots even when the answer was determined by a single bit.

## 3. A finite-bandwidth port supporting interruptions

Let $a_s$ be the accepted request bit in slot $s$, committed before
the response. It may be chosen by an exterior observer, by a local
counter or by a controller using earlier answers. The tip launches
$a_s$ and a private auxiliary bit $a_s B_s$ down the outer edge.
The pair reaches row $n$ in $n$ ticks. The private auxiliary never
leaves through the tip. At the meeting event let $D_{s,n}$ be the
pair consisting of the $n$th signed symbol of $J_s$ and $V_{s,n}$.
A separate return register updates at the same event by
$$
 R_{s,n}=
 \begin{cases}
 D_{s,n} & a_s=1,\\
 R_{s-1,n+1}&a_s=0 .
 \end{cases}
$$
The incoming edge register in the second line belongs to the preceding
tick since $2(s-1)+n+1=2s+n-1$. On idle sites the local gate needs
no new comparison bit. At the tip emit an acceptance tag if $a_s=1$,
and otherwise $R_{s-1,1}$, with a distinct idle symbol if no call
has begun. Initialize return tracks idle in the quiescent past.

If $s$ was the last accepted call, at slot $s+k$, $k\ge1$, and no
intervening acceptance including the current slot, the receiver
gets $D_{s,k}$. Substitute the second recurrence $k-1$ times.
A new start preempts the earlier stream. No queue of completed
infinite samples is required. An uninterrupted call supplies every
finite prefix in finite time and the limiting sample. Each fresh call
uses **one new specimen**, including calls later abandoned.

The medium is a pair of finite delay lines between the tip and a tape
controller. A receiver can count ticks before the first request and
throughout service. An optional independent opening bit at each slot
can thin requests. If the requester keeps asking, a nonzero constant
opening probability gives a geometric wait. The wait and every missed
slot are reproduced from the same common randomness. A bounded random
link delay with a buffer and acknowledgments works by the same induction
when arrivals, congestion, losses, retries and the full buffer state are
functions of the emitted stream, controls and independent variables.
A delay controlled by a private comparison or by a hidden shared seed
needs a new check.

## 4. A receiver and a proof against construction

On the receiver side allow a programmable finite-alphabet tape and
unbounded construction space. The receiver can store the signed word
through its terminating zero, retain each arriving fraction bit and
copy answers to a history tape. Interleave these tasks with the
[counter enumeration](../CONTROLLER.md). To shift by $j/2^r$, add
$j$ to $2^r J+\lfloor2^r V\rfloor$ and split again. Negating the
integer and complementing the fraction digits, including future
arrivals, realizes reflection almost surely. A sign marker can defer
that complement. A finite threshold question or word needs only
finitely many digits. Use a FIFO or a blank moving tape with separate
tracks for incoming bits and slower computation. Retaining the whole
log costs growing space. Earlier answers and original packets can be
observed. A clean substitution for a fresh recipient and changing
someone's existing memories are different tasks.

In the law of this example the only exterior-to-wedge edge is the
request register. The only returning edge is the tip response specified
above. Site types and the directed edges cannot be changed by a
programmable tape. Interior resets have no emitted exhaust channel.
Within its side the receiver can rearrange every instrument, put
detectors on every adjacent site, inject references and send arbitrary
requests. These capabilities do not modify the local dependency graph.
This assumption is a restriction on the world law. A generic barrier
in a world with additional propagating fields would need a proof
covering those fields too.

**Initialization.** With no previous calls, require **one joint law
common to all settings** for the phase and entire initial exterior.
Include clocks, past waste, memories, empty links and all external
random tapes. Take quiescent return tracks. Given the phase, require
this exterior to be jointly independent of all eligible diagonals,
including portions generated before the first possible request, and
of fresh private tail and admission coins in the extensions. A public
gate can instead be part of the common exterior simulation. With
previous calls, require a joint simulation of that past charged to
those calls and freshness of unused inputs given this past. Requests
are predictable from the exterior history.

These are two distinct requirements. For $x=0,1/2$ preload two
exterior cells with a fair bit $R$ and $R$ XOR $2x$, independent of
all source innovations. Each cell has the same law at both settings.
Together they reveal the setting even before the first request.
Conversely, a common exterior law alone permits selection of a future
bit as in section 6.

**Whole-history simulation.** Couple the exterior initial state, clocks,
phase and fresh exterior randomness. At each accepted request supply
one independent uniform sample centered at $x$. Decode $J_s$ and
$V_s$ from $Z_s+1/2$ and generate the response stream above. Before a
request the corresponding diagonal is independent of all earlier
exported data and of the request decision. A waiting time or a new
request chosen from those data preserves that fact by conditioning
on the slot. The recurrence matches every response, so induction
matches every exterior site update, including arbitrary adaptive
construction, nonarrival, feedback and discarded records. Cylinder
uniqueness gives the infinite history law. For one call the entire
exterior experiment factors through one $Z$. For many calls this is
a causal simulation consuming one draw at each acceptance. Conditioning
on an unrestricted infinite family of past iid samples could already
identify $x$, which is why that weaker criterion is unsuitable.

## 5. Inputs, sustainability and deliberate attacks

* For a fixed dyadic setting with $k$ significant fractional positions,
  $C_n(r)=0$ almost surely for $n>k$. In the quiescent stationary
  background at a fixed tick, the change from $x=0$ can be coupled
  by finitely many changes of input symbols and comparison registers
  at the base and signed edge symbols. The interior delay lines carry
  the same innovations. This is a statement about a **slice** before
  service. It does not construct that correlated slice at a dated
  start by reading an unknown prefix. General real settings require
  an infinite setting track. Earlier served calls have to be charged
  separately.
* In a finite version using $k$ comparator rows with a zero boundary
  and a fixed digit budget, a known depth-$k$ setting is sampled exactly
  after the lines have filled. Keep enough delay rows for the requested
  output digits, independently of the number of comparator rows, and
  provision the signed range and carry. Compare the same finite
  observation budget on both sides. Premature silence would otherwise
  separate the protocols perfectly. For ongoing transmission see
  [the private tail substitution](FINITE.md).
  Extend the fraction tail with fresh fair bits when the truncated
  setting's remaining digits are zero. For arbitrary $x$ this implements
  $q+2^{-k}\lfloor2^k u\rfloor$. The per-call full joint error against
  the ideal stream is below $2^{-k}$ by coupling the threshold. With
  $b$ calls it is at most $1-(1-2^{-k})^b$ under independent diagonals
  and matched adaptive requests. This compares the **exported** data.
  If prefill or internal parameters are observed it is no longer that
  experiment. Switching the setting during operation invalidates the
  stationary diagonal proof.
* The device has finite activity and finite memory per site per tick.
  The exact infinite model has no finite bound on **total** background
  activity, the initial past or space. It uses stationary stochastic
  innovations and irreversible overwrites. A fixed finite version can
  recycle hardware with an entropy supply and a sink. A finite closed
  deterministic apparatus cannot generate indefinitely many iid fair
  draws from finite initial entropy. With finitely many possible
  parameter-carrying initial states and a fixed later channel, all
  sample laws lie in a finite-dimensional span. Arbitrarily many
  distinct translates of a unit uniform are linearly independent by
  successively looking just after their ordered left endpoints.
* **Break the cut.** One outgoing trace from the base carrying the
  second-read flag, or one reachable instrument that compares
  $A_1(2s-1)$ with $x_1$, suffices. It recovers the leading input
  digit with the threshold obtained from the packet. Fix the slot
  by an earlier handshake, intercept the returning trace or retain it
  until a later detector is built. With unrestricted probing, reading
  $x_1$ itself is easier. Giving the receiver the global phase alone
  leaves the simulation exact. These variants distinguish timing
  synchronization from a channel carrying a setting-dependent event.
  The [renewable attack](PHYSICS.md) shows why even a setting-independent
  marginal for that event is inadequate.

The stationary example establishes coexistence under explicit physical
resources. It does not derive the directed graph, an isolated waste
stream or a stationary prior from observation itself.

## 6. A receiver that selects a future bit

An independent critic found a counterexample to merely marginal
independence. Let an exterior bit $E$ already equal the second
fractional bit of the next potential slot. With phase zero this can be
$A_2(-2)$. Request slot zero if $E=0$, otherwise slot one. Only one
call is accepted. At slot zero the threshold is uniform on
$[0,1/4)\cup[1/2,3/4)$. For settings zero and $1/4$ the first component
moves by one, hence the conditional TV is $1/2$. The other slot is
independent and gives TV $1/4$. Observing the slot and packet gives
$3/8$, strictly greater than $1/4$ for one unselected draw. The bit
$E$ alone is fair. This attack biases selection of the sample itself.
Use an earlier-born digit $j$ and settings $0,2^{-j}$ for any fixed
control latency. The resulting TV is $3\cdot2^{-j}/2$. In a truncated
source this comparison requires the shared digit to be present in
both versions.

A variant retains the nominal uniform marginal. For a fixed call
let an exterior trace be the second threshold bit XOR the leading
setting bit. It is fair in isolation but the packet reveals the
second threshold bit. A directed cut **after** this initialization
cannot repair the leak. This is why the initial condition in section 4
includes the receiver's entire reachable common past.
