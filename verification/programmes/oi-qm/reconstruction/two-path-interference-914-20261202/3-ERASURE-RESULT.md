# Lane 3 result — Delayed marker records and conditional port energy

**Conditional paper result.** The shared full marker contact leaves a perfectly distinguishable marker-energy tag in the matched single-arm calibration. With both arms open, the contact transfers the right-arm field into the marker and leaves equal port energies on every trial. The candidate late phase-plane rotation preserves the ordinary energy bin. Every occupied marker branch has zero conditional port-energy contrast. [Accepted plan](03-ERASURE.md) · [Shared fixture](SHARED-FIXTURE.md)

## Matched preparation and committed record

Use the common incident energy \(E_*>0\), uniform absolute phase \(\Theta\), empty marker and reject modes, zero relative delay, and matched aperture, clock and work conditions. Write \(z=\omega q+ip\). At the end of the full contact of duration \(\pi/\omega\), the common normal mode is multiplied by \(-1\) and the difference mode by \(+1\). The right arm and marker therefore exchange values with a common sign. The left arm acquires the same free sign during the window. In the common clock convention the resulting transfer from the right arm into the marker has coefficient 1 and the right-arm residual is zero. The final balanced coupler acts on only the remaining left-arm field. [Two-port calculation](1-INTERFERENCE-RESULT.md)

| Aperture calibration at full contact | \(E_0/E_*\) | \(E_1/E_*\) | \(E_{\mathrm{reject}}/E_*\) | \(E_M/E_*\) |
| --- | ---: | ---: | ---: | ---: |
| Left only | \(1/4\) | \(1/4\) | \(1/2\) | \(0\) |
| Right only | \(0\) | \(0\) | \(1/2\) | \(1/2\) |
| Both open | \(1/4\) | \(1/4\) | \(0\) | \(1/2\) |

