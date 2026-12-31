# What can a fresh setting tell us about the second exposure?

**Goal link (§A.47).** For [#914](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7703228353) with [#1723](https://github.com/amaybaum/incompleteness/issues/1723#issuecomment-7703288582), can an earlier silent interaction change what the detector can do at a later opportunity? [Plan](PLAN.md) · [Registered comparisons](TESTS.md) · [Finite compatibility proof](Joint.lean).

## Count the sites that were silent

A detector that stayed silent may have received drive. A switch in the reported side is an incomplete test of that possibility. A second double can also contain a first write at the previously silent site. Conversely, the previous writer can become ready again without changing the other site's charge.

Use [#1943's optical and edge model](https://github.com/amaybaum/incompleteness/blob/975901a2389eb92faf7431d8ea0ca90fd183a85c/verification/programmes/oi-qm/reconstruction/beam-splitter-914/MODEL.md#L1). Keep one pre-choice law, timing, preparation failures, detector and stage across both waits and all fresh controls. Take a specified clean transferable class of mass $\rho$ **per original block**. Use unnormalized masses $P$ restricted to that class, and separately carry all other rows. Let $F_i(z)=P(g_i\le z)$ at one fresh live site. Compare the same gap on three continuations of a common history.

1. A first balanced packet supplies $L$ at each isolated contact. A fresh first edge at $i$ is $A_i=\{g_i\le L\}$.
2. On starts outside $A_i$, suppose the local store keeps a fraction $r_{iw}\in[0,1]$ of that drive until the second packet at wait $w$. The same gap and gain apply. A second $L$ adds to the surviving amount. Assume no intervening edge, early feedback, disturbance by a tap or change of the threshold at this silent site. Record a new edge if the accumulated value reaches the gap by deadline.
3. In an alternative fresh unmarked run, supply $b_{iw}=(1+r_{iw})L$ to $i$ and $a_{iw}=(1-r_{iw})L$ to its partner $j$. This is a lossless command of the original interferometer if the calibrated transfer can deliver it. Use $t=b_{iw}/(2L)$ for $i=0$ and $t=a_{iw}/(2L)$ for $i=1$. An auxiliary dose probe is a substitute only under matched transfer.

Let $Y_{iw}$ count blocks in which site $i$ is silent in the first slot and writes a fresh edge in the second. Use the complete row for first $00$ as well as the row in which $j$ alone wrote. In a row with first singleton $j$, the contribution to $Y$ is [L3's](L3.md) switch **plus** double. Rearming at $j$ is immaterial if the isolation and loading controls hold.

**Analytical identity.** For a constant calibrated fraction on the class, the event is exactly $L<g_i\le b_{iw}$. Hence

$$
Y_{iw}=F_i(b_{iw})-F_i(L).
$$

This uses the local residual rule already present in [the earlier leakage control](https://github.com/amaybaum/incompleteness/blob/975901a2389eb92faf7431d8ea0ca90fd183a85c/verification/programmes/oi-qm/reconstruction/beam-splitter-914/L6.md#L1). The new comparison measures both sides through different programs. Independence of the two gaps, a conserved total, writer disarming, and a probability density are all unnecessary for this identity. Rowwise bounds on retention give lower and upper cuts by monotonicity. With varying gains require the corresponding **same-row** dose comparison. A mean retention cannot replace a retention correlated with gaps.

For $r_{is}\ge r_{il}$ the loss $Y_{is}-Y_{il}$ equals the mass of gaps in $(b_{il},b_{is}]$. It predicts the change in switch **plus** double in a clean first-singleton population. It need not predict the change in switches alone. No inference from a powered count back to an edge is used.

### A check using the opposite port

For the fresh command in step 3, write $D_i^*,M_i^*$ for the double and miss masses at that wait. The sum of the two marginal masses is $\rho +D_i^*-M_i^*$. Thus

$$
Y_{iw}+F_j(a_{iw})=\rho-F_i(L)+D_i^*-M_i^* .
$$

Keep this correction for unequal outcomes and ties. In the special case of one first write, half retention at both sites and exact single writes at both reflected commands, sum over $i$. The two low doses are $L/2$. Monotonicity and absence of first doubles forbid a double for one open arm. In this class

$$
P(\text{switch})+P(\text{second double})+
 P(\text{any fresh write with one arm open})=\rho.
$$

No exact gap sum or uniform preparation is needed. These are predictions across separate settings, with the same underlying input law. The withheld one-arm table and extra scan commands do not set the residual, gaps or weights. Where the reflected commands are unavailable, retain their unknown terms. Where the conditions fail, use the full $Y$ relation or stop at the failed link.

## How much failure could the two waits require together?

Fix a site and its first-silent mass $m=\rho-F_i(L)$. Write $x\ge y$ for the two predicted fresh increments and $u,v$ for the two tested $Y$ masses, all in $[0,m]$. Independent assignment lets us compare them on the same class. It does not directly observe paired waits. We ask how much of the class must be left out of an exact historywise match, keeping every such block in the all-attempt account.

**Kernel-checked projection.** For any $0\le e\le m$, a common part of mass $m-e$ with exact agreement at both waits exists in the freely divisible binary comparison precisely when

$$
e\ \ge\ \max\left\{|u-x|,\ |v-y|,\ (u-v)-(x-y),\ v-u\right\}.
$$

[Reuse.joint_budget](Joint.lean) proves the equivalence with the cell constraints. The fresh gains on a single history can be both, short only or neither, of masses $y,x-y,m-x$. If the kept part has short and long gains $a,b$, its three cells must be $b,a-b,m-e-a$, nonnegative and bounded by the respective available cells. On the remaining mass $e$, the two tested marginals $u-a,v-b$ need only lie in $[0,e]$. They can be realized by two nested subintervals of those lengths on the discarded part, subdividing the three leftover fresh cells as needed. The coupling on this part may violate the proposed response order. That is why the third term is signed. No assumption that the discordant starts are the same at each wait enters the individual error estimates.

For instance normalize just this first-silent class to one and take $(x,y)=(3/4,1/4)$ and $(u,v)=(7/8,1/8)$. Each wait alone needs at least $1/8$ outside agreement. Together they need $1/4$. The excess short responses must come from the neither cell and the lost long responses from the both cell. Conversely these two changes on disjoint eighths suffice. This is a conditional accounting example. Under indivisible bookings, fixed timing, known service couplings or extra observations the lower bound persists, while sharpness needs a new joint witness. Minimize over the same admissible calibration uncertainty for both waits before interpreting a conflict. This bound diagnoses a failed conjunction. It does not count faulty detectors or measure a physical failure rate.

## One conditional prediction across two delays

The examples below are ideal clean edge laws. Normalize the clean rows to one here. Both include independently assigned waits, quiet blanks, no intervening pulse and continuing isolation after the first exposure. Use a funded clock, bias and quench, separate charge storage, and enough downstream service for distinct new increments in either slot while preserving the first record. A silent cell holds its baseline separately from its decaying excess. A fired cell discharges excess to a sink, disarms and autonomously restores its **original** ready state at a fixed time between the two waits. Allow power for this local recovery at both sites, including storage of the baseline. No external reset, fresh draw or recovery of the other cell is triggered by a write. Delivery and measurement envelopes must settle as in the [registered tests](TESTS.md). Excess charge, losses and work remain separate from optical energy.

### Two delays, the same preparation

Take [#1943's supplied finite stock](https://github.com/amaybaum/incompleteness/blob/975901a2389eb92faf7431d8ea0ca90fd183a85c/verification/programmes/oi-qm/reconstruction/beam-splitter-914/MODEL.md#L48) including the quarter cuts in units of $L$ and their reflections. For an explicit conditional instance let each independently calibrated charge half-life equal $s$, with $l=2s$. One leakage rule retaining $2^{-w/s}$ at elapsed wait $w$ gives $1/2$ then $1/4$. Impose this timing relation only as a test case. All waits in the comparison remain symbolic. The supplied gap law has no atoms at the required cuts and $F_i(b)=b/(2L)$ there. The same ledger of gaps, linear transduction and independent settings still gives the earlier finite fresh tables, including local marking and projection. [L4](L4.md) limits extrapolation.

The previously silent site's contribution at either orientation has mass $1/4$ at $s$ and $1/8$ at $l$ per original clean block, by the fresh increments at $3L/2$ and $5L/4$. The original writer is disarmed throughout the short opportunity. It is ready and crosses again on the long one because its original gap was at most $L$. Thus the extra late writes at silent sites occur **alongside** the repeat. By contrast [independent fair exclusive routing](L6.md) delivers $2L$ to only one site, leaving the unaddressed cell without subthreshold drive. Retain the same initial gaps, recovery, timing and service, changing the incident local histories as required.

| Incident mechanism | Wait | Switch | Repeat only | Second silence | Second double |
|---|---|---:|---:|---:|---:|
| Balanced drives | $s$ | $1/2$ | $0$ | $1/2$ | $0$ |
| Exclusive addresses | $s$ | $1/2$ | $0$ | $1/2$ | $0$ |
| Balanced drives | $l$ | $0$ | $3/4$ | $0$ | $1/4$ |
| Exclusive addresses | $l$ | $1/2$ | $1/2$ | $0$ | $0$ |

These specify all 16 cells per table. First $00,11$ and unknown mass vanish in this instance. Split every column shown equally between first $10$ and first $01$, using the indicated side for repeats and its opposite for switches. With the supplied service the increment tables copy them. Under vacancy in the second slot there is no new edge or increment. Given first $01$, a working receiver 0 gains a new mark on a packet with probability $1/2$ at $s$ under both rules, then $1/4$ under balanced delivery and $1/2$ under independent routing at $l$. Given first $10$ the corresponding values are zero at $s$, then one versus $1/2$ at $l$. [L5](L5.md) removes automatic transfer to a working receiver.

At a fixed delay the four full-port pair controls make each first delivery write. The second full delivery writes exactly on the opposite addresses at $s$ and on every address at $l$. At a first vacancy the next balanced program has the fresh table. Under a second vacancy or two blanks the second slot is quiet. For isolated second probes after a balanced first packet the previous writer fails both doses at $s$. At $l$ it takes both doses under balanced delivery, whereas after a first exclusive address its gap was unselected, giving half response to $L$ and unit response to $2L$. The silent site takes $2L$ at both waits. Its $L$ responses conditional on the orientation are twice the corresponding $Y$ masses. These probes could already distinguish the laws. Agreement of the short balanced table is no claim of agreement on every control.

Hold writers disarmed through both waits instead. The late double becomes a switch and the late repeat becomes silence in the balanced case. The exclusive late table returns to its short values. Complete drainage of the silent excess removes balanced switches under holdoff. If a single retained half instead persists at both waits, [L6](L6.md) gives a matched ambiguity even with several local controls. Selective drainage requires a physical intervention with a sham and no hidden effect on bias, recovery or timing. These alternatives are different conditional laws tested intact, never a different fit per delay.

### The same check on timed bookings

Keep the leakage and recovery just specified and change only to each of [L2's public schedules](L2.md). In units of $L$ the previously silent gap is $11/8$ on $\sigma_a$ and $13/8$ on $\sigma_b$. It reaches the short $3/2$ cut on every $\sigma_a$ booking and on no $\sigma_b$ booking. Neither reaches the long $5/4$ cut. At $s$ the four first singletons therefore give four switches versus four silences. The one-arm totals are zero versus four. At $l$ both give four repeats and no other ending. The contrast requires counting every second opportunity, including silence. The short difference persists for $3/8\le r_s<5/8$ at both silent contacts. This example uses no randomness in dispatch. The conditional common mechanism predicts different fresh and subsequent behavior under a changed clock despite identical pooled inventory occupation during exchange.

## Limits of comparison

These are cross-program consequences of supplied physical rules. No data in [the ledger](LEDGER.md) identify a joint post-miss recovery law, a matched leakage constant, a half-life ratio or complete routing controls for this pair. Preserve $1-\rho$ outside a transferable class. Each particular cell there is bounded by its available row mass and all other known partial records. The count of silent sites that newly write can include two sites on a previously blank row. Detector dark activity, late pulses and downstream merging require their own evidence. A contribution to the local edge table cannot on its own establish capture, an address law, exclusive delivery of energy or a quantum distinction.
