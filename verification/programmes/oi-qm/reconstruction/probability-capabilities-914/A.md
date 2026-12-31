# A · Can the same charged reference be ready again?

**Goal link (§A.47).** Under [#914](https://github.com/amaybaum/incompleteness/issues/914) with [#1723](https://github.com/amaybaum/incompleteness/issues/1723#issuecomment-7688625361), how does the material state left by one encounter constrain what an embedded observer can acquire and use later? [PLAN.md](PLAN.md) · [Protected comparisons](TESTS.md) · [Proof](A.lean)

**Conditional result.** After two contacts a port that writes on the one-arm program must export at least $67Cd/(8\gamma)$ from its reference to start the next booking in the high band. Less export rules out that combination of successive starts. The constraint can narrow the attainable counts at fixed ordered opportunities even with the earlier charge and loss logs unchanged. The logs and bounds alone still allow different counts in a binding case. No native loader, interval limits or law at actual arrivals have been established.

## Admission and scope

[Earlier dispatch][l2] changes order, [H2][h2] changes correlations at fixed dispatch, [H3][h3] reuses a reference **within** a booking and [S3][s3] bounds population totals. Here the link goes from the spent reference to the next start on the same component. The distinction in [§2](PLAN.md) between a constraint, identification and a generator of probability applies throughout.

The [physical ledger][cost] leaves the joint detector and reference preparation open already at the first booking. The [instrument review][emp] provides neither a record of continuous use of this pair nor signed bounds on its restoration currents. Physical attribution stops at the missing preparation. The comparison below gives necessary conditions for the proposed reuse, and exact sets for a specified mathematical class of complete, successful trains. It assigns no physical support to individual trains.

## What one interval permits

Fix the common errors, $C,d,\gamma>0$, $V(j)=(2L-jd)/\gamma$ and $31\le8k<33$ with $k=L/(2d)$. Keep [H3's equal capacitors and isolated sharing][h3]. Pad the unused contacts to the same release. Close only the prescribed sharing path during each live interval, with no intervening read, choice or refill. The reference is isolated after sharing through both possible exposures. The detector responds separately. For $n=0,1,2$ contacts [H3's endpoint and inclusive threshold proofs][h3k] give

$$
E_n=8v=8t+\delta_n(g-t),\qquad
8u=8g+\delta_n(t-g),\qquad (\delta_0,\delta_1,\delta_2)=(0,2,3).
$$

Here $u$ is the armed detector index at clean arrival. Scale net charge **into** the reference by $Cd/(8\gamma)$. From the spent state to the next initial reference $t'$ the required transfer is $E_n-8t'$. Write $D,I$ for the nonnegative integer floors of the scaled outgoing and incoming allowances on that interval, at that site. The necessary test is

$$
8t'\le E_n+D,\qquad E_n\le8t'+I.
$$

Use independently bounded integrals of all actual currents through the allowed paths. Include stored supplies, dumps, bypasses, settling, leakage and returns. Cancellations may ease this net test while the individual paths still fail. A work budget gives neither bound. Stray current during an isolated interval invalidates its endpoint unless accounted for in the trajectory.

**Middle reference first.** At $t=4$ the two old low stocks have equal sharing loss. Their spent indices in eighths are $32\mp\delta_n$. Both fit exactly when $8t'+\delta_n\le32+D$ and $32+\delta_n\le8t'+I$ (`middle`). The incoming transition to this booking sees the same $t$. For $t'=12$ after two contacts, $61\le D<67$ admits only old 5. With sham both need 64, with one contact they need 66 and 62 respectively. Thus identical initial reference and heat can coexist with a restriction on the old detector.

| Low code | $(t,g)$ | $E_2$ | Outgoing needed to reach 12 | One-arm hits at 0, 1, 2 contacts |
|---|---|---|---|---|
| 0 | 2, 3 | 19 | 77 | 1, 1, 1 |
| 1 | 2, 5 | 25 | 71 | 0, 0, 1 |
| 2 | 4, 3 | 29 | 67 | 1, 1, 1 |
| 3 | 4, 5 | 35 | 61 | 0, 0, 0 |
| 4 | 6, 3 | 39 | 57 | 1, 1, 0 |
| 5 | 6, 5 | 45 | 51 | 0, 0, 0 |

Every two-contact hit requires at least 67 on changing to high (`exit_hit`). The entire interval from 61 inclusive to 67 exclusive admits exactly the misses (`exit_window`). These are differences of endpoints. No value is assigned to the current. At the opposite port the simultaneous change from high requires import $E_n^{\rm high}-8t'$ to its new low reference, with $E_n^{\rm high}=96\pm\delta_n$ for old 13 or 11 respectively. Both changes must fit.

## Which whole trains pass?

Keep $N>0$ ordered bookings with opposed bands. For fixed pre-choice origins retain source, offers, actual release and both arrival times, environment, clocks, histories, routes, tapes, losses and outstanding demands. Allow every supported correlation. First use only the charge inequalities, H3 support and a common calibration. No measured orientation counts enter.

**General test on paper.** For any fixed order of low sides, references and interval allowances independent of the remaining stock choices, retain each local $g$ passing its outgoing test. There is no outgoing test on the last booking. Each choice contributes its whole row of charges, losses and response indicators. Sum one choice per site and booking, intersect with the joint observations and take the union over allowed orders, reference words and common uncertainties. This is exact for these constraints. Every path contributes such a sum. Conversely each selected row has its actual next reference in the test and all neighboring inequalities hold simultaneously. The argument allows narrow within-band windows too. If timing, reserves, instructions or other constraints depend on the choices, retain the complete ordered histories and test those dependencies before projection. Two spent indices alone cannot represent them.

**A sharper count test.** Fix both the order and each high stock. Check high-to-high intervals directly. Suppose every low-to-low interval admits every low pair at its ends. At each low slot apply the preceding high-to-low constraint if present, and the following low-to-high constraint if present. The first gets easier with larger $t$ and the second with larger $E_n$. Both $t$ and $E_n$ are nondecreasing in the displayed order of codes. Thus each slot rejects an initial segment of $s$ codes and accepts all the rest, including the cases $s=0,6$. Intersect constraints for different interventions only when a common load word really is required. Their intersection still has this form. No absent predecessor or successor is supplied.

At one port let $q$ be the number of low slots and $C_r$ the number of them with $s<r$. With $f_r$ requested stocks of code below $r$, a complete assignment exists exactly when

$$
f_r\le C_r\quad(1\le r\le6),\qquad f_6=q.
$$

The first $r$ codes can only occupy those slots. Conversely use the smallest remaining acceptable code in each original position. If its code is $j$, the remaining stock and slot counts both decrease by one for $r>j$. For $s<r\le j$ the requested count was only $f_s$, which fit even without that slot. This proves sufficiency by induction. [`assign`](A.lean) checks both directions for cumulative counts starting at zero and constant after six. This is an existence proof given the full constraints.

Apply it to **both** ports with the same order, high stocks and windows. Each crossing uses the fixed high state on one side of each local transition. After those checks, the two low assignments can be combined when there are no further shared restrictions. Otherwise preserve the joint constraints. Union over admissible high stocks and orders only after testing both sides. An impossible slot ($C_6<q$) excludes the successful train.

**Support alone.** Given feasibility in this class, all two-contact counts $0,\ldots,C_3$ are possible. Use code 2 on any desired number of eligible slots and 5 elsewhere. Likewise codes 4 and 5 give every sham or one-contact count through $C_5$. Use the common histogram below for simultaneous claims. Without an orientation calibration $q$ itself varies. For example with unrestricted within-band transitions one constant orientation allows port 0 every count through $N$ if the high partner passes. Apply delivery and orientation floors and miss and double ceilings to the resulting tables, before any claim of compliance.

## Adding observations in their actual resolution

At one site let $a,b,c$ count low references 2, 4, 6. Let $x,y$ count codes 1 and 4. Denote the sham or single-contact count by $P$ and the two-contact count by $Q$ on the same stock. The cumulative counts are

$$
(f_1,\ldots,f_6)=(a-x,\ a,\ Q,\ q-c,\ q-c+y,\ q),\qquad P+x=Q+y.
$$

Require a nondecreasing nonnegative integer profile, $a+b+c=q$, and nonnegative counts. Its successive differences give all six stocks, so no separate assignment for $P$ is needed. The [S3 accounts][s3] give excess initial reference charge $S=4q+a-c$ in units $2Cd/\gamma$ above $N$ high references, and isolated sharing heat $W_n(N+8K)$ with $K=x+y$ and $W_n=Cd^2(1-4^{-n})/(4\gamma^2)$. Sham has zero sharing heat. Transfer a live heat constraint to sham only with a justified common population.

Apply any independent site bounds $\ell\le S\le U$, $K\ge h$ at their recorded resolution. A pooled record constrains the sum only. Finer joint observations may pin individual codes and prevent reassignment. Separate runs permit every coupling consistent with their common preparation. Direct balance fixes $q$ only on a transferable population and only at the measured resolution. A marginal frequency in a different run need not fix a train count.

### When the middle restriction binds

Consider the symbolic case where each slot accepts either all six codes or just the last three. Write $M$ for the number accepting all six. Then the only extra count condition is $Q\le M$. For instance an otherwise unrestricted change to high has exactly the latter three codes throughout the window in `exit_window`. They still all fit on the matched sham and one-contact branches if their respective export allowances reach 64 and 62. Check the import side, both waits and all other intervals separately. No schedule or capacity is inferred from a score.

With $q$ free, intersect the [S3 integer test][s3k] with $Q\le M$ for each allowed order. Equivalently the projected conditions in this case are

$$
0\le Q\le M,\quad h\le q,\quad \ell\le U,\quad
3q+Q\le U,\quad \ell\le4q+Q,\quad
h+\ell\le4q+2Q,\quad 2q+2Q+h\le U.
$$

**Only in the calibrated layer** take the archived $N=16$, $q=8$ at each site and the port 0 enclosures $31\le S\le33$, $K\ge4$. On a jointly feasible opposite side and with only these extra data, the exact port 0 count set is

$$
\{Q\in\mathbb N: 2\le Q\le\min(6,M)\}.
$$

[`range`](A.lean) checks the projection of S3's joint constraints plus this cut. Every listed $Q$ has a witness with $a=c=x=y=2$, $P=Q$. For the full matched $P$ range at given $Q$, put $X=\min(Q,9-Q)$ and $Y=\min(8-Q,1+Q)$. S3 permits exactly $x\le X,y\le Y,x+y\ge4$ for nonnegative integers. Moving from $(X,4-X)$ through $(X,Y)$ to $(4-Y,Y)$ attains every integer $P$ from $Q+4-2X$ to $Q-4+2Y$.

* $M<2$ excludes clean success. At $M=2$ the count is forced to two, while the positions of codes 3 and 4 among the six restricted slots can still vary under the aggregate logs.
* For $3\le M\le5$ the upper endpoint falls and genuine ambiguity survives in the inequality class. On **any** such order reserve one interior unrestricted slot for reference 4. Place two code 1 stocks on other unrestricted slots and two code 4 stocks on restricted slots. Use code 3 everywhere else including the reserved slot. Changing just that slot to code 2 raises $(P,Q)$ from $(2,2)$ to $(3,3)$. Both trains have $S=32,K=4$, identical per-slot initial references and sharing heat, identical high stocks and partner, and unchanged first and last loads. The detector stock, spent charge, timing of some edges and restoration demands can differ. Any joint record of those differences must also be matched.
* For $M\ge6$ the cut adds no restriction on $Q$.

Removing continuity alone gives $2,\ldots,6$ in all these cases with otherwise feasible controls. An available replacement component or enough time and charge can remove this restriction only with its own preparation, disposal and other costs accounted for.

Dropping either S3 enclosure while retaining continuity gives $0,\ldots,M$. With charge only use codes 2 and 3, so $S=32$. With heat only use codes 1 and 4, so $K=8$. Place the hits only on unrestricted slots.

All boundary loads are free within calibration. If every exit from low is restricted and other slots are free, $q_i-M_i$ counts changes away from side $i$. Their difference $(q_0-M_0)-(q_1-M_1)$ equals the indicator of starting low at 0 minus that of ending low at 0. There is no closing transition. Each side's low runs equal its exits plus its terminal indicator. Any alternating runs with those totals fit the orientation inventory when each run gets at least one of its side's slots and the totals are exhausted. Thus the test covers whole orders. With no order evidence and all such orders allowed, one run per side already restores the full calibrated count range in this case. Nothing fixes a favorable number of changes.

Only now compare with the ideal quarter. Four port 0 hits are compatible in this layer exactly for $M\ge4$ given joint feasibility. They are never forced. Apply the corresponding joint test to any claim for both ports.

## Could a controller attain the counts?

**Causal check.** Matching the six codes uses knowledge of the whole train. It gives no apparatus access to future clocks or choices. One conditional test uses H3’s unresolved programmability. A prepared local sequence of load requests must actually be available ahead of use, with its cost, memory, correlations and timing retained. It can differ between origins. Use the same request clock, dispatch rule and switch procedure throughout. Advance on each physical offer, including failures. Use only information available at the time. No command may use the analyst's booking number or an unrevealed instruction.

For a clean transition after the last exposure and settlement, a command for net reference transfer $Cd(E_n-8t')/(8\gamma)$ suffices **algebraically**. Its inputs are the local load requests and actual switch history. The command need not consult the optical result. The detector also needs its own reset. From actual residual voltage $U_D$ it needs net $C[V(g')-U_D]$, adequate quench, holdoff, rearming and settling, with earlier marks protected. Apply this same target rule on changed histories using only locally available information. If the accessible inputs suffice and the existing operations execute these transfers and rearm from every required residual, the next voltages are exactly $V(t'),V(g')$. Induction gives the requested starts. Equal visible histories with the same tape require the same action, including when an unread residual differs. Otherwise demand one available operation working on both, or withhold reachability.

