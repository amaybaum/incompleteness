# Common fields, delivery and use

The [comparison and bound](RESULT.md) use eight starts per apparatus. The mark is $x=0,1$ at $A=0$, the pulse $3k$ at $W=2u$, with $k=0,5,6,7$. Let $p$ be the presence bit and $\alpha=G(k)=2p$. The blank reference at A is $\alpha-x$. H is at $-v-z$ and C at $-2v-z$. Both begin blank. Write $N(s)$ for the six face neighbours and $\delta_s$ for a unit field at $s$.

## 1. What is supplied

Use the sites

$$
E=u,\quad F=-u,\quad I=-v,\quad J=-z,\quad L=-2v,\quad M=-2z,\quad
P_\pm=C\pm u,\quad X=u+v,\quad Y=-u+z .
$$

The table and two slices specify the **entire** preparation. The last column lists the first neighbours whose currents will vary with the mark.

| Stock | $d$ | $l$ | $a$ | Set $R$ |
|---|---:|---:|---:|---|
| Blank helpers | 0 | 0 | 0 | Empty |
| Two changed currents | 1 | 1 | 0 | $I,J$ |
| Six changed currents | 3 | 1 | 1 | $N(A)$ |

$$
\begin{aligned}
y_{-1}&=d\delta_F,\\
y_0&=x\delta_A+3k\delta_W
 +l(\delta_L+\delta_M-\delta_{P_+}-\delta_{P_-})
 +a(\delta_X+\delta_Y).
\end{aligned}
$$

All remaining entries, including both lags at A and W, are zero. One stock covers every mark and pulse in its comparison. The two changed currents test whether the reduced exact menu permits delivery at the limit of the bound. The six test a different question, whether recognition can keep **both** labels at A. The choices follow by moving the return sum from $k$ to $k+2x-1$ inside the middle response interval, or to $k+6x-3$ to change the level by two before subtracting $x$.

**First update.** The exact current field at 1 is

$$
f=k\mathbf1_{N(W)}+x\mathbf1_R-d\delta_F .
$$

Each of I and J sees $x+l$ from A and its axial helper. The four other neighbours see $x+a$ from A and, when present, X or Y, with an extra $3k$ at E. At F the lag also subtracts $d$. This gives the displayed field there.

For the exterior check, two distinct even sites can feed the same neighbour only at distance two. X and W share E, already counted with A. Their only other meeting is at $W+v$, where adding one leaves $G(3k)$ unchanged. L meets each negative unit at C and at $L\pm u$. The two negative units meet only at C. The net there is $-l$, giving zero. All other helper inputs outside the listed contacts are isolated units or zero. Thus there are no omitted first currents. Even and odd refer to the parity of the coordinate sum. Even sites alone can have current at 0 and 2, odd sites at 1 and 3.

## 2. Separate services and then joint operation

First remove the H and C requirements. Blank helpers give $y_1(A)=0$, $y_2(A)=\alpha-x$ on every start. They deliver no mark to either H or C. Both stay blank through 3, missing every required one if those demands are restored.

Next drop only the demand at A at 2. Use the two-current stock. The following write and act calculation also applies to the six-current stock.

* H is blank through 1. Only I and J among its six neighbours have nonzero possible first currents, both $x$. H has zero lag at the write. Thus $y_2(H)=G(2x)=x$. At 3 its incoming sum and subtracted lag vanish. The pairs at 2 and 3 are $(0,x)$ and $(x,0)$.
* C is blank through 2. Of its six inputs at 2, H carries $x$, L carries $G(x)-1=-1$, and each $P_\pm$ carries $1$ from its negative initial current. The sites $C-v,C-z$ carry zero. C subtracts zero. Thus $y_3(C)=G(x+1)=x$. This is the first start for one and silence throughout for zero.

Now keep **both** services on the very same preparations. Write $t=y_2(A)$. All have $y_1(A)=y_3(A)=0$. The sum of the first currents entering A is $k+|R|x-d$.

