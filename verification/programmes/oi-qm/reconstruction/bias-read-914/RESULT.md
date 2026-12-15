# One contact can reveal the old readiness after detector replacement

[Scope](SCOPE.md) · [Preparation, arm transfer and fixed allowances](TRANSFER.md) · F3 · Conditional paper result for [#914](https://github.com/amaybaum/incompleteness/issues/914) row 20

**Goal link (§A.47).** For [#1723](https://github.com/amaybaum/incompleteness/issues/1723), which distinctions can an embedded observer acquire, keep and combine in a later physical action? Does making the first record change the later opportunity?

**If the receiver has just the settled writes and timed comparator answers, one connection suffices on the positive split.** The high and low commands give raw action contrasts $-3/16$ and $+3/16$. Both valid values occur on otherwise matching repeat histories. A second connection can isolate the narrower band proposed in [the prior review][band]. The result depends on retaining the removed capacitor, its isolation during detection and a powered route back.

**There is no established physical minimum.** A usable early crossing can give $+1/16$ before any connection. Exact timing can even make the proposed answer predictable. Conversely a route too slow for delivery may give no usable answer. Native preparation, loaded conversion and complete access through the deadline remain unresolved. All results below start with the supplied detector doses. No empirical result.

## 1 · The record before the read

Use the [fixed budget in §2](TRANSFER.md), including its clock, all attempted connections, work and disposal. Compare every mask at each fixed setting and policy on the original bookings. For any one locally available event use

$$
I_3=p_{ABC}-p_{AB}-p_{AC}-p_{BC}+p_A+p_B+p_C-p_\varnothing .
$$

Write $m=16x$ for the first dose index. In the order above, the disengaged and positive settings both give $(16,9,4,9,1,4,1,0)$. The reserved negative setting gives $(0,1,4,1,1,4,1,0)$. All use the [same transfer convention](TRANSFER.md).

Supply independent uniform indices $K,L\in\{1,\ldots,16\}$, independent also of absolute phase. Put $g=(2K-1)/32$, $h=(2L-1)/32$. Choose mask and sign independently of the whole preparation. Assign programs independently of preparation and settings. The [fresh calibration][stock] is supplied. At dose $d/16$ exactly $d$ gaps cross for integer $0\le d\le16$. The uniform law is an input.

Assume fixed loaded gain, monotone accumulation, one persistent edge at the first inclusive crossing, quench through the entire offer, drainage even on misses and quiet waits. Retain a separate first latch. Replace the active stock by $h$ even on silence, completing before the earliest second arrival. For the first bit $F$ and new second bit $S$,

$$
F=1_{\{K\le m\}},\qquad S=1_{\{L\le8\}}\ \text{on a packet},\qquad S=0\ \text{on vacancy}.
$$

In the ideal service each edge alone sends one timely genuine pulse on the A lead. An initially clear powered counter advances once per accepted pulse. Its successive readings are $F,F+S$. Thus in order $11,10,01,00$ the entire clean two-slot table in units of $1/32$ is $(m,m,16-m,16-m)$ on a packet and $(0,2m,0,32-2m)$ on second vacancy. Each bit fixes the corresponding delivery and increment or silence. Each slot alone has the calibrated marginal, including silence. Every cell above cancels. The separate latch still distinguishes $10$ from $01$.

These are **settled** records. Require the whole accessible prefix including times, work and status at first settlement to be the same on matched starts for either concealed offer and every concealed read policy. At second settlement require the same for all still concealed policies. This holds pointwise under the projected service rule because the later inputs have no earlier paths and all reserves are present on all starts. It is a physical requirement even if the frequencies alone agree.

**Positive controls.** In the [original comparison][repeat], restoration puts $K$ back at the second threshold. With $r=\min(m,8)$, the packet table in sixteenths is $(r,m-r,8-r,8-m+r)$. This overlap uses exactly [the two calibrated cuts and writer restoration][old]. Holdoff instead disables writers and gives $(0,m,8-r,8-m+r)$. The respective contrast vectors are $(-3,3,3,-3)/8$ and $(0,0,3,-3)/8$. Restoration passes both separate tests. Holdoff fails the second and has no repeats. Second vacancy removes every second edge. First vacancy forces $m=0$ across the menu and leaves the packet able to advance only from zero to one. With source present and all arms blocked, the settled local state is the same but all input energy goes to rejects. Both vacancies require no edges. None of these silent controls licenses a joint act.

## 2 · What the removed component can send

Separate [the baseline capacitor][cap] from the transient integrator and the replacement. Its initial normalized voltage is $u=1-g$, with voltage gain $\gamma$ in full-dose units. The charge arriving for the read is

$$
Q_{\rm old}=Cu/\gamma+\int I_{\rm net}\,dt .
$$

Include signed currents through first loading, buffer, removal, switches, leakage and storage, including impulsive transfers. In the ideal powered buffer the input draws no charge and no other route feeds or drains the baseline. Then the integral is zero even after a write. Draining the transient store alone would give no such assurance. Actual bias preservation has no calibration here.

Connect only this capacitor and one equal initially empty reference through $R$. Conservation fixes the voltage sum. The difference obeys $\dot V_{\rm diff}=-2V_{\rm diff}/(RC)$ and halves in $\tau=RC\log(2)/2$. Hence after $a$ live connections the two normalized voltages and cumulative sharing heat are

$$
(o_a,v_a)=\tfrac{u}{2}(1+2^{-a},1-2^{-a}),\qquad
H_a=\frac{Cu^2}{4\gamma^2}(1-4^{-a}).
$$

The residual charges are $(C/\gamma)(o_a,v_a)$. Their stored energies plus $H_a$ recover $Cu^2/(2\gamma^2)$. This uses [SpentReference.endpoints][share] on $(u,0)$ with the first endpoint carried into the second exchange. There is no refill. Keep the spent reference, old and replacement charges, drained stores, records, power, heat, rejects and all pending signals in the outgoing state. In particular $H_a$ can itself reveal readiness.

The powered sample at a disconnected endpoint has ideal zero input current. It returns high for $v_a\ge j/16$ with $1\le j\le15$. On independent standards $(j-1/2)/16$ and $(j+1/2)/16$ the response is respectively low and high for every threshold. This checks both symbols in the rule even where the working stock cannot produce both. Physical gain, offset and loading still require independent tests.

| Endpoint | $v_a$ | Equivalent high event $K\le c$ in increasing threshold order |
|---|---|---|
| Initial | $0$ | $c=0$ for all $j$ |
| One | $u/4$ | $12,8,4$ for $j=1,2,3$, then $0$ |
| Two | $3u/8$ | $13,11,8,5,3$ for $j=1,\ldots,5$, then $0$ |

Indeed $u=(33-2K)/32$, so the two tests are $33-2K\ge8j$ and $3(33-2K)\ge16j$. The narrowing of the gap between the two capacitors gives a different second calibration.

**A common tolerance for the digital decisions.** Fresh cuts have margin $1/32$. The initial, first and second reference comparisons have margins at least $1/16,1/128,1/256$, respectively, using the zero initial voltage and odd later numerators. Allow total error at each comparison input relative to its threshold at most $1/512$ in normalized units, apart from contact duration. Include preparation, gain, leakage, sample loading throughout, changes in sharing, threshold and comparator errors together. For each duration within $\tau/2048$ of $\tau$, the difference multiplier $2^{-t/\tau}$ changes by at most $1/2048$ by its slope in $t/\tau$. Its product over two contacts changes by at most twice that. The reference error from duration is thus at most $1/2048$ since $u/2\le1/2$. The combined bound is strictly below $1/256$. The [service inequalities](TRANSFER.md) leave at least $\tau$ after each delivery and before the deadline on the final act. These are nonzero conditional margins for the reported bits and timely service. They do not hide a timing or power signal or prove a physical error budget.

## 3 · Start at zero contacts

The receiver includes the lead, counter, comparison register and actuator. For each policy $\pi$, let $P_M^\pi$ be the law of its complete usable history at mask $M$, including any read or earlier effect of a continuous signal. For persistence require equality **as measures on accessible events**

$$
P_{ABC}^\pi+P_A^\pi+P_B^\pi+P_C^\pi
=P_{AB}^\pi+P_{AC}^\pi+P_{BC}^\pi+P_\varnothing^\pi .
$$

Test also every available prefix. For any event, condition on each $(K,L)$ at weight $1/256$ and integrate the actual event indicator over the remaining common start law, including phase and policy randomness. This applies even if every individual time has probability zero. A positive pass requires actual repeat opportunities somewhere on the menu.

**What can already fail.** Suppose the first cumulative drive is $x e(t)$ with a common continuous rise from zero to one. A crossing by $e(t)=1/24$ occurs only at positive ABC with $K=1$. The earliest required fraction there is $1/32$ against $1/18$ even at AB or BC. A receiver resolving that early interval has $I_3=1/16$ for the early event and $1/32$ with a new second packet edge. The separation at the time cut in drive units is at least $1/128$. It requires the actual envelope and timing resolution. A second route, a readable blocked-B flag intersected with $F=1$, gives $(1+1-4)/16=-1/8$ on **either** sign. An active marker with known inlet angle or a work trace can carry such a flag on occupied-source trials. Both findings concern specific accessible traces. Neither trace follows from the settled words.

**When can one exclude another route?** A sufficient boundary for the digital calculation below is as follows.

* Through the deadline, the only signal inputs to the receiver are standardized settled deliveries, counter and latch outputs and the selected released comparator symbols. The lead has no usable crossing timestamp, amplitude, address variation or pre-release transient. Clock, power and helpers provide no extra correlated observation. Additional records may have a common conditional law given these delivered prefixes, with no dependence on the hidden stock or mask beyond them.
* The only enabled coupling from removed charge is through the prescribed switches, with the reference isolated between exchanges and no probe of the live voltage, current, heat or drive. The threshold can be set once per sampled endpoint. Storage and supply remain live for the whole comparison.
* For each other possible route require a demonstrated break, an earliest possible influence strictly after $D$, or a demonstrated resource deficit on every relevant branch. Include the charge loader, discarded hardware, aperture, reference and reject leads, other modes, reset lines, supply returns, incoming fields, clocks, existing copies, helpers and paths through later switches. Include indirect routes into service or failure probabilities. External scoring logs alone are no incoming path.

A contact diagram for two capacitors establishes only the exchange. No propagation or switching bounds here certify that whole boundary. [Passive period words][passive] need a periodic finite carrier and mutual factorization. [Finite continuation tests][continuation] need closed state and a common executable menu. Neither establishes the boundary. Keep an all-record minimum open.

## 4 · Every policy in the digital comparison

Fix sign and policy, including any adaptive choice of threshold, skip, partial read, stop or final command. For a particular prefix or terminal branch containing $F=f,S=s$, let $A$ be the indices consistent with just the answers **along that branch**. Each high intersects with $K\le c$, each low with $K>c$. A skipped sample imposes nothing. Start with all sixteen indices. Let $q$ be the probability over independent policy randomness of making the indicated choices when fed the listed prefixes, and $b_s$ the second-bit probability. With $J_1(m)=\{1,\ldots,m\}$ and $J_0(m)$ its complement in the stock, the branch mass is

$$
p_m=q b_s\, |A\cap J_f(m)|/16 .
$$

Indeed, with the random tape fixed each step either rejects the proposed branch or makes the indicated cut. Every compatible start follows it. Integrate the tape last. This counts intended stops with their own padding and also covers choosing only the second window for a first connection. Shorter histories follow by marginalization. Common ancillary randomness, including continuous timings independent of hidden data given the prefix, can be integrated in the same way. No answer from an unchosen test enters $A$.

On the positive split B and AC cancel. The contrast is $p_{16}-2p_9+2p_1-p_0$. For each branch this equals

$$
(2f-1)\frac{q b_s}{16}\sum_{k\in A}w_k,\qquad
w_k=1-2\,1_{\{k\le9\}}+2\,1_{\{k=1\}} .
$$

The weights are $+1$ at 1, $-1$ at 2 through 9 and $+1$ at 10 through 16. Thus the following list checks every individual high cut. Subtract cumulative sums at the endpoints for each branch interval. Sum only the cells actually grouped by the policy.

| Contacts used | High cuts $c$ from §2 | $\sum_{k\le c} w_k$ |
|---|---|---|
| Zero | 0 | 0 |
| One | 12, 8, 4, 0 | −4, −6, −2, 0 |
| Two | 13, 11, 8, 5, 3, 0 | −3, −5, −6, −3, −1, 0 |

* **Budget zero.** All sixteen indices stay together and their sum is zero. Every observable event in this projection cancels. Positive ABC with a packet advances to two on half the starts. No valid initial comparison has two possible values.
* **Budget one.** Take $j=2$ after one connection, so $Y=1$ exactly on $K\le8$. The meter alone is fair for every mask. Among first writes, its high fraction at $m=1,4,9,16$ is $1,1,8/9,1/2$. Thus $I_3(F=1,Y=1)=-3/8$ already without conditioning on a second write. The low contrast is opposite. This realizes [the earlier half-gap challenge][half] through the reference under the stated assumptions.
* **Budget two.** The previous policy remains available. Taking $j=3$ at both exchanges, low then high selects $5\le K\le8$. Its first-write contrast is $(-6+2)/16=-1/4$, its repeat contrast $-1/8$. One threshold cannot isolate that band on ABC repeats, where all indices occur with the same earlier digital record. This narrower distinction first needs two connections in this menu.

**Sharpness.** Feed the policy the repeat prefix $11$ and fix its tape. It cannot split the indices 1 through 3 or the indices 9 through 11 by these comparisons. The first group sums to $-1$, the second to $+1$. With the remaining weights this leaves total positive and negative magnitudes six each. Consequently every accessible subset of genuine repeats has $|I_3|\le6/32$, including after averaging over tapes, even with two connections. The one-contact high and low cases attain it.

**Reserved reversal.** On the negative split each side of the measure equation contains one dose 0, two doses $1/16$ and one dose $4/16$. Thus **any** common history law conditional only on dose, even with continuous timings or failures, cancels for every policy. In particular this holds for every branch above. At B or AC with a packet, genuine repeats have mass $4/32$. All negative repeats have $K\le4$, so no fixed one-contact threshold varies on them. Omit the first endpoint comparison and choose $j=5$ after two connections. At B and AC both answers now occur on repeats in proportions $3/4,1/4$. A useful value can coexist with exact cancellation.

**Signed test.** In the digital comparison first writes are dark at zero, even though the meter may answer. Equal magnitudes give identical laws across decompositions under identical controls, including across signs when no setting label reaches the reader. Cancellation for every refined first-write cell fails on the positive split as soon as the half-gap answer is available. An aperture tag can instead spoil magnitude equality itself. The reversed split cancels by matching doses even for nonquadratic response laws. The [full signed-grid implication][grid] therefore cannot be inferred here.

## 5 · Does the valid value change the act?

Test each polarity $b=1,0$ separately. The conditional powered action rule uses three enables in series at the final clock. They are the write output of the **original** first latch, the counter at two after the genuine second increment, and the selected valid answer line $b$ of the comparison register. Require positive valid signals for either value, neither for no delivery. Keep the actuator clear and unpowered at its output until the final interval. Only the enabled path can start it. No scorer label is an input.

Under the clear-start and single-delivery rules the clean act indicator is $F S\,1_{\{Y=b\}}$. With the one-contact $j=2$ policy the original-booking masses are

| Polarity | ABC | AB | AC | BC | A | B | C | Empty | Raw contrast |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| High, in 32nds | 8 | 8 | 4 | 8 | 1 | 4 | 1 | 0 | $-3/16$ |
| Low, in 32nds | 8 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | $+3/16$ |

Indeed these rows are $\min(m,8)$ and $m-\min(m,8)$ in 32nds. Their sum is the repeat row with zero contrast. The event-specific absolute pair sums are $8/32$ and $2/32$. No normalization is needed.

**Variation on matched repeats.** On positive ABC the earlier record $F=S=1$ has mass $1/2$. Take no preliminary sample. All sixteen old indices still occur uniformly there. At the same earlier information both valid values therefore have conditional probability $1/2$, also at fixed second index on a repeat. At AB and BC the two probabilities are $8/9,1/9$. At smaller nonzero doses the value is predictable on repeats. The variation test requires a positive-mass set of prefixes. The two-contact negative example in §4 supplies another with both values but zero contrast. At each of B and AC the high act occurs on $3/32$ of starts and the low act on $1/32$ in its separate test.

This requires that no usable prior trace reveal the value. With a known strictly rising continuous envelope and an exact timestamp, a writer reveals the crossing fraction $(2K-1)/(2m)$. At fixed $m$ this fixes $K$. Even with the positive mask hidden, the only overlap between distinct positive dose indices is $1/2$ for $m=1,9$, with $K=1,5$. Both give the same $j=2$ first answer. Thus exact timing defeats fresh value credit for this witness although the register and action contrasts can remain. At $j=3$ the two indices give opposite values. Such variation across masks requires both masks to occur and everything else usable earlier to match. It gives no variation within either mask. For any partial trace test the conditional law at its actual resolution.

**Interventions on the circuit.** Hold the earlier record, other deliveries, clock, loading and power fixed. With both first and second enables present, interchanging equally loaded valid answer lines at the same delivery time switches the act for each fixed polarity. The through-connected sham leaves it unchanged. On every successful act separately terminate the first latch lead into a matched load, divert the second increment drive before the counter, or divert the answer into a matched load. The respective missing latch enable, count left at one, or missing valid input prevents the act. Each corresponding connected sham preserves it. A valid opposite value inhibits that polarity while remaining recorded. A lost answer leaves neither polarity valid. Neither vacancy can produce a clean act.

These consequences follow from the stated powered path with matched interfaces. A controller waiting only for validity and acting on a prior copy fails the value switch. A preloaded counter, a duplicate first pulse in slot two with the second lost, or a prior actuator start could fake success. The counter cannot certify origins. Trace each source, pulse, intervening count and actual first act, all later arrivals and every bypass even on timely delivery. [False starts][false], [bypass despite delivery][bypass], [later reach][reach] and [incoming fields][region] are independent warnings. No physical matched switch or exclusion of those paths follows here.

## 6 · Controls on attribution and retention

* **Dummy.** Substitute an independent capacitor drawn from the same charge stock at the same impedance, deadlines and service costs. For fixed $(F,S)$ every digital branch now depends only on fresh dummy and policy randomness. Hence each complete mass is affine in $m$ and cancels. In §5 each row becomes $m/64$ per mask. A through-connected sham on the real route preserves both original rows. A surviving dummy residual, for instance the early crossing of §3, defeats exclusive attribution to old charge. Matching the external load and stock law does not match every resistor current. At fixed $R$ and empty reference even the initial current fixes $u$. Equal currents start by start would defeat independence. Charge-dependent work traces therefore require their own isolation or inclusion.
* **Delayed return.** Keep the same exchange but deliver the selected answer only after $D$. There is no timely answer at that register or act from it. Keep the late record and any earlier accessible trace. If another route from the meter reaches the receiver this diversion cannot exclude access.
* **Supplied information.** As in the [paid diversion comparison][return], terminate the live output in a matched load. Let the recipient take the same bit from a separate supply at the same time and cost, with the same detector loading and residual resources. With the latch handoff replaced this way the gate gives the same rows. The same holds replacing the meter delivery while keeping the exchange and its heat. Neither control demonstrates use of the diverted source. Without acquisition or substitute the corresponding enable is absent. Simply omitting the exchange would preserve the old charge and avoid the sharing heat. Physically supplying the matched bit without leaking it earlier is unresolved.
* **What causes dependence.** On first vacancy the same $K$ gives the same old voltage and the same meter answers for fixed commands. Replacement spends a fresh stock. Restoration gives the same second threshold on each start as after first vacancy. Holdoff removes an opportunity even if the first bit is supplied. Selection by the first write explains the correlation in §5. The read itself physically changes charge, but this comparison establishes no necessary operational loss from acquiring information.

**Record tests.** Apply [acquisition, retention and variation][record] to specific targets. At fixed intermediate $x$, varying $g$ can change $F$. It cannot be a function of incident strength alone. In the projection take the first target to be the dose and gap together and the distinction their threshold outcome. At positive AB hold all other projected inputs and the blank holder fixed. Both outcomes occur as $K$ varies. Require the original latch to decode the bit at every cut from its decision through use, including settled no-write. The stipulated isolated latch keeps that bit throughout. Overwriting both states with one blank even briefly fails that test despite a correct handoff or a [restored final bit][continuity].

Similarly $S$ varies at fixed packet as the independent reserve changes with the same prior count and first bit. After second settlement the count minus the retained first bit decodes it through use. For the comparator take the old charge before exchange as target at fixed threshold. At positive ABC both answers occur on repeats with the same blank comparison register and other projected inputs. The retained answer decodes this cut through use. If the target were only the reference *after* exchange, the surviving old capacitor itself already determines that voltage. Even before exchange the physical complement might encode the old cut through preparation work. Its ignorance cannot be inferred from a blank reader.

For [delayed access][access] use the common cuts in [§2 of the transfer analysis](TRANSFER.md). After each slot decision and before delivery the prior count and the holder bit fix the later count by addition. Use the counter alone as first recipient and include the retained first latch with it for the second subtraction. At the meter cut the comparator bit fixes the previously blank answer register after positive delay. These maps screen the indicated projected updates. Prior ignorance requires actual variation, as above. Full physical screening, complement ignorance, continuous storage and a common native update remain unresolved.

## 7 · Failures and uncertainty

Each booking carries requested and delivered settings, preparation and monitor status, pulse origin, actual times, addresses, multiplicities, latch states, increments, commands, attempted connections, answers, resource use and actions. Keep partial records, silence, release and service failures, wrong or duplicate edges, refusals, late arrivals, deliberate stops and unknown fields distinct. Preserve earlier acts even when a later output matches. A stop pads the remaining schedule without inventing a reply. Unlisted faults have zero probability only in the stipulated clean service. Charge the original booking even if nothing arrives.

Let $L_M$ be confirmed mass for a given event and $U_M$ that mass plus every unresolved start that could enter it. All completions give a contrast in

$$
\left[\sum_+ L_M-\sum_- U_M,\quad \sum_+ U_M-\sum_- L_M\right].
$$

Respect shared stock, known prefixes, normalization and exclusivity if tightening the interval. For example a common clean component of weight $\rho$ with the stated law leaves an arbitrary contribution of magnitude at most $4(1-\rho)$ to the high action contrast $-3\rho/16$. Thus $\rho>64/67$ suffices for its negative sign. This alone certifies neither value dependence nor any exact zero. Require every verdict on every permitted completion. Unbounded missing information leaves the physical verdicts open.

For measured rates with covariance $\Sigma$ use $\nu^\top\Sigma\nu$ for contrast variance with the eight signs $\nu$. Include shared source, gain, phase, load, aperture and threshold calibration, drift, dead time, pileup, service and repeated-mask dependence. Bound transfer and detector systematics independently. Include the shared empty rate in pair covariances. Normalize only with a resolved pair sum for the same event.

## 8 · What the histories explain

Each supplied start and policy tape gives one classical history. Probabilities add over disjoint starts. Changing an aperture changes an interaction. Identifying different settings with unions in one [history space](https://arxiv.org/pdf/gr-qc/9401003#page=5) would require another argument. With one incident state, orthogonal paths, common linear propagation and one fixed effect on the unnormalised transmitted branch, [the quantum comparison][effect] has only single and pair terms. This suffices for zero third contrast. The positive result in §5 instead has a classical explanation through a threshold and stored readiness. No higher-order quantum interference follows.

**Marking.** Disabling the pulse gives the positive transfer. Ignoring the active marker keeps the selected rotation. Physically undoing the interaction before recombination would require reversing both conditional rotations and controlling residual records and work. No undo operation is credited. Reading later can sort the earlier events. For example if the two active settings are pooled with known external weights $p,1-p$, the unsorted energy is $p x_+ +(1-p)x_-$. The unsorted event law is the same mixture of the two full laws. A faithful record of the selected setting recovers each populated group. Merely reading both stocks, present on every start, need not identify the selection. The [earlier two-reference eraser][eraser] also requires its own selector weights and read. No later sorting changes an earlier marginal.

**Path benchmark.** For the ideal question in [Feynman, pp. 369–372](https://authors.library.caltech.edu/47756/1/FEYrmp48.pdf#page=3) and the composition comparison in [Dirac, pp. 68–69](https://www.hep.anl.gov/czachos/soysoy/Dirac33.pdf#page=5), consider intermediate configurations of source, arms, marker, detector, reader and environment ending in a specified final channel. One would need complex contributions, products along successive time slices, relative phase $(\mathcal S_1-\mathcal S_2)/\hbar$ from path actions, integration over alternatives, normalization as the slicing is refined and the squared modulus of the sum for the ideal event. Distinguishable final channels contributing to a coarser record must also be treated. None of these rules follows from iterating a deterministic update, rotating by $I_M G$ or averaging initial stocks.

For an amplitude history family, adding classical probabilities for every pair union requires vanishing real pair cross terms at every admitted later grouping. The energy pairs in [the transfer analysis](TRANSFER.md) are already nonzero. Even a vanishing real term need not survive independent composition since imaginary terms can multiply to a real term. See [Gell-Mann and Hartle, §IV](https://arxiv.org/pdf/gr-qc/9210010#page=21) and [Diósi](https://arxiv.org/pdf/gr-qc/9409017#page=1). A zero third contrast cannot supply those pair tests.

**Limits of reuse.** [Relative phase][phase] uses its own linearization and lift. [Diagonal comb actions][blind] leave the specified unit-diagonal extensions indistinguishable. [The counting grid][born] allows mixing at powers one and two. [Assignment vectors][origin] use squared-length probabilities for answers. The calibrated error floors [2/105][bound] with H and R and [3/640][reduction] with H, OldA and BLink concern those assignments. [The product obstruction][product] needs pointwise blocks and fixed moments. None supplies a physical distribution or a path law here.

## Decision and standing

The conditional minimum on the positive digital menu is one for both a residual and a value-controlled action. Two are needed for the specified narrower band. On the negative digital menu there is no residual through two, even though a varying answer on repeats becomes possible at two. With additional inputs the zero-contact challenge removes the positive lower bound for **any residual**. A fresh answer about the old charge from the initially empty reference still needs at least one genuine exchange. Without a qualified transfer, read and act there is no demonstrated physical upper bound.

The finite stock first enters the cut counts. It implies no finite total state or recurrence. Arm inversion uses a prepared rotation. It provides no time reversal. Linear spring transfer and linear equal-capacitance sharing are separate apparatus assumptions. Their failure would require new transfer evidence. The signed measure test would still apply. No incompatibility with the OI foundations is established.

**Verification and open inputs.** Analytical draft for independent reconstruction. The counts and bounds follow conditionally. The spring, buffer, switch and gate laws are additional idealizations with ordinary mechanical and electrical motivations. Their joint realization is unresolved. [#866](https://github.com/amaybaum/incompleteness/issues/866) and [#1147](https://github.com/amaybaum/incompleteness/issues/1147) need a common forward preparation. [#1059](https://github.com/amaybaum/incompleteness/issues/1059) needs an independently grounded law of starts. [#914](https://github.com/amaybaum/incompleteness/issues/914) needs the loaded instrument, complete reachable histories, resource bounds, retention, matched interventions and error evidence. Preserve OI-superset, independent physical scope, coverage and agreement with performed experiments within uncertainty. No such empirical comparison here.

*Codex bias_author · 15 December 2026 · Physical measurement sourcing **NOT PASSED**. P-C unresolved. F2-B deferred. Claude suspended. Other restrictions stand. No adoption or acceptance.*

[band]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/three-arm-records-914/RESULT-REVIEW.md#L43-L55
[stock]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/three-arm-records-914/RESULT.md#L37-L53
[repeat]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/three-arm-records-914/RESULT.md#L59-L108
[old]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/phase-histories-914/C.lean#L50-L73
[cap]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/beam-readiness-914/S2.md#L9-L23
[share]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/beam-hypotheses-914/H3.lean#L13-L30
[passive]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/born/born-geom-full-history-lean-1059-20261210/RESULT.md#L5-L17
[continuation]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/hobs-operational-sufficiency-914-20261202/1-PREDICTIVE.md#L3-L27
[half]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/three-arm-records-914/RESULT.md#L125-L127
[grid]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/three-arm-records-914/MENU.md#L59-L94
[false]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/passing-signal-914/RESULT-REVIEW.md#L19-L32
[bypass]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/bell/switch-delivery-914/RESULT-REVIEW.md#L21-L29
[reach]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/quiet-receiver-914/RESULT-REVIEW.md#L3-L19
[region]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/processing-region-914/RESULT.md#L1-L18
[return]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/measurement-return-914/RESULT.md#L5-L22
[record]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/meas-rec-914-20261206/lean/MeasRec.lean#L21-L41
[continuity]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/recovery-options-914/CHECKS.md#L74-L76
[access]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/meas-move-914-20261207/lean/MeasMove.lean#L40-L54
[effect]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/two-path-interference-914-20261202/6-BOUNDARIES-RESULT.md#L3-L44
[eraser]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/native-producer-capture-marker-914-20261202/3-ALTERNATIVE-ERASURE-RESULT.md#L3-L24
[phase]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/phase-complex-amplitudes-914-20261202/RESULT.md#L489-L503
[blind]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/lean-mathlib/OIBridge/CoherentExtension.lean#L817-L827
[born]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/papers/Main.md#L230-L238
[origin]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/history-origin-914/History.lean#L26-L152
[bound]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/history-origin-914/Bound.lean#L176-L190
[reduction]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/history-origin-914/Reduction.lean#L367-L375
[product]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/history-pairing-914/Benchmark.lean#L136-L159
