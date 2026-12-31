# When does a preparation make a contact usable?

**Goal link (§A.47).** As an embedded observer changes through its own observations, what necessary restrictions govern which distinctions it can acquire, retain, combine and use together in subsequent physical actions? With F1 first, ask what the preparer must know and do before a fresh request. [Scope](SCOPE.md) and [admission](ADMISSION.md) give the limits and prior results. These are conditional paper arguments.

## 1. Hold the procedure fixed

Take a common space of starts before preparation. Include both slots at every site, stock, apparatus, preparer and controller states, helpers, accessible and inaccessible residuals, logs, clock and any random seeds used before the choice. Fix the procedure. Intervene on the same fresh request port with either value $b=0,1$ at the prescribed time. Keep all other inputs the same. The actual request is stipulated fair and independent of the start. Its two values index the comparison, even if a fuller realization must physically house the request generator.

Let $A$ be the set of starts on which the designated contact is active in **either** branch. Evaluate activity through the whole specified map from that start, including preparation and the inputs determining the address and the payload. Write $R_b$ for the timely raw record of the recipient and $D=\{R_0\ne R_1\}$. Both events live on starts. The difference is a comparison across two potential responses. It need not be a flag readable on one run.

If every possible route from the changed input to this record must use the designated contact, then $D\subseteq A$. Indeed, trace any changed output backwards in time. Some input of its update must have differed, possibly the selector itself. Following differences to the intervention must cross the required contact in at least one branch. A separate command, changed address or earlier leak can defeat that premise. Merely observing one selected path does not establish it.

With this inclusion and the **same maps**, for reference $\mu$ and prepared law $\nu$,

$$
\mu(A)=0,\quad \nu\ll\mu\quad\Longrightarrow\quad \nu(D)=0.
$$

If also $d\nu/d\mu\le C$, integrating on $D$ gives $\nu(D)\le C\mu(D)\le C\mu(A)$. The first implication needs no density cap. A rare positive event needs a quantitative budget for such a bound to be useful. On a finite space domination gives some finite cap, possibly very large. For selection alone on a prechoice event $H$ of positive mass, $\nu=\mu(\cdot\mid H)$ has density $\mathbf{1}_H/\mu(H)$. This describes the selected starts when everything else stays the same. The cost still includes every rejected start.

An absent functional dependency throughout the interval rules out influence along that route for every law. A null event can instead contain starts outside the reference support. Under full support on a finite space only the empty event is null. A qualitative reference to a local vacuum gives no exact mass for a particular contact.

## 2. Check the cut and the record

Use the [SM selector][sm] at alphabet size two on sites modulo 16. In one synchronous tick,

$$
(p_i,c_i)\longmapsto
(c_i,\ p_i\oplus c_{i-1}\oplus(c_{i+1}\lor c_{i+2})).
$$

Write $p_i(t),c_i(t)$ for the slots and $r=p_1(0)$, $z=c_0(0)$. After the first tick, before any request, put

$$
s=c_1(1)=r\oplus z\oplus(c_2(0)\lor c_3(0)),\qquad
u=c_2(1),\qquad a=p_0(1)\oplus c_{-1}(1).
$$

XOR $b$ into $u$ alone. The live selector reads site 2 at site 0 exactly on $A=\{s=0\}$. The observed pair is

$$
R_b=(c_0(2),p_0(3))=(y_b,y_b),\qquad
y_b=a\oplus(s\lor(u\oplus b)).
$$

Here $s,a$ are common across branches, and the lag copies the current without another read of either neighbour. Thus $y_0\oplus y_1=1-s$ and **$D=A$ pointwise**. Moving the same XOR to site 3 changes none of $a,s,u$ at this cut. The selection of 2 can persist while $D$ is empty. A contact from 3 into this update is absent. A later current at tick 3 is outside the record.

In the structured laws all 30 other bits start at zero. Then $p_0(1)=c_{-1}(1)=z$ so $a=0$, $u=0$, $s=r\oplus z$. Both branches give 1 when closed. When open the record contains $b$ twice. For uniform counting on the 32 bits, $z$ is fair even given $r,c_2(0),c_3(0)$. This makes $s$ fair given $r$. The response contrast still holds, but the open output includes the offset $a\oplus u$. No accessible decoder of that offset is assumed.

The table gives all positive and zero record cells before the choice. Each entry is an unconditional mass. A two-digit column lists $(r,s)$, with columns 00 and 10 open. The law names below are only table keys.