The two middle-stock witnesses can therefore share the request times and rule **in this command calculation**. They differ in a local old-load request, which can change the command at the corresponding restoration. A log exposing that request distinguishes them. No calibrated transfer operation, access to residuals, protected request storage or detector reset in the required time is supplied here. Even one physically complete train remains uncertified. No different laws on physically realized origins have been exhibited.

**Resources and failures.** Charge the initial supply $CV$ and stored energy $CV^2/2$ per capacitor. Carry the actual balances of supplies and dumps through each transfer, sharing heat, switching, source, holding, debris, quench and service costs. Carry the last $CV(v)$, residual detector state, prior records and remaining reserves to the terminal account including eventual disposal. Neither periodicity nor a fixed terminal charge is imposed.

Count restoration time from the earliest permitted reconnection after the final response window to the next preparation deadline, reserving settling. Recompute on both waits, vacancy, changed descendants and shifts of release within flight and gate tolerances. A later cut can reduce transfer capacity. Keep any unresolved spread in the windows. The tables persist under a bounded shift only if storage, isolation, launch, flight, delivery, service and restoration still fit. Keep the offers fixed. A failed restoration consumes the affected booking. Continue with the actual stocks, pending pulses and clock or leave every undetermined later slot open. With $X$ established primary hits and $R$ unresolved indicators the outer count is $X$ through $X+R$ before joint restrictions. This retains refusals, failed loads, silence, missing targets, losses, no delivery, late and multiple responses. No transition is inferred across a gap by deleting it.

