# How many later responses can survive an early transfer?

**Goal link (§A.47).** For [#914 row 20][issue] and [#1723][use], can one recovery keep both measurements available after a usable first write? The [scope](SCOPE.md) calls for every allowed encoding and a choice physically delivered after commitment. Only one request is served in a run.

**Conditional bound.** With the specified two units, slow return and perfect first service, at least one of sixteen source and address combinations must fail on each tape at fixed cell values. A common lottery gives at most **15/16** accuracy on its worst input. The argument grants unlimited processing of every timely message. Attainment needs its own gates. Silence on armed vacancy is a separate requirement.

## Admission and evidence

I checked the [guide][guide], including [the second synthesis][synthesis], against the [source snapshot][base]. Reconciliation keeps one recovery, separate holder and actuator checks, valid input swaps, timing, matched supply and an independently delivered request. No scope change. In a search of 3,392 maintained texts including Lean, I found no prior result charging all successive messages in this comparison. This is a repository overlap check only.

* [The pulse][pulse] was already travelling. The [rounded bound][rounded] uses particular face responses. [Returning a field][field] and [allocating power][power] concern passive apparatus. Neither assigns the number of carriers needed for a message here.
* [Joint weight counting][weight] allows arbitrary weight-preserving bijections in a simultaneous register. [One binary decision][rule] uses given views and traces. [Adaptive restoration][adapt] can test a conflict on one fixed pair. Here the conflicting pair can depend on the entire program and tape. The [handoff condition][handoff] and [record test][record] apply after deriving the causal boundary.
* The [arranged-start criterion][arranged] distinguishes an allowed starting arrangement from its natural formation. The [physical source obligation][source] still lacks a common forward preparer and an independently justified update and observer interface for these stocks and contacts. Continue only from the specified starts under the stipulated law. Physical measurement sourcing remains **NOT PASSED**.

## The causal boundary

Fix the program, a full independent tape and all exterior inputs except a later request. Vary a finite family of source histories. A sender commits before the request. Record as $e$ its entire early message and as $z$ its remaining timely message. Each includes every slot, its time and its occupancy, even for a silence code. Include any pre-existing copies on the receiving side among the exterior inputs or condition on them. A nonconstant copy left out of both the inputs and the message breaks the argument.

For each fixed request compare two starts sending the same $(e,z)$. At the next tick, equal exterior states with equal boundary inputs give equal exterior states again. Iterate from the common exterior preparation. Include moving signals, feedback stores, controller and reader memories, clocks, disposal and earlier actions in this induction. Outbound feedback to the source is the same until the first different input. A return that changes a later source message must enter the accounting below. A response sent **after** learning the request would require a different argument unless it cannot arrive in time.

Thus a successful first label is a function of $e$ when the first deadline precedes any other informative arrival. The later action history is a function of $(e,z)$ and the request. This gives an upper bound even for codes across time, summaries, earlier copies, helpers, autonomous reactions and conditional processing. Physical access by any one observer to the combined message has yet to be shown.

## What can leave

A permutation and a controlled exchange preserve the number of occupied channels. Sorting a pair replaces $(a,b)$ by $(\max(a,b),\min(a,b))$, preserving their sum even when two distinct input orders merge. A shift or hold moves each occupied channel to one destination. Summing disjoint contacts cancels internal transfers. At a cut let $s_t$ be the mobile stock inside, $i_t$ the arrivals available for this update, $o_t$ the departures and $s_{t+1}$ the remainder. Hence

$$
o_t+s_{t+1} \le s_t+i_t,\qquad
\sum_{t=r}^d o_t+s_{d+1} \le s_r+\sum_{t=r}^d i_t .
$$

The first relation is an equality under the law. The second follows by adding and cancelling the intermediate stocks. Either relation allows loss. An inaccessible dump can be kept inside as compulsory residue or charged once at exit. A unit travelling back counts on arrival, never at launch. Transport over the cut and the allocation of link storage to hardware budgets are separate counts.

For each possible $e$, include every late word $z$ passing all proved upper bounds. On each interval count the occupied slots of $(e,z)$ in that interval. An upper bound on the available total is the entering stock plus all timely replenishment less compulsory end stock. Keep the largest allowance compatible with the specified word and the possible feedback, or use a safe larger one. Intersect bounds from different intervals. Write $C(e)$ for this **cover** of the possible late words. A cover can include words no controller realizes. For $m$ simultaneous binary slots with at most $k$ units it has at most $\sum_{j=0}^{\min(k,m)}\binom{m}{j}$ words for $k\ge0$, by choosing the occupied positions. There is no charge per bit.

## What the task distinguishes

Write $x(h)$ for the required first label and $r(h)$ for the vector of required later acts over every request on history $h$. For each $x$ count the distinct vectors, $N_x$. Write $E_x$ for the early messages decoded as $x$. These sets are disjoint. Early messages may carry extra information.

**Necessity.** Pick one row per distinct $(x,r)$. Two rows getting everything right cannot send the same complete word. Equal early words give equal first labels, and equal complete words give equal responses to each request. Among rows of label $x$, at most $\sum_{e\in E_x}|C(e)|$ rows can have every response right. Consequently the total number of failed requests on the full family is at least

$$
\sum_x \max\left(0, N_x-\sum_{e\in E_x}|C(e)|\right).
$$

Each excess row contributes at least one failure. A refusal, a missing, late or conflicting act, or an invalid delivery cannot earn an extra success. Even if some such faults are invisible to the decoder, counting just wrong reported answers still gives a lower bound on total failures.

**Sufficiency under unrestricted recoding.** Suppose each word counted for $x$ is available for every history of that label, any assignment can be implemented together, and responses are free tables. If each capacity covers $N_x$, give each distinct vector a different word of that label. Send its word on every row with this vector. Read $x$ from the first part and return the requested coordinate from the complete word. If the first decoder is also free, one may choose any disjoint allocation of early words meeting these counts. For a fixed early encoder, do the count and assignment within each early word instead.

With row-specific feasible words and unrestricted selection among them, require disjoint first-label allocations and assign one response vector to each complete word. Necessity follows by reading the actual decoder table. For sufficiency, if every row can reach a word carrying its first label and vector, route it to one such word. These arguments do not infer joint physical realizability from individual reachability. They explain which distinction a proposed physical implementation must preserve.

## Two units and the last useful departure

In the live test the full source message is the bit $e$ at 16 and two bits $a,b$ together at 64. Arrival times are 17 and 65. No other link out of S can affect service through 128. The one return launched at 24 is still travelling when the late slots leave. A fixed tape changes no mobile stock. Through commitment, S starts with two units and receives zero. Taking the whole interval and dropping nonnegative residue gives

$$
e+a+b\le 2.
$$

The covers are $00,01,10,11$ for $e=0$ and $00,01,10$ for $e=1$. The actual availability test has to account for the source retaining its information while spending the first unit. Losing stock cannot enlarge these covers unless the loss creates an extra readable channel. One compulsory unit trapped at S would even reduce the latter cover to $00$.

At fixed tape the first view must distinguish both values of $x$ using just $e$. Both symbols must occur, and the decoding fixes one symbol per label. Either polarity is allowed. For fixed $v_0,v_1$ the four choices of $(u_0,u_1)$ at each fixed $x$ require four distinct vectors

$$
(x\oplus u_0\oplus v_0,\ x\oplus u_1\oplus v_1).
$$

Thus the occupied early symbol always faces four vectors with only three timely continuations. This also applies to matched diversion when the live transmission is retained and R already has a paid copy. Condition on $x$ there. The extra copy must be fixed on that class. Allowing it to depend on $u$ or freeing the live transmission from its original job changes that test.

For exclusion it suffices that even a candidate with all three slots occupied would have net available stock strictly below three. Other candidates need no stock bound for this argument. More generally any one missing complete word suffices here. Three available units alone do not ensure service. A return available before commitment can permit the missing word, while a third late slot can provide four continuations using a **single** remaining unit. Those mechanisms test different assumptions.

**Error and independence.** Fix any one legal steering input pair for each address at the common apparatus prefix. For each fixed cell pair, sum failures over the eight source rows and both requests. The sum is at least one on every tape with perfect first service. Taking expectations under the same tape law leaves the sum at least one. Hence some input has failure probability at least $1/16$, exceeding $1/100$. The argument also holds for perfect first service almost surely, by intersecting the finitely many full-measure events. One can average over representative steering pairs using their input-independent conditional laws. The bad address and source can change with the tape. No shared bad pair or uniform distribution of actual requests is needed.

## Kernel scope and replay

[Transport.lean](Transport.lean) imports only `Std`. In this directory with the [pinned toolchain](../../../../lean-mathlib/lean-toolchain#L1), run `lean --version` and `lean Transport.lean`. Expect Lean 4.33.0, two successful exits and the four axiom reports below. Author runs on Linux x86-64 exited 0 without warnings in 0.043900023 s and 0.566822503 s respectively, including timing overhead. Total 0.610722526 s, no Lake.

| Declaration in namespace `Transport` | Kernel implication | Reported axioms |
|---|---|---|
| [Balance.total](Transport.lean#L20-L35) | Consecutive local inequalities give the interval inequality. | `propext`, `Quot.sound` |
| [Account.bound](Transport.lean#L37-L49) | A counted load obeys the net bound including end stock. | `propext`, `Quot.sound` |
| [service_bound](Transport.lean#L53-L112) | For arbitrary indexed accounts, pairwise distinct required profiles, correct early decoding and one response function, row count is at most covering list length plus the number of incorrect menu entries. | `propext`, `Classical.choice`, `Quot.sound` |
| [two_units](Transport.lean#L114-L145) | Two starting units, no usable arrival, balance and counted occupied departures give the same inequality with seven replacing the list length. | `propext`, `Classical.choice`, `Quot.sound` |

Use the eight source rows, two requests and vectors above. Each word's weight counts actual outward occupied slots. A reported act can use a distinct invalid symbol for visible failure. The kernel proves the counting implications, including coverage of the three-bit words by the seven entries. The identification of the physical accounts, completeness of the word, row separation, per-label refinement, recoding converse, coupling and circuit checks are paper arguments. Independent review of the pushed result and replay are the verification steps under [#914][issue]. A native claim would require the missing preparation, contacts and observer map. No such claim is made.

[issue]: https://github.com/amaybaum/incompleteness/issues/914
[use]: https://github.com/amaybaum/incompleteness/issues/1723#issuecomment-7688625361
[guide]: https://github.com/amaybaum/incompleteness/issues/1958
[synthesis]: https://github.com/amaybaum/incompleteness/issues/1958#issuecomment-7760557617
[base]: https://github.com/amaybaum/incompleteness/commit/92bb089052d213da0dcb48759971311f811058d5
[arranged]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7463632907
[source]: https://github.com/amaybaum/incompleteness/blob/92bb089052d213da0dcb48759971311f811058d5/verification/programmes/oi-qm/reconstruction/oi-qm-ext-1/pair-operation-source.md#L164-L178
[pulse]: https://github.com/amaybaum/incompleteness/blob/92bb089052d213da0dcb48759971311f811058d5/verification/programmes/oi-qm/reconstruction/measurement-return-paths-914/RESULT-REVIEW.md#L34-L40
[rounded]: https://github.com/amaybaum/incompleteness/blob/92bb089052d213da0dcb48759971311f811058d5/verification/programmes/oi-qm/reconstruction/measurement-return-paths-914/Pulse.lean#L120-L157
[field]: https://github.com/amaybaum/incompleteness/blob/92bb089052d213da0dcb48759971311f811058d5/verification/programmes/oi-qm/reconstruction/measurement-return-914/RESULT.md#L5-L24
[power]: https://github.com/amaybaum/incompleteness/blob/92bb089052d213da0dcb48759971311f811058d5/verification/programmes/oi-qm/reconstruction/recovery-options-914/RESULT.md#L5-L27
[weight]: https://github.com/amaybaum/incompleteness/blob/92bb089052d213da0dcb48759971311f811058d5/verification/programmes/oi-qm/reconstruction/weight-sector-joint-access-914-20261208/RESULT.md#L7-L22
[rule]: https://github.com/amaybaum/incompleteness/blob/92bb089052d213da0dcb48759971311f811058d5/verification/programmes/oi-qm/reconstruction/record-use-914/RESULT.md#L27-L56
[adapt]: https://github.com/amaybaum/incompleteness/blob/92bb089052d213da0dcb48759971311f811058d5/verification/programmes/oi-qm/reconstruction/repeatable-control-limits-914-20261208/REPEATABLE-OBSERVATION-LIMITS-RESULT.md#L5-L30
[handoff]: https://github.com/amaybaum/incompleteness/blob/92bb089052d213da0dcb48759971311f811058d5/verification/programmes/oi-qm/reconstruction/reliable-observation-914-20261213/RESULT.md#L28-L40
[record]: https://github.com/amaybaum/incompleteness/blob/92bb089052d213da0dcb48759971311f811058d5/verification/programmes/oi-qm/reconstruction/meas-rec-914-20261206/lean/MeasRec.lean#L21-L56
