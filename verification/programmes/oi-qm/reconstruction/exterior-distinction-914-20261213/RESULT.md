# #914 · When a distinction first reaches other matter

[Plan](PLAN.md) · [Plan review](PLAN-REVIEW.md) · [Authority](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7673679949) · [Common start](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7673697772)

**Goal link ([§A.47][goal]).** Ordinary matter can make observations. Which distinctions can escape to another physical system under this proposed common dynamics? Separate a restriction on every exterior reading of a given interaction from a restriction that would survive changing that interaction.

**Result.** With the missing drive in [#1926][stock], the positive target and vacancy remain different at the target and agree everywhere else forever. A single prepared value three edges away, leaving the drive missing, permits a mark at cut 2 and a response to it at cut 3. Both times attain lower bounds. The rounded update decides which surroundings work. Different successful preparations can even leave the same individual holder ambiguous.

## 1. Question and admission

The [earlier comparison][loss] concerned four sites through cut 5. [W2][w2] and its contact analysis concern stated product orbits. [Other holders][other] were identified for a different apparatus. The kernel theorem on [failure of autonomy][auto] ranges over ready states and inputs. [Exact decoding][rec] and [delayed access][move] constrain which records suffice, and the [controlled quotient][ctrl] requires closure under a supplied menu. None of these settles the first changed site for this pair on arbitrary common backgrounds. Admission at 14:04:02 UTC on 13 December 2026, from a 14:03:31 start, retained the local threshold question and the single permitted test. Section 3 reuses existing results.

On the infinite cubic lattice let $O=(0,1,0)$ have initial pair $(a,0)$ at ticks $(-1,0)$. Compare $a=1$ and $a=0$. Opposite sign $a=-1$ is a control. The label is the initial condition, even if later contact changes the target. For the previous sign question a positive sign warrants “no” and vacancy allows no sign assertion. Distinguishing two starts here supplies no assertion protocol.

Match the complete initial complement of $O$ in each comparison. This includes other observers, earlier records, controllers, clocks, random seeds, memory and all auxiliaries. No distribution is needed. Use the same [update][rule] everywhere, with [centred convention][centred] $q=65536$ and $\rho$ taking values in $[-32768,32767]$. A cut holds the previous and current values.

$$
u_{t+1}(x)=\rho\left(G\left(\sum_{z\sim x}u_t(z)\right)-u_{t-1}(x)\right),
\qquad G(s)=\left\lfloor(s+1)/3\right\rfloor .
$$

## 2. A test from the vacancy trajectory alone

Write $u$ for vacancy and $y_t=u_t(O)$. At every odd $t\ge1$ form

$$
e_t=(-1)^{(t+1)/2},\qquad
\delta_t=\rho(y_t+e_t)-y_t,\qquad
s_t(x)=y_t+\sum_{z\sim x,\ z\ne O}u_t(z)\quad (x\sim O).
$$

Flag a neighbour $x$ at this reading tick exactly under one of the following conditions.

* $\delta_t=1$ and $s_t(x)\equiv1\pmod3$.
* $\delta_t=-1$ and $s_t(x)\equiv2\pmod3$.
* The unit step wraps at $32767$ upward or $-32768$ downward. Every neighbour is flagged.

**First-difference criterion.** The entire histories of two-slot values outside $O$ agree through cut $H\ge0$ if and only if there is no flag at any such $t<H$. At the least flagged $t$ the first changed sites are exactly the flagged neighbours, at cut $t+1$. Without a first flag the exterior agrees for all time. Ignore flags following a separation.

**Proof.** While the exterior agrees, both inputs to the update at $O$ have the same neighbour sum. The difference modulo $q$ there starts at $1,0$ and satisfies $D_{t+1}=-D_{t-1}$. It vanishes at even ticks and has the displayed sign at odd ticks. Only the current slot at $O$ enters a neighbour's sum. Each neighbour subtracts its own common lag. Other exterior updates have all inputs equal.

The possible change before final reduction at a neighbour is $G(s+\delta)-G(s)$. Its absolute value is at most $\lceil|\delta|/3\rceil<q$, so a nonzero change cannot vanish after reduction, even if the common lag makes an output wrap. Ordinary steps cross exactly the stated residues. At input wrap $|\delta|=65535$, giving an absolute change of $21845$ for every sum. Thus up to the first flag every exterior pair stays equal by induction. At that flag precisely the listed currents differ. This proves both directions, including cuts 0 and 1.

Every adaptive reaction, repeated encounter, feedback path, cooperating reader or compressed return implemented by the matched matter is included. Before the first difference no function of any exterior history can distinguish the starts. This bound even grants an analyst more records than a physical reader might collect. The first difference supplies no such collection. A new common preparation requires the test anew. Occupying the target, inserting a correlated prior copy or rewriting the dynamics changes the comparison.

## 3. What waiting achieves on the original stock

Use exactly the [two slices][stock] on the finite wire $w_t(x)=u_t(x,0,0)$, $|x|\le10$. On $x\equiv t\bmod2$ take $c_{x\bmod2}(-1)^{(x+t)/2}$ with $(c_0,c_1)=(-1,1)$, zero elsewhere, except $w_{-1}(1)=0$. Apart from $O$ the rest starts blank.

For both $a=1,0$ the [contact equations and table][table] have $o=-a$, $C=1$, $L=R=D=0$, $T=a$, $A=B=0$ and no transverse exception. In that notation $\ell=-1$, the tick-3 value at the gap is zero, and $W=-1$. Thus the centre, the gap, the flanks and $O$ return on slices $(3,4)$ to their values at $(-1,0)$. In detail, the gap stays blank, the centre follows its W2 phase, the flanks stay blank, and $O$ runs $(a,0,-a,0,a,0)$ from tick $-1$ through 4.

For completeness, the free W2 phases cancel on the unmodified interior. Removing one unit can leave one uncancelled unit at $x=2$. At $x=0$ the remaining axial unit and the target either cancel or leave a single unit. At the left flank the two potentially active inputs likewise cancel or leave one, and at the right flank the wire drive is absent. The ends and their exterior see at most one unmatched axial unit. The other off-wire sites each see at most one active unit, with the two flanks already covered. All these sums have zero rounded drive. The transverse and end checks of [#1926][side] therefore complete the same four-tick return everywhere. Determinism repeats the whole interval. The paired exteriors agree at every intermediate cut as well.

No amount of waiting or processing these exterior histories recovers this bit. Restoring the [clean drive][drive] changes the apparatus and yields the known flank and outward differences at 2 and 3. The [old-negative control][side] can emit into the transverse sites already at 2. Restricting the test to the two rows would discard possible distinctions.

## 4. How soon can changing the surroundings help?

Let $d\ge1$ be the nearest distance from $O$ where a common initial pair differs from the missing-drive stock. For unchanged stock use section 3. A changed current can advance at most one edge per tick, and an older-slot change first needs a lag update. Thus at a candidate odd reading tick the current of $O$ can have changed from its stock trajectory only for $t\ge d$, and a neighbour's **own** state only for $t\ge d-1$. But the flag also reads the neighbour's **other parents**, which can be at distance two. Their currents can change already at $t=d-2$.

Consequently put
$$
b(d)=\min\{t\ge1:\ t\text{ odd and } t\ge d-2\}.
$$
The first exterior emission is no earlier than $b(d)+1$. At distance $r\ge1$ a difference cannot arrive before $b(d)+r$, since after first emission it must still travel at least $r-1$ edges. Equivalently a path to that shell must first cross to distance one. These bounds include $d=1,2,3$, all allowing cut 2. For changes exclusively to older slots replace $d$ by $d+1$ in the bounds. This follows by comparing each start to its own unchanged reference through the backward cones. There is no earlier spontaneous emission on this reference. On a different reference one must also allow any earlier flag of the reference itself. Actual emission still requires the residue or wrap test. No general sharpness is asserted beyond the case below.

## 5. One distance-three family, over the whole alphabet

Along the positive $y$ axis beyond $O$ put $J,K,P$ at coordinates $2,3,4$ respectively. Replace only the blank pair at $P$ by $(\lambda,\mu)$. The origin of this pair, its placement and timing are supplied. For the primary pair continue to leave the wire drive missing. Define

$$
v=G(\mu),\quad k=G(\rho(-\lambda)),\quad j_a=G(v-a),
\qquad D=2v-\mu+4G(2v).
$$

The currents needed through the two responses are

| Site | $-1$ | $0$ | $1$ | $2$ | $3$ |
|---|---|---|---|---|---|
| $O$ | $a$ | 0 | $-a$ | 0 | $a+G(1+2G(1-a)+j_a)$ |
| $J$ | 0 | 0 | 0 | $j_a$ | $G(k)$ |
| $K$ | 0 | 0 | $v$ | $k$ | $G(D+j_a)-v$ |

**Parents of the first mark.** At 1 the six neighbours of $P$ each carry $v$, and $P$ carries $\rho(-\lambda)$. The four lateral neighbours of $J$ and the four of $K$ are blank at 1. The other input at $J$ is $O$ with $-a$. The lag subtracted at $J$ is zero. Thus only the input from $O$ can distinguish the two causes at $J$. No exterior site has distinguished them through 1. Among the other neighbours of $O$, the missing-drive wire centre and both flanks retain the values of section 3 at 2, as do the two remaining transverse neighbours. Thus $J$ alone can be first at 2 for this pair.

**Parents of the second response.** At 2 the four lateral neighbours of $J$ still have zero currents. Their inputs at 1 are blank, including the corresponding flanks or transverse sites beside $O$. Hence $J$ retains its mark in its older slot at 3. Each lateral neighbour of $K$ sees $K$ and a lateral neighbour of $P$ at 1, each with $v$, and otherwise zero. The four give $G(2v)$ each at 2. The axial parent $P$ gives $G(6v)-\mu=2v-\mu$. These five parents match across inputs, including both slots. So do the reader's own pair $(v,k)$ and its lag subtraction $v$. There is no bypass to $K$ at 3. As in the [prior mediation check][use], a nonzero output difference must actually pass through the changed $J$ input.

The formula for $O$ uses the wire centre $1+G(1-a)$, left flank $G(1-a)$, right flank zero, two blank transverse neighbours and $j_a$ at 2. It measures the change against the free current $a$ at 3. Centring at $P$ at 1 matters even when $\lambda=-32768$. No other displayed updated value needs reduction. Indeed $|v|,|k|\le10923$, $|j_a|\le3641$, $|2v-\mu|\le10924$, $|G(2v)|\le7282$ and $|G(D+j_a)-v|<25500$.

**Decision over every pair.** Emission at $J$ occurs exactly when $v=3m+2$ for some integer $m$. Then $j_1=m$, $j_0=j_{-1}=m+1$. Write $\mu=3v+s$, $s\in\{-1,0,1\}$. Since $G(2v)=2m+1$, one has $D+j_1=6m+2-s$. The increase by one for vacancy changes the rounded output precisely at residue 1, hence precisely for $s=1$. With any admissible $\lambda$ the two successive effects therefore occur exactly when

$$
\boxed{\mu=9m+7\text{ in the centred alphabet}.}
$$

This is an integer condition on the initial representative. At success, $K$ has current $-m-2$ for positive and $-m-1$ for vacancy at 3. The opposite sign agrees with vacancy at these two readers. More generally $j_{-1}$ differs from $j_0$ exactly for $v\equiv1\pmod3$, a different test.

## 6. What the next site can use

**An attained case.** Take $(\lambda,\mu)=(0,-2)$, so $m=-1$. At cut 2, $J$ has $(0,-1)$ for positive and $(0,0)$ for vacancy. At 3 it has $(-1,0)$ and $(0,0)$ respectively. The reader $K$ has $(-1,0)$ on both starts at 2 and $(0,-1)$ versus $(0,0)$ at 3. The five shared parents of its update contribute $-4$. The last parent changes the input from $-4$ to $-5$, changing $G$ from $-1$ to $-2$ before the common lag adjustment. This attains section 4 at both distances.

The blank intervention $(0,0)$ recovers section 3. With $(0,-2)$ the opposite sign gives the vacant readings at $J,K$ through 3, although the left flank distinguishes it at 2. The primary two targets follow free evolution through 3. The opposite sign departs at 3, giving 0 instead of $-1$, as it already does on the unmodified missing-drive stock. For other parameters the table gives the signed departure at 3. Earlier target currents are free in all cases. No disturbance law for a complementary property follows.

**Fixed successful preparation.** On the two starts, initially neither the holder nor even the complement of $O$ knows $a$. At cuts 2 and 3 the same physical site $J$ distinguishes $a$ by its current and then its lag. These are [M1, M2 with window one, and M3][rec]. At cut 2 $K$ lacks the bit. Its full pair at 3 is a function of $K,J$ at 2 by the table with fixed $D$. This gives [delayed access][move] with delay one for a class including that local reader. The parent check supplies causal use beyond abstract screening. This is [one acquisition][once]. It requires no reset or permanent survival of the target.

**Unknown preparation.** Pooling all interventions includes the blank pair and precludes a uniform exact decoder even from entire exterior histories. Screening can also fail on this pool. At $a=1,\lambda=0$, both $\mu=-3,-2$ give $v=-1$ and identical $K,J$ at cut 2, but $K$ gives 0 and $-1$ respectively at 3.

Even pooling only successful interventions matters. At fixed $\lambda$ compare adjacent admissible indices, for example $m=-1,0$.

* At $J$, positive at $m+1$ and vacancy at $m$ agree through 3. At $K$, positive at $m$ and vacancy at $m+1$ have the same cut-3 pair. A single cut-3 holder of either kind fails the pooled test.
* At cut 2 the reader still has $v$ and hence $m$ in this family. With $j_a$ this suffices for screening. Keeping $v$ until the new response would allow decoding from the reader history. That extra memory is not in its cut-3 pair.
* The lag at $J$ plus the current at $K$ at cut 3 is $-2$ for positive and 0 for vacancy, independently of $m,\lambda$. This is a joint mathematical decoder. A shared reader or a physical route combining those two records has not been supplied.

## 7. Limits of the result

* **Derived, paper.** The arbitrary-horizon flag test, the incoming and outgoing time bounds and the symbolic family above. The four-tick return uses the earlier contact and wire results. The kernel results cited here fix the abstract hypotheses. No new rule-specific proof was kernel checked. The general first-difference equivalence is the reusable candidate if a later application warrants formalization.
* **Incompatible in scope.** Recovery on the unchanged stock by any exterior use, even with unlimited waiting. Also incompatible with the exhibited response is an impossibility covering every matched initial complement under this rule. The invariant equality along the unchanged orbit does not give closure under a change of preparation.
* **Additional premise for stronger claims.** A forward source, free choice of probe, its two slots, placement, phase, wire, blank background, synchronization, memory for an overwritten value or joint readout cannot be granted by the analyst. An independent source of the successful preparation has not been shown.
* **Unresolved.** Which of these arrangements nature supplies, which restrictions hold over all physically attainable choices, and whether any would imply quantum-specific behaviour. A physical report would need a trigger, accessible timing and a consequential act. A [reliability test][service] would charge every attempt, including missed, late, wrong, multiple and false assertions. Neither postselection nor a retrospective interpretation of silence supplies that service.

Stop at the approved comparison. No simulation, enumeration, new premise or formalization. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. Stage 1, Node 3 and Q2R remain stopped.

Signed 13 December 2026 UTC · Codex Thread A paper author

[goal]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/AGENTS.md#L1479-L1554
[loss]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/verification/programmes/oi-qm/reconstruction/fresh-contact-914-20261213/RESULT.md#L112-L124
[other]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/verification/programmes/oi-qm/reconstruction/native-recorder-914-20261213/RESULT.md#L137-L147
[stock]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/verification/programmes/oi-qm/reconstruction/fresh-contact-914-20261213/RESULT.md#L15-L23
[drive]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/verification/programmes/oi-qm/reconstruction/fresh-contact-914-20261213/RESULT.md#L50-L56
[once]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/verification/programmes/oi-qm/reconstruction/meas-status-914-20261207/STATUS.md#L13-L41
[rule]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/verification/programmes/oi-qm/reconstruction/native-recorder-914-20261213/RESULT.md#L44-L46
[w2]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/verification/programmes/substratum/structures-1597-1461-20261205/S1S2-RESULT.md#L13-L26
[side]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/verification/programmes/oi-qm/reconstruction/fresh-contact-914-20261213/RESULT.md#L94-L104
[use]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/verification/programmes/oi-qm/reconstruction/native-recorder-914-20261213/RESULT.md#L72-L92
[service]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/verification/programmes/oi-qm/reconstruction/reliable-observation-914-20261213/RESULT.md#L20-L40
[auto]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/verification/programmes/oi-qm/reconstruction/observer-foundations-1794-20261206/lean/ObsFoundRecord.lean#L111-L163
[rec]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/verification/programmes/oi-qm/reconstruction/meas-rec-914-20261206/lean/MeasRec.lean#L21-L56
[move]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/verification/programmes/oi-qm/reconstruction/meas-move-914-20261207/lean/MeasMove.lean#L40-L54
[ctrl]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/verification/lean-mathlib/OIBridge/ControlledQuotient.lean#L118-L128
[table]: https://github.com/amaybaum/incompleteness/blob/a137951a03744c246ef5ff298124dc85db5943ce/verification/programmes/oi-qm/reconstruction/fresh-contact-914-20261213/RESULT.md#L58-L104
[centred]: https://github.com/amaybaum/incompleteness/blob/1a85687e430bb04cc48936a80945ddf9163f398f/verification/programmes/oi-qm/reconstruction/k2-closure-1913-20261213/RESULT.md#L9-L17
