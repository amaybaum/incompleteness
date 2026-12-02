# Composite observations and Bell correlations

**Result.** The shared oscillator contact transfers the right-arm excitation into the marker at full contact. In the calibrated energy comparison, the retained marker distinguishes the one-arm preparations but a later marker read cannot restore any contrast in the committed, equal port energies. A screened pair of copies with a shared reference bit gives an explicit local energy-record law with \(S=2\). The assigned ideal quantum comparator gives \(S=2\sqrt2\). The native joint event comparison stops at the matched incident preparation and setting operation. [Accepted plan](04-ENTANGLEMENT.md) · [Fixed fixture](SHARED-FIXTURE.md)

## Path and marker

For the full right-arm contact, the two equal-mass common and difference modes have angular frequencies \(\omega\) and \(2\omega\). After \(\pi/\omega\) their phase-plane maps are \(-I\) and \(I\). Returning to the arm and marker coordinates gives \((z_R,z_M)\mapsto(-z_M,-z_R)\), with \(z=\omega q+ip\). The blank marker receives the entire incoming right-arm energy. The left arm evolves freely, and the balanced recombiner divides its remaining energy equally between the ports.

| Apertures | \(E_0/E_*\) | \(E_1/E_*\) | \(E_M/E_*\) | \(E_{\rm reject}/E_*\) |
| --- | ---: | ---: | ---: | ---: |
| Left only | \(1/4\) | \(1/4\) | \(0\) | \(1/2\) |
| Right only | \(0\) | \(0\) | \(1/2\) | \(1/2\) |
| Both | \(1/4\) | \(1/4\) | \(1/2\) | \(0\) |

These values hold for each reference phase realization. The marker and retained port coordinates depend on the common incident phase. An ideal energy bin separating \(0\) from \(E_*/2\) distinguishes the two matched single-arm preparations. A physical marker bin, its resolution and its failure rates require calibration. With both arms open, every late marker bin of positive mass inherits the same pair \((E_*/4,E_*/4)\) from the already committed port record, for the path read, the candidate late rotation and the unread control. This conclusion includes bins recording a failed late read and assumes the same incident ensemble, retained port record and no later contact with the port. Successful-read selection supplies no missing event probability. [Conditional marker comparison](03-ERASURE.md) · [Joint-record targets][protocol]

For the assigned balanced quantum control, take \((|L\rangle|h_L\rangle+|R\rangle|h_R\rangle)/\sqrt2\) with orthogonal marker states. A path-basis marker read gives four port-marker pairs of probability \(1/4\), also obtained from the equal incoherent mixture of the two path-marker product states. At zero phase, expand the coherent state in the symmetric and antisymmetric bases for the recombiner and the marker. The two matched pairs \((0,+),(1,-)\) have probability \(1/2\) each, with zero for the crossed pairs. The mixture gives \(1/4\) for each of the four pairs in this basis as well. Summing over either basis yields the same \((1/2,1/2)\) port marginal. These ideal event laws require their respective coherent or incoherent joint preparation and the stated marker measurement. The spring contact's retained marker correlations and energy ledger establish a different observable comparison. [Joint and conditional quantum benchmark][protocol]

## Matched screened comparison

Use two copies of the unmarked, both-open fixture with a common pre-setting preparation cut and disjoint post-preparation dynamics through a fixed observation deadline. Each copy has its own prepared source mode of energy \(E_*\), local delay, recombiner, drive, clock and read register. Preload a fair reference bit \(\sigma\in\{-1,+1\}\) at both wings by the common cut. It specifies the reference offset \(\delta=\pi/8\) for \(\sigma=+1\) and \(\delta+\pi\) for \(\sigma=-1\). The common preparation law also supplies each wing's absolute phase and readiness, and stays fixed across the settings. If the conditional delay is realized, its local delivered phase is the selected \(\theta_x\) or \(\eta_y\) plus that preload. Use the stated phase calibrations modulo \(2\pi\) at the same declared read cut. Fix the local binary scoring rule before comparing joint outcomes. A strictly positive \(E_0-E_1\) scores \(+1\), a strictly negative difference scores \(-1\), and the recorded tie scores \(+1\). This is an ideal binary score on the energy record of each copy. [Unmarked oscillator comparison](01-INTERFERENCE.md) · [Accepted paired settings](04-ENTANGLEMENT.md)

With the right-arm transfer \(e^{-i\phi}\) and the same balanced split and recombiner, the unmarked arm amplitudes at the named ports are proportional to \(1+e^{-i\phi}\) and \(1-e^{-i\phi}\). Their energies are \(E_*(1+\cos\phi)/2\) and \(E_*(1-\cos\phi)/2\). Put \(c_x=\cos(\delta+\theta_x)\) and \(d_y=\cos(\delta+\eta_y)\). The recorded pair on each wing is the corresponding sum and difference

\[
(E_{A0},E_{A1})=\frac{E_*}{2}(1+\sigma c_x,1-\sigma c_x),\qquad
(E_{B0},E_{B1})=\frac{E_*}{2}(1+\sigma d_y,1-\sigma d_y).
\]

Here \(c_0>0,c_1<0\) and \(d_0,d_1>0\). Thus \(a=(-1)^x\sigma\) and \(b=\sigma\). With setting bits supplied independently of the preparation, each of the two full energy-record pairs has probability \(1/2\) at fixed \(x,y\), with valid energy reads and the declared local timing and readiness entries. The binary joint law is \(p(a,b\mid x,y,e=1)=(1+ab(-1)^x)/4\). It gives \((E_{00},E_{01},E_{10},E_{11})=(1,1,-1,-1)\) and \(S=2\). In this ideal paper control, the local energy, setting-delivery, timing and status records depend only on the local setting and the preloaded law, so their complete marginals are independent of the remote setting. The independent setting law, exact calibrated delay and binary energy read are supplied conditions. No localized detector event is scored by this control.