| Stock | $t$ | Mark 0, in order $k=0,5,6,7$ | Mark 1, same order |
|---|---|---|---|
| Blank helpers | $\alpha-x$ | $0,2,2,2$ | $-1,1,1,1$ |
| Two changed currents | $G(k+2x-1)-x$ | $0,1,2,2$ | $-1,1,1,2$ |
| Six changed currents | $\alpha+x-1$ | $-1,1,1,1$ | $0,2,2,2$ |

All classify by $t\ge1$ without a miss. With two changed currents the only calibration misses are $(x,k)=(0,5),(1,7)$. Removing the outer strengths therefore permits the full reduced service. Mark one and zero collide at A for each of those two strengths considered separately. With six changed currents every exact level differs. Yet $x=(t+1)\bmod 2$ and $p=\mathbf1_{t\ge1}$ give one decoder for both labels. Equivalently the reference level is $4p-1-t$. These are information statements. No physical conversion of the level or external comparator is supplied.

## 3. Controls at the actual contacts

**Pulse.** The sole two-edge route from W to A goes through E. Replace $y_1(E)=k+ax$ by its absent-pulse value $ax$, holding the other five inputs and source lag $x$ fixed. All three return their absence column, losing every present indication. The other five neighbours of W still carry $k$. The return at W itself changes from $G(6k+ax)-3k=-k$ to $G(5k+ax)-3k$. H and C are unchanged. Replacing E by its own value reproduces every nominal response.

**Mark.** On the two live stocks the shortest routes to H use I and J. Restore either of their first currents to its mark-zero value while keeping the other inputs fixed. On mark one the remaining drive gives $G(1)=0$. Restoring both gives zero too. H and C now both miss all ones, with silence preserved on zero. Of the three shortest paths to C, the one avoiding H goes through I and L. The L current stays $-1$ whether I carries zero or one. No later path is timely.

For comparison restore all six first neighbours of A to their mark-zero values at the same pulse. Keep the actual source lag $x$, so its direct path remains. This also removes all ones at H and C. If $j$ changed entries are restored the source level becomes $G(k+(|R|-j)x-d)-x$. Here are all mark-one rows in the same pulse order. Every mark-zero row stays nominal.

| Stock | I or J alone | I and J | All six |
|---|---|---|---|
| Blank helpers | $-1,1,1,1$ | $-1,1,1,1$ | $-1,1,1,1$ |
| Two changed currents | $-1,1,1,1$ | $-1,0,1,1$ | $-1,0,1,1$ |
| Six changed currents | $0,1,2,2$ | $-1,1,1,2$ | $-2,0,0,0$ |

Thus removing both routes can itself break recognition on the two-current stock. On the six-current stock the other four returns preserve recognition when only the two routes are removed. Removing all six misses every present pulse on mark one.

**Use.** At cut 2 replace only the H current by either valid bit $b$. Keep its lag zero, the five other currents into C, the C lag and appointment fixed. Both live stocks give $G(1+b)=b$ for every $x,k$. This includes the sham $b=x$ and removal $b=0$. In particular, at fixed delivered $b$, changing the earlier copies at I, J and the source lag by varying $x$ cannot redirect C. The same other five inputs persist after the route suppressions. With blank helpers C instead gives $G(b)=0$ and cannot act on a one. A valid zero and failed delivery to blank are indistinguishable here.

**Downstream sensitivity.** Even an unbooked load can respond to a level. On the two-current stock, F at 3 receives $t$ from A and five zeros. The axial neighbour beyond F sees only $-1$ at 1, and the four diagonals see $-1$ with at most one added unit. Thus $y_3(F)=G(t)+1$. At $x=0,k=5$ this gives one, while the reference input two at the same load would give two. F also gives one on absence. No F output is required, and C cannot receive $t$ by 3. These rows establish sensitivity without establishing a task that needs calibration.

## 4. Who can read what

