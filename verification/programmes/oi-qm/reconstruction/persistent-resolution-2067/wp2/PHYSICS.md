# Can physical renewal enforce statistical redundancy?

**No, in general.** A renewable detector can use a single returning
preparation bit to make a decision that is impossible from the received
sample. Even exact joint dyadic shifts and persistent resolution can
survive this attack. There are also physical models enforcing redundancy.
Their success depends on how data enter the observer's causal past.

## 1. What counts as an observation?

Specify a law, the world at initialization, the receiver's possible
interventions and the records entering its future. The observer may
build apparatus. Include negative results, empty clock slots, fields,
memory, public randomness, signals arriving through later construction
and the effects of sending a probe back. Quantify over every finite
strategy. For a compatible stream, include the generated sigma field.
For a common simulator across interventions require a single causal
rule taking the commands as they occur. A different hindsight
coupling for each completed transcript does not do this job.

| Physical situation | What to check |
|---|---|
| Destruction | Two distinct histories literally coalesce in the dynamics. This is impossible on the entire state of a bijective law. |
| Permanent exclusion | No possible future intervention can produce a causal path from the differing data. The information may still exist. |
| Temporary exclusion | A future instrument or a returning carrier opens such a path. A present-day bound does not cover that experiment. |
| Accessible redundancy | The accessible data, jointly with the sample, have one conditional law given that sample for all settings. They may be useful for other questions. |
| Additional information | Failure of this law. For uniform intervals and full tests some pair acquires excess TV. Restricted decision classes require separate examination. |

In an ordinary classical world, a sufficient physical condition is a
causal cut. Couple accessible initial data and independent innovations
given the packet. If every edge into reachable future sites is either
generated from those data or is another function of the packet and
common noise, induction over updates gives a common online simulator.
Actions chosen from matched observations agree in this coupling. The
existence of such a cut must be proved from the proposed law. For the
statistical question alone, the necessary and sufficient condition
is agreement of conditional joint transcript laws on sample overlaps,
as in [Result A](STATISTICS.md). There is no need to erase everything
or to assume that physical implementations of all kernels are available.

## 2. A small sustainable counterexample

