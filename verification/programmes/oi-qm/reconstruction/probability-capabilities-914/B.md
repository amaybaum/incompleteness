# B · The joint signal blocks both scheduled probes

**Goal link (§A.47).** For [#914](https://github.com/amaybaum/incompleteness/issues/914) with [#1723](https://github.com/amaybaum/incompleteness/issues/1723), can an observer combine two fresh records in an action and still use each in later physical responses? [Frozen comparison, §3](PLAN.md) · [Controls](TESTS.md) · [Local proofs](B.lean)

**Conditional result.** Both records form and survive. With positive polarity the two marks together cause an action at cut 24. On that very start the action reaches both first receivers at 30 and both second receivers at 31. It prevents each scheduled probe arrival at 33, even when only that probe is active. The receiver pairs at 35 still give the correct answers. Reversing either probe seed leaves those answers unchanged on this start. The first failed link is already a missing solo opportunity.

This rules out the prescribed conjunction in the two calibrations. The opposite polarity allows both later services and loses the designated joint action. Competition between the probes and a necessary loss of access in general remain unestablished.

[H5 and H6](PLAN.md) motivate a common history without imposing one service budget. The [single recorder][single] has a prepared second input. The [mixed effect][mixed] and [prepared selector][selection] leave acquisition and reuse open. Here both writers remain in place for every solo and paired request. No alternative graph, relay or detector is substituted.

**Evidence.** The following support and return argument is analytical. The kernel checks the local equations on the stated inputs, including the distinction between a correct code and a causal response. It does not certify the spatial induction. All cases are deterministic, with no weights, fitted parameters or observed frequencies.

## One preparation, two writes

At cut $t$ read $(u_{t-1},u_t)$. The sum $S$ uses the six face neighbours at $t$. The new current is the centred residue modulo 65536 of $G(S)-u_{t-1}$ with $G(S)=\lfloor(S+1)/3\rfloor$. No wrap occurs below. In particular $G$ vanishes on $0,\pm1$ and gives $\pm1$ on $\pm2,\pm3$ respectively. An additional positive unit changes a step at fixed lag exactly when $S\bmod3=1$, a negative one when $S\bmod3=2$ (*additional_unit*, *lost_unit*). For [first differences][difference], identical lag and neighbour inputs force identical output. Trace each actual change back through neighbour steps or two-tick lags and check rounding at the receiving cell.

Use $H(j)=(-1)^{j/2}$ on even integers and zero on odd ones. Let $P(j)=H(j)$ for nonnegative $j$ and zero otherwise. Use these coordinates for the four [T2 stocks][stock]. Axial index $j=0$ gives the origin.

| Strip | Line site at $j$ | Normal $n$ | Sign $s$ | Active bit |
|---|---|---|---|---|
| Writer X | $(j,0,0)$ | $+y$ | $1$ | $w_X$ |
| Writer Z | $(13,6,j-21)$ | $-y$ | $b$ | $w_Z$ |
| Probe X | $(19,5,j-32)$ | $-y$ | $1$ | $a_X$ |
| Probe Z | $(j-19,1,6)$ | $+y$ | $b$ | $a_Z$ |

Use all four sign pairs $(f_1,f_2)$ separately at $b=+1$ and $b=-1$. On slices $-1,0$ the lines carry $sH(t-j)$ for $-100\le j\le100$. The seed at $2n$ from the origin carries $(2a-1)sH(t)$ with $a$ the strip's active bit. Writer targets at $j=9$, offset $3n$, carry $sfH(t)$ with $f=f_1,f_2$ respectively. Only missing targets have $f=0$. The remainder starts blank. All occupied slots have even $x+y+z+t$, preserved by the update. Reversal changes only the chosen seed within each polarity. This retains four 201-site lines, four seeds, both targets, blank space, phases, timing and every later residue. The reversed seeds differ at once and change their own growing rows from cut 1. No free late instruction or globally identical past is assumed.

**Support check.** Through 37 the non-line sites in the formulas below lie in $-19\le x\le36$, $-32\le z\le15$. Including neighbours, the four axial projections have magnitude at most 56. Even radius 38 to the older initial slice fits inside 100. The line ends and adjacent exterior see at most one unit there, preserving the free line phases and blank exterior.

In isolation use the [two-slice induction][write]. Until the contacts treated below the lines, seeds and targets keep their initial formulas. At offset $n$ the first row for $j\ge0$ is $asP(t-j-1)$. At offset $2n$ on a writer the trail for $j\ge9$ is
$$
K_j(t)=s q P(t-j-2),\qquad q=w\mathbf{1}_{f=-1}.
$$
For the probe row a correction below will be essential. The line and active seed add on the first reading. An opposite seed cancels. Each new first-row site reads the preceding unit and line with sign $s$. Behind the front its axial terms cancel, with the forward term at index zero cancelling one launch term. The backward site sees opposite phases. Thus the active precursor at index 8 first has pair $(0,s)$ at 9. At tick 10 the blank trail site 9 reads $s(1-f)$ on an active writer. The first target-dependent copy forms at 11. Each new marked trail site then reads $K_{j-1}=R_j=s$ at $j+1$, where $R$ denotes the first row. Later axial terms cancel, and at index 9 the forward trail cancels $R_9$. At index 8 the trail from 9 cancels $R_8$. At the target's forward neighbour the target and $K_{10}$ oppose when both live. The target itself sees at most $K_9$, changing its raw drive on a mark but never its rounded kick. The trail opposes the line on return to $R$. These checks also cover the isolated and reversed strips.

To combine strips, the two parallel pairs are separated by six in $x$ or $z$. Across perpendicular strips the line and first-row stocks of a writer stay at least three rows from the opposite ordinary rows. Seeds and targets lie more than two steps from other strips. Apart from the new responses described below, only row 2 and row 4 at equal $(x,z)$ can jointly feed a blank site across strips. This gives the writer crossing, two late crossings and the probe crossing at $(19,6)$ in the $(x,z)$ plane. The last requires probe indices 38, beyond the active fronts by 37. No earlier off-axis contact fills the four gaps.

**Freshness and hold.** At fixed other sign the full initial complement of either target is identical on both its starts. The index-13 holders $(13,2,0)$ and $(13,4,-8)$ are blank through 14. From 15 through 37 each has pair $sq(P(t-16),P(t-15))$. Nonblank means marked on valid active starts, independently of tick. At $(13,4,0)$ the advancing Z record has the same formula delayed eight ticks. The later contacts at $(19,2,0)$ and $(13,4,6)$ first hold the respective trail codes at 21 and 29. Thus one has passed the crossing before the joint response, the other advances after it. After birth all these cells have zero rounded kicks as checked below. The lines and other copies remain present.

## Joint action and its return

Write $x_m=q_X$, $z_m=q_Z$ and $o=\mathbf{1}_{b=+1}x_m z_m$. At $(13+i,3,l)$ denote the middle plane by $Y_{i,l}$. The crossing at $i=l=0$ is blank through 23. At tick 23 its four in-plane neighbours and lag are zero. The remaining two currents are $x_m,bz_m$.

| Marks X,Z | Sum for $b=+1$ | Sum for $b=-1$ | Bridge at 24, sides at 25, diagonal at 26 and next at 27 for $b=+1$ | Same outputs for $b=-1$ |
|---|---|---|---|---|
| 00 | 0 | 0 | 0 | 0 |
| 10 | 1 | 1 | 0 | 0 |
| 01 | 1 | −1 | 0 | 0 |
| 11 | 2 | 0 | 1 | 0 |

The bridge gives $o$. Each side $(1,0),(0,1)$ reads it plus the corresponding next trail unit. At $(1,1)$ only those sides contribute. At $(2,1)$ the diagonal and $(2,0)$ contribute, the latter from the X side and next X unit. Each first write has zero lag and requires both contributing units (*meeting*). There is no direct target contribution or preloaded answer. With the [L4 convention][lean] the first mixed departure occurs here at 24 for positive polarity. The four sums give residual contrast $-3$ and output contrast $+1$. Earlier copies depend on one sign each. Opposite polarity cancels at the crossing on every common live tick.

For $o=1$ start the middle-plane formula
$$
Y_{i,l}(t)=P(t-24-i-l),\qquad i,l\ge0.
$$
For $o=0$ this wave is absent. The following check extends through the [previously open return][open]. Later probe effects are accounted for separately.

* At a new interior site two preceding units agree. On each axis one preceding unit and the writer trail agree. Behind the edge each interior axial pair cancels. On an axis the extra forward neighbour in the other direction opposes the trail. At the origin the two outgoing neighbours cancel both trail terms, leaving the lag. Across either negative axis the adjacent wave unit opposes the continuing trail at the exterior site. Elsewhere a blank site in the plane sees at most a unit from the wave.
* Just below the X axis the two trail neighbours cancel and $R$ opposes $Y$. Below $l=1$ the adjacent X trail opposes $Y$, and farther away $Y$ acts alone until another strip intervenes. Above the Z axis and at $i=1$ the same statements follow with axes exchanged. Indeed the X and Z trail onsets on these axes are $15+i$ and $23+l$, so the phase difference between these checks is eight ticks. The forward Z neighbour is present even on the first return. At each crossing trail cell the raw sum at tick 24 changes from $-1$ without the bridge term to zero with it, leaving $G$ zero. Later live returns alternate signs.

This establishes the common writer and joint history across probe modes up to the late interactions. For example, the bridge can already act on each later trail via the adjacent middle-plane site at tick 30. Its unit cancels the raw first-row drive there. Neither trail is erased.

## Two requests on the same starts

Use local coordinates $(r,h,k)$ at each channel. In X these mean $(19+r,3+h,k)$ and in Z $(13+k,3-h,6+r)$. The writer trail lies at $h=-1,k=0$. The probe row $V_k$ lies at $r=0,h=1$, its line at $r=0,h=2$. The prescribed receivers are $U=(0,0,0)$ and $D=(0,0,1)$. Write $m$ for this channel's $q$, $a$ for its probe bit, $s$ for its sign. In both channels $j=32+k$ on the probe. Thus $V_{-1}$ first gives $sa$ at 32.

**No earlier wave.** When $o=0$, the probe row keeps $saP(t-33-k)$ for $k\ge-32$. The only new currents from this contact are
$$
smaP(t-34-r-k)\quad\text{at }(r,0,k),\qquad r,k\ge0.
$$
The first receiver reads $sm+sa$ at 33. The second reads the new first receiver and $V_1$ at 34. Every other input to these first writes, including the lag, is zero. On a marked active request removing either parent at either step kills the response. Along $k=2,3$ the preceding response and next probe unit likewise give the changes at 36 and 37. The same interior, edge and off-plane cancellations as above apply. The supporting rows now start at $21+r$ or $29+r$ for the writer and $33+k$ for the probe, again aligned modulo four. The negative edges also have supporting rows in place when marked. With either input absent a lone unit cannot start a wave. Each new triangle extends at most three steps, short of the other strips and of the other triangle. This proves the two separate active responses and their simultaneous continuation where applicable.

**Earlier wave present.** Now $m=s=1$ in both channels. Near each late contact the incoming middle-plane wave is $P(t-30-r-k)$ for $r\ge-6,k\ge0$. In particular $U,D$ first respond at 30,31 even with neither probe active. The line $H(t-32-k)$ opposes this wave at $r=0$ whenever both can feed the probe row. With $a=0$ the entire row stays blank. For $a=1$ the first possible joint drive involving the advancing probe is at tick 32. The unit at $V_{-1}$ and $U=-1$ cancel at $(0,0,-1)$. At $V_0$ the lag is zero and the line, incoming unit and $U$ yield
$$
G(1+1-1)=0=G(1+0-1).
$$
Thus the scheduled opportunity at 33 fails even for one active probe on the unchanged two-writer stock. The common line and wave also cancel at $V_1$ at tick 33. Neither scheduled front unit is present.

At tick 33 the sum at $U$ is $1+0-1=0$. The two $r$ neighbours cancel, $D=-1$, and the other in-plane neighbour is zero. The subtracted lag is $-1$. At tick 34 the sum at $D$ is also zero. Its two $r$ neighbours cancel, $U=1$ opposes the forward neighbour and both vertical currents vanish. Its lag is $-1$. Both scheduled answers are therefore $+1$ from the lag. Even removing $U$ from the latter sum leaves the same rounded result.

The complete comparison at these cuts is captured by
$$
V_0(33)=V_1(34)=sa(1-o),\qquad
U(34)=D(35)=s[o+(1-o)ma].
$$
Each displayed value has zero preceding slot. The kernel proves these equations and the activation and parent tests for the indicated inputs (*transfer*, *local_tests*, *incompatibility*). In particular the two-slot decoder at $D$ on a valid active request reads nonblank for a mark at either setting of the other sign. The decoder passes even where the causal test fails.

| Both writers active | Neither probe active | X only | Z only | Both active |
|---|---|---|---|---|
| $o=0$, either polarity | $(0,0)$ | $(x_m,0)$ | $(0,bz_m)$ | $(x_m,bz_m)$ |
| $o=1$, positive double | $(1,1)$ | $(1,1)$ | $(1,1)$ | $(1,1)$ |

Entries are the two $D$ currents at 35. In the first row each active probe has a front, including on an unmarked input. At cut 35 the neighbouring $V_1$ pair $(s,0)$ still carries the opportunity even when $D$ is blank. In the second row neither probe has its front and both $V_1$ pairs are blank. Each seed reversal holds the other activation bit fixed.

## A real delayed effect away from the requested response

It remains to check the feedback through 37 in the second row. Simply stopping the advancing probe at $k=-1$ fails. Take the **reference formula** with its active $V_k$ unchanged for $-32\le k<0$ and zero for $k\ge0$, with the original line and joint wave. This is a device for checking the recurrence. All actual deviations from it follow below, once per active probe.

Measure offsets from $C=(0,1,-1)$ in the local coordinates, writing $d,e,p$ for positive steps in $r,h,k$. Thus $p$ denotes the offset of $V_0$ and $p-e$ that of $U$. Outside this neighbourhood the earlier support checks still apply. Across the gap the line and wave cancel at each $V_k$ for $k\ge0$ once the wave arrives. Before then the lone line cannot write. At $-e$ the incoming $C$ and wave cancel when both live. At $p$ the remaining $C$ alone is subthreshold. The only failed reference equations are at $C$ for cuts 34 and 36, missing the forward axial term. The two copies of $C$ in the apparatus are 16 steps apart.

The table gives actual neighbour sums grouped by offset and the **changes in current relative to the reference formula**. To check a cut, include the preceding cut's changes in the six-neighbour sum, round, then subtract the slot two cuts back. Only neighbours of changes, lagged changes and the failed reference equations need checking.

| Cut | Offsets and actual sums | Changes |
|---|---|---|
| 34 | $0$ has $-2$ | $-1$ at $0$ |
| 35 | $e,p,\pm d$ have $-2$. At $-e,-p$ the sums are $-1,0$ | $-1$ at $e,p,\pm d$ |
| 36 | $0,e+p,-d-e$ have $-2$. At $p-d$ the sum is $-3$ | $-1$ at $e+p,p-d,-d-e$ |
| 36 | $2e,e-p,d-e,\pm d-p$ have zero. $2p,\pm2d,e\pm d,p+d,p-e$ have $-1$ | None |
| 37 | $p-e-d,2p-d$ have $-2$. At $e,p,-d,d$ the sums are $0,-1,-1,1$ | $-1$ at $p-e-d,2p-d$ and $+1$ at $e,p,\pm d$ |
| 37 | $e+p+d,2e+p,p-2d,-2d-e,-d-2e$ have zero. $e+p-d,e+2p,-e,-d-e-p$ have $-1$ | None |

In particular $C(34)=G(-2)-1=-2$. A ternary argument would fail. At 36 its lag is now $-2$, so $C(36)=1$ again. The front site has currents $0,-1,1$ at 33,35,37, with intervening zeros. Its late $-1$ changes the raw sum at $U$ to $-1$ at tick 35, still giving zero kick. Both receivers keep their earlier histories through 37. The two currents at offsets $p-d,-d-e$ at 36 do combine to change the pre-existing wave one writer step upstream of $U$ from $1$ to $0$ at 37 (*return_path* checks this local chain). That displaced effect, the changed line and side cells, and the late front survive in the ledger. None supplies the missing scheduled contact. The original targets, writer trails and upstream holders keep both slots as stated. The first unchecked continuation is cut 38.

## Controls and limits

* Removing a strip sets its own terms to zero. A retained target without its writer keeps its free orbit. With a probe absent the joint wave alone cannot write at its former row. Reversing a writer seed with its line present suppresses its first row and trail. A missing target suppresses only its trail on that writer. In either writer fault $o=0$ and the surviving channel follows the first row of the service table. With no marks both outputs remain blank even with both fronts. A reversed probe still pays for its line and seed. A fault, an absent request and an unmarked valid input can share a blank receiver. No validity or stale-record flag is produced.
* At fixed positive polarity, removing just the other mark by its target sign restores an active marked service. It changes the other trail and its descendants. The local sums identify the wave term responsible for losing the arrival. Reversing $b$ changes the Z line, target phase, writer seed and probe stock together. That comparison alone cannot isolate a bridge effect. Dropping the activation test would wrongly count the two earlier copies as fresh services.
* The histories above specify all currents through 37, with unlisted sites blank. Other sign carriers include the free targets, trails from index 9, and the actual joint and probe-dependent responses. The two retained holders together suffice for a mathematical reader throughout the tested hold. No further collector, independent clock, status report or recovery action is supplied. Extra cooperation, alternative encodings, later access and other preparations remain open. A general disruption claim would need to cover all such physical routes.

**Stop.** The first missing physical input is an independent origin for the coordinated two-slice stocks, including the target alternatives and relative phases. Within that extra preparation the update fixes each history. A stateful classical competitor with the same fields, memory, clocks, disturbance and parallel routes implements it exactly. No independent late measurement choice, operational mixture equivalence, optical interface or quantum exclusion follows. No common history with A is established. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved.

[single]: https://github.com/amaybaum/incompleteness/blob/bc89278350f34904b3d8b9de5974c6d723f82679/verification/programmes/oi-qm/reconstruction/native-recorder-914-20261213/RESULT.md#L7
[mixed]: https://github.com/amaybaum/incompleteness/blob/bc89278350f34904b3d8b9de5974c6d723f82679/verification/programmes/oi-qm/reconstruction/cumulative-access-1723/L4.md#L7
[selection]: https://github.com/amaybaum/incompleteness/blob/bc89278350f34904b3d8b9de5974c6d723f82679/verification/programmes/oi-qm/reconstruction/cumulative-access-1723/S5.md#L5
[difference]: https://github.com/amaybaum/incompleteness/blob/bc89278350f34904b3d8b9de5974c6d723f82679/verification/programmes/oi-qm/reconstruction/exterior-distinction-914-20261213/RESULT.md#L12
[stock]: https://github.com/amaybaum/incompleteness/blob/bc89278350f34904b3d8b9de5974c6d723f82679/verification/programmes/oi-qm/reconstruction/native-recorder-914-20261213/PLAN.md#L7
[write]: https://github.com/amaybaum/incompleteness/blob/bc89278350f34904b3d8b9de5974c6d723f82679/verification/programmes/oi-qm/reconstruction/native-recorder-914-20261213/RESULT.md#L48
[lean]: https://github.com/amaybaum/incompleteness/blob/bc89278350f34904b3d8b9de5974c6d723f82679/verification/programmes/oi-qm/reconstruction/cumulative-access-1723/L4.lean#L1
[open]: https://github.com/amaybaum/incompleteness/blob/bc89278350f34904b3d8b9de5974c6d723f82679/verification/programmes/oi-qm/reconstruction/native-recorder-914-20261213/RESULT.md#L137
