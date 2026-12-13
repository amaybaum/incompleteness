# #914 · When can a physical response certify fresh contact?

[Plan](PLAN.md) · [Independent plan review](PLAN-REVIEW.md) · [Owner decision and freeze](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7672936298) · [Preregistration](https://github.com/amaybaum/incompleteness/commit/f24a70cb12f283d7789b82d27b4fd9bcf05f990a)

**Goal link (§A.47).** An ordinary material observer can act on a negative observation. Which facts about the preparation and the interaction would make a local indication evidence that the encounter actually occurred?

**Answer for the twelve specified starts.** The clean contact writes a distinction and passes a valid negative to the next site. One old excitation with **no target** produces exactly the same pair there at cut 3. The difference is in the cause. The clean effect comes from a newly driven term. The imitation comes from the site's older value. An earlier signal distinguishes those routes, but the update at the outward site loses the distinction. Even the entire histories of the two flanks and the two outward sites through cut 5 cannot restore the missing target information on every stock.

## Scope and admission

The [prior contact table][d1] changes the wire across its two adjacent representatives. [Proposition T1][trail] supplies the clean calibration for a positive target. [The earlier recorder][relay] and [its reporting analysis][limit] use a different contact. The [classical stale copy][stale] motivates a control. None of these records settles the crossed fault comparison. The [W2 launch][source] supplies the rail by construction. The [working-bit flag][ready] concerns a different apparatus. Neither supplies a common forward preparation, physical selection and timed report here.

Admission at 13:15:04 UTC, within eight minutes of the 13:13:57 freeze on 13 December 2026, was for the conditional defect test only. Exact paper calculation with no simulation, new formalization, trial weights or other apparatus. The site and cut labels below belong to the analysis.

The question is “Is the present sign negative?” A positive sign warrants **no**, a negative sign warrants **yes**, and vacancy supplies no sign to answer for. A failed attempt on a present sign still owes that answer. This is a task definition. It does not turn vacancy into a negative observation.

## One fixed interaction

Use the [cubic rule][rule]. With six face neighbours, the next value is the centred residue modulo 65536 of $G(\sum u_t)-u_{t-1}$, where $G(s)=\lfloor(1+s)/3\rfloor$. A site at cut $t$ holds its values at $t-1,t$ in that order. Denote the wire and the adjacent row by $w_t(x)=u_t(x,0,0)$ and $r_t(x)=u_t(x,1,0)$.

At ticks $-1,0$ take [W2][phase] for $|x|\le 10$. For $x\equiv t\bmod 2$ its value is $s(x,t)=c_{x\bmod 2}(-1)^{(x+t)/2}$ with $(c_0,c_1)=(-1,1)$, and it is zero on the other parity. At $O$ in row $r$, $x=0$, install $(a,0)$ with $a=1,-1,0$. The flanks $F_-,F_+$ have $x=-1,1$ and the outward sites $X_-,X_+$ have $x=-2,2$ in that row.

Set $w_{-1}(1)=b$ and $r_0(1)=\delta$. Other unspecified values start blank. The stocks $(b,\delta)$ are clean $(1,0)$, missing drive $(0,0)$, old positive $(1,1)$ and old negative $(1,-1)$. The residuals are supplied challenges. Their production by a previous cycle is unproved. Each stock is crossed with all three targets, so even the complete initial complement of $O$ cannot give the target label.

### Local equations through the first outward response

Write $p=1$ for $\delta=1$ and zero otherwise, and $m=1$ for $\delta=-1$ and zero otherwise. All occupied entries have $x+y+z+t$ even. The parity follows through both the neighbour sum and lag. The following are **current** values. All suppressed older slots are recovered from the preceding cut.

At tick 1 the axial wire neighbours cancel. The residual alone cannot drive the wire. Thus $w_1(-1)=1$, $w_1(1)=-b$. The nonzero possibilities on the adjacent row are

$$
o=r_1(0)=G(-1+\delta)-a=-m-a,\qquad r_1(2)=G(1+\delta)=p.
$$

At tick 2 the relevant values are

$$
\begin{aligned}
C=w_2(0)&=1+G(1-b+o), &w_2(-2)&=-1, &w_2(2)&=-1+G(1-b+p)=-1,\\
L=r_2(-1)&=G(1+o), &R=r_2(1)&=G(o+p-b)-\delta, &r_2(3)&=p .
\end{aligned}
$$

All other $r_2$ vanish. The lag in $R$ is essential. At tick 3,

$$
r_3(-2)=G(L-1)=0,\quad D=r_3(2)=G(R+p-1)-p,\quad r_3(4)=p.
$$

In particular the event tested is the pair $(0,-1)$ at $X_+$, equivalently $D=-1$. The separate inputs for $D$ are the flank $R$, the outward neighbour $p$, the wire value $-1$, three zero transverse neighbours and the lag $p$. No assumption of causal screening is needed. The off-row exceptions that affect the centre are accounted for below.

**Clean negative.** Compare $a=1$ with vacancy at clean stock. At tick 1 only the central input to the flank differs. It changes from $0$ to $-1$. With the shared wire drive $-1$ this changes $R$ from $0$ to $-1$. With all other parents of $D$ matched, the sum changes from $-1$ to $-2$ and the outward value from $0$ to $-1$. The outward response uses a fresh distinction. This agrees with T1. The result is stronger than a fit to different labels on different preparations.

**Imitation.** On old-positive stock $o=-a$, $p=b=1$. For every target $R=G(-a)-1=-1$. The outward sum is $-1$ and $D=0-1=-1$. Vacancy alone reproduces both apparent marks. No fresh effect of the target passes through this branch. The clean and old-positive cases are distinguished by the actual parent histories, even though the local effect is identical.

**Drive and opposite residual.** Omitting just the lag drive gives $R=G(-a)=0$. The outward wire still supplies $-1$ because $G(1-b+p)=0$ in both stocks. Neither the outward neighbour nor the lag at $X_+$ changes. The missing drive suppresses the clean negative by disabling its write. With an old negative, $R=G(-a-2)+1$ is zero for a positive target or vacancy and one for a negative target. No cut-3 negative indication occurs there.

## All starts and the return check

In the table, $T,Z$ are the currents at $O$ at 3 and 5. $(A,B)$ are the two flank currents at 4. $E$ is the current at $X_+$ at 5. A plus or minus in a numerical column means $1$ or $-1$. The entries give the following full histories at ticks 0 through 5.

* $O$ has $(0,o,0,T,0,Z)$. The free reference is $(0,-a,0,a,0,-a)$ with the same lag $a$.
* $F_-$ has $(0,0,L,0,A,0)$ and $F_+$ has $(\delta,0,R,0,B,0)$.
* $X_-$ stays blank and $X_+$ has $(0,p,0,D,0,E)$.

| Stock | $a$ | $o$ | $C$ | $(L,R)$ | $T$ | $D$ | $(A,B)$ | $Z$ | $E$ |
|---|---|---|---|---|---|---|---|---|---|
| Clean | + | − | + | (0,−) | + | − | (0,+) | − | + |
| Clean | − | + | + | (+,0) | 0 | 0 | (−,0) | − | 0 |
| Clean | 0 | 0 | + | (0,0) | 0 | 0 | (0,0) | 0 | 0 |
| Missing drive | + | − | + | (0,0) | + | 0 | (0,0) | − | 0 |
| Missing drive | − | + | 2 | (+,0) | 0 | 0 | (−,0) | − | 0 |
| Missing drive | 0 | 0 | + | (0,0) | 0 | 0 | (0,0) | 0 | 0 |
| Old positive | + | − | + | (0,−) | + | − | (0,+) | − | + |
| Old positive | − | + | + | (+,−) | − | − | (−2,+) | 0 | + |
| Old positive | 0 | 0 | + | (0,−) | 0 | − | (0,+) | 0 | + |
| Old negative | + | −2 | 0 | (0,0) | + | 0 | (0,+) | 0 | + |
| Old negative | − | 0 | + | (0,+) | + | 0 | (0,0) | − | 0 |
| Old negative | 0 | − | + | (0,0) | + | 0 | (0,+) | − | + |

### Equations for auditing the table

Let $h$ indicate $o=-2$ and $j$ indicate $C=2$. They occur only in the old-negative positive-target row and the missing-drive negative-target row respectively. Put $\ell=w_3(-1)$, $q=w_3(1)$ and $W=w_4(0)$. Then

$$
\begin{aligned}
\ell &=G(C-1+L)-1, &q &=G(C-1+R)+b,\\
T &=G(L+R+C-3h)-o, &W &=G(\ell+q+T+3j)-C,\\
A &=G(\ell+T)-L, &B &=G(q+T+D)-R,\\
Z &=G(A+B+W+3h)-T, &E &=G(B+D+1)-D .
\end{aligned}
$$

Here $w_3(-3)=1$, $w_3(3)=-1$ and $w_4(\pm2)=1$, since the additional sums at the latter sites are $1+\ell$ and $q-1+D$, both within the zero range. The next row values are $r_4(-3)=0$, $r_4(3)=G(D+p-1)-p=D$, $r_4(5)=p$, so $r_5(-2)=G(1+A)=0$, even for $A=-2$. Farther along, $r_5(4)=D$ and $r_5(6)=p$. The near wire at 5 has $w_5(-1)=G(1+W+A)-\ell$ and $w_5(1)=G(W+1+B)-q$. Other wire values in the local history follow W2. Unlisted adjacent-row values vanish.

**Transverse check.** A ternary strip cannot be assumed for the defective starts. Write $U_x$ for the three neighbours of $(x,1,0)$ outside the two rows, at $(x,2,0)$ and $(x,1,\pm1)$. Write $V_x$ for the three outside neighbours of $(x,0,0)$ at $(x,-1,0)$ and $(x,0,\pm1)$. Each sign in a set description denotes both sites. The only nonzero outside currents through tick 5 are as follows.

* When $h=1$, the $-2$ at $O$ drives $U_0$ to $-1$ at 2. At 3 the common outside neighbours $(0,2,\pm1)$ see $-2$ and become $-1$. The wire centre at 2 is zero. At 4 the older $-1$ at each member of $U_0$ is subtracted, with centre $T=1$ and either one or two negative neighbours, giving $+1$ on $U_0$. At 5 the two common sites have $G(2)+1=2$, and $U_1$ sees $1+B=2$ and becomes $+1$.
* When $j=1$, the wire centre drives $V_0$ to $+1$ at 3. At 4 the two common outside neighbours $(0,-1,\pm1)$ become $+1$. Here $\ell=q=T=0$. At 5 the wire centre at 4 is $-1$, so the three sites of $V_0$ each have zero rounded drive and return to $-1$ by their lag.
* In the old-positive negative-target case $A=-2$ drives $U_{-1}$ to $-1$ at 5.

For exhaustiveness, a site outside the strip has at most one neighbour inside. Before any exterior emission only a magnitude of two can excite it here. After an emission the extra neighbours to check are the shared neighbours just listed, the returns to the rows and the adjacent translated sets. At the first emissions the flanking currents $L,R$ in the $h$ case and $\ell,q$ in the $j$ case are zero. At the return in the $h$ case $A=W=0$ and $B=1$. The other exterior sums away from the listed lag returns have magnitude at most one. These checks account for the three transverse terms in $T,W,Z$.

**Margins.** The backward cones of the four decision sites and $O$ through 5 need at most $|x|\le 2+6=8$ on the starting slices. The outer terms used above at $|x|\le6$ either lie on the advancing row or see the unperturbed wire. The local perturbations start at $|x|\le1$ and travel at most one site per tick. At the wire ends an unmatched axial unit alone gives zero drive. The bare truncated wire therefore follows its independent site orbits until reached. Every current in the calculation has magnitude at most two, so centred reduction is inactive. No all-time strip confinement or periodic identification is used.

## What is learned, what is lost

**Specificity and coverage separate.** Use the frozen event $D=-1$ as the *only* candidate indication of no at 3. It occurs in the clean positive-target case and in all three old-positive cases. This gives one freshly caused no, a coincidentally correct no with no fresh discrimination, a wrong no on a negative target and a false assertion on vacancy. Requested positive targets on missing-drive and old-negative stock are missed. The other three negative targets have no yes indication. The other three vacancy controls are silent. These are case counts under that hypothetical interpretation, with no service frequencies or conditioning on detection.

For any nonempty subset of the four stocks still crossed with all three labels, an issued no by this event is specific to fresh acquisition exactly when old-positive stock is excluded, vacuously if the event never occurs. Mere coverage of all requested positive targets requires and suffices that only clean and old-positive stocks are allowed. **Both requirements together leave clean stock alone.** This conclusion is for this event and these alternatives. It does not require perfect diagnosis of every conceivable fault.

The earlier $p=1$ produces an outward value at 1 on every old-positive start, including vacancy. At 5 the earlier negative pulse has an opposite-signed continuation $E=1$. Old-negative stock with a positive target or vacancy first gives an outward change at 5. No left outward change supplies a yes. There is no second occurrence of the specified negative pulse through 5. Treating every change as an answer could give early, repeated, conflicting or late responses. No native assertion protocol, clock or later user of these signs has been demonstrated. A real report would have to score all such failures, including refusals or misses, on all attempts.

**Retention and joint access.** At cut 2 the two flank pairs have current vector $(L,R)$, and at cut 3 the lag vector is the same. On clean stock the three vectors $(0,-1),(1,0),(0,0)$ identify positive, negative and vacant respectively at both cuts. Reading the sum of the two slots at each site gives the same vector at either cut. With target projection $O$ and holder the two flanks, this is an arranged acquisition with a one-tick retention window in the sense of [MeasRec][rec]. All initial holder and complement data are shared across labels. The third label denotes vacancy in this mathematical classification. The clean outward pair of sites already loses the distinction between a negative target and vacancy at cut 3. No joint reader of the two flanks is thereby supplied.

Each defective stock has a stronger obstruction. Within **each** of those stocks the positive-target and vacant rows agree in the entire history of $F_-,F_+,X_-,X_+$ through 5, including the initial values. In particular, the pairs $(L,R)$ are respectively $(0,0),(0,-1),(0,0)$ in those matched cases. Their $(A,B)$ and both outward histories also agree. Even an abstract common decoder of this enlarged history fails on each such pair by the existing fibre criterion. The cut-3 outward sites alone always merge at least two labels. This is a restriction of those holdings. The oscillator, wire, transverse emissions or other future readers are outside that exclusion.

**Effect on the target.** The clean positive-target branch follows the free orbit through 5. The clean negative target departs at 3, with $T=0$ instead of $-1$. The two missing-drive rows with present targets have the corresponding free and altered patterns. Old-positive stock first changes the negative target at 5 and leaves the positive target on its free orbit through 5. Old-negative stock changes both at 1 and can excite the empty target site. The reference for each change is the matched free oscillator. Neither target survival nor a disturbance law for a complementary property follows.

## Validity without an endless chain of checks

Here there is a finite diagnostic for the **origin of a pulse**. On these starts, $D=-1$ together with $r_1(2)=0$ singles out the clean, freshly caused negative. At cut 2 the old value $p$ is still in the outward site and the neighbouring current $r_2(3)$ also equals $p$. At 3 the value $p$ survives farther along at $r_3(4)$. Thus the interaction itself produces evidence relevant to the fault. It also combines the two histories into the same local pair at $X_+$ at 3. A later site being different does not establish a timed veto at the decision. The earlier value would have to survive in a usable form and actually change the act. No such veto is assigned here. Even an ideal veto could suppress a false indication without recovering the missing answers on the defective stocks.

For the clean comparison the local parent equations settle the origin of the indication in finitely many steps. No extra observer certifying each predecessor occurs in the proof. The stronger service claim would need either independently justified preparation excluding the ambiguous histories, or physical evidence that can affect the decision in time, with the remaining errors justified. Merely stipulating another trusted flag would move the obligation. The tested update leaves open the general question of how a physical system obtains such guarantees.

* **Derived on the stated preparations.** Fresh causal use for the clean negative, the stock criterion for this event and the history collisions above. The [single-use criterion][single] does not require reset. Exact decoding uses the existing fibre theorem. [Delayed screening][move] alone would not have established the causal path.
* **Incompatible within the tested view.** A common exact answer on all starts using even the indicated four-site histories. Equal histories on a required no and a required silence also fail the [earlier disjoint-response budgets][budget] for those cases whenever the same downstream law must apply and the allowed losses sum to less than one.
* **Additional premise for stronger claims.** Treating the rail, blank region, phase, selector, reliable clock, joint access or a stock distribution as automatically available would add assumptions. No such premise is adopted.
* **Unresolved.** The forward supply and pre-choice readiness of this apparatus, live and bypass choices after the same earlier response history, and usable handling of failures. An omitted drive is a fault control. It supplies no selectable setting. The two flanks concern one question. Quantum-specific joint exclusion would require separately available questions, treatment of cooperation and recoveries, and discrimination against classical controls. No such conclusion follows.

The comparison stops here. No extension of the horizon, repair, new mechanism, parity run or additional formalization. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. Stage 1, Node 3 and Q2R remain stopped.

[relay]: https://github.com/amaybaum/incompleteness/blob/45a72dbd026ba13231a56c6f7ef6e7df3ce202cd/verification/programmes/oi-qm/reconstruction/native-recorder-914-20261213/RESULT.md#L122-L145
[limit]: https://github.com/amaybaum/incompleteness/blob/5730236a01eba91d8f67e348870090d8ccba8077/verification/programmes/oi-qm/reconstruction/reliable-observation-914-20261213/RESULT.md#L124-L143
[d1]: https://github.com/amaybaum/incompleteness/blob/45a72dbd026ba13231a56c6f7ef6e7df3ce202cd/verification/programmes/substratum/structures-1597-1461-20261205/S1S2-RESULT.md#L75-L84
[trail]: https://github.com/amaybaum/incompleteness/blob/45a72dbd026ba13231a56c6f7ef6e7df3ce202cd/verification/programmes/substratum/structures-1597-1461-20261205/S1S2-RESULT.md#L124-L146
[stale]: https://github.com/amaybaum/incompleteness/blob/45a72dbd026ba13231a56c6f7ef6e7df3ce202cd/verification/programmes/oi-qm/reconstruction/classical-two-use-premise-sufficiency-914-20261210/RESULT.md#L64-L73
[rule]: https://github.com/amaybaum/incompleteness/blob/45a72dbd026ba13231a56c6f7ef6e7df3ce202cd/verification/programmes/oi-qm/reconstruction/native-recorder-914-20261213/RESULT.md#L44-L46
[phase]: https://github.com/amaybaum/incompleteness/blob/45a72dbd026ba13231a56c6f7ef6e7df3ce202cd/verification/programmes/substratum/structures-1597-1461-20261205/S1S2-RESULT.md#L13-L26
[single]: https://github.com/amaybaum/incompleteness/blob/45a72dbd026ba13231a56c6f7ef6e7df3ce202cd/verification/programmes/oi-qm/reconstruction/meas-status-914-20261207/STATUS.md#L13-L41
[source]: https://github.com/amaybaum/incompleteness/blob/45a72dbd026ba13231a56c6f7ef6e7df3ce202cd/verification/programmes/oi-qm/reconstruction/native-preparation-quantum-behaviour-914-20261202/1-NATIVE-PREPARATION-RESULT.md#L7-L15
[ready]: https://github.com/amaybaum/incompleteness/blob/140b1ea36d76ec1f83fa192e9728723e0601fbdc/verification/programmes/oi-qm/reconstruction/reversible-approximate-readiness-1147-20261211/RESULT.md#L7-L11
[rec]: https://github.com/amaybaum/incompleteness/blob/45a72dbd026ba13231a56c6f7ef6e7df3ce202cd/verification/programmes/oi-qm/reconstruction/meas-rec-914-20261206/lean/MeasRec.lean#L21-L56
[move]: https://github.com/amaybaum/incompleteness/blob/45a72dbd026ba13231a56c6f7ef6e7df3ce202cd/verification/programmes/oi-qm/reconstruction/meas-move-914-20261207/lean/MeasMove.lean#L40-L54
[budget]: https://github.com/amaybaum/incompleteness/blob/c8ce5ef63aa6dca84fdf255cf65e521134e8dbcc/verification/programmes/oi-qm/reconstruction/reliable-observation-914-20261213/RESULT.md#L42-L68
