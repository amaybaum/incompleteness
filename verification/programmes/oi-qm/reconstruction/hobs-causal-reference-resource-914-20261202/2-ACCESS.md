# OBS-ACCESS — Reference degradation and recovery

**Paper result.** Under the declared closure and complete-record conditions, calibrated reference degradation bounds late distinguishability by the contraction of the early pair contrast plus two full-pair errors. The matched XOR control gives identical pooled one-step reference laws in both contexts. The retained kick recovers unit late contrast and violates conditional closure. Physical measurement sourcing remains **NOT PASSED**. [Accepted plan](https://github.com/amaybaum/incompleteness/blob/3dd5ebf2a2f23a61a230e410fd737b02b9defd60/verification/programmes/oi-qm/reconstruction/hobs-causal-reference-resource-914-20261202/PLAN.md#L49-L81) · [Owner execution authority](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7336927076)

## Masked pair and complete records

Fix the source arm \(b\in\{0,1\}\), a common fair reference bit \(R\), and the held signal \(S=b\oplus R\). The reference \(W_j\) at read age \(j=1,2\) has finite resolution and may include an unavailable-reference outcome. Use separate attempts at the two ages, with a common deadline, two observation contacts and two primary slots per attempt. Write \(P_j^b=\mathcal L(S,W_j\mid b)\) and \(D_j=\mathrm{TV}(P_j^0,P_j^1)\), where total variation on a finite alphabet is half the sum of the absolute differences of the probabilities.

The full accessible outcome \(Y_j\) includes the copied data, reachable earlier and side records, readiness, clocks, and invalid, partial or failed records. The comparison uses every intended attempt. The assumed read model is one arm-independent channel \(Q_j(y\mid s,w)\) such that \(\mathcal L(Y_j\mid b)=P_j^b Q_j\). Each \(Q_j\) includes the failure outcomes and all other reachable records. The proof applies if this representation holds for the complete attempt law. An unaccounted record or an unqualified masked pair on failed attempts leaves that premise open. Deterministic schedule labels add no arm contrast at a fixed age. Variable timing or failure records need the same boundary check as other data.

For the exact masked comparison, suppose \(A_j(w\mid r)=\Pr(W_j=w\mid R=r,b)\) is common to both arms on the full preparations. Then
\[
 P_j^b(s,w)=\tfrac12 A_j(w\mid s\oplus b),\qquad
 D_j=\tfrac12\sum_w |A_j(w\mid 0)-A_j(w\mid 1)|.
\]
The identity follows by taking the absolute difference of the two arm laws at each \(s,w\) and summing over the two values of \(s\). For equal comparison weights, an ideal read of \((S,W_j)\) distinguishes the arms with success \((1+D_j)/2\) by assigning each outcome to the arm with the larger probability. Thus positive reference contrast is necessary and sufficient for an advantage at this ideal masked interface. A physical read needs to preserve a distinction in its own complete record.

## Bound with independently calibrated degradation

Let \(K(w'\mid w)\) be a proposed common reference transition, with row diameter
\[
 \alpha(K)=\max_{w,v}\mathrm{TV}\bigl(K(\cdot\mid w),K(\cdot\mid v)\bigr).
\]
The predicted full pair at age two is
\[
 \widetilde P_2^b(s,w')=\sum_w P_1^b(s,w)K(w'\mid w).
\]
For its error use \(\epsilon_b\geq\mathrm{TV}(P_2^b,\widetilde P_2^b)\), calibrated independently of the late discrimination score. The held signal has the same early marginal \(m(s)\) in both arms. Under the fair masked preparation this marginal is uniform.

For two probability rows \(a,c\) on the early reference bins, let \(\delta=\mathrm{TV}(a,c)\). Remove their pointwise common mass. If \(\delta>0\), write the normalized residual rows as \(a',c'\), so that \(aK-cK=\delta(a'K-c'K)\). The difference of these residual mixtures is the convex weighted sum of row differences \(K(\cdot\mid w)-K(\cdot\mid v)\) with weights \(a'(w)c'(v)\). This gives \(\mathrm{TV}(aK,cK)\leq\alpha(K)\delta\). When \(\delta=0\) the two output rows coincide.

Apply this inequality at each \(s\) to the two conditional reference laws given \(S=s\). Because \(m(s)\) is common, the joint variation is the \(m(s)\)-weighted sum of the conditional variations. Consequently \(\mathrm{TV}(\widetilde P_2^0,\widetilde P_2^1)\leq\alpha(K)D_1\). The transition leaves \(S\) fixed, so the matched marginal is needed to contract only the reference contribution and bound the full difference this way. Applying the triangle inequality and contraction through \(Q_2\) gives
\[
 \mathrm{TV}\bigl(\mathcal L(Y_2\mid b=0),\mathcal L(Y_2\mid b=1)\bigr)
 \leq \alpha(K)D_1+\epsilon_0+\epsilon_1 .
\]
For the \(Q_2\) step, the absolute difference at each \(y\) is bounded by the sum of the absolute input differences times \(Q_2(y\mid s,w)\). Summing over \(y\) uses the unit mass of each row, including its failure terms.

One way to qualify the errors uses the conditional row \(L_h^b=\mathcal L(W_2\mid W_1=w,R=r,S=s,b)\) on each occupied early case \(h=(w,r,s)\). Here \(W_1\) is the earlier reference value along the late-only evolution, which has no age-one contact. The actual and predicted pairs are sums over the same weights \(p_h^b=\Pr(W_1=w,R=r,S=s\mid b)\), with rows \(L_h^b\) and \(K(\cdot\mid w)\), respectively. The triangle inequality bounds their pair error by
\[
 \mathrm{TV}(P_2^b,\widetilde P_2^b)
 \leq \sum_h p_h^b\,\mathrm{TV}\bigl(L_h^b,K(\cdot\mid w)\bigr).
\]
Exact conditional closure on every occupied case suffices for zero errors. Pooled rows that average over \(R\) and \(S\) need not give this closure. With exact closure, \(D_1=0\) forces zero late record contrast. A zero contrast after an early lossy read \(Q_1\) alone leaves \(D_1\) undetermined. One-to-one relabelings of the reference and record bins permute the sums and row comparisons, preserving the bound.

## Matched reversible XOR control

In both contexts prepare \(W_0=R\), \(S=b\oplus R\), two persistent kick registers \(C_1,C_2\) and two blank binary read slots. The **fresh** preparation makes \(C_1,C_2\) independent fair bits. The **retained** preparation puts the same fair bit in the two kick registers and retains both copies. The kick variables are independent of \(R\) in both preparations. The clock applies the same two updates in both contexts,
\[
 W_1=R\oplus C_1,\qquad W_2=W_1\oplus C_2 ,
\]
with all other carrier registers held. The changed preparation is the joint law of the two kicks. Each context gives the observer only the two contacts for \(S,W_j\) at the selected age. There is no contact to either kick register or to the earlier reference in the late schedule.

For the ideal apparatus, let a clock advance modulo four and keep an age selector fixed. At pre-update ticks zero and one it selects the first and second kick, respectively. At the selected read tick, one or two, it XOR-copies the pre-update \(S,W\) into the two slots before any kick at that tick. Both schedules reach the common deadline after tick two. The ready and valid flags are fixed. In reversal, decrement the clock, undo that tick's kick using the unchanged kick register, then undo the scheduled slot copies using the recovered pre-update values. The complete update is invertible, and \(R\) is recoverable from \(W\) and the applied kicks at either age. Hence the entire carrier still encodes \(b=S\oplus R\) throughout.

Let \(U\) be the fair bit law. In both contexts \(W_1\) is fair conditional on \(R\) and independent of \(R\) in each arm, so \(P_1^b\) is uniform on the four pairs and \(D_1=0\). The pooled transition from \(W_0\) to \(W_1\) has row \(U\) in both contexts. At the second update the fresh kick gives a fair \(W_2\) even conditional on the occupied early cases. The retained kick instead gives \(W_2=R\) on every attempt. Since \(R\) is fair conditional on \(W_1\), the second pooled transition again has row \(U\) in both contexts, even when the pooling is done separately in each arm.

Use \(K(\cdot\mid w)=U\), which has \(\alpha(K)=0\). The ideal slots record the complete declared pair, with the clock, readiness and valid completion fields fixed by the schedule. The outcome law includes the failure bins with zero mass in these ideal attempts.

| Preparation | Conditional second row given \((W_1,R,S,b)\) | Full-pair error in each arm | Late record TV |
| --- | --- | --- | --- |
| Fresh kicks | \(U\) | \(0\) | \(0\) |
| Retained kick | \(\delta_R\) | \(1/2\) | \(1\) |

The fresh pair remains uniform. In the retained case, \(S\oplus W_2=b\), giving mass \(1/2\) at each of the two pairs with parity \(b\) and zero at the other two. The two arms have disjoint support in the late slots. Relative to the predicted uniform pair, the four absolute differences are \(1/4\) each, giving the stated error. This error is also obtained from the known conditional row discrepancy \(\mathrm{TV}(\delta_R,U)=1/2\) before comparing the late arm records. Thus setting the errors to zero solely on the basis of the pooled calibration would falsely exclude the retained recovery. The later observable difference comes from the correlation of the two kicks. At age one the complete carrier already holds the data that permit recovery.

## Scope and first physical stop

The earlier paired and serial observations agree with the single-age identity above with \(S=y_1=b\oplus Z\), \(R=Z\) and \(W=x_1\). The serial schedule accesses that same \(S\) after its transport to \(x_2\). The contemporaneous-reference control chooses \(W=Z\) by a different contact. The earlier single-port recovery uses evolving carrier coordinates. Applying a degradation bound across any of those schedules requires a matching held signal and a calibrated transition for the selected reference. [Prior observations and physical boundary](https://github.com/amaybaum/incompleteness/blob/f56f86a5a8aa9fff6371dc497895ab080f4ec488/verification/programmes/oi-qm/reconstruction/hobs-native-access-memory-914-20261202/2-ACCESS.md#L33-L62)

The first physical gate is independent sourcing of matched arm and readiness preparations and a held masked signal with calibrated reference preparations at both ages. The ideal control supplies those inputs and clock operations as mathematical conditions. Physical application also requires an independently specified clock and matched deadline, full failure-inclusive record accounting, and a side-record boundary that qualifies \(Q_2\) and the calibrated \(K,\epsilon_0,\epsilon_1\). The calibration preparations are separate from the scored attempts. A probe of the earlier reference must account for its disturbance before conditional rows from calibration can qualify the late-only schedule. Under such qualification an excess over the bound tests the joint calibration and boundary. Agreement alone can occur with closed or correlated evolution.

The bounded paper derivation and matched control stop here. H-OBS remains a research question. Physical measurement sourcing remains **NOT PASSED**. OBS-EMPIRICAL is closed as **INCONCLUSIVE**, and QX-4a is blocked. This control is classical. Quantum specificity would require a separate witness under physically available operations.
