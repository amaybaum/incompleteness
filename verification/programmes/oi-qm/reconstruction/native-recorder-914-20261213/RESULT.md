# #914 · A retained mark drives a later contact on rounded Q

[Frozen plan](PLAN.md) · [Owner decision](https://github.com/amaybaum/incompleteness/issues/1913#issuecomment-7667962507) · [Authorization and freeze](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7667983598)

**Goal link (§A.47).** For #914, can a growing structure acquire and retain a distinction from an initially unknown oscillator? Can later matter use it, and what changes in the oscillator?

**Conditional relay at both delays for positive reader polarity.** The writer forms before contact. Only the negative target starts a second growing row. From cut 15 the two slots at $M$ distinguish the targets continuously. The later front physically reaches the holder at both polarities. Positive polarity writes the distinction into $B$ and then $D$. Negative polarity fails at use. The target keeps its free phase in every case.

Paired numbers give current slots for $f=+1,-1$ in that order. The proof also gives the older slots, all intervening cuts and the controls.

| Delay $E$ | Polarity $b$ | Precursor at 9 | $M$ at 15 and at $a$ | Held through $a=E+1$ | Arrival at $a$ | $B$ at $a+1$ | $D$ at $a+2$ | Relay |
|---|---|---|---|---|---|---|---|---|
| 22 | $+1$ | 1, 1 | 0, 1 | yes, 23 | 1, 1 | 0, 1 | 0, 1 | yes |
| 22 | $-1$ | 1, 1 | 0, 1 | yes, 23 | −1, −1 | 0, 0 | 0, 0 | fails use |
| 26 | $+1$ | 1, 1 | 0, 1 | yes, 27 | 1, 1 | 0, 1 | 0, 1 | yes |
| 26 | $-1$ | 1, 1 | 0, 1 | yes, 27 | −1, −1 | 0, 0 | 0, 0 | fails use |

**Evidence.** Exact hand derivation for the frozen stock through $T=a+4$. The [isolated trails][t2], [first crossing failures][cross], [prepared parallel bridges][univ] and [pair-flip transit and latch tests][meas] give no prior disposition of this delayed perpendicular read. The calculation needs a local phase identity and four updates after the encounter. It uses the existing record and access definitions on paper. There is no new kernel certification, simulation or sampling law.

## Complete histories on the tested stock

Write $H(m)=(-1)^{m/2}$ for even integers and zero for odd integers. Put $P(m)=H(m)$ for $m\ge0$ and zero earlier. A cut at $t$ takes consecutive entries $(u_{t-1},u_t)$. In the coordinates of the plan set $j=z+E$. The writer and reader have activation flags $w,r$, respectively. Both equal one on active starts. Zero reverses just the corresponding seed. Use $f=0$ only for the missing target. Define

$$
q=w\mathbf{1}_{f=-1},\qquad h=qr\mathbf{1}_{b=+1}.
$$

The following currents give the ledger from $t=-1$ through $T$ for both signs, both delays and every one-change control. Terms outside the displayed ranges vanish. The two lines use $|x|\le100$ and $|j|\le100$, respectively.

| Site | Current |
|---|---|
| $(x,0,0)$ | $H(t-x)$ |
| First seed $(0,2,0)$ | $(2w-1)H(t)$ |
| $R_x=(x,1,0)$, $x\ge0$ | $wP(t-x-1)$ |
| $O=(9,3,0)$ | $fH(t)$ |
| $K_x=(x,2,0)$, $x\ge9$ | $qP(t-x-2)$ |
| $(13,5,z)$ | $bH(t-j)$ |
| Second seed $(13,3,-E)$ | $(2r-1)bH(t)$ |
| $V_z=(13,4,z)$, $j\ge0$ | $rbP(t-j-1)$ |
| $Y_{i,l}=(13+i,3,l)$, $i,l\ge0$ | $hP(t-a-1-i-l)$ |

Here $M=K_{13}$, $B=Y_{0,0}$ and $D=Y_{0,1}$. Site names also denote currents when evaluated at a tick. All other sites stay zero through $T$.

For the growing rows, contacts, seeds and their nearest neighbours the axial projections satisfy $|x|,|z+E|\le31$. The backward radii to slices $0,-1$ are at most $31,32$, respectively, so the largest required index magnitude is at most 63. The finite line ends themselves see at most one axial unit, with no trail nearby. They keep their free orbits, and the next exterior sites stay blank. The starts of both lines, the seeds and $O$ have the same occupied parity $x+y+z+t$ even. The other parity stays zero by induction.

The update is $u_{t+1}=\rho(G(\sum_{\sim}u_t)-u_{t-1})$ on six face neighbours, with $G(s)=\lfloor(1+s)/3\rfloor$. It vanishes on $0,\pm1$ and gives $\pm1$ on $\pm2$. Every update below gives a ternary current, so centered reduction $\rho$ modulo 65536 changes nothing. We check joint neighbours directly, including those outside the two strips. The [confinement argument][confine] needs its boundary hypothesis at every step.

## Formation and write

**Source checks.** The prescribed W2 signs reduce to $bH(t-j)$ since the exponents differ by $2j$. In either orientation the axial neighbours cancel inside the line. A lone unit on the adjacent row has zero rounded effect on the line. At tick zero the intermediate site reads twice the common sign of the line and seed. With opposite seed they cancel at every tick and there is no row. These are the [two seed controls][dark].

For the active sign, successive front sites at index $j\ge1$ read the previous front and line, both equal to the launch sign at tick $j$. Behind the front the two axial terms cancel. At index zero after launch the forward term cancels one of the line and seed terms. At index $-1$ the front origin and line cancel whenever both are live. The seed sees at most one unit. On its row the site one step ahead of the seed sees the seed and the new row in opposite phases once both contribute. The site one step behind sees only the seed. All remaining blank sites see at most one unit. This recovers [T2][t2] and the free K1 orbit for either polarity, including the solo histories.

**Combined support before the read.** In the writer plane $z=0$, the additional oscillator can first combine with the first row only at $K_9$. The reader line at $y=5$ is at least three rows from $y\le2$ and at least six steps from $O$. Its row at $y=4$ is five steps from $O$ at closest. The reader seed is at least $E$ steps from the writer plane. The first seed is at least 13 steps from the reader plane $x=13$. Apart from their own source contacts, the only possible pair within two steps across the two growing strips is $M,V_0$, with unique common neighbour $B$. Before $V_0$ arrives even this pair is incomplete. Outside either plane a site has at most one neighbour from that plane. These distances exclude any further mixed drive until the encounter.

With the writer active, $R_8$ is blank through 8 and has pair $(0,1)$ at 9 independently of $f$. Its current and the line at $x=9$ produce $R_9(10)=1$. This is a physical response in the next cell. No separate body registers a readiness flag. The target and both settings already exist in the initial state. The resulting lead time gives neither a herald before choice nor a source of independently timed launches.

With the writer active, at tick 10 the previously blank $K_9$ reads $R_9(10)+O(10)=1-f$. For $f=+1$ the two contributions continue to cancel on every live tick. A missing target leaves only a unit and an inactive writer leaves at most the target. For $f=-1$, $K_9(11)=1$. To verify the whole second row in this case, use the following induction.

* At $x>9$ the first write reads $K_{x-1}=R_x=1$ at tick $x+1$ with zero older slot. Earlier there is at most one drive. Thereafter the axial neighbours cancel on each reading tick, leaving at most $R_x$.
* At $x=9$ after birth, $K_{10}$ cancels $R_9$ on subsequent live readings, leaving $O$ alone. At $x=8$, $K_9$ cancels $R_8$ when both are live. Earlier $R_8$ alone cannot write.
* Wherever the new $K_x$ contributes to $R_x$, the latter is already behind its front. The axial terms cancel and $K_x=-H(t-x)$ cancels the line. Thus $R_x$ keeps its solo history. $O$ sees only $K_9$. Beside $O$, the two possible extra sites on row 3 see $O$ alone at $x=8$, and $O+K_{10}$ at $x=10$, opposite once both contribute. Elsewhere above the new row there is at most one unit. The cross-strip exception $B$ is treated below.

This also checks that no earlier off-axis response feeds the write. In particular $M$ first reads $K_{12}=1$ and $R_{13}=1$ at tick 14 on the marked branch. Its first nonzero cut is 15.

## Continuous holding

From cut 15 through $a$, $M$ has pair $q(P(t-16),P(t-15))$. One of the two entries has magnitude one exactly when $f=-1$ on active starts. This support decoder needs no tick or reader sign. The current alone vanishes on every even tick. At each reading from 15 until the encounter the two axial terms at $M$ sum to zero, including the two zeros at 15. The sole remaining drive is $R_{13}$, common to the targets and rounded to zero. Hence $M(t+1)=-M(t-1)$ with no renewed target-dependent kick. The actual neighbourhood still contains the line-fed row and other copies. Unassisted operation after changing that environment is untested.

For [M1, M2, M3 and NoPrior][record], the input is the initial current at $O$. At time zero both signs occur with exactly the same entire complement and the same blank holder. Every initial holder fibre contains both signs. Acquisition holds at 15 and the same holder retains continuously for $w_{\rm hold}=8$ or $12$ through the respective read, including the one-step test. These conclusions survive pooling the two reader signs at each fixed delay. The windows are lower bounds on duration.

## Mediated use

On the active starts $V_0$ first has pair $(0,b)$ at $a$. At both delays $M(a)=q$. The four in-plane neighbours of $B$ on row 3 have both slots blank. The older slot of $B$ is zero. Thus

$$
B(a+1)=G(q+b)=h.
$$

For $b=-1$ the marked branch cancels exactly and the unmarked branch is subthreshold. The opposite phases of $M,V_0$ on the marked branch persist throughout the window. With an inactive reader there is only $M$ and with $q=0$ at most the reader. In each silent case row 3 gains no new site.

For the next update $D$ has stayed blank through $a+1$. Its lower parent $(13,2,1)$ has seen at most $M$ alone and stays zero. The two $x$ neighbours and the forward $z$ neighbour are still blank. $V_1(a+1)=b$ comes from $V_0(a)$ and its own line, with zero older slot and no other input. These five parents agree across $f$, including all their older slots. The sixth parent is $B$. The subtracted $D(a)$ is zero, so

$$
D(a+2)=G(h+b)=h.
$$

At positive polarity only $M$ varies among the inputs to the first update and only $B$ among the inputs to the second. Each change toggles the rounded result. The prior holder recurrence excludes replay by the writer. Even the direct two-step route from $M$ through the lower parent of $D$ fails at its first step. The probe carries no target distinction before contact.

For the fixed reader $F=(B,D)$ the earlier state at $a$ is two blank pairs. At $a+2$ it is $((h,0),(0,h))$. Hence the [D2 access conditions][access] hold with $k=2$ at positive polarity. The earlier reader is ignorant, the later one decodes both signs, and its full state factors through the earlier holder and reader. The earlier joint fibres at fixed polarity are singletons. The parent calculation supplies the causal evidence. At negative polarity screening holds trivially but no target is decoded by $F$ anywhere in the tested window. The positive chain stops there for those two pairs.

Pooling polarities at fixed delay fails both later decoding and screening. A blank output admits both signs. On the common earlier fibre with $M=(0,1)$ and blank $F$, the two polarities give different full outputs. No common success over both polarities follows.

## Returns and disturbance through the last cut

It remains to check the feedback in the sole responding case $h=1$. The following are all the new row-3 currents at $t=a+d$, indexed by $(i,l)$. Each reading uses the preceding two slices.

| $d$ | $+1$ | $-1$ |
|---|---|---|
| 1 | $(0,0)$ | none |
| 2 | $(1,0),(0,1)$ | none |
| 3 | $(2,0),(1,1),(0,2)$ | $(0,0)$ |
| 4 | $(3,0),(2,1),(1,2),(0,3)$ | $(1,0),(0,1)$ |

At each advancing end the preceding unit and the next supporting unit from $K$ or $V$ add to two. Each interior site on the new diagonal reads two preceding units. On the third update the two returns from $(1,0),(0,1)$ cancel the two negative parents of $B$. The older slot then gives $-1$. On the fourth update each of $(1,0),(0,1)$ reads two forward units, $B=-1$ and its negative support, again leaving the negative older-slot contribution. Across either negative axis the neighbour of $B$ sees its opposite supporting unit whenever $B$ contributes. All other exterior row-3 sites touched by the new pattern see at most one unit.

Check every off-plane site reached from a new current at $d=1,2,3$.

* Below $Y_{i,0}$ the two $K$ neighbours cancel and $R_{13+i}$ is opposite to $Y_{i,0}$. Below $Y_{i,1}$ the sole other possible drive is $K_{13+i}$, again opposite. For $l\ge2$ the new current acts alone below.
* Above $Y_{0,l}$ the two $V$ neighbours cancel and the reader line is opposite to $Y_{0,l}$. Above $Y_{1,l}$ the other drive $V_l$ is opposite. For $i\ge2$ the new current acts alone above.

The signs follow from $H(m+2)=-H(m)$ and $a-15\in\{8,12\}$. Both axial neighbours exist on the indicated readings, including the leading unit of $V$ one step beyond its contact. Thus every affected kick back into either strip is zero. This closes the induction without assuming superposition at the crossing.

**Matched histories.** For each sign, $O$ has the free pair $f(H(t-1),H(t))$ at every cut, including with the first seed inactive. It survives with no phase shift. Against the inactive reader, $M$ also has identical pairs throughout. Compared with the solo reader, its prepared line, seed and growing row suffer no phase change. The new triangle is a real change in the initially blank output and side cells. Both $B$ and $D$ retain nonblank pairs from their respective births through $T$ when $h=1$.

The raw sums do change. On the marked branch $O$ receives $K_9$ alone. For $h=1$, at each of $M,V_0$ the sum without the bridge contribution would be $-1$ at $a+1$ and $+1$ at $a+3$. The responding bridge makes both sums zero. Inactivation of the writer preserves the target's zero rounded kick without a write. Reversing reader polarity preserves even the target's raw drive while silencing the output. These controls separate the target trajectory from successful transfer. None reproduces the responding bridge kick and full contact while removing the record. Attribution of any contact cost specifically to information remains open.

## Controls, opportunities and access

The ledger retains the following comparisons separately for each $E,b$. A dash denotes a missing event. The solo rows give the corresponding component histories with other components absent.

| Preparation | $R_8$ at 9 | $O$ | $M$ from 15 | $V_0$ first arrival | New row-3 response |
|---|---|---|---|---|---|
| Active, $f=+1$ | 1 | free | blank | $b$ at $a$ | — |
| Active, $f=-1$ | 1 | free | marked | $b$ at $a$ | triangle only for $b=+1$ |
| First seed inactive, either $f$ | — | free | blank | $b$ at $a$ | — |
| Second seed inactive, either $f$ | 1 | free | marked only for $f=-1$ | — | — |
| Missing target | 1 | absent | blank | $b$ at $a$ | — |
| Writer alone, active or inactive | 1 or — | absent | blank | — | — |
| Reader alone, active or inactive | — | absent | blank | $b$ at $a$ or — | — |
| Target alone | — | free | blank | — | — |

**Local opportunity.** A blank $B,D$ alone gives no evidence that a probe came. The same silence occurs with an inactive reader, missing target or inactive writer. But on active starts the edge at $V_0$ physically gates the encounter even on silence. $V_1$ contributes sign $b$ to $D$ and still has pair $(b,0)$ at $a+2$. Thus another local structure actually carries opportunity and polarity. With a trusted writer and present target, silence alongside $(1,0)$ at that cut identifies $f=+1$. Alongside $(-1,0)$ it leaves both signs possible. Even the arriving probe cannot certify the writer or target. No separate status, refusal, decoded report or independent clock is produced in the tested output.

At 23 the longer-delay probe has yet to arrive. At 27 the shorter-delay probe arrived four ticks earlier and $V_0$ again has the same pair $(0,b)$ as at onset. The advancing edge distinguishes these events. At 27, $V_1$ has pair $(-b,0)$ for the earlier arrival and is blank for the later one. The local coincidence occurs dynamically. Comparing the two scheduled windows still uses the analyst's alignment. There is no early arrival on either active preparation, no arrival with the second seed inactive, and no assigned procedure for recovering a missed opportunity.

**All holders on these runs.** At fixed active $E,b$ the exact two-slot difference set at a cut $0\le t\le T$ consists of

* $O$,
* $K_x$ for $9\le x\le t-2$,
* for $b=+1$ only, $Y_{i,l}$ with $i,l\ge0$ and $i+l\le t-a-1$.

Consequently any collection of local pairs distinguishes the two runs exactly when it includes a listed site. For a collection of histories use the same test at each included cut and take the union. All outside values and their timing agree. Combining them cannot reveal $f$. This statement concerns mathematical availability. Bringing records together still requires a physical route.

The first new copy outside the target is already at $K_9$ at 11. $M$ itself neighbours $B$ from the outset and holds the sign from 15. A restriction to the output misses these possible cooperating holders. Actual aggregation occurs at $B$, along the lateral branch $Y_{1,0}$ as well as $D$ at $a+2$, and at $Y_{1,1}$ from both branches at $a+3$. A shortest return from the first bridge response to $O$ would take four further steps and is already suppressed at $x=12$. The first unchecked update is $a+5$, including the route from $D(a+4)$ back to $B$. There is no general access bound for other stock, continuations or readers.

**Cost and scope.** With the stated margins each active start supplies two 201-site lines, one occupied slot per site, two seeds, the object, their signs, relative locations and phases, and empty surrounding volume. Inactive starts still pay for both lines and both seeds. The polarity change reverses the second line and seed together. At $T$ each active front leaves $T$ occupied pairs on its growing row. The marked row adds $T-10$ and the responding triangle adds ten. The longer delay uses four more ticks and four more sites on each growing row that is present. There is no reset, debris clearance or independent source of synchronization. These are deterministic cases. They supply no weights, basin, typicality or production law.

## Operational ceiling

The first missing ingredient for a path comparison is a pair of alternatives of one incident system. Reversing an oscillator or the whole probe supplies no such split. There are no one-arm records, controllable relative path phase, coherent recombination, both-open baseline fringe, exclusive retained port events or later independent marker choice. The [matched sham][sham] comparison of readable marking with equal recoil or ordinary phase noise is unevaluated.

The ideal balanced tag would give $P(s,m\mid\phi)=(1+sm\cos\phi)/4$ and opposite conditional fringes summing to the same earlier port marginal $1/2$ under late choice. Here there is no such joint event law. [Late sorting][sorting], undoing a contact and reading complementary records are different operations. The target, row copies and side responses survive as specified above. Selecting bright outputs or binning signs establishes no erasure.

The [parity-oblivious retrieval test][parity] also lacks four physically sourced uniform labels and two independent path and phase queries. Preparation and timing are carried by the stock itself. No uniform query independent of both label and entire prior response state including shared randomness, or parity-mixture equality under every available continuation and shared record, is established. A missing, invalid or multiple answer would count as wrong. The restricted preparation-noncontextual ceiling $3/4$ and ideal qubit value $(1+1/\sqrt2)/2$ remain benchmarks. There is no score here. A stateful classical system with the same stock, memory, timing and disturbance, including contextual encoding, remains admissible even in a comparison exceeding the restricted bound.

**Disposition for #914.** The arranged dynamics supplies formation, persistent local recording and polarity-dependent physical use. Independent readiness before choice, preparation, control, usable reporting and quantum-specific behaviour remain unresolved. The two successful delays establish no polarity robustness. The mediation argument uses local parent comparisons specific to this contact. No new general lemma warrants a Lean follow-up here. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. Stage 1, Node 3, Q2R and the other stops stand. No physical premise, mass, energy or gravity identification follows.

[dark]: https://github.com/amaybaum/incompleteness/blob/f67ec41287fa365790a94d6fb3ae8427a74720fd/verification/programmes/substratum/structures-1597-1461-20261205/S1S2-RESULT.md#L75-L84
[t2]: https://github.com/amaybaum/incompleteness/blob/f67ec41287fa365790a94d6fb3ae8427a74720fd/verification/programmes/substratum/structures-1597-1461-20261205/S1S2-RESULT.md#L110-L171
[cross]: https://github.com/amaybaum/incompleteness/blob/f67ec41287fa365790a94d6fb3ae8427a74720fd/verification/programmes/substratum/structures-1597-1461-20261205/S1S2-RESULT.md#L182-L204
[univ]: https://github.com/amaybaum/incompleteness/blob/f67ec41287fa365790a94d6fb3ae8427a74720fd/verification/programmes/oi-qm/reconstruction/univ-1-20261119/RESULT.md#L292-L297
[meas]: https://github.com/amaybaum/incompleteness/blob/f67ec41287fa365790a94d6fb3ae8427a74720fd/verification/programmes/oi-qm/reconstruction/meas-q-20261120/RESULT.md#L344-L410
[confine]: https://github.com/amaybaum/incompleteness/blob/f67ec41287fa365790a94d6fb3ae8427a74720fd/verification/programmes/oi-qm/reconstruction/meas-q-20261120/RESULT.md#L213-L281
[record]: https://github.com/amaybaum/incompleteness/blob/f67ec41287fa365790a94d6fb3ae8427a74720fd/verification/programmes/oi-qm/reconstruction/meas-rec-914-20261206/RESULT.md#L38-L49
[access]: https://github.com/amaybaum/incompleteness/blob/f67ec41287fa365790a94d6fb3ae8427a74720fd/verification/programmes/oi-qm/reconstruction/meas-move-914-20261207/RESULT.md#L21-L34
[sham]: https://github.com/amaybaum/incompleteness/blob/f67ec41287fa365790a94d6fb3ae8427a74720fd/verification/programmes/oi-qm/reconstruction/native-preparation-quantum-behaviour-914-20261202/2-WHICH-PATH-RESULT.md#L21-L31
[sorting]: https://github.com/amaybaum/incompleteness/blob/f67ec41287fa365790a94d6fb3ae8427a74720fd/verification/programmes/oi-qm/reconstruction/native-preparation-quantum-behaviour-914-20261202/4-ERASURE-RESULT.md#L3-L34
[parity]: https://github.com/amaybaum/incompleteness/blob/f67ec41287fa365790a94d6fb3ae8427a74720fd/verification/programmes/oi-qm/reconstruction/native-preparation-quantum-behaviour-914-20261202/5-CONTEXTUALITY-RESULT.md#L3-L40
