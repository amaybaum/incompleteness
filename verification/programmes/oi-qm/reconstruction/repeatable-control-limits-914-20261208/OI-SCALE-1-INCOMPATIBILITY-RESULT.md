# Measurement gains and disturbance through a shared readout route

A classical receiver whose complete preparation-dependent input crosses through one binary value obeys \(g_Z+g_X^Z\le1\) under the common calibration refinement. If its full receiver input is within mean total variation \(\bar\delta\) of that model, the same downstream policy obeys \(g_Z+g_X^Z\le\min\{2,1+2\bar\delta\}\). The balanced qubit benchmark has gain sum \(\sqrt2\). A second classical contact permits unit gains on both reads and preserves the calibrated \(X\) law. These comparisons expose which readout limitations follow from the specified physical access model. They leave native implementation and the source of quantum incompatibility open. [Exact accepted plan and review](https://github.com/amaybaum/incompleteness/issues/1838#issuecomment-7532221406) · [Execution decision](https://github.com/amaybaum/incompleteness/issues/1838#issuecomment-7532340091)

## Calibration, complete records and disturbance

Use the stipulated classical joint input pair \(A=(A_Z,A_X)\), with the four sign pairs supplied at equal weights. For each pair, its conditional law fixes all source and apparatus inputs that can affect a scored record. The \(R_+\) and \(R_-\) calibration preparations are the two conditional mixtures given \(A_R\), for \(R=Z,X\). Use a single physical policy within each experimental arm and no calibration-class label as a free input to the receiver. A source encoder that changes with the class at a fixed pair requires a different calibration model.

In the paired arm, the \(Z\) interaction precedes the \(X\) read at a common deadline. The \(Z\) score \(s_Z\) is the retained sign or zero if the first result fails or is lost. The \(X\)-slot score \(s_X\) is the valid later sign or zero on a late failure. The full joint record includes both statuses, timing, readiness, route information that is actually accessible and missing reads. The \(X\) score is the same function of the later \(X\)-slot record in the arm omitting the \(Z\) interaction. In each arm the gain is half the appropriate pair's difference of mean scores. In particular the paired gains are

\[
g_Z=\mathbb E[A_Zs_Z],\qquad g_X^Z=\mathbb E[A_Xs_X].
\]

Let \(D_X\) be the larger total variation distance between the later \(X\)-slot laws with the \(Z\) interaction performed and omitted, taken over the two \(X\) calibration preparations. For a score in \([-1,1]\), a total variation change \(d\) changes its expectation by at most \(2d\). Taking the half-difference on \(X_+,X_-\) gives

\[
|g_X^Z-g_X^\varnothing|\le 2D_X.
\]

This distance measures a change in the accessible later record under the full protocol. A spent contact, lost readiness or an unavailable later setting counts in that record. The distance alone cannot identify a change in the underlying \(X\) carrier. A stock-matched sham can separate these mechanisms when its timing, preparation, later resource availability and irrelevant accessible fields are matched.

## One binary transfer and a robust bound

Suppose the full receiver-side information influencing either score factors through one binary value \(C\) and side state \(S\) independent of the entire pair \(A\). All further causal effects of adaptive decisions are inside this receiver model. Conditional on \(S,C\), the complete-record kernel is the same for each scored preparation. In particular flags for absent or failed contact, clocks, controller stock and later access cannot carry another preparation-dependent value. The condition is a causal and physical hypothesis on the union of the two read paths.

For fixed \(S\), let \(u_0,u_1\in[-1,1]^2\) be the conditional mean score pairs for the two carrier values. For arbitrary encoding, including a law of \(C\) depending on \(A,S\), the conditional gain sum is no greater than

\[
\frac14\sum_{a\in\{\pm1\}^2}\max_{c=0,1}a\cdot u_c
=\frac{|d_Z+d_X|+|d_Z-d_X|}{4}
=\frac{\max\{|d_Z|,|d_X|\}}{2}\le1,
\qquad d=u_1-u_0.
\]

The equality follows by subtracting the canceling linear term \(\tfrac12a\cdot(u_0+u_1)\) and pairing opposite signs. Averaging over \(S\) proves the bound. The reduction includes an adaptive downstream controller by using its full record law to define \(u_c\). The separate-read endpoints attain one. The same calculation after independently flipping the score conventions bounds the sum of the absolute paired gains.

For the robustness comparison, let \(P_a,Q_a\) be the actual and reference laws of the **complete** receiver inputs conditional on joint pair \(a\), with the same downstream menu, policy and scoring kernel. The \(Q_a\) have the binary-transfer factorization above. Set \(\bar\delta=\tfrac14\sum_a d_{\mathrm{TV}}(P_a,Q_a)\). Contraction through the record kernel and the range of the two-score sum already prove the proposed upper bound \(1+4\bar\delta\). A joint-success test sharpens the coefficient.

For the proof only, round each score to a sign \(\widehat A_R\) with conditional mean \(s_R\); in particular round a zero score to an unbiased sign. This is a mathematical randomization of the scoring function. The physical record and its failure outcomes are unchanged. The signed gain sum remains \(\mathbb E[A_Z\widehat A_Z+A_X\widehat A_X]\). For each \(S\) and each value of an independent sampling seed for the rounded pair kernel, there are at most two possible decoded pairs in the reference experiment. Conditioning on that state and seed leaves the four joint-bit inputs equiprobable, so the probability of both guesses being correct is at most \(1/2\). This applies to stochastic kernels by sampling the conditional decoded pair for each of the two values using the same independent seed. The actual probability of joint success then differs by at most \(\bar\delta\), by total variation contraction. The paired sign score sum is at most twice the indicator of joint success. Consequently

\[
g_Z+g_X^Z\le B(\bar\delta),\qquad B(\bar\delta)=\min\{2,\,1+2\bar\delta\},\qquad
D_X\ge\frac12\bigl[g_X^\varnothing+g_Z-B(\bar\delta)\bigr]_+.
\]

At an exact binary cut with ideal omitted-interaction calibration \(g_X^\varnothing=1\) and \(g_Z\ge0\), the disturbance bound is \(D_X\ge g_Z/2\). The \(\bar\delta\) bound needs a physically justified approximation of all receiver inputs or a coupling covering them. Agreement of the first read cannot certify that approximation.

## Matched classical controls

Use two separate data sites carrying \(A_Z,A_X\) and two ready receiver registers in a stipulated finite local model. An enabled contact swaps its source and ready register. A disabled contact leaves them unchanged. A supplied clock, selector and contact allocation determine the permitted exchanges, with unused slots padded through the same deadline. These are local reversible exchanges on the contacted bits. The clock and supply of permitted contacts are inputs to this model, and the receiver has access only through its declared records.

With a single allocated contact, routing it to \(Z\) retains that sign and leaves \(X\) unavailable. Routing it to \(X\) instead gives a sharp \(X\) read with no \(Z\) sign, which supplies the sharp omitted-interaction calibration. The selected slot is fixed for each policy independently of the data. At the one-contact \(Z\) endpoint, the actual \(X\)-slot law is certain failure. The omitted-\(Z\) arm gives a certain valid \(X\) sign on each \(X\) calibration preparation, so \(D_X=1\). A supplied dummy contact in the same first slot can spend that same allocation and fill the first register from a data-independent constant port at the same timing. In this sham comparison the later \(X\)-slot law is again certain failure. The ready records and contact count can thus explain the entire change in later \(X\) access while the two \(X\) source values remain intact. The availability of the dummy port is part of this stipulated control.

With a second independent contact before the same deadline, use the first exchange for \(Z\) and the second for \(X\), keeping the two readout registers separate. The later \(X\) read of its calibrated bits is the same with the first exchange performed or omitted. The two gains are both one and \(D_X=0\). The first exchange changes fields of its own source and register. The zero distance concerns the scored \(X\) read. Thus access to a second contact restores a jointly sharp retained record under the same local interaction rule.

The second contact also gives a matching **abstract receiver-input** comparison for \(B(\bar\delta)\). In the reference, the receiver receives the \(Z\) sign and a constant \(+1\) at its second ready pointer. In the actual comparison an independently supplied flag of probability \(q\) selects delivery of the \(X\) sign instead of the constant. Deliver the flag and the two pointers in both cases, with identical other receiver inputs and the same decoder. Both pointers are valid readable outcomes in this comparison. A constant outcome has zero \(X\) gain. The input law differs in total variation by \(q\) conditional on \(A_X=-1\) and agrees conditional on \(A_X=+1\), so \(\bar\delta=q/2\). The gains are \((1,q)\) and attain \(1+2\bar\delta\). Choosing \(q=1\) attains the cap two for a budget \(\bar\delta\le b\) whenever \(b\ge1/2\). This construction gives no native certification that the receiver's other inputs can be matched through a real second contact. [Earlier stock and retention controls](https://github.com/amaybaum/incompleteness/blob/3e68dfcc950e7f18312b70f50360a2b8520d9926/verification/programmes/oi-qm/reconstruction/repeatable-control-limits-914-20261208/REPEATABLE-OBSERVATION-LIMITS-RESULT.md#L29)

## Independent qubit comparison

For the benchmark use the two Pauli calibration pairs on one qubit. A complete sequential record has positive effects \(G_\omega\) with \(\sum_\omega G_\omega=I\). For each read \(R\) the gain is \(\tfrac12\operatorname{tr}(R\sum_\omega s_R(\omega)G_\omega)\). Given real \(\alpha,\beta\) with \(\alpha^2+\beta^2=1\), the operator \(\alpha s_Z(\omega)Z+\beta s_X(\omega)X\) has norm at most one, by Pauli anticommutation and the bounded scores. Positivity of each effect therefore gives

\[
\alpha g_Z+\beta g_X^Z
\le\frac12\sum_\omega\operatorname{tr}G_\omega=1.
\]

Taking the supremum gives the Pauli disk \(g_Z^2+(g_X^Z)^2\le1\). Failures, when present, enter the record effects and their scores. The effects and Pauli geometry are inputs of the independent benchmark.

For an aligned \(Z\) Lüders instrument at gain \(\eta\in[0,1]\), the positive square roots of \((I\pm\eta Z)/2\) give a nonselective map multiplying each \(Z\)-basis off-diagonal entry by \(\sqrt{1-\eta^2}\). The \(X\) read then has gain \(\sqrt{1-\eta^2}\), and the ideal omitted-interaction read has gain one. The variation distance on either \(X\) eigenpreparation is \((1-\sqrt{1-\eta^2})/2\). At \(\eta=1/\sqrt2\), the gain sum is \(\sqrt2\) and \(D_X\) is approximately \(0.14645\). The exact binary-cut model with sharp omitted calibration would require \(D_X\ge1/(2\sqrt2)\) at that \(Z\) gain. In the approximate model, reproducing the benchmark gain pair requires \(\bar\delta\ge(\sqrt2-1)/2\). These comparisons use the same operational score definitions and different declared preparation models. A qubit dimension has no correspondence asserted here with a one-bit classical causal route. [Qubit joint measurability benchmark](https://doi.org/10.1103/PhysRevA.81.062116)

## Native applicability and disposition

The #1727 shared-contact model has a stipulated selector \(s\), working stock \(w\), reserve and common observed prefix. Its admitted exchanges preserve \(s+w\) before the cut in the base menu. Allowing the reserve exchange alters selector and stock reachability within the separately counted stock. The invariant constrains ready settings in that model. It does not bound all preparation-dependent carrier, clock and record inputs for the two calibrated observables here. The first missing physical link remains a common native selector-and-stock preparation with a calibrated first read, both setting responses and the stock predicate at a common load and clock. The two-bit calibration refinement and later retained read would also need witnesses. The reserve path remains a classical example that extra access can change the answer. Its use as a second carrier of preparation data has not been established. Finite-cone reasoning can bound possible routes given a realized apparatus and interface. That conditional cone does not supply either physical witness. [Source stop and reserve path](https://github.com/amaybaum/incompleteness/blob/62720f7e06acec0f519a553d31d7447d919d670f/verification/programmes/oi-qm/reconstruction/hidden-direction-914-20261202/4-EMBEDDED-CONTROL-RESULT.md#L42) · [Initial precision result](OI-SCALE-1-RESULT.md)

**Derived within the comparison.** The exact and approximate route inequalities and accessible-disturbance bound follow from the shared calibration, complete receiver-input conditions and score definitions. The two-contact control reaches jointly sharp reads with unchanged \(X\)-slot laws. **Scoped incompatibility.** The balanced qubit gains lie outside the exact cut class. The two-contact classical model permits a point outside the qubit disk. Taken together the controls show that resource-dependent disturbances can occur classically, and neither a single binary route nor unrestricted access to both classical bits selects the quantum trade-off. **Additional conditions and native status.** The common refinement and complete route condition are hypotheses of this comparison. Independent physical support for them in an actual native apparatus remains unresolved. No physical premise is adopted.

This is a paper proof using the preserved classical control and local causal reasoning. No usable Lean executable was available. The concentration result remains a classical baseline for the effects of supplied preparation laws and correlations. #1602 retains the question of physically equivalent probes and relativistic consistency, and #873 retains energy calibration and gravitational sourcing. The resource comparison uses contacts, records and ticks. Physical measurement sourcing remains **NOT PASSED**. Horizon PC remains open, posit (xv) stays in force, R-SEL remains conditional on D1, and NONCLASS-ORIGIN remains unauthorized. [Concentration comparison](OI-SCALE-1-CONCENTRATION-RESULT.md) · [#1602](https://github.com/amaybaum/incompleteness/issues/1602) · [#873](https://github.com/amaybaum/incompleteness/issues/873)
