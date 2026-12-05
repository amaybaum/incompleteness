# Lane 1 result — Two-path, two-port energy transfer

**Conditional paper result.** The fixed real spring network gives the balanced two-port cosine law for energy with both apertures open and the marker disengaged. Closing one aperture transfers half the incident energy to its reject mode. The full marker contact suppresses the port modulation by transferring the right-arm energy into the marker. The first native source requirement remains open, leaving localized events and their probability law unscored. [Accepted plan](01-INTERFERENCE.md) · [Shared fixture](SHARED-FIXTURE.md)

## Real Hamiltonian dynamics

Use the shared preparation with incident energy \(E_*>0\) in the source \(S\), all other oscillator modes initially zero and one common absolute-phase law across settings. There are two arm modes, two reject modes and one right-arm marker. The arms are read as decoupled port energies at the final cut, with port 0 on \(R\) and port 1 on \(L\). The clock and coupler schedule are prescribed. The only supplied phase transfer is the calibrated lossless extra elapsed phase \(\phi=\omega\Delta\) on the right relative to the left, compared at equalized output cuts. [Shared fixture and record boundary](SHARED-FIXTURE.md)

With unit masses, a selected edge \((i,j)\) adds \(k(q_i-q_j)^2/2\) to the free Hamiltonian, where \(k=3\omega^2/2\). Hamilton's equations give \(\dot q_i=p_i\) and \(\dot p_i=-\omega^2q_i-k(q_i-q_j)\), with the opposite interaction force on \(j\). The orthonormal coordinates \(q_\pm=(q_i\pm q_j)/\sqrt 2\) and \(p_\pm=(p_i\pm p_j)/\sqrt 2\) obey two real oscillator equations with frequencies \(\Omega_+=\omega\) and \(\Omega_-=2\omega\). Their propagation is

\[
q_\pm(t)=q_\pm(0)\cos(\Omega_\pm t)+\frac{p_\pm(0)}{\Omega_\pm}\sin(\Omega_\pm t),\qquad
p_\pm(t)=p_\pm(0)\cos(\Omega_\pm t)-\Omega_\pm q_\pm(0)\sin(\Omega_\pm t).
\]

Write \(z_i=\omega q_i+i p_i\) to package the real coordinates, so a free mode has energy \(|z_i|^2/2\) and advances by \(e^{-i\omega t}\). Let \(T=\pi/(2\omega)\). At \(T\) on the selected edge the common coordinates rotate by a quarter period and the difference coordinates reverse sign. Thus the pair maps at \(T\) and \(2T\) are

\[
B=\alpha\begin{pmatrix}1&i\\ i&1\end{pmatrix},\qquad
\alpha=\frac{-1-i}{2},\qquad
B^2=-\begin{pmatrix}0&1\\1&0\end{pmatrix}.
\]

Each fixed schedule is invertible on the oscillator phase space. The first \(2T\) contact transfers the source wholly to \(L\). The first \(T\) contact on \((L,R)\) creates the balanced pair with relative factor \(i\). A blocked arm is exchanged with its initially blank reject mode using a \(2T\) contact. An open arm accumulates the same sign by free propagation during that interval. The accepted delay transfer contributes \(e^{-i\phi}\) to the remaining right-arm value using the real free evolution. The common incident phase factors out of both final energies, leaving the relative phase intact. The balance of each splitter follows from the stated pulse duration and frequency ratio. Operational balance under physical changes of aperture or load would require those transfer conditions to be calibrated.

## Per-incident port, reject and marker energies

Relative to free propagation over the common marker window \(2T\), the three pair maps on \((R,M)\) are \(I\), \(iB\) and the unsigned swap. The middle setting has duration \(T\) followed by free propagation for \(T\). With the marker initially zero, let \(c\) and \(d\) be the right-arm residual and the marker transfer coefficient. In order of engagement duration their values are

\[
(c,d)=(1,0),\quad \left(\tfrac{1-i}{2},\tfrac{1+i}{2}\right),\quad (0,1).
\]

For open indicators \(l,r\in\{0,1\}\), the pair before recombination is \((\lambda l,i\lambda r c e^{-i\phi})\) with \(|\lambda|^2=E_*\). The second \(B\) then gives the full energy ledger

\[
\frac{E_0}{E_*}=\frac{|l+rce^{-i\phi}|^2}{4},\qquad
\frac{E_1}{E_*}=\frac{|l-rce^{-i\phi}|^2}{4},\qquad
\frac{E_{\rm rej}}{E_*}=\frac{2-l-r}{2},\qquad
\frac{E_M}{E_*}=\frac{r|d|^2}{2}.
\]

The source is empty after its transfer, each blocked arm leaves \(E_*/2\) in its own reject mode, and the tabulated fractions sum to one since \(|c|^2+|d|^2=1\).