| Law | $\Pr(r=0)$ | $z$ | 00 | 01 | 10 | 11 | $\Pr(D)$ |
|---|---|---|---:|---:|---:|---:|---:|
| Fixed | 0 | 0 | 0 | 0 | 0 | 1 | 0 |
| Rare | $1/8$ | 0 | $1/8$ | 0 | 0 | $7/8$ | $1/8$ |
| Fair | 0 | independently fair | 0 | 0 | $1/2$ | $1/2$ | $1/2$ |
| Mixed | $1/8$ | independently fair | $1/16$ | $1/16$ | $7/16$ | $7/16$ | $1/2$ |
| Uniform | $1/2$ | all 32 bits independently fair | $1/4$ | $1/4$ | $1/4$ | $1/4$ | $1/2$ |

## 3. Identify what changed

First hold all auxiliary states fixed and vary only the declared stock law at tick 0. Each entry gives the least bound $C$ for the row law relative to the column law on the **full start**, with $\infty$ denoting failure of domination. Maximize the ratio of row mass to column mass over atoms of positive row mass. For example, Rare occupies the two $z=0$ atoms, each with twice its Mixed mass. Under Uniform each particular 32-bit start has mass $2^{-32}$, irrespective of the much coarser table in §2.

| Prepared / reference | Fixed | Rare | Fair | Mixed | Uniform |
|---|---:|---:|---:|---:|---:|
| Fixed | 1 | $8/7$ | 2 | $16/7$ | $2^{32}$ |
| Rare | $\infty$ | 1 | $\infty$ | 2 | $(7/8)2^{32}$ |
| Fair | $\infty$ | $\infty$ | 1 | $8/7$ | $2^{31}$ |
| Mixed | $\infty$ | $\infty$ | $\infty$ | 1 | $(7/16)2^{32}$ |
| Uniform | $\infty$ | $\infty$ | $\infty$ | $\infty$ | 1 |

One common ordinary tick preserves these distinctions. Its first output slot recovers the old current everywhere. XOR of the old feedback into the second recovers the old lag. Extra apparatus states must be tested separately if they differ.

Take Fixed, $(r,z)=(1,0)$, for each of the following separate controls. Originally $s=1$ and $(y_0,y_1)=(1,1)$. Every positive-mass selection from that source retains the same stock and the same failure.

| Control and cost beyond the common experiment | Support and map | Effect |
|---|---|---|
| Supply different stock, changing only lag $p_1(0)$ from 1 to 0. Charge one replacement, its loading and the old stock or its disposal. | The start $(0,0)$ is singular relative to Fixed already at supply. The first tick preserves disjointness. This stock could come from selecting $r=0$ under Rare with cap 8 and mass $1/8$, if that supply and record were available. | $s=0$, $(y_0,y_1)=(0,1)$. |
| Command one flip of current $c_0(0)$ before the first tick. Charge the timed command, one write and its control state. | Before an externally imposed edit the stock is identical, cap 1. The pulled-back event for a flip $I$ is $I^{-1}A$. The post-edit stock $(1,1)$ is singular relative to unedited Fixed and stays so at tick 1. It could instead be selected under Fair at cap 2. | $s=0$. Both terms in $a$ flip and cancel. $(y_0,y_1)=(0,1)$. |
| Make site 0 read 2 unconditionally in its right input. Charge replacement of that selector or a timed override with its own control. No stock bit changes. | The stock has cap 1 and the first-tick fields agree here, even if this gate was already replaced at tick 0. At the request cut the new contact is certain. The old event $\{s=0\}$ is still null. | $s=1$ but $y_b=a\oplus u\oplus b=b$. At $b=0$ the new output is outside the old support. At $b=1$ the outputs agree. |

The cap 1 comparisons across different operations concern the common input stock. If a fixed larger dynamics instead encodes a different command, hardware setting or replacement marker in the initial controller, the two definite marker values already occupy disjoint sectors there. If a common source includes both markers, their probabilities and any linked residuals determine the price. One cannot infer domination of the complete starts from their projection onto the ring. None of the controls takes a null event to positive mass by dominated selection for the same protocol.

## 4. Maximize release before the request

On each booking let $H$ mean permission to proceed, fixed before $b$. Score $D$ as the potential contrast in §2 if the request is applied without disturbing the preparation. Let $T=\mu(H\cap D)$ count useful releases per booking and $F=\mu(H\setminus D)$ false ones. Then the release rate is $h=T+F$, silence has mass $1-h$ and a missed opportunity has mass $\mu(D)-T$. No outcome filter is applied. For positive $h$,