Use the [marked half sampler](STATISTICS.md#4-the-positive-control-and-the-sharp-counterfamily)
with $\lambda=1$. At settings $x=0,1/2$ put $X=2x$. Let $C$ be the
fair preparation branch and $U$ the independent uniform tail.
The sample is $Z=(X+C+U-1)/2$. Its coarse index
$I=\lfloor 2Z\rfloor+1=X+C$ is in $\{0,1,2\}$. Return the branch
carrier on a waste track. A receiver can put a detector by the track,
retain the parity of $I$, and XOR it with $C$. The result is $X$.
Timing, a shared epoch and a precision measurement are unnecessary.
The success probability improves from $3/4$ to one. Even a noisy
independent branch readout with flip probability below $1/4$ gives
a strict improvement by this decision alone.

For these two settings the source can add $X+C$ modulo four into a
blank two-bit register using reversible controlled increments. Transport
the register and branch on finite delay lines. A detector XORs the
two bits into a clean target, uses the result to control a switch,
undoes the XORs and returns the unchanged carriers for inverse addition.
Swaps implement transport. A cyclic program counter repeats this
permutation. In a closed finite version a fixed random seed yields
repeated use of the same specimen. Fresh independent trials require
an entropy supply. In an open stationary version, use an incoming
stream of fair carriers, an outgoing return stream and fixed finite
memory and latency per comparison. A persistent record of every
answer requires growing storage or export. The fractional tail is
a stream and is unnecessary for this decision. An irreversible
variant resets the latch into a sink. Neither variant claims a
thermodynamic free reset.

For the whole dyadic family the sampler requires growing tape, but
the very same fair bit remains readable. The triple of finite prefix
access, large-distance visibility and exact sample-transport shifts
holds for the marked experiment. Joint TV is $\min(1,2d)$, uniformly
continuous. A protocol that also exposes timing must check the new
law afresh. The marked experiment violates two-digit optimality by one
digit, exactly the distinction in Result A. It falsifies a universal
principle based on sustainability even in a family admitting linear
reversible control. It is **not** an example of nonlinear control at
that interface.

**A smooth alternative.** Produce two independent samples and output
their minimum or maximum according to a fair branch. In coordinates
$t=z-x+1/2$ the joint densities on $0<t<1$ are $1-t,t$.
The sample remains uniform. At $d=1/2$ the conditional gap on the
overlap is $1/2$ and the total gap is $3/4$. No discontinuity of the
conditional probabilities inside the interval is needed.

**Hidden correlations and repeated use.** A first record $R$ and
a later record $R$ XOR $X$ with the same fair mask have separately
constant marginals. Together they disclose $X$. A controller returning
to its starting state between uses has not thereby renewed its
environment. With $n$ independent fresh bare samples at distance $d$
the gap is $1-(1-d)^n$ for $d\le1$. One may ask for an online simulator
with one input for each independent sample. Unlimited copies cannot be
charged to a single draw.

## 3. A finite origin imposes a no-go result

Suppose that by each dated tick $s$ every finite receiver record being
considered depends only on a common world, the integer part and at most
a fixed prefix of length $M(s)$. Finite propagation, an initial source
tape with increasing digit distances and a finite receiver region give
this property for fixed finite experiments. Include the event of **no**
arrival by that tick. A clock may begin before the request, or acquire
its origin from an earlier exchange, a synchronized helper or a surviving
environmental trace.

If these records were reproducible from $Z$ by a common channel, the
probability of each event would be 1-Lipschitz in $x$ by sample TV.
It is also constant inside each half-open prefix cell. Adjacency forces
all constants to agree, even on dyadics. Thus every finite receiver
record is uninformative. Uniqueness of measures from cylinder events
gives the same conclusion for the history, including readings taken
after almost surely finite stopping times. This proof does not assume
any shift controls, optimality or the comparison algorithm. Even a
fixed finite number of inputs per finite window gives a continuous
bound by coupling, so the same argument applies.

A quantitative version is useful. For a proposed simulation within
uniform TV $\eta$, an event constant on prefix cells can change by at
most $2\eta$ across each cell boundary. Hence a gap $v$ over $k$
adjacent boundaries costs $\eta\ge v/(2k)$. Without a deterministic
prefix bound at fixed observed time this argument can fail. In
particular a time origin defined by a preparation-dependent stopping
event need not satisfy it.

**Random access depth at a date.** A fresh reader obtained a stronger
restriction. Let $p(x)$ be the probability of one dated event exactly
simulable from the sample. Suppose at each anchor $a$ the event
has already been decided from the first $m$ bits except on a set of
probability $q_m(a)$, with replay on the settled part throughout
the anchor cell. This is a bound on the information needed for that
event by that date, including a possible absence of response.
Its oscillation on the closed cell is at most $q_m(a)$ by replay
and continuity. Sum this bound on consecutive cells between two
settings. For $v=|p(y)-p(x)|$,

$$
 v\le\sum_{A}\inf_{a\in A}q_m(a)
 \le (2^m|x-y|+2)\sup_a q_m(a),
$$

where the sum uses the intersected prefix cells, with anchors in the
label domain. Dyadic inputs suffice by continuous extension. Thus
even a subsequence with $2^m\sup_a q_m(a)\to0$ forces constancy.
For real labels this can be localized. At a point of differentiability
the slope across the containing cell tends to $p'(a)$ as its width
shrinks, so $|p'(a)|\le\liminf_m 2^m q_m(a)$. Lipschitz functions are
absolutely continuous on bounded intervals. A zero lower limit almost
everywhere therefore suffices. The scale is sharp for replay alone.
On $[0,1]$ the comparison sampler has tail $2^{-m}$ and event
$Z\ge1/2$ of probability $x$. This last example makes no claim that
an unbounded comparison is available at a fixed physical time.

An unobserved independent launch offset can still leave timing
information. A proper delay law cannot be invariant under a nonzero
translation. In the comparison protocol a flag that a second digit was read
($N\ge2$) is enough to recover the first setting bit with the
sample. It may be read from a latch long after the clock is lost.
A detector built later can access a store at distance $D$ after
the construction and travel time if the store has not been cleared.
In a one-dimensional medium a carrier with initial lead $D$ and speed
$v$ can be intercepted from behind at speed $u>v$ after $D/(u-v)$.
Equal or smaller speed gives no such interception from behind. Earlier
forward placement or return fields change this conclusion. Global
reversibility alone supplies neither interception nor a usable inverse.

## 4. A finite release without a surviving prior clock

Here is a deliberately irreversible alternative. On a ray, store the
canonical fractional digits of a dyadic setting with zero extension
and a separate independent fair threshold tape. Use a finite head
machine for the comparison. Its integer tracks encode the signed
integer part and later $J=\lfloor x\rfloor+\mathbf1_{\{t<\{x\}\}}$.
It reads only up to the first mismatch, keeps the original threshold
$t$ and clears the head history, visited digits and scratch, using a
return sweep from the furthest visited site. Compact $J$ into a
canonical word on a clean track. The live data $(J,t)$ are determined
by $Z=J+t-1/2$. The program erases only obsolete tracks.
All motion, comparison and clearing use finite local control. There
is no uniform bound on preparation time.

Unvisited setting digits require special care. Use a separate passive
track having no outgoing effect in the absence of a read head. At
release start a right-moving overwrite pulse from the origin.
At tick $r$ the old setting track through site $r$ is blank. Ordinary
heads and all constructions reachable from the origin advance at most
one site per tick, with the pulse clearing before any same-tick read.
At sites ahead the passive track neither radiates nor changes any
active update, including the propagation of the pulse. Induction
therefore protects the entire reachable future, even if the receiver
walks back through every source site. For each dyadic setting only
finitely many nonzero digits remain, so after finite additional time
the old word is completely destroyed. The pulse need never detect
the last nonzero digit. The corresponding real-tape version only
clears each particular site eventually.

Release starts a receiver and a transmission head from their identical
blank states. Serialize $J$ and the successive digits of $t$ down a
line. The receiver can count all ensuing slots, store the word, build
new probes and run the [reference program](../CONTROLLER.md).
Arrival, pauses and any records it makes from this point are functions
of $Z$ and fresh common data. Any unvisited environment must have the
same conditional law in the coupled executions. This holds for blank
static tracks and the stated independent supply. No live observer,
calendar, prior request, entropy meter, unreset debris or traveling
field may carry the duration into this region. The pre-release state
of the receiver is an actual quiescent fixed state of these dynamics.
Adding a surviving timer, an active read head ahead of the pulse, or
a measurable sink defeats the proof. A release-gated observer in
specially prepared surroundings is a single-handoff construction.
It does not protect an independently running receiver through another
dated preparation.
