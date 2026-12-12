# Sharp readiness-conditioned prediction on the ternary four-cycle

The complete early and late-only calibration laws fix the ready rate at \(1/3\) and leave a range of possible ready-branch predictions. At entropy budget \(d\) bits, the sharp range for the probability of one specified ternary outcome is \([L(d),U(d)]\), given by two inverse branches of the same binary-entropy expression. The sharp total-variation diameter of the ready-branch law is \(U(d)-L(d)\). The lower endpoint reaches zero at \(\log_2 3-4/3\) bits. The upper endpoint reaches one, and the diameter reaches one, at \(\log_2 3-2/3\) bits. Explicit stock laws attain these bounds and provide the diagnostic on both ready and unready paths. The result concerns the stipulated stock family and ideal reads. Physical measurement sourcing remains **NOT PASSED**.

## Execution record

The owner approved the plan with SHA-256 **5ad0c74c1aa62761340ccd5fa042364ec11083292c61d962eef9445a386309cf**, frozen on #1892 at commit **5db2d3044cb0fb4e4af4319aec224124747c2b11**. Activation assigned the scientific writer at 20:55:21 UTC on 2026-12-10, with a 45-minute paper cap and a cutoff of 21:40:21 UTC. The proof uses hand mathematics and documentary source checks. Computational trials executed were zero. This is the author result for one independent nonauthor review. [Owner authorization](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7600079999) · [Activation](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7600162827) · [Frozen plan](https://github.com/amaybaum/incompleteness/blob/5db2d3044cb0fb4e4af4319aec224124747c2b11/verification/programmes/oi-qm/reconstruction/observer-relative-prediction-914-20261210/PLAN.md#L1) · [Independent plan review](https://github.com/amaybaum/incompleteness/blob/5db2d3044cb0fb4e4af4319aec224124747c2b11/verification/programmes/oi-qm/reconstruction/observer-relative-prediction-914-20261210/PLAN-REVIEW.md#L1) · [Pinned supports](https://github.com/amaybaum/incompleteness/blob/5db2d3044cb0fb4e4af4319aec224124747c2b11/verification/programmes/oi-qm/reconstruction/observer-relative-prediction-914-20261210/SOURCE-CONTROL.md#L1)

## Carrier, preparations and complete records