Use [M1–M3 and the pair criterion](../meas-rec-914-20261206/lean/MeasRec.lean#L21-L56) on each live stock with label $x$, target the A pair and complement the full remaining field. A fixes the label at release. With $k$ fixed, that complement, including all stock and the specified older slice outside A, admits both labels. Every initial view within it has full variation. Both labels occur. H's own history through 1 and C's through 2 are blank. None of these views can decode the mark. Earlier preparation histories beyond these inputs are unsourced.

H meets M1 at 2 and M2 through 3. One reader without a clock can sum the pair at either cut. C meets M1 at 3 with only that cut assessed for retention. Both meet M3. The full complement at 1 already contains copies. I and J each hold $x$. A itself retains $x$ in its lag. Including I or J in the observer advances first acquisition. With six changed currents, each neighbour except E suffices on its own at 1, adding back the known offset at F. E carries $k+x$, so six can come from either mark. E does reveal pulse presence on all three stocks by a threshold of five. A changed coordinate alone need not decode the mark.

For [AccessEvent](../meas-move-914-20261207/lean/MeasMove.lean#L40-L54), H as reader at 0 with delay two gains $(0,x)$, a function of its old pair and A's. From cut 1 with delay one, either I or J as holder suffices for screening. So does the A lag, even though the actual last inputs are I and J. C as reader at 2 with delay one gains $(0,x)$ from H's pair and its own blank pair. Both readers lack the distinction at their respective earlier cuts. Taking H as constant holder over 2–3 and admitting C gives D2. The valid input swap above tests actual use beyond screening.

For pulse presence, W is the target and the initial complement at fixed $x$ admits all four pulses. The W lag at 1 still stores $3k$. A has no pulse information through 1. Its later pair is a function of the two initial pairs at A and W on the given stock. This gives the corresponding access event with delay two. A meets the acquisition and retention tests through 3, using the pair sum for $t$ at either cut. The whole-state analyst can always use the named records where they survive. No such pooled transcript is granted to the apparatus.

## 5. Full trajectories and cost

For an exact specification of the residual fields, take $f$ as above with any indicated first-current replacements. For every site $s$ put

$$
h(s)=G\left(\sum_{i\sim s} f(i)\right)-y_0(s).
$$

For the H control alone overwrite $h(H)$ by $b$. The complete pairs at 1, 2 and 3 are respectively

$$
(y_0,f),\qquad(f,h),\qquad
\left(h,\ s\mapsto G\left(\sum_{i\sim s}h(i)\right)-f(s)\right).
$$

This gives all propagated side effects with no background reset. Magnitudes at cuts $-1,0,1,2,3$ in the current slice are bounded by $3,21,8,37,82$ respectively, using six inputs at each step. No centring correction occurs on these fields. Outside the union of radius-three lattice balls around $A,W,F,L,M,P_+,P_-,X,Y$, every pair through 3 is zero by induction. The same reserve of two 16-bit slots per site in that union suffices for all stocks, including every idle slot. The two live stocks occupy four and six fixed helper currents respectively, plus one fixed lag each. There is no separate clock, stochastic tape, reset, backup device or disposal operation. The residual pairs remain in the field. No physical energy is assigned to these heights.

All edits are diagnostics. Pulse suppression displaces $k$ units at E, each restored changed face displaces $x$ units and H replacement displaces its original bit. No supplier, sink or physical switch for these edits is demonstrated.

**Matched earlier supply.** As in the [unused-field](../measurement-return-914/RESULT.md#L5-L24) and [routable-power](../recovery-options-914/RESULT.md#L5-L20) controls, keep the load even when replacing a record. At the H write compare two equal 16-bit current slots, H and a dummy, each with blank lag. Require the live write $w$ and an independently delivered earlier copy $b=x$ on both arms, with identical propagation, return currents, timing and no spare output. Assign $(w,b)$ on the live arm and $(b,w)$ on the supplied arm. The dummy takes the displaced value. At equal inputs these assignments agree and the discrepancy at A would persist.

This last comparison specifies what must be paid for. It lacks a forward implementation. A prior copy outside A at release violates full variation. H must be blank through 1. The actual earlier copies at 1 already feed the common evolution. Diverting one can change both the write and the return, as the suppression rows show. No independent delivery with the same load, timed selection and matched dummy is provided by these rows. Consequently there is no attribution of a necessary cost to acquiring information itself.