$$
\mu(D\mid H)-3/4=\frac{T}{T+F}-\frac34=\frac{T-3F}{4(T+F)}.
$$

Maximize $h$ subject to $T\ge3F$. The denominator is positive, so a negative numerator fails the diagnostic three-quarter threshold and a nonnegative one passes. A deterministic rule sees only its stipulated record on that booking. No extra seed, booking index, clock variation or unlisted log splits a cell.

**No timely record.** With no record or with $r$ arriving only after the request, the only unions are empty and all. All has precision at most $1/2$ in every row. Empty has no conditional precision.

**Timely $r$ alone.** Besides empty and all, the two possibilities are $r=0$ and $r=1$. In Fixed neither carries an open start. In Rare the former is exactly the open set and the latter is closed. In Fair, Mixed and Uniform every positive row at fixed $r$ is half open, including the single positive row in Fair. Thus only Rare qualifies, at $h=T=1/8$. Its rate matches the benchmark below.

**Timely $(r,s)$.** Both open cells and both closed cells can be chosen separately. The Cartesian product of the two sets in each row below lists the $(T,F)$ of **every** union, with duplicates collapsed. Entries such as $\{0,1,7,8\}/16$ divide each element by 16.

| Law | All $T$ | All $F$ | Best $h$ | Useful $T$ | False $F$ | Silent | Precision |
|---|---|---|---:|---:|---:|---:|---:|
| Fixed | $\{0\}$ | $\{0,1\}$ | infeasible | — | — | — | — |
| Rare | $\{0,1\}/8$ | $\{0,7\}/8$ | $1/8$ | $1/8$ | 0 | $7/8$ | 1 |
| Fair | $\{0,1\}/2$ | $\{0,1\}/2$ | $1/2$ | $1/2$ | 0 | $1/2$ | 1 |
| Mixed | $\{0,1,7,8\}/16$ | $\{0,1,7,8\}/16$ | $9/16$ | $8/16$ | $1/16$ | $7/16$ | $8/9$ |
| Uniform | $\{0,1,2\}/4$ | $\{0,1,2\}/4$ | $1/2$ | $1/2$ | 0 | $1/2$ | 1 |

Adding any missing positive open cell strictly increases $h$ and preserves feasibility. Take all open cells, then the largest available closed mass at most $T/3$. In Mixed one may add precisely the small closed cell 01. Release when $s=0$ or $r=0$. The remaining closed cell alone costs $7/16$, above the allowance $1/6$. Releasing exactly when open would keep the same useful yield with perfect precision but fewer permissions. In the other feasible rows no positive closed cell fits. Each optimum misses zero opportunities. Where infeasible, abstention would give unit silence, zero releases and no permission to claim the threshold. Under the site 3 control $T=0$ throughout, so no positive release qualifies at any menu.

### What the rates would cost

Each structured booking needs 30 fixed zero fields plus the two stated fields with their stated law. Fixed pins both, Rare needs a biased lag and a zero current, Fair a fixed lag and a fair current, Mixed both random fields independently. Uniform needs the full 32-bit supply. Every attempt uses the prepared stock, timing and a release decision. The direct test supplies one fresh request bit, one timed XOR at the named port and two observations at site 0, the current at tick 2 and its lag at tick 3. The screened test moves that same write. There is no additional tick for authorizing release.

The $r$ menu needs a one-bit read of the initial lag and a retained signal until authorization. The benchmark also allows the one-bit selector after the first tick, a timely combination and a command to the request port. These are logical resources for the specified menus. The accepted function may use fewer bits than retaining the two inputs separately. A late read still costs a read and transport, with no prechoice benefit. Accessible helper states and external logs must be counted if supplied. Any extra distinctions they deliver change the menu. No replacements, repeated attempts, helper messages or free archives are included in these ideal rates.

Physical credit requires a forward supply, a non-disturbing operational path for the decision, a delivered independent request, a retained record and an actual subsequent action that uses it. The equation $p_0(3)=c_0(2)$ verifies one copy. It supplies no actuator test. A failed read, command, delivery, retention or use stays in the booked population. Silence cannot be converted into success by retrying on fresh stock. Actual costs, latencies and failure rates are unspecified. These rates certify only the potential raw contrast under the stated access.

## 5. Density and the cost of choosing a cell

Use $V=16N$ sites, $N\ge2$, origins $j=0,16,\ldots,16(N-1)$. Pin all $31N$ fields outside the $N$ lags $p_{j+1}(0)=r_j$ to zero. Here $c_i(1)=p_i(0)$ and $p_i(1)=0$ at every site. A request at $j+2$ changes the current at $j$ at tick 2 and its lag at tick 3 precisely for $r_j=0$. No other designated cell enters those reads. Let $K$ count such open cells. Its mean is 1 for either law because each cell opens with probability $1/N$.