An ideal energy read at the marker separates the single-arm responses with a threshold of \(E_*/4\). An absolute read error below \(E_*/4\) still separates the levels \(0\) and \(E_*/2\) on delivered reads. With equal calibration priors and ideal delivery the record distinguishability is \(D_{\rm read}=1\). The high tag is the calibrated response to right-arm input at the marker. Both arms were open on every trial in the target comparison. The two port energies agree at every absolute phase. [Full-contact calibration](2-DECOHERENCE-RESULT.md#marker-calibration-and-controls)

At the end of recombination take \(t_S\) as the cut at which the port record is complete. Use one later slot \(t_M>t_S\), with the same elapsed interval in all routes. The paper comparison treats the cut energy record as committed and retains it through the late choice. The three requested actions are the calibrated energy read, an additional local quarter-turn in the \((\omega Q,P)\) plane followed by that same read, and an unread control. The additional turn represents the reviewed candidate operation on paper. A selectable route at the same deadline needs its own physical calibration. The raw marker for the both-open trial lies on \(|z_M|=\sqrt{E_*}\), with phase \(\Theta\) plus a known offset in the common clock convention. The candidate rotation shifts that phase by a fixed angle and preserves \(E_M=|z_M|^2/2\).

## Complete delayed comparison

At the full-contact both-open setting the following are the nonzero joint weights per incident attempt conditional on each requested route, with ideal delivery in the coherent-wave comparator.

| Requested and delivered route | Committed pair \((E_0,E_1)/E_*\) | Late marker field | Joint weight |
| --- | --- | --- | ---: |
| Energy read | \((1/4,1/4)\) | High | \(1\) |
| Quarter-turn, then energy read | \((1/4,1/4)\) | High | \(1\) |
| No read | \((1/4,1/4)\) | Unread | \(1\) |

For any occupied marker branch \(m\) in that matched preparation, the two conditional mean port energies each equal \(E_*/4\). Their difference divided by their sum is zero. The phase-plane rotation offers no new bin through the energy contact. Even sorting by the sign of a hypothetically resolved quadrature would yield two half-weight branches on the uniform-phase circle with the same committed pair in each. Such a sort describes phase information retained in the model state. The shared fixture admits the modeled energy contact; physical access to a phase quadrature and its reference needs separate support. The argument also applies if only the calibrated relative phase is varied, since the full transfer removes the right-arm field from recombination for each phase.

For the complete-record comparison, let \(\lambda\) range over the common preparation and prefix states, with readout \(R_S=F(\lambda)\) at \(t_S\). For requested late route \(s\) let \(K_s(m\mid\lambda)\) be its normalized distribution over complete late fields \(m\). Include requested and delivered actions, both times, readiness, unavailable and missed reads, and all retained or returning fields. Retain every incident attempt in \(R_S\), with preparation, setting, timing, port and reject records and any failure statuses. Event fields for loss, no-click and multiple clicks would be scored by a qualified detector law. They have no assigned rates in this energy comparator. If \(s\) is assigned independently after the cut, or chosen by a matched late intervention, the same prefix law \(\mu\) applies to every requested route. For each committed record \(r\),

\[
 \sum_m \int \mathbf 1_{\{F(\lambda)=r\}}K_s(m\mid\lambda)\,d\mu(\lambda)
 = \int \mathbf 1_{\{F(\lambda)=r\}}\,d\mu(\lambda).
\]

Thus the entire committed marginal is the same for all interventions, including any prefix failures in \(\mu\). Restricting to successful delivery can change the prefix distribution if availability depends on that prefix. Preloaded requests, shared timing conditions or selection on a passive routing outcome need their own matched-prefix check. Neither unknown failure rates nor actual routing outcomes are assigned the weights in the ideal table. [Delayed-read comparison and evidence](03-ERASURE.md)

## Assigned quantum comparison

With ideal balanced ports and orthogonal marker states \(|h_L\rangle,|h_R\rangle\), the reference at zero phase has state \(\bigl(|0\rangle|+\rangle+|1\rangle|-\rangle\bigr)/\sqrt2\) after recombination, where \(|\pm\rangle=(|h_L\rangle\pm|h_R\rangle)/\sqrt2\). These are the comparator's quantum state and read assumptions. The table gives the full nonzero quantum weights per incident attempt for each late read at that setting. The comparator assigns zero to its failure outcomes.

| Later quantum read | Joint outcomes and weights | Earlier port marginal |
| --- | --- | --- |
| Path | \((0,L),(1,L),(0,R),(1,R)\) each \(1/4\) | \((1/2,1/2)\) |
| Complementary | \((0,+),(1,-)\) each \(1/2\) | \((1/2,1/2)\) |
| Unread | \((0,\mathrm{unread}),(1,\mathrm{unread})\) each \(1/2\) | \((1/2,1/2)\) |

The opposite conditional port contrasts \(+1\) and \(-1\) each carry half the original weight. Their cancellation preserves the earlier marginal. In the reciprocal spring fixture the measured energies stay balanced even after sorting, and half of the incident energy resides in the marker. Dividing by surviving port throughput would discard this physical difference. A fixed positive path control made from the same one-arm port-energy pairs also has equal port contributions on each path. Tagging or mixing those contributions yields zero contrast in every branch with positive port energy. Extra retained correlations or sorting on earlier records require a separate joint comparison. The H-OBS retained-reference and late transport examples motivate checking physical access and complete prefixes here. The eraser examples in the accepted plan supply quantum and experimental targets, including a passive coincidence comparison, with different admitted marker operations. [Reference joint-record target](https://github.com/amaybaum/incompleteness/blob/f58e6bab255c3798237b0e805223151499693545/verification/programmes/substratum/continuous-substates/observation-context-protocol.md#L13-L51) · [Retained reference](https://github.com/amaybaum/incompleteness/blob/f58e6bab255c3798237b0e805223151499693545/verification/programmes/oi-qm/reconstruction/hobs-causal-reference-resource-914-20261202/2-ACCESS.md#L46-L73) · [Transport return](https://github.com/amaybaum/incompleteness/blob/f58e6bab255c3798237b0e805223151499693545/verification/programmes/oi-qm/reconstruction/reversible-readiness-914-20261202/B-TRANSPORT-RESULT.md#L23-L43)

**Disposition.** The conditional energy result is an obstruction to recovering complementary port-energy patterns by the admitted late operations on this fixture. The first unsupported native link is the matched incident preparation and setting generator on a pinned \(d=3\) update. A persistent detector record with its joint event law, a matched native full-marker calibration and an independently selectable late marker contact remain unqualified. Physical measurement sourcing remains **NOT PASSED**. Purification retains its admission gates and QX-4a remains blocked. [Native source gates](https://github.com/amaybaum/incompleteness/blob/f58e6bab255c3798237b0e805223151499693545/verification/programmes/substratum/continuous-substates/observation-context-protocol.md#L30-L100)
