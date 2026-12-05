# Contextuality under the admitted read menu

**Goal link (§A.47).** Test whether the supplied Z/X record laws support the exact parity-mixture equivalence used by parity-oblivious multiplexing. Check whether the independently specified first-slot tap changes that premise on its own two-slot schedule. This is one conditional paper comparison under #914. Entry requires independent acceptance of this plan. [Owner decision](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7352536332)

## Preparations and available records

Use the four preparation labels \(a=(a_0,a_1)\in\{00,01,10,11\}\) with equal weights. At each label, the supplied carrier law prepares the bits \(z,x\) independently with \(\Pr(z=a_0)=\Pr(x=a_1)=p=(1+1/\sqrt2)/2\). Use #1728's positive law with independent fair taps and its fixed clock. The receiver's record includes the admitted setup, readiness, commands, timing, outcomes, status, and retained terminal fields. The source holds the label for scoring. Source-only access to that label and to any label-dependent side record is a hypothesis to check against the admitted receiver menu. A label-dependent field reachable at the receiver enters the equivalence test. [Prepared law and available fields][three]

The receiver may request \(Z\) or \(X\) at absolute slots 1, 3 and 4, and the active exchange \(E\) at slot 2, subject to the stated idle, refusal, stop and padding rules. Supply the same per-slot blanks, resources and seed law on all preparations. Policies may use the whole admitted prefix and any independent policy seed. Hold the policy and the law of its permitted inputs fixed when comparing the two preparation mixtures. Keep one horizon and one carrier per trial. All assigned trials are eligible by the pre-request rule of this ideal paper comparison. Include every status branch in its record kernel, with zero probability only where the reported matched law specifies it. An extension with physical failures, selection or additional records would need its own matched laws. [Fixed schedule and complete-record comparison][three]

## Equivalence and scoring

Put \(\mathcal E=\{00,11\}\), \(\mathcal O=\{01,10\}\), and use the equally weighted mixture within each pair. For every receiver-admissible continuation \(\pi\) and every complete receiver record \(r\), check

\[
\tfrac12\sum_{a\in\mathcal E}\Pr(r\mid a,\pi)=\tfrac12\sum_{a\in\mathcal O}\Pr(r\mid a,\pi).
\]

Use the accepted per-label complete-record match and the linearity of the assigned quantum record maps in the initial state to test this equality. Include adaptive continuations with the same choice kernels, all clocks and statuses, and label-independent seed averaging. Establish any equivalence on the full stated menu before scoring the witness. A distinguishing continuation, an exposed preparation field or a mismatched readiness or selector law defeats an exact equivalence claim. The fresh-tap assumption is part of the comparison. The previously accepted retained-mask result establishes a different record law and supplies a control on that assumption. [Per-label match and retained-mask control][three]

For the score, choose the query \(y\in\{0,1\}\) independently of \(a\) and the preparation and eligibility variables, with equal weights. The receiver requests \(Z\) for \(y=0\) and \(X\) for \(y=1\) in slot 1. The single valid slot-1 outcome is the guess \(G\). Use the prescribed terminal stop and padding. Count a missing, multiple or invalid output as an unsuccessful guess. Use all eligible assigned trials and fixed weights over the eight cells,

\[
S_{\rm POM}=\tfrac18\sum_{a,y}\Pr(G=a_y\mid a,y,\text{eligible}).
\]

The comparison class represents each preparation by a probability law on the receiver's response-complete state, including any shared randomness, with measurement responses depending on that state and the independent query. Convex mixing of preparation procedures must mix those laws. Preparation noncontextuality identifies the two mixed laws whenever the parity-mixture equivalence holds. Check the \(3/4\) ceiling by conditioning on the response-complete state under the uniform labels. Equal even and odd posterior weights bound the mean success of the two bit guesses, with failure scored as unsuccessful. Evaluate the fixed Z/X score from the accepted laws. An exact excess over the ceiling with checked equivalence would exclude this preparation-noncontextual class for the supplied finite menu. Leave that verdict open if the equivalence or the independent query condition fails. [Existing QX-5 planning comparison][qphen]

## Separate two-slot tap control

Use #1728's other accepted comparison on its original two-slot clock, with the same four carrier laws and the two-slot fresh tap law. Account for the one extra ready blank in both its ordinary and augmented menus. Compare ordinary \(Z\) followed by crossed \(X\) with the same pair using the augmented first read. The augmented prefix includes the additional flag \(T=m_1\) before slot 2. Given first outcome \(B\) and second outcome \(D\), predeclare \(B\oplus D\oplus T\) on valid records as the parity test. Retain actual flags, timing and every absent or invalid result in the record law. Use the published two-slot maps to test whether this event distinguishes the even and odd preparation mixtures. Use the same initial cut, stock and independent selector in each comparison, and hold the commands fixed. The two-slot test uses its own clock and first-contact effect. The three-read schedule retains its original read menu. Treat any mathematical loss of equivalence in the augmented menu as a limitation of the witness under changed access. The material tap route and its retained record require separate evidence. [Timed-tap map and record scope][tap]

## Delivery and stop

Deliver one analytic report with the parity equivalence decision, fixed score, comparison-class premises and the exact two-slot control verdict. The first native gate is the matched preparation family, clock, available read contacts and conditional tap law. A physical contextuality claim also needs an admitted observer interface and independently checked complete-record equivalences. The older QX-5 work maps to Q-C2-2 (ARP-3), whose r14b review called for revision and whose execution remains parked. That prepare–transform–measure comparison retains its exact permitted access, preparation and effect equivalences, herald blocks and attributed completions. Its associated QX-4b comparison uses the same parity-oblivious scoring idea. The physical B6 inquiry in #1064 retains its preparation, setting, readout and access gates, its required native-to-lift correspondence and its applicable composition requirements. This paper scope stops at the stated conditional record laws. Physical measurement sourcing remains **NOT PASSED**. QX-4a remains blocked. [Existing experimental scope][qphen] · [ARP disposition][arp] · [Physical operational equivalence][bsel]

[three]: https://github.com/amaybaum/incompleteness/blob/5142712812493c550ca2666ce8fa1bf8fab59677/verification/programmes/oi-qm/reconstruction/autonomous-extension-914-20261202/1-EXTENDED-QUANTUM-RECORDS-RESULT.md#L7-L43
[tap]: https://github.com/amaybaum/incompleteness/blob/5142712812493c550ca2666ce8fa1bf8fab59677/verification/programmes/oi-qm/reconstruction/autonomous-extension-914-20261202/4-OPERATIONAL-CLOSURE-RESULT.md#L5-L36
[qphen]: https://github.com/amaybaum/incompleteness/issues/1210
[arp]: https://github.com/amaybaum/incompleteness/issues/1169#issuecomment-6852816462
[bsel]: https://github.com/amaybaum/incompleteness/issues/1064
