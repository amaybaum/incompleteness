# Lane 2 — Decoherence and path distinguishability

**Conditional paper result under #914.** In the shared reciprocal oscillator fixture, increasing the marker contact duration reduces port-energy visibility and diverts energy from the right arm. A marker read can already distinguish the two single-arm calibrations perfectly at the intermediate contact in the ideal energy-bin menu. The three contact settings do not by themselves produce three levels of discrimination. [Accepted plan](02-DECOHERENCE.md) · [Fixed fixture](SHARED-FIXTURE.md)

## Common dynamics and energy ledger

Write \(z_i=q_i+ip_i/\omega\) for a decoupled oscillator, with energy \(\omega^2 |z_i|^2/2\). During a selected spring contact the symmetric coordinate has frequency \(\omega\), and the antisymmetric coordinate has frequency \(\sqrt{\omega^2+2k}=2\omega\). At contact duration \(n\pi/(2\omega)\) the antisymmetric position and momentum both acquire the factor \((-1)^n\). Remove the common free clock phase over the full contact window. The two-mode map then acts with multiplier \(1\) on the symmetric coordinate and multiplier \(e^{-in\pi/2}\) on the antisymmetric coordinate. Its diagonal and exchange entries are

\[
\alpha_n=\frac{1+e^{-in\pi/2}}2,\qquad
\beta_n=\frac{1-e^{-in\pi/2}}2.
\]

At the matched end cuts, \((\alpha_0,\alpha_1,\alpha_2)=(1,(1-i)/2,0)\) and \((\beta_0,\beta_1,\beta_2)=(0,(1+i)/2,1)\). Both oscillator energies are counted. At an engaged edge, switching on adds \(k(q_i-q_j)^2/2\) and switching off removes that quantity evaluated at the later cut. The squared extension agrees at the two switches for these exact intervals. The prescribed switching work sums to zero over each ideal pulse, with drive exchanges at the intervening cuts. The lossless delay stage and prescribed clock and drive are supplied conditions.

Launch and an aperture rejection contact each use the full exchange. The first balanced splitter uses \(n=1\), the initially blank marker receives \(\beta_n\) of the right amplitude, and the right arm retains \(\alpha_n\). Let the calibrated extra right-arm delay multiply its amplitude by \(e^{-i\phi}\). For incident amplitude \(a\) in the left splitter input after launch, the both-open input to recombination is \(a(\alpha_1,\beta_1\alpha_ne^{-i\phi})\), up to a common phase. Repeating the same \(n=1\) splitter and using the fixed assignment of port 0 to the right gives

\[
\frac{E_{0,1}}{E_*}=\frac{1+|\alpha_n|^2\ \pm\ 2\operatorname{Re}(\alpha_ne^{-i\phi})}{4}.
\]

Every entry below uses the incident energy \(E_*\), measured upstream of the apertures. The both-open run has no rejected arm energy and its port and marker fractions sum to one.

| Marker duration | Marker fraction, left only | Marker fraction, right only or both open | Both-open port sum \( (E_0+E_1)/E_* \) | Full-sweep energy visibility \(V_E\) |
| --- | ---: | ---: | ---: | ---: |
| \(0\) | \(0\) | \(0\) | \(1\) | \(1\) |
| \(\pi/(2\omega)\) | \(0\) | \(1/4\) | \(3/4\) | \(2\sqrt{2}/3\) |
| \(\pi/\omega\) | \(0\) | \(1/2\) | \(1/2\) | \(0\) |

For left only, each port holds \(E_*/4\) and \(J_R\) holds \(E_*/2\). For right only, each port holds \(E_*|\alpha_n|^2/4\), \(J_L\) holds \(E_*/2\), and the marker holds \(E_*|\beta_n|^2/2\). All three cases use the same source law, clock and marker blank. The fixed positive path-deletion control sums the two single-open port responses and has no phase cross term. The shared coherent-wave comparator gives a cross term whenever \(\alpha_n\ne0\).

The contrast uses \((E_{0,\max}-E_{0,\min})/(E_{0,\max}+E_{0,\min})=2|\alpha_n|/(1+|\alpha_n|^2)\) across the ideal calibrated sweep. At the intermediate duration the port-0 maximum and minimum occur at \(-\pi/4\) and \(3\pi/4\) modulo \(2\pi\). The designated \(0,\pi/2,\pi\) test points give port-0 fractions \(5/8,1/8,1/8\), yielding sampled contrast \(2/3\). The full-sweep contrast uses the extrema justified by the oscillator response and the assumed delay calibration. Averaging the common absolute launch phase leaves the response unchanged.