The array has $K/V$ potential useful contacts per site, at most $1/16$ on any start, with mean $1/(16N)$. For every $\epsilon>0$ the probability this density exceeds $\epsilon$ is at most $1/(16N\epsilon)$ by Markov's inequality. This vanishing density leaves the probability of **some** opportunity undetermined.

| Lag law | Distribution of $K$ | Probability $P$ of any opening | Useful per array, one prebooked cell | Useful per array, one paid selection |
|---|---|---:|---:|---:|
| Independent | $\mathrm{Binomial}(N,1/N)$ | $1-(1-1/N)^N$ | $1/N$ | $P$ |
| Perfectly shared | $N$ with probability $1/N$, otherwise 0 | $1/N$ | $1/N$ | $P$ |

Independence multiplies the $N$ closed probabilities. With a single shared lag, all opens coincide. The first $P$ tends to $1-e^{-1}$ and the second to zero. Every finite designated cell still has positive mass. Conditioning on one opening costs a density cap $N$ for a specified cell, or $1/P$ for the event that any opens. A vanishing probability along a sequence does not make any finite event null.

A prebooked index independent of the lags cannot improve its $1/N$ chance. With a timely flag it can suppress failures, releasing only on an opening and remaining silent otherwise. A blind attempt instead incurs false releases of mass $1-1/N$. A policy allowed to address one cell after reports cannot obtain more than $\mathbf{1}_{K>0}$ useful contacts per array. Complete truthful prechoice reports attain this upper bound by directing the request to the first open cell in a fixed order and otherwise staying silent. This gives no false releases and silence $1-P$. The two useful densities for one request are respectively $1/(16N^2)$ and $P/(16N)$. All arrays count, including failures and those with many unused openings.

The paid construction budgets $N$ one-bit reports, sources and paths for those reports, comparison, routing to one of $N$ ports and one permission flag. A binary address takes $\lceil\log_2 N\rceil$ bits if sent separately. The selected port still needs its fresh request, timed write and local record. Perfect sharing would allow a single trusted flag, but requires the common supply across the whole array. The independence case instead requires $N$ independent biased lags. Neither supply nor the reporting network comes with the update. Even the input cone of one central site after one tick cannot include two lags 16 sites apart. Waiting extra ticks would require checking the selector anew. The post-report rate is conditional on the paid timing and access.

### Which edges enter the sparsity diagnostic?

The [SM endpoint bound][sparse] uses the actual number $L$ of added edges on $V$ vertices and the maximum size $m$ of a **reference** ball of radius $3\rho$. Each endpoint lies in the balls of at most $m$ centers, hence at most $2Lm/V$ of the centers may be affected. The relevant sufficient condition is $Lm/V\to0$.

There are no added long edges here. For a matched **local** check, take the undirected snapshot at tick 1 with every $r_j=1$ as the reference. The fixed left reads already give every nearest edge. Of the length-two right reads, $15N$ are already present outside the designated origins. Changing the lags adds exactly $K$ distinct length-two edges, one per opening. The full functional dependency graph across all states is unchanged. Counting one routed request as the total number of graph additions would miss the other openings.

For this snapshot comparison $L=K$ and $m\le\min(V,12\rho+1)$ for integer $\rho$, since each edge spans at most two sites. The expected ratio $Km/V$ is $m/(16N)$, vanishing in mean and probability for $m=o(N)$, for instance $\rho=o(N)$. The deterministic condition still needs the actual sequence of counts. Conditional on any opening the mean ratio is $m/(16NP)$ because $K$ vanishes off that event. Under independence this still vanishes at sublinear $m$. Under perfect sharing a successful array has ratio $m/16$ even though unconditioned density vanishes. Failure of a sufficient test proves no geometric instability. This check supplies no [long-edge or curvature conclusion][geometry].

[sm]: https://github.com/amaybaum/incompleteness/blob/08c603a255b955ca6df581d39802660f71a648aa/papers/SM.md#L104-L112
[sparse]: https://github.com/amaybaum/incompleteness/blob/08c603a255b955ca6df581d39802660f71a648aa/papers/SM.md#L152-L156
[geometry]: https://github.com/amaybaum/incompleteness/blob/08c603a255b955ca6df581d39802660f71a648aa/papers/Substratum.md#L131-L133