## What is sampled and what is used?

For each complete history record $Z_j$ jointly at the request, actual release and each port's arrival, including time, readiness, stock, prior outcomes and environment, with explicit absent events. Under a normalized law $\mu$ on entire origins, the distribution per original booking at any of those cuts is the relevant projection of

$$
\frac1N\sum_j\int \mathbf1\{Z_j\in B\}\,d\mu .
$$

For a conditional distribution divide only by the corresponding positive event mass. Neither time occupation nor a product of marginals supplies this law. Keep the same origin law across interventions. For any admissible family and primary count $X_{\rm total}$ the expectation set is $\{\int X_{\rm total}/N\,d\mu\}$ over that family, bounded by the extreme whole counts divided by $N$. With all normalized weights free on the nonempty calibrated inequality class this is $[2,\min(6,M)]/16$ for two contacts, by weighting entire witnesses. Individual trains have integer counts. Such mathematical weights imply no physical randomizer. Other constraints on laws, or failure histories, require their own projection.

**First writes.** Use the [same optical menu][model] and test $ud\le D_{\rm optical}$ separately at each site. For a clean train the one-arm drives are $(L/2,L/2)$ with $L$ rejected. In order $00,10,01,11$ the table is $(N-X_0-X_1,X_0,X_1,0)/N$ with $X_i=P_i,P_i,Q_i$ respectively on matched loads. Direct and unread orthogonal tags replace $X_i$ by $q_i$. Vacancy and both blocked are dark. Either bright extreme writes just the bright side. Retain the unmarked drives $L(1\mp\cos\delta)$, local path selection $(L/2,L)$ and plus analyzer $(\eta L(1-\cos\delta)/2,L)$ with the remaining loss. A separate minus receiver needs its own preparation. Withhold equivalent detector masses and analyzer scores. These are persistent edges. Microscopic capture, increments and use each need separate evidence.

