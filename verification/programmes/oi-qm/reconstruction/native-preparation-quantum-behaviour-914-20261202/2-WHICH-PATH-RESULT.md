# Which-path paper result — reciprocal marking with zero net signal-energy extraction

The specified action contact gives distinct single-arm marker records and suppresses the mean two-port fringe while preserving the incident throughput. The broad-angle sham has the same signal trajectories and suppression with identical marker-record laws for the two single-arm calibrations. The fixed comparison establishes coexistence of these effects and leaves suppression attributable to the common phase averaging in the model. [Accepted plan](02-WHICH-PATH.md) · [Owner decision](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7352536332)

## Reciprocal flow and work

Use the preserved launch, splitter, aperture, calibrated delay, recombiner and port numbering. Write \(z_i=q_i+ip_i/\omega=\sqrt{2I_i/\omega}\,e^{-i\theta_i}\) and \(E_i=\omega I_i\). During the marker window let \(G(t)=\int_0^t g(s)\,ds\), with \(T=\pi/\omega\) and \(G(T)=2\pi/J\), where \(J=E_*/\omega\). Hamilton's equations for \(H=\omega(I_R+I_M)+g(t)I_RI_M\) give

\[
\begin{aligned}
\dot I_R&=\dot I_M=0, &
\dot\theta_R&=\omega+g(t)I_M, &
\dot\theta_M&=\omega+g(t)I_R,\\
z_R(t)&=z_R(0)e^{-i(\omega t+I_M G(t))}, &&
z_M(t)=z_M(0)e^{-i(\omega t+I_R G(t))}.
\end{aligned}
\]

These rotations extend through zero amplitudes in Cartesian coordinates. When the pulse starts or stops, the coordinates and momenta are continuous and the Hamiltonian changes through the imposed change of \(g\). At all times the free-mode energies of the right arm and marker stay at their inlet values. The left arm propagates freely. The interaction energy during the rectangular pulse is \(g I_RI_M\). The work added at switch-on is \(g I_R I_M\) and the work removed at switch-off has the same magnitude. Each prescribed action pulse has zero net switch work. For a right-only or both-open inlet \(I_R=J/2\), so the transient interaction energy equals \(\pi I_M/T=\omega I_M\). The marker therefore requires its supplied initial energy and the actuator exchanges nonzero work during the pulse. For a left-only inlet \(I_R=0\), both switch-work terms vanish.

At fixed incident state and \(I_M\), the entire right-arm trajectory agrees for Tagging and Sham, including the on and off cuts. It depends on \(I_M\) and is independent of the initial marker angle. The interaction changes both angles whenever \(gI_RI_M\) is nonzero. For example, relative to the same free right-arm trajectory the modeled momentum change is

\[
p_R(t)-p_R^{\mathrm{free}}(t)
=-\omega |z_R(0)|\bigl[\sin(\theta_R(0)+\omega t+I_M G(t))
-\sin(\theta_R(0)+\omega t)\bigr].
\]

The comparison isolates the read distinction at fixed modeled reciprocal phase rotation and oscillator trajectory. The canonical momenta and matched trajectories do not supply a spatial recoil calibration for a physical implementation.