## Eligible records and bounds

Keep the trial identifier, pre-setting eligibility \(e\), prepared and failed statuses, actual settings and their times, delivered settings, both local records and observation times, losses, timeout or multiple-event flags, and admitted side records. Fix eligibility before settings and before later detection status can enter it. Use all four setting pairs in the same eligible population. For a detector comparison, assign a valid port 0 or port 1 result \(+1\) or \(-1\) respectively. Assign \(+1\) locally for an invalid detection, including an absent or multiple click, and retain the invalid status. An eligible missing-setting record stays in the ledger. Without a qualified predeclared rule covering that record there is no complete CHSH score for the cohort. Test independence on the response-complete shared state \(\lambda\) at the common cut conditional on eligibility and any retained prior history used in the comparison. Balanced setting marginals alone do not establish this independence. [Screening and causal assumptions][main]

In the screened class the joint raw record kernel factors as \(K_A(r_A\mid x,\lambda)K_B(r_B\mid y,\lambda)\) with the same preparation law \(\mu\) for all four settings in the tested eligible population. Summing each opposite-wing kernel over its full record gives one. Integrating against \(\mu\) proves no-signaling in both directions for the raw local records, including their failures and timing. For each \(\lambda\) let \(\alpha_x,\beta_y\in[-1,1]\) be the local means after the fixed scoring. The magnitude of the CHSH integrand is bounded by

\[
|\alpha_0(\beta_0+\beta_1)+\alpha_1(\beta_0-\beta_1)|
\le |\beta_0+\beta_1|+|\beta_0-\beta_1|\le 2 .
\]

The same \(\mu\) bounds \(|S|\) by 2, attained by the preloaded-reference control. The screening condition concerns every allowed post-preparation contact, including common drives, references and retained records through the deadline. A finite spring graph in itself supplies no relativistic causal cutoff. [Bell's original local comparison][bell] · [OI screened and parameter-dependent branches][main]

For the assigned ideal quantum comparator, \(|\Phi^+\rangle=(|00\rangle+|11\rangle)/\sqrt2\) has \(\langle X\otimes X\rangle=1\), \(\langle Y\otimes Y\rangle=-1\), zero crossed terms and zero local means. With \(A_\theta=\cos\theta X+\sin\theta Y\) and \(B_\eta=\cos\eta X+\sin\eta Y\), this gives

\[
E_{xy}=\cos(\theta_x+\eta_y),\qquad
p(a,b\mid x,y,e=1)=\tfrac14(1+abE_{xy}).
\]

The four correlations are \((1,1,1,-1)/\sqrt2\) and \(S=2\sqrt2\). Both local binary marginals are fair for every remote setting. In the declared ideal record law, local settings and times have the fixed local schedule, and failures have zero mass. Those complete local marginals therefore satisfy no-signaling in the benchmark. A physical comparison must check its actual flags and timing separately. The quantum bound concerns the tensor-product quantum comparison with local binary measurements. The \(\pm1\) observable CHSH operator \(T\) satisfies \(T^2=4I-[A_0,A_1]\otimes[B_0,B_1]\), so \(\|T\|\le 2\sqrt2\). Binary contraction observables obey the same bound by dilating each local observable to a Hermitian involution with a common embedding on its wing. [Admitted quantum settings](04-ENTANGLEMENT.md) · [BELL-PHYS scope][bellphys]

## Physical stop

The first native admission link is an independently matched \(d=3\) incident preparation and delivered setting operation on the common carrier and clock. The conditional fixture and the admitted evidence supply no such qualification. A physical paired comparison would then need a setting-independent joint preparation, failure-inclusive persistent detectors and timing, and an actual screening or response-path assessment. Main's Bell-violating branch retains measurement independence and requires ontic parameter dependence. With that fixed \(\lambda\)-law, the candidate still needs evidence that some local response at matched \(\lambda\) and local setting changes under the other wing's choice. That microscopic test and the averaged complete-record no-signaling test are distinct. Neither a shared reference nor the bounded right-arm marker contact supplies a two-wing response path. The native CHSH and no-signaling verdicts remain unevaluated. Hensen's event-ready comparator gives independent experimental constraints on the herald, setting and detection ledger in its own apparatus. Physical measurement sourcing is **NOT PASSED**. [Native source boundary][protocol] · [Main §3.3][main] · [BELL-PHYS physical gap][bellphys] · [Hensen et al.][hensen]

[protocol]: https://github.com/amaybaum/incompleteness/blob/f58e6bab255c3798237b0e805223151499693545/verification/programmes/substratum/continuous-substates/observation-context-protocol.md#L13-L105
[main]: https://github.com/amaybaum/incompleteness/blob/f58e6bab255c3798237b0e805223151499693545/papers/Main.md#L366-L443
[bellphys]: https://github.com/amaybaum/incompleteness/blob/f58e6bab255c3798237b0e805223151499693545/verification/programmes/oi-qm/bell/bell-phys-1060-20261130/PRESERVATION.md#L13-L26
[bell]: https://journals.aps.org/ppf/pdf/10.1103/PhysicsPhysiqueFizika.1.195#page=2
[hensen]: https://qutech.nl/wp-content/uploads/2017/03/Loophole-free-Bell-inequality-violation-using-electron-spins-separated-by-1.3-kilometres.pdf#page=2
