# Alternative erasure result — two calibrated marker action references

The two prepared references give opposite unit conditional energy contrasts at the original reference phase. Their ideal action-read weights are the supplied selector weights \(p,1-p\). Agreement with the assigned half-weight benchmark requires a balanced selector and exhaustive separation of the two references. The complete earlier marginal is invariant across matched late requests at every fixed phase. These statements concern the conditional energy response of one changed preparation. [Accepted plan](03-ALTERNATIVE-ERASURE.md) · [Paper scope](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7355191186)

## Fixed preparation, pulse and read cuts

Use the preserved both-open source, common absolute launch phase, delay reference, splitter, recombiner and port numbers. Write \(J=E_*/\omega\). The right arm enters the marker window with \(I_R=J/2\), the duration is \(T=\pi/\omega\), and the unchanged action contact \(H_{\rm int}=g I_R I_M\) has area \(gT=2\pi/J\). Retain the prescribed phase axis \(\phi=\omega\Delta\). The two marker references are \(I_a=J\) and \(I_b=3J/2\), set by the incident-energy standard and the independently calibrated right-inlet share. Their supplied probabilities are \(p,1-p\) with \(0\le p\le1\), fixed across the incident, delay and late-read comparisons. The marker phase increment on the signal is \(\xi=2\pi I_M/J\bmod 2\pi\), hence \(\xi_a=0\) and \(\xi_b=\pi\). No pulse adjustment or data-dependent binning enters the calculation. [Reviewed reciprocal flow and work](https://github.com/amaybaum/incompleteness/blob/18c478aa83ab0127f7b84ead49ff27ca5599b624/verification/programmes/oi-qm/reconstruction/native-preparation-quantum-behaviour-914-20261202/2-WHICH-PATH-RESULT.md#L5-L44)

Both separate oscillator actions stay constant through the contact. The marker references carry prepared free energies \(E_*\) and \(3E_*/2\). The interaction term \(gI_R I_M=\omega I_M\) is supplied at switch-on and returned at switch-off, with zero net signed work for the ideal marker pulse. These are transient work demands of \(E_*\) or \(3E_*/2\) on top of the marker's initial stored energy. The signal retains its incident energy at the ports, with no rejects in this both-open comparison. The separate marker preparation, actuator, calibrated delay and retained reference records remain part of the resource ledger.

Commit the port record at \(t_S\) and use the common later cut \(t_M=t_S+T\) with the marker isolated and the earlier record retained. The action request reads the decoupled marker energy divided by \(\omega\), giving bin \(a\) on \(I_M/J\in[3/4,5/4)\), bin \(b\) on \([5/4,7/4)\), and outside-range elsewhere. The angle request uses the prior two half-circle bins \(l,r\) after subtracting the same free rotation. At either reference the marker angle advances by \(\pi\) relative to that rotation. Tagging starts with its independent narrow angle, uniform on \([-\pi/8,\pi/8)\), and Sham starts with an independent uniform angle on the circle. Withhold gives unread. These timing, reference and read operations are stipulated conditions of the paper model. [Preserved fixture and port cut](https://github.com/amaybaum/incompleteness/blob/5142712812493c550ca2666ce8fa1bf8fab59677/verification/programmes/oi-qm/reconstruction/two-path-interference-914-20261202/SHARED-FIXTURE.md#L5-L18)

## Conditional contrast and branch weights

Put \(c=\cos\phi\) and \(U_j=E_j/E_*\). The preserved response \(U_0-U_1=\cos(\phi+\xi)\), \(U_0+U_1=1\), gives the deterministic pairs

\[
u_a(\phi)=\left(\frac{1+c}{2},\frac{1-c}{2}\right),\qquad
u_b(\phi)=\left(\frac{1-c}{2},\frac{1+c}{2}\right).
\]

For any requested late route \(d\), let \(\kappa_{a,d}(m)\) and \(\kappa_{b,d}(m)\) be its probabilities of a complete late record \(m\) at the two references in the matched prepared cohort. This is the response averaged over the other prepared variables at each fixed delay, with all statuses included. The joint law of the earlier energy pair and \(m\) has mass \(p\kappa_{a,d}(m)\) at \(u_a\) and \((1-p)\kappa_{b,d}(m)\) at \(u_b\). Coincident pairs add their masses. Let \(w_m=p\kappa_{a,d}(m)+(1-p)\kappa_{b,d}(m)\). When \(w_m>0\), the conditional throughput is one and the conditional pair of means is \(((1+C_m)/2,(1-C_m)/2)\) in incident fractions, where

\[
C_m(\phi)=
\frac{p\kappa_{a,d}(m)-(1-p)\kappa_{b,d}(m)}{w_m}\cos\phi .
\]

This applies to imperfect reads as well as the ideal labels while the prepared port response is held fixed. An empty branch has no mean or contrast. The ideal branch weights and contrasts are per intended, prepared opportunity with stipulated ideal delivery. Every row uses the same throughput of one on occupied branches.

| Marker preparation | Requested read | Branch | Weight | Conditional contrast |
| --- | --- | --- | ---: | --- |
| Tagging or Sham | Action | \(a\) | \(p\) | \(+c\) |
| Tagging or Sham | Action | \(b\) | \(1-p\) | \(-c\) |
| Tagging | Angle | \(l\) | 0 | — |
| Tagging | Angle | \(r\) | 1 | \((2p-1)c\) |
| Sham | Angle | \(l\) or \(r\) | \(1/2\) each | \((2p-1)c\) each |
| Tagging or Sham | Withhold | Unread | 1 | \((2p-1)c\) |

The ideal action outside-range branch and the failed, unavailable, ambiguous or unresolved statuses have zero weight under the stipulated read. A real instrument must retain those statuses and its own preparation and delivery failures. At \(\phi=0,\pi/2,\pi\), the occupied ideal action branches have contrasts \((1,0,-1)\) for \(a\) and \((-1,0,1)\) for \(b\), so the conditional mean pairs follow directly for each fixed phase. Assignment of the action labels uses only the predeclared marker bins.

For an occupied branch, unit positive or negative contrast at \(\phi=0\) requires purity in reference \(a\) or \(b\), respectively. Any nonzero contribution from both references strictly reduces the contrast magnitude there. More generally, exact unit contrast requires the supported phase on that branch to lie on the corresponding exact phase level, modulo \(2\pi\). A finite-width reference with nonzero conditional mass away from that level loses the assigned unit contrast even when its action bin is resolved perfectly.

For opposite unit contrasts in two exhaustive labels, their purity and exhaustiveness require each reference of positive weight to be read in just its own label, up to exchange of labels. Equal weights then hold exactly at \(p=1/2\). At \(p=0\) or \(p=1\) only one reference is occupied. Random splits of that reference can create two labels with the same curve. They cannot create opposite unit contrasts. Separate failure or unavailable statuses with positive weight leave the two designated labels nonexhaustive even if the delivered labels are pure. For example, pure successful deliveries with rates \(\eta_a,\eta_b\) have whole-attempt weights \(p\eta_a,(1-p)\eta_b\). If these weights are equal and sum to less than one, only the successful subensemble has two exhaustive half-weight labels. The other outcomes stay in the full ledger. No detector response or selector law was fitted to the quantum weights.

## Full earlier marginal and controls

Summing the joint energy and late-record masses over every outcome and status gives the earlier energy law at fixed \(\phi\),

\[
\mu_\phi^{\mathrm{energy}}=p\,\delta_{u_a(\phi)}+(1-p)\,\delta_{u_b(\phi)}.
\]

At phases with \(c=0\) the two atoms coalesce into one point, the pair \((1/2,1/2)\). At phases with \(c\ne0\) the different pairs retain their supplied weights. The mean is \(((1+(2p-1)c)/2,(1-(2p-1)c)/2)\). Its balance across the sweep requires \(p=1/2\). Invariance across requested late reads holds for any \(p\). The law can vary across delay settings or preparation weights.

For the full earlier record let \(\lambda\) carry the complete history up to the cut, \(R_S=H_\phi(\lambda)\) be its recorded fields, and \(\mu_\phi\) the common prefix law for matched requests, including any admitted failures. For any earlier record set \(A\), summing the normalized late kernel \(K_d(m\mid\lambda)\) over all delivered labels, statuses and retained side records gives

\[
\sum_m \Pr(R_S\in A,m\mid d,\phi)
=\int\mathbf1_{\{H_\phi(\lambda)\in A\}}\sum_mK_d(m\mid\lambda)\,d\mu_\phi(\lambda)
=\Pr_{\mu_\phi}(R_S\in A).
\]

Keep preparation and readiness, eligibility, actual setting and contact, timing, delivered energy and reject data, work and retained side fields. Match them before the late intervention. A reference already exposed in an earlier field, such as an accessible preparation or drive record, stays in \(R_S\). The later bin does not establish access that was already provided by such a field. The ideal table assigns no preparation failures. Any physical earlier or late failure rates require their own law. Conditioning on successful late delivery reweights \(\mu_\phi\) by the prefix-dependent delivery probability and must count the excluded statuses. A requested action correlated with the prefix can also change the input law of the comparison. [Reviewed matched-prefix and failure argument](https://github.com/amaybaum/incompleteness/blob/4cfbbd1c44b38b6bb9a499bdb89487793a8f7560/verification/programmes/oi-qm/reconstruction/native-preparation-quantum-behaviour-914-20261202/4-ERASURE-RESULT.md#L53-L65)

Tagging and Sham have the same signal trajectories for the same incident state and reference action. The angle requests do not separate the action references in either context. Even when the angle branches happen to be balanced in Sham, their conditionals both follow the unlabeled response. The ideal action request separates the phase reference in both preparations, with its stated weights. The preserved Spring absorption control has \((U_0,U_1)=(1/4,1/4)\) on every fully marked both-open trial, so any late sort gives zero energy contrast. The sharp \(2/\pi\) bound and the positive-weight exclusion of unit contrast for the original continuous uniform law retain that scope. The two prepared action atoms provide different phase support. The comparison keeps the old interaction and tests a single changed preparation. [Sham control](https://github.com/amaybaum/incompleteness/blob/18c478aa83ab0127f7b84ead49ff27ca5599b624/verification/programmes/oi-qm/reconstruction/native-preparation-quantum-behaviour-914-20261202/2-WHICH-PATH-RESULT.md#L29-L64) · [Spring comparison](https://github.com/amaybaum/incompleteness/blob/5142712812493c550ca2666ce8fa1bf8fab59677/verification/programmes/oi-qm/reconstruction/two-path-interference-914-20261202/3-ERASURE-RESULT.md#L21-L50) · [Uniform bound](https://github.com/amaybaum/incompleteness/blob/a2f6e6f417de5d6c0c9f4ef3f21c35bf205b96d7/verification/programmes/oi-qm/reconstruction/access-detection-erasure-914-20261202/3-ERASURE-BOUND-RESULT.md#L27-L68)

## Record equivalence and physical stop

With a supplied balanced selector and ideal action read, the half-weight branches and their energy means agree numerically with the assigned quantum complementary branch weights and conditional port probabilities \((1\pm c)/2\). The energy record and the event record have different laws. At \(\phi=\pi/2\) both marker references give the same deterministic half-energy pair. The quantum comparator at that phase gives exclusive events at the two ports with equal probabilities. Numerical agreement of the weights and conditional means leaves the detector transition and the complete event law unevaluated. [Preserved quantum event benchmark](https://github.com/amaybaum/incompleteness/blob/4cfbbd1c44b38b6bb9a499bdb89487793a8f7560/verification/programmes/oi-qm/reconstruction/native-preparation-quantum-behaviour-914-20261202/4-ERASURE-RESULT.md#L42-L51)

The energy-pair and late-record calculation uses the prepared phase weights, the conditional response map and the effective late kernel on those preparations. Implementations agreeing on those data give the stated joint energy-pair comparison. Equivalence of complete records additionally requires matching the earlier record law and the conditional late response on the matched earlier data. Agreement of the averaged action bins alone leaves correlations with readiness, timing and preparer side fields untested. This is a sufficiency condition in the named observable domain. It leaves actual preparation and implementation equivalence to separate physical evidence. An added factor that later couples or becomes accessible requires accounting within the interface. [Fixed-interface scope](https://github.com/amaybaum/incompleteness/blob/5142712812493c550ca2666ce8fa1bf8fab59677/book/ch02-substratum.md#L26-L28)

The first unsupported link is the matched incident preparation and delivered setting on a pinned native inlet. The selector, exact two-reference energy preparations and their frequencies, calibrated phase and clock, isolated late read, actuator budget and durable port records require independent sourcing. The reciprocal pulse preserves the prepared actions and supplies no selection law for \(p\). Physical measurement sourcing remains **NOT PASSED**. QX-2 retains its prerequisites. Exchange and Bell remain planning scopes. Spatial-screen work, purification, QX-4a and #1723 retain their gates and deferred statuses. [Native gates](https://github.com/amaybaum/incompleteness/blob/5142712812493c550ca2666ce8fa1bf8fab59677/verification/programmes/substratum/continuous-substates/observation-context-protocol.md#L30-L105) · [QPHEN #1210](https://github.com/amaybaum/incompleteness/issues/1210)