For every context the preserved launch sends all source energy to the inlet and leaves zero residual in \(S\). Closing one arm deposits \(E_*/2\) in its reject mode. The selected spring pulses for launch, incidence division, rejection and recombination all have equal squared spring extension at the two switching cuts, so their ideal signed switch works cancel pulse by pulse. Their transient interaction energies and the separately supplied delay drive remain part of the apparatus ledger. The full Spring marker pulse also has zero net switch work by this spring calculation. It exchanges right-arm and marker excitations and hence transfers \(E_*/2\) into its initially blank marker for a right-only or both-open inlet. In Jitter the supplied independent phase rotation preserves the right action on each input. It gives a signal endpoint comparison, with its actual actuator resource and work still to be sourced. [Fixed spring and delay ledger](https://github.com/amaybaum/incompleteness/blob/5142712812493c550ca2666ce8fa1bf8fab59677/verification/programmes/oi-qm/reconstruction/two-path-interference-914-20261202/2-DECOHERENCE-RESULT.md#L5-L42)

## Port and marker laws

Let \(s_L,s_R\in\{0,1\}\) indicate the open arms and set \(\delta=\phi+\xi\). The first balanced split takes inlet amplitude \(a\) to \(a(\alpha_1,\beta_1)\), with \(\alpha_1=(1-i)/2\) and \(\beta_1=(1+i)/2\). Up to common phase, the final recombiner receives \(a(s_L\alpha_1,s_R\beta_1 e^{-i\delta})\) in the four contexts without spring exchange at the marker. Applying the same splitter gives right and left output amplitudes \(a(s_L+s_R e^{-i\delta})/2\) and \(-ia(s_L-s_R e^{-i\delta})/2\), respectively. With port 0 on the right, the energies are

\[
U_{0,1}=\frac{E_{0,1}}{E_*}
=\frac{s_L+s_R\ \pm\ 2s_Ls_R\cos(\phi+\xi)}4 .
\]

Here \(\xi=0\) for Off. In Tagging and Sham, \(\xi=2\pi I_M/J\bmod 2\pi\). Jitter supplies \(\xi=2\pi I'/J\bmod 2\pi\) with \(I'\) independent of the actual marker. The supplied uniform action interval makes \(\xi\) uniform on a full circle in the last three contexts. A single open arm gives \(U_0=U_1=1/4\) on every ideal attempt in all four contexts. The both-open Off response is the point pair \(((1+\cos\phi)/2,(1-\cos\phi)/2)\). The both-open Tagging, Sham and Jitter responses have \(U_1=1-U_0\), with \(2U_0-1\) distributed as \(\cos(\phi+\xi)\). The latter variable has density \(1/(\pi\sqrt{1-x^2})\) on \((-1,1)\), independent of \(\phi\). This is a continuous, trial-level energy pair.

At \(t_M=t_S+T\), subtract the prescribed free marker rotation from the phase. The resulting angle is \(\theta_M(0)+G(T)I_R\bmod 2\pi\) for Tagging and Sham, and \(\theta_M(0)\) for Off and Jitter. The action contact advances the angle by \(\pi\) for right-only or both-open preparations and by zero for left-only. Name the two fixed angle bins \(l\) and \(r\) in the order of the accepted plan. For Spring, use \(l\) for the energy bin below \(E_*/4\) and \(r\) for the high bin. The table gives normalized marker distributions on the ideal read route. A withheld read gives the unread status with probability one in every aperture and context. The guesser uses only the named read and its status, with the calibration label withheld.

| Context | Marker law \((p_l,p_r)\) left-only | Right-only | Both open | Equal-prior single-arm \(D_{\rm read}\) | Both-open \(V_E\) |
| --- | --- | --- | --- | ---: | ---: |
| Off | \((1,0)\) | \((1,0)\) | \((1,0)\) | 0 | 1 |
| Tagging | \((1,0)\) | \((0,1)\) | \((0,1)\) | 1 | 0 |
| Sham | \((1/2,1/2)\) | \((1/2,1/2)\) | \((1/2,1/2)\) | 0 | 0 |
| Jitter | \((1,0)\) | \((1,0)\) | \((1,0)\) | 0 | 0 |
| Spring | \((1,0)\) | \((0,1)\) | \((0,1)\) | 1 | 0 |

These port formulas and marker bins are joint readouts of the same trial. For Tagging and Sham the signal phase \(\xi\) is determined by the prepared action \(I_M\), which also determines the free marker energy \(E_M=\omega I_M\) in the audit ledger. None of Off, Tagging, Sham and Jitter changes that action. The angle-bin laws are independent of port energies at fixed context and aperture, because the marker angle was prepared independently of \(I_M\) and the rotation of that angle depends only on the aperture. In the Spring context the port pairs for left-only, right-only and both-open are respectively \((1/4,1/4),(0,0),(1/4,1/4)\), with the same per-incident normalization and the separately retained marker and rejects.

On the ideal both-open ensemble, the Off port-0 means at \(\phi=0,\pi/2,\pi\) are \(1,1/2,0\) in incident fractions. These include the actual sweep extrema. Tagging, Sham and Jitter have means \(1/2\) at every phase, and Spring gives \(1/4\). Port 1 is the corresponding counterpart from the fixed pair laws. Thus the maximum-minus-minimum visibility with its positive mean-sum denominator has the values in the table across the calibrated sweep and on the three samples. Tagging, Sham and Jitter retain both-arm throughput at one incident energy, while Spring retains half at the ports. No port or marker score uses a denominator conditioned on surviving power or detected clicks.

## Record comparison and scope

The ideal laws assume a common prepared ensemble and delivered operations at the declared cuts. Include every requested attempt with selector and aperture, source and marker preparation/reference, readiness, timing, inlet acceptance, actual contact, calibrated energies, drive and reject entries, read request, delivered read, marker bin or unread status, and retained side records. The supplied ideal comparison has no failures. Physical refusal, failed preparation, ambiguous read and contact/read failure require additional response laws. Those statuses still belong in the ledger and in the discrimination sum. Event fields for absent or multiple clicks and their timing have no assigned probabilities. The retained pre-read port record is identical between the late read and withhold routes at matched prefixes, under the specified isolation. Summing the normalized late-status law over all outcomes recovers the same earlier marginal. Conditioning on a successful late read can change that marginal if delivery selects a different prefix.

The action contact supplies a conditional example with \(D_{\rm read}=1\), \(V_E=0\) and exactly zero net endpoint signal-energy loss. Sham preserves the disturbance of the signal and \(V_E=0\) while giving \(D_{\rm read}=0\). Jitter gives the same suppression and throughput through a supplied phase distribution alone. This scopes the negative attribution result to the tested energy-and-angle menu. The read identifies single-arm preparation contexts and the both-open trial contains two occupied wave arms. The quantum complementarity comparison concerns event visibility and quantum marker-read distinguishability. These wave and marker laws supply neither that event law nor persistent individual detections. [Preserved measurement boundary](https://github.com/amaybaum/incompleteness/blob/5142712812493c550ca2666ce8fa1bf8fab59677/verification/programmes/oi-qm/reconstruction/two-path-interference-914-20261202/SYNTHESIS.md#L14-L22)

**Physical stop.** The first outstanding link is a qualified matched incident preparation and delivered setting on a pinned native carrier at the shared inlet. The action coupling, independently prepared marker law, reference, clock, complete work calibration and finite angle read also require physical sourcing on that carrier. The comparison leaves the detector and complete joint event law unevaluated. Any paper continuation to the alternative marker read depends on independent review of this result and the accepted [erasure plan](04-ERASURE.md). The existing QX-0 and Q-C2-1 gates still apply. Physical measurement sourcing remains **NOT PASSED**.