## Marker calibration and controls

In the hypothetical terminal energy-bin read, the left-only and right-only marker energies are deterministic at \(0\) and \(m_n=E_*|\beta_n|^2/2\). If binning is deterministic and ready, equal-prior \(D_{\rm read}\) is one when the two levels occupy distinct bins and zero when they share a bin. For a common positive threshold with the high bin starting at the threshold, a threshold at or below \(E_*/4\) separates both nonzero contacts. A threshold between \(E_*/4\) exclusive and \(E_*/2\) inclusive separates only the full contact. An unread marker yields the same unread status in both single-arm calibrations. These tests distinguish physical preparation contexts that match at the incident cut. The both-open field contains both arm amplitudes.

With a qualified response law \(K(r\mid m)\) that depends only on the energy at the marker, the score is the total variation distance between \(K(\cdot\mid 0)\) and \(K(\cdot\mid m_n)\) across all marker responses and statuses. Keep the assigned single-arm preparation label in the ledger, with only marker records available to the guesser. A common independent refusal probability \(f\) with a distinct refusal status multiplies the successful-read score by \(1-f\). Path-dependent refusals can contribute their own distinction and require the full normalized laws. Physical resolution and refusal rates remain unsupplied.

- **Read timing.** A marker-only read or withhold action after the port cut leaves the already committed energy values equal run by run for matched prefixes. The same incident ensemble gives the same unconditional port marginal when all marker outcomes and statuses are retained. Selecting on a successfully delivered read can change the ensemble being compared. The port-cut argument presumes isolation and a retained port record for any physical implementation.
- **Phase averaging.** With the marker off, a separately specified independent relative jitter \(\xi\) multiplies the averaged cross term by the phase factor \(\mathbb E e^{-i\xi}\), giving energy visibility \(|\mathbb E e^{-i\xi}|\). Uniform relative phase jitter gives mean fractions \(1/2,1/2\) with the marker blank. The full contact gives \(1/4,1/4\) and leaves half the energy in the marker. The complete ledger distinguishes these zero-contrast controls.
- **Mechanical loading.** The spring contributes \(-k(q_R-Q)\) to \(\dot p_R\) and \(+k(q_R-Q)\) to \(\dot P\) when engaged. At the full contact the right arm is empty at recombination, and the existing earlier right-aperture rejection gives the same port energies with the marker off and the energy in \(J_R\). That control matches the full-contact port transfer and throughput at the cut. Its pulse occurs at a different time. The fixed menu supplies no independent marker-off perturbation matched in impulse, contact timing and intermediate throughput. The port suppression is accounted for by reciprocal loading in the conditional calculation. Changes in marker trajectories and changes in the observer's conditional predictions are separate effects. The modeled marker is an apparatus mode.

## Physical verdict

An ideal resolved marker bin at the intermediate duration gives \(D_{\rm read}=1\) alongside \(V_E=2\sqrt{2}/3\). These are single-arm classical read discrimination and coherent port-energy contrast. The Englert comparison concerns quantum distinguishability and per-incident port-event visibility in its stated domain. The fixture diverts energy at the marker and supplies no localized event law. The event-based comparison therefore remains unevaluated. [Quantum benchmark and source assessment](02-DECOHERENCE.md#primary-evidence-and-benchmark)

Use the full incident record for any event test. It includes preparation and aperture setting, reference and timing, requested and delivered marker action, calibrated ports, rejected or failed preparation, absent and multiple clicks, marker read failure or unread status, and retained side, stop and reuse records. The conditional calculation supplies port, marker and reject energies for its prepared ensemble. The first unsupported native link is the matched incident and single-arm preparation with admitted aperture and setting operations on the same microscopic source and clock. Independently timed marker contacts, a physical read calibration, failure-inclusive event probabilities and later marker readout remain open. Physical measurement sourcing remains **NOT PASSED**. [Existing comparison and source gates](https://github.com/amaybaum/incompleteness/blob/562a1f7d7a24c3515b65286f424d1abeccd971dc/verification/programmes/substratum/continuous-substates/observation-context-protocol.md#L30-L105)