The initial carrier is \(X=\mathbb F_3^4\times\mathbb F_3^4\) with previous slice \(p\), current slice \(c\), and update \(\Phi(p,c)=(c,Ac-p)\) for the unweighted four-cycle adjacency \(A\). The inverse sends \((p',c')\) to \((Ap'-c',p')\). Put \(C=c_0(0)\), \(Y=c_0(1)\), \(R=\{Y=0\}\) and \(Z=c_2(2)\). The tick-one update gives \(Y=c_1+c_3-p_0\), \(c_1(1)=c_0+c_2-p_1\) and \(c_3(1)=c_0+c_2-p_3\). Hence

\[
Z=c_1(1)+c_3(1)-c_2=2c_0+c_2-p_1-p_3 .
\]

All slot arithmetic is in \(\mathbb F_3\). The change of coordinates \((p,c)\mapsto(c,Y,Z,p_2,p_3)\) is a bijection, since \(p_0=c_1+c_3-Y\) and \(p_1=2c_0+c_2-p_3-Z\). In these coordinates the stipulated stock gives \((c,p_2,p_3)\) the uniform law on six trits independently of the table \(\pi\) of \((Y,Z)\). This table has both marginals uniform on three trits. In original coordinates each phase point has mass \(3^{-6}\pi(Y,Z)\). With \(U_X\) the uniform carrier reference, \(d\geq 0\) the budget, and base-two logarithms,

\[
D(\mu_\pi\Vert U_X)=D(\pi\Vert U_{\{0,1,2\}^2})\le d .
\]

Indeed, each table cell has \(3^6\) phase points with constant density ratio \(9\pi(Y,Z)\) relative to \(U_X\). This expresses the budget on the declared stock itself. [Four-cycle and readiness reference](https://github.com/amaybaum/incompleteness/blob/12734f73291b34cadb9e0b34d8448fee470c9996/verification/programmes/oi-qm/reconstruction/independent-stock-readiness-1147-20261210/RESULT.md#L36) · [Complete-record entropy accounting](https://github.com/amaybaum/incompleteness/blob/d653e6424ecbf370992186a88c4f1b567bf83dfd/verification/programmes/oi-qm/reconstruction/local-entropy-budgets-914-20261210/RESULT.md#L1)

On the frozen schedules, request labels, times and scheduled stops are fixed. The early calibration ends at tick one with the valid trit \(Y\) and readiness status. The late-only calibration ends at tick two with valid \(Z\), and its tick-one readiness is unrequested. The target schedule continues to tick two on both readiness statuses. Its tick-one \(Y\) and readiness flag remain in the record. For each schedule the refusal, missing or invalid data, retention failure, and premature stop records have zero mass in the ideal model. An unready target path at tick one continues with that status recorded, and a valid zero in either trit field remains a valid value. With these metadata understood, the entire positive-mass support and its per-record probabilities are given by the following table, where \(a,y,z\in\{0,1,2\}\). A row with a zero table entry has zero record mass.

| Schedule | Data and status | Probability |
| --- | --- | ---: |
| Early calibration | \(C=a,\ Y=y,\ 1_R=1_{\{y=0\}}\) | \(1/9\) |
| Late-only calibration | \(C=a,\ Z=z\) | \(1/9\) |
| Target | \(C=a,\ Y=y,\ 1_R=1_{\{y=0\}},\ Z=z\) | \(\pi(y,z)/3\) |

The calibrations are on separate attempts with their own declared records. They are equal for every pair of stock laws in the class. In the late-only record there is no readiness-correlated return, flag or timing proxy. A newly readable field or an early intervention on a late attempt requires a separate whole-record comparison. The target record contains the full joint table and distinguishes stocks whenever their tables differ. The conditional prediction of interest is well defined for each \(a\) since \(P(C=a,R)=1/9\). [Frozen record scopes](https://github.com/amaybaum/incompleteness/blob/5db2d3044cb0fb4e4af4319aec224124747c2b11/verification/programmes/oi-qm/reconstruction/observer-relative-prediction-914-20261210/PLAN.md#L18) · [Complete records and the common-menu comparison](https://github.com/amaybaum/incompleteness/blob/fe0d1b93f8db7645a5ec7b6df3e908cd1630b49e/verification/programmes/oi-qm/reconstruction/hobs-operational-sufficiency-914-20261202/1-PREDICTIVE.md#L7-L46)

## Exact entropy cost and sharp bounds

Let \(q_z=P(Z=z\mid C=a,R)=3\pi(0,z)\), which is independent of \(a\). For every ternary probability vector \(q\) the column constraints leave \(\pi(1,z)+\pi(2,z)=(1-q_z)/3\). At fixed \(q\), the entropy deficit is minimized by splitting this residual equally between the two unready rows. To see this, in each column the two unready terms have the form \(s\log_2(9s)+t\log_2(9t)\) with \(s+t\) prescribed. Convexity gives the minimum at \(s=t\), uniquely on a column with positive residual. A zero residual forces both entries to zero. The equal split is feasible in all columns at once because the unready rows each sum to \((3-\sum_z q_z)/6=1/3\). The minimizing table is therefore

\[
\pi_q(0,z)=\frac{q_z}{3},
\qquad
\pi_q(1,z)=\pi_q(2,z)=\frac{1-q_z}{6}.
\]

Write \(h(t)=-t\log_2 t-(1-t)\log_2(1-t)\), with zero terms defined by continuity. Using \(P(Y=0)=P(Z=z)=1/3\), the exact minimum is

\[
\begin{aligned}
D_{\min}(q)
&=\frac{1}{3}\sum_z\left[q_z\log_2(3q_z)
 +(1-q_z)\log_2\!\left(\frac{3(1-q_z)}{2}\right)\right] \\
&=h(1/3)-\frac{1}{3}\sum_z h(q_z).
\end{aligned}
\]

This characterizes the entire feasible \(q\) set at budget \(d\). Every admitted table must pay at least \(D_{\min}(q)\), and \(\pi_q\) attains it on the original phase space using the coordinate construction. The minimization charges the two unready rows and maintains the calibrated diagnostic marginal alongside the ready row.

Fix \(q_0=x\). Concavity of \(h\) maximizes \(h(q_1)+h(q_2)\) at \(q_1=q_2=(1-x)/2\). Thus the least deficit for a prescribed event probability \(x\) is

\[
g(x)=h(1/3)-\frac{h(x)+2h((1-x)/2)}{3},
\qquad 0\le x\le 1.
\]

It is attained by the table \(\pi_{q(x)}\) for \(q(x)=(x,(1-x)/2,(1-x)/2)\). On \(0<x<1\), \(g'(x)=[h'((1-x)/2)-h'(x)]/3\) and \(h'\) is strictly decreasing. Consequently \(g\) decreases to zero on \([0,1/3]\) and increases from zero on \([1/3,1]\). Direct evaluation gives \(d_-:=g(0)=h(1/3)-2/3=\log_2 3-4/3\) and \(d_+:=g(1)=h(1/3)=\log_2 3-2/3\). The exact endpoints follow:

\[
\begin{aligned}
L(d)&=
 \begin{cases}
 \text{the unique }x\in[0,1/3]\text{ with }g(x)=d,&0\le d<d_-,\\
 0,&d\ge d_-,
 \end{cases}\\
U(d)&=
 \begin{cases}
 \text{the unique }x\in[1/3,1]\text{ with }g(x)=d,&0\le d<d_+,\\
 1,&d\ge d_+.
 \end{cases}
\end{aligned}
\]

Every \(x\in[L(d),U(d)]\) is realized. At \(d=0\) the only stock is uniform, both endpoints are \(1/3\), and the diameter is zero. For any \(d>0\) the interval has positive width. The lower endpoint has actual deficit \(g(L(d))=\min(d,d_-)\) and the upper has \(g(U(d))=\min(d,d_+)\) in the minimizing tables. At the two saturation values the ready vectors are respectively \((0,1/2,1/2)\) and \((1,0,0)\).

For two ternary probability vectors, total variation is the largest absolute difference at a singleton. Each nontrivial event is a singleton or its complement. Outcome symmetry puts each singleton probability in \([L(d),U(d)]\). The two ready laws \(q(L(d))\) and \(q(U(d))\) differ by \(U(d)-L(d)\) at outcome zero, so the upper bound is sharp. This uses comparison across stock laws in the same calibrated family and under the same update. [Frozen target](https://github.com/amaybaum/incompleteness/blob/5db2d3044cb0fb4e4af4319aec224124747c2b11/verification/programmes/oi-qm/reconstruction/observer-relative-prediction-914-20261210/PLAN.md#L18)

## Attaining joint records and equal-deficit control

For each endpoint \(x=L(d),U(d)\), the actual joint \((Y,Z)\) table, with rows \(Y=0,1,2\) and columns \(Z=0,1,2\), is

\[
\pi_{q(x)}
=\frac{1}{12}
\begin{pmatrix}
4x&2(1-x)&2(1-x)\\
2(1-x)&1+x&1+x\\
2(1-x)&1+x&1+x
\end{pmatrix}.
\]

On each run of the target at fixed \(C=a\), this is the full read law with the metadata specified above. The whole target atom including \(C=a\) is one third of the corresponding cell. At fixed \(C=a\) the unnormalized ready law on \(Z\) is \(q(x)/3\), and the combined unnormalized unready law is \((1-q(x))/3\), with the two unready readings \(Y=1,2\) preserved by the displayed table. The combined unready conditional law is \((1-q(x))/2\). Pooling readiness gives \((1/3,1/3,1/3)\) exactly. For the endpoint pair put \(\delta=U(d)-L(d)\). Half the sum of absolute record-mass differences contributed by the ready row is \(\delta/3\), by each unready row is \(\delta/6\), and over the whole target record is \(2\delta/3\). Summing across \(C\) leaves those same values because all three start values carry the same conditional comparison and weights \(1/3\). These are scores for the chosen attaining pair.

For a stock with the upper ready vector \(q(U(d))\), also take the table with columns zero and one exchanged. This changes the stock preparation while the physical read \(Z\) and its labels stay fixed on both arms. The calibrations, readiness mass and actual deficit \(g(U(d))\) agree. The ready vectors differ by total variation \((3U(d)-1)/2\), which is positive for any \(d>0\). The exchanged table supplies the complete joint record with the same ready and unready accounting. At \(d\ge d_+\) the two upper-stock permutations have disjoint ready outcomes, so they also achieve the full diameter at equal actual deficit. For \(0\le d\le d_-\), the original lower and upper minimal-cost tables already have equal actual deficit. [Equal-cost comparison requested in the plan](https://github.com/amaybaum/incompleteness/blob/5db2d3044cb0fb4e4af4319aec224124747c2b11/verification/programmes/oi-qm/reconstruction/observer-relative-prediction-914-20261210/PLAN.md#L22)

## Independent controls and dependence

The wave update propagates separately along parities of site plus tick. Both the neighbour terms at tick \(t\) and the site's memory at \(t-1\) have the same parity as the destination at \(t+1\). For the declared records \(Y\) depends on \(p_0,c_1,c_3\) in parity one, and \(C,Z\) depend only on the parity-zero sector. Restricting the stock to independent sectors makes \(Y\) independent of the pair \((C,Z)\). Because the calibration fixes \(P(Z=z\mid C=a)=1/3\), the ready law is then uniform and the width is zero for every budget. Uniform stock is an allowed instance. In the unrestricted comparison the indicator covariance at fixed \(C=a\) is

\[
\operatorname{Cov}\big(1_R,1_{\{Z=z\}}\mid C=a\big)
 = \frac{q_z}{3}-\frac{1}{9}.
\]

This covariance and the conditional range can vary while the two sectors evolve independently. They reflect the supplied cross-sector stock law. Conditioning on the tick-one state changes predictive weights, and the proof uses no changed request path into the diagnostic. [Parity-sector advisory](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7598064866) · [Related equal-cost stock contrast](https://github.com/amaybaum/incompleteness/blob/dc46d7598d5b7e5e3818429b9f47b5dffb63538e/verification/programmes/oi-qm/reconstruction/reciprocal-coexistence-914-20261210/RESULT.md#L1)

- **Autonomous trits.** Use independent uniform initial trits \(r,z\), fixed clock and the reversible update \((r,z)\mapsto(r+1,z+1)\) mod three. The early readiness flag is \(1_{\{r(1)=0\}}\) and the late diagnostic is \(z(2)\). Each underlying \((r(1),z(2))\) pair has mass \(1/9\). Summing according to the flag gives, for each diagnostic, an unnormalized ready mass \(1/9\) and unready mass \(2/9\) in the target record. The conditional ready law is uniform, and the readiness–diagnostic indicator covariance is zero. This checks zero width for the matched product-stock control independent of the wave update.
- **Retained and fresh XOR reference.** Keep the archived control's fixed binary source arm \(b\), independent fair reference bit \(R_{\mathrm{ref}}\) and held signal \(S=b\oplus R_{\mathrm{ref}}\). Its reference follows \(W_1=R_{\mathrm{ref}}\oplus K_1\) and \(W_2=W_1\oplus K_2\). The two kicks have fair marginals and are independent of the reference. They are independent in the fresh context and identical in the retained context. The early pair is uniform in both source arms in both contexts, with the declared readiness, valid and clock fields fixed. The late-only schedule has no age-one contact. The fresh late pair stays uniform in both arms. The retained late pair has \(W_2=R_{\mathrm{ref}}\) and therefore \(S\oplus W_2=b\). Each arm assigns \(1/2\) to its two parity-matched pairs, while the other arm uses different pairs. The matching early control thus allows a late contrast of one in total variation. It depends on correlation of the retained kicks with the same reversible update, subject to the source's separate preparation, clock and record qualifications. [Archived XOR control](https://github.com/amaybaum/incompleteness/blob/d353d5e25b9051a453104a38de7927a50ed0d779/verification/programmes/oi-qm/reconstruction/hobs-causal-reference-resource-914-20261202/2-ACCESS.md#L46-L71)

## Evidence boundary

The sharp range is for the single four-cycle, read model and stock family fixed in the plan. The earlier readiness comparison varies the ready probability, the entropy-budget result gives contraction and equality conditions, and PREP-MIN minimizes the stock cost of a fixed target history on a different carrier. The increment here is the attained prediction range under matched ready mass and both matched complete calibration laws. Once the target joint law is fixed, its conditional predictions are fixed on positive-mass branches, as in existing predictive sufficiency and passive-history results. This proof used finite conditional laws on objective phase points. The external comparison has the scope documented in the frozen plan. [Readiness comparison](https://github.com/amaybaum/incompleteness/pull/1887) · [Entropy-budget comparison](https://github.com/amaybaum/incompleteness/pull/1888) · [PREP-MIN scope](https://github.com/amaybaum/incompleteness/pull/1227) · [Passive-history result](https://github.com/amaybaum/incompleteness/pull/1885) · [Frozen analytical comparison](https://github.com/amaybaum/incompleteness/blob/5db2d3044cb0fb4e4af4319aec224124747c2b11/verification/programmes/oi-qm/reconstruction/observer-relative-prediction-914-20261210/PLAN.md#L5)

The physical comparison stops at sourcing selectable, attainable common-cut preparations with the specified joint stock laws and matched accessible labels. Its further prerequisites are a readable readiness flag that persists, a qualified fixed clock and read schedule with disturbance accounted for, and a joint record that follows both ready and unready paths, including actual failures and side returns. These assumptions specify an ideal paper interface. A physical selection principle for the stock law and a sourced report-mediated intervention remain open. Physical measurement sourcing remains **NOT PASSED**. [Accountable sourcing gate](https://github.com/amaybaum/incompleteness/issues/914) · [Readiness sourcing disposition](https://github.com/amaybaum/incompleteness/blob/12734f73291b34cadb9e0b34d8448fee470c9996/verification/programmes/oi-qm/reconstruction/independent-stock-readiness-1147-20261210/RESULT.md#L1)
