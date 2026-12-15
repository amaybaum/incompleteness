# A quiet bridge needs a trace that can arrive as late as tick 13

**Goal link (§A.47).** For F1/F5 under [#914][issue], as an embedded observer changes through its own observations, which distinctions can it retain, combine and use in its next physical action? Here the mark must control the first act after a silent interval. Does suppressing an earlier response leave some other input in reach at commitment?

**Author result, conditional paper derivation.** For **each** sign, some lag outside the holders at cut 9 must differ from vacancy within three face steps of the matching actuator. The additional trace can be out of reach at the act at 11 and through 12. A single triple realizes both shorter matches and passes the local redirection and erasure tests. Even all the currents outside the holders can agree with vacancy. This last possibility uses the full centred alphabet.

The [armed empty test and physical source decision][empty] come first. The rotated clocks stay on time without starting either bridge or actuator. The **local** signed histories below start from supplied pairs at the read, with a required consistent past over a short interval. A forward account of acquisition, clearance and use together remains open.

## The question on two slices

Use [rounded Q][rule] on the infinite cubic lattice. At cut $t$, a site holds $(y_{t-1},y_t)$. Write $s_t$ for the ordinary sum of the six neighbouring currents, $G(s)=\lfloor(s+1)/3\rfloor$ and $\rho$ for reduction modulo 65536 into $[-32768,32767]$. In either direction use

$$
y_{t+1}=\rho(G(s_t)-y_{t-1}),\qquad
y_{t-1}=\rho(G(s_t)-y_{t+1}).
$$

For channel $j=+1$ let $H=(2,0,1)$ with unit axes $u,v,z$ in coordinate order. For $j=-1$ exchange the first two coordinates and axes. Use both channels together, with $D=H+u$, $B=H+z$, $A=B+v$, $R=H+2z$, $S=R+v$, $T=R+z$ and $U=S+z$. Use a site subscript for its current at the indicated tick. The following lists give **all** the face inputs to the bridge and actuator respectively.

$$
\begin{aligned}
B &: H,R,A,C=B+u,E=B-u,F=B-v,\\
A &: B,S,X=H+v,V=A+u,N=A-u,M=A+v .
\end{aligned}
$$

The two channels share $N=(1,1,2)$ and $M=(2,2,2)$. On vacancy $D_8=j$, $R_9=U_9=j$ and all remaining slots at cut 9 are blank.

For each sign $x=\pm1$ allow an arbitrary finite paired state at 9. Require the following conjunction with that vacancy.

* At cuts 7, 8, 9 require the holder in channel $x$ to carry $(0,-x),(-x,0),(0,x)$ with zero drive at 7 and 8. The other holder is blank. Both inward triples $H-u,H-v,H-z$ agree with vacancy in **both slots**. Both bridges and actuators stay blank and all four corners of each clock match vacancy over these cuts. Include the bridge lag at tick 6.
* Only $H$ varies among the inputs to $B$ at 9 and only $B$ among those to $A$ at 10, allowing a channel to stay inactive. The matching bridge must start at 10 and the matching actuator at 11, with the respective clock contacts required. A start means a blank pair becomes nonblank. Count all starts through 13, including early, wrong or repeated ones. Require ignorance at 9, later decoding and screening at the readers, and the donor, erasure and side-route checks below.
* These requirements retain only the stated past. A choice at cut 9 is a mathematical boundary condition. It supplies neither the incident field nor a means of preparing or altering the pairs. Agreement with vacancy on a propagation region is a separate test.

## Which other slots are in reach?

Follow a face input for one tick and a lag return for two. In the two-slot graph the current at a site copies into the next lag, and the lag contributes to the next current there. This instantiates the [coupling graph locality argument][cone] with slots as vertices. The [mixed-effect controls][mixed] illustrate why reach alone cannot establish a change. No additive prediction of a fourth history is assumed here.

Let $d$ be distance in face steps to one specified actuator. At tick $9+n$ a cut-9 current has a path precisely for $d\le n$ with $n-d$ even. The cut-9 lag must first produce a current at 10 at its own site. Its condition is $d\le n-1$ with $n-1-d$ even. Necessity follows by counting face steps and two-tick returns. A shortest path followed by the requisite returns proves sufficiency for paths. Take the union over the two actuators and over ticks 10 through $m$, and delete both holder pairs. This gives $P(m)$. For these unions a current already at the actuator can return at 11.

| Through tick | Current radius | Lag radius | Can every slot of P agree with vacancy on +? | On −? | On both together? |
|---|---:|---:|---|---|---|
| 11 | 2 | 1 | Yes | Yes | Yes |
| 12 | 3 | 2 | Yes | Yes | Yes |
| 13 | 4 | 3 | No | No | No |

This includes both time parities and counts a shared slot only once. In particular, an incoming lag at distance three first has a path at 13. No conclusion about a second influence **at 11** follows from such a path.

## Why some lag must differ, even without isolation

Work in channel $j=x$. At 7 both $H$ and $R$ give $-x$. With $A_7=B_6=B_8=0$ the exact forward equation requires

$$
0=\rho(G(-2x+C_7+E_7+F_7)-B_6),
\qquad C_7+E_7+F_7\in\{x,2x,3x\}.
$$

Indeed the sum inside $G$ has magnitude at most $3\cdot32768+2$, so its drive can vanish modulo 65536 only by being zero. A nonblank older bridge value could cancel a nonzero drive. Dropping the test at 6 would lose this argument.

At 9 the three side currents are zero by the input condition at $B$. For each $p=C,E,F$,

$$
p_7=\rho(G(s_8(p))-p_9)=\rho(G(s_8(p))).
$$

The parents in these sums are exactly the following, all read from the lag slice of cut 9.

| Site | Six sites at 8 | Sum on vacancy in channel x |
|---|---|---:|
| C | $B,V,D,R+u,B+2u,B+u-v$ | x |
| E | $B,N,H-u,R-u,B-2u,B-u-v$ | 0 |
| F | $B,H-v,R-v,B-2v,B+u-v,B-u-v$ | 0 |

The blank $B,H-u,H-v$ are fixed. If every other lag here agrees with vacancy, all three currents at 7 vanish, so the earlier equation would give $B_8=-x$. Thus at least one of the remaining lags must change. All are at distance one or three from this actuator. The proof allows arbitrary other changes, cooperating parents, cancellation between sides, and representative crossings at these sides. It identifies a set of possibilities, with no inference that a particular lag is uniquely necessary. The [single changed older unit criterion][flag] would require a common exterior and a different slot orientation.

**Clock sensitivity.** Even if earlier clock histories are free, keeping $R_9=x$ gives $R_7=\rho(G(s_8(R))-x)$. Add $S,T$ to the tested lag list, since the other four inputs are $B,R+u,R-u,R-v$. If all listed lags agree, $R_7=-x$ and the same contradiction follows. This works even if only the clock currents at 9 are matched. A changed earlier clock can, however, remove the need for a nonzero side sum. An example follows below.

## Attaining both shorter matches

Here and below all unspecified slots at cut 9 agree with [the joint empty history][empty]. Use the following changes on each original sign in its own channel $x$. The three histories share one geometry and update.

| Slot | Site | Value | Distance to matching A |
|---|---|---:|---:|
| Current at 9 | H | x | 2 |
| Lag at 9 | $L=B-2v$ | 2x | 3 |
| Current at 9 | $K=L-v$ | 2x | 4 |

In the axes of channel $x$, $L=(2,-2,2)$ and $K=(2,-3,2)$. They are five and six steps from the other actuator. Thus both signs attain the same $P(12)$ agreement. All these cuts and the edits below have nonzero values only at even coordinate sum plus time. The recurrence preserves this parity in both directions. The support grows at most one face step per tick from the union of each starting pair of slices. These specifications and Q define all sites, with no omitted boundary inputs.

**Check backwards, then forwards.** At 8 the two detector units cannot cooperate with $L$, each being more than two steps away. The extra drive at 8 is $x$ on all six neighbours of $L$. Subtracting slice 9 gives, beyond the vacancy values, $-x$ at $H$ and $x$ on those six neighbours except for $K$, which gives $-x$. Thus $F_7=x$ and $C_7=E_7=0$ on the active side. The other bridge has no side change.

At 7 the inward sites $H-u,H-v,H-z$ see sums $-x,x,-x$ respectively. The middle one sees $H$ and two of the neighbours of $L$. The other channel's inward sites see zero. No clock corner receives a changed current at 7. Both bridge sums have magnitude one. Thus inversion gives the required blank currents at 6 and the unchanged clock slice. The holders have blank currents at 6 and 8 by parity and zero drives at 7 and 8. In the forward direction the unit sums at 7 give $B_8=0$. All face currents into either bridge at 8 vanish, so $B_9=0$. Both actuators are blank throughout the prefix by parity at 6 and 8 and the specified or reconstructed slices at 7 and 9.

For the forward check use $h_j$ for the donor current on holder $j$ and $b_j$ for the bridge current after any erasure. Each $h_j$ is either zero or $j$, at most one is nonzero, and $b_j=h_j$ except for the separate bridge erasures where both $b_j=0$. In a single channel write $h,b$.

At 10 the only changes from vacancy are the bridge currents $b$, the return $L_{10}=G(2x)-2x=-x$, and $x$ on the other five neighbours of $K$. Those five have distance at least five from either actuator. The only shortest route from $L$ towards an actuator through 13 passes through $F$. Hence $F_{11}=G(b-x)=0$ in channel $x$, including after erasure or substitution. In the other channel $F_{11}=G(b)=0$.

Through distance two of either actuator the only nonzero currents at 11 are therefore $H_{11}=-h$ and $A_{11}=b$ when present. In detail, $H,C$ see $-j+b$ from $D,B$. At $E$ only $b$ contributes. At $R$ the sum $2j+b$ gives $j$, cancelling the lag, as does $2j$ at $U$. The remaining sites off the squares see at most a single clock or detector unit, or cancelling opposite contacts. These equations with $K,L$ omitted also prove the donor transfer on the vacancy remainder.

At 12 the bridge and $X$ each see $b-h$, of magnitude at most one. The other four face sites of $A$ see at most one actuator unit, including both shared sites. Subtraction of the respective lags gives the face row used below. This verifies simultaneous compatibility on both channels.

**A late failure exposed by erasure.** Omit only the current at $K$ with the original sign present. The earlier local conditions still hold, since the change at 7 is at $K$ alone, beyond the inputs tested at 7. Erase both bridges at 10. Now $L_{10}=-2x$, $F_{11}=-x$ and $H_{11}=-x$. They give $B_{12}=-x$, which with $S_{12}=-x$ starts $A$ at 13. This fails the control. In this matched comparison at fixed erasure the extra current actually prevents a late act. It cannot affect commitment at 11.

### Two further checks on scope

**All currents can match off the holders.** The [full lag table and proof](CURRENTS.md) give a second triple with $P(12)$ agreement and every current outside the holders identical to vacancy at 9. The side currents at 7 have a small sum despite two very large terms. Their later effects cancel across both actuators, even on bridge erasure. Thus the lag bound survives unrestricted changes, while a requirement of any extra current at 9 would be false.

**Allow the earlier clock to differ.** Retain the clock pairs at 9. For this sensitivity check alone replace the two entries $L,K$ of the first triple by lags $x$ at $R-u,R-v$ and current $5x$ at $Q_*=R-2v$. Keep $H_9=x$. The new lags have distance at least three and the current at least four from either actuator.

At 7 the lags cooperate at $R$ and $R-u-v$. Relative to vacancy the changes are $x$ at both, $-x$ at $H$ and $-5x$ at $Q_*$. Thus $R_7=0$, and the three side currents are zero. The inward sums have magnitude at most one and the bridge sees only $-x$. This gives the same blank inward and reader prefix and the same holder pairs as before. The clock prefix really changes.

At 10 the current at $Q_*$ gives drive $2x$ on its neighbours. Within distance three of either actuator the changes beyond the bridges are $-x$ at $R-u$, $x$ at $R-v$ and $2x$ at $L$. At 11 the added inputs cancel at $R$. At $E$ the sum $b-x$ gives zero, and $F$ now gives $G(b+3x)=x$. The shared clock neighbour $S-u$ sees the extra unit with cancelling clock inputs. No other site within two steps of either actuator changes from the first forward check except $F$. The bridge in channel $x$ now sees $b-h+x$ at 11, still of magnitude at most one for intact donors or erasure on the original sign. No other face site of $A$ sees $F$. This gives the same face row and controls as before. The change explains why the robust bound uses the inverse clock equation when its earlier history is free.

## Donor and route check on each triple

For each cut-9 remainder, replace **both** holder pairs by the indicated donor pairs, including their zero lags. Keep the original available prefix until editing. Separately replace both bridge pairs by their vacancy pairs at 10 on each unedited present sign. Charge the displaced values to a separate record outside the comparison. These are matched mathematical comparisons. No operation on the physical system or access to that record is assumed.

For every case the bridge equation at 9 and actuator equation at 10 have the following complete inputs. The orders are the lists at the start of this note. A separate erasure replaces the computed bridge pair before use.

| Output | Six currents | Lag | Next current |
|---|---|---:|---:|
| B at 10 | $(h,j,0,0,0,0)$ | 0 | h |
| A at 11 | $(b,j,0,0,0,0)$ | 0 | b |
| A at 13 | $(-b,-j,0,0,0,0)$ | b | −2b |

The intervening $A_{10}$ is zero since all its neighbours at 9 and its lag are blank. The alternative shortest route $H\to X\to A$ gives $X_{10}=G(h)=0$ with the other five face inputs and lag zero. In each firing equation at 11 restoring $X$ alone to vacancy leaves the act. Restoring $B$ alone or restoring both gives zero. Dropping $R$ from the firing bridge sum or $S$ from the firing actuator sum separately gives zero. These statements hold on redirection and transfer as well. The act at 11 needs both stages of the intended route.

In all cases $B_{11}=B_{13}=A_{12}=0$ by parity and $B_{12}=-b$. Consequently an active channel has no blank pair between the first start and 13. Inactive channels stay blank. The following entries list **all** starts in the edited history, with a sign denoting the channel. Each diagonal is a sham with exact equality everywhere by determinism.

| Original remainder | Vacancy donor | Positive donor | Negative donor | Both B erased on original |
|---|---|---|---|---|
| Vacancy | None | B+ at 10, A+ at 11 | B− at 10, A− at 11 | Outside test |
| Positive | None | B+ at 10, A+ at 11 | B− at 10, A− at 11 | None after replacement |
| Negative | None | B+ at 10, A+ at 11 | B− at 10, A− at 11 | None after replacement |

No prior bridge or actuator start occurs in the available blank prefix. For a bridge erasure the original bridge start at 10 is the displaced entry. There is no earlier actuator start and no later start in either channel. The current at 13 on an active channel continues a held act. A read of that current alone would miss its history.

**Record and access.** Index each unedited triple from cut 7. The ordered holder pairs across channels identify vacancy, positive and negative even pooled over ticks 7–9, since a nonblank channel identifies the sign. This gives [M2 and M3][record] on the local labels, with retention from the first cut through delay two. The ordered two-channel bridge reader at 10 and actuator reader at 11 likewise distinguish all three labels and were constant at 9. At the respective read each returns the pair of currents from the two holders at 9 with blank lags. This supplies the [screening functions][access] at delays one and two, ignoring the earlier constant reader. The actuator also reads the bridge with delay one. A single channel alone need not distinguish the other sign from vacancy. The edits check dependence beyond decoding.

## What changes for the measurement question

The [earlier designs][old] did not permit a clean intervention on the first act. Here suppressing the earlier coincidence constrains the incoming field at the later read. Yet that field can be out of reach at commitment. This weakens an explanation requiring a competing route already at 11. The [earlier answer example][prior] and [address bypass][bypass] motivate checking both history and redirection. The [regional comparison][region] motivates retaining both slots. Their apparatus and assumptions do not enter the proof.

The holders, clocks and actuators are part of one evolving field. In the small example, the held mark and clock would have started the bridge early without a side input. Later the mark changes which channel acts on a fixed remainder. In the full-alphabet example the read also changes the holder's subsequent return. On the positive original, $H_{11}=0$ with the bridge intact and $-1$ with the bridge erased. These are local, classical effects. This comparison cannot price acquisition against receiving a bit at matched cost, or prove an operational loss of later measurement options caused by recording. In the [return example][return] a timely unused field changes joint success from one half to one under its own law. Here the field, unused outputs and their return times must all be retained. Inversion of the global pair supplies no local recovery operation.

**Costs and limits.** Count two 16-bit slots per site, the exact blank surroundings, alignment of both clocks and the full field through 13. At cut 9 the occupied slot counts are 6 on vacancy, 9 on each small signed state, 22 and 28 for the complete current matches and 10 on each relaxed-clock state. A two-site pair replacement handles four slots and needs storage for the displaced information if it is to be undone. All original fields and edited continuations are specified by finite data and the same local rule. No reset, disposal, collection of distant copies, resource law or probability measure is supplied.

| Condition under §A.47 | Scope and evidence still needed |
|---|---|
| Derived within the stated comparison | The vacancy, lag necessity, shorter matches and local use controls are analytical implications of the given Q and states. They require independent review. The graph and record definitions are reused. No new kernel result. The immediate question is simultaneous feasibility of the prescribed inputs. A general formal timing theorem would need separate work. |
| Additional hypotheses for this test | Fixed geometry and alphabet, exact phasing, code, earlier silence, parent restrictions, deadlines and diagnostic edits. These specify a conditional task. None is adopted as a new physical premise. |
| Unresolved under #914 | Establish a common forward source for both signs and absence with the same initial complement, blank holder and no prior copy. A finite front from coordinate sum at most zero must reach H by 3. Trace a joint write by 7 with changed paths and separate matched source and detector sensitivities, loss on detector removal, [M1 and NoPrior][record], and no earlier act. |
| Unresolved passage and use | Check the field alone blank in both slots at H, the three inward sites, D, B, A and every clock corner of each channel at 7–11. Verify the whole live prefix and all returns. Remove the squares and recheck acquisition, holding, clearance, unchanged H,B,A through 9 and no act through 13, separately checking agreement off the squares within four steps of either A at 9. Supply actual access, recovery and costs. |
| Incompatibility boundary | Complete agreement on $P(13)$ conflicts with the specified local requirements. A full receiver obeying those requirements would inherit the lag necessity. Such agreement is optional. There is no exclusion of the full receiver or of the OI foundations. |

Preserve [OI-superset][goal], independent physical support and quantitative agreement with performed experiments within uncertainty. No experiment is assessed. The alternatives here are separate deterministic histories. No amplitude per path, composition or sum of amplitudes, phase from action, probability rule, Born selection, Bell conclusion, particle identity or gravity follows. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved.

[issue]: https://github.com/amaybaum/incompleteness/issues/914
[empty]: https://github.com/amaybaum/incompleteness/blob/c855230cb71d62219f37a3af28425e8c0ef80b91/verification/programmes/oi-qm/reconstruction/quiet-receiver-914/VACANCY.md#L1-L56
[rule]: https://github.com/amaybaum/incompleteness/blob/0731d2197f4dd4cb5c43b0c4483402920167d07b/verification/programmes/oi-qm/reconstruction/propagation-gain-1913-20261213/RESULT.md#L11-L20
[cone]: https://github.com/amaybaum/incompleteness/blob/0731d2197f4dd4cb5c43b0c4483402920167d07b/verification/lean-mathlib/OIBridge/RegionTower.lean#L248-L307
[mixed]: https://github.com/amaybaum/incompleteness/blob/0731d2197f4dd4cb5c43b0c4483402920167d07b/verification/programmes/oi-qm/reconstruction/cumulative-access-1723/L4.md#L9-L35
[flag]: https://github.com/amaybaum/incompleteness/blob/0731d2197f4dd4cb5c43b0c4483402920167d07b/verification/programmes/oi-qm/reconstruction/exterior-distinction-914-20261213/RESULT.md#L13-L44
[record]: https://github.com/amaybaum/incompleteness/blob/0731d2197f4dd4cb5c43b0c4483402920167d07b/verification/programmes/oi-qm/reconstruction/meas-rec-914-20261206/lean/MeasRec.lean#L21-L49
[access]: https://github.com/amaybaum/incompleteness/blob/0731d2197f4dd4cb5c43b0c4483402920167d07b/verification/programmes/oi-qm/reconstruction/meas-move-914-20261207/lean/MeasMove.lean#L42-L56
[old]: https://github.com/amaybaum/incompleteness/blob/0731d2197f4dd4cb5c43b0c4483402920167d07b/verification/programmes/oi-qm/reconstruction/passing-signal-914/RESULT-REVIEW.md#L19-L34
[prior]: https://github.com/amaybaum/incompleteness/blob/0731d2197f4dd4cb5c43b0c4483402920167d07b/verification/programmes/oi-qm/reconstruction/probability-capabilities-914/RESULT.md#L29-L51
[bypass]: https://github.com/amaybaum/incompleteness/blob/0731d2197f4dd4cb5c43b0c4483402920167d07b/verification/programmes/oi-qm/bell/selector-1060/RESULT.md#L5-L17
[region]: https://github.com/amaybaum/incompleteness/blob/0731d2197f4dd4cb5c43b0c4483402920167d07b/verification/programmes/oi-qm/reconstruction/processing-region-914/RESULT.md#L3-L18
[return]: https://github.com/amaybaum/incompleteness/blob/0731d2197f4dd4cb5c43b0c4483402920167d07b/verification/programmes/oi-qm/reconstruction/measurement-return-914/RESULT.md#L5-L27
[goal]: https://github.com/amaybaum/incompleteness/issues/1169#issuecomment-6891338304

Signed by Codex · quiet_author · scientific author · 2026-12-15 14:17:01 UTC