| Apertures and marker | Relative phase | Port 0 | Port 1 | Reject | Marker |
| --- | --- | ---: | ---: | ---: | ---: |
| Left only, disengaged | Any | \(1/4\) | \(1/4\) | \(1/2\) | \(0\) |
| Right only, disengaged | Any | \(1/4\) | \(1/4\) | \(1/2\) | \(0\) |
| Both, disengaged | \(0\) | \(1\) | \(0\) | \(0\) | \(0\) |
| Both, disengaged | \(\pi/2\) | \(1/2\) | \(1/2\) | \(0\) | \(0\) |
| Both, disengaged | \(\pi\) | \(0\) | \(1\) | \(0\) | \(0\) |
| Both, intermediate contact, unread | \(0\) | \(5/8\) | \(1/8\) | \(0\) | \(1/4\) |
| Both, full contact, unread | Any | \(1/4\) | \(1/4\) | \(0\) | \(1/2\) |

With both apertures open and the marker disengaged, the energy fractions are \((1\pm\cos\phi)/2\). The single-open values are phase independent without further calibration or refitting inside the stipulated dynamics. The marker term changes both the relative phase and right-arm loading in the middle setting. Full engagement removes the right-arm field from recombination even when the marker stays unread. This setting leaves only half the incident energy at the ports. The ideal full-marker quantum count benchmark gives \(1/2\) at each port per incident attempt, with no loss. Division by the surviving port energy would conceal the measured transfer difference in this comparator. [Existing per-incident benchmark](https://github.com/amaybaum/incompleteness/blob/562a1f7d7a24c3515b65286f424d1abeccd971dc/verification/programmes/substratum/continuous-substates/observation-context-protocol.md#L15-L28)

At an ideal switch-on the drive injects \(k(q_i-q_j)^2/2\) into the oscillator Hamiltonian. At switch-off it receives the same amount because the engaged difference coordinate returned with a sign at the chosen pulse duration. Each fixed spring pulse therefore has zero net endpoint switching work under this schedule, with nonzero temporary exchange for generic inputs. This check includes launch, rejection, recombination and marker contacts. The calibrated delay assumption fixes equal free-mode input and output energy. It supplies no actuator implementation or resource ledger for a physical delay knob. The marker force \(k(q_R-Q)\) on \(P\) is reciprocal to the interaction force on \(p_R\). This establishes mechanical back-action within the model. Path-information readout requires a separate physically available marker calibration.

## Scope of the comparisons

- **C0, fixed positive paths.** At the common incident cut a pure deletion model holds each route's contributions fixed across settings. Adding the two single-open port energies yields \((1/2,1/2)E_*\). With both open the derived difference from this sum is \((\cos\phi,-\cos\phi)E_*/2\). This excludes fixed positive deletion for these per-incident energy readouts at nonzero cosine. The control uses the same incident preparation, matched reject channels and zero leakage in the exact fixture. A changed source law, aperture leakage or context-dependent propagation requires a different comparison.
- **C1, coherent classical dynamics.** The real reversible equations derive the per-incident energy fringe, including bright and dark port settings, as well as its disappearance in a particular loading regime. The derivation is conditional on the prepared source, blank modes, prescribed coupler contacts and calibrated delay. The incident phase law and clock are supplied inputs.
- **C2, native OI.** The first unsupported link is a matched native incident preparation and setting generator on a pinned microscopic \(d=3\) update. A joint invariant measure and the conditionally selected incident law, admissible apertures and delay, marker availability under the F2 and contact gates, and a persistent detector record remain separate qualifications. The event law has no model value at this stop. At \(\pi/2\) the unmarked energy pair is constant on the entire supplied ensemble. An event rule depending deterministically on that pair alone yields a constant record there. A nontrivial exclusive click law requires additional dynamics or physically justified preparation degrees of freedom. Assigning counts the energy fractions would supply the sought probability rule. [Comparison classes and native gates](https://github.com/amaybaum/incompleteness/blob/562a1f7d7a24c3515b65286f424d1abeccd971dc/verification/programmes/substratum/continuous-substates/observation-context-protocol.md#L30-L105)

An event comparison would retain one record per intended attempt, including launch and incident eligibility, preparation and reference, requested and delivered controls with times, readiness and status, both port records, actual reject, no-click and multiple-click statuses, marker contact and outcome or unread flag, timeout and failure. The record for any admitted reuse would also retain previous results, side records, available resets and resources, adaptive choices and stops. A repeat with a nonblank retained marker has a different preparation from the tested one. No refresh procedure is part of this fixture. The energy ledger describes the matched ideal preparation. It gives no rates for failed preparations or persistent records. The complete event law would require the joint preparation and dynamics pushed through a physically available detector and record map over all attempts.

**Disposition.** C1 is established at the conditional two-port energy layer. Physical measurement sourcing remains **NOT PASSED**. The localized detector and complete probability law remain open. The spatial electron-screen derivation and purification retain their gates. QX-4a remains blocked. [Open spatial derivation](https://github.com/amaybaum/incompleteness/blob/562a1f7d7a24c3515b65286f424d1abeccd971dc/papers/Substratum.md#L461-L467)