**Second writes and service.** Start with a balanced packet. Use [H3's recovery control][h3] only on the matched clean histories. Conceal independent short or long wait and packet or vacancy through first settlement. No imposed reset between the two exposures. At waits $s,2s$ the silent excess retains half and a quarter. Writers remain disarmed through $s$ and restore their baseline by $2s$. Among first singletons at $i$ let $h_i$ count high partners with old $g=11$. The silent site meets the short packet threshold $3k$ exactly there and always misses the long threshold $5k/2$.

| First write | Short balanced packet | Long balanced packet | Either vacancy |
|---|---|---|---|
| 10 | $h_0$ to 01, $q_0-h_0$ to 00 | $q_0$ to 10 | $q_0$ to 00 |
| 01 | $h_1$ to 10, $q_1-h_1$ to 00 | $q_1$ to 01 | $q_1$ to 00 |

Divide by $N$ on the corresponding whole-train comparisons. All omitted cells, including first blanks and doubles, vanish there. In particular the benchmark long double quarter is excluded. Timely distinct pulses, powered counters with capacity and preserved first marks copy these tables to increments. Packet versus vacancy then gives receiver 0 exactly one timely new increment versus none on $h_1$ short or $q_0$ long histories, receiver 1 on $h_0$ or $q_1$. Drain silent excess against sham and switches disappear. Extend writer holdoff through the long wait and repeats disappear. Outside these controls keep both full tables including delayed pulses and responses after blanks, and leave unestablished service open. A clean contribution on mass $\rho$ scales by $\rho$ per original booking. Append actual remaining histories jointly.

The stateful classical comparison includes these conditional rules with all the same resources, paths, clocks, loss and disturbance. The [sequential photon reference][ph] keeps the two input bins, splitter, loss modes and detector state updates through silence. Its reduction to fair independent addresses needs the stated input and route conditions, including control of coherent interference. Neither comparator supplies this loader or a Born rule.

## Evidence and stopping point

The earliest independent check is the paired charge preparation before contact on matched sacrificial starts. At the middle reference the detector charge distinguishes the witnesses already there. Paired initial and spent reference readings after a live contact also decode $g$ from $E_n$. Equivalent timing records earn the same diagnostic status. Keep those disclosures out of prediction. To test the new obstruction independently, verify component identity and bound total outward current integrated over the actual window, including every parallel path. A verified transition from a two-contact hit into high with less than the required export would falsify the combined model.

The inherited H3 inputs, S3 bounds when used, continuity, signed transfer limits, causal restoration and train law remain **unresolved** physically. Releasing the load or timing constraints requires the unions above. Releasing isolation requires recomputation. No new premise is adopted. Call 3 failed on a tactic unavailable in Std. Call 4 checked all five results using only subsets of `propext`, `Classical.choice`, `Quot.sound`. Conversion to physical units, applicability of the assignment theorem, witness histories, projections and controls are analytical. The result stops at conditional count restrictions. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved.

[l2]: https://github.com/amaybaum/incompleteness/blob/bc89278350f34904b3d8b9de5974c6d723f82679/verification/programmes/oi-qm/reconstruction/beam-readiness-914/L2.md#L27
[h2]: https://github.com/amaybaum/incompleteness/blob/bc89278350f34904b3d8b9de5974c6d723f82679/verification/programmes/oi-qm/reconstruction/beam-hypotheses-914/H2.md#L7
[h3]: https://github.com/amaybaum/incompleteness/blob/bc89278350f34904b3d8b9de5974c6d723f82679/verification/programmes/oi-qm/reconstruction/beam-hypotheses-914/H3.md#L7
[h3k]: https://github.com/amaybaum/incompleteness/blob/bc89278350f34904b3d8b9de5974c6d723f82679/verification/programmes/oi-qm/reconstruction/beam-hypotheses-914/H3.lean#L1
[s3]: https://github.com/amaybaum/incompleteness/blob/bc89278350f34904b3d8b9de5974c6d723f82679/verification/programmes/oi-qm/reconstruction/beam-hypotheses-914/S3.md#L15
[s3k]: https://github.com/amaybaum/incompleteness/blob/bc89278350f34904b3d8b9de5974c6d723f82679/verification/programmes/oi-qm/reconstruction/beam-hypotheses-914/S3.lean#L1
[cost]: https://github.com/amaybaum/incompleteness/blob/bc89278350f34904b3d8b9de5974c6d723f82679/verification/programmes/oi-qm/reconstruction/beam-hypotheses-914/LEDGER.md#L1
[emp]: https://github.com/amaybaum/incompleteness/blob/bc89278350f34904b3d8b9de5974c6d723f82679/verification/programmes/oi-qm/reconstruction/beam-readiness-914/LEDGER.md#L5
[model]: https://github.com/amaybaum/incompleteness/blob/bc89278350f34904b3d8b9de5974c6d723f82679/verification/programmes/oi-qm/reconstruction/beam-splitter-914/MODEL.md#L7
[ph]: https://github.com/amaybaum/incompleteness/blob/bc89278350f34904b3d8b9de5974c6d723f82679/verification/programmes/oi-qm/reconstruction/beam-readiness-914/L6.md#L57
