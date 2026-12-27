# OBS-NATIVE — Early recovery bounds delayed first access

**Paper result.** If a common decoder approximately recovers the receiver boundary from complete pre-use records, and a common conditional law approximately predicts later records, the late contrast is bounded by the early contrast plus the recovery and screening errors in the two arms. Exact recovery and screening rule out delayed first access with matched histories within this class. Physical measurement sourcing remains **NOT PASSED**. [Accepted plan](https://github.com/amaybaum/incompleteness/blob/4575169c4cec99fcf44be70fe7b9ce4c99c879f3/verification/programmes/oi-qm/reconstruction/hobs-operational-sufficiency-914-20261202/PLAN.md#L50-L78) · [Plan acceptance](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7337555810) · [Execution authority](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7338865093)

**Goal link (§A.47).** For OI–QM reconstruction under #914, determine whether a native handoff can keep a source distinction unavailable to the consumer until the held value is used. This serves O-ACC/O-REC and the preparation-and-measurement obligation O-INS. [Accountable Issue](https://github.com/amaybaum/incompleteness/issues/914)

## Matched handoff and assumptions

Compare \(a=(b,m)\in\{0,1\}^2\) with common ready law, clock, read menu, deadline and resource budget, under one native evolution with a fixed acquisition, hold and use schedule. Write \(H\) for the complete pre-use consumer record, \(C\) for the specified finite joint receiver boundary at the end of the hold before use, and \(Y\) for the subsequent consumer record. The laws include every intended attempt, with accessible side records, timing, partial outcomes and failures. A stage that is never reached can carry an absent entry. The matching criterion compares the joint laws of \(H\) over all four arms. The intended use should distinguish \(b=0,1\) at \(m=0\), with that source contrast suppressed at \(m=1\). A use witness requires a contrast in the intended read beyond differences in failure flags. [Predecessor matching and trajectory requirements](https://github.com/amaybaum/incompleteness/blob/3dd5ebf2a2f23a61a230e410fd737b02b9defd60/verification/programmes/oi-qm/reconstruction/hobs-causal-reference-resource-914-20261202/PLAN.md#L17-L45)

Let \(P_a\) be the law of \((H,C,Y)\) in arm \(a\), with superscripts denoting marginals. The decoder \(D(\widehat c\mid h)\) is common to the arms and uses the admitted early record and qualified resources. In the experiment that samples \((H,C)\) under \(P_a^{HC}\) and then draws \(\widehat C\) using \(D(\cdot\mid H)\), require \(\Pr_a(\widehat C\ne C)\leq\delta_a\). For screening, a common probability kernel \(K(y\mid h,c)\) yields the joint prediction \(Q_a(h,c,y)=P_a^{HC}(h,c)K(y\mid h,c)\). Require an independently established bound \(\operatorname{TV}(P_a,Q_a)\leq\epsilon_a\) on the full joint error in each arm. These qualifications concern the actual schedule. They require access to the diagnostic within its declared budget and screening of the joint later feeds, including retained copies, previous slices and references. Separate calibration needs a disturbance account to qualify that schedule. [Joint feed requirements](https://github.com/amaybaum/incompleteness/blob/81c97febd6cff6045f4ac946123821da3b5008bf/verification/programmes/oi-qm/reconstruction/hobs-causal-reference-resource-914-20261202/3-RESOURCE.md#L28-L41)

## Bound from the early record

Use total variation as the maximum absolute probability difference over events. The decoder coupling gives
\(\operatorname{TV}(P_a^{HC},\mathcal L_a(H,\widehat C))\leq\delta_a\), since the two pairs in the coupling can differ only when \(\widehat C\ne C\). Define the common channel
\[
T(y\mid h)=\sum_c D(c\mid h)K(y\mid h,c).
\]
Fixed common rows can be assigned on unoccupied pairs. Applying \(K\) to \(P_a^{HC}\) gives \(Q_a^Y\), and applying it to \(\mathcal L_a(H,\widehat C)\) gives \(P_a^H T\). Total variation contracts under a probability kernel. For any output event the corresponding kernel probability is a function of the input taking values in \([0,1]\). Its expectation difference is at most the input total variation, by separating the positive and negative parts of the input law difference. Thus \(\operatorname{TV}(Q_a^Y,P_a^HT)\leq\delta_a\). Marginalizing the joint screening error and using the triangle inequality gives
\[
\operatorname{TV}(P_a^Y,P_a^H T)\leq\epsilon_a+\delta_a.
\]
The triangle inequality across arms and contraction through the common \(T\) now give
\[
\operatorname{TV}(P_a^Y,P_{a'}^Y)
\leq\operatorname{TV}(P_a^H,P_{a'}^H)
+\delta_a+\delta_{a'}+\epsilon_a+\epsilon_{a'}.
\]

An intended use event is part of the complete \(Y\) record, so its contrast is bounded by the same ceiling. In particular, a source contrast between the active arms under exact recovery and screening requires a difference in their pre-use record laws. When all four histories match exactly and the errors vanish, every later record law agrees. With nonzero errors, a late contrast above the ceiling rules out the joint qualifications used for that comparison. Evidence about the cut and the native interactions is still needed to locate which qualification fails.

## Classical accessible-copy control

In the approved control the held bit, early register and use register start blank. Toggle the hold by \(b(1-m)\), then XOR its value into the early register before use. After the hold, XOR the same held value into the use register. Each map is reversible with its control bits retained. On the ideal schedule, readiness, timing and completion fields are fixed and failure bins have zero mass. The admitted early register and later use register both contain \(b(1-m)\). With the held bit as \(C\), the early register gives an exact diagnostic and the later copy gives exact screening. In the active arms the early and late contrasts are both one. In the masked arms both vanish. The early record thus defeats all-four matching and the required replay exclusion.

The XOR update traces the recorded copy to the hold. The read menu makes that copy available early. Actual acquisition by the consumer requires evidence that it performed the read or received the record. Causal replay requires a further trace from early acquired information into use. In this control the later XOR takes the held bit as its operand. [Approved copy control](https://github.com/amaybaum/incompleteness/blob/4575169c4cec99fcf44be70fe7b9ce4c99c879f3/verification/programmes/oi-qm/reconstruction/hobs-operational-sufficiency-914-20261202/PLAN.md#L76)

## Retained XOR control for screening

Use the reviewed late-only schedule. The held signal is \(S=b\oplus R\) for a fair reference \(R\), and the internal reference after the first kick is \(W_1=R\oplus C_1\). The early pair \((S,W_1)\) is uniform in each arm. A fresh second fair kick gives a uniform later reference even conditional on that pair. A retained kick, \(C_2=C_1\), gives \(W_2=R=S\oplus b\). The pooled transitions \(W_1\) given \(R\) and \(W_2\) given \(W_1\) are fair in both contexts, including when each arm is pooled separately. The late retained read has unit contrast because its records have parity \(b\).

A common late prediction based on the early pair requires a common row on each occupied pair. With retained kicks and given \((S,W_1)\), the late row for \(W_2\) depends on the arm. The complete ideal read includes the two late slots with fixed schedule and status fields. For the pooled fair prediction the conditional row error is \(1/2\) at every early pair, giving full-joint error \(1/2\) in each arm when keeping the early pair and predicting the late read. This follows from the stipulated kick laws. Thus exact screening fails for the pooled calibration. The early pair in this argument is a candidate boundary along the late-only evolution. The approved late-only schedule contacts \(S,W_2\) at age two. Qualification of an early contact is a separate requirement. [Reviewed schedules, conditional rows and full-pair errors](https://github.com/amaybaum/incompleteness/blob/81c97febd6cff6045f4ac946123821da3b5008bf/verification/programmes/oi-qm/reconstruction/hobs-causal-reference-resource-914-20261202/2-ACCESS.md#L46-L71)

## Physical admission

The earlier compact-ring result gives matched listed site histories and a local held-value path. A separately readable early controller choice would defeat matching in the tested geometry. Qualification of that read is open. The present obstruction concerns handoffs with a qualified recoverable receiver boundary and jointly screened later inputs. A physical test first needs matched ready preparations and a sourced native schedule. It then needs a qualified read menu, record origins, early recovery and joint screening bounds, and a trace linking acquisition and retention to the intended use while checking alternative routes. These are qualification obligations for #914. [Earlier ring finding and sourcing stop](https://github.com/amaybaum/incompleteness/blob/81c97febd6cff6045f4ac946123821da3b5008bf/verification/programmes/oi-qm/reconstruction/hobs-causal-reference-resource-914-20261202/1-NATIVE.md#L73-L97)

The paper implication and two controls complete this test. Operational attribution remains **INCONCLUSIVE** at the first physical gate. H-OBS remains a research question. Physical measurement sourcing remains **NOT PASSED**, OBS-EMPIRICAL is closed as **INCONCLUSIVE**, and QX-4a remains blocked.
