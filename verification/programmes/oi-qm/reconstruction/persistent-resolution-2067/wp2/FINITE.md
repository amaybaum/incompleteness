# A finite active source for each dyadic setting

The [stationary construction](SOURCE.md) can be strengthened for **every
fixed dyadic setting**, without a common upper bound on the precision
or range. The complete private source and the communication link can
then operate with finite active volume, bounded activity per tick and
a finite supply rate of random bits. A finite-state controller with a bounded
reporting task can also recycle its storage. These are per-setting
bounds and do not count an observer's unlimited optional archives.

## 1. Shut down the irrelevant rows

Encode $x=q+u$ on the two private tracks in SOURCE.md. Take trailing
zeros for the fractional part and put $k=0$ if it is zero. Otherwise
$k$ is the last nonzero fractional digit. No length field is sent to
the receiver or needed as an input to the law.

A local activation wave computes a private bit at each base site.
In the stationary state it satisfies
$$
 M_n=[n=1]\ \lor\ x_n\ \lor\ [Q_{n-1}\ne0]\ \lor\ M_{n+1},
$$
where $Q_0=0$. Include a second copy of the unary integer track at the base in
the prepared setting.
Start the activation registers at zero and propagate the right-hand
side synchronously with the previous neighbor bit. This picks the
least fixed point. Impose that vacuum boundary condition also in
a stationary description. The all-active fixed point would give no
resource saving. The least solution is exactly the initial segment through
$L=\max(1,k,|q|+1)$. After at most $L$ ticks all these registers
are settled. A copy wave along each row enables its private delay
line and edge gates in another $2L$ ticks. Site species and connections
are as in the original wedge. Inactive sites stay at a fixed point.
They use no clock or random innovation. Closed sites supply zero comparison and guard
symbols and empty returns. Incident private messages there are discarded
without reflection. No power, size, timing or activation sensor is
coupled to the exterior. An equivalent finite device can use that
finite subgraph if its footprint has no observable effect.

The private marker can reveal information about the setting. It is
**computed from the setting**, not a public end-of-input convention.
This is not a sequential two-digit-cost machine. It operates in
parallel on all the active digits. The mean-two theorem must not be
used to infer its security. If a path from that marker to a detector
is added, the measured experiment changes.

## 2. No detectable last digit at the port

Use only rows $1,\ldots,L$ of the original source. At the top boundary
feed zero to the suffix comparator and an empty symbol to the return
line. The comparison is exact. A tie on the first $L$ digits means
$V_s\ge u$ because the remaining setting digits are zero. The
transmitted integer fits, since $|q+B_s|\le L$. No higher integer
symbols can be nonzero. For each uninterrupted call, exactly its
first $L$ digits are now delivered by the private return link. The
remaining response slots would give the empty symbol.

Keep one memory bit at the tip saying whether any request has been
accepted. As before, a new acceptance sends a start marker and
preempts old responses. Before the first acceptance an empty symbol
means idle. Afterwards, in a response slot, replace any empty return
by a zero integer symbol and a fresh fair fractional bit. Use one
independent candidate innovation in **every** slot, and the same
fixed gate latency for either output. The substitution and the empty
symbol occur inside the private tip. Only the paired symbols cross
the boundary. There is no notification at the switch.

The source is indistinguishable on the exterior from giving each
accepted call an independent virtual fair tail after $L$ bits.
One may assign the next unused tail bit at the moment it is needed.
Conditional on the previous slots and all public decisions, that bit
is fresh. Once a call is interrupted its unused bits never return.
Every carry decision and every signed symbol agrees with the virtual
uncut source. Thus induction on slots preserves the same online
simulation, including the full history of a receiver probing for the
switch time. The same argument works with independent stationary
request thinning, and for adaptive policies at each fixed phase.
It is the causal joint law that matches. Conditioning on an entire
future schedule can bias the samples, for instance if another request
is made precisely after observing a zero bit.

Only $O(L^2)$ sites in the wedge and $O(L)$ fresh comparison bits per
tick are needed, with one additional tip bit per slot. The source
does not buffer old calls, restart comparisons when a request comes,
or write a growing log. A clock and an observer performing a finite
question cyclically can run indefinitely under continuing power,
entropy and reset resources. Handling arbitrarily long instructions,
keeping an unbounded clock count and retaining every result still cost
space. Unboundedly many independent fair bits cannot be obtained
from a closed finite deterministic seed.

## 3. Where finite initialization enters

For a fixed setting, starting from rest with the setting already
written, $8L+8$ private ticks more than suffice before first service.
Allow $3L$ for activation, another $L$ for suffix comparisons to be
independent of initial registers, $2L$ to fill the longest line,
and fixed latency and parity. Idle the port and clear the return
registers during initialization. No exterior knowledge of $L$ is
used in the steady protocol. A final exterior-independent start
signal at a **common** warm-up time works when a public upper bound
on $L$ is part of the problem. For an unbounded family there is no
such uniform finite deadline.

There are two ways to state the exact result for an unbounded dyadic
domain.

1. Begin with the private device already stationary for its setting,
   with no pending responses, and a receiver including clocks satisfying
   both joint initialization conditions in SOURCE section 4.
   At this slice the source differs from the
   common resting background at only finitely many sites. Such a
   slice has a finite local preparation for each label. It can also
   arise from running the local law in the indefinite past.
2. Let a previously quiescent observer start after sufficient private
   time, with no surviving timestamp or reference disclosing the start
   schedule. This requires a physical reason for the missing reference.
   It cannot be imposed on an independently clocked observer present
   throughout initialization.

Neither statement supplies an autonomous, setting-independent rule
that knows when an arbitrary zero-extended input has no further ones.
For the first, a steady source may run before the receiver ever exists
and can answer immediately at a known cadence. For the second, a
label-dependent warm-up seen by the receiver may reveal the label.
The [dated start obstruction](PHYSICS.md#3-a-finite-origin-imposes-a-no-go-result)
still applies. Setting changes after initialization and probes reaching
the private tracks are outside the steady-state proof. The result
reduces ongoing resource needs, while leaving the origin of the
one-way coupling and of the prepared state open.

## 4. A matched counterexperiment in the same hardware

Double the stored setting, use the same service rule and draw a fresh
fair branch bit $C$ in the tip on acceptance. Let the sample be
$Z=(J+V+C-1)/2$ and send $C$ on an observable return line with the
ordinary encoded $J,V$. This is exactly the marked-half law in
[the physical counterexample](PHYSICS.md). The entire stream is now
a common channel from **the pair** $(Z,C)$ since $2Z-C+1=J+V$.
The private clock protection, finite active region, renewal
and reversible dyadic operations on the received pair work as before.
Using $2x$ in the same hardware preserves finite support for every
dyadic $x$. Doubling the physical shift on $J+V$ and retaining $C$
has the exact target law.

The branch bit is generated as part of preparation. It is a readable
extra record that is unnecessary to reproduce the bare uniform law.
For settings zero and $1/2$ one coarse bin and this bit suffice for
perfect discrimination. This compares steady devices with the same
resource assumptions. Even a protected preparation clock and continuous
resolution do not impose the proposed principle. The abstract
sequential cost of this distribution is three by the matching lower
and upper bounds. The parallel source does not literally perform
three sequential reads.
