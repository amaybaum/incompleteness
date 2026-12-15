# From a blank register to one addressed act

**[F2-A](SCOPE.md) · conditional application.** [Registration of the tests](BASIS.md) · [Power test](RECOVERY.md) · [Matched interventions](CHECKS.md) · [Decision](RESULT.md)

**Goal link (§A.47).** For [#914][issue] and [#1723][access], what does a retained bit let an observer do with the fields left by the write? Check the solo services and an undisturbed common policy before assigning any deficit.

## 1. The carriers and their clocks

Use the following directed connections with calibrated unit power transmission outside explicit contacts. Every packet has the same normalized envelope, so the power entries also give the energy per packet. Slots denote finite service windows. Within a slot, receiving a command precedes acting on it. The specified propagation times include settling, phase alignment and local processing. They are conditions on this classical apparatus. No measurement of these times under native dynamics is available.

| Slot | Signal and load | Actual information and action |
|---|---|---|
| 0 | Launch $u=\sigma x,\ a=\sigma/2,\ z=\sigma/4$. Hold a **separate** synchronized $\sigma/4$ for the probe. | Both signs of $\sigma,x$ are allowed. Holder blank, both actuators neutral, tap and receiver gates reset. The preparer's log is isolated. |
| 1–2 | Balance $u,a$ or use the bypass. Send a quarter of each outgoing energy to taps or equal absorbers. Hold $z$ separately. | At 2 each live tap closes with power supplied. The sole hit writes the register. On paid paths supply $x$ at 2 instead. |
| 3 | Route to the three isolated guides $b,c,z$. | Read the same holder, deliver its token, execute the routing setting and keep the original register. The prefix includes the visible $x$ and the known arm. |
| 4 | Split $b,z$ independently into L and R destination delays. Seal them. The $c$ field is in a separate delay. | Draw any priority ticket after the prefix. Set and latch the bank positions by 4. In static mode set and verify the $c$ split then. Adaptive mode leaves its output selectable. Recovery is complete. |
| 5–6 | The held $c$ enters its splitter at 6. The two outputs end at L and R. | Release independent address $k$ at 5. Its separate branches arrive by 6 at the receiver enable, the probe selector and, if required, the $c$ switch. Adaptive setting precedes passage. The other receiver remains disabled. |
| 7 | Bring the selected $b,z,c$ shares to one phase-correct terminal bank. Terminate all fields on the other side. Hold the resulting reference for the final contact. | The receiver uses the available preset, program and ticket. After request release the isolated probe generator applies the fresh relative sign $s$ at 7 and sends $\sigma s/4$ only to the selected address. |
| 8–9 | The final balanced contact feeds one powered gate and one isolated load at 8. Unused gates close on blank inputs. | The enabled decoder uses the actual powered bit, with a separate paid fallback bit when indicated. At 9 its one signed actuator connects the corresponding one of two work loads. No earlier or further connection is allowed. |
| 10 | Every unused field has entered a load or isolated termination. | Check both actuator histories and reread the original holder. Isolate it during the charged reset of the other devices. No subsequent cycle is claimed. |

**Reach audit.** The three slot-3 outputs have separate one-slot exits to their banks. There is no intervening coupling. The four $b,z$ guides leaving slot 4 terminate at their own receiver banks at 7. There is no junction on them. The $c$ route has the two-slot hold from 4 to 6 followed by one slot to either bank. A fixed split can be programmed at 4 even though the pulse passes later. A selectable one has exactly the one independent command edge from 5 to 6. The receiver and probe selector also first learn the address at 6. No further relay from them can reach this switch before passage. A message sent later, or from one receiver bank to the other at 7, misses the corresponding cut. Commands cannot carry a field into these guides. Receiver-local reference controls close before probe arrival. The probe uses a separate one-slot final edge with no return. No address decision uses a hidden sign or trial label.

**Phase and controller timing.** Each delay carries the stated signed input into the common arrival mode with net transfer $+1$ after correcting its known propagation phase. The holds on $z$ through 3 and on the probe through 7 use the same source phase convention. A negative output of a blank-input rotation receives its fixed reversal at the exit. There is no local independent phase supply. Distribute the priority instruction from the slot-3 controller after reading and before the slot-4 locks. Latch a copy at each decoder by 7. Release the fallback bit after the locks and route it to the enabled decoder by 8. No controller input for recovery is taken from the fallback path.

With the choice command timely, the live gain rows for $b$ and $z$ are $(1,0),(0,1)$ and a dump $(0,0)$. For the delayed field $c$ the available selectable row is $(1,1)$. The same rows hold on the two paid paths. A static $c$ split is allowed and is bounded by this row. No prior transfer from $b,z$ into that delay is wired. This distinction is indispensable. Moving stock into the selectable guide would change the test.

## 2. Rechecking acquisition and the paid comparisons

At slots 0–3 use [the earlier write][write]. The fields after balancing are $S=(u-a)/\sqrt2$ and $A=(u+a)/\sqrt2$. Their squared sum stays $5/4$. A tap takes amplitude one half, leaving $\sqrt3/2$ times its incident amplitude. Tap energy at least $1/8$ hits. Write plus on A alone and minus on S alone. Record both closes. A double or neither invalidates the live write, with default plus for the routing switch. Put $B=3\sqrt6/8,\ C=\sqrt6/8,\ Z=1/4$. Divide the following fields by $\sigma$.

| $x$ | Tapped powers in S, A | Transmitted S, A | Read and routed setting | $(b,c,z)$ |
|---|---|---|---|---|
| $+$ | $(1,9)/32$ | $(C,B)$ | A hit. Put A first, S second. | $(B,C,Z)$ |
| $-$ | $(9,1)/32$ | $(-B,-C)$ | S hit. Put S first, A second and invert both. | $(B,C,Z)$ |

No individual incident power determines $x$. The two relative signs meet the same blank holder. They yield different words from 2 through 10, with a nondestructive read and actual setting at 3 and a final read at 10. The isolated latch holds its state between reads, including errors or refusals by the later decoder. Both $\sigma$ orientations give this result. This realizes acquisition, a nonconstant distinction and same-holder retention in the model. [The switch controls](CHECKS.md) also test whether delivery changes a later act.

* **Paid diversion.** Take the same contact and same tapped fractions into matched loads. The tap readout is isolated from them. Supply the correct $x$ to the holder. The transmitted fields and settings are the same as on the live path.
* **Paid bypass.** Bypass the first balance, removing a quarter from each of $u,a$ directly. The transmitted fields are $\sqrt3(u,a)/2$. Multiply the first by the paid $x$ on delivery and keep the second. Both have orientation $\sigma$. This is the [matched-loss comparison][paid]. The residual powers with $z$ are $(24,6,2)/32$, versus $(27,3,2)/32$ for diversion and live.
* **Access price.** Reserve the auxiliary token input, matched loads, switch paths and storage in every arm. In the live arm terminate a blank with no copy of $x$. In both paid arms require the correct supplied record, route, continuity and reread for the service comparison. They earn zero live acquisition credit. Applying the genuine acquisition requirement to a paid branch would give zero full live service there as well.

## 3. Physical cost and capacity per booked attempt

Use ordinary square-law signal energy, separate from controls and work supplies. The old launch is $21/16$. The new synchronized probe adds $1/16$ in **each** arm. Taps or their replacements take $5/16$ and the three residuals total 1. The probe never augments the pre-choice reference. The same resource limits apply on refusals, interventions and misses.

| Installed resource | Reservation and balance |
|---|---|
| Launch, phase, timing | One source providing four aligned packets of common envelope, one input sign modulation and one isolated later modulation, the address selector, phase compensation on each guide and an 11-slot clock. The preparer supplies both orientations. Private randomizers, request and sign generators are distinct. |
| First contact and register | One balance or equal-time bypass, two quarter-power taps, two powered tap gates, matched replacements, one blank-or-signed persistent cell with one write and two scheduled reads, a token line and a routing permutation with sign corrections. Reserve a separate selectable paid token channel. |
| Routing and delay | One independent splitter for each of $b,z,c$ with its blank port, holds and L/R paths as in §1. Reserve both the static lock and the adaptive setting for $c$. Independent paths for controller instructions, receiver enable, switch request and probe selection. Sign reversals and permutation conserve power. The pair of outputs of each splitter takes precisely its incident power, including any share directly terminated. |
| Terminals | At each address two two-input rotations suffice for three inputs, followed by one adjustable attenuation into a blank and the final balance with the probe. Supply an isolated matched load at each spare, blocked, unselected or unused output. Fund one powered close per receiver, one sign decoder and one signed work actuator each. |
| Selection and memory | For the exhibited tickets reserve one fair priority bit, one persistent selection with wires to all settings and the decoder, plus one independent fair fallback bit available only after commitment. Unused bits are ignored. Keep a clock state, arm and program selectors, a latch for each setting, received-token and validity cells per command, the two tap and two terminal close statuses and actuator states. Keep the calibrated presets physically stored. No access to an analyst's tape or unreceived copy. |
| Failures and reset | Record missing, wrong and late inputs at their actual ports. Capacity for each named device includes idle, hold, failed and active slots, rejected messages, a blank close where appropriate, and a paid return of disposable devices to ready state with transfer of heat and records to isolated storage. No resetting the original record. |

**Bounds behind the ledger.** In this model each signal traverses a directed network without a cycle or active injection. Give each isolated field port or dump capacity for the full $22/16$ per attempt. No individual load can exceed that, even under a blocked or misrouted intervention. On honest routing $h^2\le1$, so a service gate or its reject takes at most $(1+1/4)^2/2=25/32$. With selected input vector $v$, unit row $w$ and no attenuation, $h$ in signed field units is $w\cdot v$. The two spare rotations take $\|v\|^2-h^2$. Include any attenuation loss in that difference when used. Together with the unselected and blocked power, the final two powers $(h\pm s/4)^2/2$ exhaust the residuals and probe. With no contact send both inputs to separate loads. Each gate senses an absorbed packet. No sensed power returns as a usable phase standard.

For explicit control capacity, allow one scheduled command per directed wire per slot with a distinct absence state. Reserve separate wires for simultaneous controls. Give each device a local state cell and each endpoint a status cell per slot through 10. Isolate prior status logs from control. The mathematical history includes the 11 states per device and wire and the inaccessible fields. No extra physical meter records those fields. A controller receives only the scheduled reads. An actuator can issue at most one connection per address per slot even on a fault. Duplicates across slots and conflicting addresses are failures. In each terminal the rows below require at most one stored pair of rotation settings per arm, program, priority value and address. The two direct adaptive programs and the static priority program suffice. Early split settings use only the arm, program and priority. General controllers can replace those presets by any affordable ones. The ideal lottery is priced separately by its selection law and storage in [§§4–5](RECOVERY.md).

Let $W_j$ be an installed upper work budget per slot for each named control, memory bank, helper, powered monitor, clock, transmitter, generator, decoder, actuator and store, including holding, loading and dissipation. Let $I_j,R_j$ cover its preparation and reset. Reserve $\sum_j(I_j+11W_j+R_j)$ in addition to the signal energy, with the same ceilings on every branch and no conversion to signal power. Readiness and these sufficient budgets are hypotheses. No actual material capacities, energy costs in joules or loss measurements have been established. If exhausted, the attempt remains booked and the assumed reliable operation cannot be credited.

## 4. Advance solos and the common undisturbed service

For the actual application $L_k=1,\ d_k=1/4$. Thus a positive reference works from $3/4$ through values strictly below $5/4$, requiring at least $18/32$ in power. A blank reference gives two quiet closes. A single injection at the minimum gives monitored powers $1/2,1/8$ on reversal. At the upper tie the opposing input also hits. On either gate type, a direct test at half, equal and twice the threshold gives quiet, hit and hit. Unpowered is invalid throughout. These are checks of the stipulated response, with no empirical loading data assumed.

**Solos first.** Preprogram all three ports to the known priority address $q$, including the lock on $c$ at 4. The physical request still arrives at 6. With the incident vector of positive magnitudes as the unit combiner row, $h=1$ there. For $s=+,-$ the monitored powers are $25/32,9/32$ and rejection takes the other member of the pair. The powered bit, hit decoded as plus and quiet as minus, drives the required act. The holder is unchanged. Both sites separately attain 1 in each arm. This is optimal. The same program used without advance notice gives a quiet close at the other site with power $1/32$ for either sign, decoded to minus or to a paid blind sign. It always requires actual receiver delivery.

**Common bypass.** Split $b,z$ equally before choice. The fixed shares at either site give $(12,1)/32$ in the order $b,z$. Select all $6/32$ of $c$ for the requested site at 6. Use the matched row
$$
w=\frac{(\sqrt{12},1,\sqrt6)}{\sqrt{19}}
$$
in order $b,z,c$. The reference has power $19/32$ at either requested site, strictly inside the window. The other site terminates $13/32$. Every sign and either address gets its one correct act, requiring actual adaptive contact. This establishes the common baseline 1 under timely delivery.

**Combined loading check.** In general let $(a,d,e)$ denote the three nominal incident powers in units of $1/32$, in order $b,z,c$, and $n=a+d+e>0$. Use the unit row proportional to $(\sqrt a,\sqrt d,\sqrt e)$, realized by the two rotations of [§3](RECOVERY.md). A single nominal leg $a$ alone contributes signed amplitude $a/\sqrt{32n}$ to that row. The legs $a,d$ together give $(a+d)/\sqrt{32n}$ when aligned and $(a-d)/\sqrt{32n}$ on reversal of the second. Blocking the third removes exactly $e/\sqrt{32n}$. With all three aligned the selected power is $n/32$, spares zero. The same identities hold after permuting the legs. For $n=0$ take a blank reference and isolate all three inputs. The terminal responses below follow from these loaded fields. The gains come from path availability and loss, independently of those responses.

## 5. Live and diversion arms with timely commands

Prices $(1,1)$ charge the two demands $36/32$. The best value on all $b,z$ lines together is $(27+2)/32$. The one selectable $c$ path contributes $2\cdot3/32$ because it can reach either site. Even granting that whole path gives only
$$
(27+2+2\cdot3)/32=35/32<36/32.
$$
One extra $1/32$ of **selectable** power at the expense of dedicated power would reach equality. More explicitly, for these two sites with total residual 1 and selectable power $f$ the price bound demands $1+f\ge36/32$. Equal division of the rest and selection of $f$ gives $(1+f)/2$ to either side, so this condition suffices too. The minimum is $4/32$. The bypass has $6/32$. Reaching this boundary would require a change in physical allocation or access outside the fixed live setup.

As a check, equal division of $b,z$ and adaptive selection of $c$ in the live arm yield only $35/64$ at either address. Both signs then close quietly. Dividing $b$ as $(14,13)/32$ and $z$ equally gives $18/32$ at L or $17/32$ at R with adaptive selection. Only L now distinguishes, at the included lower tie. Static priority attains either singleton. Diversion reproduces all these service histories with a supplied record.

## 6. Exact performance at the booked thresholds

For live or diversion every attainable coverage vector satisfies $u_L+u_R\le1$. Priority L with probability $w$ and priority R otherwise attains $(w,1-w)$. The static priority program of §4, with its fair fallback, gives worst-sign accuracies $((1+w)/2,1-w/2)$ at every prefix. The bit is paid once. The unused address cannot act. This yields the following optima, with no request prior.

| Timely comparison | Best minimum accuracy | Minimum shortfall from 1 | Best minimum paired success | Maximum fixed set perfect on every tape | Maximum count at 1 and at $7/8$ |
|---|---|---|---|---|---|
| Bypass, deterministic or randomized | 1 | 0 | 1 | 2 | 2, 2 |
| Live or diversion, fully deterministic | 0 | 1 | 0 | 1 | 1, 1 |
| Live or diversion, fixed commitment plus a fair blind bit | $1/2$ | $1/2$ | 0 | 1 | 1, 1 |
| Live or diversion, one fair priority bit plus a separate fair blind bit | $3/4$ | $1/4$ | $1/2$ | 1 | 1, 1 |
| Live or diversion, ideal lotteries | $3/4$ | $1/4$ | $1/2$ | 1 | 1, 1 |

Within a fixed prefix no other accessible entropy is supplied. In particular $\sigma$ cancels from every read. A fixed deterministic policy misses at least one sign at one address. With a fixed commitment, at most one address has enough power, so a blind fair act attains the remaining ceiling. With two tickets, one of each priority, the ideal optimum is attained with zero rounding loss. No lottery improves it because $\min(u_L,u_R)\le1/2$.

Each column optimizes its own objective. The balanced lottery attains **zero** tasks at either registered target and has no fixed universally perfect task. A static priority attains one for all prefixes. Meeting $7/8$ at one address requires coverage at least $3/4$, so two cannot qualify. Equality at one site is possible in the ideal law with $w=3/4$. With two equiprobable priority tickets both would have to cover that site. Paired success has maximum counts 1 and 1 in live and diversion, 2 and 2 on bypass, using the same threshold comparisons directly on coverage.

**Average diagnostic only.** Use fair independent $x,\sigma,s$ and independent request weights $(q,1-q)$. For $q\ge1/2$ the largest average service in the live and diversion arms is $(1+q)/2$, attained by always preferring L. The upper bound follows by weighting the sign averages in [§4](RECOVERY.md) and using $u_L+u_R\le1$. Even a fixed blind sign suffices for this average. The largest average paired success is $q$.

| Weights | Best average service | Average with fair priority and fair fallback | Best average paired success |
|---|---|---|---|
| $(1/2,1/2)$ | $3/4$ | $3/4$ | $1/2$ |
| $(3/4,1/4)$ | $7/8$ | $3/4$ | $3/4$ |
| $(1,0)$ | 1 | $3/4$ | 1 |

The timely bypass gives both scores 1 for every listed law using its common program. At zero R mass, impose R at the same start to check its universal requirement. There is no conditioning on a null event.

[issue]: https://github.com/amaybaum/incompleteness/issues/914
[access]: https://github.com/amaybaum/incompleteness/issues/1723
[write]: https://github.com/amaybaum/incompleteness/blob/3abfc3807590ce355ced2042a5bbb5e90997b9ca/verification/programmes/oi-qm/reconstruction/measurement-return-914/ANALYSIS.md#L5-L18
[paid]: https://github.com/amaybaum/incompleteness/blob/3abfc3807590ce355ced2042a5bbb5e90997b9ca/verification/programmes/oi-qm/reconstruction/measurement-return-914/CONTROL.md#L62-L67
