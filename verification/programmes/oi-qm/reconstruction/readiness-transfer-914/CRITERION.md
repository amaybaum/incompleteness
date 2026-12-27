# Which changes of readiness can preserve every later test?

[Scope](SCOPE.md) · Supporting F3 · Conditional paper argument · [#914](https://github.com/amaybaum/incompleteness/issues/914) row 20

**Goal link (§A.47).** For [#1723](https://github.com/amaybaum/incompleteness/issues/1723#issuecomment-7688625361), determine what a single change of the observer's state must accomplish before an independent later request. Does the controller need the earlier answer? Which trace of the change could defeat the result?

**Test each distinguishable group of arrivals separately.** Old levels that contribute opposite signs to a first-write contrast must be able to reach the same observed group in the required proportions. Even if every group has suitable sources, those sources must suffice for all groups together. In the comparison below, giving the controller the first mark never enlarges the feasible set of budgets. It can change which transition occurs on an individual start.

## 1 · Admission

**Physical attribution stops at the common preparation.** Even a specially arranged apparatus under the [measurement criterion](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7463632907) needs one forward update and an independently motivated law of starts. It would have to supply incident and reference fields, both marker stocks, selectors and aperture drives, blank modes, detector and reservoir charges, controller memory and randomness, clocks, switches, power, drains, latches, the reader and all return paths. Vary mask and sign independently of that stock. Protect earlier histories from unannounced choices. Verify preparation weights, release, loaded gain and isolation throughout, including hidden inputs, preparer copies, failed attempts and the state handed on. [The operation audit](../oi-qm-ext-1/pair-operation-source.md#L164-L178) supplies no such procedure. [The arm transfer](../bias-read-914/TRANSFER.md#L37-L83) reaches a decoupled port. Its first missing detector step is transfer into a loaded integrator with the stated energy response and timing. The quantities below are conditional on the interface in [SCOPE.md](SCOPE.md). Natural formation is a further question.

**Overlap check.** I checked the maintained path index and supplied source records at the [source baseline](https://github.com/amaybaum/incompleteness/commit/6c508fae89cfd468aee2ceb01013e3f0e3b1840d), the two intervening preserved records, the issue index, [amended guide](https://github.com/amaybaum/incompleteness/issues/1958#issuecomment-7748415247), [#1059](https://github.com/amaybaum/incompleteness/issues/1059), [#1558 addendum](https://github.com/amaybaum/incompleteness/issues/1558#issuecomment-7710097350) and the [history assessment](../phase-histories-914/ASSESSMENT.md#L7-L27).

* [Signed first-write rows](../three-arm-records-914/MENU.md#L59-L94) constrain a larger arm grid. [The removed cell](../bias-read-914/RESULT.md#L87-L120) supplies the signed weights and the reversal control. It permits an independent replacement. [Spent reference](../probability-capabilities-914/A.md#L13-L41) constrains the next booking. [Buffered bias](../beam-readiness-914/S2.md#L9-L23) gives a specific restoration fault. [The common-start check](../forward-receiver-914/RESULT.md#L41-L55) separates surviving local storage from successful delivery. None gives a least movement of the same store between two observations with a readable trace.
* The maximum displacement objective is standard [infinity transport, García Trillos and Slepčev, (1) and §1.1](https://arxiv.org/pdf/1407.1157#page=1). Finite support tests use the mass version of Hall's condition or a network cut. Ordered matching, convex separation and small supports are standard tools. The question here adds **simultaneous signed balances within each readable class** to prescribed marginal transport.
* [Sinha et al.](https://arxiv.org/pdf/1007.4193) discuss saturation and detector dead time. [Vogl et al., pp. 1–3](https://arxiv.org/pdf/2103.17209#page=1) consider pulse spacing beyond dead time. [Sawant et al., p. 1](https://arxiv.org/pdf/1308.2022#page=1) explain the different slit boundaries. [Milz et al., Eq. (9)](https://arxiv.org/pdf/1907.05807#page=4) treat consistency across times. Marginalizing an existing read can differ from removing its coupling. These checks supply no new readiness law or physical source here.

No duplication of the joint question surfaced in this bounded check. The required gain over prior work is an allocation or an obstruction covering a class of controllers. A residual for one chosen table would be insufficient. Paper derivation permits direct removal of hypotheses and comparison with the actual current and access requirements while those requirements remain unsettled. No computational verdict or new kernel certification.

## 2 · What the observation resolves

Let old levels $k$ have probabilities $p_k$. Discard zero-mass levels from the allocation. At setting $s$ and mask $M$ the calibrated first bit is $F=1_{\{k\le m_{sM}\}}$. For masks in order $ABC,AB,AC,BC,A,B,C,\varnothing$ use signs $c=(1,-1,-1,-1,1,1,1,-1)$. For any actual event $E$ use the unconditional contrast $\sum_M c_M P_{sM}(E)$ at fixed setting and protocol. Compute the vector

$$
a_{sk}=\sum_M c_M 1_{\{k\le m_{sM}\}}.
$$

Since the signs sum to zero, the first-miss vector is $-a_k$. The old law and conditional random source are common across masks, settings and later choices.

The transfer may choose any distribution on allowed destinations $\ell$ from $k$ at the stated budget. In the second controller class it may also use the delivered $F$. The permitted edges and the partition $z(k,\ell)$ of transitions are the same for both values of $F$. Take one label when the trace is hidden. Let $j$ be the group of destinations with identical answers to all offered nested probes. The full ladder resolves individual levels. A restricted ladder groups consecutive levels. Its required fresh masses $v_j$ are differences of successive target probabilities, including the endpoints 0 and 1. These must be nonnegative and sum to one. Vacancy always returns zero. The probe is chosen after the transfer and can disturb the device on reading. We never use a second answer from the same booking.

**Necessity from separate observations.** Write $T^f_{k\ell}$ for the common row used on first result $f$, and $T^f_k(j,z)$ for its sum over edges in that class. Compare the event $F=f,S=1,Z=z$ on separate bookings at successive probe cuts, with a fixed request to return the label on both hits and misses. Subtraction isolates the contribution of group $j$ because the preceding transfer and label are unchanged. The full group total is available by summing over $S$. Thus each $j,z$ needs

$$
\sum_k p_k a_{sk} T^1_k(j,z)=0,\qquad
\sum_k p_k a_{sk} T^0_k(j,z)=0
$$

for every $s$. The second equality uses the reversed sign on misses. Separately each realized cut $m$ requires

$$
\sum_{k\le m}p_k T^1_k(j)+\sum_{k>m}p_k T^0_k(j)=v_j ,
$$

where summing labels gives $T^f_k(j)$. The latter is unconditional calibration. Imposing it again within each first-bit row would change the problem.

**Sufficiency for the projection.** Sum these equations over groups involved in the chosen response, and sum labels when skipped. This gives calibration and cancellation for every cell, including no write and vacancy. The settled first latch, genuine deliveries and the two successive counter values $F,F+S$ are functions of the corresponding prefixes. With independent policy randomness fixed, each allowed decision, storage, refusal to act, stop and polarity act selects or groups realized cells. Integrating that randomness preserves zero. The earlier law is unchanged under concealed later choices. Common extra service kernels depending only on the delivered prefix preserve the result by integration, including continuous records. A concealed fault that affects a later delivery differently across masks needs its own event test. The clean result gives no license to censor failures or to discard informative arrival times. Equality for continuous records concerns the two signed sides as measures on every accessible set.

## 3 · Eliminating the first mark as a required input

Take a successful mark-dependent procedure. Choose the **largest** first cut $m_*$ across all settings. Copy the hit row for each $k\le m_*$ and the miss row above it. Always use the copied row irrespective of the first outcome.

* Every destination group now has its mass in the calibrated largest-cut experiment. All other masks receive that same marginal.
* For $k>m_*$ the signed vector vanishes in every setting. For the rest the copied row obeys the original hit balance separately in each $j,z$. Hence the new miss balances hold as well. All moves and trace labels remain legal. The joint distribution **on first hits** is preserved for each mask, so any variation of valid labels on repeats also survives this copying.
* Conversely a controller receiving the mark may ignore it. This proves both feasibility implications, including at a restricted probe ladder.

This argument uses a dominant nested first cut, common rows given the stated inputs, the same available movements and trace rule on hits and misses, and calibration only after summing the first result. It uses neither invertibility nor a finite underlying universe. It gives no implementation of hidden old-level sensing or proof that a physical controller can afford to ignore the mark.

## 4 · Constructing a transfer or certifying a shortage

Use only the input masses, signed vectors, reachable edges and their trace classes. For each $j$ of positive required mass do the following.

1. For each $z$ list the old levels with an allowed edge into $(j,z)$. On that list form nonnegative mixtures $r$ of unit total with $\sum_k r_k a_k=0$. Keep the solutions whose columns $(1,a_k)$ on their positive support are linearly independent. They are obtained by solving small linear systems on subsets. With $h$ independent sign coordinates at most $h+1$ old levels are needed per solution. Take the union of the lists over $z$, keeping a label and an actual permitted edge for each source of each mixture. Call this finite list $B_j$. An empty list rules out the procedure.
2. For every choice of one mixture $r_j$ from each $B_j$, form $y=\sum_j v_j r_j$. Look for a convex combination of these vectors equal to $p$. With $n$ positive old masses one can check affinely independent sets of at most $n$ vectors, solving for coefficients and testing nonnegativity.
3. Alternatively a price $u_k$ for each old level certifies impossibility if

$$
\sum_k p_k u_k > \sum_j v_j \max_{r\in B_j}\sum_k r_k u_k .
$$

For example a price of one on a group of old levels and zero elsewhere detects more stock than their destinations can absorb under the signed balances. Arbitrary real prices cover competing constraints.

**Why every transfer passes this test.** Use §3 and take the actual input mass entering each populated $(j,z)$, divided by its total. The result is a neutral mixture. A linear dependence of its supported columns allows a perturbation in both directions preserving total and balance. Stop in each direction when a coefficient first reaches zero. The original mixture is a convex combination of those two smaller ones. Iterating proves the finite list suffices. Average over the labels in each $j$. Multiplying those local mixture coefficients across $j$ expresses $p$ in the stated convex hull. All vectors have unit coordinate sum, so affine dependencies likewise reduce any such representation to at most $n$ vectors. In particular no price can certify a shortage for a working transfer.

**How to realize the converse.** In a representation $p=\sum_i \lambda_i y_i$, send mass $\lambda_i v_j r_{ij,k}$ from $k$ along the recorded edge of mixture $r_{ij}$, adding contributions to identical edges. Outflow is $p_k$. Dividing by $p_k$ gives an implementable random row in the endpoint problem, sampled once before the request. Each component fills its group with its own signed cancellation inside one label. The sums have the required totals and balances, so §2 applies.

**Completeness of the obstruction.** Outside the nonempty finite convex hull, let $y_*$ be its nearest point to $p$. Differentiating squared distance along the segment toward any $y$ in the hull gives $(p-y_*)\cdot(y-y_*)\le0$. Thus $u=p-y_*$ gives the strict price test, with gap $\|p-y_*\|^2$. Maximizing on the hull separates across $j$, yielding exactly the right side above. This is the elementary finite separation argument.

With one sign coordinate taking values $+1,-1$, each listed extreme mixture uses one level of each sign at half weight in a common class. For a hidden trace this reduces to two ordinary transports, each filling half of every destination mass. For a visible trace the two halves must also agree on how much goes to each label. The shortage may therefore be a missing partner for one arrival, even when both signs separately reach the destination.

Codex transfer_author · paper analysis for independent review · 15 December 2026. Physical measurement sourcing **NOT PASSED**. P-C unresolved.
