# Delayed erasure paper result — phase sorting on the same marker

Two fixed action bins of the reciprocal marker give opposite conditional port-energy fringes on the calibrated sweep. Both bins carry half the incident weight and the fringe amplitude is \(2/\pi\). The corresponding angle bins carry no conditional port-energy contrast. Summing all late records preserves the complete earlier marginal at matched prefixes. These are conditional results of the supplied energy comparator. The exact plan was accepted, and review of the preserved which-path result met its conditional entry requirement. [Accepted plan](04-ERASURE.md) · [Which-path result](2-WHICH-PATH-RESULT.md) · [Exact review and entry](https://github.com/amaybaum/incompleteness/pull/1730#issuecomment-7352790468)

## Common preparation and records

Use only the same both-open fixture, marker pulse of area \(2\pi/J\), \(J=E_*/\omega\), and \(I_M/J\) uniform on \([1,2)\). The supplied initial marker angle is independent of \(I_M\) and the common incident state. It is uniform on \([-\pi/8,\pi/8)\) in Tagging and on the circle in Sham. The action contact preserves both actions and advances the marker angle by \(\pi\) after correcting for the free clock, since \(I_R=J/2\). The right arm acquires phase increment \(\xi=2\pi I_M/J\bmod 2\pi\), uniform on \([0,2\pi)\). These are per-trial transformations of the same prepared state. [Parameters and controls](02-WHICH-PATH.md) · [Canonical and two-port calculation](2-WHICH-PATH-RESULT.md)

The committed energy record at \(t_S\) has \(U_j=E_j/E_*\) and

\[
X=U_0-U_1=\cos(\phi+\xi),\qquad
U_0=(1+X)/2,\qquad U_1=(1-X)/2.
\]

Its total throughput is \(U_0+U_1=1\) on every prepared trial, with zero reject energy when both apertures are open. The finite marker-read bins are evaluated only at the fixed \(t_M=t_S+T\), where \(T=\pi/\omega\), with the marker decoupled and no late port contact. Use the accepted free-phase subtraction and half-circle angle bins \(l,r\). The separately stipulated action read uses the decoupled marker energy divided by \(\omega\). Its Low bin is \([1,3/2)\) in units of \(I_M/J\), its High bin is \([3/2,2)\), and everything else has an outside-range status. None of the cuts, bin boundaries or phases changes with the observed port result. The ideal read operators and durable isolated port record are supplied conditions. [Preserved port-cut boundary](https://github.com/amaybaum/incompleteness/blob/5142712812493c550ca2666ce8fa1bf8fab59677/verification/programmes/oi-qm/reconstruction/two-path-interference-914-20261202/SHARED-FIXTURE.md#L11-L18)

## Joint laws and finite-bin contrasts

For each request the unconditional \(X\) distribution \(F\) has density \(1/(\pi\sqrt{1-x^2})\) for \(-1<x<1\). On the angle and withhold routes the joint law is \(w_m F(B)\) for any set \(B\) of values of \(X\), where \(w_m\) is the weight in the table. Independence of the initial angle and action gives this law even in the two occupied Sham angle bins. On the action route define \(\mathcal I_{\rm Low}=[0,\pi)\) and \(\mathcal I_{\rm High}=[\pi,2\pi)\). For either action bin \(m\), the joint law is

\[
\Pr(X\in B,m\mid\phi,\text{action request})
=\frac{1}{2\pi}\int_{\mathcal I_m}\mathbf1_B\!\left(\cos(\phi+\xi)\right)\,d\xi .
\]

This specifies the full ideal port-pair joint law with each late read. The earlier readiness, timing, delivered setting, energy and reject fields remain at their ideal prepared values or follow the same supplied preparation ledger on every route. Both marker contexts have the same action-bin laws. On each occupied branch \(C_m=\mathbb E[X\mid m]\) is its signed port-energy contrast since its throughput is one. On the action route,

\[
C_{\rm Low}(\phi)=\pi^{-1}\int_0^\pi\cos(\phi+\xi)\,d\xi
=-\frac{2}{\pi}\sin\phi,\qquad
C_{\rm High}(\phi)=+\frac{2}{\pi}\sin\phi .
\]

All entries are conditional on the named request, per incident opportunity under the supplied ideal delivery. \(\overline U_j\) are conditional energy means. A zero-weight branch has no conditional mean or contrast.

| Prepared marker | Late request | Branch | Weight | \((\overline U_0,\overline U_1)\) | \(C_m(\phi)\) |
| --- | --- | --- | ---: | --- | --- |
| Tagging | Angle | \(l\) | 0 | — | — |
| Tagging | Angle | \(r\) | 1 | \((1/2,1/2)\) | 0 |
| Sham | Angle | \(l\), \(r\) | \(1/2\) each | \((1/2,1/2)\) each | 0 |
| Either | Action | Low | \(1/2\) | \((1/2-\sin\phi/\pi,1/2+\sin\phi/\pi)\) | \(-2\sin\phi/\pi\) |
| Either | Action | High | \(1/2\) | \((1/2+\sin\phi/\pi,1/2-\sin\phi/\pi)\) | \(+2\sin\phi/\pi\) |
| Either | Action | Outside-range | 0 | — | — |
| Either | Withhold | Unread | 1 | \((1/2,1/2)\) | 0 |

Unavailable, missed, ambiguous and failed reads have weight zero by the supplied ideal response and are retained as distinct statuses in the full record. The ideal prepared, both-open comparison has no zero-throughput branch or failed input. A physical result would need its own failure, timing and read response laws. The late weights use the whole requested route and no conditioning on successful delivery. Event-record fields for absent or multiple clicks remain unevaluated.

At the fixed phase samples \(0,\pi/2,\pi\) the Low contrasts are \(0,-2/\pi,0\) and the High contrasts \(0,2/\pi,0\). Each action bin averages over a half-circle of phases, giving the finite-bin amplitude \(2/\pi\). Their opposite curves meet the conditional recovery criterion on the sweep at matched prefixes. The equal branch weights give the same unconditional pair of means \((1/2,1/2)\) at every phase.

In the assigned ideal balanced quantum event comparator a fixed complementary read projects the two orthogonal marker states onto their sum and difference. This gives complementary branch weights \(1/2\) each and conditional port-0 probabilities \((1\pm\cos\phi)/2\) in the preserved port convention, with opposite unit contrasts at \(\phi=0\). Both conditional energy contrasts here are zero at that phase and are bounded by \(2/\pi\) on the sweep. Angle readout distinguishes the single-arm preparations in the Tagging calibration, while action readout sorts phase on both-open trials even with Sham's indistinguishable angle-bin laws. These properties concern classical field records. The preserved Spring exchange leaves \(E_*/4\) in each port on every fully marked, both-open trial. Every occupied late branch of that control therefore has zero energy contrast. [Preserved spring and quantum comparison](https://github.com/amaybaum/incompleteness/blob/5142712812493c550ca2666ce8fa1bf8fab59677/verification/programmes/oi-qm/reconstruction/two-path-interference-914-20261202/3-ERASURE-RESULT.md#L21-L50)

## Complete earlier marginal and physical stop

Summing the Low and High integrals yields \(F(B)\) for every \(B\), as does summing the angle or unread laws. This matches the full earlier port-pair distribution. For a complete earlier record write \(R_S=H(\lambda)\) for the record determined by the preparation and history \(\lambda\) up to the cut, and use its common distribution \(\mu\) across requested routes. For a route \(d\), the normalized late response \(K_d(m\mid\lambda)\) includes every delivered outcome and status. For any set \(A\) of earlier records,

\[
\sum_m \Pr(R_S\in A,m\mid d)
=\int\mathbf1_{\{H(\lambda)\in A\}}\sum_mK_d(m\mid\lambda)\,d\mu(\lambda)
=\Pr_\mu(R_S\in A).
\]

The calculation includes preparation, eligibility, loss, timing and delivery fields at \(t_S\). It applies to the stated matched-prefix and isolation conditions. At a fixed requested route, selecting successful reads weights the integrand by the delivery probability \(q_d(\lambda)\) and replaces the normalization by \(\int q_d\,d\mu\). This can change the earlier subensemble if phase-dependent delivery gives different mean delivery factors across earlier records. Selection of the request itself from a different prefix distribution also requires separate qualification. Conditional sorting by a later marker observable and equality of the unconditional earlier record are compatible.

The physical comparison stops at matching an incident preparation and delivered setting at the native inlet. The action contact, marker preparation, phase reference and independently selectable finite angle and action reads on that carrier need their own support. Persistent port events and the complete joint record law remain unevaluated. Physical measurement sourcing is **NOT PASSED**. QX-2 retains its QPHEN prerequisites. Spatial-screen work, purification, QX-4a and #1723 retain their gates and deferred statuses. [Native source and record gates](https://github.com/amaybaum/incompleteness/blob/5142712812493c550ca2666ce8fa1bf8fab59677/verification/programmes/substratum/continuous-substates/observation-context-protocol.md#L30-L105) · [QPHEN #1210](https://github.com/amaybaum/incompleteness/issues/1210)
